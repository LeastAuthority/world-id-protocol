#!/usr/bin/env python3
"""Syntactic determinism + congruence checker for NAVe ACIR->SMT dumps.

Rationale (see formal-translation/README.md, take-away 6): SMT solvers cannot
prove Poseidon2 "congruence" statements (two evaluations of the same circuit
code on equal inputs give equal outputs) at practical budgets — the Groebner
ideal blows up. But those statements do not need search at all: in the
compiled ACIR, a hash permutation is a straight-line chain of *definitions*.
This tool verifies that structurally, by induction, in milliseconds:

CHECK A1 (determinism / unique-definedness)
  A witness w is DEFINED by an equation E iff
    - w occurs in E in exactly one monomial,
    - that monomial is c*w with a CONSTANT coefficient c != 0 (so E is linear
      in w and uniquely solvable for it, whatever the other values are), and
    - every other witness in E is an input or already defined.
  Fixpoint: starting from the declared inputs (ACIR puts the circuit's
  parameters in the first witness indices), repeatedly apply the rule. If
  every witness ends up input/defined, the circuit is DETERMINISTIC: every
  witness — in particular every output — is a mathematical function of the
  inputs, for any satisfying assignment.
  Bit-decomposition rule: an equation w = sum(2^i * b_i) where every b_i is
  boolean-constrained (assert (or (= b 0) (= b 1))) and the weights are the
  distinct powers 2^0..2^(k-1), k <= 253, uniquely determines all b_i from a
  defined w (uniqueness of binary representation below the field modulus).
  Witnesses that remain underivable are reported with their forward uses —
  legitimate ones are free hints of verify_assert equality gadgets (the
  inverse hint is unconstrained when the compared values are equal) and must
  not feed anything except the VC boolean.

  Guarded-split rule: loop bodies predicated on a defined boolean p compile
  the in-body shift  idx >>= 1  to  (p-1)*(2q + b - idx) = 0  with q, b only
  range-constrained otherwise. When p = 1 the digits are genuinely FREE (any
  range value satisfies the circuit), so they are never marked defined; they
  are quarantined instead. The circuit only consumes them through masked
  products z = d*g with g = gamma*(1-p): those z ARE functions of the inputs
  (two-case analysis, see the rule comment) and get synthetic definitions in
  terms of the unguarded "twin" split of the same value.

CHECK A2 (structural congruence)
  Seed an equivalence relation from copy equations (c*wa - c*wb = 0) — these
  are the harness's `assert(x2 == x)` input equalities. Then congruence-close
  over definitions: if wa := P(u1..uk) and wb := P(v1..vk) with the SAME
  normalized polynomial shape (coefficients scaled so the defined witness has
  coefficient -1) and ui ~ vi, then wa ~ wb. At fixpoint, report whether the
  requested target pair (e.g. the two chain outputs compared by the VC) is in
  the same class. If yes, the congruence statement (c1 == c2) HOLDS for every
  satisfying assignment — proven by structural induction, no solver involved.

  Conditional congruence (guarded loops): with per-level skip booleans
  p_0 => p_1 => ... (implications derived by integer reasoning over the
  compare-decompositions, see the comments in check_a2), two witnesses can
  be equal only on the executed branch (p_k = 0). A per-level relation R_k
  ("equal in every satisfying assignment with p_k = 0") is congruence-closed
  with p_j (j <= k) pinned to 0; it pairs the two chains' hash levels whose
  inputs agree only when the level executes. The masked canonical form then
  rewrites any polynomial A + p_k*B (p_k boolean) branchwise as
  [p_k=0 -> A rewritten by R_k, p_k=1 -> A+B], so nested mux chains like
  cur_{k+1} = p_k*cur_k + (1-p_k)*level_k compare structurally: identical
  forms mean equal functions, by case analysis over the boolean predicates.
  The verify_assert difference is discharged when its masked canonical form
  is zero in every branch.

  Deep canonical form (unguarded chains): two unpredicated evaluations of
  the same loop materialize intermediate values at different witness
  granularity (one keeps diff_k = cur_k - sibling fused into the next
  hash's input, the other keeps cur_k). A bounded definitional expansion
  (deep_canon/deep_pass) inlines small multi-term definitions until both
  chains' shapes reach a shared basis; expansions stop at witnesses that
  are already paired and at "anchors" — witnesses provably related by a
  LINEAR identity (equal nonlinear shape parts imply w = target + linear
  difference), which keeps the expansion linear in the loop depth. The
  final difference is discharged by deep_zero when its expansion
  normalizes to the zero polynomial over the congruence classes.

Soundness argument, in one line per check:
  A1: a linear equation c*w + t = 0 with constant c != 0 has exactly one
      solution w = -t/c in a field, so by induction over the definition order
      every witness value is forced by the inputs.
  A2: equal inputs + identical defining polynomial + uniqueness (A1) =>
      equal values, by induction along the two definition chains.

Trust base: this parser + the claim that the dump faithfully mirrors the
ACIR (same trust as the SMT pipeline itself, minus cvc5).

Usage:
  definitional_checker.py DUMP.smt2 --inputs N [--prove-vc]
    --inputs N   number of circuit input witnesses (w0..w{N-1}); from the ABI
    --prove-vc   locate verify_assert equality gadgets and report whether
                 their compared operands unify under A2
"""

import argparse
import os
import re
import sys
from fractions import Fraction

# the deep canonical form recurses through the definition DAG (longest
# chains: hash towers x loop levels), well past the default limit
sys.setrecursionlimit(200000)

DEBUG = bool(os.environ.get("DEFCHK_DEBUG"))

PRIME = 21888242871839275222246405745257275088548364400416034343698204186575808495617

POW2 = {2 ** i for i in range(254)}
NEGPOW2 = {PRIME - 2 ** i: 2 ** i for i in range(254)}


def normalize_split(v_poly, v_const, flat, digitmap):
    """If every flat weight is negative, negate the whole record
    (sum V*key + Vc == sum flat*bits  <=>  the negated equation), so that
    records of the same split written in opposite orientations compare
    equal. Pure re-orientation; no semantic change."""
    if flat and all(w in NEGPOW2 for w in flat):
        flat = {(-w) % PRIME: b for w, b in flat.items()}
        v_poly = {k: (-c) % PRIME for k, c in v_poly.items()}
        v_const = (-v_const) % PRIME
        digitmap = [(d, (-cd) % PRIME, scst, sw) for d, cd, scst, sw in digitmap]
    return v_poly, v_const, flat, digitmap


def flat_weights_ok(flat):
    """Distinct signed power-of-two weights are uniquely decodable when
    (a) all positive: total < p (uniqueness of binary representation);
    (b) all negative: negating the equation reduces to case (a);
    (c) mixed: the negative range total stays below the smallest positive
        weight, so the positive part is forced first, then the negative part.
    """
    pos = [k for k in flat if k in POW2]
    neg = [NEGPOW2[k] for k in flat if k in NEGPOW2]
    if len(pos) + len(neg) != len(flat):
        return False
    if sum(pos) + sum(neg) >= PRIME:
        return False
    if neg and pos and min(pos) <= sum(neg):
        return False
    return True


# ---------------------------------------------------------------- s-expr ----
def tokenize(text):
    text = re.sub(r";[^\n]*", "", text)
    return re.findall(r"\(|\)|[^\s()]+", text)


def parse_all(tokens):
    exprs, stack, cur = [], [], []
    for t in tokens:
        if t == "(":
            stack.append(cur)
            cur = []
        elif t == ")":
            done = cur
            cur = stack.pop()
            cur.append(done)
        else:
            cur.append(t)
        if not stack and cur:
            exprs.extend(cur)
            cur = []
    return [e for e in exprs if isinstance(e, list)]


def const_val(node):
    """(as ffN FF) -> int mod p, else None."""
    if isinstance(node, list) and len(node) == 3 and node[0] == "as" and node[1].startswith("ff"):
        return int(node[1][2:]) % PRIME
    return None


# ------------------------------------------------------------ equations ----
class Eq:
    """Polynomial equation sum(monomials) + const = 0 over witnesses."""

    __slots__ = ("monos", "const", "witnesses", "idx")

    def __init__(self, monos, const, idx):
        self.monos = monos          # list of (coeff:int, vars:tuple(sorted))
        self.const = const
        self.idx = idx
        self.witnesses = set(v for _, vs in monos for v in vs)


def parse_sum(node):
    """Parse the ff.add/ff.mul tree into (monomials, const). Returns None if
    the node contains anything other than +,*,constants,witnesses."""
    monos, const = [], 0

    def addend(n):
        nonlocal const
        c = const_val(n)
        if c is not None:
            const = (const + c) % PRIME
            return True
        if isinstance(n, str):
            monos.append((1, (n,)))
            return True
        if isinstance(n, list) and n and n[0] == "ff.mul":
            coeff, vs = 1, []
            for f in n[1:]:
                cv = const_val(f)
                if cv is not None:
                    coeff = coeff * cv % PRIME
                elif isinstance(f, str):
                    vs.append(f)
                else:
                    return False
            monos.append((coeff, tuple(sorted(vs))))
            return True
        if isinstance(n, list) and n and n[0] == "ff.add":
            return all(addend(x) for x in n[1:])
        if isinstance(n, list) and n and n[0] == "ff.bitsum":
            # (ff.bitsum b0 b1 ... bk) = sum(2^i * b_i)
            for i, f in enumerate(n[1:]):
                if not isinstance(f, str):
                    return False
                monos.append((pow(2, i, PRIME), (f,)))
            return True
        if isinstance(n, list) and n and n[0] == "ff.neg" and len(n) == 2:
            sub_m, sub_c = parse_sum(n[1]) or (None, None)
            if sub_m is None:
                return False
            for c2, vs in sub_m:
                monos.append((-c2 % PRIME, vs))
            const = (const - sub_c) % PRIME
            return True
        return False

    return (monos, const) if addend(node) else (None, None)


