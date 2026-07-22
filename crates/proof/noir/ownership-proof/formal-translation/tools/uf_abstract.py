#!/usr/bin/env python3
"""uf_abstract.py <dump.smt2> <out.smt2> [--inputs N]

Piece B of the Merkle-root correctness argument: abstract the Poseidon2
permutation blocks of a NAVe SMT dump into UNINTERPRETED functions and keep
everything else (routing, chaining, the final combine, the verification
condition) verbatim.

Method
------
1. Parse every circuit assert into a polynomial equation (reusing
   definitional_checker's parser). Each equation *defines* its highest-index
   witness in terms of earlier ones (NAVe emits definitions in order).
2. Identify the permutation cones structurally:
     - seed: every equation containing a monomial of degree >= 2 (the x^5
       S-box chains are built from squarings/multiplications);
     - forward closure: an equation whose dependencies include a cone witness
       belongs to the cone;
     - backward absorption: a linear definition whose defined witness is used
       ONLY inside one cone (the round-constant preludes) is absorbed into it;
     - cones = connected components over shared internal witnesses.
3. For each cone, recover its ARGUMENT LIST (external witnesses in first-use
   order — matches the permutation's state order) and its OUTPUTS (internal
   witnesses referenced outside the cone), ordered by witness index.
4. Emit the dump with all cone asserts REMOVED and, for every pair of cones
   with matching arity, an Ackermann functionality axiom added:
       (assert (=> (and (= a1 a1') ... (= ak ak')) (and (= o1 o1') ...)))
   This is exactly "the removed blocks compute SOME function H — the same
   function in both places" and nothing more.

The resulting query asks: for EVERY function H, does the circuit's
Merkle skeleton equal the reference recursion over H?  UNSAT = yes.

A skeleton bug (swapped operands, wrong bit, wrong level order) makes the
axiom's antecedent false somewhere, the outputs decouple, and the query
becomes SAT with a counterexample — so this abstraction cannot mask
routing/composition bugs; it only removes the hash's internals from scope.
"""
import sys
import os

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import definitional_checker as dc


def widx(w):
    if w.startswith("wf") and w[2:].isdigit():
        return 10**7 + int(w[2:])   # fresh de-fusion witnesses: emission order
    return int(w[1:]) if w.startswith("w") and w[1:].isdigit() else -1


def split_exprs(text):
    """Split into top-level chunks by paren balance (comments kept separate)."""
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


def parse_assert(chunk):
    """Return Eq for a polynomial circuit assert, else None."""
    try:
        node = dc.parse_all(dc.tokenize(chunk))[0]
    except Exception:
        return None
    if not (isinstance(node, list) and node and node[0] == "assert"):
        return None
    body = node[1]
    if not (isinstance(body, list) and len(body) == 3 and body[0] == "="):
        return None
    lhs, rhs = body[1], body[2]
    monos = None
    if dc.const_val(rhs) == 0:
        monos, const = dc.parse_sum(lhs)
    elif isinstance(rhs, str):
        monos, const = dc.parse_sum(lhs)
        if monos is not None:
            monos = monos + [(dc.PRIME - 1, (rhs,))]
    elif isinstance(lhs, str):
        monos, const = dc.parse_sum(rhs)
        if monos is not None:
            monos = monos + [(dc.PRIME - 1, (lhs,))]
    if monos is None:
        return None
    return dc.Eq(monos, const, 0)


