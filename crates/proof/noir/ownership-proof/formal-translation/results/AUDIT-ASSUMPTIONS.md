# AUDIT-ASSUMPTIONS — UF abstraction of the full `main` circuit (piece C)

Audience: a human auditor deciding how much weight to give the
"PROVEN OVER UF-ABSTRACTION" section of [PROVEN.txt](PROVEN.txt). This file
lists every assumption, every added axiom, and every meta-level claim that
the machine check does NOT cover — i.e. exactly the places where an auditor
should spend time. Produced 2026-07-23.

Two dump generations exist (the circuit changed mid-campaign, see §3a):

| prefix | encoding | status |
|---|---|---|
| `mainmux.*` | **current branch**: `select_pk` branchless mux, ZERO ACIR memory opcodes | **authoritative batch** |
| `mainuf.*` | pre-change: dynamic `user_pk[pk_index]` read via the ACIR RAM construction | historical ("pre-change encoding"); identical verdicts on every statement both batches share |

## 1. What this batch is

The `main` of the WIP-103 ownership-proof circuit (package
`ownership-proof-formal-main`, two `verify_assert` VCs added, otherwise the
code deployed on this branch) was dumped by NAVe to SMT-LIB (`QF_FF`, BN254
scalar field; current dump: 78 703 witnesses / 29 647 assertions; backend
header `ff-gb`). The tool
[`tools/uf_abstract.py --main`](../tools/uf_abstract.py) then:

1. identified four regions of the constraint system structurally —
   COMMIT (Poseidon2 x5_3 of the commitment), MSG (Poseidon2 x5_3 of the
   signed message), V (the entire BabyJubJub EdDSA verification), MERKLE
   (leaf hash x5_16 + 30 levels x5_2, fused with the index routing);
2. DELETED all of their internal constraints (27 918 of 29 643 polynomial/
   boolean ones), keeping the remaining 1 725 constraints + 4
   non-polynomial ones (the VC activation-literal implications) verbatim —
   the kept residual includes the `assert_lt(pk_index,7)` limb machinery,
   the **select_pk multiplexer equations**, the M1/M2 gadget chains, the
   return equation and the gate pins;
3. emitted per-statement query files whose only additions are (a) a negated
   property + `(check-sat)`, and (b) in the CHAIN file only, three
   Ackermann functionality axioms (quoted in §4).

UNSAT of such a query means: the *plumbing* property holds for every
witness assignment and for EVERY possible function in place of the deleted
cones. It deliberately says nothing about what the cones compute.

## 2. Trust base (ordered by leverage)

| # | Component | What you trust it for |
|---|---|---|
| 1 | NAVe ACIR→SMT translation (alpha, unaudited) | the dump faithfully encodes the compiled circuit |
| 2 | Noir compiler fork beta.22 | the compiled ACIR is what production (beta.11 pin, identical sources, patched vendored deps — see PROVEN.txt [C4]) deploys |
| 3 | cvc5 1.3.4 (GPL build) | every `unsat`/`sat` verdict |
| 4 | `tools/uf_abstract.py --main` (~600 lines reviewed Python) | cone extraction correctness — see §3, the main audit surface |
| 5 | `tools/definitional_checker.py` parser (shared) | polynomial parsing of the dump |
| 6 | `tools/model_builder.py` | NOTHING — it only *searches* for control models; every model it finds is re-checked by cvc5 on a fully-pinned file (`sat` there implies `sat` of the unpinned query) |

HISTORICAL note (RAM argument): the pre-change encoding contained the ACIR
memory construction for the `user_pk[pk_index]` read (sorted-trace
permutation argument, ~1300 boolean witnesses, `_m_*` variables and
address/read implications). In the pre-change batch those implications were
kept verbatim and the read outputs (w549/w551) were V's pk boundary — the
RAM argument itself was never abstracted or relied on beyond "the read
outputs are SOME values". **Eliminated on this branch by the select_pk
change**: the current dump contains zero memory opcodes, so no RAM-related
trust item remains.

