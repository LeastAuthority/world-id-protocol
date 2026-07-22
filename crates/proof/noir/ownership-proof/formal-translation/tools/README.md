# Verification-fleet tooling

The scripts that orchestrated the solver runs behind `../results/`. They were
written for a one-off campaign on a 32-core / 125 GB machine; paths inside
them (`$HOME/nave-work`, the scratchpad `$SP`) reflect that environment and
need adjusting before reuse. They are checked in for reproducibility and as a
recipe, not as polished software.

## The architecture they implement

```
formal_harness.nr  --split-->  one Noir package per #[formal] function
                                  |
        job queue (text file: pkg  jobname  backend  timeout [flags])
                                  |
        xargs -P N -L1 run_one.sh      <- parallel, per-job timeout + memory cap
                                  |
        ~/nave-work/jobs/<jobname>/{status, stdout.log, stderr.log, out.smt2}
```

Key operational lessons baked into these scripts (see also the top-level
README's caveats):

- **One `#[formal]` function per package**: NAVe verifies functions
  sequentially in one process and overwrites `out.smt2` per function; a hung
  VC would block all later ones and clobber their dumps. Splitting isolates
  timeouts and yields one SMT artifact per property. (`split_harness.py`)
- **External timeouts are mandatory**: NAVe sets no solver limits; every run
  is wrapped in `timeout(1)`. (`run_one.sh`)
- **Memory caps are mandatory**: cvc5's finite-field solver allocated >100 GB
  on large queries, and the kernel OOM-killer took down SSH sessions before
  caps were added. `ulimit -v` makes a blowup fail in-process instead
  (`MEMCAP_KB`, default 32 GiB). (`run_one.sh`)
- **Detach the fleet from the session**: launch queues with
  `setsid nohup … & disown` so SSH drops / session restarts cannot kill runs.
- **Fastest-first tiers**: order the queue by expected cost and give each
  line its own budget, so slow long-shots cannot starve cheap informative
  runs. Prune jobs whose statement another backend already decided.

## The scripts

| Script | Purpose |
|---|---|
| `run_one.sh <pkg> <job> <backend> <timeout> [flags]` | run one NAVe job in an isolated copy (own `vendor/`, own `out.smt2`), record `status` (`rc=… elapsed=…`), keep logs + SMT dump |
| `split_harness.py` | split `ownership-proof-formal/src/formal_harness.nr` into one package per `#[formal]` function under `~/nave-work/split/` |
| `progress.sh` | live dashboard: per-job state (queued/compiling/translating/solving/done), elapsed, solver RSS, and per-VC progress parsed from the *live* `out.smt2` (each `check-sat-assuming` = a VC started; a following `(assert (not actlit_k))` = Verified; `(get-model)` = Falsified) |
| `seedsweep.sh` + `make_variant.py` | seed-portfolio escalation: replay dumped `.smt2` queries directly with cvc5 in short runs (default 300 s / 12 GiB), diversified by random seed (`--seed`, `--random-freq=0.05`), dependency-safe assertion shuffling (declarations hoisted first!), and `gb`↔`split` strategy flip. First `sat`/`unsat` decides. Used to distinguish "structurally hard" from "unlucky search order" — for the Poseidon congruence family the answer was structural (188 variants, zero verdicts). |
| `definitional_checker.py` | **the tool that cracked the congruence family**: proves determinism (A1: every ACIR witness uniquely defined from the inputs — linear-in-the-defined-witness equations with constant coefficients, inducted topologically; bit decompositions via uniqueness of binary representation) and structural congruence (A2: congruence closure over normalized defining polynomials, robust to compiler granularity differences via single-monomial inlining; VC discharge by showing the compared difference cancels to the zero polynomial). Seconds per statement where cvc5 needed >100 GB. Usage: `definitional_checker.py dump.smt2 --inputs N --prove-vc` (N = number of ABI input witnesses). Trust base: ~400 lines of Python + the NAVe dump. |
| `uf_abstract.py` | **piece B — hash abstraction**: rewrites a NAVe dump so each Poseidon2 permutation cone (found structurally: S-box quadratic clusters + ABI-free linear glue; fused boundary products de-fused into fresh `wf*` witnesses) is replaced by Ackermann functionality axioms. The residual query — the "merkle stuff": routing, chaining, combine, VC — is solver-trivial (`unsat` in ms where the inlined query needed >100 GB). Usage: `uf_abstract.py dump.smt2 out.smt2 --inputs <ABI witness count incl. returns>`. Always run the negative control (corrupt one axiom pairing → must go `sat`). |

## Reproducing a single property by hand (no fleet needed)

```bash
# from a directory OUTSIDE the repository (nargo package discovery walks up
# to the top-most Nargo.toml, and the production circuit's manifest above
# formal-translation/ would shadow these packages):
cp -r formal-translation/{ownership-proof-formal,vendor} .
cd ownership-proof-formal
timeout 1800 nave formal-verify --backend ff-split --verbose info --debug-smt-file
```

Pitfalls checklist: cvc5 must be the **GPL** build (QF_FF needs CoCoALib);
cvc5 1.3.4 spells the randomization option `--random-freq`; `xargs -L1`
treats a trailing blank on a queue line as a continuation (strip trailing
whitespace); `Falsified` results still exit 0 (parse stderr, not exit codes).
