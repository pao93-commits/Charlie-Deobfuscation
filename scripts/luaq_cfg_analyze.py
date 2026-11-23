#!/usr/bin/env python3
"""Analyze the goto structure of the lifted IR: classify every jump edge
so the structurer can be designed against real data."""
import json, pathlib, re
from collections import Counter, defaultdict

ROOT = pathlib.Path(__file__).resolve().parent.parent
D = ROOT / 'work' / 'luaq' / 'dump'
ir = json.load(open(D / 'lifted_ir.json'))

stats = Counter()
per_proto = {}
edge_kinds = Counter()
for pr in ir:
    ins = sorted(pr['ins'], key=lambda x: x['pc'])
    pcs = {i['pc'] for i in ins}
    maxpc = max(pcs) if pcs else 0
    edges = []
    for idx, i in enumerate(ins):
        for s in i['stmts']:
            m = re.search(r'goto L(\d+)', s)
            if not m:
                continue
            t = int(m.group(1))
            cond = any(x.startswith('if ') and x.endswith(' then')
                       for x in i['stmts'][:i['stmts'].index(s)]) \
                or bool(re.match(r'^if .* then$', s)) \
                or ('if ' in s and s.rstrip().endswith('end'))
            prev = ins[idx - 1]['pc'] if idx else 0
            nxt = ins[idx + 1]['pc'] if idx + 1 < len(ins) else None
            # classify
            if t not in pcs:
                kind = 'bad-target'
            elif t <= i['pc']:
                kind = 'back-edge'
            elif i['pc'] + 1 == t:
                kind = 'to-next'
            else:
                kind = 'forward'
            # conditional? (if ... then goto ... end same stmt)
            if re.match(r'^if .* then\s*$', s) or re.match(r'^if .* goto ', s):
                kind += '-cond'
            else:
                kind += '-uncond'
            edges.append((i['pc'], t, kind))
            edge_kinds[kind] += 1
    per_proto[pr['name']] = edges
    stats['gotos'] += len(edges)
    stats['protos'] += 1

print('edge kinds:', dict(edge_kinds))
print('total gotos:', stats['gotos'], 'protos:', stats['protos'])
# how many back-edge sources (loop heads) per proto
loopheads = Counter()
for name, edges in per_proto.items():
    heads = {t for _, t, k in edges if k.startswith('back-edge')}
    loopheads[len(heads)] += 1
print('loop heads per proto histogram:', dict(loopheads))
# irreducible risk: forward-uncond edges that are NOT chains (target starts with code, not goto)
irr = 0
for pr in ir:
    ins = sorted(pr['ins'], key=lambda x: x['pc'])
    bypc = {i['pc']: i for i in ins}
    for s_pc, t, k in per_proto.get(pr['name'], []):
        if k == 'forward-uncond':
            # does the target block start with a goto (chain) or is it code?
            ti = bypc.get(t)
            if ti is None or not any(x.startswith('goto ') for x in ti['stmts'][:1]):
                irr += 1
print('forward-uncond edges landing on real code:', irr)