## 3. Cone-extraction claims an auditor should verify

These are META-claims: the SMT solver never sees them; they are enforced by
the tool with hard aborts, and the extraction report
([logs/mainmux-uf-abstraction.log](logs/mainmux-uf-abstraction.log))
records them. If any is wrong, statements OB / MB / GW lose their intended
meaning (soundness of the UNSAT verdicts is NOT affected — see §5).
Witness names below are from the current (`mainmux`) dump.

1. **COMMIT cone** = 329 constraints; the only non-internal witnesses it
   touches are `w21` (= `mt_index`), `w52` (= `commitment_r`) and its
   output triple `w19804 w19805 w19806`. The WIP-103-001 domain separator
   `DS_C_CS` is compiler-folded into the cone's constants (it is NOT an
   argument witness). The commitment value is the SUM of the triple — the
   compiler never materializes it as one witness.
2. **MSG cone** = 329 constraints, discovered by definitional growth from
   the three prelude rows that read the commit triple + `w2` (= `nonce`);
   guarded by (a) equal constraint count with COMMIT and (b) identical
   quadratic-skeleton profile (same permutation, different folded domain
   separator). Outputs: triple `w21716 w21717 w21718` (the signed message,
   again as a sum).
3. **V cone** = 12 664 constraints; boundary inputs exactly
   `w578` (pk.x), `w579` (pk.y) — the two `select_pk` mux outputs — plus
   the auxiliary `w577` (see §3a), `w18` (s), `w19 w20` (r0, r1) and the
   MSG output triple. It contains the x5_8 challenge hash, both scalar
   ladders, the subgroup check, and all internal bit decompositions.
4. **Gate shape deviation (important):** the compiled circuit contains NO
   boolean `is_valid` witness. The Noir compiler folded
   `assert(is_valid)` into two CONSTANT PINS on the final point
   coordinates: `w11401 = 0`, `w11402 = 1` — i.e. "the 8-cofactor-cleared
   verification point equals the BabyJubJub identity (0,1)", which is
   exactly the boolean the source computes with `is_identity()`. The same
   folding produced the subgroup-check pins `w3262 = 0`, `w3263 = 1`.
   These four pin constraints are pulled OUT of the cone and kept (they
   are the gate wiring); their witnesses are V's outputs. GATE-WIRING
   is therefore stated over the coordinate pair, not over a boolean.
5. **Closure**: no kept constraint (and no tail text) references any of
   the 27 629 cone-internal witnesses. Tool-enforced, abort on violation.
6. **EdDSA satellites stay in the base**: a handful of tiny gadget
   components that read ONLY boundary inputs (pk not-identity check, R/pk
   on-curve checks, the s range-check limbs) are disconnected from the V
   cluster and were KEPT, not deleted. Keeping original constraints is
   sound (the base is strictly stronger); an auditor should just be aware
   the abstracted base still asserts them.
7. **MERKLE region deleted coarsely** (14 601 constraints): with a
   symbolic index the 31 permutations fuse with the routing into one blob,
   and the root-equality constraint sits inside it. Consequently NOTHING
   in this batch claims anything about the Merkle path — Merkle-root
   correctness is covered separately (PROVEN.txt [S12*], [B1] [B2]).
8. The two x5_3 cones are **never axiom-paired with each other**: their
   folded domain separators differ, so "equal inputs ⇒ equal outputs"
   between them would be UNSOUND. The tool adds no inter-cone axioms at
   all in this batch. (The legacy `uf_abstract.py` mode pairs cones by
   arity alone; that is safe only when all cones are the same permutation
   with identical folded constants, as in the B1/B2 dumps. The --main mode
   does not reuse that pairing.)

### 3a. The select_pk boundary (new on this branch)

The dynamic key read was replaced (verification-motivated change, comment
block at the call site in `src/main.nr`) by a branchless multiplexer:
selector bits `s_i = (pk_index == i)`, `x = Σ s_i·user_pk[i].x`,
`y = Σ s_i·user_pk[i].y`. In the compiled dump:

