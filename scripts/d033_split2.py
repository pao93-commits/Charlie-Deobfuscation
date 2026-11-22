#!/usr/bin/env python3
"""d033_split2.py -- split the d033 chunk VM table into top-level entries with
a Lua-block-aware tokenizer (function/if/for/while/do/repeat depth tracking)."""
import json
import re
import sys

SRC = '/home/z/my-project/work/d033/chunk_source.luau'
src = open(SRC, encoding='latin-1').read()

i = len('return setmetatable({')
j = src.rfind('},{}):')
body = src[i:j]

# mask strings and long brackets (record them to skip)
n = len(body)
k = 0
depth = 0          # block depth from function/if/for/while/do/repeat
brace = 0          # {} depth
paren = 0          # () depth
entries = []
tok_start = 0
cur_key = None
skip_do = 0

OPEN = {'function', 'if', 'repeat'}
word_re = re.compile(r'[A-Za-z_][A-Za-z0-9_]*')

while k < n:
    c = body[k]
    if c in '"\'':
        e = k + 1
        while e < n:
            if body[e] == '\\':
                e += 2
                continue
            if body[e] == c:
                break
            e += 1
        k = e + 1
        continue
    if c == '[' and k + 1 < n and body[k + 1] == '=':
        m = 1
        while body[k + m] == '=':
            m += 1
        if body[k + m] == '[':
            closer = ']' + '=' * (m - 1) + ']'
            e = body.find(closer, k + m + 1)
            k = (e + len(closer)) if e != -1 else n
            continue
    if c == '{':
        brace += 1
        k += 1
        continue
    if c == '}':
        brace -= 1
        k += 1
        continue
    if c == '(':
        paren += 1
        k += 1
        continue
    if c == ')':
        paren -= 1
        k += 1
        continue
    if c == ',' and brace == 1 and paren == 0 and depth == 0:
        entries.append((cur_key, body[tok_start:k]))
        k += 1
        tok_start = k
        cur_key = None
        continue
    if cur_key is None and brace == 1 and not c.isspace() and c != ',':
        # read the key up to '='
        e = body.find('=', k)
        cur_key = body[k:e].strip()
        k = e + 1
        tok_start = k
        # if key is [NN] numeric, the '[' bracket isn't counted - fine
        continue
    m = word_re.match(body, k)
    if m:
        w = m.group(0)
        if w == 'if':
            # if-EXPRESSION has no end: preceded by = ( { , or 'return'/'or'/'and'
            p = k - 1
            while p >= 0 and body[p].isspace():
                p -= 1
            prev_word = ''
            if p >= 0 and (body[p].isalpha() or body[p] == '_'):
                m2 = word_re.match(body, 0)
                s2 = p
                while s2 >= 0 and (body[s2].isalnum() or body[s2] == '_'):
                    s2 -= 1
                prev_word = body[s2 + 1:p + 1]
            if prev_word in ('return', 'and', 'or', 'then', 'else') or \
               (p >= 0 and body[p] in '=(,{'):
                pass                       # expression: no block
            else:
                depth += 1
        elif w in OPEN:
            depth += 1
        elif w == 'do':
            if skip_do:
                skip_do -= 1
            else:
                depth += 1
        elif w == 'end':
            depth -= 1
        elif w == 'until':
            depth -= 1
        elif w in ('for', 'while'):
            depth += 1
            skip_do += 1
        k = m.end()
        continue
    k += 1
entries.append((cur_key, body[tok_start:]))

print('entries:', len(entries))
groups = {}
for key, text in entries:
    groups.setdefault(key, 0)
    groups[key] += 1
dup = {kk: vv for kk, vv in groups.items() if vv > 1}
print('duplicate keys (bad split):', dup if dup else 'none')
sizes = sorted(((len(t), kk) for kk, t in entries), reverse=True)[:15]
for s, kk in sizes:
    print('biggest: %-8s %d' % (kk, s))
json.dump(entries, open('/tmp/d033_entries2.json', 'w'))
for kk, t in entries[:12]:
    print('%-8s %6d %s' % (kk, len(t), t[:80].replace('\n', ' ')))
