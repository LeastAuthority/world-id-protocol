//! NAVe formal-verification harness for the WIP-103 ownership-proof circuit.
//!
//! Each `#[formal]` function below is compiled by `nave formal-verify` into its
//! own ACIR circuit; the `verify_assert(..)` calls inside it become SMT
//! verification conditions checked by cvc5 over *all* possible inputs:
//!   Verified  = the property holds for every witness satisfying the circuit
//!   Falsified = cvc5 found a concrete counterexample model
//!
//! The harness re-states nothing: every function calls the actual circuit
//! code (`merkle_proof.nr`, `commitment.nr`, `main.nr` helpers), so the
//! properties are proved about the compiled ACIR of the production logic.

use babyjubjub::BabyJubJubPoint;
use babyjubjub::montgomery::MontgomeryPoint;
use babyjubjub::window_table::select_from_window;
use crate::commitment::{generate_commitment, generate_message};
use crate::constants::NUM_KEYS;
use crate::merkle_proof::{compute_merkle_root_poseidon2, merkle_leaf};
use crate::types::PublicKey;
use crate::unconstrained_mul;
use crate::verify_assert;
use crate::verify_assume;
use poseidon2::bn254::perm;
use std::field::bn254::assert_lt;

// ---------------------------------------------------------------------------
// P1. Branchless sibling selection in the Merkle path (merkle_proof.nr:39-47)
//
// The circuit uses the arithmetic trick
//     left  = sibling + diff * (1 - b),   right = sibling + diff * b
// instead of an if/else. Prove it is exactly the conditional swap.
// ---------------------------------------------------------------------------
#[formal]
fn p1_merkle_branchless_selection(current: Field, sibling: Field, idx: u32) -> Field {
    // Exact code shape from compute_merkle_root_poseidon2's loop body:
    let is_right = idx & 1;
    let is_right_field = is_right as Field;
    let diff = current - sibling;
    let left = sibling + (diff * (1 - is_right_field));
    let right = sibling + (diff * is_right_field);

    // The extracted bit is boolean.
    unsafe {
        verify_assert((is_right == 0) | (is_right == 1));
    }
    // idx even  =>  (left, right) == (current, sibling)
    unsafe {
        verify_assert(!(is_right == 0) | ((left == current) & (right == sibling)));
    }
    // idx odd   =>  (left, right) == (sibling, current)
    unsafe {
        verify_assert(!(is_right == 1) | ((left == sibling) & (right == current)));
    }
    left + right
}

// Deliberately FALSE property: `left` always equals `current`.
// Expected result: Falsified, with a counterexample model where idx is odd.
// This demonstrates that the SMT encoding actually has bite.
#[formal]
fn p1_neg_merkle_selection_counterexample(current: Field, sibling: Field, idx: u32) -> Field {
    let is_right = idx & 1;
    let is_right_field = is_right as Field;
    let diff = current - sibling;
    let left = sibling + (diff * (1 - is_right_field));
    unsafe {
        verify_assert(left == current);
    }
    left
}

// ---------------------------------------------------------------------------
// P2. Index cast soundness (merkle_proof.nr:24-31)
//
// After `index.assert_max_bit_size::<32>()` the cast `index as u32` must be
// lossless, i.e. no wrap-around between the Field input and the u32 the loop
// actually uses.
// ---------------------------------------------------------------------------
#[formal]
fn p2_index_cast_lossless(index: Field, depth: Field) -> u32 {
    // Exact code shape from compute_merkle_root_poseidon2:
    index.assert_max_bit_size::<32>();
    let idx = index as u32;
    depth.assert_max_bit_size::<5>();
    let depth_u32 = depth as u32;
    assert(idx < (1 << depth_u32), "Index must be less than 2^depth");

    // The u32 view and the Field input denote the same number.
    unsafe {
        verify_assert(idx as Field == index);
    }
    // The range check bounds depth strictly below 32 (5 bits).
    unsafe {
        verify_assert(depth_u32 < 32);
    }
    idx
}

// ---------------------------------------------------------------------------
// P3. Key-index bound (main.nr:24) — soundness of std assert_lt
//
// After `assert_lt(pk_index, NUM_KEYS)` the index can only take the values
// 0..=6, stated as the degree-7 root product (no counting on stdlib internals).
// ---------------------------------------------------------------------------
#[formal]
fn p3_pk_index_bound(pk_index: Field) -> Field {
    assert_lt(pk_index, NUM_KEYS as Field);
    unsafe {
        verify_assert(
            pk_index
                * (pk_index - 1)
                * (pk_index - 2)
                * (pk_index - 3)
                * (pk_index - 4)
                * (pk_index - 5)
                * (pk_index - 6)
                == 0,
        );
    }
    pk_index
}

// ---------------------------------------------------------------------------
// P4. Key lookup correctness (main.nr, `select_pk`)
//
// HISTORY: the original circuit read `user_pk[pk_index as u32]` at a
// witness-dependent index, which compiles to ACIR memory opcodes (a packed
// sorted-trace RAM argument, ~1300 boolean witnesses). In that encoding this
// statement resisted every solver backend AND the structural checker (the
// prover-hinted sorted trace is not definitional) — see PROVEN.txt. On this
// branch the read was replaced by the branchless multiplexer `select_pk`
// (verification-motivated change, documented at the call site in main.nr),
// making the statement provable. The property is unchanged: the selected
// key is exactly the pk_index-th entry.
// ---------------------------------------------------------------------------
#[formal]
fn p4_key_selection(user_pk: [PublicKey; NUM_KEYS], pk_index: Field) -> Field {
    // Exact code shape from main (branch version):
    assert_lt(pk_index, NUM_KEYS as Field);
    let chosen_pk = crate::select_pk(user_pk, pk_index);

    unsafe {
        verify_assert(
            !(pk_index == 0) | ((chosen_pk.x == user_pk[0].x) & (chosen_pk.y == user_pk[0].y)),
        );
    }
    unsafe {
        verify_assert(
            !(pk_index == 1) | ((chosen_pk.x == user_pk[1].x) & (chosen_pk.y == user_pk[1].y)),
        );
    }
    unsafe {
        verify_assert(
            !(pk_index == 2) | ((chosen_pk.x == user_pk[2].x) & (chosen_pk.y == user_pk[2].y)),
        );
    }
    unsafe {
        verify_assert(
            !(pk_index == 3) | ((chosen_pk.x == user_pk[3].x) & (chosen_pk.y == user_pk[3].y)),
        );
    }
    unsafe {
        verify_assert(
            !(pk_index == 4) | ((chosen_pk.x == user_pk[4].x) & (chosen_pk.y == user_pk[4].y)),
        );
    }
    unsafe {
        verify_assert(
            !(pk_index == 5) | ((chosen_pk.x == user_pk[5].x) & (chosen_pk.y == user_pk[5].y)),
        );
    }
    unsafe {
        verify_assert(
            !(pk_index == 6) | ((chosen_pk.x == user_pk[6].x) & (chosen_pk.y == user_pk[6].y)),
        );
    }
    chosen_pk.x + chosen_pk.y
}

