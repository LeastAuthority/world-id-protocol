# Formal Translation of the Ownership-Proof Circuit (Noir → ACIR → SMT-LIB)

This directory contains a working **NAVe + cvc5** formal-verification setup for
the WIP-103 ownership-proof Noir circuit in [`../src`](../src). NAVe
([blockhouse-sec/nave](https://github.com/blockhouse-sec/nave), paper:
arXiv:2601.09372) is currently the only public Noir-specific formal bridge:
the circuit is compiled to ACIR by NAVe's forked Noir compiler, translated to
**SMT-LIB (`QF_FF` over the BN254 scalar field / `QF_NIA`)**, and verification
conditions are discharged with **cvc5** (finite-field solver, Gröbner-basis
and split strategies) — complemented here by a structural checker for the
statements SMT solvers cannot reach (take-aways 6-8).

**Status: CAMPAIGN COMPLETE (2026-07-23).** The entire circuit translates to
SMT-LIB with zero unsupported opcodes (strict mode); every stated
verification condition has a terminal disposition (proven / compiler-
discharged / closed-with-evidence / documented residual assumption — see
[results/PROVEN.txt](results/PROVEN.txt), final section). The residual trust
base is enumerated in
[results/AUDIT-ASSUMPTIONS.md](results/AUDIT-ASSUMPTIONS.md).

---

## 1. Toolchain

| Component | Version / source |
|---|---|
| NAVe | [`blockhouse-sec/nave`](https://github.com/blockhouse-sec/nave) @ `c99d0655` (2026-07-01), `nave 1.0.0-beta.9` |
| Noir compiler (inside NAVe) | fork `blockhouse-sec/noir` tag `nave-v1.0.0-beta.22` (= Noir 1.0.0-beta.22 + `#[formal]` attribute + `verify_assert` interception) |
| cvc5 | 1.3.4 **GPL build** (`cvc5-Linux-x86_64-static-gpl.zip`) — the non-GPL builds lack CoCoALib and cannot solve `QF_FF` |
| Backends | `ff-gb` (QF_FF, `:ff-solver gb`), `ff-split` (QF_FF, `:ff-solver split`), `int` (QF_NIA with explicit `mod p`) |

Setup (no root required):

```bash
# cvc5 with finite-field support (must be the *-gpl build), on PATH as `cvc5`
curl -sLO https://github.com/cvc5/cvc5/releases/download/cvc5-1.3.4/cvc5-Linux-x86_64-static-gpl.zip
unzip cvc5-Linux-x86_64-static-gpl.zip && ln -s $PWD/cvc5-Linux-x86_64-static-gpl/bin/cvc5 ~/.local/bin/cvc5

# NAVe
git clone https://github.com/blockhouse-sec/nave && cd nave && cargo build --release
```

How NAVe is used (from inside a Noir package directory):

```bash
nave formal-verify [--backend ff-gb|ff-split|int] [--verbose info] [--debug-smt-file] [--check-execution]
```

- Properties are written in the Noir source as `unsafe { verify_assert(<bool expr>); }`
  where `unconstrained fn verify_assert(b: bool) { assert(b); }` is declared in the
  crate. NAVe intercepts the resulting ACIR `BrilligCall` by function name and turns
  each call into an SMT query: **UNSAT ⇒ `Verified`** (property holds for *all*
  inputs), **SAT ⇒ `Falsified`** + counterexample model.
- Additional entry points are marked `#[formal]` and verified as separate circuits.
- `--debug-smt-file` tees the full SMT-LIB stream to `out.smt2` (one file per
  checked function, overwritten — hence the one-function-per-package layout below).
- `--check-execution` instead asserts the concrete `Prover.toml` inputs and checks
  the whole constraint system is satisfiable (SAT ⇒ "Passed").
- **NAVe sets no solver time limit** — wrap invocations in `timeout(1)`.

## 2. Layout of this directory

Every subdirectory has its own README with full detail; start here, descend
as needed.

| Path | Content |
|---|---|
| `ownership-proof-translation/` | **Pristine copy** of the circuit (byte-identical `src/` to `../src`) used for the full-circuit SMT-LIB dump — see its README |
| `ownership-proof-formal/` | Circuit copy + [`src/formal_harness.nr`](ownership-proof-formal/src/formal_harness.nr) holding **all** `#[formal]` property statements (P1–P7, P2b/P6b, S2–S10), each documented inline — see its README |
| `ownership-proof-formal-main/` | Circuit copy with two `verify_assert` VCs **inside `main`** (full-circuit-context experiment) — see its README |
| `vendor/` | The Noir dependencies at the pinned production tags, minimally patched for NAVe's beta.22 frontend — see `vendor/README.md` for patch categories and the fidelity argument |
| `vendor-patches.diff` | Full `diff -ruN` of `vendor/` against the pristine pinned upstream sources — the complete audit trail |
| `results/PROVEN.txt` | **Authoritative log of every proven / falsified / discharged / open statement** — read this first |
| `results/AUDIT-ASSUMPTIONS.md` | Audit surface of the whole-main UF-abstraction batch (piece C): every added axiom, every cone-extraction meta-claim, and what is deliberately NOT proven |
| `results/README.md` | How to interpret the logs, the SMT-LIB files, and verdict semantics |
| `results/smt2/`, `results/logs/` | Per-property SMT-LIB artifacts and solver reports; incl. the full-circuit dump `ownership_proof_full_circuit.ff-gb.smt2` |
| `tools/` | The fleet-orchestration scripts (job runner, harness splitter, live dashboard, seed sweep) + operational lessons — see `tools/README.md` |

Note on running: nargo/NAVe package discovery walks **up** to the top-most
`Nargo.toml`, so these nested packages cannot be run in place under
`../Nargo.toml`. Copy `ownership-proof-*` together with `vendor/` to a
directory outside the repository (or into a temp dir) and run
`nave formal-verify` from inside the package copy.

## 3. The translation artifact

`results/smt2/ownership_proof_full_circuit.ff-gb.smt2` is the complete SMT-LIB
translation of the production circuit (`main` with `MAX_DEPTH = 30`,
`NUM_KEYS = 7`):

- logic `QF_FF`, sort `FF = (_ FiniteField 21888242871839275222246405745257275088548364400416034343698204186575808495617)` (BN254 scalar field)
- **79 152 witness constants**, **30 185 assertions** — Poseidon2 permutations
  (x5_2 ×30 Merkle levels, x5_3 ×2, x5_8, x5_16), the full BabyJubJub EdDSA
  verification (subgroup check, fixed-base windowed generator multiplication,
  variable-base double-and-add), bit decompositions/range checks encoded as
  boolean field witnesses with `ff.bitsum`, the `idx & 1` AND, and the
  `user_pk[pk_index]` memory reads.

Every ACIR opcode of the circuit was translated in **strict mode** (no skipped
or havoc'd constrained opcode). The only unmodelled parts are Brillig *hint*
functions (field inversions inside EC formulas, `unconstrained_mul`), which
NAVe soundly treats as unconstrained values — all of them are pinned by
`AssertZero` constraints in the circuit (the compute-then-constrain pattern),
and P5 below demonstrates NAVe detects removal of such a pin.

## 4. Verification conditions and results

**The authoritative, always-current outcome list is
[results/PROVEN.txt](results/PROVEN.txt)** — exact quantified statements,
preconditions, backends, and solve times. The summary below is as of
2026-07-22. All properties are stated in
[`ownership-proof-formal/src/formal_harness.nr`](ownership-proof-formal/src/formal_harness.nr)
and proved about the **compiled ACIR of the actual circuit code** (the
harness calls the real functions, it does not re-state them). Statements
`S2…S10` were derived from the WIP-103 spec's seven MUST-validations
(`docs/WIPs/wip-103.md`).

**PROVEN** (cvc5 UNSAT — holds for *all* inputs; at least one backend, most
by several, seconds each):

| # | Statement | Spec clause |
|---|---|---|
| P1 (×3) | branchless Merkle sibling swap is exactly the conditional swap; `idx & 1` boolean | validation 6 |
| P2b | `Field → u32` Merkle-index cast is lossless after the range assert | validation 6 |
| S8 | no witness with `depth > 30` | validation 6 |
| P3 | after `assert_lt`: `pk_index ∈ {0,…,6}` | validation 4 |
| P5 | Brillig `nonce_squared` fully pinned by the `main.nr:48` assert | (impl. safety) |
| S3 | Edwards-adder hint uniquely determined (no second sum exists) | validation 3 |
| S4/S4b | Montgomery conversions round-trip + hint uniqueness | validation 3 |
| S5 | Montgomery addition-slope hint uniquely determined | validation 3 |
| S6 (×8) | window mux selects exactly `table[b0+2b1+4b2]`, all cases | validation 3 |

**Negative controls behaved** (deliberately-false claims Falsified with
concrete counterexample models): P1⁻, P5⁻ — the pipeline detects the
underconstrained-witness bug class it is meant to catch.

**Discharged by the compiler** (SSA folding/CSE removed the obligation before
ACIR; weaker evidence class): P2, P6 — re-stated as P2b/P6b so a genuine SMT
obligation exists.

**Structurally resistant to SMT solvers** (documented negative capability
result — every backend at 32 GiB, plus a 188-variant seed/order/strategy
portfolio, failed; see PROVEN.txt): the Poseidon2 congruence family and the
ACIR memory-op key lookup (P4). **Subsequently PROVEN by structural
induction instead** (tools/definitional_checker.py, take-aways 7-8): S1/P6b,
S2, S7 (hash congruences), P7/S9 (Merkle root == textbook recursion, depths
1-2, all index positions), S11 (depth 1, symbolic index) and — the complete
theorem — **S12: Merkle-root correctness with BOTH depth and index symbolic
over the full 30-level array**, covering every configuration the deployed
circuit accepts (verified twice, ~2 min per run) — corroborated instance by
instance by **S13**: all 29 constant-depth (2..30) symbolic-index instances
proven, 0.4-11.3 s each. Negative controls (corrupted dumps) correctly
fail. Still open: P4, S10, M1.

**Full-circuit context**: inlined, M1/M2 inside the whole ~30k-constraint
`main` are beyond cvc5 on this hardware under QF_FF (>100 GB memory; int
fits in 2 GB but has not converged). **UF-abstracting the full main**
(2026-07-23, `tools/uf_abstract.py --main`: the commitment/message Poseidon
cones and the ENTIRE EdDSA verification cone deleted — strictly
over-approximating — with the plumbing kept verbatim) made main-level
theorems solver-checkable in seconds: U1 (the nonce_squared pin = M2's
content; its NAVe actlit form turned out compiler-discharged), U2 (the
public commitment output = the commitment cone's output on
(mt_index, commitment_r)), U3 (message binding: the circuit accepts only if
V(pk, s, R, H_M(H_C(mt_index, r), nonce)) accepts, for EVERY function
triple), U4 (the accept gate: the compiler folds `assert(is_valid)` into
two constant pins forcing the verification point to the identity). Six
negative controls all behave; see `results/AUDIT-ASSUMPTIONS.md` for the
complete audit surface. M1 (pk_index bound in-main) still resists the
QF_FF route even abstracted (the bn254 `assert_lt` bit machinery — same
wall as component-level P3, which int settles in seconds).

**Execution check**: superseded — the repo's `Prover.toml` fixture is stale
(PROVEN.txt [C5]); dependency fidelity is instead established by the
cross-stack execution probe [C4].

Headline take-aways:

1. **The soundness-critical arithmetic tricks of the Merkle path are machine-verified**
   (P1, P2b): the branchless swap and the `Field → u32` cast cannot misbehave for any
   witness the ACIR admits.
2. **The `assert_lt` key-index bound is machine-verified** (P3): no witness with
   `pk_index ∉ {0..6}` satisfies the circuit, so the dynamic key lookup cannot be
   driven out of bounds.
3. **NAVe's havoc-Brillig model has bite** (P5/P5⁻): removing the
   `nonce_squared == nonce * nonce` pin flips the verdict from Verified to
   Falsified with a concrete exploit model — exactly the "underconstrained
   witness" bug class this setup is meant to catch.
4. **Some properties are discharged by the compiler, not the solver** (P2, P6):
   SSA constant-folding/CSE removes the obligation before ACIR. The `*b`
   variants re-state them so a genuine SMT proof exists. This is an important
   methodological caveat when writing `verify_assert` specs.
5. **Backend choice matters, and follows the property's theory**: bit/range
   logic (`idx & 1`, `assert_lt`, casts) is instant for `int` and hopeless
   for the field backends; pure field algebra (EC hint uniqueness,
   cancellation) is instant for `ff-gb`/`ff-split` and hopeless for `int`
   (QF_NIA lacks native no-zero-divisors reasoning); multilinear selection
   logic (the window mux) fell only to `ff-gb`. Run the portfolio, never a
   single backend — a proof's difficulty is a property of the encoding, not
   the statement.
6. **The scalability frontier is memory, not time**: every Poseidon2
   congruence VC (two permutations + equality) exhausted 32 GiB under QF_FF
   within minutes-to-hours, and the full-circuit context exceeded 100 GB.
   A 188-variant seed/order/strategy portfolio produced zero verdicts,
   showing the blowup is structural, not search luck. Statements containing
   a full hash permutation should be considered out of scope for cvc5's
   current finite-field solver.
7. **…but congruence statements don't need a solver at all**: a hash
   permutation compiles to a straight-line chain of *definitions* (each
   witness uniquely determined by a linear-in-it equation), so determinism
   and two-chain congruence are provable by structural induction — see
   `tools/definitional_checker.py`, which settled the whole family (S1/P6b,
   S2, S7, and the Merkle-root correctness statements P7 and S9 at depths
   1–2, all index positions) in seconds each. Use the SMT solver for
   *search* problems (counterexamples, range logic, algebraic uniqueness);
   use structural induction for *functionality* claims about big
   deterministic sub-circuits.
8. **Interesting fact — the method genuinely detects underconstrainedness,
   demonstrated on a real (harmless) instance**: while proving the
   fully-symbolic Merkle statement, the determinism check refused to close
   and thereby surfaced that the deployed circuit contains ~950 witnesses
   that are *genuinely not functions of the inputs*: for every inactive tree
   level (level k with `depth <= k`), the compiled `idx >>= 1` split
   `(active_k) => idx = 2*q + b` leaves `q` and `b` only range-constrained —
   a prover may fill them with arbitrary values and the proof still
   verifies. This is exactly the "underconstrained witness" bug class that
   has broken production ZK systems; here it is **provably harmless**: the
   checker machine-verifies that every occurrence of these free digits is
   multiplied by a factor that is identically zero whenever they are free,
   so they cannot influence the root, the commitment, or any assert (the
   consequence is merely non-unique witness vectors, which is irrelevant for
   soundness). The checker reports this honestly as "DETERMINISTIC *modulo
   quarantined free hints*" instead of claiming full determinism — had the
   freedom leaked into anything observable, the same leak check would have
   failed loudly and this footnote would instead be a vulnerability report.

## 5. Verification-motivated circuit change (THIS BRANCH ONLY)

On this branch the circuit source `../src/main.nr` differs from upstream by
exactly one semantic change, made on 2026-07-23 at the user's direction after
the P4 analysis:

- **What**: the witness-indexed key read `user_pk[pk_index as u32]` was
  replaced by the branchless multiplexer `select_pk` (equality-selector sum
  over the seven entries; compile-time indices only). The original line is
  preserved as a comment at the call site together with the full rationale.
- **Why**: the dynamic index was the only ACIR memory-opcode site in the
  circuit; it lowers to a packed sorted-trace RAM argument (~1300 boolean
  witnesses for a 7-entry read-only lookup) that made the lookup-correctness
  statement P4 unprovable by every available method (solver memory blowup,
  QF_NIA scale, and the prover-hinted sorted trace is outside the structural
  checker's definitional induction). The mux is semantically identical on
  the domain pk_index in {0..6} enforced by the preceding `assert_lt`
  (machine-proven, P3), emits zero memory opcodes, and is the same selector
  pattern proven exact as S6.
- **Semantic-equivalence argument**: for pk_index in {0..6}, exactly one
  selector (pk_index == i) is 1 and the sum reduces to the indexed entry —
  the same argument proven for select_from_window (S6); P4 (re-proven on the
  new encoding, see PROVEN.txt) machine-checks it per index.
- **Status**: a verification-friendliness recommendation to upstream; NOT
  merged to main. Anyone diffing this branch against upstream should expect
  exactly this one change in `../src` (plus the new `select_pk` helper).

## 6. Dependency vendoring (what was changed and why)

The production circuit pins Noir **1.0.0-beta.11** (`crates/proof/build.rs`)
and two git dependencies. NAVe's frontend is **beta.22**, under which the
pinned dependency sources no longer compile (newer `oprf-service` tags have
removed the Noir packages entirely, so upgrading tags was not an option).
The pinned sources are vendored in `vendor/` with the **minimal mechanical
patches** recorded in `vendor-patches.diff`:

| Package (pinned tag) | Patch |
|---|---|
| `poseidon2`, `hash_utils` (`noir-poseidon` `v0.5.0-beta.0`) | `std::collections::vec::Vec` (removed from stdlib) replaced by a fixed-size array in `perm::external` — semantics unchanged; one test updated for `to_le_bits` now returning `bool`s |
| `babyjubjub` (`oprf-service` `taceo-oprf-v0.12.0`) | `u1` type removed from Noir → `bool` (incl. the 251-entry `BABYJUBJUB_CHARACTERISTIC` table, bit-literals → `true`/`false`); one `pub(crate)` visibility fix; pruned dead modules `tests`/`hash_to_curve` (unreachable from `verify_eddsa_poseidon2`, pre-beta.22 syntax) |
| `eddsa_poseidon2` (same tag) | pruned dead `mod tests;` only |
| both `Nargo.toml`s | git dependencies → local `path` dependencies |

**Fidelity argument**: all patches are type-level renames (`u1`→`bool` with
identical 0/1 semantics), a container swap with identical indexing, visibility,
and dead-code removal — none touches an arithmetic expression. Semantic
equivalence was established by an execution cross-check (PROVEN.txt [C4]): a
probe computing all four Poseidon2 permutation widths plus both BabyJubJub
scalar-multiplication implementations produces byte-identical outputs under
(a) nargo v1.0.0-beta.11 + original pinned git deps and (b) nargo
v1.0.0-beta.22 + the patched `vendor/` deps.

**Repo finding (stale fixture)**: the checked-in `Prover.toml` does *not*
satisfy the circuit — execution fails at `assert(is_valid, "Invalid
signature")` (`src/main.nr:34`) under the untouched production stack as well
(nargo beta.11, original deps). The fixture header still reads "OPRF Nullifier
Circuit" and appears to predate the WIP-103 message/commitment rework. The
SMT `--check-execution` mode is therefore not usable against this fixture
(the pinned witness is unsatisfiable).

## 7. Caveats / scope

- **Compiler-version gap**: production ships ACIR from Noir beta.11; NAVe
  verifies ACIR produced by its beta.22 fork. The Noir source is identical, but
  the two compilers may lower it to (slightly) different ACIR. The verified
  object is therefore *"the circuit as compiled by beta.22"*. Re-checking when
  NAVe rebases, or diffing `--print-acir` output of both compilers, closes the gap.
- **NAVe is alpha** ("not reviewed or audited" per its README), and the ACIR →
  SMT translation itself is unverified. cvc5's `Verified` is evidence at the
  level of "machine-checked modulo toolchain correctness".
- Properties involving full Poseidon2/EdDSA algebra globally (e.g. collision
  resistance, EdDSA unforgeability) are far outside SMT reach; what is checked
  here are the circuit's *structural* soundness properties (selection logic,
  range/cast/lookup soundness, Brillig pinning) plus functional determinism.
- `--relaxed` mode was **never** used: all runs are strict-mode, so every
  reported result is over a complete translation of the constrained opcodes.

## 8. Reproducing

```bash
# from a scratch dir OUTSIDE the repository:
cp -r formal-translation/{ownership-proof-formal,ownership-proof-formal-main,ownership-proof-translation,vendor} .

cd ownership-proof-translation
timeout 1500 nave formal-verify --debug-smt-file            # full-circuit SMT dump -> out.smt2
timeout 2400 nave formal-verify --check-execution           # Prover.toml consistency
cd ../ownership-proof-formal
timeout 1500 nave formal-verify --backend ff-split --verbose info   # component VCs P1-P7
timeout 1500 nave formal-verify --backend int --verbose info
cd ../ownership-proof-formal-main
timeout 2400 nave formal-verify --backend ff-split --verbose info   # VCs inside full main
```
