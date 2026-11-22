#!/usr/bin/env python3
"""l2_offsets_sites.py -- classify every offsets-table (l[6]) access site in the
L2 payload-VM loop op maps: reads (XOR-decrypt vs direct) and writes."""
import json, re, sys

BASE = '/home/z/my-project/Charlie-Deobfuscation'

def node_name(n):
    if n.get('type') == 'AstExprLocal':
        return n['local']['name']
    if n.get('type') == 'AstExprGlobal':
        return n.get('global') or n.get('name')
    return None

def find_offsets_binds(body):
    """locals bound to l[6] (index expr on local l with const 6)."""
    bound = set()
    def walk(n):
        if isinstance(n, dict):
            if n.get('type') == 'AstStatLocal':
                names = [v['name'] for v in n.get('vars', [])]
                vals = n.get('values') or []
                for i, v in enumerate(vals):
                    if v.get('type') == 'AstExprIndexExpr':
                        e, ix = v.get('expr'), v.get('index')
                        if e.get('type') == 'AstExprLocal' and e['local']['name'] in ('l', 'x') \
                           and ix.get('type') == 'AstExprConstantNumber' and ix.get('value') == 6:
                            if i < len(names): bound.add(names[i])
            for kk, vv in n.items():
                if kk in ('location',): continue
                if isinstance(vv, dict): walk(vv)
                elif isinstance(vv, list):
                    for x in vv:
                        if isinstance(x, dict): walk(x)
        elif isinstance(n, list):
            for x in n:
                if isinstance(x, dict): walk(x)
    walk(body)
    return bound

def analyze(body):
    """return list of events: ('read', var, xored, ctx) / ('write', var, valkind)."""
    offs = find_offsets_binds(body)
    evs = []
    def is_xored(n):
        # n is an index expr whose value feeds something; check if inside y(..., KEY)
        return None  # handled by parent scan
    def walk(n, in_xor=None):
        if isinstance(n, dict):
            t = n.get('type')
            if t == 'AstExprIndexExpr':
                e, ix = n.get('expr'), n.get('index')
                if e.get('type') == 'AstExprLocal' and e['local']['name'] in offs:
                    evs.append(('idx', e['local']['name'], in_xor or False,
                                n.get('location', '')))
            if t == 'AstExprCall':
                f = n.get('func')
                fname = node_name(f) if f else None
                args = n.get('args') or []
                wrapped = fname == 'y'
                for a in args:
                    walk(a, in_xor=(True if wrapped else in_xor))
                return
            for kk, vv in n.items():
                if kk in ('location',): continue
                if isinstance(vv, dict): walk(vv, in_xor)
                elif isinstance(vv, list):
                    for x in vv:
                        if isinstance(x, dict): walk(x, in_xor)
        elif isinstance(n, list):
            for x in n:
                if isinstance(x, dict): walk(x, in_xor)
    walk(body)
    return evs, offs

def main():
    for loop in range(4):
        try:
            mp = json.load(open(f'{BASE}/work/l2/v151_2153b_loop{loop}_ops.json'))
        except FileNotFoundError:
            continue
        nodes = mp.get('nodes', {})
        for opstr, body in sorted(nodes.items(), key=lambda kv: int(kv[0])):
            evs, offs = analyze(body)
            if not evs and not offs:
                continue
            # classify writes: assignments whose var target is in offs
            writes = []
            def walkw(n):
                if isinstance(n, dict):
                    if n.get('type') in ('AstStatAssign', 'AstStatLocal'):
                        tgts = n.get('vars') or []
                        vals = n.get('values') or []
                        if n.get('type') == 'AstStatLocal':
                            names = [v['name'] for v in tgts]
                            for i, v in enumerate(vals):
                                if v.get('type') == 'AstExprIndexExpr':
                                    e = v.get('expr')
                                    if e.get('type') == 'AstExprLocal' and e['local']['name'] in offs:
                                        vi = names[i] if i < len(names) else '?'
                                        writes.append((vi, 'idxwrite', json.dumps(v.get('index'))[:60]))
                        else:
                            for v in tgts:
                                if v.get('type') == 'AstExprIndexExpr':
                                    e = v.get('expr')
                                    if e.get('type') == 'AstExprLocal' and e['local']['name'] in offs:
                                        writes.append(('?', 'idxwrite', json.dumps(v.get('index'))[:60]))
                    for kk, vv in n.items():
                        if kk in ('location',): continue
                        if isinstance(vv, dict): walkw(vv)
                        elif isinstance(vv, list):
                            for x in vv:
                                if isinstance(x, dict): walkw(x)
                elif isinstance(n, list):
                    for x in n:
                        if isinstance(x, dict): walkw(x)
            walkw(body)
            reads = [ev for ev in evs if ev[0] == 'idx']
            xor_reads = [ev for ev in reads if ev[2]]
            plain_reads = [ev for ev in reads if not ev[2]]
            print(f'L{loop} op{opstr}: offsvars={sorted(offs)} xorreads={len(xor_reads)} plainreads={len(plain_reads)} idxwrites={len(writes)}')
            for ev in xor_reads[:4]: print(f'    xorread var={ev[1]} @ {ev[3]}')
            for ev in plain_reads[:4]: print(f'    plainread var={ev[1]} @ {ev[3]}')
            for wv in writes[:4]: print(f'    write {wv[1]} {wv[2]}')

if __name__ == '__main__':
    main()