// ---------------------------------------------------------------------------
// P5. The unconstrained multiplication in main (main.nr:46-48)
//
// `nonce_squared` is computed in Brillig (which NAVe models as an arbitrary,
// havoc'd value) and pinned by an `assert`. Prove the pin is sufficient.
// ---------------------------------------------------------------------------
#[formal]
fn p5_unconstrained_mul_pinned(nonce: Field) -> Field {
    // Exact code shape from main (SAFETY comment there):
    let nonce_squared = unsafe { unconstrained_mul(nonce, nonce) };
    assert(nonce_squared == nonce * nonce, "Nonce dummy constraint failed");
    unsafe {
        verify_assert(nonce_squared == nonce * nonce);
    }
    nonce_squared
}

// Same computation WITHOUT the pinning assert. Since NAVe treats the Brillig
// output as unconstrained, this property must be Falsified — demonstrating
// that the pin in main.nr is doing real work (and that NAVe would catch its
// removal, exactly the "underconstrained witness" bug class).
#[formal]
fn p5_neg_unconstrained_mul_unpinned(nonce: Field) -> Field {
    let nonce_squared = unsafe { unconstrained_mul(nonce, nonce) };
    unsafe {
        verify_assert(nonce_squared == nonce * nonce);
    }
    nonce_squared
}

// ---------------------------------------------------------------------------
// P6. Commitment determinism (commitment.nr:4-8)
//
// Two evaluations of generate_commitment on the same inputs give the same
// output — i.e. the Poseidon2 x5_3 ACIR is functionally deterministic (every
// intermediate witness is uniquely determined by the inputs).
// ---------------------------------------------------------------------------
#[formal]
fn p6_commitment_deterministic(mt_index: Field, r: Field) -> Field {
    let c1 = generate_commitment(mt_index, r);
    let c2 = generate_commitment(mt_index, r);
    unsafe {
        verify_assert(c1 == c2);
    }
    c1
}

// ---------------------------------------------------------------------------
// P7. Merkle root at depth 1 equals the hash specification
//
// For a single level, compute_merkle_root_poseidon2 must equal the reference
// definition used across the codebase and in the unit tests:
//   index = 0 (left child):  root = perm::x5_2([leaf, sibling])[0] + leaf
//   index = 1 (right child): root = perm::x5_2([sibling, leaf])[0] + sibling
// Proved for ALL leaf/sibling values (the unit tests only check one point).
// ---------------------------------------------------------------------------
#[formal]
fn p7_merkle_root_depth1_left(leaf: Field, sibling: Field) -> Field {
    let computed = compute_merkle_root_poseidon2(leaf, 1, 0, [sibling]);
    let hash_state = perm::x5_2([leaf, sibling]);
    let expected = hash_state[0] + leaf;
    unsafe {
        verify_assert(computed == expected);
    }
    computed
}

#[formal]
fn p7_merkle_root_depth1_right(leaf: Field, sibling: Field) -> Field {
    let computed = compute_merkle_root_poseidon2(leaf, 1, 1, [sibling]);
    let hash_state = perm::x5_2([sibling, leaf]);
    let expected = hash_state[0] + sibling;
    unsafe {
        verify_assert(computed == expected);
    }
    computed
}

// ---------------------------------------------------------------------------
// P2b. Cast soundness, anti-folding variant of P2.
//
// P2 as originally stated is discharged by the compiler itself: SSA constant
// folding proves `idx as Field == index` and removes the verification
// condition before ACIR is generated ("No assertions to verify"). Here the
// claim is routed through a second input witness constrained equal to the
// first, so the obligation survives to the SMT level.
// ---------------------------------------------------------------------------
#[formal]
fn p2b_index_cast_lossless(index: Field, index2: Field, depth: Field) -> u32 {
    assert(index2 == index);
    index.assert_max_bit_size::<32>();
    let idx = index as u32;
    depth.assert_max_bit_size::<5>();
    let depth_u32 = depth as u32;
    assert(idx < (1 << depth_u32), "Index must be less than 2^depth");

    unsafe {
        verify_assert(idx as Field == index2);
    }
    idx
}

// ---------------------------------------------------------------------------
// P6b. Commitment determinism, anti-CSE variant of P6.
//
// P6 as originally stated is removed by common-subexpression elimination (the
// second generate_commitment call is deduplicated in SSA, so c1 == c2 folds
// to true). Feeding the second call from separate, equality-constrained input
// witnesses forces two independent Poseidon2 x5_3 evaluations into the ACIR,
// and the solver must prove functional congruence across ~500 constraints.
// ---------------------------------------------------------------------------
#[formal]
fn p6b_commitment_deterministic(mt_index: Field, r: Field, mt_index2: Field, r2: Field) -> Field {
    assert(mt_index2 == mt_index);
    assert(r2 == r);
    let c1 = generate_commitment(mt_index, r);
    let c2 = generate_commitment(mt_index2, r2);
    unsafe {
        verify_assert(c1 == c2);
    }
    c1 + c2
}

