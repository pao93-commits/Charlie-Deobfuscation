#!/usr/bin/env python3
"""v152_disasm.py -- static disassembler for the v15.2 decrypted VM stream.

Input:  the decrypted stream (tb_replay output _stream_plain.json, true
        0-based slots) + the deob chunk AST.
Output: <stem>_disasm.json  {slots: [{pc, vmA_op, vmB_op, m, D, Q}], armsA, armsB}
        <stem>_disasm.txt   human-readable listing (first N + census)

The interpreter contains TWO dispatch loops over the SAME h array:
  loop A: `local DI=h[w];`  (VM-A, the loader/orchestrator opcodes)
  loop B: `local x,b=h[w];` (VM-B, gated by f==97 -- the program opcodes)
Each slot's opcode value is resolved against BOTH trees; which one applies
is decided per proto (the maker's b arg = 74 -> VM-A, 97 -> VM-B).
"""
import json
import os
import re
import subprocess
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(REPO, 'scripts'))
import v152_capture as VC  # noqa: E402
from v152_ops_ast import di_cond, stats_of, loc_of, slice_stats  # noqa: E402

WORK = os.environ.get('V15XWORK', VC.WORK)
OUT = os.environ.get('V15XOUT', VC.OUT)
ASTBIN = VC.ASTBIN
AST_PATH = '/tmp/_v152_ast.json'


def load_arms(chunk, src):
    if os.path.exists(AST_PATH):
        root = json.load(open(AST_PATH))
    else:
        r = subprocess.run([ASTBIN, chunk], capture_output=True)
        if r.returncode != 0:
            sys.exit('luau-ast failed')
        root = json.loads(r.stdout)
        with open(AST_PATH, 'wb') as f:
            f.write(r.stdout)
    loops = VC.find_interp_loops(root, src)
    armsA = armsB = None
    for ws, we, bs, head in loops:
        if re.match(r'local DI=h\[w\];', head):
            blk_start = bs
            armsA = extract_tree(src, root, 'DI')
        elif re.match(r'local x,b=h\[w\];', head):
            armsB = extract_tree(src, root, 'x')
    return armsA, armsB


def extract_tree(src, root, var):
    """Interval-SET walk (lesson 88): every arm carries a disjoint range
    set; `~=` conditions split properly instead of falling back."""
    loops = while_loops_var(src, root, var)
    out = []
    for loop in loops:
        blk = loop.get('body')
        body = blk.get('body') if isinstance(blk, dict) else (blk or [])
        for st in (body or [])[1:]:
            if st.get('type') == 'AstStatIf':
                out.extend(tree_set(src, st, [(0, 1 << 30)], var))
    return out


def sub_range(ranges, lo, hi):
    """Intersect a disjoint range list with [lo,hi]."""
    out = []
    for a, b in ranges:
        a2, b2 = max(a, lo), min(b, hi)
        if a2 <= b2:
            out.append((a2, b2))
    return out


def tree_set(src, stat, ranges, var):
    """Yield (ranges, text) leaves. ranges = disjoint [(lo,hi)]."""
    out = []
    cond = stat.get('condition', {})
    tstats = stats_of(stat.get('thenbody') or stat.get('body'))
    estat = stat.get('elsebody')
    c = di_cond(cond, var)
    estat_n = stats_of(estat) if estat is not None else []

    def emit_else(rs):
        if not estat_n:
            return
        if len(estat_n) == 1 and estat_n[0].get('type') == 'AstStatIf':
            out.extend(tree_set(src, estat_n[0], rs, var))
        else:
            out.append((rs, slice_stats(src, estat_n)))

    if c is None:
        if tstats:
            out.append((list(ranges), slice_stats(src, tstats)))
        emit_else(list(ranges))
        return out
    op, n = c

    def emit(stats, rs):
        rs = sub_range(rs, 0, 1 << 30)
        if not rs:
            return
        if len(stats) == 1 and stats[0].get('type') == 'AstStatIf':
            out.extend(tree_set(src, stats[0], rs, var))
        else:
            out.append((rs, slice_stats(src, stats)))

    if op == 'CompareGe':      # DI >= n
        emit(tstats, sub_range(ranges, n, 1 << 30))
        emit_else(sub_range(ranges, 0, n - 1))
    elif op == 'CompareGt':    # DI > n
        emit(tstats, sub_range(ranges, n + 1, 1 << 30))
        emit_else(sub_range(ranges, 0, n))
    elif op == 'CompareLt':    # DI < n
        emit(tstats, sub_range(ranges, 0, n - 1))
        emit_else(sub_range(ranges, n, 1 << 30))
    elif op == 'CompareLe':    # DI <= n
        emit(tstats, sub_range(ranges, 0, n))
        emit_else(sub_range(ranges, n + 1, 1 << 30))
    elif op == 'CompareEq':    # DI == n
        emit(tstats, [(n, n)])
        rest = [(a, b) for a, b in ranges if not (a <= n <= b)]
        for a, b in ranges:
            if a <= n <= b:
                if a <= n - 1:
                    rest.append((a, n - 1))
                if n + 1 <= b:
                    rest.append((n + 1, b))
        rest.sort()
        emit_else(rest)
    elif op == 'CompareNe':    # DI ~= n  (lesson 88: interval sets)
        then_rs = [(a, b) for a, b in ranges if not (a <= n <= b)]
        for a, b in ranges:
            if a <= n <= b:
                if a <= n - 1:
                    then_rs.append((a, n - 1))
                if n + 1 <= b:
                    then_rs.append((n + 1, b))
        then_rs.sort()
        emit(tstats, then_rs)
        emit_else([(n, n)])
    return out