def load(path):
    exprs = parse_all(tokenize(open(path).read()))
    eqs, bools, guards, others = [], set(), [], []
    stop = False
    for e in exprs:
        if not isinstance(e, list) or not e:
            continue
        if e[0] == "check-sat" or e[0] == "check-sat-assuming":
            stop = True
        if stop or e[0] != "assert":
            continue
        body = e[1]
        # boolean-ness: (or (= b ff0) (= b ff1))
        if (isinstance(body, list) and body and body[0] == "or" and len(body) == 3
                and all(isinstance(d, list) and d[0] == "=" for d in body[1:])):
            vals = sorted(const_val(d[2]) for d in body[1:])
            if vals == [0, 1] and body[1][1] == body[2][1] and isinstance(body[1][1], str):
                bools.add(body[1][1])
                continue
        # guards: (=> actlit ...) — VC machinery, not circuit constraints
        if isinstance(body, list) and body and body[0] == "=>":
            guards.append(body)
            continue
        # main shape: (= SUM (as ff0 FF)), plus alias shapes (= SUM w)/(= w SUM)
        if isinstance(body, list) and len(body) == 3 and body[0] == "=":
            lhs, rhs = body[1], body[2]
            monos = None
            if const_val(rhs) == 0:
                monos, const = parse_sum(lhs)
            elif isinstance(rhs, str):                      # (= SUM w)
                monos, const = parse_sum(lhs)
                if monos is not None:
                    monos.append((PRIME - 1, (rhs,)))
            elif isinstance(lhs, str):                      # (= w SUM)
                monos, const = parse_sum(rhs)
                if monos is not None:
                    monos.append((PRIME - 1, (lhs,)))
            if monos is not None:
                merged = {}
                for c, vs in monos:
                    merged[vs] = (merged.get(vs, 0) + c) % PRIME
                monos = [(c, vs) for vs, c in merged.items() if c]
                eqs.append(Eq(monos, const, len(eqs)))
                continue
        others.append(body)
    return eqs, bools, guards, others