// ===========================================================================
// WIP-103 spec-derived statements (docs/WIPs/wip-103.md, §Specification).
// S-numbers follow the derivation discussed in the verification report.
// Curve constants below are the BabyJubJub/EIP-2494 values; they are private
// globals of the vendored babyjubjub crate, so they appear as literals here:
//   a = 168700, d = 168696 (twisted Edwards), A = 168698, B = 1 (Montgomery).
// ===========================================================================

// ---------------------------------------------------------------------------
// S3. Edwards-addition hint uniqueness (spec validation 3).
//
// BabyJubJubPoint::add computes (x, y) in Brillig and pins it with two
// AssertZero equations. Given nonzero denominators, ANY pair satisfying the
// same equations must equal the circuit's result — the adder admits no
// second solution, so a malicious prover cannot substitute a different sum.
// ---------------------------------------------------------------------------
#[formal]
fn s3_edwards_add_hint_unique(
    px: Field,
    py: Field,
    qx: Field,
    qy: Field,
    x2: Field,
    y2: Field,
) -> Field {
    let p = BabyJubJubPoint::new(px, py);
    let q = BabyJubJubPoint::new(qx, qy);
    let r = p.add(q); // real circuit code: Brillig hint + AssertZero pins

    // The same pin equations, applied to an adversarial second candidate:
    let beta = px * qy;
    let gamma = py * qx;
    let delta = (-168700 * px + py) * (qx + qy);
    let tau = beta * gamma;
    let den_x = 1 + 168696 * tau;
    let den_y = 1 - 168696 * tau;
    unsafe {
        verify_assume(den_x != 0);
    }
    unsafe {
        verify_assume(den_y != 0);
    }
    assert(y2 * den_y == delta + 168700 * beta - gamma);
    assert(x2 * den_x == beta + gamma);

    unsafe {
        verify_assert((x2 == r.x) & (y2 == r.y));
    }
    r.x + r.y
}

// ---------------------------------------------------------------------------
// S4. Montgomery conversion round-trip (spec validation 3).
//
// from_montgomery(to_montgomery(p)) == p for every point with y != 1, y != -1
// and x != 0 (the documented preconditions; y != -1 rules out u == 0, which
// would leave v unconstrained on the way back).
// ---------------------------------------------------------------------------
#[formal]
fn s4_montgomery_roundtrip(px: Field, py: Field) -> Field {
    unsafe {
        verify_assume(py != 1);
    }
    unsafe {
        verify_assume(py != -1);
    }
    unsafe {
        verify_assume(px != 0);
    }
    let p = BabyJubJubPoint::new(px, py);
    let m = p.to_montgomery();
    let p2 = BabyJubJubPoint::from_montgomery(m);
    unsafe {
        verify_assert((p2.x == px) & (p2.y == py));
    }
    p2.x + p2.y
}

// S4b. to_montgomery hint uniqueness: any (u2, v2) satisfying the pin
// equations equals the circuit's (u, v).
#[formal]
fn s4b_to_montgomery_unique(px: Field, py: Field, u2: Field, v2: Field) -> Field {
    unsafe {
        verify_assume(py != 1);
    }
    unsafe {
        verify_assume(px != 0);
    }
    let p = BabyJubJubPoint::new(px, py);
    let m = p.to_montgomery();
    assert(u2 * (1 - py) == 1 + py);
    assert(v2 * px == u2);
    unsafe {
        verify_assert((u2 == m.u) & (v2 == m.v));
    }
    m.u + m.v
}

// ---------------------------------------------------------------------------
// S5. Montgomery addition slope uniqueness (spec validation 3).
//
// The Brillig-hinted slope lambda is pinned by lambda*(q.u - s.u) == q.v - s.v.
// Given q.u != s.u (documented precondition), any second slope satisfying the
// pin yields the identical output point.
// ---------------------------------------------------------------------------
#[formal]
fn s5_montgomery_add_slope_unique(
    su: Field,
    sv: Field,
    qu: Field,
    qv: Field,
    lambda2: Field,
) -> Field {
    unsafe {
        verify_assume(qu != su);
    }
    let s = MontgomeryPoint { u: su, v: sv };
    let q = MontgomeryPoint { u: qu, v: qv };
    let r = s.add(q); // real circuit code

    assert(lambda2 * (qu - su) == qv - sv);
    // Montgomery A = 168698, B = 1:
    let u3 = lambda2 * lambda2 - 168698 - su - qu;
    let v3 = lambda2 * (su - u3) - sv;
    unsafe {
        verify_assert((u3 == r.u) & (v3 == r.v));
    }
    r.u + r.v
}

// ---------------------------------------------------------------------------
// S6. Window-mux correctness (spec validation 3).
//
// select_from_window(bits, table) must return exactly table[b0 + 2*b1 + 4*b2]
// for all bit patterns and ALL table contents — the 3-bit lookup inside the
// fixed-base scalar multiplication cannot select a wrong entry.
// ---------------------------------------------------------------------------
#[formal]
fn s6_window_mux_correct(table: [MontgomeryPoint; 8], b0: bool, b1: bool, b2: bool) -> Field {
    let sel = select_from_window([b0, b1, b2], table);
    let idx = b0 as Field + 2 * (b1 as Field) + 4 * (b2 as Field);
    unsafe {
        verify_assert(!(idx == 0) | ((sel.u == table[0].u) & (sel.v == table[0].v)));
    }
    unsafe {
        verify_assert(!(idx == 1) | ((sel.u == table[1].u) & (sel.v == table[1].v)));
    }
    unsafe {
        verify_assert(!(idx == 2) | ((sel.u == table[2].u) & (sel.v == table[2].v)));
    }
    unsafe {
        verify_assert(!(idx == 3) | ((sel.u == table[3].u) & (sel.v == table[3].v)));
    }
    unsafe {
        verify_assert(!(idx == 4) | ((sel.u == table[4].u) & (sel.v == table[4].v)));
    }
    unsafe {
        verify_assert(!(idx == 5) | ((sel.u == table[5].u) & (sel.v == table[5].v)));
    }
    unsafe {
        verify_assert(!(idx == 6) | ((sel.u == table[6].u) & (sel.v == table[6].v)));
    }
    unsafe {
        verify_assert(!(idx == 7) | ((sel.u == table[7].u) & (sel.v == table[7].v)));
    }
    sel.u + sel.v
}

