# ownership-proof-translation — pristine circuit copy (translation package)

`src/` here is a **byte-identical copy of the circuit sources of THIS
BRANCH** (`../../src/*.nr`). Note that since 2026-07-23 the branch's circuit
differs from upstream main by exactly one verification-motivated change (the
`select_pk` multiplexer replacing the dynamic key read — see section 5 of
../README.md and the comment block in `src/main.nr`). Verify identity with:

```bash
diff -r src ../../src
```

**Do not edit `src/` — its whole value is being unmodified.** The only
differences from the production package are the manifest (`Nargo.toml`:
package renamed to `ownership_proof_translation`, git dependencies replaced by
`path` dependencies on the patched `../vendor/` packages, `backend` key
dropped) and the copied `Prover.toml`.

## What it is for

1. **The full-circuit SMT-LIB dump**: running
   `nave formal-verify --debug-smt-file` in a copy of this package (placed
   outside the repository — see the note in ../README.md about nargo package
   discovery) produces `out.smt2`, archived as
   `../results/smt2/ownership_proof_full_circuit.ff-gb.smt2`
   (~79k witnesses, ~30k assertions, QF_FF over the BN254 scalar field).
   This is the literal "Noir → ACIR → SMT-LIB" translation artifact.
2. It compiles cleanly in NAVe **strict mode** — that fact itself is a result:
   every constrained ACIR opcode of the real circuit (Poseidon2, the full
   BabyJubJub EdDSA verification, range checks, the `idx & 1` AND, the
   `user_pk[pk_index]` memory reads) is inside NAVe's translatable subset.

## Known caveat about `Prover.toml`

The copied `Prover.toml` is the repo's checked-in fixture and is **stale/
invalid**: the circuit rejects it at `assert(is_valid, "Invalid signature")`
(`src/main.nr:34`) under the production toolchain as well (nargo
1.0.0-beta.11 + original git deps). See `../results/PROVEN.txt` entry [C5].
Consequently `--check-execution` runs against it are meaningless. If a valid
fixture is ever regenerated upstream, drop it in here and
`nave formal-verify --check-execution` becomes a useful end-to-end
consistency check again.
