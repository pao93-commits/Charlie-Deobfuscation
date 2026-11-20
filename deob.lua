-- prometheus-deob: deobfuscator for the Prometheus Lua obfuscator
-- Usage: luajit deob.lua <input.lua> [output.lua]
local args = {...}
local inFile = args[1]
local outFile = args[2] or (inFile:gsub("%.lua$", "") .. ".deob.lua")
if not inFile then
    io.stderr:write("usage: luajit deob.lua <input.lua> [output.lua]\n")
    os.exit(1)
end

local scriptPath = debug.getinfo(1, "S").source:sub(2):match("(.*[/%\\])") or "./"
package.path = scriptPath .. "?.lua;" .. scriptPath .. "prometheus-src/?.lua;" .. package.path

local fh = io.open(inFile, "r")
if not fh then io.stderr:write("cannot open " .. inFile .. "\n"); os.exit(1) end
local source = fh:read("*a")
fh:close()

local Ast = require("prometheus.ast")
local Parser = require("prometheus.parser")
local Unparser = require("prometheus.unparser")
local Enums = require("prometheus.enums")
local Lib = require("lib")
local S = require("static")
local Cff = require("cff")

local function isFlattened(ast)
    return Cff._findContainer(ast) ~= nil
end

-- parse (Lua51 first, fall back to LuaU)
local ast
local parser51 = Parser:new({LuaVersion = Enums.LuaVersion.Lua51})
local ok, err = pcall(function()
    ast = parser51:parse(source, inFile)
end)
if not ok then
    local parserU = Parser:new({LuaVersion = Enums.LuaVersion.LuaU})
    ast = parserU:parse(source, inFile)
end

local report = {}

table.insert(report, {"unwrap", Lib.unwrapTopFunction(ast)})
table.insert(report, {"fold constants", Lib.foldConstants(ast)})

-- Cff undo (also required before ConstantArray undo for Medium/Strong)
-- the Cff string pool must be resolved first: shapes like creator "n=" keys
-- and global-name holders are pool reads until inlined
pcall(function() Lib.resolveStringPool(ast) end)
local okCff, resCff = pcall(function() return Cff.undo(ast) end)
if not okCff or not resCff then
    -- Cff.undo rewired dispatcher blocks before bailing; restore a pristine
    -- tree so the remaining passes see the original structure
    local p3 = Parser:new({LuaVersion = Enums.LuaVersion.Lua51})
    local fresh
    pcall(function() fresh = p3:parse(source, inFile) end)
    if fresh then
        ast = fresh
        Lib.unwrapTopFunction(ast)
        Lib.foldConstants(ast)
        pcall(function() Lib.resolveStringPool(ast) end)
    end
end
table.insert(report, {"cff devirtualize", okCff and (resCff and "yes" or "no") or ("error: " .. tostring(resCff))})
if okCff and resCff and os.getenv("DEOB_DUMP_CFF") then
    pcall(function()
        local up2 = Unparser:new({LuaVersion = Enums.LuaVersion.Lua51, PrettyPrint = false})
        local f2 = io.open(os.getenv("DEOB_DUMP_CFF"), "wb")
        f2:write(up2:unparse(ast))
        f2:close()
    end)
end
if not okCff then
    Lib.log("cff undo failed: " .. tostring(resCff))
end

pcall(function() Lib.flattenDo(ast.body) end)
-- the layer-undo passes self-gate: their detection only matches layer
-- machinery at TOP LEVEL (pool table + wrapper + rotate loop shapes). Layers
-- hidden inside dispatcher blocks are left untouched, so running them
-- unconditionally is safe for every pipeline order (e.g. Strong applies
-- ConstantArray AFTER Cff: its machinery is top-level even while the
-- dispatcher is still present).
table.insert(report, {"constant array", select(2, pcall(S.undoConstantArray, ast))})
-- inline leftover literal-index const tables (CA pool remainder, VM pools)
-- BEFORE the AntiTamper pass: the tamper closure must not pull the shared
-- pool declaration, and inlined strings make its anchor literal visible.
table.insert(report, {"inline const tables", select(2, pcall(S.inlineConstTables, ast))})
table.insert(report, {"anti-tamper", select(2, pcall(S.undoAntiTamper, ast))})
table.insert(report, {"string encryption", select(2, pcall(S.undoEncryptStrings, ast))})
pcall(function() Lib.foldConstants(ast) end)

-- VM devirtualization
local okVm, resVm = pcall(function()
    local Vm = require("vm")
    return Vm.undo(ast)
end)
table.insert(report, {"vm devirtualize", okVm and (resVm and "yes" or "no") or ("error: " .. tostring(resVm))})
if not okVm then Lib.log("vm undo failed: " .. tostring(resVm)) end

pcall(function() Lib.flattenDo(ast.body) end)
pcall(function() Lib.foldConstants(ast) end)

