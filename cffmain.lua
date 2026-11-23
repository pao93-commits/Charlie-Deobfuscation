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
-- encrypted string pools (Weak/Cff presets ship a decoder closure that
-- rewrites the pool in place): the materializer cannot execute it, so the
-- static undo must run before block-graph analysis or machinery reads of the
-- pool table / decoder symbol leak into the output
local okES, errES = pcall(function() return select(2, S.undoEncryptStrings(ast)) end)
print("[encstrings] " .. tostring(okES and errES or ("FAILED: " .. tostring(errES))))
if okES then
    pcall(function() Lib.resolveStringPool(ast) end)
    pcall(function() Lib.foldConstants(ast) end)
end
pcall(function() S.undoAntiTamper(ast) end)
-- last resort for exotic decoder variants: run the pool preamble in a
-- sandbox and inline the decoded values
do
    local okX, nX = pcall(function() return Lib.executeStringPool(ast) end)
    if okX and nX and nX > 0 then
        print("[pool-exec] inlined " .. tostring(nX) .. " pool reads")
        pcall(function() Lib.foldConstants(ast) end)
    elseif not okX then
        print("[pool-exec] FAILED: " .. tostring(nX))
    end
end

local M = CffDec.analyze(ast)
print("[cffdec] blocks=" .. (function()
    local n = 0
    for _ in pairs(M.blocks) do n = n + 1 end
    return n
end)() .. " start=" .. tostring(M.startId)
    .. " fns=" .. #M.fnEntries)

local statements = MAT.materializeProgram(M)
print("[cffmat] statements=" .. #statements)

-- compaction: fold register soup into readable expressions
local Compact = require("compact")
if not os.getenv("DEOB_NO_COMPACT") then
    if os.getenv("DEOB_DUMP_PRE") then
        local AstD = require("prometheus.ast")
        local UpT = require("prometheus.unparser")
        local upT = UpT:new({LuaVersion = Enums.LuaVersion.Lua51, PrettyPrint = true})
        pcall(function()
            io.open(os.getenv("DEOB_DUMP_PRE"), "w"):write(
                upT:unparse(AstD.TopNode(AstD.Block(statements))))
        end)
    end
    local okComp, errComp = pcall(function() Compact.compact(statements) end)
    print("[compact] " .. (okComp and "ok" or ("FAILED: " .. tostring(errComp))))
    if os.getenv("DEOB_DUMP_POST") then
        local AstD = require("prometheus.ast")
        local UpT2 = require("prometheus.unparser")
        local upT2 = UpT2:new({LuaVersion = Enums.LuaVersion.Lua51, PrettyPrint = true})
        pcall(function()
            io.open(os.getenv("DEOB_DUMP_POST"), "w"):write(
                upT2:unparse(AstD.TopNode(AstD.Block(statements))))
        end)
    end
end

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

-- binding repair: canonicalize local symbols per function scope and hoist
-- one declaration per scope. Object-keyed with LIFETIME SPLITTING: the
-- machine reuses register slots, so one materializer symbol may hold several
-- program variables at different points. Each for/forin starts a fresh
-- lifetime for its control variable; uses after the loop get another one.
local function repairBindings(statements)
    local Kind2 = Kind
    local EXPIRED = {}

    local function processScope(stats, fnLiteral, anc)
        anc = anc or { syms = {}, names = {} }
        local symMap = {}          -- original symbol -> current canonical
        local declared = {}        -- canonical -> true (needs hoist here)
        local loopOwned = {}       -- canonical -> true (declared by for/forin)
        local paramOwned = {}      -- canonical -> true (function parameter)
        local usedNames = {}
        for nm in pairs(anc.names) do usedNames[nm] = true end

        local function fresh(nm)
            local chosen = nm
            if usedNames[nm] then
                local k = 2
                while usedNames[nm .. "_x" .. k] do k = k + 1 end
                chosen = nm .. "_x" .. k
            end
            usedNames[chosen] = true
            return Ast.LocalSymbol(chosen)
        end

        local function canon(sym)
            if not sym or not sym.name then return sym end
            if anc.syms[sym] then return anc.syms[sym] end
            if os.getenv("DEOB_DEBUG") and tostring(sym.name) == "v7" then
                print("[canon-v7] scope=" .. (fnLiteral and "CLOSURE" or "main") ..
                    " @" .. tostring(sym):gsub("table: ", "") ..
                    " anc=" .. tostring(anc.syms[sym] and anc.syms[sym].name or "-") ..
                    " -> " .. (symMap[sym] and tostring(symMap[sym].name) or "NEW"))
            end
            local cur = symMap[sym]
            if cur == EXPIRED then
                cur = fresh(tostring(sym.name))
                symMap[sym] = cur
                declared[cur] = true
            elseif cur == nil then
                local nm = tostring(sym.name)
                if not (nm:match("^t%d+") or nm:match("^v%d+") or nm:match("^v%d+_%d+")) then
                    symMap[sym] = sym
                    return sym
                end
                cur = fresh(nm)
                symMap[sym] = cur
                declared[cur] = true
            end
            return cur
        end

        local pendingLits, litSeen = {}, {}
        local function fixExpr(e)
            if type(e) ~= "table" then return end
            if e.kind == Kind2.FunctionLiteralExpression then
                if not litSeen[e] then
                    litSeen[e] = true
                    pendingLits[#pendingLits + 1] = { lit = e, snap = nil }
                end
                return
            end
            if e.kind == Kind2.VariableExpression or e.kind == Kind2.AssignmentVariable then
                e.symbol = canon(e.symbol)
                return
            end
            for k, v in pairs(e) do
                if k ~= "kind" and type(v) == "table" then
                    if v.kind then
                        if v.kind ~= "Block" then fixExpr(v) end
                    else
                        for _, item in ipairs(v) do
                            if type(item) == "table" and item.kind and item.kind ~= "Block" then
                                fixExpr(item)
                            end
                        end
                    end
                end
            end
        end
        local function snapNow()
            local snap = {}
            for k, v in pairs(symMap) do snap[k] = v end
            return snap
        end
        local function fixStats(stats2)
            for _, st in ipairs(stats2) do
                local litBase = #pendingLits
                fixExpr(st)
                -- snapshot AFTER the statement's own expressions are canonicalized
                for li = litBase + 1, #pendingLits do
                    if not pendingLits[li].snap then pendingLits[li].snap = snapNow() end
                end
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
                elseif st.kind == Kind2.ForStatement then
                    -- one canonical symbol for the whole loop lifetime: the
                    -- body reads the same register the header declares, so
                    -- splitting them into fresh names desynchronizes header and
                    -- body (v64_x2 vs v64). Register reuse after the loop keeps
                    -- the same canonical name (sequential reuse is valid Lua).
                    local orig = st.symbol
                    local lc = canon(orig)
                    if lc ~= orig then declared[lc] = true end
                    st.symbol = lc
                    fixStats(st.body.statements or {})
                elseif st.kind == Kind2.ForInStatement then
                    for si2, s2 in ipairs(st.symbols or {}) do
                        local loopSym = fresh(tostring(s2.name or "v"))
                        loopOwned[loopSym] = true
                        symMap[s2] = loopSym
                        st.symbols[si2] = loopSym
                    end
                    fixStats(st.body.statements or {})
                    for si2, s2 in ipairs(st.symbols or {}) do
                        symMap[s2] = EXPIRED
                    end
                elseif st.kind == Kind2.DoStatement then
                    fixStats(st.body.statements or {})
                end
            end
        end
        if fnLiteral then
            for ai2, argE in ipairs(fnLiteral.args or {}) do
                if argE.kind == Kind2.VariableExpression then
                    local csym = canon(argE.symbol)
                    argE.symbol = csym
                    paramOwned[csym] = true
                end
            end
        end
        fixStats(stats)
        -- descend into closures with the scope's FINAL lifetime mapping:
        -- machine closures read parent registers through stable upvalue
        -- slots, so the final mapping is the correct one for them
        do
            local childAnc = { syms = {}, names = {} }
            for k, v in pairs(anc.syms) do childAnc.syms[k] = v end
            for k, v in pairs(symMap) do childAnc.syms[k] = v end
            for k in pairs(anc.names) do childAnc.names[k] = true end
            for k in pairs(usedNames) do childAnc.names[k] = true end
            if os.getenv("DEOB_DEBUG") and not fnLiteral and pendingLits[1] then
                local n = 0
                for _ in pairs(childAnc.syms) do n = n + 1 end
                print("[childAnc] keys=" .. n)
                local cnt = 0
                for kk, vv in pairs(childAnc.syms) do
                    cnt = cnt + 1
                    if cnt <= 12 then
                        print("   anc[" .. tostring(kk.name) .. "@" .. tostring(kk):gsub("table: ", "") .. "] = " .. tostring(vv.name))
                    end
                end
            end
            for _, entry in ipairs(pendingLits) do
                processScope(entry.lit.body.statements or {}, entry.lit, childAnc)
            end
        end
        local syms = {}
        for cs in pairs(declared) do
            if not paramOwned[cs] and not loopOwned[cs] then syms[#syms + 1] = cs end
        end
        if #syms > 0 then
            table.insert(stats, 1, Ast.LocalVariableDeclaration(syms, {}))
        end
    end
    processScope(statements, nil, nil)
end
pcall(repairBindings, statements)

if os.getenv("DEOB_DEBUG") then
    local function firstFor(list)
        for _, st in ipairs(list) do
            if st.kind == Kind.ForStatement then return st end
        end
    end
    local fst = firstFor(statements)
    if fst then
        print("[repair] for symbol:", tostring(fst.symbol), tostring(fst.symbol.name))
        local found = false
        local function walk2(list)
            for _, st in ipairs(list) do
                if st.kind == Kind.AssignmentStatement then
                    for _, r in ipairs(st.rhs) do
                        local syms = {}
                        local function scan(e)
                            if type(e) ~= "table" then return end
                            if e.kind == Kind.VariableExpression then
                                syms[#syms + 1] = tostring(e.symbol) .. ":" .. tostring(e.symbol.name)
                            end
                            for k, v in pairs(e) do
                                if k ~= "kind" and type(v) == "table" then
                                    if v.kind then scan(v)
                                    else for _, it in ipairs(v) do if type(it) == "table" then scan(it) end end end
                                end
                            end
                        end
                        scan(r)
                        if #syms > 0 then
                            print("[repair] body read:", table.concat(syms, " "))
                        end
                    end
                end
            end
        end
        walk2(fst.body.statements)
    end
end

-- direct printing: the binding-repair pass already yields unique names per
-- scope chain; the unparser's binding analysis + rename allocator would only
-- re-shorten names and break upvalue identities
local Emit2 = require("vm.emit2")
local outAst = Ast.TopNode(Ast.Block(statements))
local out = Emit2.unparse(outAst) .. "\n"

local of = io.open(outputPath, "wb")
of:write(out)
of:close()
print("[done] wrote " .. outputPath .. " (" .. #out .. " bytes)")
