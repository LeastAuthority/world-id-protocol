//! FORMAL-VERIFICATION COPY of the WIP-103 ownership-proof circuit.
//! NOT the production circuit — that lives at crates/proof/noir/ownership-proof/src.
//!
//! Relationship to production: the four circuit modules below and the `main`
//! function body are verbatim copies (keep them diffable!). The only additions
//! in this file are (a) the `formal_harness` module holding all `#[formal]`
//! property functions and (b) the three specially-named unconstrained
//! functions that NAVe intercepts at the ACIR level. See README.md in this
//! package, and ../results/PROVEN.txt for which properties are proven.

pub(crate) mod constants;
pub(crate) mod types;
pub(crate) mod commitment;
pub(crate) mod merkle_proof;
// NAVe formal verification harness: component-level verification conditions,
// checked by `nave formal-verify` (they are NOT part of the proving circuit).
pub(crate) mod formal_harness;

/// NAVe intercepts calls to these specially-named unconstrained functions at
/// the ACIR level and turns them into SMT verification conditions / assumptions.
pub(crate) unconstrained fn verify_assert(b: bool) {
    assert(b);
}

pub(crate) unconstrained fn verify_print<T>(value: T) -> T {
    value
}

/// NAVe assumption: constrains the SMT context without creating a proof
/// obligation (used for stating preconditions of harness properties).
pub(crate) unconstrained fn verify_assume(b: bool) {
    assert(b);
}

use commitment::{generate_commitment, generate_message};
use constants::{MAX_DEPTH, NUM_KEYS};
use eddsa_poseidon2::verify_eddsa_poseidon2;
use merkle_proof::{compute_merkle_root_poseidon2, merkle_leaf};
use std::field::bn254::assert_lt;
use types::{OwnershipProofInputs, OwnershipProofOutputs};

pub fn main(
    root: pub Field,
    depth: pub Field,
    nonce: pub Field,
    inputs: OwnershipProofInputs<MAX_DEPTH, NUM_KEYS>,
) -> pub OwnershipProofOutputs {
    // 1. Generate query commitment & signed message
    let commitment = generate_commitment(inputs.merkle_proof.mt_index, inputs.commitment_r); // the commitment is the output being proven
    let message = generate_message(commitment, nonce); // the message is the query which the authenticator signs

    // 2. Verify sk/pk by verifying a signature to a known message
    assert_lt(inputs.pk_index, NUM_KEYS as Field);
    let chosen_pk = inputs.user_pk[inputs.pk_index as u32];

    let is_valid = verify_eddsa_poseidon2(
        chosen_pk.x,
        chosen_pk.y,
        inputs.query_s,
        inputs.query_r,
        message,
    );
    assert(is_valid, "Invalid signature");

    // 3. Compute and verify merkle proof
    let merkle_leaf = merkle_leaf(inputs.user_pk);
    let computed_root = compute_merkle_root_poseidon2(
        merkle_leaf,
        depth,
        inputs.merkle_proof.mt_index,
        inputs.merkle_proof.siblings,
    );
    assert(computed_root == root, "Merkle proof verification failed");

    // SAFETY: The multiplication is constrained below, this is just to emulate the signal hash coming from Circom/Semaphore
    let nonce_squared = unsafe { unconstrained_mul(nonce, nonce) };
    assert(nonce_squared == nonce * nonce, "Nonce dummy constraint failed");

    OwnershipProofOutputs { commitment: commitment }
}

unconstrained fn unconstrained_mul(a: Field, b: Field) -> Field {
    a * b
}
