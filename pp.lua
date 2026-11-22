local scriptPath = debug.getinfo(1, "S").source:sub(2):match("(.*[/%\\])") or "./"
package.path = scriptPath .. "prometheus-src/?.lua;" .. package.path
local Parser = require("prometheus.parser")
local Unparser = require("prometheus.unparser")
local Enums = require("prometheus.enums")
local f = io.open(arg[1], "r") local src = f:read("*a") f:close()
local ast = Parser:new({LuaVersion = Enums.LuaVersion.Lua51}):parse(src, arg[1])
local out = Unparser:new({LuaVersion = Enums.LuaVersion.Lua51, PrettyPrint = true}):unparse(ast)
local of = io.open(arg[2], "wb") of:write(out) of:close()