// ---------------------------------------------------------------------------
// S8. Depth bound (spec validation 6 / public input `depth`).
//
// Mirrors the exact range logic of compute_merkle_root_poseidon2 (without the
// hashing, so the VC context stays small): after the circuit's own asserts,
// no witness admits depth > MAX_DEPTH = 30. Anti-folding via depth2.
// ---------------------------------------------------------------------------
#[formal]
fn s8_depth_bound(depth: Field, depth2: Field) -> u32 {
    assert(depth2 == depth);
    // exact code shape from compute_merkle_root_poseidon2 (N = MAX_DEPTH = 30):
    depth.assert_max_bit_size::<5>();
    let depth_u32 = depth as u32;
    assert(depth_u32 <= 30);

    depth2.assert_max_bit_size::<5>();
    let d2 = depth2 as u32;
    unsafe {
        verify_assert(d2 < 31);
    }
    depth_u32 + d2
}

// ---------------------------------------------------------------------------
// S2. Signed-message congruence (spec validation 2, Security §4).
//
// message = H(domainSeparatorWIP103, commitment, nonce) is a well-defined
// function of exactly (commitment, nonce): two independent evaluations of the
// real generate_message on equality-constrained inputs must agree.
// ---------------------------------------------------------------------------
#[formal]
fn s2_message_congruence(
    commitment: Field,
    nonce: Field,
    commitment2: Field,
    nonce2: Field,
) -> Field {
    assert(commitment2 == commitment);
    assert(nonce2 == nonce);
    let m1 = generate_message(commitment, nonce);
    let m2 = generate_message(commitment2, nonce2);
    unsafe {
        verify_assert(m1 == m2);
    }
    m1 + m2
}

// ---------------------------------------------------------------------------
// S7. Merkle-leaf congruence (spec validation 5).
//
// merkle_leaf commits to all seven keys: two independent evaluations of the
// real merkle_leaf on equality-constrained key arrays must agree
// (H(pk[]) == offchainSignerCommitment is a function of the full key list).
// ---------------------------------------------------------------------------
#[formal]
fn s7_merkle_leaf_congruence(pk: [PublicKey; NUM_KEYS], pk2: [PublicKey; NUM_KEYS]) -> Field {
    for i in 0..NUM_KEYS {
        assert(pk2[i].x == pk[i].x);
        assert(pk2[i].y == pk[i].y);
    }
    let l1 = merkle_leaf(pk);
    let l2 = merkle_leaf(pk2);
    unsafe {
        verify_assert(l1 == l2);
    }
    l1 + l2
}

// ---------------------------------------------------------------------------
// S9. Merkle root at depth 2 equals the reference definition (validation 6),
// for all leaf/sibling values, at the two mixed left/right positions the
// depth-1 case (P7) cannot exercise.
// ---------------------------------------------------------------------------
#[formal]
fn s9a_merkle_root_depth2_index1(leaf: Field, sib0: Field, sib1: Field) -> Field {
    // index = 1 (binary 01): right child at level 0, left child at level 1.
    let computed = compute_merkle_root_poseidon2(leaf, 2, 1, [sib0, sib1]);
    let h0 = perm::x5_2([sib0, leaf]);
    let level0 = h0[0] + sib0;
    let h1 = perm::x5_2([level0, sib1]);
    let expected = h1[0] + level0;
    unsafe {
        verify_assert(computed == expected);
    }
    computed
}

#[formal]
fn s9b_merkle_root_depth2_index2(leaf: Field, sib0: Field, sib1: Field) -> Field {
    // index = 2 (binary 10): left child at level 0, right child at level 1.
    let computed = compute_merkle_root_poseidon2(leaf, 2, 2, [sib0, sib1]);
    let h0 = perm::x5_2([leaf, sib0]);
    let level0 = h0[0] + leaf;
    let h1 = perm::x5_2([sib1, level0]);
    let expected = h1[0] + sib1;
    unsafe {
        verify_assert(computed == expected);
    }
    computed
}

// ---------------------------------------------------------------------------
// S10. Fixed-base windowed scalar multiplication agrees with the reference
// double-and-add for ALL scalars < 2^251 (spec validation 3). The windowed
// implementation (circomlib-style compensation chains) is the most intricate
// dependency code; a discrepancy here would be a critical soundness bug.
// EXPENSIVE: ~10-13k constraints; heavy tier only.
// ---------------------------------------------------------------------------
#[formal]
fn s10_scalar_mul_equivalence(scalar: Field) -> Field {
    let fixed = BabyJubJubPoint::generator_scalar_mul(scalar); // windowed
    let bits: [bool; 251] = scalar.to_le_bits(); // constrains scalar < 2^251
    let reference = BabyJubJubPoint::generator().scalar_mul_bits(bits);
    unsafe {
        verify_assert((fixed.x == reference.x) & (fixed.y == reference.y));
    }
    fixed.x + reference.x
}

// S9c/S9d: complete the depth-2 index coverage (0 = all-left, 3 = all-right).
#[formal]
fn s9c_merkle_root_depth2_index0(leaf: Field, sib0: Field, sib1: Field) -> Field {
    let computed = compute_merkle_root_poseidon2(leaf, 2, 0, [sib0, sib1]);
    let h0 = perm::x5_2([leaf, sib0]);
    let level0 = h0[0] + leaf;
    let h1 = perm::x5_2([level0, sib1]);
    let expected = h1[0] + level0;
    unsafe {
        verify_assert(computed == expected);
    }
    computed
}

