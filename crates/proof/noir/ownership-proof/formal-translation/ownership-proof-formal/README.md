# ownership-proof-formal — the property harness package

The main verification package: production circuit sources plus the formal
harness stating all component-level properties.

## Contents vs. the production circuit

| File | Relationship to `../../src` |
|---|---|
| `src/commitment.nr`, `src/constants.nr`, `src/types.nr`, `src/merkle_proof.nr` | **verbatim copies** (diffable against `../../src`) |
| `src/main.nr` | copy + three additions at the top: the `formal_harness` module declaration and the `verify_assert` / `verify_print` / `verify_assume` intercept declarations (documented inline). The `main` function body is untouched. |
| `src/formal_harness.nr` | **new** — all `#[formal]` property functions (P1–P7, P2b/P6b, S2–S10). This file is the formal specification; every function carries a comment block stating the property, the spec clause it derives from (docs/WIPs/wip-103.md), and design notes (anti-folding formulations, preconditions). |
| `Nargo.toml` | package renamed; git deps → `path` deps on `../vendor/`; adds a direct `babyjubjub` dependency used only by the harness |

## How the harness works

- `verify_assert(expr)` inside a function marked `#[formal]` becomes an SMT
  verification condition: NAVe compiles the function to its own ACIR circuit,
  asserts all circuit constraints, and asks cvc5 whether `expr` can be false
  — `unsat` ⇒ **Verified** (holds for all inputs), `sat` ⇒ **Falsified**
  (+ counterexample model).
- `verify_assume(expr)` adds `expr` as a background assumption (used for
  documented preconditions like nonzero denominators).
- The harness **never re-states circuit logic**: each property calls the real
  functions (`compute_merkle_root_poseidon2`, `generate_commitment`,
  `BabyJubJubPoint::add`, …), so verdicts are about the compiled ACIR of the
  production code. Where a property would be constant-folded away by the
  compiler (see P2/P6), an anti-folding variant routes inputs through
  duplicate witnesses constrained equal (P2b/P6b) so the obligation reaches
  the solver.
- Deliberately-false `*_neg_*` functions are **negative controls** — they
  must come back Falsified; they exist to prove the pipeline can detect bugs.

## Running

See `../tools/README.md`. Short version: copy this package together with
`../vendor/` outside the repository, then `nave formal-verify
--backend ff-split --verbose info` (and `--backend int`; run ff-gb third).
For per-property isolation and SMT dumps use `../tools/split_harness.py` +
`../tools/run_one.sh`. Results and verdict semantics: `../results/README.md`;
the authoritative outcome list: `../results/PROVEN.txt`.
