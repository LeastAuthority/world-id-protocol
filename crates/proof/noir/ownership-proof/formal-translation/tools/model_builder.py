#!/usr/bin/env python3
"""model_builder.py FILE.smt2 [seed=w545:0 ...] [--assume actlit_0]

Constructs an explicit satisfying assignment for an (abstracted) NAVe query
by constraint propagation, VERIFIES every assert against it in exact field
arithmetic, and emits FILE.PINNED.smt2 = the original query + one
(assert (= w <val>)) per witness, so cvc5 only has to evaluate.

Soundness: the Python part only SEARCHES; the verification that matters is
(a) the built-in exact re-evaluation of every assert here and (b) cvc5
returning sat on the PINNED file, which implies the unpinned query is sat.

Propagation rules:
  R1 linear-solve: an eq whose unknowns reduce to one witness occurring
     linearly with an evaluable coefficient (quad monomials with a known
     zero factor vanish; known-nonzero factors fold into the coefficient).
  R2 digit rule: an eq whose unknowns are all boolean witnesses with
     distinct +-2^i coefficients; the known remainder is decomposed.
  R3 limb rule: an eq with exactly two unknown bitsum-defined witnesses x,y
     and shape x + 2^k*y = V: integer split of V (checked against widths).
Free witnesses (deleted-cone boundaries, gadget hints) default to 0 unless
seeded on the command line.
"""
import sys, os, re

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

import definitional_checker as dc

P = dc.PRIME


def split_exprs(text):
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
    return exprs


def parse_assert_general(chunk):
    try:
        node = dc.parse_all(dc.tokenize(chunk))[0]
    except Exception:
        return None, None
    if not (isinstance(node, list) and node and node[0] == "assert"):
        return None, None
    body = node[1]
    if not (isinstance(body, list) and len(body) == 3 and body[0] == "="):
        return None, body
    lhs, rhs = body[1], body[2]
    monos = None
    if dc.const_val(rhs) == 0:
        monos, const = dc.parse_sum(lhs)
    elif isinstance(rhs, str):
        monos, const = dc.parse_sum(lhs)
        if monos is not None:
            monos = monos + [(P - 1, (rhs,))]
    elif isinstance(lhs, str):
        monos, const = dc.parse_sum(rhs)
        if monos is not None:
            monos = monos + [(P - 1, (lhs,))]
    else:
        cr = dc.const_val(rhs)
        ml, cl = dc.parse_sum(lhs)
        if ml is not None and cr is not None:
            monos, const = ml, (cl - cr) % P
        elif ml is not None:
            mr, cr2 = dc.parse_sum(rhs)
            if mr is not None:
                monos = ml + [((P - c) % P, vs) for c, vs in mr]
                const = (cl - cr2) % P
    if monos is None:
        return None, body
    return dc.Eq(monos, const, 0), body