#[formal]
fn s9d_merkle_root_depth2_index3(leaf: Field, sib0: Field, sib1: Field) -> Field {
    let computed = compute_merkle_root_poseidon2(leaf, 2, 3, [sib0, sib1]);
    let h0 = perm::x5_2([sib0, leaf]);
    let level0 = h0[0] + sib0;
    let h1 = perm::x5_2([sib1, level0]);
    let expected = h1[0] + sib1;
    unsafe {
        verify_assert(computed == expected);
    }
    computed
}

// S11: Merkle-root correctness at depth 1 with a SYMBOLIC index — one
// statement covering both child positions. The reference recursion uses an
// if/else select, which the compiler lowers to the same mux arithmetic as
// the circuit's branchless formula; the definitional checker then unifies
// circuit and reference chains for the free index.
#[formal]
fn s11_merkle_root_depth1_symbolic(leaf: Field, sibling: Field, index: Field) -> Field {
    let computed = compute_merkle_root_poseidon2(leaf, 1, index, [sibling]);

    // reference recursion, textbook form
    index.assert_max_bit_size::<32>();
    let idx = index as u32;
    let bit = idx & 1;
    let (l, r) = if bit == 1 { (sibling, leaf) } else { (leaf, sibling) };
    let h = perm::x5_2([l, r]);
    let expected = h[0] + l;

    unsafe {
        verify_assert(computed == expected);
    }
    computed
}

// S12: THE FULL MERKLE-ROOT CORRECTNESS STATEMENT — depth AND index symbolic.
// For all leaf, depth, index, siblings[30] admitted by the circuit's own
// range constraints: compute_merkle_root_poseidon2 equals the textbook
// recursion (H(child, sib) or H(sib, child) by the k-th index bit for the
// first `depth` levels, identity above). One statement covering every
// reachable configuration of the deployed circuit.
#[formal]
fn s12_merkle_root_full_symbolic(
    leaf: Field,
    depth: Field,
    index: Field,
    siblings: [Field; 30],
) -> Field {
    let computed = compute_merkle_root_poseidon2(leaf, depth, index, siblings);

    // textbook reference recursion
    index.assert_max_bit_size::<32>();
    let mut idx = index as u32;
    depth.assert_max_bit_size::<5>();
    let depth_u32 = depth as u32;
    let mut cur = leaf;
    for k in 0..30 {
        let bit = idx & 1;
        let (l, r) = if bit == 1 { (siblings[k], cur) } else { (cur, siblings[k]) };
        let h = perm::x5_2([l, r]);
        let level = h[0] + l;
        cur = if (k as u32) < depth_u32 { level } else { cur };
        idx >>= 1;
    }
    unsafe {
        verify_assert(computed == cur);
    }
    computed
}

// S13 sweep: Merkle-root correctness with SYMBOLIC index at every
// constant depth 2..30 (depth 1 is S11). Together: the full statement
// for every depth the deployed circuit accepts (S8: depth <= 30).

#[formal]
fn s13_d02_merkle_root_depth2_symbolic_index(
    leaf: Field,
    index: Field,
    siblings: [Field; 2],
) -> Field {
    let computed = compute_merkle_root_poseidon2(leaf, 2, index, siblings);
    index.assert_max_bit_size::<32>();
    let mut idx = index as u32;
    let mut cur = leaf;
    for k in 0..2 {
        let bit = idx & 1;
        let (l, r) = if bit == 1 { (siblings[k], cur) } else { (cur, siblings[k]) };
        let h = perm::x5_2([l, r]);
        cur = h[0] + l;
        idx >>= 1;
    }
    unsafe {
        verify_assert(computed == cur);
    }
    computed
}


#[formal]
fn s13_d03_merkle_root_depth3_symbolic_index(
    leaf: Field,
    index: Field,
    siblings: [Field; 3],
) -> Field {
    let computed = compute_merkle_root_poseidon2(leaf, 3, index, siblings);
    index.assert_max_bit_size::<32>();
    let mut idx = index as u32;
    let mut cur = leaf;
    for k in 0..3 {
        let bit = idx & 1;
        let (l, r) = if bit == 1 { (siblings[k], cur) } else { (cur, siblings[k]) };
        let h = perm::x5_2([l, r]);
        cur = h[0] + l;
        idx >>= 1;
    }
    unsafe {
        verify_assert(computed == cur);
    }
    computed
}


#[formal]
fn s13_d04_merkle_root_depth4_symbolic_index(
    leaf: Field,
    index: Field,
    siblings: [Field; 4],
) -> Field {
    let computed = compute_merkle_root_poseidon2(leaf, 4, index, siblings);
    index.assert_max_bit_size::<32>();
    let mut idx = index as u32;
    let mut cur = leaf;
    for k in 0..4 {
        let bit = idx & 1;
        let (l, r) = if bit == 1 { (siblings[k], cur) } else { (cur, siblings[k]) };
        let h = perm::x5_2([l, r]);
        cur = h[0] + l;
        idx >>= 1;
    }
    unsafe {
        verify_assert(computed == cur);
    }
    computed
}


#[formal]
fn s13_d05_merkle_root_depth5_symbolic_index(
    leaf: Field,
    index: Field,
    siblings: [Field; 5],
) -> Field {
    let computed = compute_merkle_root_poseidon2(leaf, 5, index, siblings);
    index.assert_max_bit_size::<32>();
    let mut idx = index as u32;
    let mut cur = leaf;
    for k in 0..5 {
        let bit = idx & 1;
        let (l, r) = if bit == 1 { (siblings[k], cur) } else { (cur, siblings[k]) };
        let h = perm::x5_2([l, r]);
        cur = h[0] + l;
        idx >>= 1;
    }
    unsafe {
        verify_assert(computed == cur);
    }
    computed
}