for _, r in ipairs(report) do
    Lib.log(string.format("  %-22s %s", r[1], tostring(r[2])))
end

-- unparse; if the experimental devirt output fails binding checks, fall back
-- to static-only mode (devirt disabled, static passes still applied)
-- minified output: the AntiTamper guard verifies that two of its own pcall
-- probes fail on the SAME source line, so pretty-printed line wraps break it
local unparser = Unparser:new({LuaVersion = Enums.LuaVersion.Lua51, PrettyPrint = false})
local out
local Bc = require("bindcheck")
local function bindingViolations(tree)
    local errs = Bc.check(tree, nil)
    return #errs
end
if os.getenv("DEOB_BINDCHECK") then
    local errs = Bc.check(ast, tonumber(os.getenv("DEOB_BINDCHECK")) or 10)
    Lib.log("bindcheck: " .. #errs .. " violation(s)")
end
local okU, errU = pcall(function() out = unparser:unparse(ast) end)
if okU and bindingViolations(ast) > 0 then
    if os.getenv("DEOB_KEEP_DEVIRT") then
        Lib.log("  bindcheck violations present but DEOB_KEEP_DEVIRT set - keeping devirt output")
    else
        -- the tree may still be structurally unsound even when unparse succeeded
        okU = false
        errU = "binding violations detected by bindcheck"
    end
end
if not okU and not os.getenv("DEOB_NO_FALLBACK") then
    Lib.log("  devirt output failed binding (" .. tostring(errU) .. ") - retrying static-only")
    -- rebuild from scratch WITHOUT any devirtualization: the devirt path may
    -- have left references the layer passes cannot safely walk
    local ast2
    local p2 = Parser:new({LuaVersion = Enums.LuaVersion.Lua51})
    pcall(function() ast2 = p2:parse(source, inFile) end)
    if ast2 then
        local Lib = require("lib")
        local S = require("static")
        Lib.unwrapTopFunction(ast2)
        Lib.foldConstants(ast2)
        pcall(function() Lib.resolveStringPool(ast2) end)
        pcall(function() Lib.flattenDo(ast2.body) end)
        -- layer passes self-gate on top-level machinery shapes (see main path)
        pcall(S.undoConstantArray, ast2)
        pcall(S.inlineConstTables, ast2)
        pcall(S.undoAntiTamper, ast2)
        pcall(S.undoEncryptStrings, ast2)
        pcall(function() Lib.foldConstants(ast2) end)
        ast = ast2
        okU = pcall(function() out = unparser:unparse(ast) end)
        for _, r in ipairs(report) do
            if r[1] == "cff devirtualize" then r[2] = "static-only fallback" end
            if r[1] == "vm devirtualize" then r[2] = "static-only fallback" end
        end
    end
end
if not okU then
    Lib.log("  unparse needed symbol repair: " .. tostring(errU))
    -- rename any stale (non-fresh) local symbols and declare them at top level
    local Kind = Ast.AstKind
    local Lib2 = Lib
    local stale, counter = {}, 0
    Lib.walk(ast, function(n)
        local sym = n.symbol
        if sym and sym.name and not sym.name:match("^%a+%d+$") then
            stale[sym] = true
        end
    end)
    local decls = {}
    for sym in pairs(stale) do
        counter = counter + 1
        local fresh = Ast.LocalSymbol(sym.name .. "_x" .. counter)
        decls[#decls+1] = fresh
        -- rebind: replace all references by symbol identity
        local function rebind(node)
            if type(node) ~= "table" then return end
            if node.symbol == sym then node.symbol = fresh end
            if node.statements then for _, s2 in ipairs(node.statements) do rebind(s2) end end
            for _, f in ipairs{"lhs", "rhs", "base", "index", "condition", "value",
                "true_value", "false_value", "body"} do
                local c = node[f]
                if type(c) == "table" then
                    if c.kind then rebind(c) else
                        for _, item in ipairs(c) do if type(item) == "table" then rebind(item) end end
                    end
                end
            end
            if node.args then for _, a in ipairs(node.args) do if type(a) == "table" then rebind(a) end end end
            if node.expressions then for _, a in ipairs(node.expressions) do rebind(a) end end
            if node.entries then for _, e2 in ipairs(node.entries) do
                if e2.key then rebind(e2.key) end; rebind(e2.value)
            end end
            if node.elseifs then for _, ei in ipairs(node.elseifs) do
                rebind(ei.condition); rebind(ei.body)
            end end
            if node.elsebody then rebind(node.elsebody) end
        end
        rebind(ast)
    end
    if #decls > 0 then
        table.insert(ast.body.statements, 1, Ast.LocalVariableDeclaration(decls, {}))
    end
    out = unparser:unparse(ast)
end
local of = io.open(outFile, "w")
of:write(out)
of:close()
Lib.log("written " .. outFile)
