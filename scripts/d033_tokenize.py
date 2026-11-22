#!/usr/bin/env python3
"""d033_tokenize.py -- token stream + recursive if-statement/if-expression
classifier for the d033 chunk source. Splits the VM table into entries.

Luau if-expressions (`x = if c then a else b`) have no `end`; chained
`else if ...` forms make the classification context-dependent, so each `if`
is classified by scanning forward to its terminator.
"""
import re
import json
import sys

SRC = '/home/z/my-project/work/d033/chunk_source.luau'
src = open(SRC, encoding='latin-1').read()
i0 = len('return setmetatable({')
j0 = src.rfind('},{}):')
body = src[i0:j0]
n = len(body)
word_re = re.compile(r'[A-Za-z_][A-Za-z0-9_]*')

# ---------------------------------------------------------------- token pass
toks = []            # (pos, word)
k = 0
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
    m = word_re.match(body, k)
    if m:
        toks.append((k, m.group(0)))
        k = m.end()
        continue
    if c in ';,':
        toks.append((k, c))
        k += 1
        continue
    k += 1
toks.append((n, 'EOF'))

kind = {}            # token index -> 'expr'|'stmt' for each 'if'


def classify(ti):
    """classify the 'if' at token index ti; returns 'stmt' or 'expr'."""
    # quick prev-char rule: = or return -> expression
    p, w = toks[ti]
    q = p - 1
    while q >= 0 and body[q].isspace():
        q -= 1
    if q >= 0 and body[q] == '=':
        return 'expr'
    s2 = q
    while s2 >= 0 and (body[s2].isalnum() or body[s2] == '_'):
        s2 -= 1
    if body[s2 + 1:q + 1] == 'return':
        return 'expr'

    # general: scan to 'then', then to terminator
    j = ti + 1
    guard = 0
    while toks[j][1] != 'then':
        j += 1
        guard += 1
        if guard > 100000:
            return 'stmt'
    j += 1                       # first token after then
    D = 0
    skip_do = 0
    while True:
        if j >= len(toks):
            return 'stmt'
        pos, tw = toks[j]
        if tw == 'if':
            if j not in kind:
                kind[j] = classify(j)
            if kind[j] == 'stmt':
                D += 1
        elif tw in ('function', 'repeat'):
            D += 1
        elif tw in ('for', 'while'):
            D += 1
            skip_do += 1
        elif tw == 'do':
            if skip_do:
                skip_do -= 1
            else:
                D += 1
        elif tw in ('end', 'until'):
            if D == 0:
                return 'stmt'
            D -= 1
        elif tw == 'elseif':
            if D == 0:
                # part of this if: jump past its then
                while toks[j][1] != 'then':
                    j += 1
        elif tw == 'else':
            if D == 0:
                # expression or statement else-branch: scan for boundary
                j += 1
                while True:
                    if j >= len(toks):
                        sys.stderr.write('EOF in else-scan for if at %d: %r\n' %
                                         (toks[ti][0], body[toks[ti][0]:toks[ti][0] + 120]))
                        return 'stmt'
                    pos2, tw2 = toks[j]
                    if tw2 == 'if':
                        if j not in kind:
                            kind[j] = classify(j)
                        if kind[j] == 'stmt':
                            D += 1
                    elif tw2 in ('function', 'repeat'):
                        D += 1
                    elif tw2 in ('for', 'while'):
                        D += 1
                        skip_do += 1
                    elif tw2 == 'do':
                        if skip_do:
                            skip_do -= 1
                        else:
                            D += 1
                    elif tw2 in ('end', 'until'):
                        if D == 0:
                            return 'stmt'
                        D -= 1
                    elif tw2 in (';', ',') and D == 0:
                        return 'expr'
                    j += 1
        j += 1


for ti, (p, w) in enumerate(toks):
    if w == 'if':
        kind.setdefault(ti, classify(ti))

expr_count = sum(1 for v in kind.values() if v == 'expr')
stmt_count = sum(1 for v in kind.values() if v == 'stmt')
print('classified: expr=%d stmt=%d' % (expr_count, stmt_count))

# ---------------------------------------------------------------- split pass
expr_pos = set(toks[ti][0] for ti, v in kind.items() if v == 'expr')
stmt_pos = set(toks[ti][0] for ti, v in kind.items() if v == 'stmt')

depth = 0
brace = 0
paren = 0
entries = []
tok_start = 0
cur_key = None
skip_do = 0
k = 0
ti = 0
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
        e = body.find('=', k)
        cur_key = body[k:e].strip()
        k = e + 1
        tok_start = k
        continue
    while ti < len(toks) and toks[ti][0] < k:
        ti += 1
    if ti < len(toks) and toks[ti][0] == k:
        p, w = toks[ti]
        if w == 'if':
            if p not in expr_pos:
                depth += 1
        elif w in ('function', 'repeat'):
            depth += 1
        elif w in ('for', 'while'):
            depth += 1
            skip_do += 1
        elif w == 'do':
            if skip_do:
                skip_do -= 1
            else:
                depth += 1
        elif w in ('end', 'until'):
            depth -= 1
        k = p + len(w)
        ti += 1
        continue
    k += 1
entries.append((cur_key, body[tok_start:]))

print('entries:', len(entries), 'final depth:', depth)
dups = {}
for kk, _ in entries:
    dups[kk] = dups.get(kk, 0) + 1
print('dups:', {a: b for a, b in dups.items() if b > 1} or 'none')
sizes = sorted(((len(t), kk) for kk, t in entries), reverse=True)[:20]
for s, kk in sizes:
    print('%-8s %d' % (kk, s))
json.dump(entries, open('/tmp/d033_entries3.json', 'w'))
