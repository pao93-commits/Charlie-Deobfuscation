-- compactfile.lua: apply the compaction pass to an already-deobfuscated file
-- Usage: luajit compactfile.lua <input.lua> <output.lua> [vm]
local scriptDir = debug.getinfo(1, "S").source:sub(2):match("(.*[/%\\])") or "./"
package.path = scriptDir .. "?.lua;" .. scriptDir .. "prometheus-src/?.lua;" .. package.path
local Parser = require("prometheus.parser")
local Enums = require("prometheus.enums")
local Ast = require("prometheus.ast")
local Compact = require("compact")
local inputPath, outputPath, mode = arg[1], arg[2], arg[3]
local f = io.open(inputPath, "rb")
if not f then error("cannot open " .. inputPath) end
local src = f:read("*a") f:close()
local ast = Parser:new({LuaVersion = Enums.LuaVersion.Lua51}):parse(src, inputPath)
local stats = ast.body.statements
if mode == "pp" then
    -- pretty-print only (the file is already clean source)
elseif mode == "vm" then
    Compact.compactVM(stats)
else
    Compact.compact(stats)
end
local Unparser = require("prometheus.unparser")
local out = Unparser:new({LuaVersion = Enums.LuaVersion.Lua51, PrettyPrint = true}):unparse(ast)
local of = io.open(outputPath, "wb")
of:write(out)
of:close()
print("[compactfile] wrote " .. outputPath)