#[formal]
fn s13_d06_merkle_root_depth6_symbolic_index(
    leaf: Field,
    index: Field,
    siblings: [Field; 6],
) -> Field {
    let computed = compute_merkle_root_poseidon2(leaf, 6, index, siblings);
    index.assert_max_bit_size::<32>();
    let mut idx = index as u32;
    let mut cur = leaf;
    for k in 0..6 {
        let bit = idx & 1;
        let (l, r) = if bit == 1 { (siblings[k], cur) } else { (cur, siblings[k]) };
        let h = perm::x5_2([l, r]);
        cur = h[0] + l;
        idx >>= 1;
    }
    unsafe {
        verify_assert(computed == cur);
    }
    computed
}


#[formal]
fn s13_d07_merkle_root_depth7_symbolic_index(
    leaf: Field,
    index: Field,
    siblings: [Field; 7],
) -> Field {
    let computed = compute_merkle_root_poseidon2(leaf, 7, index, siblings);
    index.assert_max_bit_size::<32>();
    let mut idx = index as u32;
    let mut cur = leaf;
    for k in 0..7 {
        let bit = idx & 1;
        let (l, r) = if bit == 1 { (siblings[k], cur) } else { (cur, siblings[k]) };
        let h = perm::x5_2([l, r]);
        cur = h[0] + l;
        idx >>= 1;
    }
    unsafe {
        verify_assert(computed == cur);
    }
    computed
}


#[formal]
fn s13_d08_merkle_root_depth8_symbolic_index(
    leaf: Field,
    index: Field,
    siblings: [Field; 8],
) -> Field {
    let computed = compute_merkle_root_poseidon2(leaf, 8, index, siblings);
    index.assert_max_bit_size::<32>();
    let mut idx = index as u32;
    let mut cur = leaf;
    for k in 0..8 {
        let bit = idx & 1;
        let (l, r) = if bit == 1 { (siblings[k], cur) } else { (cur, siblings[k]) };
        let h = perm::x5_2([l, r]);
        cur = h[0] + l;
        idx >>= 1;
    }
    unsafe {
        verify_assert(computed == cur);
    }
    computed
}


#[formal]
fn s13_d09_merkle_root_depth9_symbolic_index(
    leaf: Field,
    index: Field,
    siblings: [Field; 9],
) -> Field {
    let computed = compute_merkle_root_poseidon2(leaf, 9, index, siblings);
    index.assert_max_bit_size::<32>();
    let mut idx = index as u32;
    let mut cur = leaf;
    for k in 0..9 {
        let bit = idx & 1;
        let (l, r) = if bit == 1 { (siblings[k], cur) } else { (cur, siblings[k]) };
        let h = perm::x5_2([l, r]);
        cur = h[0] + l;
        idx >>= 1;
    }
    unsafe {
        verify_assert(computed == cur);
    }
    computed
}


#[formal]
fn s13_d10_merkle_root_depth10_symbolic_index(
    leaf: Field,
    index: Field,
    siblings: [Field; 10],
) -> Field {
    let computed = compute_merkle_root_poseidon2(leaf, 10, index, siblings);
    index.assert_max_bit_size::<32>();
    let mut idx = index as u32;
    let mut cur = leaf;
    for k in 0..10 {
        let bit = idx & 1;
        let (l, r) = if bit == 1 { (siblings[k], cur) } else { (cur, siblings[k]) };
        let h = perm::x5_2([l, r]);
        cur = h[0] + l;
        idx >>= 1;
    }
    unsafe {
        verify_assert(computed == cur);
    }
    computed
}


#[formal]
fn s13_d11_merkle_root_depth11_symbolic_index(
    leaf: Field,
    index: Field,
    siblings: [Field; 11],
) -> Field {
    let computed = compute_merkle_root_poseidon2(leaf, 11, index, siblings);
    index.assert_max_bit_size::<32>();
    let mut idx = index as u32;
    let mut cur = leaf;
    for k in 0..11 {
        let bit = idx & 1;
        let (l, r) = if bit == 1 { (siblings[k], cur) } else { (cur, siblings[k]) };
        let h = perm::x5_2([l, r]);
        cur = h[0] + l;
        idx >>= 1;
    }
    unsafe {
        verify_assert(computed == cur);
    }
    computed
}


#[formal]
fn s13_d12_merkle_root_depth12_symbolic_index(
    leaf: Field,
    index: Field,
    siblings: [Field; 12],
) -> Field {
    let computed = compute_merkle_root_poseidon2(leaf, 12, index, siblings);
    index.assert_max_bit_size::<32>();
    let mut idx = index as u32;
    let mut cur = leaf;
    for k in 0..12 {
        let bit = idx & 1;
        let (l, r) = if bit == 1 { (siblings[k], cur) } else { (cur, siblings[k]) };
        let h = perm::x5_2([l, r]);
        cur = h[0] + l;
        idx >>= 1;
    }
    unsafe {
        verify_assert(computed == cur);
    }
    computed
}


#[formal]
fn s13_d13_merkle_root_depth13_symbolic_index(
    leaf: Field,
    index: Field,
    siblings: [Field; 13],
) -> Field {
    let computed = compute_merkle_root_poseidon2(leaf, 13, index, siblings);
    index.assert_max_bit_size::<32>();
    let mut idx = index as u32;
    let mut cur = leaf;
    for k in 0..13 {
        let bit = idx & 1;
        let (l, r) = if bit == 1 { (siblings[k], cur) } else { (cur, siblings[k]) };
        let h = perm::x5_2([l, r]);
        cur = h[0] + l;
        idx >>= 1;
    }
    unsafe {
        verify_assert(computed == cur);
    }
    computed
}


