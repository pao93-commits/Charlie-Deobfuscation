#!/usr/bin/env python3
"""v152_fb_opsem2.py -- generic per-loop op handler extraction for the
v15.2 FAMILY B builds (aba1f1ef / af47cc61 / ec572d80 / 5569e537).

Uses the trio finder from v152_fb_opdump (prologue-shape based) and the
interval-set tree walk; dumps op -> arm text per loop to
<stem>_fbL{1,2,3}.json. Arm texts go to FILES only (terminal reprs garble
dense bracket text; LESSONS display-garbling rule).
"""
import json
import os
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(REPO, 'scripts'))
import v152_capture as VC  # noqa: E402
from v152_disasm import tree_set  # noqa: E402
from v152_ops_ast import stats_of  # noqa: E402
import v152_fb_opdump as OD  # noqa: E402

WORK = os.environ.get('V15XWORK', os.path.join(REPO, 'work', 'v152'))
OUT = os.environ.get('V15XOUT', os.path.join(REPO, 'work', 'trackb', 'v152'))


def main():
    stem = sys.argv[1]
    chunk = os.path.join(WORK, 'deob_out', stem + '_deob_chunk.lua')
    src = open(chunk, 'rb').read().decode('latin-1')
    root = VC.load_ast(chunk)
    over = OD.TRIO_OVERRIDES.get(stem)
    if over:
        loopnodes = []
        for a, pcv, opv_, rgf in over:
            hits = []
            for lp in _loops(src, root):
                import re as _re
                blk = lp.get('body')
                body = stats_of(blk)
                from v152_ops_ast import loc_of
                a0, _b = loc_of(body[0]) if body else (0, 0)
                if abs(a0 - a) < 40 or abs(a - a0) < 40:
                    hits.append(lp)
            loopnodes.append(hits[0] if hits else None)
        trio = []
        for (a, pcv, opv_, rgf), lp in zip(over, loopnodes):
            trio.append((a, opv_, pcv, lp))
        print('override trio:', [(t[0], t[1], t[2]) for t in trio])
    else:
        pro, regfile, pcvar, mode, arrs, _ = OD.find_trio(src, root)
        print('prologue', pro, 'regfile', regfile, 'pc', pcvar, 'mode', mode)
        trio = [(a, opvar, pcvar, None) for (a, opvar, arr) in arrs]
        print('trio:', [(t[0], t[1]) for t in trio])
    for li, (a, opvar, pcv, lp0) in enumerate(trio, start=1):
        lp = lp0 if lp0 is not None else \
            [lp for lp in _loops(src, root) if _loc0(lp) == a][0]
        blk = lp.get('body')
        body = stats_of(blk)
        opmap = {}
        for st in (body or [])[1:]:
            if st.get('type') == 'AstStatIf':
                for ranges, text in tree_set(src, st, [(0, 1 << 30)], opvar):
                    for lo, hi in ranges:
                        for op in range(lo, min(hi, 500) + 1):
                            prev = opmap.get(op)
                            if prev is None or len(text) < len(prev):
                                opmap[op] = text
        outp = os.path.join(OUT, stem + '_fbL%d.json' % li)
        with open(outp, 'w') as fo:
            json.dump({str(k): v for k, v in sorted(opmap.items())}, fo)
        print('fbL%d (opvar %s): %d ops -> %s' % (li, opvar, len(opmap), outp))


def _loops(src, root):
    hits = []

    def rec(n):
        if isinstance(n, dict):
            if n.get('type') == 'AstStatWhile' and \
                    n.get('condition', {}).get('value') is True:
                hits.append(n)
            for v in n.values():
                rec(v)
        elif isinstance(n, list):
            for v in n:
                rec(v)
    rec(root)
    return hits


def _loc0(lp):
    import re
    blk = lp.get('body')
    body = stats_of(blk)
    a, b = (0, 0)
    if body:
        from v152_ops_ast import loc_of
        a, b = loc_of(body[0])
    return a


if __name__ == '__main__':
    main()
