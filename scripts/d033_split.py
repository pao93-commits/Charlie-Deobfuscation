#!/usr/bin/env python3
"""d033_split.py -- split the d033 chunk VM table into top-level entries."""
import sys

src = open('/home/z/my-project/work/d033/chunk_source.luau', encoding='latin-1').read()

# strip 'return setmetatable({' prefix and '},{}):cB(...);' suffix
assert src.startswith('return setmetatable({')
i = len('return setmetatable({')
j = src.rfind('},{}):')
print('table body: [%d:%d] suffix: %r' % (i, j, src[j:j+40]))
body = src[i:j]

# walk entries at depth 1 (inside the table braces)
depth = 0
entries = []   # (key, text)
cur_start = 0
cur_key = ''
n = len(body)
k = 0
in_str = None
long_lvl = 0
while k < n:
    c = body[k]
    if in_str:
        if c == '\\':
            k += 2
            continue
        if c == in_str:
            in_str = None
        k += 1
        continue
    if c in '"\'':
        in_str = c
        k += 1
        continue
    if c == '[' and body[k:k+2] == '[[':
        in_str = 'L'
        k += 2
        continue
    if c == '[' and k+1 < n and body[k+1] == '=':
        # long bracket [==[
        m = 1
        while body[k+m] == '=':
            m += 1
        if body[k+m] == '[':
            lvl = m - 1
            closer = ']' + '=' * lvl + ']'
            e = body.find(closer, k + m + 1)
            k = e + len(closer) if e != -1 else n
            continue
    if c in '({':
        depth += 1
    elif c in ')}':
        depth -= 1
    elif c == ',' and depth == 1:
        entries.append((cur_key, body[cur_start:k]))
        cur_start = k + 1
        cur_key = ''
        k += 1
        continue
    if depth == 1 and cur_key == '' and c not in ' ,':
        # start of key
        e = k
        while e < n and body[e] != '=':
            e += 1
        cur_key = body[k:e].strip()
        k = e
        continue
    k += 1
entries.append((cur_key, body[cur_start:]))

print('entries:', len(entries))
out = []
for key, text in entries:
    out.append((key, text))
    print('%-10s len=%-7d %s' % (key, len(text), text[:70].replace('\n', ' ')))
import json
json.dump([[k, t] for k, t in out], open('/tmp/d033_entries.json', 'w'))
