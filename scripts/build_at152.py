#!/usr/bin/env python3
"""build_at152.py -- assemble the anti-tamper compliance script:
roblox_env.luau + upload/sample.functions.lua.txt (wrapped) + at152_runner.luau
The reconstruction file is used VERBATIM (no edits, only wrapped in a function)."""

ENVP = '/home/z/my-project/scripts/roblox_env.luau'
RECP = '/home/z/my-project/upload/sample.functions.lua.txt'
RUNP = '/home/z/my-project/scripts/at152_runner.luau'
OUT = '/tmp/at152.luau'

env = open(ENVP).read()
rec = open(RECP).read().rstrip()
run = open(RUNP).read()

assert rec.startswith('-- Readable bodies') or rec.startswith('--'), rec[:40]
assert rec.endswith('return m'), rec[-40:]

out = env + '\n' + run.replace('local RECON = ... -- set by the builder: the m table from sample.functions.lua.txt\nlocal m = RECON',
    'local m = (function()\n' + rec + '\nend)()')
first_rec_line = rec.splitlines()[0]
base = None
for i, line in enumerate(out.splitlines(), 1):
    if line == first_rec_line:
        base = i - 1  # wrapper line ('local m = (function()') sits one line above
        break
assert base, "recon first line not found in assembled output"
out = out.replace('AT152_RECON_BASE_DECL', str(base))
open(OUT, 'w').write(out)
print('wrote', OUT, len(out), 'bytes; recon line 1 sits under concat line', base + 1)
