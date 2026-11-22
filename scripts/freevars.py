#!/usr/bin/env python3
"""freevars.py v2 -- collect AstExprGlobal names minus AstLocal names (luau-ast).
usage: freevars.py <src.lua>"""
import json, subprocess, sys
from collections import Counter

BIN = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob/bin/luau-ast'
src_path = sys.argv[1]
d = json.loads(subprocess.run([BIN, src_path], capture_output=True, text=True).stdout)['root']

globals_, locals_ = [], []
stack = [d]
while stack:
    n = stack.pop()
    if isinstance(n, dict):
        t = n.get('type')
        if t == 'AstExprGlobal':
            globals_.append((n['global'], str(n.get('location'))[:80]))
        elif t == 'AstLocal':
            locals_.append(n['name'])
        stack.extend(n.values())
    elif isinstance(n, list):
        stack.extend(n)
loc = set(locals_)
free = Counter(n for n, _ in globals_ if n not in loc)
print('globals referenced:', sum(globals_.__len__() for _ in [0]))
print('free names (not shadowed by any local):', dict(free.most_common(40)))
locs = Counter(locals_)
print('locals count:', len(locals_), 'unique:', len(loc))
if '--detail' in sys.argv:
    for n, l in globals_:
        if n not in loc: print('  ', n, l)
