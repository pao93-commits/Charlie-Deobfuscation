-- debug_localize.lua: trace v3 binding failure
local scriptDir = debug.getinfo(1, "S").source:sub(2):match("(.*[/%\\])") or "./"
package.path = scriptDir .. "?.lua;" .. scriptDir .. "prometheus-src/?.lua;" .. package.path
local Parser = require("prometheus.parser")
local Enums = require("prometheus.enums")
local Unparser = require("prometheus.unparser")
local Compact = require("compact")

local inputPath = arg[1]
local f = io.open(inputPath, "rb")
local src = f:read("*a") f:close()
local ast = Parser:new({LuaVersion = Enums.LuaVersion.Lua51}):parse(src, inputPath)
local stats = ast.body.statements
local ok, err = pcall(function() Compact.compactVM(stats) end)
print("compact:", ok, err)

-- dump every statement, tracking v3 reads/defs
local Kind = require("prometheus.ast").AstKind
local function dumpStats(list, depth)
    for i, st in ipairs(list) do
        local up = Unparser:new({LuaVersion = Enums.LuaVersion.Lua51, PrettyPrint = false})
        local okU, s = pcall(function() return up:unparseStatement(st, 0) end)
        local text = okU and s or ("<unparse failed: " .. tostring(s) .. ">")
        if #text > 150 then text = text:sub(1, 150) .. "..." end
        print(string.rep(" ", depth) .. "[" .. i .. "] " .. text)
    end
end
dumpStats(stats, 0)
