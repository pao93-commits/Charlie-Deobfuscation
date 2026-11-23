#!/usr/bin/env python3
"""parse_vmdump.py -- parse the runner's VMCALL/VMRET/VMDUMP rows into
per-proto stream files for the offline simulator.

Usage: parse_vmdump.py [ftrace-log]
Output: work/l2/99ba87_protos.json  {calls: [...], factories: [...]}"""
import json, re, sys

LOG = sys.argv[1] if len(sys.argv) > 1 else \
    '/home/z/my-project/Charlie-Deobfuscation/work/l2/99ba87_vmdump.log'
OUT = '/home/z/my-project/Charlie-Deobfuscation/work/l2/99ba87_protos.json'

calls = []
factories = []
with open(LOG, 'rb') as fh:
    for raw in fh:
        line = raw.decode('latin1').lstrip('\x00').rstrip('\n')
        if line.startswith('VMCALL n='):
            m = re.match(r'VMCALL n=(\d+) args=(.*)$', line)
            calls.append({'calln': len(calls) + 1, 'n': int(m.group(1)),
                          'args': m.group(2).split(' | '), 'streams': {}})
        elif line.startswith('VMRET c'):
            m = re.match(r'VMRET c(\d+) addr=(.*)$', line)
            if calls:
                calls[int(m.group(1)) - 1]['ret_addr'] = m.group(2).strip()
        elif line.startswith('VMDUMP c'):
            m = re.match(r'VMDUMP c(\d+) a(\d+) (WRAP|TBL|REF|BUF) (.*)$', line)
            if not m:
                continue
            calln, ai, kind, rest = (int(m.group(1)), int(m.group(2)),
                                     m.group(3), m.group(4))
            if not calls or calln != calls[-1]['calln']:
                continue
            st = calls[calln - 1]['streams'].setdefault(f'a{ai}', {})
            if kind == 'WRAP':
                mm = re.match(r'ref=(\S+) nkeys=(\d+)$', rest)
                st['wrap_ref'] = mm.group(1)
                st['wrap_nkeys'] = int(mm.group(2))
            elif kind == 'TBL':
                mm = re.match(r'len=(\d+) nkeys=(\d+) vals=(.*)$', rest)
                st['kind'] = 'TBL'
                st['len'] = int(mm.group(1))
                st['vals'] = mm.group(3).split(',')
            elif kind == 'REF':
                mm = re.match(r'len=(\d+) vals=(.*)$', rest)
                if mm:
                    st['kind'] = 'WRAP'
                    st['ref_len'] = int(mm.group(1))
                    st['ref_vals'] = mm.group(2).split(',')
            elif kind == 'BUF':
                mm = re.match(r'len=(\d+) id=(\S+) head=([0-9a-f]*)$', rest)
                st['kind'] = 'BUF'
                st['len'] = int(mm.group(1))
                st['id'] = mm.group(2)
                st['head'] = mm.group(3)
        elif line.startswith('FC '):
            m = re.match(r'FC dec\[(.*?)\]\[(\d+)\] n=(\d+) factory=(\S+)$', line)
            if m:
                factories.append({'ref': m.group(1), 'idx': int(m.group(2)),
                                  'nargs': int(m.group(3)),
                                  'factory_addr': m.group(4)})

for f in factories:
    f['calln'] = next((c['calln'] for c in calls
                       if c.get('ret_addr') == f['factory_addr']), None)

json.dump({'calls': calls, 'factories': factories}, open(OUT, 'w'))
print('calls:', len(calls), 'factories:', len(factories))
for c in calls:
    a = c['args']
    print(f"call {c['calln']}: c={a[2]} s={a[3]} f={a[7]} "
          f"ret={str(c.get('ret_addr', '?'))[-6:]} "
          f"streams={len(c['streams'])}")
print('factory->calln:', [(f['idx'], f['calln']) for f in factories])
