-- pretty.lua: reparse deobfuscated Lua and emit a pretty-printed version.
-- usage: lua51 pretty.lua <in> <out>
-- The deob pipeline emits minified output because the AntiTamper guard (when
-- still present) verifies two of its own pcall probes fail on the same source
-- line. deob.lua removes that guard, so after deobfuscation a pretty variant
-- is safe; this script produces it and the caller verifies runtime equality.
local inPath, outPath = ...
if not inPath then
	io.stderr:write("usage: lua51 pretty.lua <in> <out>\n")
	os.exit(1)
end
local scriptPath = debug.getinfo(1, "S").source:sub(2):match("(.*[/%\\])") or "./"
package.path = scriptPath .. "prometheus-src/?.lua;" .. package.path

local Enums = require("prometheus.enums")
local Parser = require("prometheus.parser")
local Unparser = require("prometheus.unparser")

local fh = assert(io.open(inPath, "r"))
local src = fh:read("*a")
fh:close()

local ast
local ok = pcall(function()
	ast = Parser:new({LuaVersion = Enums.LuaVersion.Lua51}):parse(src, inPath)
end)
if not ok then
	ast = Parser:new({LuaVersion = Enums.LuaVersion.LuaU}):parse(src, inPath)
end

local out = Unparser:new({LuaVersion = Enums.LuaVersion.Lua51, PrettyPrint = true}):unparse(ast)
local of = assert(io.open(outPath, "w"))
of:write(out)
of:close()
