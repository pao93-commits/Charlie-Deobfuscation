#!/usr/bin/env python3
# extract_states.py v2 -- extract minified Lua functions from the v15.0 machine
# line via token-depth scanning (function/if/for/while/do/repeat -> end/until).
import sys, re

path = sys.argv[1] if len(sys.argv) > 1 else '/home/z/my-project/Charlie-Deobfuscation/luraph-deob/samples/v15_0/sample_v150_son.lua'
data = open(path, 'rb').read().decode('latin1')
machine = data.split('\n')[2] if len(data.split('\n')) > 2 else data.split('\n')[1]
print('machine line len:', len(machine))

TOKEN = re.compile(r'[A-Za-z_]\w*|\d+\.?\d*|"(?:\\.|[^"\\])*"|\'(?:\\.|[^\'\\])*\'|\[\[|\]\[|\]\]|\.\.\.|\.\.|==|~=|<=|>=|\.\.|[-+*/%^#<>=(){}\[\];:,.]')

def tokens_from(s, i):
    # yield (tok, start, end) starting at i
    pos = i
    while pos < len(s):
        m = TOKEN.match(s, pos)
        if m:
            yield (m.group(0), pos, m.end())
            pos = m.end()
        else:
            yield (s[pos], pos, pos + 1)
            pos += 1

def extract_fn(name):
    m = re.search(re.escape(name) + r'=function\(', machine)
    if not m:
        return None
    start = m.start()
    # find end of param list
    depth = 1
    i = m.end()
    tokiter = tokens_from(machine, i)
    param_end = None
    for tok, a, b in tokiter:
        if tok == '(':
            depth += 1
        elif tok == ')':
            depth -= 1
            if depth == 0:
                param_end = b
                break
    if param_end is None:
        return None
    # body: depth 1 (the function block itself)
    depth = 1
    prev = None
    skip_do = False
    body_start = param_end
    end_pos = None
    for tok, a, b in tokens_from(machine, param_end):
        tl = tok.lower() if tok.isalpha() else tok
        if skip_do:
            if tl == 'do':
                skip_do = False
                prev = tok
                continue
            # a for/while header can end with ) or , before do? no: for x in e do / for i=a,b do
            skip_do = False
        if tok in ('"', "'"):
            # skip string
            q = tok
            j = a + 1
            while j < len(machine):
                if machine[j] == '\\':
                    j += 2
                    continue
                if machine[j] == q:
                    break
                j += 1
            prev = tok
            continue
        if tl == 'function' or tl == 'if' or tl == 'repeat':
            depth += 1
        elif tl == 'for' or tl == 'while':
            depth += 1
            skip_do = True
        elif tl == 'do':
            depth += 1
        elif tl == 'end' or tl == 'until':
            depth -= 1
            if depth == 0:
                end_pos = b
                break
        prev = tok
    if end_pos is None:
        return None
    return machine[start:end_pos]

out = {}
for name in ['F0', 'j0', 'w0', 'cO']:
    body = extract_fn(name)
    if body:
        out[name] = body
        fn = f'/home/z/my-project/Charlie-Deobfuscation/results/trace_v150_son/state_{name}.lua'
        open(fn, 'w', encoding='latin1').write(body)
        print(f'{name}: {len(body)} chars -> {fn}')
    else:
        print(f'{name}: NOT FOUND')
