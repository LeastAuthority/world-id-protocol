# How to read the results in this directory

Everything here was produced by the NAVe + cvc5 formal-verification pipeline
described in [../README.md](../README.md), on 2026-07-21/22. Nothing in this
directory is hand-written except the curated `PROVEN.txt`.

## PROVEN.txt — the authoritative statement log

The single source of truth for **what has and has not been proven**. Sections,
in decreasing strength of evidence:

1. **PROVEN (machine-checked, UNSAT)** — cvc5 established that *no* assignment
   of field values satisfies the circuit constraints while violating the
   statement. Read each entry as a universally quantified theorem over the
   listed inputs, under the listed ASSUMING preconditions. `Backends:` names
   every solver configuration that independently proved it (more = better).
2. **NEGATIVE CONTROLS** — statements we *designed to be false* to check the
   pipeline has bite; the solver found the expected counterexamples. If these
   ever came back "Verified", the pipeline would be broken.
3. **DISCHARGED BY THE COMPILER** — the Noir SSA optimizer removed the proof
   obligation before ACIR (constant folding / CSE). The property holds *by
   construction of the compiler*, which is weaker than an SMT proof (you now
   trust the optimizer). Where it mattered we re-stated the property in an
   anti-folding form (see P2 vs P2b, P6 vs P6b in the harness).
4. **CHECKED CONFORMANCE FACTS** — plain arithmetic checks (domain-separator
   byte encodings, the cross-stack execution fidelity probe), not solver runs.
5. **NEGATIVE CAPABILITY RESULT** — statement families that resisted every
   attempted solver configuration (documented so nobody re-burns the compute).
6. **OPEN / IN PIPELINE** — not proven. Never cite these as facts.

## logs/ — solver reports per job

One file per verification job, named `<harness-function>__<backend>.log`
(ANSI colors stripped). `<backend>` is one of:

| Backend | SMT theory | Character |
|---|---|---|
| `ff-gb` | QF_FF, Gröbner-basis field solver | strongest on pure field algebra |
| `ff-split` | QF_FF, split field solver | strongest on mixed algebra |
| `int` | QF_NIA, integers with explicit `mod p` | strongest on ranges/bit logic |

Inside a log, per checked function you'll see either
`Assert "<source condition>" : Verified|Falsified|Unknown` lines (one per
`verify_assert` in that function), `No assertions to verify` (the compiler
discharged everything — see above), or a counterexample model dump
(`Function parameters (name: value)`) after a `Falsified`.

A job that produced no `Assert` lines and no `status rc=0` ended in a timeout
(`rc=124`), a kill (`rc=143`), or a solver death (`rc=101`, usually the
memory cap — cvc5's allocator failing is reported by NAVe as an rsmt2 parse
error "expected sat or unsat on eoi").

## smt2/ — the SMT-LIB artifacts

`ownership_proof_full_circuit.ff-gb.smt2` is the complete translation of the
production circuit `main` (~79k witness constants, ~30k assertions, logic
QF_FF over the BN254 scalar field). This is "the circuit as a logic formula" —
the primary translation deliverable, reusable with any SMT-LIB-compliant
solver that supports finite fields.

`<function>__<backend>.smt2` files are the per-property queries. Anatomy:

```
(set-logic QF_FF)                          ; or QF_NIA for int
(set-option :ff-solver gb)                 ; or split
(define-sort FF () (_ FiniteField 21888...617))   ; BN254 scalar field
(declare-const wN FF)                      ; one per ACIR witness
(assert ...)                               ; circuit constraints (AssertZero,
                                           ;   range bit-decompositions, ...)
(declare-const actlit_K Bool)              ; one per verify_assert
(assert (=> actlit_K (= wV ff0)))          ; actlit forces the property FALSE
(assert (=> (not actlit_K) (= wV ff1)))
(check-sat-assuming (actlit_K))            ; unsat => property Verified
(get-model)                                ; model printed when sat/Falsified
```

To re-run one by hand (requires the *GPL* cvc5 build for QF_FF):

```bash
cvc5 -q --no-interactive --lang smt2 --produce-models --incremental file.smt2
```

`unsat` = the property of that actlit is proven; `sat` = counterexample (the
model follows); no output within your patience = the same wall the pipeline
hit. Note there is no solver time limit inside the file — bring `timeout(1)`.