# ------------------------------------------------------------- check A1 ----
def check_a1(eqs, bools, n_inputs, verbose=False):
    # boolean-ness also appears as the polynomial b^2 - b = 0
    for e in eqs:
        if e.const == 0 and len(e.monos) == 2:
            sq = [(c, vs) for c, vs in e.monos if len(vs) == 2 and vs[0] == vs[1]]
            ln = [(c, vs) for c, vs in e.monos if len(vs) == 1]
            if len(sq) == 1 and len(ln) == 1 and sq[0][1][0] == ln[0][1][0] \
                    and (sq[0][0] + ln[0][0]) % PRIME == 0:
                bools.add(ln[0][1][0])

    # boolean-ness propagates through copy equations (equal values)
    changed = True
    while changed:
        changed = False
        for e in eqs:
            if e.const == 0 and len(e.monos) == 2:
                (c1, v1), (c2, v2) = e.monos
                if len(v1) == 1 == len(v2) and (c1 + c2) % PRIME == 0:
                    a, b = v1[0], v2[0]
                    if (a in bools) != (b in bools):
                        bools.add(a)
                        bools.add(b)
                        changed = True

    defined = {f"w{i}" for i in range(n_inputs)}
    defs = {}          # witness -> (eq, its coeff) that defines it
    bitsums = []       # (value_witness, {weight: bit_witness}) from bit rule
    hints = set()      # gadget hint witnesses (legitimately underived)
    gadgets = []       # (b, w, k) with b = [w == k], for cross-chain pairing
    splits = []        # decomposition records (see decomposition rule)
    guards = []        # guarded-split records (see guarded-split rule)
    twins = {}         # free guard digit -> (twin witness, guard predicate p)
    free_digits = set()  # quarantined guard digits and their range bits
    guard_done = set()   # eq indices already registered as guards
    rewritten = set()    # eq indices already given a masked-rewrite copy
    used = set()
    all_wit = set().union(*[e.witnesses for e in eqs]) if eqs else set()

    # Complement map: g = gamma*(1-p) for boolean p, from 2-term affine
    # equations a*g + b*p + c0 = 0 with c0 == -b (then g = (b/a)*(1-p)).
    # Soundness: the relation is the equation itself, solved for g; when
    # gamma == 1, g in {0,1} follows from p in {0,1}, so g is boolean too
    # (this feeds the digit-flattening rules; iterate to fixpoint so chains
    # like w511 = 1 - w509 = 1 - (1 - w283) are all recognized). Refreshed
    # each pass because the bools set grows (equality-gadget booleans).
    complements = {}   # g -> list of (gamma, p)
    affine2 = [e for e in eqs
               if len(e.monos) == 2 and e.const
               and all(len(vs) == 1 for _, vs in e.monos)]

    def refresh_complements():
        grew = True
        while grew:
            grew = False
            for e in affine2:
                (c1, v1), (c2, v2) = e.monos
                for (cg, g), (cp, p) in (((c1, v1[0]), (c2, v2[0])),
                                         ((c2, v2[0]), (c1, v1[0]))):
                    if p not in bools or (e.const + cp) % PRIME != 0:
                        continue
                    gamma = cp * pow(cg, PRIME - 2, PRIME) % PRIME
                    ent = (gamma, p)
                    lst = complements.setdefault(g, [])
                    if ent not in lst:
                        lst.append(ent)
                        grew = True
                    if gamma == 1 and g not in bools:
                        bools.add(g)
                        grew = True

    refresh_complements()

    # Bounded inlining of pure-linear definitions, used to compare the
    # "value side" of two splits of the same quantity that the compiler
    # spelled with different intermediate witnesses. Sound: inlining a
    # definition (unique by A1) preserves the value in every satisfying
    # assignment. Stops at non-linear definitions and at undefined vars.
    lin_memo = {}

    def lin_canon_wit(w, depth=0):
        """fully expanded linear form of witness w: dict {(var,)|(): coeff}"""
        if w in lin_memo:
            return lin_memo[w]
        out = {(w,): 1}
        if depth < 32 and w in defs and defs[w][1] is not None:
            e, cw = defs[w]
            if all(len(vs) <= 1 for _, vs in e.monos):
                inv = pow(-cw % PRIME, PRIME - 2, PRIME)
                acc = {(): e.const * inv % PRIME}
                for c, vs in e.monos:
                    if vs == (w,):
                        continue
                    for k2, c2 in lin_canon_wit(vs[0], depth + 1).items():
                        acc[k2] = (acc.get(k2, 0) + c * inv * c2) % PRIME
                out = {k: v for k, v in acc.items() if v}
        lin_memo[w] = out
        return out

    def lin_canon(poly, const):
        """canonicalize a linear value-poly {key: coeff} + const"""
        acc = {(): const % PRIME}
        for key, c in poly.items():
            if len(key) == 1:
                for k2, c2 in lin_canon_wit(key[0]).items():
                    acc[k2] = (acc.get(k2, 0) + c * c2) % PRIME
            else:
                acc[key] = (acc.get(key, 0) + c) % PRIME
        return tuple(sorted((k, v) for k, v in acc.items() if v))

    progress = True
    while progress:
        progress = False
        for e in eqs:
            if e.idx in used:
                continue
            # candidate: linear witness with constant coeff, rest defined
            for w in e.witnesses:
                if w in defined:
                    continue
                occ = [(c, vs) for c, vs in e.monos if w in vs]
                if len(occ) != 1 or occ[0][1] != (w,):
                    continue
                rest = e.witnesses - {w}
                if rest <= defined:
                    defined.add(w)
                    defs[w] = (e, occ[0][0])
                    used.add(e.idx)
                    progress = True
                    break
        # Decomposition rules. A "digit" is either a boolean witness (range 2)
        # or a witness whose own (still unused) equation is a pure bitsum of
        # booleans (range 2^k). An equation val = sum(c_i * digit_i) + const
        # with a DEFINED val uniquely determines every digit when the
        # flattened bit weights (c_i, or c_i*2^t for sub-bitsum bits) are
        # distinct powers of two summing below the modulus — it is then
        # literally a binary decomposition of val - const. Covers plain range
        # checks (all digits boolean) and mixed-radix splits like
        # idx = 2*(idx>>1) + (idx&1) with a range-checked quotient.

        def pure_bitsum(e):
            """unused eq that is  cv*val + sum(c_i*bool_i) + const = 0  with
            power-of-two normalized weights -> (val, const', {weight: bit})"""
            lin = [(c, vs[0]) for c, vs in e.monos if len(vs) == 1]
            if len(lin) != len(e.monos):
                return None
            bit_terms = [(c, v) for c, v in lin if v in bools]
            val_terms = [(c, v) for c, v in lin if v not in bools]
            if len(val_terms) != 1 or not bit_terms:
                return None
            cv, val = val_terms[0]
            inv = pow(-cv % PRIME, PRIME - 2, PRIME)
            wmap = {}
            for c, b in bit_terms:
                wgt = c * inv % PRIME
                if wgt not in POW2 or wgt in wmap:
                    return None
                wmap[wgt] = b
            if sum(wmap) >= PRIME:
                return None
            return val, e.const * inv % PRIME, wmap

        sub_bitsums = {}      # candidate value witness -> (eq, const', wmap)
        for e in eqs:
            if e.idx in used:
                continue
            r = pure_bitsum(e)
            if r and r[0] not in sub_bitsums:
                sub_bitsums[r[0]] = (e, r[1], r[2])

        for e in eqs:
            if e.idx in used:
                continue
            # value part: all monomials fully over defined witnesses (any
            # degree, any count); digit part: the remaining terms, which must
            # be linear in undefined witnesses. Both sign orientations of the
            # equation are tried so digit weights come out as +2^i.
            val_monos = [(c, vs) for c, vs in e.monos if all(v in defined for v in vs)]
            digit_monos = [(c, vs) for c, vs in e.monos if not all(v in defined for v in vs)]
            if not digit_monos or any(len(vs) != 1 for c, vs in digit_monos):
                continue
            digit_terms = [(c, vs[0]) for c, vs in digit_monos]
            single_val = (val_monos[0][1][0]
                          if (len(val_monos) == 1 and len(val_monos[0][1]) == 1) else None)

            # both orientations are tried in every case: for a single-value
            # decomposition the digits may still need the negated reading
            # (e.g. assert_lt's lo/hi limb split val = lo + 2^128*hi, where
            # only one orientation makes the mixed-sign weights decodable)
            _inv0 = (pow(-val_monos[0][0] % PRIME, PRIME - 2, PRIME)
                     if single_val else 1)
            for sgn_inv in (_inv0, PRIME - _inv0):
                inv = sgn_inv
                flat, subs, const_acc, ok = {}, [], e.const * inv % PRIME, True
                digitmap = []
                for c, dgt in digit_terms:
                    cd = c * inv % PRIME
                    if dgt in bools:
                        if cd in flat or (cd not in POW2 and cd not in NEGPOW2):
                            ok = False
                            break
                        flat[cd] = dgt
                        digitmap.append((dgt, cd, 0, None))
                    elif dgt in sub_bitsums and sub_bitsums[dgt][0].idx != e.idx:
                        se, scst, swmap = sub_bitsums[dgt]
                        add_ok = True
                        for wgt, b in swmap.items():
                            w2 = cd * wgt % PRIME
                            if w2 in flat or (w2 not in POW2 and w2 not in NEGPOW2):
                                add_ok = False
                                break
                        if not add_ok:
                            ok = False
                            break
                        const_acc = (const_acc + cd * scst) % PRIME
                        for wgt, b in swmap.items():
                            flat[cd * wgt % PRIME] = b
                        subs.append((dgt, se, scst, swmap))
                        digitmap.append((dgt, cd, scst, tuple(sorted(swmap))))
                    else:
                        ok = False
                        break
                if ok and flat and flat_weights_ok(flat):
                    break
            if not ok or not flat or not flat_weights_ok(flat):
                continue
            # unique binary decomposition: define all bits, then sub-values
            # (a single plain boolean digit is just a linear definition —
            # record its constant coefficient so A2 can normalize through
            # it like any other linear def; multi-digit decompositions
            # stay opaque, their pairing goes through the bitsum records)
            single_plain = len(flat) == 1 and not subs
            for b in flat.values():
                if b not in defined:
                    defined.add(b)
                    if single_plain:
                        occ = [(c, vs) for c, vs in e.monos if b in vs]
                        defs[b] = (e, occ[0][0])
                    else:
                        defs[b] = (e, None)
            for dgt, se, scst, swmap in subs:
                if dgt not in defined:
                    defined.add(dgt)
                    defs[dgt] = (se, None)
                bitsums.append((dgt, scst, swmap))
                used.add(se.idx)
                sub_bitsums.pop(dgt, None)
            if single_val is not None:
                bitsums.append((single_val, const_acc, flat))
            # record the split for guarded-split twin matching and for the
            # A2 conditional bit-pairing: semantics
            #   sum_{key} V_poly[key]*key + V_const == sum_w flat[w]*bit_w
            # follows from eq*inv = 0 (V_poly[vs] = -c*inv for the defined
            # "value" monomials; sub-bitsum constants folded into const_acc).
            v_poly = {vs: (-c * inv) % PRIME for c, vs in val_monos}
            v_poly, v_const, nflat, ndigits = normalize_split(
                v_poly, (-const_acc) % PRIME, dict(flat), list(digitmap))
            splits.append({"V": v_poly, "Vc": v_const,
                           "flat": nflat, "digits": ndigits, "eq": e})
            used.add(e.idx)
            progress = True

        # equality-to-constant gadget:  b*(w-k) = 0  and  m*(w-k) = 1 - b
        # determine b = [w == k] uniquely from a defined w (case analysis on
        # w == k vs w != k); m is a legitimate free hint (unconstrained when
        # w == k). For boolean w and k in {0,1}, b is the affine function
        # w (k=1) or 1-w (k=0): add that as a synthetic definition so the
        # congruence pass can unify across the gadget.
        cand_a = {}
        for e in eqs:
            if e.idx in used or e.const != 0:
                continue
            prods = [(c, vs) for c, vs in e.monos if len(vs) == 2]
            lins = [(c, vs[0]) for c, vs in e.monos if len(vs) == 1]
            if len(prods) == 1 and len(lins) <= 1 and len(e.monos) == len(prods) + len(lins):
                c1, (x, y) = prods[0]
                for bb, ww in ((x, y), (y, x)):
                    if lins and lins[0][1] != bb:
                        continue
                    k = 0 if not lins else (-lins[0][0] * pow(c1, PRIME - 2, PRIME)) % PRIME
                    cand_a[(bb, ww, k)] = e
        for e in eqs:
            if e.idx in used or len(e.monos) not in (2, 3):
                continue
            prods = [(c, vs) for c, vs in e.monos if len(vs) == 2]
            lins = [(c, vs[0]) for c, vs in e.monos if len(vs) == 1]
            if len(prods) != 1 or len(lins) not in (1, 2):
                continue
            cp, (x, y) = prods[0]
            for m, w in ((x, y), (y, x)):
                lm = [(c, v) for c, v in lins if v == m]
                lb = [(c, v) for c, v in lins if v != m]
                if len(lm) > 1 or len(lb) != 1:
                    continue
                cb, b = lb[0][0], lb[0][1]
                inv_cb = pow(cb, PRIME - 2, PRIME)
                # normalized: (cp/cb)*m*w + (cm/cb)*m + b + const/cb = 0
                #  must be   m*(w-k)*t + b - 1 = 0  for some t != 0
                if (e.const * inv_cb) % PRIME != PRIME - 1:
                    continue
                t = cp * inv_cb % PRIME
                cm = (lm[0][0] if lm else 0) * inv_cb % PRIME
                k = (-cm * pow(t, PRIME - 2, PRIME)) % PRIME if t else None
                if k is None:
                    continue
                ea = cand_a.get((b, w, k))
                if ea is None or w not in defined or b in defined:
                    continue
                hints.add(m)
                gadgets.append((b, w, k))
                # b is boolean: w == k forces b = 1 (from m*(w-k) = 1-b),
                # w != k forces b = 0 (from b*(w-k) = 0).
                bools.add(b)
                if w in bools and k in (0, 1):
                    if k == 1:
                        synth = Eq([(1, (b,)), (PRIME - 1, (w,))], 0, len(eqs))
                    else:
                        synth = Eq([(1, (b,)), (1, (w,))], PRIME - 1, len(eqs))
                    eqs.append(synth)
                    used.add(synth.idx)
                    defs[b] = (synth, 1)
                else:
                    defs[b] = (ea, None)
                defined.add(b)
                progress = True

        # ---- guarded-split rule --------------------------------------
        # A loop body predicated on a DEFINED boolean p compiles the
        # in-body shift  idx >>= 1  to  (p-1)*(sum_i c_i*d_i - V) = 0:
        # when p = 0 the digits d_i are the unique decomposition of the
        # defined value V (decodable power-of-two weights, same argument
        # as the decomposition rule); when p = 1 they are genuinely FREE
        # (only range-constrained). So the d_i are NOT functions of the
        # inputs and are never marked defined — they are quarantined, and
        # the guard is recorded. If an unguarded "twin" split of the SAME
        # value V with the SAME weight layout exists (digits defined),
        # then under p = 0 each guard digit equals its twin digit
        # (uniqueness of the shared decomposition); the masked-product
        # rule below exploits exactly that.
        #
        # Detection: for a candidate boolean p, rewrite the equation by
        # (a) inlining defined witnesses whose definition is a single
        #     product monomial containing p or a complement of p (the
        #     compiler materializes p*V as its own witness), and
        # (b) substituting complement factors g -> gamma*(1-p);
        # both steps replace a witness by its A1-unique definition, so
        # the rewritten polynomial has the same value on every satisfying
        # assignment. Then split E = p*A + B; E == (p-1)*A iff B == -A.
        lin_memo.clear()
        refresh_complements()

        def match_twin(grec):
            """find an unguarded split of the same value with the same
            weight layout; under p = 0 the digits are pairwise equal
            (uniqueness of the shared decodable decomposition)."""
            key_g = lin_canon(grec["V"], grec["Vc"])
            for srec in splits:
                if set(srec["flat"]) != set(grec["flat"]):
                    continue
                if lin_canon(srec["V"], srec["Vc"]) != key_g:
                    continue
                by_sig = {(cd, scst, swmap): dgt
                          for dgt, cd, scst, swmap in srec["digits"]}
                m = {dgt: by_sig.get((cd, scst, swmap))
                     for dgt, cd, scst, swmap in grec["digits"]}
                if all(v is not None for v in m.values()):
                    for dgt, tw in m.items():
                        twins.setdefault(dgt, (tw, grec["p"]))
                    grec["twins"] = m
                    return True
            return False

        for grec in guards:
            if not grec.get("twins") and match_twin(grec):
                progress = True

        def single_mono_def(v):
            """defs[v] that is a lone product monomial: v = kappa*prod(vs)"""
            if v not in defs or defs[v][1] is None:
                return None
            e2, cw = defs[v]
            rest = [(c, vs) for c, vs in e2.monos if vs != (v,)]
            if len(rest) != 1 or e2.const != 0:
                return None
            inv = pow(-cw % PRIME, PRIME - 2, PRIME)
            return rest[0][0] * inv % PRIME, rest[0][1]

        def try_guard(e, p):
            comp_of_p = {g: gm for g, lst in complements.items()
                         for gm, pp in lst if pp == p}
            A, B = {}, {(): e.const % PRIME}

            def addA(key, c):
                A[key] = (A.get(key, 0) + c) % PRIME

            def addB(key, c):
                B[key] = (B.get(key, 0) + c) % PRIME

            def add_mono(c, vs):
                if len(vs) == 1:
                    v = vs[0]
                    if v == p:
                        addA((), c)
                        return True
                    if v in comp_of_p:            # g = gamma*(1-p)
                        gm = comp_of_p[v]
                        addB((), c * gm % PRIME)
                        addA((), -c * gm % PRIME)
                        return True
                    sm = single_mono_def(v)
                    if sm and (p in sm[1] or any(x in comp_of_p for x in sm[1])):
                        return add_mono(c * sm[0] % PRIME, sm[1])
                    addB(vs, c)
                    return True
                if len(vs) == 2:
                    x, y = vs
                    if x == p and y == p:         # p^2 = p for boolean p
                        addA((), c)
                        return True
                    if p in vs:
                        other = y if x == p else x
                        if other in comp_of_p:    # p*gamma*(1-p) = 0
                            return True
                        addA((other,), c)
                        return True
                    for g, other in ((x, y), (y, x)):
                        if g in comp_of_p:
                            gm = comp_of_p[g]
                            if other == g:        # g^2 = gamma^2*(1-p)
                                addB((), c * gm * gm % PRIME)
                                addA((), -c * gm * gm % PRIME)
                                return True
                            if other in comp_of_p:
                                gm2 = comp_of_p[other]
                                addB((), c * gm * gm2 % PRIME)
                                addA((), -c * gm * gm2 % PRIME)
                                return True
                            addB((other,), c * gm % PRIME)
                            addA((other,), -c * gm % PRIME)
                            return True
                    addB(vs, c)
                    return True
                return False

            if not all(add_mono(c, vs) for c, vs in e.monos):
                return None
            A = {k: v for k, v in A.items() if v}
            B = {k: v for k, v in B.items() if v}
            if not A:
                return None
            for k in set(A) | set(B):
                if (A.get(k, 0) + B.get(k, 0)) % PRIME:
                    return None
            return A                              # e  <=>  (p-1)*A = 0

        for e in eqs:
            if e.idx in used or e.idx in guard_done:
                continue
            deg2 = [(c, vs) for c, vs in e.monos if len(vs) == 2]
            if not deg2 or len(e.monos) > 16:
                continue
            if not (e.witnesses - defined):
                continue
            cand_ps = set()
            for c, vs in deg2:
                for v in vs:
                    if v in bools and v in defined:
                        cand_ps.add(v)
                    for gm, pp in complements.get(v, []):
                        if pp in defined:
                            cand_ps.add(pp)
            for p in sorted(cand_ps):
                L = try_guard(e, p)
                if L is None:
                    continue
                digit_terms = [(c, k[0]) for k, c in L.items()
                               if len(k) == 1 and k[0] not in defined]
                val_items = [(k, c) for k, c in L.items()
                             if k == () or (len(k) == 1 and k[0] in defined)]
                if len(digit_terms) + len(val_items) != len(L) or not digit_terms:
                    continue
                # flatten digits exactly like the decomposition rule
                for s in (1, PRIME - 1):
                    flat, ok, digitmap, scst_acc = {}, True, [], 0
                    for c, dgt in digit_terms:
                        cd = c * s % PRIME
                        if dgt in bools:
                            if cd in flat or (cd not in POW2 and cd not in NEGPOW2):
                                ok = False
                                break
                            flat[cd] = dgt
                            digitmap.append((dgt, cd, 0, None))
                        elif dgt in sub_bitsums:
                            se, scst, swmap = sub_bitsums[dgt]
                            for wgt, b in swmap.items():
                                w2 = cd * wgt % PRIME
                                if w2 in flat or (w2 not in POW2 and w2 not in NEGPOW2):
                                    ok = False
                                    break
                            if not ok:
                                break
                            for wgt, b in swmap.items():
                                flat[cd * wgt % PRIME] = b
                            scst_acc = (scst_acc + cd * scst) % PRIME
                            digitmap.append((dgt, cd, scst, tuple(sorted(swmap))))
                        else:
                            ok = False
                            break
                    if ok and flat and flat_weights_ok(flat):
                        break
                if not ok or not flat or not flat_weights_ok(flat):
                    continue
                # value side, same convention as split records:
                #   sum V_poly*key + V_const == sum flat*bits   (under p=0)
                v_poly, v_const = {}, (-scst_acc) % PRIME
                for k, c in val_items:
                    if k == ():
                        v_const = (v_const - c * s) % PRIME
                    else:
                        v_poly[k] = (-c * s) % PRIME
                v_poly, v_const, flat, digitmap = normalize_split(
                    v_poly, v_const, flat, digitmap)
                grec = {"p": p, "V": v_poly, "Vc": v_const, "flat": dict(flat),
                        "digits": digitmap, "eq": e}
                guards.append(grec)
                guard_done.add(e.idx)
                for w in flat.values():
                    free_digits.add(w)
                for dgt, cd, scst, swmap in digitmap:
                    free_digits.add(dgt)
                # twin match: an already-fired split of the same value with
                # the same weight layout. Under p = 0 both decompose the
                # same value with the same decodable weights, so the bits
                # (hence the digits, which share coeff/const/sub-weights)
                # are pairwise EQUAL. Under p = 1 nothing is claimed.
                match_twin(grec)
                progress = True
                break

        # ---- masked-monomial rewrite ---------------------------------
        # A monomial c*d*g with d a guarded-split digit (twin t under
        # guard predicate p) and g = gamma*(1-p) a complement of p equals
        # c*gamma*(1-p)*t in EVERY satisfying assignment:
        #   p = 1:  g = 0, so both sides are 0 (whatever the free d is);
        #   p = 0:  d = t (twin uniqueness above) and g = gamma.
        # So rewriting the monomial to c*gamma*t - c*gamma*p*t preserves
        # the equation's truth value on every satisfying assignment. The
        # rewritten copy is added (and the original kept as a residual
        # check), letting the ordinary rules define e.g. the mux output
        # z = d*g or the next level's split digits from it, as functions
        # of defined witnesses only. Covers both the materialized form
        # (z = d*g as its own witness) and the fused form (d*g inlined
        # into the next split equation).
        for e in list(eqs):
            if e.idx in used or e.idx in rewritten:
                continue
            new_monos, changed_eq, ok_rw = [], False, True
            for c, vs in e.monos:
                sub = None
                if len(vs) == 2:
                    for d, g in ((vs[0], vs[1]), (vs[1], vs[0])):
                        if d not in twins:
                            continue
                        t, p = twins[d]
                        gamma = next((gm for gm, pp in complements.get(g, [])
                                      if pp == p), None)
                        if gamma is None or t not in defined or p not in defined:
                            continue
                        sub = [(c * gamma % PRIME, (t,)),
                               (-c * gamma % PRIME, tuple(sorted((p, t))))]
                        break
                if sub is None:
                    new_monos.append((c, vs))
                else:
                    new_monos.extend(sub)
                    changed_eq = True
            if not changed_eq:
                continue
            merged = {}
            for c, vs in new_monos:
                merged[vs] = (merged.get(vs, 0) + c) % PRIME
            new_monos = [(c, vs) for vs, c in merged.items() if c]
            synth = Eq(new_monos, e.const, len(eqs))
            eqs.append(synth)
            rewritten.add(e.idx)
            progress = True

    underived = all_wit - defined
    checks = [e for e in eqs if e.idx not in used]

    # ---- quarantine classification (reporting only; nothing here is
    # marked defined and no soundness claim depends on it) --------------
    # H1: equality-gadget inverse hints (free exactly when the compared
    #     values are equal).
    # H2: guarded-split digits and their range bits (free exactly when the
    #     guard predicate p = 1; unique otherwise).
    # H3: dependents — witnesses that some residual equation determines
    #     linearly from defined/H1/H2/H3 witnesses (functions of the free
    #     hints), plus bits of pure bitsums whose value is H3/H2 (unique
    #     given the value). These are "free because their sources are".
    quarantined = set(hints) | set(free_digits)
    h3 = set()
    growing = True
    while growing:
        growing = False
        for e in checks:
            und = [w for w in e.witnesses
                   if w not in defined and w not in quarantined and w not in h3]
            if not und:
                continue
            if len(und) == 1:
                w = und[0]
                occ = [(c, vs) for c, vs in e.monos if w in vs]
                if len(occ) == 1 and occ[0][1] == (w,):
                    h3.add(w)
                    growing = True
                    continue
            # pure bitsum whose value witness is already quarantined
            lin = [(c, vs[0]) for c, vs in e.monos if len(vs) == 1]
            if len(lin) == len(e.monos):
                bits = [v for c, v in lin if v in bools and v not in defined]
                vals = [v for c, v in lin if v not in bools]
                if (len(vals) == 1 and vals[0] in (quarantined | h3)
                        and all(b in bools for b in bits)):
                    new = [b for b in bits if b not in quarantined | h3]
                    if new:
                        h3.update(new)
                        growing = True

    extras = {"guards": guards, "twins": twins, "splits": splits,
              "complements": complements, "free_digits": free_digits,
              "h3": h3}
    return defined, defs, underived, checks, bitsums, hints, gadgets, extras


