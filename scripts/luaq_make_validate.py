#!/usr/bin/env python3
"""Build an instrumented validation copy of restructured.luau:
- each function records its name in a global __fn
- every while-true iteration bumps a global counter and errors past a
  budget, so infinite loops are caught and attributed."""
import re, sys

src = open('work/luaq/restructured.luau').read()
val = open('work/luaq/gen/validate_restructured.luau').read()
stub = ('local game_stub = setmetatable({}, {__index=function(t,k) '
        'return function() return nil end end})\n')

lines = src.split('\n')
out = []
budget = 500000
loop_id = 0
for ln in lines:
    m = re.match(r'(?:local )?function (P_\w+)\(', ln)
    if m:
        out.append(ln)
        out.append(f'    __fn = {m.group(1)!r}')
        continue
    if ln.strip() == 'while true do':
        loop_id += 1
        ind = ln[:len(ln) - len(ln.lstrip())]
        out.append(ln)
        out.append(ind + '    __loop = ' + str(loop_id))
        out.append(ind + '    __steps = (__steps or 0) + 1')
        out.append(ind + f'    if __steps > {budget} then '
                   f'error("SPIN loop " .. (__loop or "?") .. " in " .. '
                   f'(__fn or "?") .. " at state " .. (__st or "?"), 0) end')
        continue
    mst = re.match(r'^(\s*)st = (\d+)\s*$', ln)
    if mst:
        out.append(ln)
        out.append(mst.group(1) + f'    __st = {mst.group(2)}')
        continue
    out.append(ln)
open('/tmp/validate2.luau', 'w').write('\n'.join(out) + '\n' + stub + val)
print('instrumented copy written; loops tagged:', loop_id)
