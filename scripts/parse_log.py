#!/usr/bin/env python3
"""parse_log.py -- interleave blob reads, table writes and state calls from
vm_trace.log into a linear parse log (the parser's execution, annotated).
usage: parse_log.py <workdir> <out>"""
import sys, os

wd, outp = sys.argv[1], sys.argv[2]
log = os.path.join(wd, 'vm_trace.log')
lines = open(log, 'r', encoding='latin1').read().split('\n')

events = []
i, n = 0, len(lines)
while i < n:
    l = lines[i]
    if l == 'DUMP-BEGIN':
        break
    if l.startswith('>'):
        parts = l[1:].split('|')
        name = parts[0]
        if name == '72':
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
        elif name == '51':
            # readu32(buf,pos) -> value
            val = None
            if i + 1 < n and lines[i+1].startswith('<51|'):
                v = lines[i+1][1:].split('|')[1]
                val = int(v) if v.isdigit() else None
                i += 1
            events.append(('r32', parts[1], parts[2], val))
        elif name == '120':
            events.append(('w32', parts[1], parts[2], parts[3] if len(parts) > 3 else ''))
        elif name == '84':
            events.append(('w8', parts[1], parts[2], parts[3] if len(parts) > 3 else ''))
        elif name == '31':
            events.append(('create', parts[1]))
        else:
            events.append(('call', name, '|'.join(parts[1:])[:120]))
    i += 1

# add table writes from WLOG (in order) - we lost the exact interleaving, but
# WLOG order == write order; merge by counting reads between writes is not
# possible offline, so just dump writes separately in order.
with open(outp, 'w') as f:
    for ev in events:
        if ev[0] == 'read':
            f.write(f'READ  {ev[1]:6d} = {ev[2]}\n')
        elif ev[0] == 'r32':
            f.write(f'R32   {ev[1]} @{ev[2]} = {ev[3]}\n')
        elif ev[0] == 'w32':
            f.write(f'W32   {ev[1]} @{ev[2]} = {ev[3]}\n')
        elif ev[0] == 'w8':
            f.write(f'W8    {ev[1]} @{ev[2]} = {ev[3]}\n')
        elif ev[0] == 'create':
            f.write(f'CREATE table {ev[1]}\n')
        else:
            f.write(f'CALL  {ev[1]} ({ev[2]})\n')
print('events:', len(events), '->', outp)
