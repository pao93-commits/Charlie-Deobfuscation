#!/usr/bin/env python3
"""extract_l2_chunks.py -- pull exact L2 chunk texts out of the session-17
trace harnesses (they embed `local __CHUNK = [====[ ... ]====]`).

Writes results/chunks_<tag>/chunk.luau + a quick structural report.
"""
import os, re, sys

REPO = '/home/z/my-project/Charlie-Deobfuscation'
HARNESS = {
    '5e5dcf': os.path.join(REPO, 'results/decomp_all/v151_5e5dcf/trace_harness.luau'),
    '2153b':  os.path.join(REPO, 'results/decomp_all/v151_2153b/trace_harness.luau'),
}

for tag, path in HARNESS.items():
    if not os.path.exists(path):
        sys.stderr.write(f'skip {tag}: no harness\n')
        continue
    src = open(path, encoding='latin1').read()
    m = re.search(r'local __CHUNK = \[====\[(.*?)\]====\]', src, re.S)
    if not m:
        sys.stderr.write(f'{tag}: no __CHUNK longstring\n')
        continue
    chunk = m.group(1)
    outdir = os.path.join(REPO, f'results/chunks_{tag}')
    os.makedirs(outdir, exist_ok=True)
    out = os.path.join(outdir, 'chunk.luau')
    with open(out, 'w', encoding='latin1') as f:
        f.write(chunk)
    # structural facts
    lines = chunk.count('\n') + 1
    has_instr = ('__INDIRECT' in chunk) or ('__LOG' in chunk) or ('__U8CNT' in chunk)
    banner = 'Luraph Obfuscator' in chunk
    setmeta = 'setmetatable({p=' in chunk
    sys.stderr.write(f'{tag}: len={len(chunk)} lines={lines} banner={banner} '
                     f'setmeta_p={setmeta} instr_markers={has_instr} -> {out}\n')
    # first 200 chars after banner
    i = chunk.find('\n')
    print(f'== {tag} first line after banner: {chunk[i+1:i+161]!r}')
