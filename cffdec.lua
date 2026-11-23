-- cffdec.lua: true CFF decompiler for the Prometheus cff/compiler.lua output.
-- The Cff step compiles the whole program into register statements executed by
-- a block dispatcher (`while pos do if pos < mid ... end`). This module
-- recovers the block graph from the dispatcher if-tree, parses the pos edges,
-- and partitions the flat block space into per-function CFGs (main + closures).
-- cffstruct.lua rebuilds structured Lua from those CFGs.
--
-- Usage: local C = require("cffdec"); local info = C.analyze(ast)

local Lib = require("lib")
local Ast = require("prometheus.ast")
local Kind = Ast.AstKind

local CffDec = {}

------------------------------------------------------------------ utilities

local function isKind(node, kind)
    return type(node) == "table" and node.kind == kind
end

local function isNumLit(e)
    return isKind(e, Kind.NumberExpression)
end

local function isStrLit(e)
    return isKind(e, Kind.StringExpression)
end

local function symName(sym)
    return tostring(sym.name)
end

-- register identity: a container register local, or a spill-table index R[n]
local function regIdOf(expr, M)
    if not isKind(expr, Kind.VariableExpression) then return nil end
    local sym = expr.symbol
    if M.regSet[sym] then return sym end
    return nil
end

local function spillIdxOf(expr, M)
    if M.spill and isKind(expr, Kind.IndexExpression) then
        local b = expr.base
        if isKind(b, Kind.VariableExpression) and b.symbol == M.spill
            and isNumLit(expr.index) then
            return { spill = true, idx = expr.index.value }
        end
    end
    return nil
end

-- any register-like expression -> identity key
local function regKey(expr, M)
    if not expr then return nil end
    local rid = regIdOf(expr, M)
    if rid then return { reg = rid } end
    local sp = spillIdxOf(expr, M)
    if sp then return { spillidx = sp.idx } end
    return nil
end

------------------------------------------------------------------ machinery

