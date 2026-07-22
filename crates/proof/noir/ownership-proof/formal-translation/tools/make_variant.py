#!/usr/bin/env python3
"""make_variant.py <in.smt2> <out.smt2> <seed> <ff-solver: gb|split|keep>

Produces a solver-input variant of a NAVe SMT dump:
- seed 0: original assertion order; seed > 0: deterministic shuffle of the
  top-level (assert ...) expressions occurring BEFORE the first check-sat
  (declarations and the check-sat/get-model tail keep their positions).
- optionally rewrites the (set-option :ff-solver ...) line.
"""
import random
import sys

src, dst, seed, solver = sys.argv[1], sys.argv[2], int(sys.argv[3]), sys.argv[4]
text = open(src).read()

# split into top-level s-expressions / comments by paren balance
exprs, buf, depth = [], [], 0
for line in text.splitlines(keepends=True):
    stripped = line.strip()
    buf.append(line)
    if stripped.startswith(";") and depth == 0:
        exprs.append("".join(buf)); buf = []
        continue
    depth += line.count("(") - line.count(")")
    if depth == 0 and stripped:
        exprs.append("".join(buf)); buf = []
if buf:
    exprs.append("".join(buf))

first_check = next((i for i, e in enumerate(exprs) if "(check-sat" in e), len(exprs))
head, tail = exprs[:first_check], exprs[first_check:]

# declarations may be interleaved with asserts; hoist them (order-independent
# w.r.t. asserts) so shuffled asserts can never precede a declaration they use
decls = [e for e in head if not e.lstrip().startswith("(assert")]
asserts = [e for e in head if e.lstrip().startswith("(assert")]
if seed > 0 and len(asserts) > 1:
    rng = random.Random(seed)
    rng.shuffle(asserts)

out = "".join(decls + asserts + tail)
if solver in ("gb", "split"):
    for s in ("gb", "split"):
        out = out.replace(f"(set-option :ff-solver {s})", f"(set-option :ff-solver {solver})")
open(dst, "w").write(out)