def main():
    src = sys.argv[1]
    seeds, assumes = {}, set()
    for arg in sys.argv[2:]:
        if arg.startswith("--assume"):
            continue
        if ":" in arg:
            w, v = arg.split(":")
            seeds[w] = int(v) % P
    if "--assume" in sys.argv:
        assumes.add(sys.argv[sys.argv.index("--assume") + 1])

    text = open(src).read()
    chunks = split_exprs(text)
    boolor_re = re.compile(
        r"\(assert\s*\(\s*or\s*\(=\s*(\w+)\s*\(as ff0 FF\)\)"
        r"\s*\(=\s*\1\s*\(as ff1 FF\)\)\s*\)\s*\)"
    )
    eqs, bools, others = [], set(), []
    for i, c in enumerate(chunks):
        s = c.lstrip()
        if s.startswith("(check-sat") or s.startswith("(get-model"):
            continue
        if not s.startswith("(assert"):
            continue
        m = boolor_re.match(" ".join(c.split()))
        if m:
            bools.add(m.group(1))
            continue
        eq, body = parse_assert_general(c)
        if eq is not None:
            eqs.append(eq)
        else:
            others.append(body)

    # actlit assumption: (=> actlit_K (= w V)) with actlit_K assumed true
    # and all other actlits false — add the forced equations.
    for body in others:
        if (isinstance(body, list) and body and body[0] == "=>"):
            ante, cons = body[1], body[2]
            forced = None
            if isinstance(ante, str) and ante.startswith("actlit"):
                forced = ante in assumes
            elif (isinstance(ante, list) and ante[0] == "not"
                  and isinstance(ante[1], str)
                  and ante[1].startswith("actlit")):
                forced = ante[1] not in assumes
            if forced and isinstance(cons, list) and cons[0] == "=":
                w, v = cons[1], dc.const_val(cons[2])
                if isinstance(w, str) and v is not None:
                    eqs.append(dc.Eq([(1, (w,))], (-v) % P, 0))

    # bitsum definitions: eq = sum(2^i b_i) - x = 0 -> width map
    bitdef = {}
    for eq in eqs:
        bits = [(c, vs[0]) for c, vs in eq.monos
                if len(vs) == 1 and vs[0] in bools]
        rest = [(c, vs) for c, vs in eq.monos
                if not (len(vs) == 1 and vs[0] in bools)]
        if (len(rest) == 1 and len(rest[0][1]) == 1 and eq.const == 0
                and len(bits) == len(eq.monos) - 1 and bits):
            x = rest[0][1][0]
            cs = sorted((c if c < P // 2 else None) for c, _ in bits)
            if None not in cs and cs == [2 ** i for i in range(len(cs))] \
                    and rest[0][0] == P - 1:
                bitdef[x] = len(bits)

    val = dict(seeds)
    val["_one"] = 1

    def known(w):
        return w in val

    def mono_state(c, vs):
        """Return (coeff, unknown or None) if evaluable that far."""
        coeff, unk = c, None
        for v in vs:
            if known(v):
                coeff = coeff * val[v] % P
            elif unk is None:
                unk = v
            else:
                return None, False   # two unknowns in one monomial
        return (coeff, unk), True

    progress, rounds = True, 0
    while progress and rounds < 10000:
        progress = False
        rounds += 1
        for eq in eqs:
            # gather state
            const = eq.const
            lin = {}
            ok = True
            for c, vs in eq.monos:
                st, fine = mono_state(c, vs)
                if not fine:
                    coeff_known = [v for v in vs if known(v)]
                    if any(val.get(v) == 0 for v in coeff_known):
                        continue
                    ok = False
                    break
                coeff, unk = st
                if unk is None:
                    const = (const + coeff) % P
                elif coeff % P:
                    lin[unk] = (lin.get(unk, 0) + coeff) % P
            if not ok:
                continue
            lin = {w: c for w, c in lin.items() if c % P}
            if not lin:
                continue
            if len(lin) == 1:
                (w, c), = lin.items()
                val[w] = (-const) * pow(c, -1, P) % P
                progress = True
                continue
            # digit rule
            if all(w in bools for w in lin):
                pos = {c if c < P // 2 else None for c in lin.values()}
                neg = {(P - c) for c in lin.values() if c > P // 2}
                if None not in pos or not pos - {None}:
                    coeffs = ({c: 1 for c in pos if c} |
                              {c: -1 for c in neg})
                    v = (-const) % P
                    if neg and not (pos - {None}):
                        v = const % P
                        coeffs = {c: 1 for c in neg}
                    span = sum(coeffs)
                    if v <= span and all(
                            c & (c - 1) == 0 for c in coeffs):
                        rem = v
                        for c in sorted(coeffs, reverse=True):
                            b = 1 if rem >= c else 0
                            rem -= c * b
                            w = next(w for w, cc in lin.items()
                                     if (cc if cc < P // 2 else P - cc) == c
                                     and w not in val)
                            val[w] = b
                        if rem == 0:
                            progress = True
                        continue
            # bool-partner rule: one bitsum-defined unknown + one boolean
            # (lt-gadget borrow): try the boolean's two values, keep the
            # one whose partner value fits its decomposition width
            if len(lin) == 2:
                bws = [w for w in lin if w not in bitdef]
                xws = [w for w in lin if w in bitdef]
                if len(bws) == 1 and len(xws) == 1:
                    y, x = bws[0], xws[0]
                    cy, cx = lin[y], lin[x]
                    for yv in (0, 1):
                        xv = (-(const + cy * yv)) * pow(cx, -1, P) % P
                        if xv < 2 ** bitdef[x]:
                            val[y], val[x] = yv, xv
                            progress = True
                            break
                    if progress:
                        continue
            # limb rule: x + 2^k*y = V
            if len(lin) == 2 and all(w in bitdef for w in lin):
                (w1, c1), (w2, c2) = lin.items()
                V = (-const) % P
                for (wa, ca, wb, cb) in ((w1, c1, w2, c2),
                                         (w2, c2, w1, c1)):
                    if ca == 1 and cb & (cb - 1) == 0 and cb > 1:
                        lo = V % cb if V < cb * (2 ** bitdef[wb]) else None
                        if lo is None:
                            continue
                        hi = V // cb
                        if hi < 2 ** bitdef[wb] and lo < 2 ** bitdef[wa]:
                            val[wa], val[wb] = lo, hi
                            progress = True
                        break
                    nca = (P - ca) % P
                    ncb = (P - cb) % P
                    if nca == 1 and ncb & (ncb - 1) == 0 and ncb > 1:
                        V2 = (-V) % P
                        if V2 < ncb * (2 ** bitdef[wb]):
                            lo, hi = V2 % ncb, V2 // ncb
                            if (hi < 2 ** bitdef[wb]
                                    and lo < 2 ** bitdef[wa]):
                                val[wa], val[wb] = lo, hi
                                progress = True
                            break

    # default all remaining witnesses (incl. bools) to 0
    all_w = set()
    for eq in eqs:
        all_w |= eq.witnesses
    all_w |= bools
    for c in chunks:
        s = c.lstrip()
        if s.startswith("(declare-const"):
            all_w.add(s.split()[1])
    all_w.discard("_one")
    unassigned = [w for w in all_w if w not in val
                  and not w.startswith("actlit")]
    for w in unassigned:
        val[w] = 0
    print(f"[model] {len(val)-1} witnesses, {len(unassigned)} defaulted to 0",
          file=sys.stderr)

    # ---- full verification ------------------------------------------------
    def ev_term(n):
        c = dc.const_val(n)
        if c is not None:
            return c % P
        if isinstance(n, str):
            if n not in val:
                raise KeyError(n)
            return val[n]
        op = n[0]
        if op == "ff.add":
            r = 0
            for x in n[1:]:
                r = (r + ev_term(x)) % P
            return r
        if op == "ff.mul":
            r = 1
            for x in n[1:]:
                r = r * ev_term(x) % P
            return r
        if op == "ff.neg":
            return (-ev_term(n[1])) % P
        if op == "ff.bitsum":
            return sum(ev_term(x) * 2 ** i
                       for i, x in enumerate(n[1:])) % P
        raise ValueError(f"term {op}")

    def ev_form(n):
        if isinstance(n, str):
            if n.startswith("actlit"):
                return n in assumes
            return bool(val[n])
        op = n[0]
        if op == "=":
            return ev_term(n[1]) == ev_term(n[2])
        if op == "and":
            return all(ev_form(x) for x in n[1:])
        if op == "or":
            return any(ev_form(x) for x in n[1:])
        if op == "not":
            return not ev_form(n[1])
        if op == "=>":
            return (not ev_form(n[1])) or ev_form(n[2])
        raise ValueError(f"form {op}")

    bad = 0
    for i, c in enumerate(chunks):
        s = c.lstrip()
        if not s.startswith("(assert"):
            continue
        node = dc.parse_all(dc.tokenize(c))[0]
        try:
            okv = ev_form(node[1])
        except KeyError as e:
            okv = False
            print(f"[verify] chunk {i}: unassigned {e}", file=sys.stderr)
        if not okv:
            bad += 1
            if bad <= 10:
                print(f"[verify] VIOLATED chunk {i}: "
                      f"{' '.join(c.split())[:180]}", file=sys.stderr)
    if bad:
        sys.exit(f"FATAL: {bad} asserts violated — model construction "
                 f"failed (add seeds and retry)")
    print("[verify] all asserts satisfied by the constructed assignment",
          file=sys.stderr)

    dst = src.replace(".smt2", ".PINNED.smt2")
    with open(dst, "w") as f:
        f.write("; = original query + explicit witness assignment; cvc5\n"
                "; returning sat here implies the unpinned query is sat.\n")
        wrote_pins = False
        for c in chunks:
            s = c.lstrip()
            if not wrote_pins and s.startswith("(check-sat"):
                for w in sorted(val):
                    if w == "_one" or w.startswith("actlit"):
                        continue
                    f.write(f"(assert (= {w} (as ff{val[w]} FF)))\n")
                wrote_pins = True
            f.write(c)
    print(f"[emit] {dst}", file=sys.stderr)


if __name__ == "__main__":
    main()
