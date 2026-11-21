-- cffmain.lua: CLI driver for the true CFF decompiler.
-- Usage: lua51 cffmain.lua <input.lua> <output.lua>
-- Pipeline: parse -> unwrap wrapper -> resolve string pools -> recover block
-- graph (cffdec) -> rebuild structured control flow (cffstruct/cffmat).

local scriptDir = debug.getinfo(1, "S").source:sub(2):match("(.*[/%\\])") or "./"
package.path = scriptDir .. "?.lua;" .. scriptDir .. "vm/?.lua;" ..
        scriptDir .. "prometheus-src/?.lua;" .. package.path

local inputPath, outputPath = arg[1], arg[2]
if not inputPath or not outputPath then
    print("usage: lua51 cffmain.lua <input.lua> <output.lua>")
    os.exit(1)
end

local f = io.open(inputPath, "rb")
if not f then error("cannot open " .. inputPath) end
local source = f:read("*a")
f:close()

local Parser = require("prometheus.parser")
local Enums = require("prometheus.enums")
local Ast = require("prometheus.ast")
local Lib = require("lib")
local S = require("static")
local CffDec = require("cffdec")
local MAT = require("cffmat")
local DL = require("dlib")

local ast
local ok, err = pcall(function()
    local p = Parser:new({ LuaVersion = Enums.LuaVersion.Lua51 })
    ast = p:parse(source, inputPath)
end)
if not ok then
    local p = Parser:new({ LuaVersion = Enums.LuaVersion.LuaU })
    ast = p:parse(source, inputPath)
end
if not ast then error("parse failed: " .. tostring(err)) end

local Kind = Ast.AstKind

-- unwrap top-level wrapper: return(function(...) ... end)(...)
local guard = 0
while guard < 8 do
    guard = guard + 1
    local st = ast.body.statements[1]
    if st and st.kind == Kind.ReturnStatement and st.args[1]
        and st.args[1].kind == Kind.FunctionCallExpression
        and st.args[1].base.kind == Kind.FunctionLiteralExpression
        and #st.args[1].base.args == 1
        and st.args[1].base.args[1].kind == Kind.VarargExpression then
        ast.body = st.args[1].base.body
    else
        break
    end
end

-- re-run binding analysis after the unwrap (name allocation needs it)
do
    local okRA, errRA = pcall(function() return Lib.reanalyze(ast) end)
    if not okRA then print("[reanalyze] FAILED: " .. tostring(errRA)) end
end

-- undo ConstantArray (encoded string pools), then resolve plain pools
do
    local okCA, errCA = xpcall(function() return select(2, S.undoConstantArray(ast)) end,
        function(e) return debug.traceback(e, 2) end)
    if okCA then print("[constarray] " .. tostring(errCA))
    else print("[constarray] FAILED: " .. tostring(errCA) .. "\n" ..
        tostring(errCA)) end
end
local okPool, poolN = pcall(function() return Lib.resolveStringPool(ast) end)
if okPool then print("[pool] resolved " .. tostring(poolN) .. " string reads") end
pcall(function() S.inlineConstTables(ast) end)
pcall(function() Lib.flattenDo(ast.body) end)
pcall(function() Lib.foldConstants(ast) end)

