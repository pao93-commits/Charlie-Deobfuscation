#!/usr/bin/env python3
"""l2_extract_vm.py -- extract the payload-VM interpreter closure (dispatch slot)
from an L2 chunk via luau-ast, saving standalone source + AST subtree.
usage: l2_extract_vm.py <key> <slot>
"""
import json, subprocess, sys, os

AST_BIN = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob/bin/luau-ast'
KEY, SLOT = sys.argv[1], int(sys.argv[2])
SRC = f'/home/z/my-project/Charlie-Deobfuscation/results/decomp_all/{KEY}/chunk_1.luau'
OUTD = '/home/z/my-project/Charlie-Deobfuscation/work/l2'

src = open(SRC, encoding='utf-8', errors='replace').read()
open('/tmp/_l2chunk.luau', 'w', encoding='utf-8', errors='replace').write(src)
p = subprocess.run([AST_BIN, '/tmp/_l2chunk.luau'], capture_output=True, timeout=300)
out = p.stdout.decode('utf-8', errors='replace')
if p.returncode != 0:
    raise RuntimeError('luau-ast failed: ' + p.stderr.decode('utf-8', errors='replace')[:500])
root = json.loads(out)['root']
found = []

def find_slot(node):
    if found:
        return
    if isinstance(node, dict):
        if node.get('type') == 'AstExprTableItem':
            k, v = node.get('key'), node.get('value')
            if k and k.get('type') == 'AstExprConstantNumber' and k.get('value') == SLOT and v:
                found.append(v)
                return
        for kk, vv in node.items():
            if kk == 'location':
                continue
            if isinstance(vv, dict):
                find_slot(vv)
            elif isinstance(vv, list):
                for x in vv:
                    if isinstance(x, dict):
                        find_slot(x)

find_slot(root)
if not found:
    raise RuntimeError(f'[{SLOT}] not found')
node = found[0]

def loc_span(loc):
    a, b = loc.split(' - ')
    la, ca = [int(x) for x in a.split(',')]
    lb, cb = [int(x) for x in b.split(',')]
    return la, ca, lb, cb

la, ca, lb, cb = loc_span(node['location'])
# luau-ast locations are 1-based (line, col); build line starts for
# multi-line chunks (the staged chunk files have banner + data lines)
_LINE_STARTS = [0]
for _i, _c in enumerate(src):
    if _c == '\n':
        _LINE_STARTS.append(_i + 1)
_a = (_LINE_STARTS[la - 1] if la - 1 < len(_LINE_STARTS) else len(src)) + ca
_b = (_LINE_STARTS[lb - 1] if lb - 1 < len(_LINE_STARTS) else len(src)) + cb + 1
text = src[_a:_b]
os.makedirs(OUTD, exist_ok=True)
standalone = 'local __VM' + text
sp = f'{OUTD}/{KEY}_vm{SLOT}.luau'
open(sp, 'w', encoding='utf-8').write(standalone)
p2 = subprocess.run([AST_BIN, sp], capture_output=True, timeout=300)
out2 = p2.stdout.decode('utf-8', errors='replace')
if p2.returncode != 0:
    raise RuntimeError('luau-ast (standalone) failed: ' + p2.stderr.decode('utf-8', errors='replace')[:300])
root2 = json.loads(out2)['root']
json.dump(root2, open(f'{OUTD}/{KEY}_vm{SLOT}_ast.json', 'w'))
print(f'{KEY} [{SLOT}]: extracted {len(text)} chars, standalone root {root2.get("type")} loc {root2.get("location")}')
print('head:', text[:120].replace('\n', ' '))
