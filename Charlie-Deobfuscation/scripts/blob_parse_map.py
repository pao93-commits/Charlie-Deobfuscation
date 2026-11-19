#!/usr/bin/env python3
"""blob_parse_map.py -- correlate each readu8 on the code blob with the state
sequence around it, producing a per-position state map for format analysis.
usage: blob_parse_map.py <workdir>"""
import sys, os, json
from collections import Counter

wd = sys.argv[1]
log = os.path.join(wd, 'vm_trace.log')
lines = open(log, 'r', encoding='latin1').read().split('\n')

in_dump = False
events = []  # ('call', name, args) / ('ret', name, args) / ('read', pos, val)
i = 0
n = len(lines)
while i < n:
    l = lines[i]
    if l == 'DUMP-BEGIN': break
    if l.startswith('>'):
        parts = l[1:].split('|')
        name = parts[0]
        if name == '72' and len(parts) >= 3:
            bufid = parts[1]
            val = None
            if i + 1 < n and lines[i+1].startswith('<72|'):
                v = lines[i+1][1:].split('|')[1]
                val = int(v) if v.isdigit() else None
                i += 1
            if 'buf(64683)' in bufid:
                events.append(('read', int(parts[2]), val))
            else:
                events.append(('extread', bufid, parts[2]))
        else:
            events.append(('call', name, parts[1:]))
    elif l.startswith('<'):
        parts = l[1:].split('|')
        events.append(('ret', parts[0], parts[1:]))
    i += 1

print('events:', len(events))
# For each read, find the enclosing dispatcher-call chain: the named dispatcher
# (alpha name) that was called most recently before the read (its state args).
# Produce: pos -> (dispatcher, first-arg-state)
posmap = []
last_alpha = None
last_alpha_state = None
for ev in events:
    if ev[0] == 'call':
        name = ev[1]
        if name.isalpha():
            last_alpha = name
            last_alpha_state = ev[2][1] if len(ev[2]) > 1 else None
    elif ev[0] == 'read':
        posmap.append((ev[1], ev[2], last_alpha, last_alpha_state))

print('reads mapped:', len(posmap))
with open(os.path.join(wd, 'parse_map.tsv'), 'w') as f:
    for p, v, d, s in posmap:
        f.write(f'{p}\t{v}\t{d}\t{s}\n')

# summarize: contiguous runs of same (dispatcher,state)
runs = []
cur = None
start = 0
for idx, (p, v, d, s) in enumerate(posmap):
    key = (d, s)
    if key != cur:
        if cur is not None:
            runs.append((start, idx - 1, cur))
        cur = key
        start = idx
runs.append((start, len(posmap) - 1, cur))
print('runs:', len(runs))
print('first 40 runs (startPos..endPos count (disp,state)):')
for s0, e0, k in runs[:40]:
    p0 = posmap[s0][0]; p1 = posmap[e0][0]
    print(f'  pos {p0}..{p1} n={e0-s0+1} {k}')
