#!/usr/bin/env python3
# extract_all_states.py -- extract every named function from the v15.0 machine
# table, score each by bit-op slot call density inside while/repeat loops.
import sys, re

path = sys.argv[1] if len(sys.argv) > 1 else '/home/z/my-project/Charlie-Deobfuscation/luraph-deob/samples/v15_0/sample_v150_son.lua'
data = open(path, 'rb').read().decode('latin1')
machine = data.split('\n')[2]

TOKEN = re.compile(r'[A-Za-z_]\w*|\d+\.?\d*|"(?:\\.|[^"\\])*"|\'(?:\\.|[^\'\\])*\'|\.\.\.|==|~=|<=|>=|\.\.|[-+*/%^#<>=(){}\[\];:,.]')

def extract_fn(name):
    m = re.search(re.escape(name) + r'=function\(', machine)
    if not m:
        return None
    start = m.start()
    depth = 1
    i = m.end()
    pos = i
    param_end = None
    while pos < len(machine):
        mm = TOKEN.match(machine, pos)
        tok = mm.group(0) if mm else machine[pos]
        pos = mm.end() if mm else pos + 1
        if tok == '(':
            depth += 1
        elif tok == ')':
            depth -= 1
            if depth == 0:
                param_end = pos
                break
    if param_end is None:
        return None
    depth = 1
    skip_do = False
    pos = param_end
    while pos < len(machine):
        mm = TOKEN.match(machine, pos)
        tok = mm.group(0) if mm else machine[pos]
        nxt = mm.end() if mm else pos + 1
        if tok in ('"', "'"):
            q = tok
            j = nxt
            while j < len(machine):
                if machine[j] == '\\':
                    j += 2
                    continue
                if machine[j] == q:
                    break
                j += 1
            pos = j + 1
            continue
        tl = tok.lower() if tok.isalpha() else tok
        if skip_do:
            if tl == 'do':
                skip_do = False
            pos = nxt
            continue
        if tl in ('function', 'if', 'repeat'):
            depth += 1
        elif tl in ('for', 'while'):
            depth += 1
            skip_do = True
        elif tl == 'do':
            depth += 1
        elif tl in ('end', 'until'):
            depth -= 1
            if depth == 0:
                return machine[start:nxt]
        pos = nxt
    return None

names = re.findall(r'([A-Za-z]\w*)=function\(', machine)
print('functions:', len(names))
out_dir = '/home/z/my-project/Charlie-Deobfuscation/results/trace_v150_son/states'
import os
os.makedirs(out_dir, exist_ok=True)
results = []
for name in set(names):
    body = extract_fn(name)
    if not body:
        continue
    open(os.path.join(out_dir, f'fn_{name}.lua'), 'w', encoding='latin1').write(body)
    # score: count bit-op slot calls v[N]( inside while/repeat bodies
    slots = re.findall(r'v\[(\d+)\]\(', body)
    whiles = len(re.findall(r'while', body))
    fors = len(re.findall(r'for ', body))
    results.append((name, len(body), len(slots), whiles, fors))
results.sort(key=lambda r: -r[2])
print('top by slot-call count:')
for r in results[:25]:
    print(f'  {r[0]}: len={r[1]} slotCalls={r[2]} whiles={r[3]} fors={r[4]}')
