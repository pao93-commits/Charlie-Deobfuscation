-- cffmat.lua: materializes the region tree built by cffstruct.lua into clean
-- Lua statements. Handles: register->variable naming, machinery stripping,
-- global read/write folding, call wrapper removal, upvalue slot mapping,
-- closure reconstruction, multi-return call folding, dead store dropping.

local Ast = require("prometheus.ast")
local Kind = Ast.AstKind
local SS = require("cffstruct")
local CffDec = require("cffdec")

local isKind = CffDec.isKind
local isNumLit = CffDec.isNumLit
local isStrLit = CffDec.isStrLit
local regKeyOf = SS.regKeyOf
local keyId = SS.keyId
local statPairs = SS.statPairs
local cloneExpr = SS.cloneExpr
local collectRegReads = SS.collectRegReads

local MAT = {}

------------------------------------------------------------- naming

local function allocName(fn, kid)
    if fn.nameOf[kid] then return fn.nameOf[kid] end
    fn.vcount = fn.vcount + 1
    local sym = Ast.LocalSymbol("v" .. fn.vcount)
    fn.nameOf[kid] = sym
    fn.namedOrder[#fn.namedOrder + 1] = kid
    return sym
end

local function isVarKey(fn, kid)
    if fn.paramIndex[kid] then return true end
    if fn.slotVars[kid] then return true end
    if fn.varSetFinal[kid] then return true end
    return false
end

------------------------------------------------------------- function context

function MAT.newFnState(M, entryId, fnSet, capVars)
    return {
        M = M, entry = entryId, set = fnSet,
        visited = {},
        headerInfo = {},
        machinery = {},       -- keyId -> true (stripped boilerplate)
        varSet0 = {},
        varSetFinal = {},
        paramIndex = {},      -- keyId -> arg index
        paramKids = {},       -- index -> keyId
        varargKey = nil,
        varargSelect = nil,
        slotVars = {},        -- keyId -> name (captured vars)
        slotNameOf = {},
        slotSym = {},         -- keyId -> LocalSymbol (identity for captures)
        capVars = capVars or {},
        nameOf = {},          -- keyId -> LocalSymbol
        namedOrder = {},
        usedNames = {},
        vcount = 0,
        forSymbols = {},      -- keyId -> true (for-loop variables)
        blockCtx = {},        -- blockId -> ctx
        blockOut = {},
        inlineStated = {},    -- statement -> true (fully consumed)
        inlinePair = {},      -- statement -> {pi -> true}
        returnInfo = {},      -- blockId -> pack table expr
        ssaCount = 0,
    }
end

------------------------------------------------------------- expression materialization

local matExpr, resolveRegExpr

resolveRegExpr = function(fn, kid, ctx, depth)
    -- SSA read: the current def symbol in this block
    if ctx.ssa[kid] then
        return Ast.VariableExpression(ctx.ssa[kid])
    end
    if kid == fn.varargKey then
        return Ast.VarargExpression()
    end
    if isVarKey(fn, kid) then
        return Ast.VariableExpression(allocName(fn, kid))
    end
    -- temp read before any local write: the def lives in another block
    -- (and/or dance result, loop setup temp); use that block's final SSA
    local defBlock, count = nil, 0
    for id in pairs(fn.set) do
        local blk = fn.M.blocks[id]
        for _, st in ipairs(blk.stats) do
            for _, pair in ipairs(statPairs(st)) do
                if isKind(pair.lhs, Kind.AssignmentVariable) then
                    local rk = regKeyOf(Ast.VariableExpression(pair.lhs.symbol), fn.M)
                    if rk and keyId(rk) == kid then
                        count = count + 1
                        if count == 1 then defBlock = id end
                    end
                end
            end
        end
    end
    if count == 1 and fn.blockCtx[defBlock] and fn.blockCtx[defBlock].ssa[kid] then
        return Ast.VariableExpression(fn.blockCtx[defBlock].ssa[kid])
    end
    error("cffmat: no value for register " .. tostring(kid) ..
        " (block " .. tostring(ctx.blockId) .. ")")
end

matExpr = function(fn, e, ctx, depth)
    depth = depth or 0
    if depth > 2000 then error("cffmat: matExpr depth") end
    if type(e) ~= "table" then return e end
    local M = fn.M
    local k = e.kind

    if k == Kind.VariableExpression then
        local sym = e.symbol
        if sym == M.pos or sym == M.ret or sym == M.args
            or sym == M.env or sym == M.cu or sym == M.gc or sym == M.spill then
            error("cffmat: machinery symbol read: " .. tostring(sym.name))
        end
        -- F-level builtin params materialize as their global names
        if sym == M.selectSym then return Ast.GlobalVariableExpression("select") end
        if sym == M.tonumberSym then return Ast.GlobalVariableExpression("tonumber") end
        if sym == M.errorSym then return Ast.GlobalVariableExpression("error") end
        local rk = regKeyOf(e, M)
        if not rk then
            if M.allSyms[sym] then
                error("cffmat: unmapped machinery symbol read: " .. tostring(sym.name))
            end
            -- F-level param symbols (non-machinery, non-register): treat the
            -- known builtins as globals; anything else is a real global ref
            if not M.fParamSyms or M.fParamSyms[sym] then
                return Ast.GlobalVariableExpression(tostring(sym.name))
            end
            return e
        end
        return resolveRegExpr(fn, keyId(rk), ctx, depth)
    end

    if k == Kind.IndexExpression then
        if isKind(e.base, Kind.VariableExpression) and e.base.symbol == M.spill
            and isNumLit(e.index) then
            return resolveRegExpr(fn, "S" .. tostring(e.index.value), ctx, depth)
        end
        if isKind(e.base, Kind.VariableExpression) and e.base.symbol == M.env then
            local idx = e.index
            if isStrLit(idx) then
                return Ast.GlobalVariableExpression(idx.value)
            end
            if isKind(idx, Kind.VariableExpression) then
                local rk = regKeyOf(idx, M)
                if rk then
                    local kid = keyId(rk)
                    local lv = ctx.litVals and ctx.litVals[kid] or nil
                    if not lv then
                        -- collect the distinct literal values this register
                        -- holds across the function; a single stable value
                        -- identifies the global name
                        local vals, order, other = {}, {}, 0
                        for id in pairs(fn.set) do
                            local blk = fn.M.blocks[id]
                            for _, st in ipairs(blk.stats) do
                                for _, pair in ipairs(statPairs(st)) do
                                    if isKind(pair.lhs, Kind.AssignmentVariable) then
                                        local rk2 = regKeyOf(Ast.VariableExpression(pair.lhs.symbol), fn.M)
                                        if rk2 and keyId(rk2) == kid then
                                            local rv = pair.rhs
                                            if isStrLit(rv) or isNumLit(rv) then
                                                local key2 = tostring(rv.value)
                                                if not vals[key2] then
                                                    vals[key2] = rv
                                                    order[#order + 1] = rv
                                                end
                                            elseif isKind(rv, Kind.IndexExpression)
                                                and isKind(rv.base, Kind.VariableExpression)
                                                and rv.base.symbol == fn.M.env
                                                and isKind(rv.index, Kind.VariableExpression)
                                                and keyId(regKeyOf(rv.index, fn.M)) == kid then
                                                -- x = ENV[x]: value-preserving reload
                                            else
                                                other = other + 1
                                            end
                                        end
                                    end
                                end
                            end
                        end
                        if #order == 1 and other == 0 then lv = order[1] end
                    end
                    if lv and isStrLit(lv) then
                        return Ast.GlobalVariableExpression(lv.value)
                    end
                end
            end
            -- fallback: dynamic environment access -> _G[expr]
            return Ast.IndexExpression(Ast.GlobalVariableExpression("_G"),
                matExpr(fn, idx, ctx, depth + 1))
        end
        if isKind(e.base, Kind.VariableExpression) and e.base.symbol == M.upt then
            local slotExpr = e.index
            if isKind(slotExpr, Kind.VariableExpression) then
                local rk = regKeyOf(slotExpr, M)
                if rk then
                    local kid = keyId(rk)
                    if not fn.slotVars[kid] then
                        local s2 = allocName(fn, kid)
                        fn.slotVars[kid] = s2.name
                        fn.slotNameOf[kid] = s2.name
                        fn.slotSym[kid] = s2
                    end
                    return Ast.VariableExpression(allocName(fn, kid))
                end
            end
            if isKind(slotExpr, Kind.IndexExpression)
                and isKind(slotExpr.base, Kind.VariableExpression)
                and slotExpr.base.symbol == M.cu
                and isNumLit(slotExpr.index) then
                local uid = slotExpr.index.value
                local sym = fn.capVars[uid]
                if not sym then
                    error("cffmat: unresolved capture uid " .. tostring(uid))
                end
                return Ast.VariableExpression(sym)
            end
            error("cffmat: unexpected upvalue read shape")
        end
        return Ast.IndexExpression(matExpr(fn, e.base, ctx, depth + 1),
            matExpr(fn, e.index, ctx, depth + 1))
    end

    if k == Kind.FunctionCallExpression then
        local base = e.base
        if isKind(base, Kind.VariableExpression) and M.ccSet[base.symbol] then
            -- closure creation in expression position
            return MAT.buildClosure(fn, e)
        end
        if isKind(base, Kind.VariableExpression) then
            if base.symbol == M.call then
                local fnExpr = matExpr(fn, e.args[1], ctx, depth + 1)
                local args = {}
                for i = 3, #e.args do
                    args[#args + 1] = matExpr(fn, e.args[i], ctx, depth + 1)
                end
                return Ast.FunctionCallExpression(fnExpr, args)
            end
            if base.symbol == M.pack then
                local tbl = e.args[1]
                if tbl and not isKind(tbl, Kind.TableConstructorExpression) then
                    -- pack(x): single value -> {x}
                    return Ast.TableConstructorExpression({
                        Ast.TableEntry(matExpr(fn, tbl, ctx, depth + 1)) })
                end
                if not tbl then
                    error("cffmat: pack call with no args, nargs=" ..
                        tostring(#e.args) .. " block=" .. tostring(ctx.blockId))
                end
                local entries = {}
                for _, en in ipairs(tbl.entries) do
                    if isKind(en, Kind.TableEntry) then
                        entries[#entries + 1] = Ast.TableEntry(matExpr(fn, en.value, ctx, depth + 1))
                    elseif isKind(en, Kind.KeyedTableEntry) and isStrLit(en.key)
                        and en.key.value == "n" then
                        -- pack count: dropped
                    else
                        entries[#entries + 1] = Ast.TableEntry(matExpr(fn, en.value, ctx, depth + 1))
                    end
                end
                return Ast.TableConstructorExpression(entries)
            end
            if base.symbol == M.unpackPacked then
                local argExpr = e.args[1]
                if isKind(argExpr, Kind.VariableExpression) then
                    local rk = regKeyOf(argExpr, M)
                    if rk then
                        local kid = keyId(rk)
                        if kid == fn.varargKey then
                            return Ast.VarargExpression()
                        end
                        local d = ctx.defs[kid]
                        if d and (d.__kind == "call") then
                            return matExpr(fn, d.expr, ctx, depth + 1)
                        end
                        local dd = resolveRegExpr(fn, kid, ctx, depth + 1)
                        return dd
                    end
                end
                error("cffmat: unexpected unpack shape argKind=" ..
                    tostring(argExpr and argExpr.kind or "?") ..
                    " argSym=" .. tostring(argExpr and argExpr.symbol
                        and argExpr.symbol.name or "-") ..
                    " nargs=" .. tostring(e.args and #e.args) ..
                    " selectSym=" .. tostring(M.selectSym ~= nil) ..
                    " block=" .. tostring(ctx.blockId))
            end
        end
        local args = {}
        for _, a in ipairs(e.args) do
            args[#args + 1] = matExpr(fn, a, ctx, depth + 1)
        end
        return Ast.FunctionCallExpression(matExpr(fn, base, ctx, depth + 1), args)
    end
    if k == Kind.FunctionCallExpression then
        -- unrecognized call shape: dump for diagnostics
        local bd = base and base.kind or "?"
        local bn = base and base.symbol and tostring(base.symbol.name) or "-"
        local known = base and base.symbol and (M.allSyms[base.symbol] == true) or false
        error("cffmat: unrecognized call base=" .. tostring(bn) .. " kind=" ..
            tostring(bd) .. " machinery=" .. tostring(known) ..
            " isCall=" .. tostring(base and base.symbol == M.call) ..
            " nargs=" .. tostring(e.args and #e.args) ..
            " block=" .. tostring(ctx.blockId))
    end

    if k == Kind.NotExpression or k == Kind.LenExpression or k == Kind.NegateExpression then
        local inner = matExpr(fn, e.rhs, ctx, depth + 1)
        if k == Kind.NotExpression then return Ast.NotExpression(inner) end
        if k == Kind.LenExpression then return Ast.LenExpression(inner) end
        return { kind = k, rhs = inner, isConstant = false }
    end

    if SS.BINARY_CTORS[k] then
        return SS.BINARY_CTORS[k](matExpr(fn, e.lhs, ctx, depth + 1),
            matExpr(fn, e.rhs, ctx, depth + 1))
    end

    if k == Kind.TableConstructorExpression then
        local entries = {}
        for _, en in ipairs(e.entries) do
            if en.key then
                entries[#entries + 1] = Ast.KeyedTableEntry(
                    matExpr(fn, en.key, ctx, depth + 1),
                    matExpr(fn, en.value, ctx, depth + 1))
            else
                entries[#entries + 1] = Ast.TableEntry(matExpr(fn, en.value, ctx, depth + 1))
            end
        end
        return Ast.TableConstructorExpression(entries)
    end

    return cloneExpr(e)
end

------------------------------------------------------------- block context

function MAT.newCtx(fn, blockId)
    local ctx = { fn = fn, blockId = blockId, defs = {}, ssa = {}, litVals = {} }
    fn.blockCtx[blockId] = ctx
    return ctx
end

-- scan forward: is reg `kid` read soon (before any impure statement)?
-- returns true/false; edgeCondReads = set of regs read by the block edge
local function readSoon(fn, stats, fromIdx, kid, edgeCondReads)
    if edgeCondReads and edgeCondReads[kid] then return true end
    for j = fromIdx, #stats do
        local st = stats[j]
        if isKind(st, Kind.AssignmentStatement) then
            for pi, pair in ipairs(statPairs(st)) do
                local reads = {}
                collectRegReads(fn, pair.rhs, reads)
                if reads[kid] then return true end
                if isKind(pair.lhs, Kind.AssignmentVariable) then
                    local rk = regKeyOf(Ast.VariableExpression(pair.lhs.symbol), fn.M)
                    if rk and keyId(rk) == kid then return false end
                end
                -- impure lhs: indexing writes may consume the value
                if isKind(pair.lhs, Kind.AssignmentIndexing) then
                    local reads2 = {}
                    collectRegReads(fn, pair.lhs.base, reads2)
                    collectRegReads(fn, pair.lhs.index, reads2)
                    if reads2[kid] then return true end
                end
            end
        end
    end
    return false
end

local function rhsIsPureLocal(e)
    if type(e) ~= "table" then return true end
    local k = e.kind
    if k == Kind.FunctionCallExpression or k == Kind.VarargExpression then
        return false
    end
    for _, f in ipairs({ "lhs", "rhs", "base", "index" }) do
        local c = e[f]
        if type(c) == "table" and c.kind and not rhsIsPureLocal(c) then
            return false
        end
    end
    if e.args then
        for _, a in ipairs(e.args) do
            if type(a) == "table" and not rhsIsPureLocal(a) then return false end
        end
    end
    if e.entries then
        for _, en in ipairs(e.entries) do
            if en.value and not rhsIsPureLocal(en.value) then return false end
        end
    end
    return true
end

------------------------------------------------------------- statement materialization

-- process one assignment statement; appends to out; returns true if consumed
local function matStatement(fn, st, ctx, out, stats, idx, edgeCondReads)
    local M = fn.M
    local pairsHere = statPairs(st)
    local emits = {}   -- pairs to emit as a (possibly multi) assignment

    for pi, pair in ipairs(pairsHere) do
        if fn.inlinePair[st] and fn.inlinePair[st][pi] then
            -- consumed by inlining elsewhere
        else
            local lhs, rhs = pair.lhs, pair.rhs

            if isKind(lhs, Kind.AssignmentVariable) then
                -- return-var pack (lhs is machinery, not a register)
                if lhs.symbol == M.ret then
                    if isKind(rhs, Kind.FunctionCallExpression)
                        and isKind(rhs.base, Kind.VariableExpression)
                        and rhs.base.symbol == M.pack then
                        local arg = rhs.args[1]
                        if isKind(arg, Kind.VariableExpression) then
                            local rk = regKeyOf(arg, M)
                            local resolved
                            if rk then
                                local d = ctx.defs[keyId(rk)]
                                if d and d.__kind == "call"
                                    and isKind(d.expr, Kind.FunctionCallExpression)
                                    and isKind(d.expr.base, Kind.VariableExpression)
                                    and d.expr.base.symbol == M.pack then
                                    resolved = d.expr.args[1]
                                end
                            end
                            if not resolved then
                                resolved = MAT.findPackDef(fn, keyId(rk))
                            end
                            if resolved then
                                fn.returnInfo[ctx.blockId] = resolved
                            else
                                fn.returnInfo[ctx.blockId] = Ast.TableConstructorExpression({
                                    Ast.TableEntry(arg) })
                            end
                        elseif isKind(arg, Kind.NilExpression) then
                            fn.returnInfo[ctx.blockId] = "void"
                        else
                            fn.returnInfo[ctx.blockId] = Ast.TableConstructorExpression({
                                Ast.TableEntry(arg) })
                        end
                    elseif isKind(rhs, Kind.NilExpression) then
                        fn.returnInfo[ctx.blockId] = "void"
                    else
                        error("cffmat: unexpected return-var assignment rhs=" ..
                            tostring(rhs and rhs.kind) ..
                            (isKind(rhs, Kind.FunctionCallExpression)
                                and (" base=" .. tostring(isKind(rhs.base, Kind.VariableExpression)
                                    and (rhs.base.symbol == M.pack and "PACK"
                                        or tostring(rhs.base.symbol.name)) or rhs.base.kind))
                                or "") ..
                            " packSym=" .. tostring(M.pack and M.pack.name or "nil") ..
                            " unpackSym=" .. tostring(M.unpackPacked and M.unpackPacked.name or "nil") ..
                            " block=" .. tostring(ctx.blockId))
                    end

                elseif isKind(rhs, Kind.FunctionCallExpression)
                    and isKind(rhs.base, Kind.VariableExpression)
                    and (rhs.base.symbol == M.free or rhs.base.symbol == M.gcfree
                        or rhs.base.symbol == M.proxy) then
                    -- scope-cleanup calls: drop entirely

                else
                    local rk = regKeyOf(Ast.VariableExpression(lhs.symbol), M)
                    local kid = rk and keyId(rk) or nil
                    if kid == nil then
                        error("cffmat: assignment to non-register local " ..
                            tostring(lhs.symbol.name) .. " block=" .. tostring(ctx.blockId))
                    end

                    if isKind(rhs, Kind.VariableExpression) and rhs.symbol == M.args then
                        -- main-chunk vararg: varargReg = args
                        fn.varargKey = kid

                    elseif isKind(rhs, Kind.FunctionCallExpression)
                        and isKind(rhs.base, Kind.VariableExpression)
                        and rhs.base.symbol == M.pack
                        and isKind(rhs.args[1], Kind.FunctionCallExpression)
                        and isKind(rhs.args[1].base, Kind.VariableExpression)
                        and rhs.args[1].base.symbol == M.selectSym
                        and isNumLit(rhs.args[1].args[1]) then
                        -- vararg select: r = pack(select(i, unpack(args)))
                        fn.varargKey = kid
                        fn.varargSelect = rhs.args[1].args[1].value

                    elseif isKind(rhs, Kind.FunctionCallExpression)
                        and isKind(rhs.base, Kind.VariableExpression)
                        and rhs.base.symbol == M.alloc then
                        -- upvalue slot allocation
                        fn.slotVars[kid] = fn.slotVars[kid] or false

                    elseif isKind(rhs, Kind.FunctionCallExpression)
                        and isKind(rhs.base, Kind.VariableExpression)
                        and M.ccSet[rhs.base.symbol] then
                        -- closure creation: always a named variable
                        local lit = MAT.buildClosure(fn, rhs)
                        local sym
                        if isVarKey(fn, kid) or fn.slotVars[kid] ~= nil then
                            sym = allocName(fn, kid)
                            fn.varSetFinal[kid] = true
                        else
                            fn.ssaCount = fn.ssaCount + 1
                            sym = Ast.LocalSymbol("t" .. fn.ssaCount)
                        end
                        ctx.ssa[kid] = sym
                        emits[#emits + 1] = { lhs = Ast.AssignmentVariable(sym),
                            rhs = lit, kind = "expr" }

                    else
                        -- generic register target (SSA)
                        local rhsKind = "expr"
                        if isKind(rhs, Kind.NilExpression) then rhsKind = "nil"
                        elseif isKind(rhs, Kind.FunctionCallExpression)
                            and isKind(rhs.base, Kind.VariableExpression)
                            and rhs.base.symbol == M.call then rhsKind = "call"
                        end

                        if rhsKind == "nil" then
                            if isVarKey(fn, kid) and not edgeCondReads[kid] then
                                local sym = allocName(fn, kid)
                                emits[#emits + 1] = { lhs = Ast.AssignmentVariable(sym),
                                    rhs = Ast.NilExpression(), kind = "nil" }
                            end
                        else
                            local sym
                            if isVarKey(fn, kid) then
                                sym = allocName(fn, kid)
                            else
                                fn.ssaCount = fn.ssaCount + 1
                                sym = Ast.LocalSymbol("t" .. fn.ssaCount)
                            end
                            ctx.ssa[kid] = sym
                            local mv = matExpr(fn, rhs, ctx, 0)
                            emits[#emits + 1] = { lhs = Ast.AssignmentVariable(sym),
                                rhs = mv, kind = "expr", kid = kid }
                            if isStrLit(rhs) or isNumLit(rhs) then
                                ctx.litVals[kid] = rhs
                            end
                        end
                    end
                end

            elseif isKind(lhs, Kind.AssignmentIndexing) then
                local baseSym = lhs.base.symbol
                if baseSym == M.spill and isNumLit(lhs.index) then
                    local kid = "S" .. tostring(lhs.index.value)
                    local sym = allocName(fn, kid)
                    fn.varSetFinal[kid] = true
                    ctx.ssa[kid] = sym
                    emits[#emits + 1] = {
                        lhs = Ast.AssignmentVariable(sym),
                        rhs = matExpr(fn, rhs, ctx, 0), kind = "expr" }
                elseif baseSym == M.upt then
                    local slotExpr = lhs.index
                    if isKind(slotExpr, Kind.VariableExpression) then
                        local rk = regKeyOf(slotExpr, M)
                        if rk then
                            local kid = keyId(rk)
                            if not fn.slotVars[kid] then
                                local s2 = allocName(fn, kid)
                                fn.slotVars[kid] = s2.name
                                fn.slotNameOf[kid] = s2.name
                                fn.slotSym[kid] = s2
                            end
                            emits[#emits + 1] = {
                                lhs = Ast.AssignmentVariable(allocName(fn, kid)),
                                rhs = matExpr(fn, rhs, ctx, 0), kind = "expr" }
                        end
                    elseif isKind(slotExpr, Kind.IndexExpression)
                        and isKind(slotExpr.base, Kind.VariableExpression)
                        and slotExpr.base.symbol == M.cu
                        and isNumLit(slotExpr.index) then
                        local uid = slotExpr.index.value
                        local sym = fn.capVars[uid]
                        if not sym then
                            error("cffmat: unresolved capture uid (write) " .. tostring(uid))
                        end
                        emits[#emits + 1] = {
                            lhs = Ast.AssignmentVariable(sym),
                            rhs = matExpr(fn, rhs, ctx, 0), kind = "expr" }
                    else
                        error("cffmat: unexpected upvalue write shape")
                    end
                elseif baseSym == M.env then
                    local idxE = lhs.index
                    local name
                    if isStrLit(idxE) then
                        name = idxE.value
                    elseif isKind(idxE, Kind.VariableExpression) then
                        local rk = regKeyOf(idxE, M)
                        if rk then
                            local lv = ctx.litVals and ctx.litVals[keyId(rk)] or nil
                            if lv and isStrLit(lv) then
                                name = lv.value
                            end
                        end
                    end
                    if not name then error("cffmat: unexpected env write shape") end
                    emits[#emits + 1] = {
                        lhs = Ast.AssignmentGlobalVariable(name),
                        rhs = matExpr(fn, rhs, ctx, 0), kind = "expr" }
                else
                    emits[#emits + 1] = {
                        lhs = Ast.AssignmentIndexing(
                            matExpr(fn, lhs.base, ctx, 0),
                            matExpr(fn, lhs.index, ctx, 0)),
                        rhs = matExpr(fn, rhs, ctx, 0), kind = "expr" }
                end
            else
                error("cffmat: unknown lhs kind " .. tostring(lhs.kind))
            end
        end
    end

    -- emit collected pairs (group when they were parallel and interdependent)
    if #emits == 1 then
        local em = emits[1]
        if em.callOnly then
            out[#out + 1] = Ast.FunctionCallStatement(em.callOnly)
        else
            out[#out + 1] = Ast.AssignmentStatement({ em.lhs }, { em.rhs })
        end
    elseif #emits > 1 then
        local hasCallOnly = false
        for _, em in ipairs(emits) do
            if em.callOnly then hasCallOnly = true end
        end
        if hasCallOnly then
            for _, em in ipairs(emits) do
                if em.callOnly then
                    out[#out + 1] = Ast.FunctionCallStatement(em.callOnly)
                else
                    out[#out + 1] = Ast.AssignmentStatement({ em.lhs }, { em.rhs })
                end
            end
        else
            local lhsSyms, multi = {}, false
            for _, em in ipairs(emits) do
                if isKind(em.lhs, Kind.AssignmentVariable) then
                    lhsSyms[em.lhs.symbol] = true
                end
            end
            for _, em in ipairs(emits) do
                local syms = {}
                MAT.collectSymReads(em.rhs, syms)
                for s in pairs(syms) do
                    if lhsSyms[s] then multi = true end
                end
            end
            if multi then
                local lhss, rhss = {}, {}
                for _, em in ipairs(emits) do
                    lhss[#lhss + 1] = em.lhs
                    rhss[#rhss + 1] = em.rhs
                end
                out[#out + 1] = Ast.AssignmentStatement(lhss, rhss)
            else
                for _, em in ipairs(emits) do
                    out[#out + 1] = Ast.AssignmentStatement({ em.lhs }, { em.rhs })
                end
            end
        end
    end
end

-- collect plain (non-register) symbol reads
function collectSymReads(e, out)
    if type(e) ~= "table" then return end
    local k = e.kind
    if k == Kind.VariableExpression then
        out[e.symbol] = true
    elseif k == Kind.IndexExpression then
        collectSymReads(e.base, out)
        collectSymReads(e.index, out)
    elseif k == Kind.FunctionCallExpression then
        collectSymReads(e.base, out)
        for _, a in ipairs(e.args) do collectSymReads(a, out) end
    elseif e.lhs ~= nil and e.rhs ~= nil then
        collectSymReads(e.lhs, out)
        collectSymReads(e.rhs, out)
    elseif e.rhs ~= nil then
        collectSymReads(e.rhs, out)
    elseif k == Kind.TableConstructorExpression then
        for _, en in ipairs(e.entries) do
            if en.key then collectSymReads(en.key, out) end
            collectSymReads(en.value, out)
        end
    end
end

MAT.collectSymReads = collectSymReads

------------------------------------------------------------- block processing

function MAT.matBlock(fn, blockId)
    if fn.blockOut[blockId] then return fn.blockOut[blockId] end
    local M = fn.M
    local blk = M.blocks[blockId]
    local ctx = fn.blockCtx[blockId] or MAT.newCtx(fn, blockId)
    local out = {}
    fn.blockOut[blockId] = out

    -- edge condition reads (orphan-call detection + nil-drop protection)
    local edgeCondReads = {}
    do
        local e = blk.edge
        if e and e.c and isKind(e.c, Kind.VariableExpression) then
            local rk = regKeyOf(e.c, M)
            if rk then edgeCondReads[keyId(rk)] = true end
        end
        blk.edgeCondReads = edgeCondReads
    end

    local stats = blk.stats
    local i = 1
    while i <= #stats do
        local st = stats[i]
        if fn.inlineStated[st] then
            i = i + 1
        elseif not isKind(st, Kind.AssignmentStatement) then
            error("cffmat: unexpected statement " .. tostring(st.kind) ..
                " in block " .. tostring(blockId))
        else
            -- multi-return fold: r_t = {CALL(...)} ; r_x = r_t[1]; ...
            local mf = MAT.tryMultiFold(fn, st, stats, i, ctx)
            if mf then
                for _, s2 in ipairs(mf.consumed) do
                    fn.inlineStated[s2] = true
                end
                out[#out + 1] = mf.stat
                i = mf.nextIdx
            else
                matStatement(fn, st, ctx, out, stats, i, edgeCondReads)
                i = i + 1
            end
        end
    end
    return out
end

-- fold `r_t = {CALL(...)}` + following `r_x = r_t[k]` into one multi-assign
function MAT.tryMultiFold(fn, st, stats, idx, ctx)
    local M = fn.M
    local pairsHere = statPairs(st)
    if #pairsHere ~= 1 then return nil end
    local pair = pairsHere[1]
    if not isKind(pair.lhs, Kind.AssignmentVariable) then return nil end
    local rhs = pair.rhs
    if not (isKind(rhs, Kind.TableConstructorExpression)
        and #rhs.entries == 1
        and isKind(rhs.entries[1], Kind.TableEntry)
        and isKind(rhs.entries[1].value, Kind.FunctionCallExpression)
        and isKind(rhs.entries[1].value.base, Kind.VariableExpression)
        and rhs.entries[1].value.base.symbol == M.call) then
        return nil
    end
    local tKey = keyId(regKeyOf(Ast.VariableExpression(pair.lhs.symbol), M))
    if not tKey or isVarKey(fn, tKey) then return nil end

    local callExpr = rhs.entries[1].value
    local reads, j, expect = {}, idx + 1, 1
    while j <= #stats do
        local st2 = stats[j]
        local ok = false
        if isKind(st2, Kind.AssignmentStatement) and #st2.lhs == 1
            and isKind(st2.lhs[1], Kind.AssignmentVariable)
            and isKind(st2.rhs[1], Kind.IndexExpression)
            and isKind(st2.rhs[1].base, Kind.VariableExpression)
            and keyId(regKeyOf(st2.rhs[1].base, M)) == tKey
            and isNumLit(st2.rhs[1].index)
            and st2.rhs[1].index.value == expect then
            local xKey = keyId(regKeyOf(Ast.VariableExpression(st2.lhs[1].symbol), M))
            reads[#reads + 1] = { key = xKey, st = st2 }
            expect = expect + 1
            ok = true
        end
        if not ok then break end
        j = j + 1
    end
    if #reads == 0 then return nil end

    -- resolve each read target to its final var consumer
    local targets, consumed = {}, { st }
    for _, r in ipairs(reads) do
        local finalKid, chain = r.key, { r.st }
        local guard = 0
        while not isVarKey(fn, finalKid) and guard < 30 do
            guard = guard + 1
            local nextSt, nextKid = nil, nil
            for jj = j, #stats do
                local st3 = stats[jj]
                if isKind(st3, Kind.AssignmentStatement) and #st3.lhs == 1
                    and isKind(st3.rhs[1], Kind.VariableExpression)
                    and keyId(regKeyOf(st3.rhs[1], M)) == finalKid then
                    nextSt = st3
                    nextKid = keyId(regKeyOf(Ast.VariableExpression(st3.lhs[1].symbol), M))
                    break
                end
            end
            if not nextSt then break end
            chain[#chain + 1] = nextSt
            finalKid = nextKid
        end
        targets[#targets + 1] = finalKid
        for _, s2 in ipairs(chain) do consumed[#consumed + 1] = s2 end
    end

    local lhss = {}
    for _, kid in ipairs(targets) do
        local sym = allocName(fn, kid)
        fn.varSetFinal[kid] = true
        lhss[#lhss + 1] = Ast.AssignmentVariable(sym)
    end
    local matCall = matExpr(fn, callExpr, ctx, 0)
    -- one call splices across all targets: a, b, c = f(...)
    return { stat = Ast.AssignmentStatement(lhss, { matCall }), consumed = consumed,
        nextIdx = j }
end

------------------------------------------------------------- closures

function MAT.buildClosure(fn, callExpr)
    local M = fn.M
    local id = callExpr.args[1].value
    local entries = {}
    if isKind(callExpr.args[2], Kind.TableConstructorExpression) then
        for _, en in ipairs(callExpr.args[2].entries) do
            entries[#entries + 1] = en.value
        end
    end
    local capVars = {}
    for uid, entryExpr in ipairs(entries) do
        if isKind(entryExpr, Kind.VariableExpression) then
            local rk = regKeyOf(entryExpr, M)
            if not rk then
                error("cffmat: closure entry references non-register")
            end
            local kid = keyId(rk)
            local sym = fn.slotSym[kid] or fn.nameOf[kid]
            if not sym then
                sym = allocName(fn, kid)
                if fn.slotVars[kid] ~= nil then
                    fn.slotVars[kid] = sym.name
                    fn.slotNameOf[kid] = sym.name
                    fn.slotSym[kid] = sym
                else
                    fn.varSetFinal[kid] = true
                end
            end
            capVars[uid] = sym
        elseif isKind(entryExpr, Kind.IndexExpression)
            and isKind(entryExpr.base, Kind.VariableExpression)
            and entryExpr.base.symbol == M.cu
            and isNumLit(entryExpr.index) then
            local parentUid = entryExpr.index.value
            local psym = fn.capVars[parentUid]
            if not psym then
                error("cffmat: closure capture chain unresolved uid " .. tostring(parentUid))
            end
            capVars[uid] = psym
        else
            error("cffmat: unexpected closure entry shape " ..
                tostring(entryExpr and entryExpr.kind))
        end
    end
    local sub = MAT.materializeFunction(fn.M, id, fn.M.fnSets[id], capVars)
    local args = {}
    for _, psym in ipairs(sub.params) do
        args[#args + 1] = Ast.VariableExpression(psym)
    end
    if sub.vararg then args[#args + 1] = Ast.VarargExpression() end
    return Ast.FunctionLiteralExpression(args, Ast.Block(sub.statements))
end

------------------------------------------------------------- tree materialization

function MAT.matCond(fn, blockId, c)
    local ctx = fn.blockCtx[blockId] or MAT.newCtx(fn, blockId)
    if isKind(c, Kind.VariableExpression) then
        local rk = regKeyOf(c, fn.M)
        if rk then
            return resolveRegExpr(fn, keyId(rk), ctx, 0)
        end
    end
    return MAT.matExpr(fn, c, ctx, 0)
end

local function isNilLit(e)
    return isKind(e, Kind.NilExpression)
end

function MAT.matNodes(fn, nodes)
    local out = {}
    for _, node in ipairs(nodes) do
        local t = node.t
        if t == "block" then
            local sts = MAT.matBlock(fn, node.id)
            for _, s in ipairs(sts) do out[#out + 1] = s end
        elseif t == "if" then
            local cond = MAT.matCond(fn, node.condBlock, node.c)
            local thenS = MAT.matNodes(fn, node.thenN)
            local elseS = MAT.matNodes(fn, node.elseN)
            local elseifs, elsebody = {}, nil
            if #elseS == 1 and #node.elseN == 1 and node.elseN[1].t == "if"
                and isKind(elseS[1], Kind.IfStatement) then
                local inner = elseS[1]
                elseifs[1] = { condition = inner.condition, body = inner.body }
                for _, ei in ipairs(inner.elseifs or {}) do
                    elseifs[#elseifs + 1] = ei
                end
                elsebody = inner.elsebody
            elseif #elseS > 0 then
                elsebody = Ast.Block(elseS)
            end
            out[#out + 1] = Ast.IfStatement(cond, Ast.Block(thenS), elseifs, elsebody)
        elseif t == "while" then
            local cond = MAT.matCond(fn, node.condBlock, node.c)
            for _, cb in ipairs(node.chainBlocks or {}) do
                MAT.matBlock(fn, cb)
            end
            local bodyS = MAT.matNodes(fn, node.bodyN)
            out[#out + 1] = Ast.WhileStatement(Ast.Block(bodyS), cond)
        elseif t == "repeat" then
            local cond = MAT.matCond(fn, node.condBlock, node.c)
            if node.invert then cond = Ast.NotExpression(cond) end
            local bodyS = MAT.matNodes(fn, node.bodyN)
            out[#out + 1] = Ast.RepeatStatement(cond, Ast.Block(bodyS))
        elseif t == "for" then
            local sym = allocName(fn, node.varKid)
            fn.varSetFinal[node.varKid] = true
            fn.forSymbols[node.varKid] = true
            if fn.slotVars[node.varKid] ~= nil then
                fn.slotVars[node.varKid] = sym.name
                fn.slotNameOf[node.varKid] = sym.name
            end
            local bodyS = MAT.matNodes(fn, node.bodyN)
            local step = node.step
            if not step or (isNumLit(step) and step.value == 1) then
                step = Ast.NumberExpression(1)
            end
            local preCtx = node.preId and fn.blockCtx[node.preId] or ctx0
            local initE = MAT.matExpr(fn, node.init, preCtx, 0)
            local limitE = MAT.matExpr(fn, node.limit, preCtx, 0)
            local stepE = MAT.matExpr(fn, step, preCtx, 0)
            out[#out + 1] = Ast.ForStatement(sym, initE, limitE, stepE,
                Ast.Block(bodyS))
        elseif t == "forin" then
            local syms = {}
            for _, kid in ipairs(node.symbols) do
                local sym = allocName(fn, kid)
                fn.varSetFinal[kid] = true
                fn.forSymbols[kid] = true
                if fn.slotVars[kid] ~= nil then
                    fn.slotVars[kid] = sym.name
                    fn.slotNameOf[kid] = sym.name
                end
                syms[#syms + 1] = sym
            end
            local preCtx = node.preId and fn.blockCtx[node.preId] or nil
            local exprs = { MAT.matExpr(fn, node.iterExpr, preCtx, 0) }
            if not isNilLit(node.stateExpr) then
                exprs[#exprs + 1] = MAT.matExpr(fn, node.stateExpr, preCtx, 0)
            end
            if not isNilLit(node.ctrlExpr) then
                exprs[#exprs + 1] = MAT.matExpr(fn, node.ctrlExpr, preCtx, 0)
            end
            local bodyS = MAT.matNodes(fn, node.bodyN)
            out[#out + 1] = Ast.ForInStatement(syms, exprs, Ast.Block(bodyS))
        elseif t == "return" then
            local sts = MAT.matReturn(fn, node.block)
            for _, s in ipairs(sts) do out[#out + 1] = s end
        elseif t == "break" then
            out[#out + 1] = Ast.BreakStatement()
        elseif t == "repeatEnd" then
            -- marker only; the repeat construct carries the condition
        else
            error("cffmat: unknown node " .. tostring(t))
        end
    end
    return out
end

-- unique-def lookup across the function for a register
local function uniqueDefRhs(fn, kid)
    local M = fn.M
    local found, count = nil, 0
    for id in pairs(fn.set) do
        local blk = M.blocks[id]
        for _, st in ipairs(blk.stats) do
            for _, pair in ipairs(statPairs(st)) do
                if isKind(pair.lhs, Kind.AssignmentVariable) then
                    local rk = regKeyOf(Ast.VariableExpression(pair.lhs.symbol), M)
                    if rk and keyId(rk) == kid then
                        count = count + 1
                        if count == 1 then found = pair.rhs end
                    end
                end
            end
        end
    end
    if count == 1 then return found end
    return nil
end

-- resolve a return-pack argument register to the packed entries table
function MAT.findPackDef(fn, kid)
    if not kid then return nil end
    local M = fn.M
    local seen = {}
    local function rec(k, depth)
        if depth > 10 or seen[k] then return nil end
        seen[k] = true
        local expr
        for id in pairs(fn.set) do
            local blk = M.blocks[id]
            for _, st in ipairs(blk.stats) do
                for _, pair in ipairs(statPairs(st)) do
                    if isKind(pair.lhs, Kind.AssignmentVariable) then
                        local rk = regKeyOf(Ast.VariableExpression(pair.lhs.symbol), M)
                        if rk and keyId(rk) == k then
                            if expr then return nil end
                            expr = pair.rhs
                        end
                    end
                end
            end
        end
        if not expr then return nil end
        if isKind(expr, Kind.FunctionCallExpression)
            and isKind(expr.base, Kind.VariableExpression)
            and expr.base.symbol == M.pack then
            return expr.args[1]
        end
        if isKind(expr, Kind.TableConstructorExpression) then
            return expr
        end
        if isKind(expr, Kind.VariableExpression) then
            local rk = regKeyOf(expr, M)
            if rk then return rec(keyId(rk), depth + 1) end
        end
        return nil
    end
    return rec(kid, 0)
end

function MAT.matReturn(fn, blockId)
    -- NOTE: the block's own statements are emitted by the preceding
    -- {t="block"} node; the return node only materializes the return itself
    local M = fn.M
    local out = {}
    local info = fn.returnInfo[blockId]
    if info and info ~= "void" then
        local ctx = fn.blockCtx[blockId]
        local args = {}
        for _, en in ipairs(info.entries) do
            if isKind(en, Kind.TableEntry) then
                local v = en.value
                if isKind(v, Kind.FunctionCallExpression)
                    and isKind(v.base, Kind.VariableExpression)
                    and v.base.symbol == M.unpackPacked then
                    local rExpr = v.args[1]
                    if isKind(rExpr, Kind.VariableExpression) then
                        local rk = regKeyOf(rExpr, M)
                        if rk and keyId(rk) == fn.varargKey then
                            args[#args + 1] = Ast.VarargExpression()
                        elseif rk then
                            local kid = keyId(rk)
                            local d = ctx.defs[kid]
                            local spliced = nil
                            if d and d.__kind == "call"
                                and isKind(d.expr, Kind.FunctionCallExpression)
                                and isKind(d.expr.base, Kind.VariableExpression)
                                and d.expr.base.symbol == M.pack then
                                spliced = d.expr.args[1]
                            end
                            if not spliced then
                                local pk = MAT.findPackDef(fn, kid)
                                if pk then spliced = pk end
                            end
                            if spliced then
                                args[#args + 1] = MAT.matExpr(fn, spliced, ctx, 0)
                            else
                                args[#args + 1] = resolveRegExpr(fn, kid, ctx, 0)
                            end
                        end
                    else
                        error("cffmat: unexpected return unpack shape")
                    end
                else
                    args[#args + 1] = MAT.matExpr(fn, v, ctx, 0)
                end
            else
                error("cffmat: unexpected return entry")
            end
        end
        if #args > 0 then
            out[#out + 1] = Ast.ReturnStatement(args)
        end
    end
    return out
end

------------------------------------------------------------- post-processing

local function walkStats(stats, visit)
    for _, st in ipairs(stats) do
        visit(st)
        if isKind(st, Kind.IfStatement) then
            walkStats(st.body.statements or {}, visit)
            for _, ei in ipairs(st.elseifs or {}) do
                walkStats(ei.body.statements or {}, visit)
            end
            if st.elsebody then walkStats(st.elsebody.statements or {}, visit) end
        elseif isKind(st, Kind.WhileStatement) then
            walkStats(st.body.statements or {}, visit)
        elseif isKind(st, Kind.RepeatStatement) then
            walkStats(st.body.statements or {}, visit)
        elseif isKind(st, Kind.ForStatement) then
            walkStats(st.body.statements or {}, visit)
        elseif isKind(st, Kind.ForInStatement) then
            walkStats(st.body.statements or {}, visit)
        elseif isKind(st, Kind.DoStatement) then
            walkStats(st.body.statements or {}, visit)
        end
    end
end

local function collectSymReadsIn(stats, out, insideClosure)
    walkStats(stats, function(st)
        local syms = {}
        -- reads on rhs of assignments and all other positions
        if isKind(st, Kind.AssignmentStatement) then
            for _, r in ipairs(st.rhs) do collectSymReads(r, syms) end
            for _, l in ipairs(st.lhs) do
                if isKind(l, Kind.AssignmentIndexing) then
                    collectSymReads(l.base, syms)
                    collectSymReads(l.index, syms)
                end
            end
        elseif isKind(st, Kind.FunctionCallStatement) then
            collectSymReads(st, syms)
        elseif isKind(st, Kind.ReturnStatement) then
            for _, a in ipairs(st.args or {}) do collectSymReads(a, syms) end
        elseif isKind(st, Kind.IfStatement) then
            collectSymReads(st.condition, syms)
        elseif isKind(st, Kind.WhileStatement) then
            collectSymReads(st.condition, syms)
        elseif isKind(st, Kind.RepeatStatement) then
            collectSymReads(st.condition, syms)
        elseif isKind(st, Kind.ForStatement) then
            collectSymReads(st.initialValue, syms)
            collectSymReads(st.finalValue, syms)
            if st.incrementBy then collectSymReads(st.incrementBy, syms) end
        elseif isKind(st, Kind.ForInStatement) then
            for _, e in ipairs(st.expressions or {}) do collectSymReads(e, syms) end
        elseif isKind(st, Kind.LocalVariableDeclaration) then
            for _, e in ipairs(st.expressions or {}) do collectSymReads(e, syms) end
        elseif isKind(st, Kind.LocalFunctionDeclaration) then
            collectSymReads(st.body, syms)
        end
        for s in pairs(syms) do
            out[s] = out[s] or {}
            out[s][insideClosure and "closure" or "direct"] = true
        end
        -- recurse into nested function literals for closure reads
        local nested = {}
        collectClosureBodies(st, nested)
        for _, body in ipairs(nested) do
            collectSymReadsIn(body.statements or {}, out, true)
        end
    end)
end

function collectClosureBodies(st, out)
    local syms = {}
    local function scanExpr(e)
        if type(e) ~= "table" then return end
        if e.kind == Kind.FunctionLiteralExpression then
            out[#out + 1] = e.body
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
    if isKind(st, Kind.AssignmentStatement) then
        for _, r in ipairs(st.rhs) do scanExpr(r) end
    else
        scanExpr(st)
    end
end

function MAT.postProcess(fn, statements)
    -- 1. drop late nil stores (scope-end cleanup noise)
    local protected = {}
    collectSymReadsIn(statements, protected, nil)
    local function dropLateNils(stats)
        local suffixReads = {}
        for i = #stats, 1, -1 do
            local st = stats[i]
            local dropped = false
            if isKind(st, Kind.AssignmentStatement) and #st.lhs == 1
                and isKind(st.lhs[1], Kind.AssignmentVariable)
                and isKind(st.rhs[1], Kind.NilExpression) then
                local sym = st.lhs[1].symbol
                local prot = protected[sym.name]
                if not suffixReads[sym.name] and not (prot and (prot.closure or prot.direct)) then
                    table.remove(stats, i)
                    dropped = true
                end
            end
            if not dropped then
                local syms = {}
                if isKind(st, Kind.AssignmentStatement) then
                    for _, r in ipairs(st.rhs) do collectSymReads(r, syms) end
                    for _, l in ipairs(st.lhs) do
                        if isKind(l, Kind.AssignmentIndexing) then
                            collectSymReads(l.base, syms)
                            collectSymReads(l.index, syms)
                        end
                    end
                elseif isKind(st, Kind.IfStatement) then
                    collectSymReads(st.condition, syms)
                elseif isKind(st, Kind.WhileStatement) then
                    collectSymReads(st.condition, syms)
                elseif isKind(st, Kind.RepeatStatement) then
                    collectSymReads(st.condition, syms)
                elseif isKind(st, Kind.ForStatement) then
                    collectSymReads(st.initialValue, syms)
                    collectSymReads(st.finalValue, syms)
                    if st.incrementBy then collectSymReads(st.incrementBy, syms) end
                elseif isKind(st, Kind.ForInStatement) then
                    for _, e in ipairs(st.expressions or {}) do collectSymReads(e, syms) end
                elseif isKind(st, Kind.LocalVariableDeclaration) then
                    for _, e in ipairs(st.expressions or {}) do collectSymReads(e, syms) end
                elseif isKind(st, Kind.FunctionCallStatement) then
                    collectSymReads(st, syms)
                elseif isKind(st, Kind.ReturnStatement) then
                    for _, a in ipairs(st.args or {}) do collectSymReads(a, syms) end
                end
                for s in pairs(syms) do suffixReads[s.name] = true end
            end
        end
        -- recurse into nested lists
        walkStats(stats, function(st2)
            if isKind(st2, Kind.IfStatement) then
                dropLateNils(st2.body.statements or {})
                for _, ei in ipairs(st2.elseifs or {}) do
                    dropLateNils(ei.body.statements or {})
                end
                if st2.elsebody then dropLateNils(st2.elsebody.statements or {}) end
            elseif isKind(st2, Kind.WhileStatement) then
                dropLateNils(st2.body.statements or {})
            elseif isKind(st2, Kind.RepeatStatement) then
                dropLateNils(st2.body.statements or {})
            elseif isKind(st2, Kind.ForStatement) then
                dropLateNils(st2.body.statements or {})
            elseif isKind(st2, Kind.ForInStatement) then
                dropLateNils(st2.body.statements or {})
            end
        end)
    end
    dropLateNils(statements)

    -- (local hoisting handled centrally by the binding-repair pass)
    return statements
end

------------------------------------------------------------- function driver

function MAT.materializeFunction(M, entryId, fnSet, capVars)
    SS.foldAndOr(M, fnSet)
    local fn = MAT.newFnState(M, entryId, fnSet, capVars)

    -- params & vararg from the entry block
    local entryBlk = M.blocks[entryId]
    do
        local slotParam = {}
        for _, st in ipairs(entryBlk.stats) do
            for _, pair in ipairs(statPairs(st)) do
                if isKind(pair.lhs, Kind.AssignmentIndexing)
                    and isKind(pair.lhs.base, Kind.VariableExpression)
                    and pair.lhs.base.symbol == M.upt
                    and isKind(pair.lhs.index, Kind.VariableExpression)
                    and isKind(pair.rhs, Kind.IndexExpression)
                    and isKind(pair.rhs.base, Kind.VariableExpression)
                    and pair.rhs.base.symbol == M.args
                    and isNumLit(pair.rhs.index) then
                    local rk = regKeyOf(pair.lhs.index, M)
                    if rk then slotParam[keyId(rk)] = pair.rhs.index.value end
                end
            end
        end
        local kept = {}
        for _, st in ipairs(entryBlk.stats) do
            local keepPairs = {}
            for pi, pair in ipairs(statPairs(st)) do
                local consume = false
                if isKind(pair.lhs, Kind.AssignmentVariable) then
                    local rk = regKeyOf(Ast.VariableExpression(pair.lhs.symbol), M)
                    if rk then
                        local kid = keyId(rk)
                        if isKind(pair.rhs, Kind.IndexExpression)
                            and isKind(pair.rhs.base, Kind.VariableExpression)
                            and pair.rhs.base.symbol == M.args
                            and isNumLit(pair.rhs.index) then
                            fn.paramIndex[kid] = pair.rhs.index.value
                            fn.paramKids[pair.rhs.index.value] = kid
                            consume = true
                        elseif slotParam[kid] then
                            fn.paramIndex[kid] = slotParam[kid]
                            fn.paramKids[slotParam[kid]] = kid
                            consume = true
                        elseif isKind(pair.rhs, Kind.FunctionCallExpression)
                            and isKind(pair.rhs.base, Kind.VariableExpression)
                            and pair.rhs.base.symbol == M.alloc then
                            fn.slotVars[kid] = fn.slotVars[kid] or false
                            consume = true
                        elseif isKind(pair.rhs, Kind.VariableExpression)
                            and pair.rhs.symbol == M.args then
                            fn.varargKey = kid
                            consume = true
                        end
                    end
                elseif isKind(pair.lhs, Kind.AssignmentIndexing)
                    and isKind(pair.lhs.base, Kind.VariableExpression)
                    and pair.lhs.base.symbol == M.upt then
                    consume = true -- upvalue param init (or loop-slot junk)
                end
                if not consume then keepPairs[#keepPairs + 1] = pair end
            end
            if #keepPairs > 0 then
                local lhs2, rhs2 = {}, {}
                for _, p2 in ipairs(keepPairs) do
                    lhs2[#lhs2 + 1] = p2.lhs
                    rhs2[#rhs2 + 1] = p2.rhs
                end
                kept[#kept + 1] = Ast.AssignmentStatement(lhs2, rhs2)
            end
        end
        entryBlk.stats = kept
    end

    SS.quickVarScan(fn)
    fn.cfg = SS.computeCfg(M, fnSet, entryId)
    fn.headerInfo = fn.cfg.headers
    for _, h in pairs(fn.headerInfo) do h.done = false end

    local tree = SS.buildTree(fn, entryId, {}, nil, nil)
    if os.getenv("DEOB_DEBUG") then
        local function dumpNodes(nodes, ind)
            for _, nd in ipairs(nodes) do
                if nd.t == "block" then
                    print(ind .. "block " .. tostring(nd.id))
                elseif nd.t == "if" then
                    print(ind .. "if cond@" .. tostring(nd.condBlock))
                    dumpNodes(nd.thenN, ind .. "  ")
                    print(ind .. "else")
                    dumpNodes(nd.elseN, ind .. "  ")
                elseif nd.t == "while" then
                    print(ind .. "while cond@" .. tostring(nd.condBlock))
                    dumpNodes(nd.bodyN, ind .. "  ")
                elseif nd.t == "repeat" then
                    print(ind .. "repeat cond@" .. tostring(nd.condBlock))
                    dumpNodes(nd.bodyN, ind .. "  ")
                elseif nd.t == "for" then
                    print(ind .. "for @" .. tostring(nd.checkBlock))
                    dumpNodes(nd.bodyN, ind .. "  ")
                elseif nd.t == "forin" then
                    print(ind .. "forin @" .. tostring(nd.checkBlock))
                    dumpNodes(nd.bodyN, ind .. "  ")
                elseif nd.t == "return" then
                    print(ind .. "return @" .. tostring(nd.block))
                elseif nd.t == "break" then
                    print(ind .. "break")
                elseif nd.t == "repeatEnd" then
                    print(ind .. "repeatEnd")
                end
            end
        end
        print("=== tree for fn entry " .. tostring(entryId) .. " ===")
        dumpNodes(tree, "  ")
    end

    for k in pairs(fn.varSet0) do
        fn.varSetFinal[k] = true
    end

    local statements = MAT.matNodes(fn, tree)
    statements = MAT.postProcess(fn, statements)

    local params = {}
    local maxIdx = 0
    for i in pairs(fn.paramKids) do
        if i > maxIdx then maxIdx = i end
    end
    for i = 1, maxIdx do
        local kid = fn.paramKids[i]
        if kid then
            params[i] = allocName(fn, kid)
        else
            params[i] = Ast.LocalSymbol("v" .. (fn.vcount + 1))
            fn.vcount = fn.vcount + 1
        end
    end
    return {
        statements = statements,
        params = params,
        vararg = fn.varargKey ~= nil,
    }
end

function MAT.materializeProgram(M)
    local main = MAT.materializeFunction(M, M.startId, M.mainSet, {})
    return main.statements
end


MAT.matExpr = matExpr

return MAT