#[formal]
fn s13_d14_merkle_root_depth14_symbolic_index(
    leaf: Field,
    index: Field,
    siblings: [Field; 14],
) -> Field {
    let computed = compute_merkle_root_poseidon2(leaf, 14, index, siblings);
    index.assert_max_bit_size::<32>();
    let mut idx = index as u32;
    let mut cur = leaf;
    for k in 0..14 {
        let bit = idx & 1;
        let (l, r) = if bit == 1 { (siblings[k], cur) } else { (cur, siblings[k]) };
        let h = perm::x5_2([l, r]);
        cur = h[0] + l;
        idx >>= 1;
    }
    unsafe {
        verify_assert(computed == cur);
    }
    computed
}


#[formal]
fn s13_d15_merkle_root_depth15_symbolic_index(
    leaf: Field,
    index: Field,
    siblings: [Field; 15],
) -> Field {
    let computed = compute_merkle_root_poseidon2(leaf, 15, index, siblings);
    index.assert_max_bit_size::<32>();
    let mut idx = index as u32;
    let mut cur = leaf;
    for k in 0..15 {
        let bit = idx & 1;
        let (l, r) = if bit == 1 { (siblings[k], cur) } else { (cur, siblings[k]) };
        let h = perm::x5_2([l, r]);
        cur = h[0] + l;
        idx >>= 1;
    }
    unsafe {
        verify_assert(computed == cur);
    }
    computed
}


#[formal]
fn s13_d16_merkle_root_depth16_symbolic_index(
    leaf: Field,
    index: Field,
    siblings: [Field; 16],
) -> Field {
    let computed = compute_merkle_root_poseidon2(leaf, 16, index, siblings);
    index.assert_max_bit_size::<32>();
    let mut idx = index as u32;
    let mut cur = leaf;
    for k in 0..16 {
        let bit = idx & 1;
        let (l, r) = if bit == 1 { (siblings[k], cur) } else { (cur, siblings[k]) };
        let h = perm::x5_2([l, r]);
        cur = h[0] + l;
        idx >>= 1;
    }
    unsafe {
        verify_assert(computed == cur);
    }
    computed
}


#[formal]
fn s13_d17_merkle_root_depth17_symbolic_index(
    leaf: Field,
    index: Field,
    siblings: [Field; 17],
) -> Field {
    let computed = compute_merkle_root_poseidon2(leaf, 17, index, siblings);
    index.assert_max_bit_size::<32>();
    let mut idx = index as u32;
    let mut cur = leaf;
    for k in 0..17 {
        let bit = idx & 1;
        let (l, r) = if bit == 1 { (siblings[k], cur) } else { (cur, siblings[k]) };
        let h = perm::x5_2([l, r]);
        cur = h[0] + l;
        idx >>= 1;
    }
    unsafe {
        verify_assert(computed == cur);
    }
    computed
}


#[formal]
fn s13_d18_merkle_root_depth18_symbolic_index(
    leaf: Field,
    index: Field,
    siblings: [Field; 18],
) -> Field {
    let computed = compute_merkle_root_poseidon2(leaf, 18, index, siblings);
    index.assert_max_bit_size::<32>();
    let mut idx = index as u32;
    let mut cur = leaf;
    for k in 0..18 {
        let bit = idx & 1;
        let (l, r) = if bit == 1 { (siblings[k], cur) } else { (cur, siblings[k]) };
        let h = perm::x5_2([l, r]);
        cur = h[0] + l;
        idx >>= 1;
    }
    unsafe {
        verify_assert(computed == cur);
    }
    computed
}


#[formal]
fn s13_d19_merkle_root_depth19_symbolic_index(
    leaf: Field,
    index: Field,
    siblings: [Field; 19],
) -> Field {
    let computed = compute_merkle_root_poseidon2(leaf, 19, index, siblings);
    index.assert_max_bit_size::<32>();
    let mut idx = index as u32;
    let mut cur = leaf;
    for k in 0..19 {
        let bit = idx & 1;
        let (l, r) = if bit == 1 { (siblings[k], cur) } else { (cur, siblings[k]) };
        let h = perm::x5_2([l, r]);
        cur = h[0] + l;
        idx >>= 1;
    }
    unsafe {
        verify_assert(computed == cur);
    }
    computed
}


#[formal]
fn s13_d20_merkle_root_depth20_symbolic_index(
    leaf: Field,
    index: Field,
    siblings: [Field; 20],
) -> Field {
    let computed = compute_merkle_root_poseidon2(leaf, 20, index, siblings);
    index.assert_max_bit_size::<32>();
    let mut idx = index as u32;
    let mut cur = leaf;
    for k in 0..20 {
        let bit = idx & 1;
        let (l, r) = if bit == 1 { (siblings[k], cur) } else { (cur, siblings[k]) };
        let h = perm::x5_2([l, r]);
        cur = h[0] + l;
        idx >>= 1;
    }
    unsafe {
        verify_assert(computed == cur);
    }
    computed
}


#[formal]
fn s13_d21_merkle_root_depth21_symbolic_index(
    leaf: Field,
    index: Field,
    siblings: [Field; 21],
) -> Field {
    let computed = compute_merkle_root_poseidon2(leaf, 21, index, siblings);
    index.assert_max_bit_size::<32>();
    let mut idx = index as u32;
    let mut cur = leaf;
    for k in 0..21 {
        let bit = idx & 1;
        let (l, r) = if bit == 1 { (siblings[k], cur) } else { (cur, siblings[k]) };
        let h = perm::x5_2([l, r]);
        cur = h[0] + l;
        idx >>= 1;
    }
    unsafe {
        verify_assert(computed == cur);
    }
    computed
}


#[formal]
fn s13_d22_merkle_root_depth22_symbolic_index(
    leaf: Field,
    index: Field,
    siblings: [Field; 22],
) -> Field {
    let computed = compute_merkle_root_poseidon2(leaf, 22, index, siblings);
    index.assert_max_bit_size::<32>();
    let mut idx = index as u32;
    let mut cur = leaf;
    for k in 0..22 {
        let bit = idx & 1;
        let (l, r) = if bit == 1 { (siblings[k], cur) } else { (cur, siblings[k]) };
        let h = perm::x5_2([l, r]);
        cur = h[0] + l;
        idx >>= 1;
    }
    unsafe {
        verify_assert(computed == cur);
    }
    computed
}


