#!/usr/bin/env python3
"""Identity probe v2: wrap VM-object function fields, run through the
pipeline's envlog harness (full fake Roblox env) so the Luarmor checks pass
and the SuperFlow bootstrap (proto 2) actually materializes."""
import subprocess, sys, os

ROOT = "/home/z/my-project/work/deo-pipeline/pipeline-source/Deobfuscator/deobf"
sys.path.insert(0, ROOT)
import harness  # noqa: E402

SRC = "/home/z/my-project/work/runs/input-0047/work/input-0047.lua"
OUT = "/home/z/my-project/work/runs/input-0047/wrap_probe2.lua"
LOGF = "/home/z/my-project/work/runs/input-0047/wrap_probe2.log"
LUAU = "/home/z/my-project/work/luau"

data = open(SRC, encoding="utf-8", errors="replace").read()

WRAP_DEF = r"""
local __logn = 0
__WRAP = function(name, f)
	return function(...)
		local n = select('#', ...)
		local a1, a2, a3 = ...
		local t1, t2, t3 = type(a1), type(a2), type(a3)
		local function d(t, v)
			if t == 'number' then return tostring(v) end
			if t == 'string' then return 'str' .. tostring(#v) end
			if t == 'table' then return 'tbl' end
			if t == 'function' then return 'fn' end
			if t == 'userdata' then return 'ud' end
			if v == nil then return 'nil' end
			return t
		end
		__logn += 1
		local interesting = (__logn <= 60)
			or (t1 == 'number' and t2 == 'number' and a3 == nil and a1 < a2 and a1 >= 0 and a2 < 200)
			or (t1 == 'table' and a2 == false)
			or (t1 == 'number' and t2 == 'number' and a3 == nil)
		if interesting then
			print('@@WRAP', __logn, name .. '(' .. d(t1, a1) .. ',' .. d(t2, a2) .. ',' .. d(t3, a3) .. ')#' .. tostring(n))
		end
		return f(...)
	end
end
"""

head_mark = "return({"
i = data.rfind(head_mark)
tail_mark = "end}):A()(...);"
j = data.rfind(tail_mark)
assert 0 < i < j

patched = (
    WRAP_DEF
    + data[:i]
    + "local __R = (function(o, ...) for k,v in pairs(o) do if type(v)=='function' then o[k]=__WRAP(k,v) end end; return o:A(...) end)({"
    + data[i + len("return({"):j]
    + "end});"
    + data[j + len(tail_mark):]
)

hp = "/home/z/my-project/work/runs/input-0047/wrap_probe2_harness.lua"
open(hp, "w", encoding="utf-8", errors="replace").write(
    harness.build_harness(patched, {"max_block": 3000000, "max_stmts": 6000000}))

try:
    proc = subprocess.Popen([LUAU, hp], stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    out, _ = proc.communicate(timeout=1800)
except subprocess.TimeoutExpired as e:
    proc.kill()
    out = e.stdout or b""
lines = [b.decode("utf-8", "replace") for b in out.split(b"\n") if b"@@WRAP" in b]
with open(LOGF, "w") as f:
    f.write("\n".join(lines))
print("captured wrap lines:", len(lines))
for s in lines[:20]:
    print(s)
