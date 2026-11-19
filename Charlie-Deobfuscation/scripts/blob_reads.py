#!/usr/bin/env python3
"""blob_reads.py -- extract the execute-phase readu8 sequence from vm_trace.log.
usage: blob_reads.py <workdir> <bufid_prefix>
Writes reads.tsv (pos, val) and prints a reading-pattern summary."""
import sys, os, json

wd = sys.argv[1]
prefix = sys.argv[2] if len(sys.argv) > 2 else None  # e.g. 't1978' to pin the code buffer id
log = os.path.join(wd, 'vm_trace.log')

lines = open(log, 'r', encoding='latin1').read().split('\n')
# execute phase starts after DUMP section... actually reads happen before dump too.
# readu8 calls: '>72|<buf>|<pos>' then '<72|<val>'
reads = []
i = 0
n = len(lines)
in_dump = False
while i < n:
    l = lines[i]
    if l == 'DUMP-BEGIN': in_dump = True
    if in_dump: i += 1; continue
    if l.startswith('>72|'):
        parts = l[1:].split('|')
        bufid = parts[1]; pos = int(parts[2]) if parts[2].isdigit() else None
        val = None
        if i + 1 < n and lines[i+1].startswith('<72|'):
            v = lines[i+1][1:].split('|')[1]
            val = int(v) if v.isdigit() else None
        reads.append((bufid, pos, val))
        i += 2
        continue
    i += 1

from collections import Counter
print('total readu8 calls:', len(reads))
c = Counter(b for b, _, _ in reads)
print('per-buffer:', c.most_common(8))
# choose the most-read buffer as the code buffer
if prefix is None:
    main = c.most_common(1)[0][0]
else:
    main = next(b for b in c if b.startswith(prefix))
sel = [(p, v) for b, p, v in reads if b == main and p is not None]
print(f'main buffer: {main}, reads: {len(sel)}')
with open(os.path.join(wd, 'reads.tsv'), 'w') as f:
    for p, v in sel: f.write(f'{p}\t{v}\n')
# coverage: distinct positions read
poss = [p for p, _ in sel]
print('distinct positions:', len(set(poss)), 'min', min(poss), 'max', max(poss))
# first 60 reads
print('first 60 reads:', sel[:60])
# find where sequential reading breaks
gaps = []
for a, b in zip(poss, poss[1:]):
    if b != a + 1 and b != a + 2:
        gaps.append((a, b))
print('first 20 gaps:', gaps[:20])