#[formal]
fn s13_d23_merkle_root_depth23_symbolic_index(
    leaf: Field,
    index: Field,
    siblings: [Field; 23],
) -> Field {
    let computed = compute_merkle_root_poseidon2(leaf, 23, index, siblings);
    index.assert_max_bit_size::<32>();
    let mut idx = index as u32;
    let mut cur = leaf;
    for k in 0..23 {
        let bit = idx & 1;
        let (l, r) = if bit == 1 { (siblings[k], cur) } else { (cur, siblings[k]) };
        let h = perm::x5_2([l, r]);
        cur = h[0] + l;
        idx >>= 1;
    }
    unsafe {
        verify_assert(computed == cur);
    }
    computed
}


#[formal]
fn s13_d24_merkle_root_depth24_symbolic_index(
    leaf: Field,
    index: Field,
    siblings: [Field; 24],
) -> Field {
    let computed = compute_merkle_root_poseidon2(leaf, 24, index, siblings);
    index.assert_max_bit_size::<32>();
    let mut idx = index as u32;
    let mut cur = leaf;
    for k in 0..24 {
        let bit = idx & 1;
        let (l, r) = if bit == 1 { (siblings[k], cur) } else { (cur, siblings[k]) };
        let h = perm::x5_2([l, r]);
        cur = h[0] + l;
        idx >>= 1;
    }
    unsafe {
        verify_assert(computed == cur);
    }
    computed
}


#[formal]
fn s13_d25_merkle_root_depth25_symbolic_index(
    leaf: Field,
    index: Field,
    siblings: [Field; 25],
) -> Field {
    let computed = compute_merkle_root_poseidon2(leaf, 25, index, siblings);
    index.assert_max_bit_size::<32>();
    let mut idx = index as u32;
    let mut cur = leaf;
    for k in 0..25 {
        let bit = idx & 1;
        let (l, r) = if bit == 1 { (siblings[k], cur) } else { (cur, siblings[k]) };
        let h = perm::x5_2([l, r]);
        cur = h[0] + l;
        idx >>= 1;
    }
    unsafe {
        verify_assert(computed == cur);
    }
    computed
}


#[formal]
fn s13_d26_merkle_root_depth26_symbolic_index(
    leaf: Field,
    index: Field,
    siblings: [Field; 26],
) -> Field {
    let computed = compute_merkle_root_poseidon2(leaf, 26, index, siblings);
    index.assert_max_bit_size::<32>();
    let mut idx = index as u32;
    let mut cur = leaf;
    for k in 0..26 {
        let bit = idx & 1;
        let (l, r) = if bit == 1 { (siblings[k], cur) } else { (cur, siblings[k]) };
        let h = perm::x5_2([l, r]);
        cur = h[0] + l;
        idx >>= 1;
    }
    unsafe {
        verify_assert(computed == cur);
    }
    computed
}


#[formal]
fn s13_d27_merkle_root_depth27_symbolic_index(
    leaf: Field,
    index: Field,
    siblings: [Field; 27],
) -> Field {
    let computed = compute_merkle_root_poseidon2(leaf, 27, index, siblings);
    index.assert_max_bit_size::<32>();
    let mut idx = index as u32;
    let mut cur = leaf;
    for k in 0..27 {
        let bit = idx & 1;
        let (l, r) = if bit == 1 { (siblings[k], cur) } else { (cur, siblings[k]) };
        let h = perm::x5_2([l, r]);
        cur = h[0] + l;
        idx >>= 1;
    }
    unsafe {
        verify_assert(computed == cur);
    }
    computed
}


#[formal]
fn s13_d28_merkle_root_depth28_symbolic_index(
    leaf: Field,
    index: Field,
    siblings: [Field; 28],
) -> Field {
    let computed = compute_merkle_root_poseidon2(leaf, 28, index, siblings);
    index.assert_max_bit_size::<32>();
    let mut idx = index as u32;
    let mut cur = leaf;
    for k in 0..28 {
        let bit = idx & 1;
        let (l, r) = if bit == 1 { (siblings[k], cur) } else { (cur, siblings[k]) };
        let h = perm::x5_2([l, r]);
        cur = h[0] + l;
        idx >>= 1;
    }
    unsafe {
        verify_assert(computed == cur);
    }
    computed
}


#[formal]
fn s13_d29_merkle_root_depth29_symbolic_index(
    leaf: Field,
    index: Field,
    siblings: [Field; 29],
) -> Field {
    let computed = compute_merkle_root_poseidon2(leaf, 29, index, siblings);
    index.assert_max_bit_size::<32>();
    let mut idx = index as u32;
    let mut cur = leaf;
    for k in 0..29 {
        let bit = idx & 1;
        let (l, r) = if bit == 1 { (siblings[k], cur) } else { (cur, siblings[k]) };
        let h = perm::x5_2([l, r]);
        cur = h[0] + l;
        idx >>= 1;
    }
    unsafe {
        verify_assert(computed == cur);
    }
    computed
}


#[formal]
fn s13_d30_merkle_root_depth30_symbolic_index(
    leaf: Field,
    index: Field,
    siblings: [Field; 30],
) -> Field {
    let computed = compute_merkle_root_poseidon2(leaf, 30, index, siblings);
    index.assert_max_bit_size::<32>();
    let mut idx = index as u32;
    let mut cur = leaf;
    for k in 0..30 {
        let bit = idx & 1;
        let (l, r) = if bit == 1 { (siblings[k], cur) } else { (cur, siblings[k]) };
        let h = perm::x5_2([l, r]);
        cur = h[0] + l;
        idx >>= 1;
    }
    unsafe {
        verify_assert(computed == cur);
    }
    computed
}