local function matchMachinery(F, M)
    local stats = F.body.statements
    local big = nil
    for _, st in ipairs(stats) do
        if isKind(st, Kind.AssignmentStatement) and #st.lhs >= 8 then
            big = st
            break
        end
    end
    if not big then error("cffdec: machinery assignment not found") end
    M.bigAssign = big
    M.bigLhs = big.lhs
    M.bigRhs = big.rhs

    for i, lhs in ipairs(big.lhs) do
        if not isKind(lhs, Kind.AssignmentVariable) then
            error("cffdec: unexpected lhs kind in machinery assignment")
        end
        local sym = lhs.symbol
        local rhs = big.rhs[i]
        if not rhs then error("cffdec: lhs/rhs length mismatch") end
        M.allSyms[sym] = true

        local r = rhs
        if isKind(r, Kind.FunctionLiteralExpression) then
            local nargs = #r.args
            local lastArg = r.args[nargs]
            local bstats = r.body.statements
            if nargs == 3 and isKind(lastArg, Kind.VarargExpression)
                and bstats[1] and isKind(bstats[1], Kind.IfStatement) then
                M.call = sym
            elseif nargs == 1 and isKind(lastArg, Kind.VarargExpression)
                and bstats[1] and isKind(bstats[1], Kind.ReturnStatement)
                and bstats[1].args[1] and isKind(bstats[1].args[1], Kind.TableConstructorExpression) then
                local tbl = bstats[1].args[1]
                local keyed = tbl.entries[1]
                if os.getenv("DEOB_DEBUG") then
                    print("pack-candidate", sym.name,
                        "keyed:", keyed and keyed.kind or "nil",
                        "keykind:", keyed and keyed.key and keyed.key.kind or "-",
                        "keyval:", keyed and keyed.key and keyed.key.value or "-",
                        "nentries:", #tbl.entries)
                end
                -- pack candidate: `function(...) return {[<count key>] = cnt, ...} end`.
                -- The count entry key may be the string "n" OR a dynamic
                -- expression (machine variants index it through a helper
                -- register); any KeyedTableEntry as the first entry marks the
                -- bookkeeping slot, the rest is the packed vararg spread.
                if isKind(keyed, Kind.KeyedTableEntry) then
                    M.pack = sym
                else
                    M.unknown[#M.unknown + 1] = sym
                end
            elseif nargs == 1 and not isKind(lastArg, Kind.VarargExpression)
                and bstats[1] and isKind(bstats[1], Kind.ReturnStatement)
                and bstats[1].args[1] and isKind(bstats[1].args[1], Kind.FunctionCallExpression) then
                local call = bstats[1].args[1]
                M.unpackPacked = sym
                if isKind(call.base, Kind.VariableExpression) then
                    M.unpackRaw = call.base.symbol
                end
            elseif nargs == 3 and not isKind(lastArg, Kind.VarargExpression)
                and bstats[1] and isKind(bstats[1], Kind.LocalVariableDeclaration)
                and bstats[2] and isKind(bstats[2], Kind.LocalVariableDeclaration)
                and bstats[2].expressions[1]
                and isKind(bstats[2].expressions[1], Kind.FunctionLiteralExpression) then
                local inner = bstats[2].expressions[1]
                if #inner.args == 1 and isKind(inner.args[1], Kind.VarargExpression) then
                    M.ccVararg = sym
                else
                    M.ccByArg[#inner.args] = sym
                end
            elseif nargs == 0 and bstats[1] and isKind(bstats[1], Kind.AssignmentStatement) then
                M.alloc = sym
                local ret = bstats[#bstats]
                if isKind(ret, Kind.ReturnStatement) and ret.args[1]
                    and isKind(ret.args[1], Kind.VariableExpression) then
                    M.curUpvalId = ret.args[1].symbol
                end
                for _, st2 in ipairs(bstats) do
                    if isKind(st2, Kind.AssignmentStatement) then
                        for _, l2 in ipairs(st2.lhs) do
                            if isKind(l2, Kind.AssignmentIndexing)
                                and isKind(l2.base, Kind.VariableExpression) then
                                M.refs = l2.base.symbol
                            end
                        end
                    end
                end
            elseif nargs == 1 and bstats[1] and isKind(bstats[1], Kind.ForStatement) then
                M.proxy = sym
            elseif nargs == 1 and bstats[1] and isKind(bstats[1], Kind.LocalVariableDeclaration)
                and bstats[2] and isKind(bstats[2], Kind.WhileStatement) then
                M.gcfree = sym
            elseif nargs == 1 and bstats[1] and isKind(bstats[1], Kind.AssignmentStatement)
                and isKind(bstats[1].lhs[1], Kind.AssignmentIndexing) then
                M.free = sym
            else
                M.unknown[#M.unknown + 1] = sym
            end
        elseif isKind(r, Kind.TableConstructorExpression) and #r.entries == 0 then
            M.emptyTables[#M.emptyTables + 1] = sym
        elseif isNumLit(r) and r.value == 0 then
            M.zeroSyms[#M.zeroSyms + 1] = sym
        else
            M.unknown[#M.unknown + 1] = sym
        end
    end

    -- container function: 5 params, body has the dispatcher while
    for i, lhs in ipairs(big.lhs) do
        local r = big.rhs[i]
        if isKind(r, Kind.FunctionLiteralExpression) and #r.args == 5 then
            for _, st in ipairs(r.body.statements) do
                if isKind(st, Kind.WhileStatement) then
                    M.container = r
                    M.containerSym = lhs.symbol
                    break
                end
            end
        end
    end
    if not M.container then error("cffdec: container function not found") end
    if os.getenv("DEOB_MACH_DBG") then
        local nm = function(s) return s and s.name or "-" end
        print("[mach] call=" .. nm(M.call) .. " pack=" .. nm(M.pack)
            .. " unpack=" .. nm(M.unpackPacked) .. " ccVararg=" .. nm(M.ccVararg)
            .. " alloc=" .. nm(M.alloc) .. " proxy=" .. nm(M.proxy)
            .. " free=" .. nm(M.free) .. " gcfree=" .. nm(M.gcfree)
            .. " unknown=" .. #M.unknown)
        for _, s2 in ipairs(M.unknown) do print("[mach] unknown:", s2.name) end
    end

    local cargs = M.container.args
    M.pos = cargs[1].symbol
    M.args = cargs[2].symbol
    M.cu = cargs[3].symbol
    M.gc = cargs[4].symbol
    M.env = cargs[5].symbol

    -- startBlockId from the outer return; also match F's param roles via the
    -- call-site argument shapes (params are shuffled, args are descriptive)
    for _, st in ipairs(stats) do
        if isKind(st, Kind.ReturnStatement) and st.args[1]
            and isKind(st.args[1], Kind.FunctionCallExpression) then
            local outer = st.args[1]
            if isKind(outer.base, Kind.FunctionCallExpression)
                and isKind(outer.base.base, Kind.VariableExpression)
                and outer.base.base.symbol == M.ccVararg
                and isNumLit(outer.base.args[1]) then
                M.startId = outer.base.args[1].value
            end
            local F2 = isKind(outer.base, Kind.FunctionCallExpression)
                and outer.base.base or nil

        end
    end
    if not M.startId then error("cffdec: start block id not found") end

    -- container body locals: spill table + registers + return var
    local cstats = M.container.body.statements
    for _, st in ipairs(cstats) do
        if isKind(st, Kind.LocalVariableDeclaration) then
            if #st.expressions == 1 and isKind(st.expressions[1], Kind.TableConstructorExpression) then
                M.spill = st.symbols[1]
            elseif #st.expressions == 0 then
                for _, s in ipairs(st.symbols) do
                    M.regSyms[#M.regSyms + 1] = s
                    M.regSet[s] = true
                end
            end
        end
    end
    for _, st in ipairs(cstats) do
        if isKind(st, Kind.ReturnStatement) and st.args[1]
            and isKind(st.args[1], Kind.FunctionCallExpression)
            and isKind(st.args[1].args[1], Kind.VariableExpression) then
            local rsym = st.args[1].args[1].symbol
            if M.regSet[rsym] then
                M.ret = rsym
                M.regSet[rsym] = nil
                for j, s in ipairs(M.regSyms) do
                    if s == rsym then table.remove(M.regSyms, j) break end
                end
            end
        end
    end
    if not M.ret then error("cffdec: return var not found") end

    if not M.refs and #M.emptyTables > 0 then
        M.refs = M.emptyTables[1]
    end
    for _, sym in ipairs(M.emptyTables) do
        if sym ~= M.refs then M.upt = sym end
    end
    if not M.upt then error("cffdec: upvalues table not found") end
end

------------------------------------------------------------------ dispatcher leaves

local function isPosCompare(cond, M)
    if not (isKind(cond, Kind.LessThanExpression) or isKind(cond, Kind.GreaterThanExpression)) then
        return nil
    end
    local l, r = cond.lhs, cond.rhs
    local function posSide(e)
        return isKind(e, Kind.VariableExpression) and e.symbol == M.pos
    end
    if isKind(cond, Kind.LessThanExpression) and posSide(l) and isNumLit(r) then
        return { op = "<", bound = r.value }
    end
    if isKind(cond, Kind.GreaterThanExpression) and posSide(r) and isNumLit(l) then
        return { op = "<", bound = l.value }
    end
    if isKind(cond, Kind.GreaterThanExpression) and posSide(l) and isNumLit(r) then
        return { op = ">", bound = r.value }
    end
    return nil
end

-- the if-tree partitions the sorted id list; bounds are midpoints between
-- adjacent ids, so every leaf interval contains exactly one known id.
-- All comparison bounds are recorded: every bound is (id_i + id_i+1) / 2 of
-- adjacent sorted ids, which lets us derive block ids that never appear as
-- pos targets (dead-linked blocks) by chain propagation.
local function collectLeavesRobust(block, out, M)
    M.bounds = M.bounds or {}
    local function walk(blk, lo, hi)
        local dispIf, cmp
        for _, st in ipairs(blk.statements) do
            if isKind(st, Kind.IfStatement) then
                local c = isPosCompare(st.condition, M)
                if c then dispIf, cmp = st, c break end
            end
        end
        if not dispIf then
            table.insert(out, { block = blk, lo = lo, hi = hi })
            return
        end
        local bound = cmp.bound
        M.bounds[#M.bounds + 1] = bound
        local tLo, tHi, elseLo, elseHi
        if cmp.op == "<" then
            tLo, tHi, elseLo, elseHi = lo, bound, bound, hi
        else
            tLo, tHi, elseLo, elseHi = bound, hi, lo, bound
        end
        walk(dispIf.body, tLo, tHi)
        local curLo, curHi = elseLo, elseHi
        for _, eif in ipairs(dispIf.elseifs or {}) do
            local c2 = isPosCompare(eif.condition, M)
            if not c2 then error("cffdec: non-pos elseif in dispatcher") end
            M.bounds[#M.bounds + 1] = c2.bound
            if c2.op == "<" then
                walk(eif.body, curLo, c2.bound)
                curLo = c2.bound
            else
                walk(eif.body, c2.bound, curHi)
                curHi = c2.bound
            end
        end
        if dispIf.elsebody then
            walk(dispIf.elsebody, curLo, curHi)
        end
    end
    walk(block, -math.huge, math.huge)
end

------------------------------------------------------------------ edge parsing

-- split a leaf's statements into (bodyStats, edge). Pos writes are resolved
-- SEQUENTIALLY with in-block defs, because the numeric-for check routes via
-- temp registers holding block ids:
--   pos = t1 and t2 ; pos = pos or t3   (t2/t3 = INNER/FINAL ids)
-- Recognized shapes (operands may be literals or temp regs holding literals):
--   pos = N                 -> goto
--   pos = nil               -> exit
--   pos = c and A or B      -> cond
--   pos = c and A ; pos = pos or B -> forcond
--   pos = <reg>             -> nested-dance restore (dropped)
local function parseEdge(stats, M)
    local hasPos = false
    for _, st in ipairs(stats) do
        if isKind(st, Kind.AssignmentStatement) then
            for _, l in ipairs(st.lhs) do
                if isKind(l, Kind.AssignmentVariable) and l.symbol == M.pos then
                    hasPos = true
                end
            end
        end
    end
    if not hasPos then
        return { stats = stats, edge = nil }
    end

    local defs = {}
    local function regKeyStr(e)
        local rk = regKey(e, M)
        if not rk then return nil end
        if rk.reg then return "R" .. tostring(rk.reg) end
        return "S" .. tostring(rk.spillidx)
    end

    local function resolveVal(e)
        if isNumLit(e) then return e.value end
        if isKind(e, Kind.VariableExpression) then
            local k = regKeyStr(e)
            if k then
                local d = defs[k]
                if d and isNumLit(d) then return d.value end
            end
        end
        return nil
    end

    local edge, pending, sawRestore = nil, nil, false
    local rest = {}

    for _, st in ipairs(stats) do
        local posHere = false
        local lhs2, rhs2 = {}, {}
        if isKind(st, Kind.AssignmentStatement) then
            for li, l in ipairs(st.lhs) do
                local isPos = isKind(l, Kind.AssignmentVariable) and l.symbol == M.pos
                if isPos then
                    posHere = true
                    local r = st.rhs[li]
                    local v = resolveVal(r)
                    if v then
                        edge = { type = "goto", t = v }
                    elseif isKind(r, Kind.NilExpression) then
                        edge = { type = "exit" }
                    elseif isKind(r, Kind.OrExpression) and isKind(r.rhs, Kind.NumberExpression)
                        and isKind(r.lhs, Kind.AndExpression) then
                        local A = resolveVal(r.lhs.rhs)
                        local B = resolveVal(r.rhs)
                        if A and B then
                            edge = { type = "cond", c = r.lhs.lhs, A = A, B = B }
                        else
                            error("cffdec: unresolved cond targets")
                        end
                    elseif isKind(r, Kind.AndExpression) then
                        local A = resolveVal(r.rhs)
                        if A then
                            pending = { c = r.lhs, A = A }
                        else
                            error("cffdec: unresolved for-step-1 target")
                        end
                    elseif isKind(r, Kind.OrExpression)
                        and isKind(r.lhs, Kind.VariableExpression)
                        and r.lhs.symbol == M.pos then
                        local B = resolveVal(r.rhs)
                        if B and pending then
                            edge = { type = "forcond", c = pending.c, A = pending.A, B = B }
                            pending = nil
                        else
                            error("cffdec: unresolved for-step-2 target")
                        end
                    else
                        sawRestore = true -- restore boilerplate: drop pair
                    end
                else
                    lhs2[#lhs2 + 1] = l
                    rhs2[#rhs2 + 1] = st.rhs[li]
                end
            end
            -- update defs AFTER this statement's pos pairs are resolved
            for li, l in ipairs(st.lhs) do
                if isKind(l, Kind.AssignmentVariable) and l.symbol ~= M.pos then
                    local k = regKeyStr(Ast.VariableExpression(l.symbol))
                    if k then defs[k] = st.rhs[li] end
                end
            end
        end
        if not posHere then
            rest[#rest + 1] = st
        elseif #lhs2 > 0 then
            rest[#rest + 1] = Ast.AssignmentStatement(lhs2, rhs2)
        end
    end

    if not edge then
        return { stats = stats, edge = nil, restores = sawRestore }
    end
    return { stats = rest, edge = edge }
end

------------------------------------------------------------------ analysis

function CffDec.analyze(ast)
    local M = {
        allSyms = {},
        unknown = {},
        emptyTables = {},
        zeroSyms = {},
        regSyms = {},
        regSet = {},
        ccByArg = {},
        ccSet = {},
        blocks = {},
        idSet = {},
    }

    local stats = ast.body.statements
    local F
    for _, st in ipairs(stats) do
        if isKind(st, Kind.ReturnStatement) and st.args[1]
            and isKind(st.args[1], Kind.FunctionCallExpression)
            and isKind(st.args[1].base, Kind.FunctionLiteralExpression) then
            F = st.args[1].base
            break
        end
    end
    if not F then error("cffdec: machinery function not found (no return f(...) at top)") end
    if #F.args < 11 then
        error("cffdec: machinery function has too few params: " .. #F.args)
    end

    -- match F's parameter roles via the call-site argument shapes
    for _, st in ipairs(stats) do
        if isKind(st, Kind.ReturnStatement) and st.args[1]
            and isKind(st.args[1], Kind.FunctionCallExpression)
            and st.args[1].base == F then
            for ai, argExpr in ipairs(st.args[1].args) do
                local psym = F.args[ai] and F.args[ai].symbol
                if psym then
                    M.fParamSyms = M.fParamSyms or {}
                    M.fParamSyms[psym] = true
                    if isKind(argExpr, Kind.GlobalVariableExpression) then
                        local n2 = argExpr.name
                        if n2 == "select" then M.selectSym = psym end
                        if n2 == "tonumber" then M.tonumberSym = psym end
                        if n2 == "error" then M.errorSym = psym end
                    end
                end
            end
        end
    end

    matchMachinery(F, M)

    local cstats = M.container.body.statements
    local dispWhile
    for _, st in ipairs(cstats) do
        if isKind(st, Kind.WhileStatement) and isKind(st.condition, Kind.VariableExpression)
            and st.condition.symbol == M.pos then
            dispWhile = st
            break
        end
    end
    if not dispWhile then error("cffdec: dispatcher while not found") end

    local leaves = {}
    collectLeavesRobust(dispWhile.body, leaves, M)

    for _, sym in pairs(M.ccByArg) do M.ccSet[sym] = true end
    if M.ccVararg then M.ccSet[M.ccVararg] = true end

    -- pass 1: gather all known ids (pos targets + closure entry ids ONLY --
    -- arbitrary numeric constants must not enter the id set)
    local function collectIdsFromStat(st)
        if isKind(st, Kind.AssignmentStatement) then
            for li, l in ipairs(st.lhs) do
                if isKind(l, Kind.AssignmentVariable) and l.symbol == M.pos then
                    local r = st.rhs[li]
                    if isNumLit(r) then
                        M.idSet[r.value] = true
                    elseif isKind(r, Kind.OrExpression) and isKind(r.rhs, Kind.NumberExpression)
                        and isKind(r.lhs, Kind.AndExpression) and isNumLit(r.lhs.rhs) then
                        M.idSet[r.lhs.rhs.value] = true
                        M.idSet[r.rhs.value] = true
                    elseif isKind(r, Kind.AndExpression) and isNumLit(r.rhs) then
                        M.idSet[r.rhs.value] = true
                    elseif isKind(r, Kind.OrExpression) and isNumLit(r.rhs)
                        and isKind(r.lhs, Kind.VariableExpression) and r.lhs.symbol == M.pos then
                        M.idSet[r.rhs.value] = true
                    end
                end
            end
            for _, r in ipairs(st.rhs) do
                if isKind(r, Kind.FunctionCallExpression)
                    and isKind(r.base, Kind.VariableExpression)
                    and M.ccSet[r.base.symbol]
                    and isNumLit(r.args[1]) then
                    M.idSet[r.args[1].value] = true
                end
            end
        end
    end
    for _, leaf in ipairs(leaves) do
        for _, st in ipairs(leaf.block.statements) do
            collectIdsFromStat(st)
        end
    end
    M.idSet[M.startId] = true

    -- derive block ids that never appear as pos targets: every dispatcher
    -- bound is the midpoint of two adjacent sorted ids, so the sorted id
    -- chain satisfies id_i + id_i+1 = 2 * bound_i. Propagate from known ids.
    do
        local bounds = M.bounds or {}
        table.sort(bounds)
        local ub, prev = {}, nil
        for _, b in ipairs(bounds) do
            if b ~= prev then ub[#ub + 1] = b end
            prev = b
        end
        local n = #ub + 1
        local chain = {}
        for i = 1, n do chain[i] = false end -- false = unknown
        local known = {}
        for id in pairs(M.idSet) do known[id] = true end
        -- place known ids into chain slots by bound-order intervals
        local function slotOf(id)
            local s = 1
            for i, b in ipairs(ub) do
                if id > b then s = i + 1 else break end
            end
            return s
        end
        local placed = {}
        for id in pairs(known) do
            local s = slotOf(id)
            if placed[s] and placed[s] ~= id then
                error("cffdec: id slot conflict at " .. s .. ": " ..
                    tostring(placed[s]) .. " vs " .. tostring(id))
            end
            placed[s] = id
            chain[s] = true
        end
        -- propagate within each maximal unknown run: id_i + id_{i+1} =
        -- 2 * bound_i, so a known value at either end derives the whole run
        for s = 1, n do
            if not chain[s] then
                -- find run [a..b] of unknowns; a-1 and b2+1 are known edges
                local a = s
                while a > 1 and not chain[a] do a = a - 1 end
                local b2 = s
                while b2 < n and not chain[b2] do b2 = b2 + 1 end
                local leftOK = chain[a] and placed[a]
                local rightOK = chain[b2] and placed[b2]
                local vals, ok = {}, true
                if leftOK and rightOK then
                    vals[a] = placed[a]
                    for k = a, b2 - 1 do
                        vals[k + 1] = 2 * ub[k] - vals[k]
                    end
                    if vals[b2] ~= placed[b2] then ok = false end
                elseif leftOK then
                    vals[a] = placed[a]
                    for k = a, b2 - 1 do
                        vals[k + 1] = 2 * ub[k] - vals[k]
                    end
                elseif rightOK then
                    vals[b2] = placed[b2]
                    for k = b2 - 1, a, -1 do
                        vals[k] = 2 * ub[k] - vals[k + 1]
                    end
                else
                    ok = false
                end
                if ok then
                    for k = a, b2 do
                        if not chain[k] then
                            chain[k] = true
                            placed[k] = vals[k]
                            M.idSet[vals[k]] = true
                        end
                    end
                end
                s = b2
            end
        end
    end

    -- pass 2: pin each leaf to its id and parse the edge
    for _, leaf in ipairs(leaves) do
        local found, count = nil, 0
        for id in pairs(M.idSet) do
            if id > leaf.lo and id <= leaf.hi then
                found = id
                count = count + 1
            end
        end
        if count ~= 1 then
            error("cffdec: cannot pin leaf to id (count=" .. count ..
                ", interval=[" .. tostring(leaf.lo) .. "," .. tostring(leaf.hi) .. "))")
        end
        local parsed = parseEdge(leaf.block.statements, M)
        M.blocks[found] = {
            id = found,
            stats = parsed.stats,
            edge = parsed.edge,
        }
    end
    if not M.blocks[M.startId] then
        error("cffdec: start block id has no leaf: " .. tostring(M.startId))
    end

    -- 3. closure calls + CFG partitioning
    M.ccalls = {}
    local function scanClosureCalls()
        for id, blk in pairs(M.blocks) do
            for _, st in ipairs(blk.stats) do
                if isKind(st, Kind.AssignmentStatement) then
                    for _, r in ipairs(st.rhs) do
                        if isKind(r, Kind.FunctionCallExpression)
                            and isKind(r.base, Kind.VariableExpression)
                            and M.ccSet[r.base.symbol]
                            and isNumLit(r.args[1]) then
                            local entries = {}
                            if isKind(r.args[2], Kind.TableConstructorExpression) then
                                for _, en in ipairs(r.args[2].entries) do
                                    entries[#entries + 1] = en.value
                                end
                            end
                            M.ccalls[#M.ccalls + 1] = {
                                id = r.args[1].value,
                                entries = entries,
                                env = r.args[3],
                                block = id,
                            }
                            M.idSet[r.args[1].value] = true
                        end
                    end
                end
            end
        end
    end

    local function bfs(entry, claimed)
        local set, queue = {}, { entry }
        while #queue > 0 do
            local id = table.remove(queue)
            if not set[id] and M.blocks[id] and not claimed[id] then
                set[id] = true
                local e = M.blocks[id].edge
                if e then
                    if e.type == "goto" then queue[#queue + 1] = e.t
                    elseif e.type == "cond" or e.type == "forcond" then
                        queue[#queue + 1] = e.A
                        queue[#queue + 1] = e.B
                    end
                end
            end
        end
        return set
    end

    -- iterate: find closure ids, make sure their blocks exist (leaf pinning
    -- already covers them since ids were collected before pinning)
    scanClosureCalls()

    M.mainSet = bfs(M.startId, {})
    local claimed = {}
    for id in pairs(M.mainSet) do claimed[id] = true end
    M.fnSets = {}
    M.fnEntries = {}
    local fnIds = {}
    for _, call in ipairs(M.ccalls) do
        if not claimed[call.id] and M.blocks[call.id] then
            fnIds[call.id] = true
        end
    end
    for id in pairs(fnIds) do
        local set = bfs(id, claimed)
        for bid in pairs(set) do claimed[bid] = true end
        M.fnSets[id] = set
        M.fnEntries[#M.fnEntries + 1] = id
    end

    M.callFor = {}
    for _, call in ipairs(M.ccalls) do
        M.callFor[call.id] = call
    end

    return M
end

CffDec.isKind = isKind
CffDec.isNumLit = isNumLit
CffDec.isStrLit = isStrLit
CffDec.regKey = regKey
CffDec.symName = symName

return CffDec