- 7 equality-gadget pairs derive the selector bools (`w543 w545 ... w555`)
  from `w17` (= pk_index);
- `pk.y = w579` is one 7-term selector sum; for x the compiler fused the
  curve constant a = 168700 into three partial sums (`w20742-4`) and
  emitted BOTH `w577 = a·pk.x` (consumed directly by the on-curve check)
  and `w578 = a⁻¹·(a·pk.x) = pk.x`. Both `w577` and `w578` are therefore
  mux→V boundary witnesses; the KEPT mux equations tie `w577 = a·w578`
  through the shared partials. The tool identifies pk.x as the
  recombination with coefficient product 1 (hard abort otherwise).
- **All mux equations are KEPT** (never abstracted): the solver sees the
  full selector algebra in every query.

**Assumption to audit**: `select_pk` is exact — the mux output equals
`user_pk[pk_index]` — ONLY for `pk_index ∈ {0..6}`; outside that range all
selectors are 0 and the mux would yield (0,0) rather than trapping. This
is guaranteed in-circuit by `assert_lt(pk_index, 7)`, machine-proven to
confine pk_index to {0..6} ([P3] at component scale; the same limb
machinery is kept verbatim in this batch's residual, and statement M1
re-states the bound at main scale). The selector pattern itself is the
same as `select_from_window`, whose exactness is proven as [S6]. Note the
statements in THIS batch treat pk.x/pk.y as opaque boundary values — none
of them depends on mux exactness; the mux-lookup correctness statement
(P4's successor — RESOLVED: proven by ff-split on 2026-07-23, all 7 VCs in 855 s; see PROVEN.txt [P4])
is a separate obligation outside this batch.

## 4. The complete list of added axioms

Statement files M1, M2, OUTPUT-BINDING, GATE-WIRING contain **zero** added
axioms — only the original (partly-abstracted) constraint system plus one
negated property. The CHAIN file adds exactly three Ackermann functionality
axioms over fresh constants (`ufc_* ufm_* ufv_*`), one per cone copy:

```smt
(assert (=> (and (= w21 w21) (= w52 w52))
            (and (= ufc_0 w19804) (= ufc_1 w19805) (= ufc_2 w19806))))
(assert (=> (and (= ufc_0 w19804) (= ufc_1 w19805) (= ufc_2 w19806) (= w2 w2))
            (and (= ufm_0 w21716) (= ufm_1 w21717) (= ufm_2 w21718))))
(assert (=> (and (= w578 w578) (= w579 w579) (= w18 w18) (= w19 w19) (= w20 w20)
                 (= w577 w577)
                 (= ufm_0 w21716) (= ufm_1 w21717) (= ufm_2 w21718))
            (and (= ufv_0 w3262) (= ufv_1 w3263) (= ufv_2 w11401) (= ufv_3 w11402))))
```

Reading: `ufc = H_C(mt_index, r)`, `ufm = H_M(ufc, nonce)`,
`ufv = V(pk.x, pk.y, s, r0, r1, msg)` — fresh applications of the SAME
(uninterpreted) functions the deleted cones compute, tied to the circuit's
applications by "equal arguments ⇒ equal results". Every axiom is satisfied
by interpreting the fresh outputs as the deleted code's actual values, so
they are implied by functionality of the deleted cones and by nothing more.
Auditor check: the pairing lists above must match the extraction report's
argument/output lists element-wise (the NEG-CHAIN control corrupts exactly
one pairing and must — and does — flip the verdict to sat).

## 5. Soundness arguments (one paragraph each)

- **Deletion is over-approximating.** Every model of the original system
  is a model of the abstracted one, so UNSAT of `abstracted ∧ ¬P` implies
  `original ⊨ P`. A wrong cone boundary can therefore never manufacture a
  false theorem; it can only (a) make a query trivially/vacuously provable
  by deleting the wiring the statement talks about — excluded per statement
  by the negative controls and the SAT probe — or (b) change what the
  statement MEANS (§3 is the guard against that).
- **Ackermann axioms.** Satisfied by the intended interpretation (fresh
  outputs := actual cone outputs); adding satisfied-by-construction
  implications preserves every original model, so the over-approximation
  argument still applies.
- **A-fortiori subset proofs.** `M2-pin-min` proves UNSAT over a SUBSET of
  the kept constraints (header + the verbatim pin equation). Removing
  constraints only enlarges the model set, so the full system inherits the
  verdict.
- **Controls via pinned models.** For the sat side, `model_builder.py`
  constructs an explicit witness assignment (propagation + digit/limb
  rules), verifies every assert in exact arithmetic, and cvc5 then answers
  `sat` on the query augmented with the full assignment — which implies
  `sat` of the un-augmented query. The controls do not rest on the Python
  code being correct, only on cvc5.
- **Activation literals.** Files with plain `(check-sat)` DROP the four
  NAVe actlit implications (otherwise one would need the side argument
  that every model extends to an actlit valuation); the two files that
  replay NAVe's own VCs (`M1`, `M2-actlit`) keep them and use
  `check-sat-assuming`, exactly like NAVe.

## 6. What is deliberately NOT proven here

- **Any property of the hash/EdDSA functions themselves**: collision
  resistance, preimage resistance, EdDSA unforgeability, "V accepts only
  valid signatures", correctness of the scalar ladders, the subgroup
  check's semantics — V is an arbitrary function in this model. The
  statements only pin down the *wiring*: which witnesses feed the cones,
  and that acceptance is forced.
- **select_pk lookup exactness** (the mux output equals the pk_index-th
  key) — the mux equations are present in the residual but no statement
  in this batch asserts their exactness; that statement is now PROVEN
  (ff-split, 855 s, all 7 VCs — PROVEN.txt [P4]); it was formerly open as
  to be discharged separately (now definitional-checker-shaped, unlike the
  old RAM encoding).
- **That the folded constants are the spec's domain separators.** Inside
  the abstraction the DS constants are invisible (deleted with the cones).
  That the commitment/message hashes use the WIP-103 separators is
  component-level evidence: PROVEN.txt [C1]-[C3] (byte checks) and
  [S1*]/[S2*] (the cones are well-defined functions, checker-proven).
- **Merkle-root binding at main level** (`computed_root == root` sits in
  the deleted MERKLE blob) — covered by [S12*], [B1], [B2] at component
  level instead.
- **Satisfiability of the ORIGINAL (unabstracted) circuit.** The repo's
  Prover.toml is stale (PROVEN.txt [C5]); no machine-checked witness of
  the full circuit exists in this campaign. The non-vacuity probe here is
  about the ABSTRACTED base (sat, §7) — the original system's constraints
  are a superset, and a valid signature witness is needed to instantiate
  them (mathematically routine, not machine-checked here).
- **M2's original actlit VC is compiler-discharged**: the Noir SSA
  optimizer folded `verify_assert(nonce_squared == nonce*nonce)` (which
  follows the identical `assert`) to constant true — the dump literally
  pins the VC witness `w78702 := 1`. The `M2-actlit` UNSAT therefore
  certifies only the folding (weakest evidence class, cf. PROVEN.txt
  "DISCHARGED BY THE COMPILER"). The semantic content is instead proven as
  `M2-pin`: the Brillig output witness `w18877` equals `w2·w2` in every
  satisfying assignment, from the verbatim pin constraint.

## 7. Verdicts (current `mainmux` batch; cvc5 1.3.4, flags from the dump
header; the pre-change `mainuf` batch produced identical verdicts on every
shared statement — see PROVEN.txt and the two logs)

