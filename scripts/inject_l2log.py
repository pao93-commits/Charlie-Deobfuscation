#!/usr/bin/env python3
"""inject_l2log.py -- inject dispatch probes into an L2 chunk's 4 interpreter
loops. After each opcode fetch, insert: if __L2L then __L2L(loop, pc, op) end
usage: inject_l2log.py <src> <out>
"""
import subprocess, sys

AST_BIN = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob/bin/luau-ast'
src_path, out_path = sys.argv[1], sys.argv[2]
src = open(src_path, encoding='utf-8', errors='replace').read()

probes = [
    ('while true do local rt=K[Z];', 0, 'local rt=K[Z];', 'rt'),
    ('while true do local T=a[Z];', 1, 'local T=a[Z];', 'T'),
    ('while true do local T=z[Z];', 2, 'local T=z[Z];', 'T'),
    ('while true do Y=z[Z];', 3, 'Y=z[Z];', 'Y'),
]
out = src
for anchor, loop, fetch, varname in probes:
    cnt = out.count(anchor)
    if cnt != 1:
        raise RuntimeError(f'anchor {anchor!r} count={cnt}')
    inj = f'{fetch}if __L2L then __L2L({loop},Z,{varname}) end;'
    out = out.replace(anchor, 'while true do ' + inj)
open(out_path, 'w', encoding='utf-8').write(out)
print('wrote', out_path, len(out), 'bytes')

p = subprocess.run([AST_BIN, out_path], capture_output=True, timeout=300)
if p.returncode != 0:
    raise RuntimeError('compile check failed: ' + p.stderr.decode('utf-8', errors='replace')[:400])
print('compile check OK')
