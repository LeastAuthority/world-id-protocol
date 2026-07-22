# ownership-proof-formal-main — full-circuit-context VCs

A separate package variant whose only difference from the production circuit
is **two `verify_assert` conditions inside the `main` function itself**
(VC-M1: `pk_index ∈ {0,…,6}`; VC-M2: the Brillig-computed `nonce_squared`
equals `nonce * nonce`). Both properties are already proven at component
level (P3, P5 in `../results/PROVEN.txt`); this package asks the harder
question of whether they can be discharged *in the context of the entire
~30k-constraint circuit* (all of Poseidon2 + EdDSA asserted in the same SMT
query).

Why it is a separate package: NAVe verifies `main` before `#[formal]`
functions inside one process, so putting slow full-circuit VCs into the main
harness package would block every component property behind them.

## Outcome so far (2026-07-22)

Full-circuit context is where the tooling hits its scalability wall:

- `ff-gb` / `ff-split` (QF_FF): cvc5 exceeded **~108 GB** RSS and died —
  first via the kernel OOM-killer (before memory caps existed), then at the
  110 GiB solo cap. Memory-structural.
- `int` (QF_NIA): fits in ~2 GB but did not converge within 2 h; a 24 h
  attempt is queued/running (see PROVEN.txt OPEN section for current state).

Practical conclusion recorded in the top-level README: component-level
properties are the workable granularity for this circuit; whole-circuit
contexts exceed cvc5's finite-field solver on 125 GB hardware.
