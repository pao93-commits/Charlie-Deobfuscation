#!/usr/bin/env python3
"""devirt_unwrap_curry.py -- unwrap curry-chain closure factories in older
devirt outputs (`local function progN(p1,p2,...) return function(a,b,c)
return function(x,y) ... end end end` + `return {progN}`).

Emits the innermost function as a direct top-level function with its own
parameter list; the outer curry parameters are upvalues (kept as explicit
parameters only when the innermost body references them, which is rare).

Usage: devirt_unwrap_curry.py <devirt.lua> <out.lua>
"""
import re
import subprocess
import sys

REPO = '/home/z/my-project/Charlie-Deobfuscation'
BIN = REPO + '/bin'
sys.path.insert(0, REPO + '/scripts')
from devirt_v15x_extract import _match_end, neutralize  # noqa: E402


def split_blocks(text):
    """Split top-level `local function progN(...)` blocks and the trailing
    `return {...}` line."""
    lines = text.split('\n')
    blocks = []
    i = 0
    while i < len(lines):
        m = re.match(r'local function (prog\d+)\(([^)]*)\)', lines[i])
        if not m:
            i += 1
            continue
        start = i
        j = i + 1
        while j < len(lines):
            if lines[j].rstrip() in ('end', 'end;'):
                break
            j += 1
        blocks.append('\n'.join(lines[start:j + 1]))
        i = j + 1
    return blocks


def unwrap(block):
    m = re.match(r'local function (prog\d+)\(([^)]*)\)\s*(.*)$', block, re.S)
    if not m:
        return None
    name, params, rest = m.group(1), m.group(2), m.group(3).strip()
    # strip the block's final `end`
    if rest.endswith('end'):
        rest = rest[:-3].rstrip()
    # the body may start with `return function(...)` or be a direct body
    body = rest
    inner_params = params
    for _ in range(10):
        rm = re.match(r'^return\s+(function\s*\(.*)$', body, re.S)
        if not rm:
            break
        fn = rm.group(1).strip()
        fm = re.match(r'^function\s*\(([^)]*)\)', fn)
        if not fm:
            break
        inner_params = fm.group(1)
        endi = _match_end(fn, 0)
        if endi < 0:
            break
        body = fn[fm.end():endi].strip()
    body = neutralize(body)
    return inner_params, body


def main():
    src = sys.argv[1]
    dst = sys.argv[2]
    text = open(src, encoding='latin-1').read()
    blocks = split_blocks(text)
    out = []
    names = []
    for i, b in enumerate(blocks, 1):
        r = unwrap(b)
        if not r:
            continue
        params, body = r
        name = f'programFunction{i}'
        k = 2
        base = name
        while name in names:
            name = base + str(k)
            k += 1
        names.append(name)
        out.append(f'local function {name}({params})\n{body}\nend')
    if not out:
        print('NO BLOCKS')
        return 2
    open(dst, 'w', encoding='latin-1').write('\n\n'.join(out) + '\n')
    r = subprocess.run([BIN + '/luau-ast', dst], capture_output=True, timeout=110)
    ok = r.returncode == 0 and r.stdout.startswith(b'{"root"')
    print(('OK ' if ok else 'SYNTAX-FAIL ') + dst + f' ({len(out)} functions)')
    if not ok:
        print((r.stderr or r.stdout[:300]).decode('latin-1')[:300])
    return 0 if ok else 1


if __name__ == '__main__':
    sys.exit(main())
