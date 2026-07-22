# Vendored Noir dependencies (patched for the verification toolchain)

These four packages are the ownership-proof circuit's Noir dependencies,
vendored at the **exact tags the production circuit pins** and then minimally
patched so they compile under NAVe's Noir 1.0.0-beta.22 frontend (production
builds with 1.0.0-beta.11; the pinned sources use pre-beta.22 syntax).

| Package | Upstream | Pinned tag |
|---|---|---|
| `poseidon2/`, `hash_utils/` | github.com/TaceoLabs/noir-poseidon | `v0.5.0-beta.0` |
| `eddsa_poseidon2/`, `babyjubjub/` | github.com/TaceoLabs/oprf-service (`noir/…`) | `taceo-oprf-v0.12.0` |

(`babyjubjub` is a transitive dependency of `eddsa_poseidon2`; newer
oprf-service tags have removed the Noir packages entirely, so upgrading tags
instead of patching was not an option.)

## The complete audit trail

`../vendor-patches.diff` is a full `diff -ruN` of this directory against the
pristine upstream checkouts. Every deviation is one of these categories:

1. **`u1` → `bool`** — the 1-bit integer type was removed from Noir; `bool`
   has identical 0/1 semantics (casts, indexing, arithmetic via `as Field`).
   Includes the 251-entry `BABYJUBJUB_CHARACTERISTIC` table (`1`/`0` literals
   → `true`/`false`).
2. **`Vec` → fixed-size array** — `std::collections::vec::Vec` no longer
   exists; `poseidon2`'s `external()` now uses a `[[Field; 4]; 4]` of which
   only the first `T/4` entries are used. Identical indexing, no arithmetic
   change.
3. **Dead-module pruning** — `babyjubjub`'s `tests`/`hash_to_curve` modules
   and `eddsa_poseidon2`'s `tests` module (unreachable from
   `verify_eddsa_poseidon2`, pre-beta.22 syntax) removed.
4. **Visibility only** — one `pub(crate)` on `from_montgomery_unconstrained`
   (beta.22 path-resolution requirement) and `montgomery`/`window_table`
   modules made `pub` so the formal harness can state properties about their
   internals. No behavioral effect.
5. **Manifest rewiring** — git dependencies → local `path` dependencies.

No patch touches an arithmetic expression.

## Why you can trust the patched code means the same thing

Two independent fidelity checks (recorded as [C4] in `../results/PROVEN.txt`):

- A probe computing all four Poseidon2 permutation widths (x5_2/x5_3/x5_8/
  x5_16) and both BabyJubJub scalar-multiplication implementations produces
  **byte-identical outputs** under (a) nargo v1.0.0-beta.11 + the original
  pinned git deps and (b) nargo v1.0.0-beta.22 + this directory.
- Both stacks also fail the (stale) repo `Prover.toml` at the *same*
  assertion ([C5]) — agreement even in failure.

## Regenerating the diff

```bash
git clone --depth 1 --branch v0.5.0-beta.0 https://github.com/TaceoLabs/noir-poseidon
git clone --depth 1 --branch taceo-oprf-v0.12.0 https://github.com/TaceoLabs/oprf-service
mkdir pristine
cp -r noir-poseidon/poseidon2 noir-poseidon/hash_utils pristine/
cp -r oprf-service/noir/eddsa_poseidon2 oprf-service/noir/babyjubjub pristine/
diff -ruN pristine vendor > vendor-patches.diff
```
