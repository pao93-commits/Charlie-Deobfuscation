#!/usr/bin/env python3
"""extract_v152_states.py -- extract the top-level state-table fields from a
Luraph v15.2 sample into per-state files for algorithm reconstruction.

The sample tail is `return setmetatable({FIELD,FIELD,...},{}):ENTRY(...)`.
We scan the table constructor body, split top-level comma-separated fields,
and write each to states/<name>.lua (function bodies stay raw).
"""
import re
import sys
import os

path = sys.argv[1]
outdir = sys.argv[2]
src = open(path, 'rb').read().decode('latin1')

# locate the constructor: first '{' after 'setmetatable('
mstart = src.index('setmetatable(') + len('setmetatable(')
assert src[mstart] == '{'
# find the matching close brace of the table constructor (brace counting,
# string-aware: skip '...' and [=[...]=] content)
i = mstart + 1
depth = 1
n = len(src)
while i < n and depth > 0:
    c = src[i]
    if c == '"':
        i += 1
        while i < n:
            if src[i] == '\\':
                i += 2
                continue
            if src[i] == '"':
                break
            i += 1
        i += 1
        continue
    if c == "'" or c == '[':
        # bracket string?
        bm = re.match(r'\[(=*)\[', src[i:])
        if bm:
            eq = bm.group(1)
            close = ']' + eq + ']'
            j = src.index(close, i + len(bm.group(0)))
            i = j + len(close)
            continue
        if c == "'":
            i += 1
            while i < n:
                if src[i] == '\\':
                    i += 2
                    continue
                if src[i] == "'":
                    break
                i += 1
            i += 1
            continue
    if c == '{':
        depth += 1
    elif c == '}':
        depth -= 1
        if depth == 0:
            break
    i += 1
end = i
body = src[mstart + 1:end]
print(f"table body: {len(body)} chars")

# split top-level commas (same string-aware scan)
fields = []
depth = 0
start = 0
i = 0
n = len(body)
while i < n:
    c = body[i]
    if c == '"':
        i += 1
        while i < n:
            if body[i] == '\\':
                i += 2
                continue
            if body[i] == '"':
                break
            i += 1
        i += 1
        continue
    if c == '[':
        bm = re.match(r'\[(=*)\[', body[i:])
        if bm:
            close = ']' + bm.group(1) + ']'
            j = body.index(close, i + len(bm.group(0)))
            i = j + len(close)
            continue
    if c == "'":
        i += 1
        while i < n:
            if body[i] == '\\':
                i += 2
                continue
            if body[i] == "'":
                break
            i += 1
        i += 1
        continue
    if c == '{':
        depth += 1
    elif c == '}':
        depth -= 1
    elif c == ',' and depth == 0:
        fields.append(body[start:i])
        start = i + 1
    i += 1
fields.append(body[start:])

os.makedirs(outdir, exist_ok=True)
print(f"{len(fields)} top-level fields")
idx = 0
for f in fields:
    f = f.strip()
    if not f:
        continue
    nm = None
    fm = re.match(r'^([A-Za-z_]\w*)\s*=', f)
    km = re.match(r'^\[(\d+)\]\s*=', f)
    if fm:
        nm = fm.group(1)
    elif km:
        nm = 'slot_' + km.group(1)
    else:
        nm = f'anon_{idx}'
    kind = 'fn' if '=function(' in f[:40] else ('tbl' if f.startswith(('rs=', 'ns=', 'H=', 'AT=', 'u=', 'vs=')) or '=buffer.create' in f[:40] or '={' in f[:60] else 'val')
    fn = os.path.join(outdir, f'{idx:03d}_{nm}_{kind}.lua')
    with open(fn, 'w', encoding='latin1') as fh:
        fh.write(f)
    idx += 1
    print(f"  {idx-1:3d} {nm:12s} {kind:4s} {len(f):8d} chars -> {fn}")