def while_loops_var(src, root, var):
    hits = []
    stack = []

    def rec(n):
        if isinstance(n, dict):
            stack.append(n)
            if n.get('type') == 'AstStatWhile' and \
                    n.get('condition', {}).get('type') == 'AstExprConstantBool' and \
                    n.get('condition', {}).get('value') is True:
                hits.append(n)
            for v in n.values():
                rec(v)
            stack.pop()
        elif isinstance(n, list):
            for v in n:
                rec(v)
    rec(root)
    out = []
    for w in hits:
        blk = w.get('body')
        body = blk.get('body') if isinstance(blk, dict) else None
        if not body:
            continue
        b0 = body[0]
        s, e = loc_of(b0)
        head = src[s:s + 30]
        if re.match(r'(?:local )?%s(?:,\w+)?=\w\[%s\];' % (var, r'\w'), head):
            out.append(w)
    return out


def resolve(arms, v):
    """Return the (ranges, text) arm whose range set contains v with the
    tightest span."""
    best = None
    for rs, text in arms:
        span = None
        for lo, hi in rs:
            if lo <= v <= hi:
                span = (lo, hi)
                break
        if span is not None:
            w = span[1] - span[0]
            if best is None or w < best[0]:
                best = (w, text)
    return best[1] if best else None


def main():
    stem = sys.argv[1]
    chunk = os.path.join(WORK, 'deob_out', stem + '_deob_chunk.lua')
    spath = os.path.join(OUT, stem + '_stream_plain.json')
    if not os.path.exists(spath):
        sys.exit('run tb_replay.py first: ' + spath)
    stream = json.load(open(spath))
    h = stream['h']; m = stream['m']; D = stream['D']; Q = stream['Q']
    src = open(chunk, 'rb').read().decode('latin-1')
    armsA, armsB = load_arms(chunk, src)
    print('armsA:', len(armsA), 'armsB:', len(armsB))
    # dedupe arms by text -> op ids
    def opmap(arms):
        ids = {}
        order = []
        for rs, text in arms:
            key = text.strip()
            lo = min(r[0] for r in rs)
            hi = max(r[1] for r in rs)
            if key not in ids:
                ids[key] = len(order)
                order.append((key, [lo, hi]))
            else:
                iv = order[ids[key]][1]
                iv[0] = min(iv[0], lo); iv[1] = max(iv[1], hi)
        return ids, order
    idsA, orderA = opmap(armsA)
    idsB, orderB = opmap(armsB)
    print('distinct VM-A ops:', len(orderA), ' VM-B ops:', len(orderB))

    def g(arr, pc):
        return arr[pc] if pc < len(arr) else None

    slots = []
    from collections import Counter
    ca, cb = Counter(), Counter()
    for pc in range(len(h)):
        v = h[pc]
        if v is None:
            continue
        a = resolve(armsA, v)
        b = resolve(armsB, v)
        aid = idsA.get(a[2].strip()) if a else None
        bid = idsB.get(b[2].strip()) if b else None
        if aid is not None:
            ca[aid] += 1
        if bid is not None:
            cb[bid] += 1
        slots.append({'pc': pc, 'h': v,
                      'A': aid, 'B': bid,
                      'm': g(m, pc), 'D': g(D, pc), 'Q': g(Q, pc)})
    with open(os.path.join(OUT, stem + '_disasm.json'), 'w') as f:
        json.dump({'slots': slots,
                   'orderA': [t for t, _ in orderA],
                   'rangeA': {i: orderA[i][1] for i in range(len(orderA))},
                   'orderB': [t for t, _ in orderB],
                   'rangeB': {i: orderB[i][1] for i in range(len(orderB))}}, f)
    print('top VM-A ops:', ca.most_common(8))
    print('top VM-B ops:', cb.most_common(8))
    # census text
    with open(os.path.join(OUT, stem + '_disasm.txt'), 'w') as f:
        for s in slots:
            f.write('%5d h=%-9d A=%-3s B=%-3s m=%-10s D=%-10s Q=%s\n'
                    % (s['pc'], s['h'], s['A'], s['B'], s['m'], s['D'], s['Q']))
    print('disasm written')


if __name__ == '__main__':
    main()