local M = CffDec.analyze(ast)
print("[cffdec] blocks=" .. (function()
    local n = 0
    for _ in pairs(M.blocks) do n = n + 1 end
    return n
end)() .. " start=" .. tostring(M.startId)
    .. " fns=" .. #M.fnEntries)

local statements = MAT.materializeProgram(M)
print("[cffmat] statements=" .. #statements)

-- diagnostic: find leaked obfuscator-level symbols before unparse
do
    local bad = {}
    local function scanExpr(e)
        if type(e) ~= "table" then return end
        if e.kind == Kind.VariableExpression or e.kind == Kind.AssignmentVariable then
            local nm = tostring(e.symbol and e.symbol.name or "?")
            if not nm:match("^v%d+") and not nm:match("^t%d+") and #nm <= 3 then
                bad[#bad + 1] = nm
            end
            return
        end
        for k, v in pairs(e) do
            if k ~= "kind" and type(v) == "table" then
                if v.kind then scanExpr(v)
                else
                    for _, item in ipairs(v) do
                        if type(item) == "table" then scanExpr(item) end
                    end
                end
            end
        end
    end
    local function scanStats(stats)
        for _, st in ipairs(stats) do
            scanExpr(st)
            if st.kind == Kind.IfStatement then
                scanStats(st.body.statements or {})
                for _, ei in ipairs(st.elseifs or {}) do
                    scanStats(ei.body.statements or {})
                end
                if st.elsebody then scanStats(st.elsebody.statements or {}) end
            elseif st.kind == Kind.WhileStatement or st.kind == Kind.RepeatStatement then
                scanStats(st.body.statements or {})
            elseif st.kind == Kind.ForStatement or st.kind == Kind.ForInStatement then
                scanStats(st.body.statements or {})
            end
        end
    end
    scanStats(statements)
    if #bad > 0 then
        local seen2, out2 = {}, {}
        for _, b in ipairs(bad) do
            if not seen2[b] then seen2[b] = true out2[#out2 + 1] = b end
            if #out2 >= 10 then break end
        end
        print("[leak] short symbols found:", table.concat(out2, ","))
    end
end

-- binding repair: canonicalize local names per function scope and hoist
-- one declaration per scope. Guarantees the binding analysis accepts the tree.
local function repairBindings(statements)
    local Kind2 = Kind
    local function processScope(stats, fnLiteral, ancestorCanonicals)
        local canonical, all = {}, {}
        local function canon(sym)
            if not sym or not sym.name then return sym end
            -- captured parent symbols keep their identity (no shadowing)
            if ancestorCanonicals and ancestorCanonicals[sym] then
                return sym
            end
            local nm = tostring(sym.name)
            if nm:match("^t%d+") or nm:match("^v%d+") or nm:match("^v%d+_%d+") then
                if not canonical[nm] then
                    canonical[nm] = Ast.LocalSymbol(nm)
                end
                all[nm] = canonical[nm]
                return canonical[nm]
            end
            return sym
        end
        local function fixExpr(e)
            if type(e) ~= "table" then return end
            if e.kind == Kind2.FunctionLiteralExpression then
                return -- separate scope: handled by processScope
            end
            if e.kind == Kind2.VariableExpression or e.kind == Kind2.AssignmentVariable then
                e.symbol = canon(e.symbol)
                return
            end
            for k, v in pairs(e) do
                if k ~= "kind" and type(v) == "table" then
                    if v.kind then fixExpr(v)
                    else
                        for _, item in ipairs(v) do
                            if type(item) == "table" then fixExpr(item) end
                        end
                    end
                end
            end
        end
        -- nested function bodies handled by processScope at their own level
        local function fixStats(stats2)
            for _, st in ipairs(stats2) do
                fixExpr(st)
                if st.kind == Kind2.LocalVariableDeclaration then
                    for si2, s2 in ipairs(st.symbols or {}) do
                        st.symbols[si2] = canon(s2)
                    end
                end
                if st.kind == Kind2.IfStatement then
                    fixStats(st.body.statements or {})
                    for _, ei in ipairs(st.elseifs or {}) do
                        fixStats(ei.body.statements or {})
                    end
                    if st.elsebody then fixStats(st.elsebody.statements or {}) end
                elseif st.kind == Kind2.WhileStatement or st.kind == Kind2.RepeatStatement then
                    fixStats(st.body.statements or {})
                elseif st.kind == Kind2.ForStatement or st.kind == Kind2.ForInStatement then
                    fixStats(st.body.statements or {})
                elseif st.kind == Kind2.DoStatement then
                    fixStats(st.body.statements or {})
                elseif st.kind == Kind2.FunctionLiteralExpression then
                    processScope(st.body.statements or {}, st, ancestorCanonicals or {})
                end
            end
        end
        if fnLiteral then
            for ai2, argE in ipairs(fnLiteral.args or {}) do
                if argE.kind == Kind2.VariableExpression then
                    argE.symbol = canon(argE.symbol)
                end
            end
        end
        fixStats(stats)
        -- publish this scope's canonicals to nested scopes
        if ancestorCanonicals then
            for _, sym in pairs(all) do ancestorCanonicals[sym] = true end
        end
        local syms = {}
        for _, sym in pairs(all) do syms[#syms + 1] = sym end
        if #syms > 0 then
            table.insert(stats, 1, Ast.LocalVariableDeclaration(syms, {}))
        end
    end
    processScope(statements, nil)
end
pcall(repairBindings, statements)

local outAst = Ast.TopNode(Ast.Block(statements))
local out = DL.unparsePretty(outAst)
out = out:gsub(";%s*\n", "\n")
-- drop the explicit step when it equals 1 (original sources omit it)
out = out:gsub(",%s*1%s*do", " do")

local of = io.open(outputPath, "wb")
of:write(out)
of:close()
print("[done] wrote " .. outputPath .. " (" .. #out .. " bytes)")
