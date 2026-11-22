-- compactfile.lua: apply the compaction pass to an already-deobfuscated file
-- Usage: luajit compactfile.lua <input.lua> <output.lua> [vm|pp|rename]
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
    -- pretty-print only (the file is already clean source); still apply the
    -- readability rename
    pcall(function()
        require("renamer").renameFile(ast)
    end)
elseif mode == "vm" then
    Compact.compactVM(stats)
    pcall(function()
        require("renamer").renameFile(ast)
    end)
elseif mode == "rename" then
    -- scope-aware readability rename only
    require("renamer").renameFile(ast)
else
    Compact.compact(stats)
    -- scope-aware readability rename on every compaction pipeline
    local okR, errR = true, nil
    if not os.getenv("DEOB_NO_RENAME") then
        okR, errR = pcall(function()
            require("renamer").renameFile(ast)
        end)
    end
    if not okR then
        io.stderr:write("[renamer] failed: " .. tostring(errR) .. "\n")
    end
end
local Unparser = require("prometheus.unparser")
local out = Unparser:new({LuaVersion = Enums.LuaVersion.Lua51, PrettyPrint = true,
    semicolons = false}):unparse(ast)
local of = io.open(outputPath, "wb")
of:write(out)
of:close()
print("[compactfile] wrote " .. outputPath)
