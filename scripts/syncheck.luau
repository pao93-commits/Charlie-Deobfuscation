-- syncheck.luau -- strict syntax check without running the target.
-- Usage: bin/luau scripts/syncheck.luau <target.luau>
-- Compiles the target via loadstring (no execution) and reports.
local path = _G.arg and _G.arg[1] or nil
if not path then
	print("SYNCHK-FAIL no path")
	return
end
local f = io.open(path, "r")
if not f then
	print("SYNCHK-FAIL cannot open " .. path)
	return
end
local src = f:read("*a")
f:close()
local fn, err = loadstring(src, "@" .. path)
if fn then
	print("SYNCHK-OK")
else
	print("SYNCHK-FAIL " .. tostring(err))
end
