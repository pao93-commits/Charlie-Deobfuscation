-- debug_fnproxy.lua: run the exact compactVM pipeline on main's body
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

local mainDecl = stats[1]
local bodyStats = mainDecl.body.statements
local function show(list, label)
    print("== " .. label)
    local up = Unparser:new({LuaVersion = Enums.LuaVersion.Lua51, PrettyPrint = false})
    for i = 1, math.min(10, #list) do
        local okU, s = pcall(function() return up:unparseStatement(list[i], 0) end)
        local text = okU and s or ("<fail:" .. tostring(s) .. ">")
        if #text > 110 then text = text:sub(1, 110) .. "..." end
        print("  [" .. i .. "] " .. text)
    end
end
show(bodyStats, "raw body (first 10)")
Compact.compactVM(bodyStats)
show(bodyStats, "after compactVM (first 10)")
