#!/usr/bin/env python3
"""v152_opsconst.py -- exact per-opcode constant-load classes for the VM-B
dispatch tree of a v15.2 chunk.

Uses v152_ops_ast.body_arms (interval walk, LESSONS 88/101) on the VM-B
loop (`local x,b=h[w];`) and classifies each leaf:
  CONST_READ  : `U[...]=...K[4][K[6]]`   (lazy constant pool load)
  CONST_WRITE : `K[4][K[6]]=...`          (register -> pool materialize)
Output: <stem>_opsB.json {op -> class} + census.
"""
import json
import os
import re
import subprocess
import sys
from collections import Counter, defaultdict

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(REPO, 'scripts'))
import v152_capture as VC  # noqa: E402
from v152_ops_ast import body_arms, stats_of, loc_of  # noqa: E402

OUT = os.environ.get('V15XOUT', os.path.join(REPO, 'work', 'trackb', 'v152'))
ASTBIN = VC.ASTBIN
AST_PATH = '/tmp/_v152_opsconst_ast.json'


def load_ast(chunk):
    if os.path.exists(AST_PATH):
        return json.load(open(AST_PATH))
    r = subprocess.run([ASTBIN, chunk], capture_output=True)
    if r.returncode != 0:
        sys.exit('luau-ast failed: ' + r.stderr.decode()[:300])
    root = json.loads(r.stdout)
    with open(AST_PATH, 'wb') as f:
        f.write(r.stdout)
    return root


def main():
    stem = sys.argv[1]
    chunk = os.path.join(os.environ.get('V15XWORK', VC.WORK), 'deob_out',
                         stem + '_deob_chunk.lua')
    src = open(chunk, 'rb').read().decode('latin-1')
    root = load_ast(chunk)
    loops = VC.find_interp_loops(root, src)
    print('dispatch loops:', len(loops))
    tb = None
    for ws, we, bs, head in loops:
        if re.match(r'local x,b=h\[w\];', head):
            tb = (bs, head)
    if tb is None:
        sys.exit('VM-B loop not found')
    bs, head = tb
    body_start = bs  # the while body's first statement = the pc-read itself
    wnode = find_while_at(root, body_start)
    if wnode is None:
        sys.exit('while node not found at %d' % body_start)
    body = stats_of(wnode['body'])
    print('VM-B body statements:', len(body))
    leaves = []
    for st in body:
        if st.get('type') == 'AstStatIf':
            leaves.extend(body_arms(src, st, 0, 1073741824, var='x'))
        else:
            a, b = loc_of(st)
            leaves.append((0, 1073741824, src[a:b]))
    print('leaves:', len(leaves))
    CONST_READ = re.compile(r'U\[[^\]]*\]\s*=\s*[^;\n]*K\[4\]\[K\[6\]\]')
    CONST_WRITE = re.compile(r'K\[4\]\[K\[6\]\]\s*=')
    opclass = {}
    reads = []
    for lo, hi, text in leaves:
        cls = None
        if CONST_READ.search(text):
            cls = 'CONST_READ'
        elif CONST_WRITE.search(text):
            cls = 'CONST_WRITE'
        if cls:
            for op in range(lo, min(hi, 500) + 1):
                opclass[op] = cls
                if cls == 'CONST_READ':
                    reads.append(op)
    print('classified ops:', dict(Counter(opclass.values())))
    print('CONST_READ ops (%d):' % len(reads), reads[:80])
    outp = os.path.join(OUT, stem + '_opsB.json')
    with open(outp, 'w') as f:
        json.dump({'opclass': {str(k): v for k, v in sorted(opclass.items())}},
                  f)
    print('wrote', outp)


def find_while_at(root, body_start):
    stack = [root]
    while stack:
        n = stack.pop()
        if isinstance(n, dict):
            if n.get('type') == 'AstStatWhile':
                body = stats_of(n.get('body'))
                if body:
                    a, _ = loc_of(body[0])
                    if a == body_start:
                        return n
            for k, v in n.items():
                if isinstance(v, dict):
                    stack.append(v)
                elif isinstance(v, list):
                    stack.extend(x for x in v if isinstance(x, dict))
    return None


if __name__ == '__main__':
    main()