# ------------------------------------------------------------- check A2 ----
def poly_mul(a, b, cap=4096):
    out = {}
    for k1, c1 in a.items():
        for k2, c2 in b.items():
            k = tuple(sorted(k1 + k2))
            out[k] = (out.get(k, 0) + c1 * c2) % PRIME
    out = {k: v for k, v in out.items() if v}
    if len(out) > cap:
        raise OverflowError
    return out


def check_a2(eqs, defs, defined, underived, bitsums=(), gadgets=(), extras=None, bools=()):
    extras = extras or {}
    # union-find
    parent = {}

    def find(x):
        parent.setdefault(x, x)
        while parent[x] != x:
            parent[x] = parent[parent[x]]
            x = parent[x]
        return x

    def union(a, b):
        parent[find(a)] = find(b)

    # seeds: pure copy equations  c*wa - c*wb = 0, const 0
    for e in eqs:
        if e.const == 0 and len(e.monos) == 2:
            (c1, v1), (c2, v2) = e.monos
            if len(v1) == 1 == len(v2) and (c1 + c2) % PRIME == 0:
                union(v1[0], v2[0])

    # --- canonical form: inline every witness whose definition is a single
    # monomial (pure products/squarings/aliases; const 0). The compiler
    # materializes such product witnesses at different granularity in
    # structurally identical chains; inlining down to the multi-term linear
    # "round boundary" witnesses makes the chains comparable. Sound because
    # A1 guarantees each definition has a unique solution.
    def norm_def(w):
        e, cw = defs[w]
        inv = pow(-cw % PRIME, PRIME - 2, PRIME)
        poly, const = [], e.const * inv % PRIME
        for c, vs in e.monos:
            if vs == (w,):
                continue
            poly.append((c * inv % PRIME, vs))
        return poly, const

    def inlineable(w):
        if w not in defs or defs[w][1] is None:
            return False
        poly, const = norm_def(w)
        return const == 0 and len(poly) == 1

    canon_memo = {}

    def canon(w, depth=0):
        """polynomial {vars-tuple: coeff} over boundary witnesses, () = const"""
        if w in canon_memo:
            return canon_memo[w]
        if depth > 64 or not inlineable(w):
            return {(w,): 1}
        poly, _ = norm_def(w)
        c, vs = poly[0]
        out = {(): c}
        try:
            for v in vs:
                out = poly_mul(out, canon(v, depth + 1))
        except OverflowError:
            out = {(w,): 1}
        canon_memo[w] = out
        return out

    def shape(w):
        if defs[w][1] is None:
            return None
        poly, const = norm_def(w)
        acc = {(): const}
        try:
            for c, vs in poly:
                term = {(): c}
                for v in vs:
                    term = poly_mul(term, canon(v))
                for k, cv in term.items():
                    acc[k] = (acc.get(k, 0) + cv) % PRIME
        except OverflowError:
            return None
        monos = tuple(sorted(
            (tuple(sorted(find(v) for v in k)), c)
            for k, c in acc.items() if c and k != ()
        ))
        return (monos, acc.get((), 0))

    def plain_shape(w):
        """witness-level shape, no inlining (works when the compiler used the
        same witness granularity in both chains)"""
        e, cw = defs[w][0], defs[w][1]
        if cw is None:
            return None
        inv = pow(-cw % PRIME, PRIME - 2, PRIME)
        monos = []
        for c, vs in e.monos:
            if vs == (w,):
                continue
            monos.append((c * inv % PRIME, tuple(sorted(find(v) for v in vs))))
        return (tuple(sorted(monos)), e.const * inv % PRIME)

    # Worklist-based congruence closure. Computes the same fixpoint as
    # repeated full passes (congruence closure is confluent: shapes are
    # polynomials over value-classes; unions only merge provably-equal
    # classes, so a recorded bucket entry stays a valid description of its
    # witness's defining polynomial as classes coarsen), but only
    # recomputes shapes of witnesses whose input classes changed.
    dep_map = {}          # var witness -> set of defined witnesses using it
    work = set(defs)
    buckets = {"plain": {}, "canon": {}}

    def note_deps(w, vars_used):
        for v in vars_used:
            dep_map.setdefault(v, set()).add(w)

    members = {}          # find-rep -> set of witnesses ever seen in class

    def reg_member(x):
        members.setdefault(find(x), set()).add(x)

    def union(a, b):
        ra, rb = find(a), find(b)
        if ra == rb:
            return
        parent[ra] = rb
        union_count[0] += 1
        moved = members.pop(ra, set()) | {ra}
        members.setdefault(rb, set()).update(moved)
        # only witnesses referencing the moved class see their shape change
        for v in moved:
            work.update(dep_map.get(v, ()))

    def shape_vars(w):
        e = defs[w][0]
        out = set()
        for c, vs in e.monos:
            for v in vs:
                if v == w:
                    continue
                out.add(v)
                out.update(x for k in canon(v) for x in k)
        return out

    # --- deep canonical form: bounded expansion through SMALL multi-term
    # definitions (mixed sums of products, e.g. the compiler's fused
    # "diff = hash-output - sibling" witnesses and "cur" accumulators that
    # the two chains materialize at different granularity). Recursion
    # STOPS at any witness already unified with a partner (its class rep
    # is the shared name, so both chains' expansions bottom out on the
    # same basis) — this keeps expansions small and makes the pass
    # converge level by level; oversized expansions (e.g. unpaired hash
    # towers) abort via the term cap. Sound: every step inlines an
    # A1-unique definition, so the result denotes the same value in every
    # satisfying assignment; identical deep shapes => equal functions.
    #
    # Memoized per fixpoint state: entries (including overflow sentinels)
    # are keyed by the global union counter, so each expansion is
    # computed once per state and recomputed only after new unions.
    DEEP_CAP = 1024
    _OVER = object()
    deep_memo = {}
    union_count = [0]
    # Linear relations between "ladder" witnesses the two chains
    # materialize differently (chain A keeps diff_k = cur_k - sib_k fused,
    # chain B keeps cur_k): rels[w] = (target, linpoly) records the proven
    # identity  w = target + linpoly  (see deep_pass). Expansions stop at
    # rel sources (rewritten to the target) and at anchors (rel targets,
    # kept opaque) — this is what keeps deep expansions LINEAR in the
    # loop depth instead of doubling at every (1-b)*cur duplication.
    rels = {}
    anchors = set()

    def deep_canon(w):
        ent = deep_memo.get(w)
        if ent is not None and ent[0] == union_count[0]:
            if ent[1] is _OVER:
                raise OverflowError
            return ent[1]
        try:
            out = _deep_canon_raw(w)
        except OverflowError:
            deep_memo[w] = (union_count[0], _OVER)
            raise
        deep_memo[w] = (union_count[0], out)
        return out

    def _deep_canon_raw(w):
        if w not in defs or defs[w][1] is None:
            return {(w,): 1}
        poly, const = norm_def(w)
        # affine definitions (w = c*v + k, e.g. boolean complements
        # w = 1 - b and gadget aliases w := b) ALWAYS inline — they
        # canonicalize both chains onto the same base variable, which is
        # exactly what the arithmetic between  b*x  and  (1-b)*x  terms
        # needs to merge; recursion terminates because definitions form
        # a DAG.
        if len(poly) == 1 and len(poly[0][1]) == 1:
            c, (v,) = poly[0]
            out = {(): const}
            for k, cv in deep_canon(v).items():
                out[k] = (out.get(k, 0) + c * cv) % PRIME
            return {k: v2 for k, v2 in out.items() if v2} or {(): 0}
        if w in rels:                             # proven w = target + L
            target, lin = rels[w]
            out = dict(deep_canon(target))        # resolves rel chains;
            for k, cv in lin.items():             # anchors stay opaque
                out[k] = (out.get(k, 0) + cv) % PRIME
            return {k: v2 for k, v2 in out.items() if v2} or {(): 0}
        if w in anchors:                          # rel target: opaque
            return {(w,): 1}
        if len(members.get(find(w), ())) >= 2:    # already paired: opaque
            return {(w,): 1}
        if len(poly) > 8:
            return {(w,): 1}
        acc = {(): const}
        for c, vs in poly:
            term = {(): c}
            for v in vs:
                term = poly_mul(term, deep_canon(v), cap=DEEP_CAP)
            for k, cv in term.items():
                acc[k] = (acc.get(k, 0) + cv) % PRIME
        if len(acc) > DEEP_CAP:
            raise OverflowError
        return {k: v for k, v in acc.items() if v} or {(): 0}

    def deep_shape(w):
        if defs[w][1] is None:
            return None
        poly, const = norm_def(w)
        acc = {(): const}
        try:
            for c, vs in poly:
                term = {(): c}
                for v in vs:
                    term = poly_mul(term, deep_canon(v), cap=DEEP_CAP)
                for k, cv in term.items():
                    acc[k] = (acc.get(k, 0) + cv) % PRIME
        except OverflowError:
            return None
        monos = tuple(sorted(
            (tuple(sorted(find(v) for v in k)), c)
            for k, c in acc.items() if c and k != ()
        ))
        return (monos, acc.get((), 0))

    def process(w):
        changed = False
        vs = shape_vars(w)
        note_deps(w, vs)
        for v in vs:
            reg_member(v)
        reg_member(w)
        s = plain_shape(w)
        if s is not None:
            r = buckets["plain"].setdefault(s, w)
            if find(r) != find(w):
                union(r, w)
                changed = True
        if not inlineable(w):
            s = shape(w)
            if s is not None:
                r = buckets["canon"].setdefault(s, w)
                if find(r) != find(w):
                    union(r, w)
                    changed = True
        return changed

    def deep_pass():
        """one full deep-shape matching pass over the still-unpaired
        multi-term witnesses. Runs only when the incremental worklist has
        stalled: the deep expansion of a witness shrinks as its inputs
        get paired (the stop-at-paired rule), so the pass converges level
        by level; a fresh bucket per pass avoids stale entries. Matches
        are unioned only AFTER the scan so the state (and hence the
        deep_canon memo, including its overflow sentinels) stays fixed
        for the whole pass — each expansion is computed exactly once.

        Besides exact matches, the pass derives LINEAR RELATIONS: two
        witnesses whose deep shapes have identical nonlinear parts and
        differ only in degree-<=1 terms satisfy  w = target + linpoly  in
        every satisfying assignment (both shapes are definitional
        expansions over value-classes; subtracting them leaves the linear
        difference). The relation is recorded for deep_canon, which then
        rewrites w to its target instead of expanding further — this
        anchors the diff/cur ladder the two chains materialize at
        different granularity."""
        db, prodb, matches = {}, {}, []
        shapes = {}
        for w in sorted(defs):
            if inlineable(w):
                continue
            if w in rels:
                continue
            if len(members.get(find(w), ())) >= 2:
                continue                      # already paired
            s = deep_shape(w)
            if s is None:
                continue
            shapes[w] = s
            r = db.setdefault(s, w)
            if r != w:
                matches.append((r, w))
                continue
            prod_part = tuple((k, c) for k, c in s[0] if len(k) >= 2)
            if prod_part:
                prodb.setdefault(prod_part, []).append(w)
        changed = False
        for r, w in matches:
            if find(r) != find(w):
                union(r, w)
                changed = True
        for prod_part, ws in prodb.items():
            if len(ws) < 2:
                continue
            target = ws[0]
            tlin = {k: c for k, c in shapes[target][0] if len(k) < 2}
            tlin[()] = shapes[target][1]
            for w in ws[1:]:
                # anchors never become rel sources (prevents rel cycles)
                if w in rels or w in anchors or find(w) == find(target):
                    continue
                lin = {k: c for k, c in shapes[w][0] if len(k) < 2}
                lin[()] = shapes[w][1]
                dlin = {}
                for k in set(lin) | set(tlin):
                    dv = (lin.get(k, 0) - tlin.get(k, 0)) % PRIME
                    if dv:
                        dlin[k] = dv
                # shapes[w] - shapes[target] == dlin  =>  w = target + dlin
                rels[w] = (target, dlin)
                anchors.add(target)
                union_count[0] += 1           # invalidate the deep memo
                changed = True
        return changed

    def drain():
        changed_any = False
        while work:
            w = work.pop()
            if w in defs and process(w):
                changed_any = True
        return changed_any

    def deep_zero(d):
        """d == 0 as a function of the inputs: its defining polynomial,
        expanded by deep_canon (every step inlines an A1-unique
        definition), normalizes to the zero polynomial over the
        congruence classes."""
        if d not in defs or defs[d][1] is None:
            return False
        try:
            poly, const = norm_def(d)
            acc = {(): const % PRIME}
            for c, vs in poly:
                term = {(): c}
                for v in vs:
                    term = poly_mul(term, deep_canon(v), cap=8192)
                for k, cv in term.items():
                    kk = tuple(sorted(find(x) for x in k))
                    acc[kk] = (acc.get(kk, 0) + cv) % PRIME
        except OverflowError:
            return False
        return not any(acc.values())

    def pair_bits():
        """two bit decompositions of class-equal values with equal constant
        offset and weight sets have pairwise-equal bits (uniqueness of binary
        representation below the field modulus)"""
        changed_any = False
        changed = True
        while changed:
            changed = False
            groups = {}
            for val, cst, wmap in bitsums:
                key = (find(val), cst, tuple(sorted(wmap)))
                if key in groups:
                    other = groups[key]
                    for wgt, b in wmap.items():
                        if find(b) != find(other[wgt]):
                            union(b, other[wgt])
                            changed = changed_any = True
                else:
                    groups[key] = wmap
        return changed_any

    def pair_values():
        """two bit decompositions with equal constant offset, equal weight
        sets and pairwise class-equal bits decompose EQUAL values:
        val = sum(w*b) + cst is literally determined by the bits"""
        changed_any = False
        changed = True
        while changed:
            changed = False
            groups = {}
            for val, cst, wmap in bitsums:
                key = (cst, tuple(sorted((wgt, find(b))
                                         for wgt, b in wmap.items())))
                other = groups.setdefault(key, val)
                if find(other) != find(val):
                    union(other, val)
                    changed = changed_any = True
        return changed_any

    def pair_gadgets():
        """two [w == k] gadget booleans over class-equal w and equal k are
        equal (b is a function of (w, k))"""
        changed_any = False
        changed = True
        while changed:
            changed = False
            groups = {}
            for b, w, k in gadgets:
                key = (find(w), k)
                if key in groups:
                    if find(groups[key]) != find(b):
                        union(groups[key], b)
                        changed = changed_any = True
                else:
                    groups[key] = b
        return changed_any

    # alternate witness-level, canonical-form, bit- and gadget-pairing
    # The deep pass is the granularity bridge for UNGUARDED dumps (two
    # unpredicated chains materializing diff/cur at different witness
    # boundaries). Guarded dumps get the same bridging from the
    # conditional-congruence cascade below, so the deep pass is gated off
    # there purely for runtime — running fewer sound completion passes
    # never affects soundness, only completeness.
    use_deep = not extras.get("guards")

    def main_fixpoint():
        while True:
            a = drain()
            c = pair_bits()
            d = pair_gadgets()
            e = pair_values()
            if a or c or d or e:
                continue
            if not (use_deep and deep_pass()):
                break

    main_fixpoint()

    # =================================================================
    # Conditional congruence for guarded (predicated) loop bodies.
    #
    # The dump may contain per-level "skip" booleans p_0, p_1, ... (from
    # `if k < depth` predication). Witness pairs that are NOT equal as
    # functions of the inputs can still satisfy "equal whenever p_k = 0"
    # (i.e. whenever level k executes). We build, per level k, a
    # conditional congruence R_k = "provably equal in every satisfying
    # assignment with p_k = 0", and use it in a masked canonical form:
    # any polynomial P = A + p*B (p boolean) equals, on EVERY satisfying
    # assignment, the case split [p=0 -> A, p=1 -> A+B]; inside the p=0
    # branch the vars may be rewritten to their R_k representatives.
    # Two witnesses with identical masked canonical forms are therefore
    # equal functions and may be unioned in the MAIN congruence.
    # =================================================================
    levels, pins, aff, snapshots = [], [], {}, []
    guard_recs = extras.get("guards", [])
    complements = extras.get("complements", {})
    split_recs = extras.get("splits", [])

    def center(c):
        c %= PRIME
        return c if c <= PRIME // 2 else c - PRIME

    if guard_recs:
        # --- comparison records: bitsum decompositions with a dominant
        # "top" boolean, val - cst = sum(w_i * b_i) with signed integer
        # weights (|sum w| small enough that the field identity is an
        # integer identity).
        comp_recs = []
        for val, cst, wmap in bitsums:
            ints, ok = {}, True
            for wgt, b in wmap.items():
                if wgt in POW2:
                    ints[wgt] = b
                elif wgt in NEGPOW2:
                    ints[-NEGPOW2[wgt]] = b
                else:
                    ok = False
                    break
            if not ok or not ints:
                continue
            tot = sum(abs(k) for k in ints)
            if 2 * tot + 2 ** 48 >= PRIME:
                continue
            T = max(ints, key=abs)
            if abs(T) <= tot - abs(T):
                continue                      # no dominant top
            comp_recs.append((val, center(cst), ints, T, tot - abs(T)))

        # --- boolean implications  b = 1  =>  q = 1  ------------------
        # (i) Two comparison records of the SAME value with IDENTICAL
        #     weight multisets:  sum_w w*(b1_w - b2_w) = cst2 - cst1 =: D
        #     is an INTEGER identity (both sides bounded well below the
        #     modulus, so the field identity does not wrap). Each shared
        #     weight contributes w*(b1_w - b2_w) in [-|w|, |w|]. Fixing
        #     the top bits (t1,t2) = (1,0) forces the low-weight part to
        #     equal D - T, which lies outside its range [-R, R] when
        #     |D - T| > R — that case is then impossible, hence t1 => t2.
        # (ii) An equality gadget b = [w == kappa] against a comparison
        #     record of w: b = 1 forces sum w_i b_i = kappa - cst =: t;
        #     if |t| > R the top bit cannot be 0 (low part alone ranges
        #     over [-R, R] at most), so it must be 1 (and top = 1 must
        #     remain feasible: |t - T| <= R), hence b => top.
        impl = {}
        by_vw = {}
        for val, cst, ints, T, R in comp_recs:
            by_vw.setdefault((find(val), tuple(sorted(ints))), []).append(
                (cst, ints, T, R))
        for key, recs in by_vw.items():
            for i in range(len(recs)):
                for j in range(len(recs)):
                    if i == j:
                        continue
                    c1, w1, T1, R1 = recs[i]
                    c2, w2, T2, R2 = recs[j]
                    D = c2 - c1
                    if abs(D) > abs(T1) + R1:  # contradictory pair: skip
                        continue
                    t1, t2 = w1[T1], w2[T2]
                    if abs(D - T1) > R1:           # (t1,t2) = (1,0) impossible
                        impl.setdefault(t1, set()).add(t2)
        for b, w, kappa in gadgets:
            for val, cst, ints, T, R in comp_recs:
                if find(val) != find(w):
                    continue
                t = center(kappa - cst)
                if abs(t) > R and abs(t - T) <= R:
                    impl.setdefault(b, set()).add(ints[T])

        # --- levels: guard predicates ordered so that every implication
        # edge p_j => p_k puts j before k; conditional facts accumulate
        # only along such a chain (see monotone check below).
        cand = []
        for g in guard_recs:
            if g["p"] not in cand:
                cand.append(g["p"])
        for val, cst, ints, T, R in comp_recs:
            if ints[T] not in cand:
                cand.append(ints[T])

        def implies(a, b, seen=None):
            if a == b:
                return True
            seen = seen or set()
            if a in seen:
                return False
            seen.add(a)
            return any(implies(x, b, seen) for x in impl.get(a, ()))

        cand.sort(key=lambda p: sum(1 for q in cand if implies(q, p)))
        # keep only a chain along which pin-sets grow monotonically:
        # facts derived under "p_j = 0" stay valid under "p_k = 0" only
        # if not(p_k) => not(p_j), i.e. p_j => p_k.
        for p in cand:
            if not levels or implies(levels[-1], p):
                levels.append(p)
        pins = []
        for k, p in enumerate(levels):
            pins.append({q for q in impl.keys() | {p} if implies(q, p)})

        # --- affine images of level booleans:  w = alpha*p + beta -----
        # from complement chains (w = gamma*(1-p') with p' already an
        # affine image). Substituting these is definition inlining.
        for p in levels:
            aff[p] = (1, 0, p)
        grew = True
        while grew:
            grew = False
            for g, lst in complements.items():
                if g in aff:
                    continue
                for gamma, p2 in lst:
                    if p2 in aff:
                        al, be, root = aff[p2]
                        aff[g] = ((-gamma * al) % PRIME,
                                  gamma * (1 - be) % PRIME, root)
                        grew = True
                        break

    if levels:
        # maskish witnesses: their definition (after one canon step)
        # touches a level boolean or an affine image of one. These are the
        # mux structures (cur/diff/idx muxes); expanding their definitions
        # (bounded) exposes the level booleans to the masked machinery.
        # Poseidon-internal witnesses never qualify, so no blow-up.
        maskish_src = set(aff) | set(levels)
        maskish_wit = set()
        for w in defs:
            if defs[w][1] is None:
                continue
            vs_all = set()
            for c, vs in defs[w][0].monos:
                for v in vs:
                    if v != w:
                        vs_all.add(v)
                        vs_all.update(x for k in canon(v) for x in k)
            if vs_all & maskish_src:
                maskish_wit.add(w)

        # ---- conditional congruence R (incremental over levels) ------
        rparent, rconst = {}, {}
        rwork, rdeps = set(), {}
        rmembers = {}
        bool_cls = set()

        def refresh_bool_cls():
            bool_cls.clear()
            for b in bools:
                bool_cls.add(find(b))

        def rfind(x):
            x = find(x)
            while rparent.get(x, x) != x:
                rparent[x] = rparent.get(rparent[x], rparent[x])
                x = rparent[x]
            return x

        def rtouch(x):
            for v in rmembers.get(x, set()) | {x}:
                rwork.update(rdeps.get(v, ()))

        def runion(a, b):
            ra, rb = rfind(a), rfind(b)
            if ra == rb:
                return
            ca, cb = rconst.get(ra), rconst.get(rb)
            if ca is not None and cb is not None and ca != cb:
                return                        # contradictory branch: skip
            rparent[ra] = rb
            if ca is not None:
                rconst[rb] = ca
            rmembers.setdefault(rb, set()).update(rmembers.pop(ra, set()) | {ra})
            rtouch(rb)

        def rpin(x, c):
            rx = rfind(x)
            if rconst.get(rx) == c % PRIME:
                return
            rconst[rx] = c % PRIME
            rtouch(rx)

        def r_canon(w, depth=0, track=None):
            """small expansion over R-reps: affine images of level bools,
            pinned constants, single-monomial products, affine defs, and
            (bounded) multi-monomial defs of MASKISH witnesses — the
            cur/diff/idx mux structures whose expansion exposes the level
            booleans (then collapsed by the R pins). Every step inlines an
            A1-unique definition or a pinned constant, so the result
            denotes the same value in every assignment of the branch."""
            if track is not None:
                track.add(w)
            if w in aff:
                al, be, root = aff[w]
                if track is not None:
                    track.add(root)
                out = {(): be}
                rr = rfind(root)
                cc = rconst.get(rr)
                if cc is not None:
                    out[()] = (out[()] + al * cc) % PRIME
                elif al:
                    out[(rr,)] = al
                return {k: v for k, v in out.items() if v} or {(): 0}
            rw = rfind(w)
            cc = rconst.get(rw)
            if cc is not None:
                return {(): cc}
            if depth < 6 and w in defs and defs[w][1] is not None:
                poly, const = norm_def(w)
                expandable = (
                    (len(poly) == 1 and const == 0 and len(poly[0][1]) <= 3)
                    or (len(poly) == 1 and len(poly[0][1]) == 1)
                    or (w in maskish_wit and len(poly) <= 4
                        and all(len(vs) <= 2 for _, vs in poly)))
                if expandable:
                    out = {(): const}
                    try:
                        for c, vs in poly:
                            term = {(): c}
                            for v in vs:
                                term = poly_mul(
                                    term, r_canon(v, depth + 1, track), cap=64)
                            for k, cv in term.items():
                                out[k] = (out.get(k, 0) + cv) % PRIME
                        return {k: v2 for k, v2 in out.items() if v2} or {(): 0}
                    except OverflowError:
                        pass
            return {(rw,): 1}

        def r_key(kvars, coeff):
            """fold pinned consts and boolean idempotence into a key"""
            out = []
            for v in kvars:
                rv = rfind(v)
                cc = rconst.get(rv)
                if cc is not None:
                    coeff = coeff * cc % PRIME
                else:
                    out.append(rv)
            dedup = []
            for v in sorted(out):
                if dedup and dedup[-1] == v and v in bool_cls:
                    continue                  # b*b = b for boolean classes
                dedup.append(v)
            return tuple(dedup), coeff

        def r_shape(w, track=None):
            if w not in defs or defs[w][1] is None:
                return None
            poly, const = norm_def(w)
            acc = {(): const}
            try:
                for c, vs in poly:
                    term = {(): c}
                    for v in vs:
                        if track is not None:
                            track.add(v)
                        term = poly_mul(term, r_canon(v, 0, track), cap=256)
                    for k, cv in term.items():
                        if track is not None:
                            track.update(k)
                        kk, cc = r_key(k, cv)
                        acc[kk] = (acc.get(kk, 0) + cc) % PRIME
            except OverflowError:
                return None
            return tuple(sorted((k, v) for k, v in acc.items() if v))

        rbuckets = {}

        def r_process(w):
            track = set()
            s = r_shape(w, track)
            for v in track:
                rdeps.setdefault(v, set()).add(w)
                rmembers.setdefault(rfind(v), set()).add(v)
            if s is None:
                return
            # singleton collapse: w == const or w == single class
            if not s:
                rpin(w, 0)
                return
            if len(s) == 1 and s[0][0] == ():
                rpin(w, s[0][1])
                return
            if len(s) == 1 and len(s[0][0]) == 1 and s[0][1] == 1:
                runion(w, s[0][0][0])
                return
            r = rbuckets.setdefault(s, w)
            if rfind(r) != rfind(w):
                runion(r, w)

        def r_pair_records():
            """conditional split pairing: two decompositions (split or
            guard with its predicate pinned to 0) of R-equal values with
            identical weights have pairwise R-equal digits (uniqueness of
            the decodable decomposition, valid inside the branch)."""
            changed_any = False
            changed = True
            while changed:
                changed = False
                groups = {}
                recs = list(split_recs) + [g for g in guard_recs
                                           if rconst.get(rfind(g["p"])) == 0]
                for rec in recs:
                    acc = {(): rec["Vc"]}
                    ok = True
                    for key, c in rec["V"].items():
                        term = {(): c}
                        try:
                            for v in key:
                                term = poly_mul(term, r_canon(v), cap=64)
                        except OverflowError:
                            ok = False
                            break
                        for k, cv in term.items():
                            kk, cc = r_key(k, cv)
                            acc[kk] = (acc.get(kk, 0) + cc) % PRIME
                    if not ok:
                        continue
                    vkey = tuple(sorted((k, v) for k, v in acc.items() if v))
                    gkey = (vkey, tuple(sorted(rec["flat"])))
                    if gkey in groups:
                        other = groups[gkey]
                        for wgt, b in rec["flat"].items():
                            if rfind(b) != rfind(other[wgt]):
                                runion(b, other[wgt])
                                changed = changed_any = True
                        continue
                    groups[gkey] = rec["flat"]
                # digit-level: values of sub-bitsums follow their bits
                dg = {}
                for rec in recs:
                    for d, cd, scst, sw in rec["digits"]:
                        if sw is None:
                            continue
                        key = (cd, scst, sw,
                               tuple(rfind(rec["flat"][cd * wg % PRIME])
                                     for wg in sw))
                        if key in dg and rfind(dg[key]) != rfind(d):
                            runion(dg[key], d)
                            changed = changed_any = True
                        else:
                            dg.setdefault(key, d)
            return changed_any

        def r_drain():
            while True:
                while rwork:
                    w = rwork.pop()
                    r_process(w)
                if not r_pair_records() and not rwork:
                    break

        refresh_bool_cls()
        for w in defs:
            rwork.add(w)

        # masked-shape candidates: witnesses whose canonical shape touches
        # a level boolean or an affine image of one (mux structures)
        maskish = set(aff)
        mask_cands = set()
        for w in defs:
            if defs[w][1] is None:
                continue
            e = defs[w][0]
            vars_here = set()
            for c, vs in e.monos:
                for v in vs:
                    if v != w:
                        vars_here.add(v)
                        vars_here.update(x for k in canon(v) for x in k)
            if vars_here & maskish:
                mask_cands.add(w)

        mask_canon_memo = {}

        def mask_canon(v, depth=0):
            """R-free analogue of r_canon over witness NAMES: inline affine
            images of level booleans, affine defs, single-monomial products
            and bounded multi-monomial defs of maskish witnesses. Pure
            definition inlining (each definition is A1-unique), so the
            result denotes the same value in every satisfying assignment;
            it exposes the level booleans for the masked canonical form."""
            if v in mask_canon_memo:
                return mask_canon_memo[v]
            if v in aff:
                al, be, root = aff[v]
                out = {(): be}
                if al:
                    out[(root,)] = al
                return {k: c for k, c in out.items() if c} or {(): 0}
            out = {(v,): 1}
            if depth < 200 and v in defs and defs[v][1] is not None:
                poly, const = norm_def(v)
                expandable = (
                    (len(poly) == 1 and const == 0 and len(poly[0][1]) <= 3)
                    or (len(poly) == 1 and len(poly[0][1]) == 1)
                    or (v in maskish_wit and len(poly) <= 4
                        and all(len(vs) <= 2 for _, vs in poly)))
                if expandable:
                    acc = {(): const}
                    try:
                        for c, vs in poly:
                            term = {(): c}
                            for u in vs:
                                term = poly_mul(
                                    term, mask_canon(u, depth + 1), cap=2048)
                            for k, cv in term.items():
                                # collapse boolean powers b^m -> b
                                dd = []
                                for x in sorted(k):
                                    if dd and dd[-1] == x and find(x) in bool_cls:
                                        continue
                                    dd.append(x)
                                kk = tuple(dd)
                                acc[kk] = (acc.get(kk, 0) + cv) % PRIME
                        out = {k: c for k, c in acc.items() if c} or {(): 0}
                    except OverflowError:
                        out = {(v,): 1}
            mask_canon_memo[v] = out
            return out

        def base_poly(w):
            """mask_canon-expanded defining polynomial of w over witness
            names, boolean powers collapsed"""
            poly, const = norm_def(w)
            acc = {(): const}
            for c, vs in poly:
                term = {(): c}
                for v in vs:
                    term = poly_mul(term, mask_canon(v), cap=2048)
                for k, cv in term.items():
                    dd = []
                    for x in sorted(k):
                        if dd and dd[-1] == x and find(x) in bool_cls:
                            continue
                        dd.append(x)
                    kk = tuple(dd)
                    acc[kk] = (acc.get(kk, 0) + cv) % PRIME
            return {k: v for k, v in acc.items() if v}

        def snap_subst(poly, snap):
            """freeze a polynomial under an R_k snapshot: vars -> their
            R_k representative (or constant); sound inside the p_k = 0
            branch because R_k members are equal there."""
            reps, consts = snap
            acc = {}
            for k, cv in poly.items():
                kk, cc = [], cv
                for v in k:
                    rv = reps.get(find(v), find(v))
                    c2 = consts.get(rv)
                    if c2 is not None:
                        cc = cc * c2 % PRIME
                    else:
                        kk.append(rv)
                dd = []
                for v in sorted(kk):
                    if dd and dd[-1] == v and v in snap_bool_cls:
                        continue
                    dd.append(v)
                kk = tuple(dd)
                acc[kk] = (acc.get(kk, 0) + cc) % PRIME
            return tuple(sorted((k, v) for k, v in acc.items() if v))

        def mc(poly, kmax):
            """masked canonical form. P = A + p_k*B (p_k the highest level
            boolean present, B with all p_k occurrences stripped — sound
            since p_k^m = p_k for boolean p_k). On every satisfying
            assignment P equals [p_k=0 -> A, p_k=1 -> A+B]; in the p_k=0
            branch A may be rewritten by R_k. Recurse on lower levels."""
            for k in range(min(kmax, len(snapshots) - 1), -1, -1):
                pcls = find(levels[k])
                hasp = [key for key in poly if any(find(v) == pcls for v in key)]
                if not hasp:
                    continue
                A = {key: c for key, c in poly.items() if key not in hasp}
                AB = dict(A)
                for key in hasp:
                    kk = tuple(v for v in key if find(v) != pcls)
                    AB[kk] = (AB.get(kk, 0) + poly[key]) % PRIME
                AB = {k2: v for k2, v in AB.items() if v}
                return ("mux", pcls, snap_subst(A, snapshots[k]),
                        mc(AB, k - 1))
            return tuple(sorted((tuple(sorted(find(v) for v in k)), c)
                                for k, c in poly.items() if c))

        def mshape(w):
            if w not in defs or defs[w][1] is None:
                return None
            try:
                return mc(base_poly(w), len(snapshots) - 1)
            except OverflowError:
                return None

        def masked_pass():
            changed = 0
            mb = {}
            for w in sorted(mask_cands):
                s = mshape(w)
                if s is None:
                    continue
                r = mb.setdefault(s, w)
                if find(r) != find(w):
                    union(r, w)
                    changed += 1
            return changed

        # ---- level cascade -------------------------------------------
        # Process levels in implication order. R accumulates: facts under
        # "p_j = 0" remain valid under "p_k = 0" for later k because the
        # chain guarantees not(p_k) => not(p_j) (see the monotone check
        # above). After each level's R closure a snapshot is frozen for
        # the masked canonical form, then the masked pass may add MAIN
        # unions; those coarsen R's node keys, so R is re-seeded and the
        # pins re-applied on the new representatives.
        snap_bool_cls = set()
        applied_pins = set()

        def snapshot_now():
            reps, consts = {}, {}
            for x in set(rparent) | set(rconst):
                rx = rfind(x)
                reps[x] = rx
                if rx in rconst:
                    consts[rx] = rconst[rx]
            return (reps, consts)

        r_drain()
        for k, p in enumerate(levels):
            applied_pins.update(pins[k])
            for q in pins[k]:
                rpin(q, 0)
            r_drain()
            snapshots.append(snapshot_now())
            refresh_bool_cls()
            snap_bool_cls = set(bool_cls)
            if DEBUG:
                print(f"  [lvl {k} p={p}] pins={len(pins[k])} "
                      f"runions={len(rparent)} rpins={len(rconst)}")
            rounds = 0
            while masked_pass() and rounds < 4:
                rounds += 1
                if DEBUG:
                    print(f"  [lvl {k}] masked round {rounds}")
                main_fixpoint()
                # main unions coarsen R's find-keyed nodes: re-seed and
                # re-apply every pin on the (possibly new) class reps
                for w in defs:
                    rwork.add(w)
                for q in applied_pins:
                    rpin(q, 0)
                r_drain()
                snapshots[k] = snapshot_now()
                refresh_bool_cls()
                snap_bool_cls = set(bool_cls)

        main_fixpoint()

    find.canon = canon            # expose for the VC cancellation test
    find.deep_zero = deep_zero
    find.deep_shape = deep_shape
    find.deep_canon = deep_canon
    find.levels = levels
    if levels:
        find.rfind = rfind
        find.rconst = rconst
        find.mshape = mshape
        find.r_shape = r_shape
        find.r_canon = r_canon
        def masked_zero(d):
            """d == 0 as a function of the inputs iff its masked canonical
            form is zero in every branch (case analysis over the boolean
            guard predicates + the per-branch R_k equalities)."""
            if d not in defs or defs[d][1] is None:
                return False
            try:
                return _mc_zero(mc(base_poly(d), len(snapshots) - 1))
            except OverflowError:
                return False
        find.masked_zero = masked_zero
    else:
        find.masked_zero = lambda d: False
    return find