| statement | file (results/smt2/) | verdict | time |
|---|---|---|---|
| M1 `pk_index ∈ {0..6}` in full main | `mainmux.M1.UF-ABSTRACTED.UNSOLVED.smt2.gz` | **NOT ESTABLISHED** within budget (gb: bad_alloc at 12 GiB, 730 s; split: timeout 1800 s; same on the pre-change dump) — its two controls DID conclude sat; proven at component scale as [P3] | — |
| M2, actlit form (compiler-discharged) | `mainmux.M2-actlit.UF-ABSTRACTED.smt2.gz` | unsat | 0.3 s |
| M2, semantic pin form, minimal base | `mainmux.M2-pin-min.UF-ABSTRACTED.smt2` | unsat | 0.02 s |
| M2, semantic pin form, FULL base (`:ff-solver split`) | `mainmux.M2-pin.UF-ABSTRACTED.ff-split.smt2.gz` | unsat | 95.7 s |
| OUTPUT BINDING `w53 = Σ commit-triple` | `mainmux.OUTPUT-BINDING.UF-ABSTRACTED.smt2.gz` | unsat | 1.3 s |
| GATE WIRING `(w11401,w11402) = (0,1)` | `mainmux.GATE-WIRING.UF-ABSTRACTED.smt2.gz` | unsat | 1.3 s |
| CHAIN (message binding, end to end) | `mainmux.CHAIN.UF-ABSTRACTED.smt2.gz` | unsat | 1.9 s |
| non-vacuity probe (abstracted base sat) | `mainmux.SAT-PROBE.UF-ABSTRACTED.PINNED.smt2.gz` | sat | 1.4 s |
| NEG-M1-wire (corrupt VC wiring) | `mainmux.NEG-M1-wire...PINNED.smt2.gz` | sat, 1.9 s | control ok |
| NEG-M1-claim (false claim, pk=6) | `mainmux.NEG-M1-claim...PINNED.smt2.gz` | sat, 1.9 s | control ok |
| NEG-M2 / NEG-M2-min (pin removed) | `mainmux.NEG-M2*...smt2[.gz]` | sat, 1.9 s / 0.02 s | control ok |
| NEG-OB (wrong output wiring) | `mainmux.NEG-OB...PINNED.smt2.gz` | sat, 1.9 s | control ok |
| NEG-GW (gate pins removed) | `mainmux.NEG-GW...PINNED.smt2.gz` | sat, 1.9 s | control ok |
| NEG-CHAIN (corrupt axiom pairing) | `mainmux.NEG-CHAIN...PINNED.smt2.gz` | sat, 1.4 s | control ok |

