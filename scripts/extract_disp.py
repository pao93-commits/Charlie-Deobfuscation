#!/usr/bin/env python3
"""extract_disp.py -- parse vm_trace.log DISP section into dispatch JSON.
usage: extract_disp.py <key>  -> results/decomp_all/<key>/dispatch.json + work/l2/<key>_dispatch.json
"""
import sys, os, json, re

KEY = sys.argv[1]
log = f'/home/z/my-project/Charlie-Deobfuscation/results/decomp_all/{KEY}/vm_trace.log'
d = open(log, 'r', errors='replace').read()
i = d.find('DISP-BEGIN'); j = d.find('DISP-END')
if i < 0 or j < 0:
    print('NO DISP SECTION'); sys.exit(1)
sec = d[i:j]
call = {'slot': None, 'hdr': None, 'tables': {}, 'buffers': {}}
cur = None
for line in sec.split('\n'):
    if line.startswith('DC> '):
        call['hdr'] = line[4:]
        call['slot'] = call['hdr'].split('|')[0]
    elif line.startswith('DT '):
        parts = line[3:].split(' ')
        cur = 'T' + parts[0]
        call['tables'][cur] = {'meta': ' '.join(parts[1:]), 'entries': {}}
    elif line.startswith('DK '):
        rest = line[3:]
        k, v = rest.split('=', 1)
        call['tables'][cur]['entries'][k] = v
    elif line.startswith('DB '):
        rest = line[3:]
        ai, val = rest.split(' ', 1)
        call['buffers'][ai] = val
    elif line.startswith('DC<'):
        cur = None

def stream_of(tbl, wrap_key='n0'):
    """resolve wrapper tables (single n0 entry pointing at the real stream)"""
    es = tbl['entries']
    if len(es) == 1 and wrap_key in es and es[wrap_key].startswith('t'):
        return None  # wrapper
    return es

out = {'slot': call['slot'], 'hdr': call['hdr'], 'tables': call['tables'], 'buffers': call['buffers']}
# summary of numeric streams (top-level args with >1000 numeric entries)
streams = {}
for tid, t in call['tables'].items():
    es = t['entries']
    nums = {}
    wrapped = False
    for k, v in es.items():
        m = re.match(r'^(T\d+\.)?n(\d+)$', k)
        if m and re.fullmatch(r'-?\d+', v):
            nums[int(m.group(2))] = int(v)
        elif k.endswith('.n0') and v.startswith('t'):
            wrapped = True
    if wrapped and len(nums) == 0:
        # wrapper: resolve target stream by scanning entries with nested prefix
        nested = {}
        for k, v in es.items():
            m = re.match(r'^T\d+\.n0\.n(\d+)$', k)
            if m and re.fullmatch(r'-?\d+', v):
                nested[int(m.group(1))] = int(v)
        if len(nested) > 1000:
            streams[tid + '(wrapped)'] = nested
    elif len(nums) > 1000:
        streams[tid] = nums
out['streams'] = {k: {'n': len(v), 'first': [v[i] for i in sorted(v)[:8]], 'last': [v[i] for i in sorted(v)[-4:]]} for k, v in streams.items()}
full = {'slot': call['slot'], 'hdr': call['hdr'], 'tables': call['tables'], 'buffers': call['buffers']}
os.makedirs('/home/z/my-project/Charlie-Deobfuscation/work/l2', exist_ok=True)
json.dump(full, open(f'/home/z/my-project/Charlie-Deobfuscation/work/l2/{KEY}_dispatch.json', 'w'))
print(f'{KEY}: slot {call["slot"]}, streams:')
for k, v in out['streams'].items():
    print(f'  {k}: n={v["n"]} first={v["first"]} last={v["last"]}')