def _mc_zero(form):
    """a masked canonical form denotes the zero function iff every branch
    is zero"""
    if form == ():
        return True
    if isinstance(form, tuple) and form and form[0] == "mux":
        return form[2] == () and _mc_zero(form[3])
    return False


# ------------------------------------------------------------------ main ----
def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("dump")
    ap.add_argument("--inputs", type=int, required=True)
    ap.add_argument("--prove-vc", action="store_true")
    ap.add_argument("--budget", type=int, default=0,
                    help="wall-clock seconds; on expiry report NOT-PROVEN-WITHIN-BUDGET "
                         "(an honest non-proof: success short-circuits, failure must "
                         "exhaust every strategy, so failing runs are the slow ones)")
    ap.add_argument("-v", "--verbose", action="store_true")
    args = ap.parse_args()

    if args.budget:
        import signal

        def _expire(sig, frm):
            print(f"BUDGET EXCEEDED ({args.budget}s): NOT PROVEN within budget — "
                  f"treat as a non-proof (no claim either way)")
            sys.stdout.flush()
            raise SystemExit(3)

        signal.signal(signal.SIGALRM, _expire)
        signal.alarm(args.budget)

    eqs, bools, guards, others = load(args.dump)
    print(f"parsed: {len(eqs)} polynomial equations, {len(bools)} boolean-constrained "
          f"witnesses, {len(guards)} VC guards, {len(others)} unrecognized asserts")
    if others:
        print("WARNING: unrecognized asserts present — results only cover parsed equations")

    defined, defs, underived, checks, bitsums, hints, gadgets, extras = \
        check_a1(eqs, bools, args.inputs, args.verbose)
    print(f"A1: {len(defined) - args.inputs} witnesses uniquely defined from "
          f"{args.inputs} inputs; {len(underived)} underived; "
          f"{len(checks)} residual check-equations")
    free_digits, h3 = extras["free_digits"], extras["h3"]
    unclassified = underived - hints - free_digits - h3
    if underived:
        print(f"  underived breakdown: {len(underived & hints)} gadget hints, "
              f"{len(underived & free_digits)} guarded-split digits/bits "
              f"(free when the guard predicate skips the loop body), "
              f"{len(underived & h3)} dependents of those, "
              f"{len(unclassified)} UNCLASSIFIED")
    for w in sorted(unclassified, key=lambda x: int(x[1:])):
        uses = [e.idx for e in eqs if w in e.witnesses]
        print(f"  underived {w}: appears in equations {uses[:6]}")
    if not underived:
        verdict_a1 = "DETERMINISTIC"
    elif not unclassified:
        verdict_a1 = ("DETERMINISTIC modulo quarantined free hints "
                      f"({len(underived)} witnesses, all classified)")
    else:
        verdict_a1 = "NOT fully definitional (see underived)"
    print(f"A1 verdict: {verdict_a1}")

    if args.prove_vc:
        find = check_a2(eqs, defs, defined, underived, bitsums, gadgets, extras, bools)

        # Hint quarantine: every underived witness may only occur in
        # residual (non-definition) equations — it must never feed a
        # *defined* witness's defining equation. (Strict, no exemptions:
        # definitions must be functions of the inputs alone.)
        def_wits = set()
        for v, (de, _) in defs.items():
            def_wits |= de.witnesses
        leaks = underived & def_wits
        if leaks:
            print(f"A2: FAIL — underived hint(s) feed definitions: {sorted(leaks)[:5]}")
            return

        # VC proof: for each equality gadget  b = 1 - d*m  /\  d*b = 0
        # (b = the guarded VC witness, m = free hint, d = defined difference),
        # the verify_assert holds iff d normalizes to the zero polynomial
        # under the A2 equivalence classes (then b == 1 identically).
        vc_wits = set()
        for g in guards:
            tgt = g[2] if isinstance(g[1], str) else g[2]
            if isinstance(tgt, list) and tgt[0] == "=" and isinstance(tgt[1], str):
                vc_wits.add(tgt[1])

        proven_any = False
        for wvc in sorted(vc_wits):
            # the VC boolean's alias class (copy equations are A2 seeds, so
            # e.g. wVC := b aliases are already unified by `find`)
            bcls = find(wvc)
            gadget = [e for e in checks if any(find(v) == bcls for v in e.witnesses)]
            ds = set()
            for e in gadget:
                for c, vs in e.monos:
                    for v in vs:
                        if find(v) != bcls and v not in underived and v in defs:
                            ds.add(v)
            canon = find.canon

            def class_poly(w):
                """canonical class-repped polynomial of w's definition"""
                e, cw = defs[w]
                if cw is None:
                    return None
                inv = pow(-cw % PRIME, PRIME - 2, PRIME)
                acc = {(): e.const * inv % PRIME}
                for c, vs in e.monos:
                    if vs == (w,):
                        continue
                    term = {(): c * inv % PRIME}
                    for v in vs:
                        term = poly_mul(term, canon(v), cap=50000)
                    for k, cv in term.items():
                        kk = tuple(sorted(find(x) for x in k))
                        acc[kk] = (acc.get(kk, 0) + cv) % PRIME
                return {k: v for k, v in acc.items() if v}

            def cancels(d, max_depth=6, term_cap=400000):
                try:
                    poly = class_poly(d)
                except OverflowError:
                    return False
                if poly is None:
                    return False
                for _ in range(max_depth):
                    if not poly:
                        return True
                    new = {}
                    try:
                        for vs, c in poly.items():
                            prod = {(): c}
                            for v in vs:
                                sub = class_poly(v) if v in defs and defs[v][1] is not None else {(v,): 1}
                                if sub is None:
                                    sub = {(v,): 1}
                                prod = poly_mul(prod, sub, cap=term_cap)
                            for k, cv in prod.items():
                                kk = tuple(sorted(find(x) for x in k))
                                new[kk] = (new.get(kk, 0) + cv) % PRIME
                    except OverflowError:
                        return False
                    poly = {k: v for k, v in new.items() if v}
                    if len(poly) > term_cap:
                        return False
                return not poly

            def rep_poly(w):
                """witness-level class-repped normalized definition"""
                e, cw = defs[w]
                if cw is None:
                    return None
                inv = pow(-cw % PRIME, PRIME - 2, PRIME)
                poly = {}
                for c, vs in e.monos:
                    if vs == (w,):
                        continue
                    key = tuple(sorted(find(v) for v in vs))
                    poly[key] = (poly.get(key, 0) + c * inv) % PRIME
                poly[()] = (poly.get((), 0) + e.const * inv) % PRIME
                return {k: v for k, v in poly.items() if v}

            def cancels_plain(d, max_depth=3, term_cap=50000):
                poly = rep_poly(d)
                if poly is None:
                    return False
                for _ in range(max_depth):
                    if not poly:
                        return True
                    new = {}
                    for vs, c in poly.items():
                        prod = {(): c}
                        for v in vs:
                            sub = rep_poly(v) if v in defs and defs[v][1] is not None else {(v,): 1}
                            if sub is None:
                                sub = {(v,): 1}
                            try:
                                prod = poly_mul(prod, sub, cap=term_cap)
                            except OverflowError:
                                return False
                        for k, cv in prod.items():
                            kk = tuple(sorted(find(x) for x in k))
                            new[kk] = (new.get(kk, 0) + cv) % PRIME
                    poly = {k: v for k, v in new.items() if v}
                return not poly

            for d in sorted(ds):
                if find.masked_zero(d) or find.deep_zero(d) or cancels(d) or cancels_plain(d):
                    print(f"A2: VC witness {wvc}: difference {d} == 0 under congruence "
                          f"classes (bounded expansion) -> verify_assert PROVEN structurally")
                    proven_any = True
                else:
                    print(f"A2: VC witness {wvc}: difference {d} does NOT cancel")
        if not vc_wits:
            print("A2: no VC guards found in dump")
        elif not proven_any:
            print("A2: no VC could be discharged structurally")


if __name__ == "__main__":
    main()