## 8. Reproduction

```bash
# dump (from a copy of ownership-proof-formal-main outside the repo):
nave formal-verify --backend ff-gb --debug-smt-file    # kill after check-sat appears

# abstraction + all statement/control files (handles both the select_pk
# and the historical RAM encodings):
python3 tools/uf_abstract.py out.smt2 OUTDIR --main --inputs 54 --name mainmux

# discharge (per file):
cvc5 -q --no-interactive --lang smt2 --produce-models --incremental FILE

# sat-side controls (model construction + cvc5 recheck):
python3 tools/model_builder.py OUTDIR/mainmux.NEG-....smt2 <seeds>  # emits .PINNED.smt2
cvc5 ... OUTDIR/mainmux.NEG-....PINNED.smt2                         # must print sat
```

Pre-existing campaign caveats (PROVEN.txt header) apply unchanged:
verdicts are "machine-checked modulo toolchain correctness"; the verified
object is the circuit as compiled by Noir beta.22.

## Final residual item (M1 closure, 2026-07-23)

- **Per-instance compilation of `assert_lt` in `main`**: the in-context bound
  `pk_index in {0..6}` is machine-proven for the standalone gadget ([P3] in
  PROVEN.txt) but not re-proven for the specific instance compiled inside
  `main` (QF_FF attempts memory-/time-bound at 12-80 GiB; closed at the
  user's direction). The residual assumption an auditor should check: the
  compiler emits constraints for the in-main instance that are at least as
  strong as the standalone compilation of the same source pattern. All
  observed in-context optimizations during this campaign strengthened
  rather than weakened obligations (see the compiler-discharge notes for
  P2/P6).
