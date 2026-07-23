#!/usr/bin/env python3
"""uf_abstract.py <dump.smt2> <out.smt2> [--inputs N]
   uf_abstract.py <dump.smt2> <outdir>  --main --inputs N   (whole-main mode)

Piece B of the Merkle-root correctness argument: abstract the Poseidon2
permutation blocks of a NAVe SMT dump into UNINTERPRETED functions and keep
everything else (routing, chaining, the final combine, the verification
condition) verbatim.

The --main mode (see main_mode() at the bottom) abstracts the FULL
ownership-proof `main` dump: the commitment/message Poseidon2 cones, the
EdDSA verification cone V, and the (coarse) Merkle region, keeping only the
plumbing, and emits per-statement query files plus negative controls.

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


# =========================================================================
# --main mode: UF abstraction of the WHOLE ownership-proof `main` dump
# (ownership-proof-formal-main, ff-gb backend).
#
# Regions abstracted (DELETED; replaced by nothing but their free boundary
# witnesses — a strict over-approximation — plus, in the CHAIN statement
# files, Ackermann functionality axioms tying fresh "copy" applications of
# the same cones to the originals):
#   COMMIT  Poseidon2 x5_3 of (DS_C_CS, mt_index, commitment_r); the domain
#           separator is compiler-folded into the cone's constants. Output:
#           the 3-witness combo whose sum is the commitment (the compiler
#           never materializes the sum; the return equation and the message
#           cone both read the raw triple).
#   MSG     Poseidon2 x5_3 of (DS_OWNERSHIP_PROOF, commitment, nonce); args
#           are the COMMIT output triple + nonce. Output: 3-witness combo
#           (the signed message).
#   V       the ENTIRE EdDSA verification cone: x5_8 challenge hash,
#           on-curve/subgroup/identity checks, both scalar ladders, all bit
#           decompositions of s and of the challenge, Edwards/Montgomery
#           algebra, equality-gadget internals. Boundary inputs: pk.x, pk.y
#           (the two ACIR memory-read outputs), s, r0, r1 (ABI) and the MSG
#           output triple. Boundary outputs: the constant-pinned witnesses
#           (the compiler folded `assert(is_valid)` into two constant pins
#           on the final point's coordinates = the identity (0,1); the
#           subgroup check is folded the same way). The pin equations are
#           PULLED OUT of the cone and kept — they are the gate wiring.
#   MERKLE  coarse region: x5_16 leaf + 30 x5_2 levels FUSED with the
#           index/depth routing (symbolic-index selection makes them one
#           connected blob). Deleted wholesale; no statement here depends
#           on it (Merkle correctness is settled by S12*/B1/B2 elsewhere).
#
# Soundness invariant: cones are ONLY deleted (over-approximation: every
# model of the original satisfies the abstracted system). The only ADDED
# assertions are (a) per-statement negated properties + (check-sat) and
# (b) in CHAIN files, Ackermann functionality axioms of the form
#     (=> (and (= a1 a1') ...) (and (= o1 o1') ...))
# between a cone and a FRESH copy of it (fresh output constants), which are
# satisfied by interpreting the copy outputs as the cone's actual values —
# implied by functionality of the deleted code, nothing more. No axiom is
# emitted between the COMMIT and MSG cones: they have DIFFERENT folded
# domain-separator constants and are therefore different functions of their
# witness arguments (pairing them would be unsound).
# =========================================================================

import re as _re

BOOLOR_RE = None  # built lazily


def parse_assert_general(chunk):
    """Like parse_assert, plus (= poly poly)/(= poly const) forms."""
    eq = parse_assert(chunk)
    if eq is not None:
        return eq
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
    cr = dc.const_val(rhs)
    ml, cl = dc.parse_sum(lhs)
    if ml is None:
        return None
    if cr is not None:
        return dc.Eq(ml, (cl - cr) % dc.PRIME, 0)
    mr, cr2 = dc.parse_sum(rhs)
    if mr is None:
        return None
    monos = ml + [((dc.PRIME - c) % dc.PRIME, vs) for c, vs in mr]
    return dc.Eq(monos, (cl - cr2) % dc.PRIME, 0)


def wtokens(text):
    return set(_re.findall(r"\bw\d+\b", text))


def main_mode():
    import argparse

    ap = argparse.ArgumentParser()
    ap.add_argument("src")
    ap.add_argument("outdir")
    ap.add_argument("--main", action="store_true")
    ap.add_argument("--inputs", type=int, required=True,
                    help="ABI witness count INCLUDING the return witness")
    ap.add_argument("--name", default="mainuf")
    a = ap.parse_args()

    os.makedirs(a.outdir, exist_ok=True)
    text = open(a.src).read()
    chunks = split_exprs(text)
    first_check = next(
        i for i, c in enumerate(chunks) if c.lstrip().startswith("(check-sat")
    )

    boolor_re = _re.compile(
        r"\(assert\s*\(\s*or\s*\(=\s*(w\d+)\s*\(as ff0 FF\)\)"
        r"\s*\(=\s*\1\s*\(as ff1 FF\)\)\s*\)\s*\)"
    )

    eq_at, boolor_at, nonpoly = {}, {}, []
    for i, c in enumerate(chunks[:first_check]):
        if not c.lstrip().startswith("(assert"):
            continue
        m = boolor_re.match(" ".join(c.split()))
        if m:
            boolor_at[i] = m.group(1)
            continue
        eq = parse_assert_general(c)
        if eq is not None:
            eq_at[i] = eq
        else:
            nonpoly.append(i)

    print(f"[parse] poly={len(eq_at)} boolor={len(boolor_at)} "
          f"nonpoly={len(nonpoly)}")

    RET = f"w{a.inputs - 1}"
    ABI = {f"w{k}" for k in range(a.inputs)}

    # --- memory implications: read-result and address witnesses;
    #     actlit implications: actlit name -> VC witness pairing
    mem_reads, mem_addrs, actlit_map, actlit_chunks = [], set(), {}, set()
    for i in nonpoly:
        c = chunks[i]
        if "_m_" in c and "=>" in c:
            mr = _re.search(r"\(=\s*(w\d+)\s*_m_\d+_\d+_\d+\)", c)
            ma = _re.search(r"\(=\s*(w\d+)\s*\(as ff\d+ FF\)\)", c)
            if mr:
                mem_reads.append(mr.group(1))
            if ma:
                mem_addrs.add(ma.group(1))
        if "actlit" in c:
            actlit_chunks.add(i)
            am = _re.search(r"\(=>\s*(actlit_\d+)\s*\(=\s*(w\d+)", c)
            if am:
                actlit_map.setdefault(am.group(1), am.group(2))
    mem_reads = sorted(set(mem_reads), key=lambda w: int(w[1:]))
    MEMW = set(mem_reads) | mem_addrs
    actlit_wits = set(actlit_map.values())
    print(f"[mem] read outputs={mem_reads} addresses={sorted(mem_addrs)}")
    print(f"[vc]  actlit -> VC witness: {actlit_map}")
    if set(actlit_map) != {"actlit_0", "actlit_1"}:
        sys.exit("FATAL: expected exactly actlit_0 (M1) and actlit_1 (M2)")

    # --- uses map over poly eqs
    uses = {}
    for i, eq in eq_at.items():
        for w in eq.witnesses:
            uses.setdefault(w, set()).add(i)

    if len(mem_reads) == 2:
        # pre-select_pk encoding: chosen_pk = the two ACIR memory reads,
        # at addresses 2*idx (x) and 2*idx+1 (y)
        PKX, PKY = mem_reads
        print(f"[pk]  memory-read boundary: pk.x={PKX} pk.y={PKY}")
    elif not mem_reads:
        # select_pk encoding (branchless mux, zero memory opcodes):
        # (1) the y selector sum: >=5 quadratic monomials, each pairing a
        #     selector bool with one user_pk ABI witness; defines PKY.
        pkw = {f"w{k}" for k in range(3, 17)}
        selsums = []
        for i, eq in eq_at.items():
            quads = [(c, vs) for c, vs in eq.monos if len(vs) == 2]
            if len(quads) >= 5 and all(
                    len(set(vs) & pkw) == 1 for _, vs in quads):
                selsums.append(i)
        if len(selsums) != 1:
            sys.exit(f"FATAL: expected 1 full selector-sum eq, "
                     f"got {selsums}")
        ysum = selsums[0]
        sel_bools = {w for _, vs in eq_at[ysum].monos if len(vs) == 2
                     for w in vs if w not in pkw}
        PKY = next(w for w in eq_at[ysum].witnesses
                   if w not in pkw and w not in sel_bools)
        # (2) partial x sums: quads pair a selector bool with a pk wit
        #     (the compiler fused the curve constant a=168700 into them)
        partials, part_wits = [], set()
        for i, eq in eq_at.items():
            if i == ysum:
                continue
            quads = [(c, vs) for c, vs in eq.monos if len(vs) == 2]
            if quads and all(
                    len(set(vs) & pkw) == 1
                    and set(vs) - pkw <= sel_bools for _, vs in quads):
                partials.append(i)
                part_wits |= eq_at[i].witnesses - pkw - sel_bools
        # (3) recombinations: linear eqs over the partial wits + ONE new
        #     witness each. The compiler emits both  a*x  (consumed by the
        #     on-curve check) and  x = a^{-1} * (a*x)  — pk.x is the one
        #     whose recomb-coefficient times the partials' fused curve
        #     constant is 1; the others are auxiliary boundary witnesses
        #     (affine in pk.x through the KEPT mux equations).
        cq = {c % dc.PRIME for i in partials
              for c, vs in eq_at[i].monos if len(vs) == 2}
        if len(cq) != 1:
            sys.exit(f"FATAL: non-uniform partial-sum coefficients {cq}")
        cq = cq.pop()
        recomb = [
            i for i, eq in eq_at.items()
            if i not in partials and i != ysum
            and all(len(vs) == 1 for _, vs in eq.monos)
            and eq.witnesses & part_wits
            and len(eq.witnesses - part_wits) == 1
        ]
        if not 1 <= len(recomb) <= 2:
            sys.exit(f"FATAL: expected 1-2 pk.x recombination eqs, "
                     f"got {recomb}")
        PKX, PK_AUX = None, set()
        for i in recomb:
            eq = eq_at[i]
            w = next(iter(eq.witnesses - part_wits))
            cw = next(c for c, vs in eq.monos if vs == (w,))
            cp = {c % dc.PRIME for c, vs in eq.monos
                  if len(vs) == 1 and vs[0] in part_wits}
            if len(cp) != 1:
                sys.exit(f"FATAL: non-uniform recomb coefficients in {i}")
            # eq: cw*w + cp*sum(partials) = 0  ->  w = (-cp/cw) * a * x
            scale = (-cp.pop() * pow(cw, -1, dc.PRIME) * cq) % dc.PRIME
            if scale == 1:
                PKX = w
            else:
                PK_AUX.add(w)
                print(f"[pk]  auxiliary mux output {w} = "
                      f"{scale if scale < 10**7 else 'C'} * pk.x (kept "
                      f"plumbing ties it to pk.x)")
        if PKX is None:
            sys.exit("FATAL: no unit-scale recombination (pk.x) found")
        if len(uses.get(PKX, ())) < 50 or len(uses.get(PKY, ())) < 50:
            sys.exit("FATAL: mux outputs have implausibly low fan-out")
        print(f"[pk]  select_pk mux boundary: pk.x={PKX} pk.y={PKY} "
              f"(selector bools {sorted(sel_bools, key=widx)}; "
              f"{len(partials)} scaled partial sums {sorted(part_wits, key=widx)})")
    else:
        sys.exit("FATAL: unexpected memory-read count")
    if len(mem_reads) == 2:
        PK_AUX = set()

    # --- return equation and the commitment combo
    ret_eqs = sorted(uses.get(RET, set()))
    if len(ret_eqs) != 1:
        sys.exit(f"FATAL: return witness {RET} in {len(ret_eqs)} eqs, want 1")
    ret_eq = ret_eqs[0]
    if any(len(vs) > 1 for _, vs in eq_at[ret_eq].monos):
        sys.exit("FATAL: return equation is not linear")
    C_combo = sorted(eq_at[ret_eq].witnesses - {RET}, key=lambda w: int(w[1:]))
    print(f"[ret] chunk {ret_eq}: {RET} = sum{C_combo} (commitment combo)")

    blocked0 = ABI | MEMW | actlit_wits | set(C_combo) | {PKX, PKY} | PK_AUX

    # --- pass 1: union-find components over poly+boolor, cut at blocked0
    parent = {}

    def find(x):
        r = x
        while parent.get(r, r) != r:
            r = parent[r]
        while parent.get(x, x) != x:
            parent[x], x = r, parent[x]
        return r

    def union(x, y):
        rx, ry = find(x), find(y)
        if rx != ry:
            parent[rx] = ry

    def components(blocked):
        parent.clear()
        owner = {}
        nodes = list(eq_at) + list(boolor_at)
        for i in nodes:
            parent.setdefault(i, i)
            ws = (eq_at[i].witnesses if i in eq_at else {boolor_at[i]})
            for w in ws:
                if w in blocked:
                    continue
                if w in owner:
                    union(i, owner[w])
                else:
                    owner[w] = i
        comps = {}
        for i in nodes:
            comps.setdefault(find(i), set()).add(i)
        return list(comps.values())

    def comp_wits(comp):
        ws = set()
        for i in comp:
            ws |= eq_at[i].witnesses if i in eq_at else {boolor_at[i]}
        return ws

    comps1 = components(blocked0)
    print(f"[pass1] {len(comps1)} components")

    # locate COMMIT (contacts {mt_index,commitment_r}+C_combo, produces the
    # combo) and the fused MSG+V component (contacts include nonce+C_combo)
    W_MT, W_CR, W_NONCE = "w21", "w52", "w2"
    W_S, W_R0, W_R1 = "w18", "w19", "w20"
    commit_comp = msgv_comp = None
    for comp in comps1:
        ws = comp_wits(comp)
        contacts = ws & blocked0
        if contacts & set(C_combo):
            if W_NONCE in contacts:
                if not contacts <= (set(C_combo) | {W_NONCE, W_S, W_R0,
                                                    W_R1, PKX, PKY}
                                    | PK_AUX):
                    sys.exit(f"FATAL: fused MSG+V comp has unexpected "
                             f"contacts {sorted(contacts - set(C_combo))}")
                msgv_comp = comp
            elif contacts <= set(C_combo) | {W_MT, W_CR}:
                commit_comp = comp
            elif comp == {ret_eq}:
                pass
            else:
                sys.exit(f"FATAL: unclassifiable C_combo-touching component "
                         f"contacts={sorted(contacts)}")
    if commit_comp is None or msgv_comp is None:
        sys.exit("FATAL: COMMIT or MSG+V component not found")
    commit_comp = set(commit_comp) - {ret_eq}
    print(f"[commit] {len(commit_comp)} constraints, args "
          f"[{W_MT}, {W_CR}], outputs {C_combo}")

    # --- grow the MSG cone inside the fused component, definitionally,
    # from the prelude equations that read the commitment combo. Absorption
    # rule: an equation joins when all its witnesses are already in the cone
    # (or are the allowed args C_combo+nonce) except exactly one new one,
    # and it touches NO other blocked witness. x5_8 equations always touch
    # pk/r witnesses (directly or via partial sums that do), so the growth
    # stops exactly at the message boundary; the size check below verifies
    # this against the independently-found COMMIT cone.
    msg_args = set(C_combo) | {W_NONCE}
    grown = set()
    W = set()
    changed = True
    while changed:
        changed = False
        for i in msgv_comp:
            if i in grown or i not in eq_at:
                continue
            ws = eq_at[i].witnesses
            if (ws & blocked0) - msg_args:
                continue
            if not ws & (W | msg_args):
                continue      # no contact with the cone yet (e.g. pins)
            new = ws - W - msg_args
            if len(new) <= 1:
                grown.add(i)
                W |= new
                changed = True
    msg_comp = grown
    if len(msg_comp) != len(commit_comp):
        sys.exit(f"FATAL: MSG cone size {len(msg_comp)} != COMMIT cone size "
                 f"{len(commit_comp)} — growth leaked or under-approximated")
    # shape cross-check over the nonlinear equations (same permutation,
    # different folded constants; boundary/prelude arities differ, so the
    # comparison is over the quadratic skeleton)
    def profile(comp):
        return sorted(
            (len(eq_at[i].monos), max(len(vs) for _, vs in eq_at[i].monos))
            for i in comp
            if i in eq_at and any(len(vs) >= 2 for _, vs in eq_at[i].monos)
        )
    if profile(msg_comp) != profile(commit_comp):
        sys.exit("FATAL: MSG/COMMIT quadratic-skeleton profiles differ")
    # message combo: witnesses defined in MSG and read outside it
    M_combo = sorted(
        (w for w in W if any(j not in msg_comp for j in uses.get(w, set()))),
        key=lambda w: int(w[1:]),
    )
    print(f"[msg] {len(msg_comp)} constraints (profile == COMMIT), args "
          f"[{'+'.join(C_combo)}, {W_NONCE}], outputs {M_combo}")
    if len(M_combo) != len(C_combo):
        sys.exit(f"FATAL: message combo {M_combo} width != commitment combo")

    # --- V cone = the fused component minus the MSG cone
    v_comp = set(msgv_comp) - msg_comp
    v_ws = comp_wits(v_comp)
    v_contacts = (v_ws & (blocked0 | set(M_combo)))
    v_boundary_in = {PKX, PKY, W_S, W_R0, W_R1} | set(M_combo) | PK_AUX
    # the select_pk mux (if present) must NOT be inside the fused component
    # (its outputs PKX/PKY/PK_AUX are blocked, so it stays a separate,
    # KEPT component)
    if not v_contacts <= v_boundary_in:
        sys.exit(f"FATAL: V cone touches unexpected witnesses "
                 f"{sorted(v_contacts - v_boundary_in)}")
    print(f"[V] {len(v_comp)} constraints, boundary inputs "
          f"pk.x={PKX} pk.y={PKY} s={W_S} r0={W_R0} r1={W_R1} "
          f"msg={'+'.join(M_combo)}")

    # --- pull constant-pin equations out of V (the folded gate wiring):
    # single-witness equations c*w + k = 0 pin a cone-defined witness to a
    # constant. They are original circuit constraints (assert(is_valid) and
    # the subgroup-check assert, coordinate-folded) — they stay, and their
    # witnesses become the cone's outputs.
    def pin_of(i):
        eq = eq_at.get(i)
        if eq is None or len(eq.witnesses) != 1:
            return None
        if any(len(vs) != 1 for _, vs in eq.monos):
            return None
        w = next(iter(eq.witnesses))
        cc = sum(c for c, vs in eq.monos) % dc.PRIME
        return w, (-eq.const * pow(cc, -1, dc.PRIME)) % dc.PRIME

    v_pins = sorted(
        (i for i in v_comp if pin_of(i)), key=lambda i: i
    )
    v_pin_info = [(i,) + pin_of(i) for i in v_pins]
    for i, w, val in v_pin_info:
        print(f"[V-pin] chunk {i}: {w} = {val}  (kept as gate wiring; "
              f"{w} becomes a V output)")
    if len(v_pin_info) < 2:
        sys.exit("FATAL: no folded gate pins found inside V")
    gate = v_pin_info[-2:]           # last pin pair = the main gate
    (gi_x, GX, gvx), (gi_y, GY, gvy) = gate
    if (gvx, gvy) != (0, 1):
        sys.exit(f"FATAL: final V pin pair is ({gvx},{gvy}), expected the "
                 f"BabyJubJub identity (0,1)")
    v_out = [w for _, w, _ in v_pin_info]
    v_comp -= set(v_pins)
    print(f"[gate] final point ({GX},{GY}) pinned to the identity (0,1) — "
          f"GATE WIRING targets these")

    # --- classify the remaining components (pass 1 list)
    merkle_abi = {f"w{k}" for k in range(3, 17)} | {"w0", "w1", W_MT} | {
        f"w{k}" for k in range(22, 52)
    }
    delete_comps = {"COMMIT": commit_comp, "MSG": msg_comp, "V": v_comp}
    merkle_n = 0
    kept_comps = []
    for comp in comps1:
        if comp is msgv_comp or set(comp) & (commit_comp | {ret_eq}):
            continue
        ws = comp_wits(comp)
        contacts = ws & blocked0
        has_quad = any(
            i in eq_at and any(len(vs) > 1 for _, vs in eq_at[i].monos)
            for i in comp
        )
        if has_quad and contacts <= merkle_abi and len(comp) > 50:
            delete_comps[f"MERKLE{merkle_n}"] = set(comp)
            merkle_n += 1
        else:
            kept_comps.append(comp)
    pulled_wits = set(v_out)
    for name, comp in delete_comps.items():
        if name.startswith("MERKLE"):
            ws = comp_wits(comp)
            print(f"[{name}] {len(comp)} constraints, contacts "
                  f"{sorted(ws & blocked0, key=lambda w: int(w[1:]))}")
            # pull pins out of the merkle region too (depth/index gates)
            mp = [i for i in comp if pin_of(i)]
            for i in mp:
                w, val = pin_of(i)
                pulled_wits.add(w)
                print(f"[{name}-pin] chunk {i}: {w} = {val} (kept)")
            comp -= set(mp)

    # --- deletion set + closure check
    DEL = set()
    for comp in delete_comps.values():
        DEL |= comp
    internal = {}
    for name, comp in delete_comps.items():
        internal[name] = (comp_wits(comp) - blocked0 - set(M_combo)
                          - pulled_wits)
    kept_eq_ws = set()
    for i in eq_at:
        if i not in DEL:
            kept_eq_ws |= eq_at[i].witnesses
    for i in boolor_at:
        if i not in DEL:
            kept_eq_ws.add(boolor_at[i])
    tail_ws = set()
    for i in nonpoly:
        tail_ws |= wtokens(chunks[i])
    tail_ws |= wtokens("".join(chunks[first_check:]))
    for name, ws in internal.items():
        leak = ws & (kept_eq_ws | tail_ws)
        if leak:
            sys.exit(f"FATAL closure violation: {len(leak)} internal "
                     f"witnesses of {name} are read outside the cone, e.g. "
                     f"{sorted(leak)[:10]}")
    print(f"[closure] OK — no kept constraint reads any cone-internal "
          f"witness ({sum(len(v) for v in internal.values())} internal "
          f"witnesses across {len(delete_comps)} cones)")
    print(f"[delete] {len(DEL)} of {len(eq_at) + len(boolor_at)} "
          f"constraints removed; {len(eq_at) + len(boolor_at) - len(DEL)} "
          f"kept + {len(nonpoly)} non-polynomial kept")

    # --- discover statement witnesses
    # M1: actlit_0 pins wV; wV = copy of the product-==-0 gadget bool
    w_m1 = actlit_map["actlit_0"]
    m1_copy = [i for i in uses.get(w_m1, set())][0]
    m1_bool = next(iter(eq_at[m1_copy].witnesses - {w_m1}))
    gA = [i for i in uses[m1_bool]
          if eq_at[i].const != 0 and any(len(v) == 2 for _, v in eq_at[i].monos)]
    gB = [i for i in uses[m1_bool] if i != m1_copy and i not in gA]
    quadA = next(vs for _, vs in eq_at[gA[0]].monos if len(vs) == 2)
    quadB = next(vs for _, vs in eq_at[gB[0]].monos if len(vs) == 2)
    m1_diff = next(w for w in quadA if w in quadB)          # full product
    m1_hint = next(w for w in quadA if w != m1_diff and w != m1_bool)
    # sub-product (product over {0..5}) for the false-claim control
    ddef = [i for i in uses[m1_diff]
            if i not in (gA[0], gB[0])
            and any(len(vs) == 2 and m1_diff not in vs
                    for vs in (v for _, v in eq_at[i].monos))]
    dq = next(vs for _, vs in eq_at[ddef[0]].monos if len(vs) == 2)
    lin6 = [w for w in dq if any(
        len(eq_at[j].witnesses) == 2 and "w17" in eq_at[j].witnesses
        and all(len(v) == 1 for _, v in eq_at[j].monos)
        for j in uses.get(w, set()))]
    m1_sub = next(w for w in dq if w not in lin6)
    print(f"[M1] actlit wit={w_m1} bool={m1_bool} product={m1_diff} "
          f"inv-hint={m1_hint} product6={m1_sub}")

    # M2: the nonce^2 Brillig pin  (w = nonce*nonce)
    m2_cands = [
        i for i, eq in eq_at.items() if i not in DEL
        and any(vs == (W_NONCE, W_NONCE) for _, vs in eq_at[i].monos)
        and len(eq.witnesses) == 2
    ]
    if len(m2_cands) != 1:
        sys.exit(f"FATAL: expected 1 nonce^2 pin, found {m2_cands}")
    m2_pin_chunk = m2_cands[0]
    m2_wit = next(w for w in eq_at[m2_pin_chunk].witnesses if w != W_NONCE)
    w_m2 = actlit_map["actlit_1"]
    m2_vc_pin = [i for i in uses.get(w_m2, set())][0]
    print(f"[M2] brillig output={m2_wit} pinned by chunk {m2_pin_chunk}; "
          f"VC witness {w_m2} compiler-pinned to 1 by chunk {m2_vc_pin} "
          f"(compiler-discharged VC)")

    # --- emit files ------------------------------------------------------
    # Files whose tail is a plain (check-sat) drop the 4 actlit implication
    # asserts (they are not needed and keeping them would require a side
    # argument that every model extends to an actlit valuation); the two
    # files replaying NAVe's own VCs keep them verbatim.
    NAME = a.name

    def emit(fname, tail, drop_chunks=(), patch=None, note="",
             keep_actlits=False):
        out = []
        for i, c in enumerate(chunks[:first_check]):
            if i in DEL or i in drop_chunks:
                continue
            if not keep_actlits and i in actlit_chunks:
                continue
            if patch and i in patch:
                out.append(patch[i])
                continue
            out.append(c)
        path = os.path.join(a.outdir, fname)
        with open(path, "w") as f:
            if note:
                f.write("".join(f"; {l}\n" for l in note.splitlines()) + "\n")
            f.write("".join(out))
            f.write("\n" + tail + "\n")
        print(f"[emit] {path}")
        return path

    ff0, ff1 = "(as ff0 FF)", "(as ff1 FF)"

    # statement files -----------------------------------------------------
    emit(f"{NAME}.M1.UF-ABSTRACTED.smt2",
         "(check-sat-assuming (\n  actlit_0\n))",
         keep_actlits=True,
         note="STATEMENT M1: pk_index in {0..6} inside full main "
              "(original NAVe actlit_0 VC; unsat = proven)")

    emit(f"{NAME}.M2-actlit.UF-ABSTRACTED.smt2",
         "(check-sat-assuming (\n  actlit_1\n))",
         keep_actlits=True,
         note=f"STATEMENT M2 (actlit form): COMPILER-DISCHARGED — the Noir "
              f"SSA folded the VC to constant true ({w_m2} := 1, chunk "
              f"{m2_vc_pin}); unsat here certifies only the folding.")

    emit(f"{NAME}.M2-pin.UF-ABSTRACTED.smt2",
         f"(assert (not (= {m2_wit} (ff.mul {W_NONCE} {W_NONCE}))))\n"
         f"(check-sat)",
         note=f"STATEMENT M2 (semantic form): the Brillig output {m2_wit} "
              f"(nonce_squared) equals nonce^2 in every satisfying witness. "
              f"unsat = proven.")

    # M2 minimal-base variant: UNSAT over a SUBSET of the kept constraints
    # is sound a fortiori (dropping constraints only enlarges the model
    # set); the pin equation alone refutes the negation, which sidesteps
    # the whole-system Groebner grind the full-base file provokes.
    sort_idx = next(i for i, c in enumerate(chunks) if "define-sort" in c)
    hdr = "".join(chunks[: sort_idx + 1])
    m2min = os.path.join(a.outdir, f"{NAME}.M2-pin-min.UF-ABSTRACTED.smt2")
    with open(m2min, "w") as f:
        f.write("; STATEMENT M2 (semantic form, minimal base): the verbatim\n"
                f"; pin constraint (chunk {m2_pin_chunk} of the dump) alone\n"
                "; refutes the negated property. Sound a fortiori for the\n"
                "; full constraint system. unsat = proven.\n\n")
        f.write(hdr)
        f.write(f"(declare-const {W_NONCE} FF)\n"
                f"(declare-const {m2_wit} FF)\n\n")
        f.write(chunks[m2_pin_chunk])
        f.write(f"\n(assert (not (= {m2_wit} (ff.mul {W_NONCE} "
                f"{W_NONCE}))))\n(check-sat)\n")
    print(f"[emit] {m2min}")
    m2minneg = os.path.join(a.outdir,
                            f"{NAME}.NEG-M2-min.UF-ABSTRACTED.smt2")
    with open(m2minneg, "w") as f:
        f.write("; NEGATIVE CONTROL (M2 minimal base, pin removed): without\n"
                "; the pin constraint the Brillig output is free. "
                "MUST be sat.\n\n")
        f.write(hdr)
        f.write(f"(declare-const {W_NONCE} FF)\n"
                f"(declare-const {m2_wit} FF)\n\n")
        f.write(f"(assert (not (= {m2_wit} (ff.mul {W_NONCE} "
                f"{W_NONCE}))))\n(check-sat)\n(get-model)\n")
    print(f"[emit] {m2minneg}")

    ob_neg = (f"(assert (not (= {RET} (ff.add {' '.join(C_combo)}))))\n"
              f"(check-sat)")
    emit(f"{NAME}.OUTPUT-BINDING.UF-ABSTRACTED.smt2", ob_neg,
         note=f"STATEMENT OUTPUT-BINDING: the public output {RET} equals "
              f"the sum of the COMMIT cone's output triple {C_combo} "
              f"= H_C(mt_index={W_MT}, r={W_CR}). unsat = proven.")

    gw_neg = (f"(assert (not (and (= {GX} {ff0}) (= {GY} {ff1}))))\n"
              f"(check-sat)")
    emit(f"{NAME}.GATE-WIRING.UF-ABSTRACTED.smt2", gw_neg,
         note=f"STATEMENT GATE-WIRING: the constraints force V's output "
              f"point ({GX},{GY}) to the BabyJubJub identity (0,1) — the "
              f"coordinate-folded form of `is_valid = 1`. unsat = proven.")

    # CHAIN: fresh copies of COMMIT, MSG, V + functionality axioms; proves
    # accept => V(pk, s, R, H_M(H_C(mt_index, r), nonce)) accepts AND the
    # H_C application sums to the public output. (MESSAGE BINDING + gate.)
    n = len(C_combo)
    ufc = [f"ufc_{k}" for k in range(n)]
    ufm = [f"ufm_{k}" for k in range(n)]
    ufv = [f"ufv_{k}" for k in range(len(v_out))]
    gxi, gyi = v_out.index(GX), v_out.index(GY)
    v_args = [PKX, PKY, W_S, W_R0, W_R1] + sorted(PK_AUX, key=widx)

    def chain_tail(msg_ante_pairs):
        d = "".join(f"(declare-const {x} FF)\n" for x in ufc + ufm + ufv)
        ax1 = (f"(assert (=> (and (= {W_MT} {W_MT}) (= {W_CR} {W_CR})) "
               f"(and " + " ".join(f"(= {x} {w})" for x, w in zip(ufc, C_combo))
               + ")))\n")
        ax2 = (f"(assert (=> (and "
               + " ".join(f"(= {x} {w})" for x, w in msg_ante_pairs)
               + f" (= {W_NONCE} {W_NONCE})) (and "
               + " ".join(f"(= {x} {w})" for x, w in zip(ufm, M_combo))
               + ")))\n")
        ax3 = (f"(assert (=> (and "
               + " ".join(f"(= {w} {w})" for w in v_args)
               + " " + " ".join(f"(= {x} {w})" for x, w in zip(ufm, M_combo))
               + ") (and "
               + " ".join(f"(= {x} {w})" for x, w in zip(ufv, v_out))
               + ")))\n")
        neg = (f"(assert (not (and (= {ufv[gxi]} {ff0}) (= {ufv[gyi]} {ff1}) "
               f"(= (ff.add {' '.join(ufc)}) {RET}))))\n(check-sat)")
        return d + ax1 + ax2 + ax3 + neg

    emit(f"{NAME}.CHAIN.UF-ABSTRACTED.smt2",
         chain_tail(list(zip(ufc, C_combo))),
         note="STATEMENT CHAIN (message binding, end to end): fresh "
              "applications ufc=H_C(mt_index,r), ufm=H_M(ufc,nonce), "
              "ufv=V(pk,s,r0,r1,ufm) tied to the circuit's cones by "
              "Ackermann functionality axioms; the circuit forces the "
              "composed chain to accept AND sum(ufc)=public output. "
              "unsat = proven.")

    # negative controls ---------------------------------------------------
    pins_common = (f"(assert (= w1 {ff0}))\n(assert (= {W_MT} (as ff5 FF)))\n"
                   f"(assert (= {W_CR} (as ff7 FF)))\n"
                   f"(assert (= {W_NONCE} {ff1}))\n")

    emit(f"{NAME}.NEG-M1-wire.UF-ABSTRACTED.smt2",
         f"(assert (= w17 {ff0}))\n(assert (= w1 {ff0}))\n"
         f"(assert (= {W_NONCE} {ff1}))\n"
         "(check-sat-assuming (\n  actlit_0\n))\n(get-model)",
         patch={m1_copy: f"(assert (= {m1_hint} {w_m1}))\n"},
         keep_actlits=True,
         note=f"NEGATIVE CONTROL (M1, corrupted wiring witness): the VC "
              f"witness {w_m1} is rewired from the gadget bool {m1_bool} to "
              f"the free inverse hint {m1_hint}. MUST be sat.")

    emit(f"{NAME}.NEG-M1-claim.UF-ABSTRACTED.smt2",
         f"(assert (= w17 (as ff6 FF)))\n{pins_common}"
         f"(assert (not (= {m1_sub} {ff0})))\n(check-sat)\n(get-model)",
         note=f"NEGATIVE CONTROL (M1, false claim): 'pk_index in {{0..5}}' "
              f"(product6 {m1_sub} == 0) with pk_index pinned to 6. "
              f"MUST be sat.")

    emit(f"{NAME}.NEG-M2.UF-ABSTRACTED.smt2",
         f"(assert (= {W_NONCE} {ff1}))\n(assert (= w17 {ff0}))\n"
         f"(assert (= w1 {ff0}))\n"
         f"(assert (not (= {m2_wit} (ff.mul {W_NONCE} {W_NONCE}))))\n"
         f"(check-sat)\n(get-model)",
         drop_chunks={m2_pin_chunk},
         note=f"NEGATIVE CONTROL (M2, pin removed): without chunk "
              f"{m2_pin_chunk} the Brillig output {m2_wit} is free. "
              f"MUST be sat (P5-neg analogue).")

    emit(f"{NAME}.NEG-OB.UF-ABSTRACTED.smt2",
         f"(assert (= w17 {ff0}))\n(assert (= w1 {ff0}))\n"
         f"(assert (= {W_NONCE} {ff1}))\n"
         f"(assert (not (= {RET} (ff.add {C_combo[0]} {C_combo[1]} "
         f"{M_combo[2]}))))\n(check-sat)\n(get-model)",
         note=f"NEGATIVE CONTROL (OUTPUT-BINDING, corrupted wiring witness): "
              f"{C_combo[2]} replaced by the message-cone output "
              f"{M_combo[2]}. MUST be sat.")

    emit(f"{NAME}.NEG-GW.UF-ABSTRACTED.smt2",
         f"(assert (= w17 {ff0}))\n(assert (= w1 {ff0}))\n"
         f"(assert (= {W_NONCE} {ff1}))\n{gw_neg}\n(get-model)",
         drop_chunks={gi_x, gi_y},
         note=f"NEGATIVE CONTROL (GATE-WIRING, pins removed): without the "
              f"two constant pins (chunks {gi_x},{gi_y}) the output point "
              f"is free. MUST be sat.")

    swapped = list(zip(ufc, C_combo))
    swapped[0], swapped[1] = (swapped[0][0], swapped[1][1]), \
                             (swapped[1][0], swapped[0][1])
    emit(f"{NAME}.NEG-CHAIN.UF-ABSTRACTED.smt2",
         f"(assert (= w17 {ff0}))\n(assert (= w1 {ff0}))\n"
         f"(assert (= {W_NONCE} {ff1}))\n" + chain_tail(swapped),
         note="NEGATIVE CONTROL (CHAIN, corrupted axiom pairing): the "
              "message-cone functionality axiom pairs ufc_0 with the WRONG "
              "commit output (operands swapped) — simulating a skeleton bug."
              " MUST be sat.")

    emit(f"{NAME}.SAT-PROBE.UF-ABSTRACTED.smt2",
         f"(assert (= w17 {ff0}))\n(assert (= w1 {ff0}))\n"
         f"(assert (= {W_NONCE} {ff1}))\n(check-sat)",
         note="NON-VACUITY PROBE: the abstracted base itself (with a few "
              "convenience input pins) must be sat, else every unsat above "
              "would be vacuous.")

    print("[done]")


if __name__ == "__main__":
    if "--main" in sys.argv:
        main_mode()
    else:
        main()
