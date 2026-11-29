#!/usr/bin/env python3
"""v152_fb_opsem.py -- extract per-op handler texts for the v15.2 FAMILY B
interpreter loops (three dispatch loops in one closure, lesson 131):

  loop1  head `local IF=I[W];`   entered when TF==221
  loop2  head `local l=I[W];`    entered when TF==37
  loop3  head `local l,_=I[W];`  entered when TF==67

Arm texts are dumped to <stem>_fbL{1,2,3}.json (op -> handler text).
NOTE: display-side output garbling was observed for dense bracket text in
this environment (h[ sequences silently dropped in terminal reprs); every
text goes to FILES and is read back from files, never trusted from stdout.
"""
import json
import os
import re
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(REPO, 'scripts'))
import v152_capture as VC  # noqa: E402
from v152_disasm import tree_set  # noqa: E402
from v152_ops_ast import loc_of, stats_of  # noqa: E402

WORK = os.environ.get('V15XWORK', os.path.join(REPO, 'work', 'v152'))
OUT = os.environ.get('V15XOUT', os.path.join(REPO, 'work', 'trackb', 'v152'))


def find_loops(src, root):
    """All while-true loops with an interpreter-style head, in source order.
    Returns [(start_off, head_text, node)]."""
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
    loops = []
    for lp in hits:
        blk = lp.get('body')
        body = stats_of(blk)
        if not body:
            continue
        a, b = loc_of(body[0])
        wa, _we = loc_of(lp)
        head = src[a:a + 40]
        if re.match(r'local \w+(?:,\w+)?=\w\[\w\];', head):
            loops.append((wa, a, head, lp))
    loops.sort()
    return loops


def main():
    stem = sys.argv[1] if len(sys.argv) > 1 else '5569e537fd1553ef'
    chunk = os.path.join(WORK, 'deob_out', stem + '_deob_chunk.lua')
    src = open(chunk, 'rb').read().decode('latin-1')
    root = VC.load_ast(chunk)
    loops = find_loops(src, root)
    print('interpreter-style while-true loops:', len(loops))
    for wa, a, head, _lp in loops:
        print('  off %6d head %r' % (a, head[:24]))

    # classify by head shape: loop1 binds IF, loops 2/3 bind l
    l_loops = [lp for lp in loops if re.match(r'local l,', lp[2]) or
               re.match(r'local l=', lp[2])]
    if_loops = [lp for lp in loops if re.match(r'local IF=', lp[2])]
    assert len(if_loops) == 1, 'expected exactly one IF loop, got %d' % len(if_loops)
    assert len(l_loops) == 2, 'expected exactly two l loops, got %d' % len(l_loops)
    ordered = [if_loops[0]] + l_loops  # source order: IF first, then l, l

    for li, (wa, a, head, lp) in enumerate(ordered, start=1):
        blk = lp.get('body')
        body = stats_of(blk)
        opmap = {}
        for st in (body or [])[1:]:
            if st.get('type') == 'AstStatIf':
                for ranges, text in tree_set(src, st, [(0, 1 << 30)],
                                             'IF' if li == 1 else 'l'):
                    for lo, hi in ranges:
                        for op in range(lo, min(hi, 500) + 1):
                            # tightest span wins (first write = outer arm;
                            # overwrite only when strictly tighter)
                            prev = opmap.get(op)
                            if prev is None or len(text) < len(prev):
                                opmap[op] = text
        outp = os.path.join(OUT, stem + '_fbL%d.json' % li)
        with open(outp, 'w') as fo:
            json.dump({str(k): v for k, v in sorted(opmap.items())}, fo)
        print('fbL%d: %d ops -> %s' % (li, len(opmap), outp))


if __name__ == '__main__':
    main()