def main():
    src, dst = sys.argv[1], sys.argv[2]
    n_inputs = 0
    if "--inputs" in sys.argv:
        n_inputs = int(sys.argv[sys.argv.index("--inputs") + 1])

    text = open(src).read()
    chunks = split_exprs(text)

    first_check = next(
        i for i, c in enumerate(chunks) if c.lstrip().startswith("(check-sat")
    )

    # classify pre-check-sat asserts
    eq_at = {}          # chunk index -> Eq
    boolness = set()    # chunk indices of b*b - b = 0 constraints (not defs)
    for i, c in enumerate(chunks[:first_check]):
        if c.lstrip().startswith("(assert"):
            eq = parse_assert(c)
            if eq is not None:
                if (
                    eq.const == 0
                    and len(eq.monos) == 2
                    and len(eq.witnesses) == 1
                    and sorted(len(vs) for _, vs in eq.monos) == [1, 2]
                ):
                    boolness.add(i)   # keep in output, exclude from cones
                    continue
                eq_at[i] = eq

    # ---- DE-FUSION PRE-PASS -------------------------------------------
    # The ACIR optimizer fuses permutation-final S-box products into boundary
    # equations (e.g. the diff of two roots contains w_a*w_b monomials of one
    # perm while the other perm's products are materialized witnesses). Any
    # equation with >= 2 distinct quadratic monomials cannot be an S-box
    # definition (those have exactly one); materialize each of its products
    # into a fresh witness + defining equation so cone boundaries align.
    fresh_decls, fresh_asserts = [], []
    defused_chunks = set()
    fresh_n = [0]
    def smt_const(c):
        return f"(as ff{c % dc.PRIME} FF)"
    def eq_to_smt(monos, const):
        terms = []
        for c, vs in monos:
            if len(vs) == 0:
                continue
            prod = " ".join(vs)
            if c % dc.PRIME == 1:
                terms.append(f"(ff.mul {prod})" if len(vs) > 1 else vs[0])
            else:
                terms.append(f"(ff.mul {smt_const(c)} {prod})")
        if const % dc.PRIME:
            terms.append(smt_const(const))
        body = terms[0] if len(terms) == 1 else "(ff.add " + " ".join(terms) + ")"
        return f"(assert (= {body} (as ff0 FF)))\n"
    for i in sorted(eq_at):
        eq = eq_at[i]
        quads = [(c, vs) for c, vs in eq.monos if len(vs) >= 2]
        if len(quads) < 2:
            continue
        new_monos = [(c, vs) for c, vs in eq.monos if len(vs) < 2]
        for c, vs in quads:
            wf = f"wf{fresh_n[0]}"; fresh_n[0] += 1
            fresh_decls.append(f"(declare-const {wf} FF)\n")
            # Absorb the coefficient MAGNITUDE into the definition (the MDS
            # scaling of the twin block lives inside its cone, so the fresh
            # witness must represent the same scaled product); the residual
            # keeps only the sign. Sign convention: c < p/2 is "positive".
            if c <= dc.PRIME // 2:
                mag, sign = c, 1
            else:
                mag, sign = dc.PRIME - c, dc.PRIME - 1
            fresh_asserts.append((f"defuse_{wf}",
                dc.Eq([(mag, tuple(vs)), (dc.PRIME - 1, (wf,))], 0, 0)))
            new_monos.append((sign, (wf,)))
        eq_at[i] = dc.Eq(new_monos, eq.const, 0)
        defused_chunks.add(i)
        print(f"de-fused eq at chunk {i}: {len(quads)} products materialized",
              file=sys.stderr)
    # register the fresh defining equations under synthetic chunk ids
    synth_base = 10**6
    synth_chunks = {}
    for k, (name, eq) in enumerate(fresh_asserts):
        eq_at[synth_base + k] = eq
        synth_chunks[synth_base + k] = eq_to_smt(eq.monos, eq.const)

    inputs = {f"w{k}" for k in range(n_inputs)}

    # text whose witness references must survive: the VC tail plus any
    # non-polynomial pre-check asserts (guards) — NOT declarations.
    tail_text = "".join(chunks[first_check:]) + "".join(
        c
        for i, c in enumerate(chunks[:first_check])
        if i not in eq_at
        and i not in boolness
        and c.lstrip().startswith("(assert")
    )

    # usage map: witness -> chunk indices using it
    uses = {}
    for i, eq in eq_at.items():
        for w in eq.witnesses:
            uses.setdefault(w, set()).add(i)

    # Witnesses that are NEVER uniquely defined by any equation are free
    # hints (equality-gadget inverses). Definedness must be computed as a
    # FIXPOINT: emission order is not strictly definitional (fused rounds
    # forward-reference cross-product witnesses).
    ever_defined = set(inputs)
    changed = True
    while changed:
        changed = False
        for i in sorted(eq_at):
            eq = eq_at[i]
            undef = [w for w in eq.witnesses if w not in ever_defined]
            if len(undef) == 1:
                ever_defined.add(undef[0])
                changed = True
    free = {w for w in uses if w not in ever_defined}
    print(f"witnesses: {len(uses)}, free (gadget hints): {sorted(free, key=widx)}",
          file=sys.stderr)

    def in_tail(w):
        return f" {w} " in tail_text or f" {w})" in tail_text or f"({w} " in tail_text

    # Equality-gadget eqs (the is_zero pattern behind `computed == expected`):
    #   (B)  diff * result = 0            — single degree-2 monomial, const 0
    #   (A)  diff * inv + result + c = 0  — quadratic with NONZERO const
    #        sharing a witness with a B equation
    # Both remain in the output verbatim but never seed or join cones.
    gadgetB = {
        i
        for i, eq in eq_at.items()
        if eq.const == 0
        and len(eq.monos) == 1
        and len(eq.monos[0][1]) == 2
        and eq.monos[0][1][0] != eq.monos[0][1][1]
    }
    bwits = set()
    for i in gadgetB:
        bwits |= eq_at[i].witnesses
    gadgetA = {
        i
        for i, eq in eq_at.items()
        if i not in gadgetB
        and eq.const != 0
        and any(len(vs) >= 2 for _, vs in eq.monos)
        and eq.witnesses & bwits
    }
    gadget = gadgetB | gadgetA
    gadget_wits = set(bwits)
    for i in gadget:
        gadget_wits |= eq_at[i].witnesses - inputs
    print(f"gadget eqs: {len(gadget)}, gadget wits: {sorted(gadget_wits, key=widx)}",
          file=sys.stderr)

    # ---- components over NON-GADGET quadratic eqs sharing non-input wits
    quad = [
        i for i, eq in eq_at.items()
        if i not in gadget and any(len(vs) >= 2 for _, vs in eq.monos)
    ]
    parent = {}
    def find(x):
        while parent.get(x, x) != x:
            parent[x] = parent.get(parent[x], parent[x]); x = parent[x]
        return x
    def union(a, b):
        ra, rb = find(a), find(b)
        if ra != rb:
            parent[ra] = rb
    owner = {}
    for i in quad:
        parent.setdefault(i, i)
        for w in eq_at[i].witnesses - inputs:
            if w in owner:
                union(i, owner[w])
            else:
                owner[w] = i
    comps = {}
    for i in quad:
        comps.setdefault(find(i), set()).add(i)
    blocks = [set(c) for c in comps.values()]

    # Merge S-box clusters into full permutation cones through their linear
    # glue (round-constant preludes, MDS layers): a linear equation whose
    # uniquely-defined witness is internal (not ABI, not used by the VC tail,
    # not gadget) and whose other non-ABI witnesses all lie in existing
    # blocks, MERGES those blocks and is absorbed. Skeleton linears (root
    # combine defining an ABI return witness, the diff feeding the equality
    # gadget, the verify_assert link into the tail) never qualify.
    def defined_witness(eq):
        undef = [w for w in eq.witnesses if w not in inputs]
        cand = [w for w in undef if len(uses.get(w, set())) >= 1]
        # unique witness not defined by any OTHER equation
        others = set()
        for j, e2 in eq_at.items():
            if e2 is eq:
                continue
        return None

    # definedness per eq via the global fixpoint order: recompute which eq
    # defines which witness
    def_map = {}
    seen = set(inputs)
    changed = True
    remaining = dict(eq_at)
    while changed:
        changed = False
        for i in sorted(remaining):
            eq = remaining[i]
            undef = [w for w in eq.witnesses if w not in seen]
            if len(undef) == 1:
                def_map[i] = undef[0]
                seen.add(undef[0])
                del remaining[i]
                changed = True

    blk_wits = []
    for blk in blocks:
        ws = set()
        for i in blk:
            ws |= eq_at[i].witnesses - inputs
        blk_wits.append(ws)

    changed = True
    while changed:
        changed = False
        # re-union blocks whose witness sets overlap (a previous linear
        # absorption may have introduced a shared witness, e.g. the defined
        # witness of an MDS layer that the next S-box consumes)
        merged_any = True
        while merged_any:
            merged_any = False
            for a in range(len(blocks)):
                for b in range(len(blocks) - 1, a, -1):
                    if blk_wits[a] & blk_wits[b]:
                        blocks[a] |= blocks[b]
                        blk_wits[a] |= blk_wits[b]
                        del blocks[b]
                        del blk_wits[b]
                        merged_any = True
                        changed = True
        for i, eq in eq_at.items():
            if i in gadget or any(i in b for b in blocks):
                continue
            d = def_map.get(i)
            if d is None or d in inputs or in_tail(d) or d in gadget_wits:
                continue
            # Only ABI-free linears may merge/absorb: MDS round glue never
            # references circuit inputs, while permutation preludes and the
            # level combine (current = h + leaf) do — those must remain
            # external so cones end at true permutation boundaries.
            if eq.witnesses & inputs:
                continue
            rest = eq.witnesses - inputs - {d}
            touched = [bi for bi, bw in enumerate(blk_wits) if rest & bw]
            if not touched or not all(
                any(w in blk_wits[bi] for bi in touched) for w in rest
            ):
                continue
            # require d itself to be consumed somewhere inside blocks or by
            # eqs that are still mergeable (not tail/gadget) — conservative:
            duses = uses.get(d, set()) - {i}
            if any(j in gadget for j in duses):
                continue
            # merge all touched into the first
            keep = touched[0]
            for bi in sorted(touched[1:], reverse=True):
                blocks[keep] |= blocks[bi]
                blk_wits[keep] |= blk_wits[bi]
                del blocks[bi]
                del blk_wits[bi]
            blocks[keep].add(i)
            blk_wits[keep] |= eq.witnesses - inputs
            changed = True

    # ---- per block: args and outputs
    summaries = []
    for bi, blk in enumerate(sorted(blocks, key=lambda b: min(b))):
        bw = set()
        for i in blk:
            bw |= eq_at[i].witnesses - inputs
        defined_in = set()
        seen_def = set(inputs)
        for i in sorted(eq_at):
            eq = eq_at[i]
            undef = [w for w in eq.witnesses if w not in seen_def]
            if len(undef) == 1:
                seen_def.add(undef[0])
                if i in blk:
                    defined_in.add(undef[0])
        # args: input wits + external wits this block reads, ordered by
        # descending coefficient in the block's earliest equations (the MDS
        # row signature), so arg pairing is consistent across blocks
        ext = set()
        for i in blk:
            ext |= (eq_at[i].witnesses & inputs) | (
                eq_at[i].witnesses - defined_in - inputs
            )
        order = {}
        for i in sorted(blk):
            coeffs = {}
            for c, vs in eq_at[i].monos:
                if len(vs) == 1 and vs[0] in ext and vs[0] not in order:
                    coeffs[vs[0]] = c
            for w in sorted(coeffs, key=lambda w: -coeffs[w]):
                order[w] = len(order)
        args = sorted(ext, key=lambda w: (order.get(w, 10**9), widx(w)))
        outs = sorted(
            {
                w
                for w in defined_in
                if (uses.get(w, set()) - blk) or in_tail(w)
            },
            key=widx,
        )
        summaries.append((blk, args, outs))
        print(
            f"block: {len(blk)} defs, args={args}, outputs={outs}",
            file=sys.stderr,
        )

    if len(summaries) < 2:
        sys.exit("FATAL: expected >= 2 permutation blocks")

    # ---- emit
    drop = set()
    for blk_set, _, _ in summaries:
        drop |= blk_set
    rewritten = {
        i: eq_to_smt(eq_at[i].monos, eq_at[i].const)
        for i in eq_at
        if i < synth_base and any(
            True for _ in [0]
        ) and i in defused_chunks
    }
    sort_idx = next(i for i, c in enumerate(chunks) if "define-sort" in c)
    out = []
    for i, c in enumerate(chunks):
        if i == sort_idx:
            out.append(c)
            out.append("".join(fresh_decls))
            for k in sorted(synth_chunks):
                if k not in drop:
                    out.append(synth_chunks[k])
            continue
        if i in drop:
            continue
        if i in rewritten:
            out.append(rewritten[i])
            continue
        if i == first_check:
            # Ackermann axioms for every pair of blocks with equal arity
            for a in range(len(summaries)):
                for b in range(a + 1, len(summaries)):
                    _, args_a, outs_a = summaries[a]
                    _, args_b, outs_b = summaries[b]
                    if len(args_a) != len(args_b) or len(outs_a) != len(outs_b):
                        continue
                    ante = " ".join(
                        f"(= {x} {y})" for x, y in zip(args_a, args_b)
                    )
                    cons = " ".join(
                        f"(= {x} {y})" for x, y in zip(outs_a, outs_b)
                    )
                    out.append(
                        f"; Ackermann functionality axiom: block{a} ~ block{b}\n"
                        f"(assert (=> (and {ante}) (and {cons})))\n\n"
                    )
        out.append(c)
    open(dst, "w").write("".join(out))
    print(f"wrote {dst}: dropped {len(drop)} block asserts, "
          f"{len(summaries)} blocks abstracted", file=sys.stderr)


if __name__ == "__main__":
    main()
