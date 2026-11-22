-- cffstruct.lua: rebuilds structured Lua from the CFF block graph recovered
-- by cffdec.lua. Pipeline per function CFG:
--   1. fold and/or expression blocks back into single conditional edges
--   2. compute dominators / back edges / loop headers
--   3. build a region tree (if/while/repeat/for/forin/break/return)
--   4. materialize registers into named locals, dropping all machinery
--   5. drop dead nil stores, hoist local declarations, emit AST

local Ast = require("prometheus.ast")
local Kind = Ast.AstKind
local CffDec = require("cffdec")

local isKind = CffDec.isKind
local isNumLit = CffDec.isNumLit
local isStrLit = CffDec.isStrLit

local SS = {}

------------------------------------------------------------- helpers

local function regKeyOf(expr, M)
    return CffDec.regKey(expr, M)
end

local function keyId(k)
    if k == nil then return nil end
    if k.reg then return "R" .. tostring(k.reg) end
    if k.spillidx then return "S" .. tostring(k.spillidx) end
    return nil
end

local CLONE_SKIP = { scope = true, parent = true, parents = true,
    sourceSpan = true, source = true }
local function cloneExpr(e, seen)
    if type(e) ~= "table" then return e end
    seen = seen or {}
    if seen[e] then return seen[e] end
    local c = {}
    seen[e] = c
    for k, v in pairs(e) do
        if CLONE_SKIP[k] then
            -- drop parser back-references (scope chains are cyclic)
        elseif type(v) == "table" and k ~= "symbol" then
            c[k] = cloneExpr(v, seen)
        elseif type(v) ~= "function" then
            c[k] = v
        end
    end
    return c
end

local function isIdentName(s)
    return type(s) == "string" and s:match("^[A-Za-z_][A-Za-z0-9_]*$") ~= nil
end

-- split an assignment statement into (lhs, rhs) pairs
local function statPairs(st)
    local out = {}
    if isKind(st, Kind.AssignmentStatement) then
        for i, l in ipairs(st.lhs) do
            out[#out + 1] = { lhs = l, rhs = st.rhs[i] }
        end
    end
    return out
end

------------------------------------------------------------- and/or fold

-- Fold and/or expression dances into compound expressions:
--   P: [res = L]  edge=cond(L, B1, MERGE);  B1: [res = RHS] -> MERGE
--     => P: [res = (L and RHS)], P.edge = goto(MERGE), delete B1   (AND)
--   P: [res = L]  edge=cond(L, MERGE, B1);  B1: [res = RHS] -> MERGE
--     => P: [res = (L or RHS)],  P.edge = goto(MERGE), delete B1   (OR)
local function foldAndOr(M, set)
    for _ = 1, 40 do
        local folded = false
        for id in pairs(set) do
            local P = M.blocks[id]
            if P and P.edge and P.edge.type == "cond" then
                local e = P.edge
                local b1Id, mergeId, isAnd
                local R1 = M.blocks[e.A]
                if R1 and R1.edge and R1.edge.type == "goto" and R1.edge.t == e.B
                    and e.B ~= id and e.A ~= id then
                    b1Id, mergeId, isAnd = e.A, e.B, true
                else
                    local R2 = M.blocks[e.B]
                    if R2 and R2.edge and R2.edge.type == "goto" and R2.edge.t == e.A
                        and e.A ~= id and e.B ~= id then
                        b1Id, mergeId, isAnd = e.B, e.A, false
                    end
                end
                if b1Id then
                    local B1 = M.blocks[b1Id]
                    local condReg = isKind(e.c, Kind.VariableExpression)
                        and regKeyOf(e.c, M) or nil
                    -- find the res-copy in P: (r_res = Var(condReg))
                    local copyIdx, copyPi, resSym
                    for i, st in ipairs(P.stats) do
                        for pi, pair in ipairs(statPairs(st)) do
                            if isKind(pair.lhs, Kind.AssignmentVariable)
                                and isKind(pair.rhs, Kind.VariableExpression)
                                and condReg
                                and keyId(regKeyOf(pair.rhs, M)) == keyId(condReg) then
                                copyIdx, copyPi = i, pi
                                resSym = pair.lhs.symbol
                            end
                        end
                    end
                    if copyIdx then
                        -- classify B1: the res-copy, nil cleanups, and pure
                        -- temp defs feeding the copy may move into P
                        local resRhs, ok = nil, true
                        local movers = {}
                        -- registers already defined in P before the copy: a
                        -- moved def of one of them would land AFTER that def
                        -- and clobber the value the copy reads (the machine
                        -- recycles registers across or-chain arms, e.g. N
                        -- holding "e" in P and junk in B1)
                        local pDefs = {}
                        for pi2 = 1, copyIdx - 1 do
                            local pst = P.stats[pi2]
                            if isKind(pst, Kind.AssignmentStatement) then
                                for _, pr2 in ipairs(statPairs(pst)) do
                                    if isKind(pr2.lhs, Kind.AssignmentVariable) then
                                        local rk2 = regKeyOf(Ast.VariableExpression(pr2.lhs.symbol), M)
                                        if rk2 then pDefs[keyId(rk2)] = true end
                                    end
                                end
                            end
                        end
                        for _, st in ipairs(B1.stats) do
                            local matched = false
                            for pi, pair in ipairs(statPairs(st)) do
                                if isKind(pair.lhs, Kind.AssignmentVariable)
                                    and pair.lhs.symbol == resSym then
                                    if resRhs then ok = false end
                                    resRhs = pair.rhs
                                    matched = true
                                end
                            end
                            if not matched then
                                for pi, pair in ipairs(statPairs(st)) do
                                    if isKind(pair.lhs, Kind.AssignmentVariable) then
                                        local rk = regKeyOf(Ast.VariableExpression(pair.lhs.symbol), M)
                                        local kid = rk and keyId(rk) or nil
                                        local isTemp = kid and not fnTempCheck(M, kid)
                                        if isTemp and pair.rhs
                                            and rhsIsPure(pair.rhs) then
                                            if kid and pDefs[kid] then
                                                -- moving would clobber P's
                                                -- existing def of this register
                                                ok = false
                                            else
                                                movers[#movers + 1] = pair
                                            end
                                        elseif isKind(pair.rhs, Kind.NilExpression) then
                                            -- cleanup: dropped
                                        else
                                            ok = false
                                        end
                                    else
                                        ok = false
                                    end
                                end
                                if #statPairs(st) == 0 then ok = false end
                            end
                        end
                        if ok and resRhs and not isKind(resRhs, Kind.NilExpression) then
                            if os.getenv("DEOB_FOLD_DBG") then
                                print("[fold] P=" .. tostring(id) .. " B1=" .. tostring(b1Id)
                                    .. " merge=" .. tostring(mergeId)
                                    .. " res=" .. tostring(resSym and resSym.name)
                                    .. " isAnd=" .. tostring(isAnd)
                                    .. " rhs=" .. tostring(resRhs.kind)
                                    .. " copyIdx=" .. tostring(copyIdx))
                            end
                            -- the left operand is the CONDITION register (the
                            -- copy statement reads it: res = Var(condReg)) —
                            -- NOT the res register: the machine computes the
                            -- or/and into a scratch res and copies the tested
                            -- register (`T = UC; cond(UC) ... => T = UC or RHS`)
                            local lhsExpr = isKind(e.c, Kind.VariableExpression)
                                and cloneExpr(e.c) or Ast.VariableExpression(resSym)
                            local combined = isAnd
                                and Ast.AndExpression(lhsExpr, cloneExpr(resRhs))
                                or Ast.OrExpression(lhsExpr, cloneExpr(resRhs))
                            -- splice the movers before the copy position
                            local insPos = copyIdx
                            for _, mv in ipairs(movers) do
                                table.insert(P.stats, insPos,
                                    Ast.AssignmentStatement(
                                        { Ast.AssignmentVariable(mv.lhs.symbol) },
                                        { cloneExpr(mv.rhs) }))
                                insPos = insPos + 1
                            end
                            -- rewrite the copy statement with the combined expr
                            local st = P.stats[insPos]
                            local newLhs, newRhs = {}, {}
                            for j, l in ipairs(st.lhs) do
                                if j == copyPi then
                                    newLhs[#newLhs + 1] = l
                                    newRhs[#newRhs + 1] = combined
                                else
                                    newLhs[#newLhs + 1] = l
                                    newRhs[#newRhs + 1] = st.rhs[j]
                                end
                            end
                            P.stats[insPos] = Ast.AssignmentStatement(newLhs, newRhs)
                            P.edge = { type = "goto", t = mergeId }
                            set[b1Id] = nil
                            M.blocks[b1Id] = nil
                            folded = true
                        end
                    end
                end
            end
        end
        if not folded then break end
    end
end

-- helper: is a register key a variable or machinery symbol (not a temp)?
function fnTempCheck(M, kid)
    if type(kid) == "string" and kid:sub(1, 1) == "S" then return false end
    return false -- register symbols are all temps unless var analysis says otherwise
end

function rhsIsPure(e)
    if type(e) ~= "table" then return true end
    local k = e.kind
    if k == Kind.FunctionCallExpression or k == Kind.VarargExpression then
        return false
    end
    for _, f in ipairs({ "lhs", "rhs", "base", "index", "expression" }) do
        local c = e[f]
        if type(c) == "table" and c.kind and not rhsIsPure(c) then
            return false
        end
    end
    if e.args then
        for _, a in ipairs(e.args) do
            if type(a) == "table" and not rhsIsPure(a) then return false end
        end
    end
    if e.entries then
        for _, en in ipairs(e.entries) do
            if en.value and not rhsIsPure(en.value) then return false end
        end
    end
    return true
end

------------------------------------------------------------- CFG analysis

local function computeCfg(M, set, entry)
    local succs, preds = {}, {}
    for id in pairs(set) do
        succs[id], preds[id] = {}, {}
    end
    for id in pairs(set) do
        local e = M.blocks[id].edge
        if e then
            local tgts
            if e.type == "goto" then tgts = { e.t }
            elseif e.type == "cond" or e.type == "forcond" then tgts = { e.A, e.B } end
            for _, t in ipairs(tgts or {}) do
                if set[t] then
                    succs[id][t] = true
                    preds[t][id] = true
                end
            end
        end
    end
    local reach = {}
    local q = { entry }
    while #q > 0 do
        local id = table.remove(q)
        if not reach[id] then
            reach[id] = true
            for s in pairs(succs[id]) do q[#q + 1] = s end
        end
    end
    local all = {}
    for id in pairs(reach) do all[#all + 1] = id end
    local dom = {}
    for _, id in ipairs(all) do
        dom[id] = {}
        for _, d in ipairs(all) do dom[id][d] = true end
    end
    dom[entry] = { [entry] = true }
    local changed = true
    while changed do
        changed = false
        for _, id in ipairs(all) do
            if id ~= entry then
                local newd = nil
                for p in pairs(preds[id]) do
                    if reach[p] and dom[p] then
                        if not newd then
                            newd = {}
                            for d in pairs(dom[p]) do newd[d] = true end
                        else
                            for d in pairs(newd) do
                                if not dom[p][d] then newd[d] = nil end
                            end
                        end
                    end
                end
                if newd then
                    newd[id] = true
                    for d in pairs(newd) do
                        if not dom[id][d] then
                            dom[id] = newd
                            changed = true
                            break
                        end
                    end
                    for d in pairs(dom[id]) do
                        if not newd[d] then
                            dom[id] = newd
                            changed = true
                            break
                        end
                    end
                end
            end
        end
    end
    local headers = {}
    for _, t in ipairs(all) do
        for h in pairs(succs[t]) do
            if dom[t] and dom[t][h] then
                headers[h] = headers[h] or { backs = {} }
                headers[h].backs[t] = true
            end
        end
    end
    local predsOf = preds
    for h, info in pairs(headers) do
        local body = { [h] = true }
        local stack = {}
        for t in pairs(info.backs) do
            if t ~= h then stack[#stack + 1] = t end
        end
        while #stack > 0 do
            local n = table.remove(stack)
            if not body[n] then
                body[n] = true
                for p in pairs(predsOf[n]) do stack[#stack + 1] = p end
            end
        end
        -- restrict to nodes dominated by the header: plain reverse
        -- reachability over-approximates for loops nested in other loops
        for n in pairs(body) do
            if n ~= h and not (dom[n] and dom[n][h]) then
                body[n] = nil
            end
        end
        info.body = body
    end
    return { succs = succs, preds = preds, reach = reach, dom = dom, headers = headers }
end

------------------------------------------------------------- reachability (limited)

local function reachSet(fn, fromId, limitSet)
    local seen = {}
    local q = { fromId }
    while #q > 0 do
        local id = table.remove(q)
        if not seen[id] then
            seen[id] = true
            local e = fn.M.blocks[id].edge
            if e then
                local tgts
                if e.type == "goto" then tgts = { e.t }
                elseif e.type == "cond" or e.type == "forcond" then tgts = { e.A, e.B } end
                for _, t in ipairs(tgts or {}) do
                    if fn.set[t] and not fn.visited[t] and (not limitSet or limitSet[t] or true) then
                        q[#q + 1] = t
                    end
                end
            end
        end
    end
    return seen
end

------------------------------------------------------------- function context

local function newFn(M, entryId, set, capVars)
    local fn = {
        M = M, entry = entryId, set = set,
        cfg = nil,
        visited = {},
        headerInfo = {},      -- headerId -> {kind=..., ...}
        machinery = {},       -- regKey(keyId) -> true
        varSet0 = {},         -- conservative variable registers (keyIds)
        varSet = {},          -- final variables (keyIds)
        paramKeys = {},       -- ordered param keyIds
        paramIndex = {},      -- keyId -> arg index
        varargKey = nil,
        varargSelect = nil,   -- for closures: select(i, ...) index
        slotVars = {},        -- keyId -> name
        capVars = capVars or {}, -- uid -> name (closure captures)
        params = {},          -- ordered param symbols
        nameOf = {},          -- keyId -> symbol
        vcount = 0,
        tree = nil,
        pendingErr = nil,
    }
    return fn
end

-- conservative variable detection: upward-exposed reads + multi-block writes
local function quickVarScan(fn)
    local M = fn.M
    local readBeforeWrite, writeBlocks = {}, {}
    for id in pairs(fn.set) do
        local blk = M.blocks[id]
        local seenW = {}
        for _, st in ipairs(blk.stats) do
            for _, pair in ipairs(statPairs(st)) do
                -- rhs reads
                local reads = {}
                collectRegReads(fn, pair.rhs, reads)
                for k in pairs(reads) do
                    if not seenW[k] then readBeforeWrite[k] = true end
                end
                -- lhs writes
                if isKind(pair.lhs, Kind.AssignmentVariable) then
                    local rk = regKeyOf(Ast.VariableExpression(pair.lhs.symbol), M)
                    if rk then
                        local kid = keyId(rk)
                        seenW[kid] = true
                        writeBlocks[kid] = (writeBlocks[kid] or 0) + 1
                    end
                elseif isKind(pair.lhs, Kind.AssignmentIndexing)
                    and isKind(pair.lhs.base, Kind.VariableExpression)
                    and pair.lhs.base.symbol == M.spill
                    and isNumLit(pair.lhs.index) then
                    local kid = "S" .. tostring(pair.lhs.index.value)
                    seenW[kid] = true
                    writeBlocks[kid] = (writeBlocks[kid] or 0) + 1
                end
            end
        end
    end
    for k in pairs(readBeforeWrite) do fn.varSet0[k] = true end
    for k, n in pairs(writeBlocks) do
        if n >= 2 then fn.varSet0[k] = true end
    end
end

-- collect register keys read by an expression or statement
function collectRegReads(fn, e, out)
    if type(e) ~= "table" then return end
    local M = fn.M
    local k = e.kind
    if k == Kind.AssignmentStatement then
        for _, r in ipairs(e.rhs) do collectRegReads(fn, r, out) end
        for _, l in ipairs(e.lhs) do
            if isKind(l, Kind.AssignmentIndexing) then
                collectRegReads(fn, l.base, out)
                collectRegReads(fn, l.index, out)
            end
        end
        return
    end
    if k == Kind.VariableExpression then
        local rk = regKeyOf(e, M)
        if rk then out[keyId(rk)] = true end
    elseif k == Kind.IndexExpression then
        if isKind(e.base, Kind.VariableExpression) and e.base.symbol == M.spill
            and isNumLit(e.index) then
            out["S" .. tostring(e.index.value)] = true
        end
        collectRegReads(fn, e.base, out)
        collectRegReads(fn, e.index, out)
    elseif k == Kind.FunctionCallExpression then
        collectRegReads(fn, e.base, out)
        for _, a in ipairs(e.args) do collectRegReads(fn, a, out) end
    elseif k == Kind.NotExpression or k == Kind.LenExpression or k == Kind.NegateExpression then
        collectRegReads(fn, e.rhs, out)
    elseif e.lhs ~= nil and e.rhs ~= nil then
        collectRegReads(fn, e.lhs, out)
        collectRegReads(fn, e.rhs, out)
    elseif k == Kind.TableConstructorExpression then
        for _, en in ipairs(e.entries) do
            if en.key then collectRegReads(fn, en.key, out) end
            collectRegReads(fn, en.value, out)
        end
    end
end

------------------------------------------------------------- tree building

-- node types:
--   {t="block", id}                     raw block (materialized later)
--   {t="if", condBlock, c, thenN, elseN, merge}
--   {t="while", condBlock, c, bodyN, exitId, preBlocks={ids}}
--   {t="repeat", condBlock, c, bodyN, exitId}
--   {t="for", symKey, init, limit, step, bodyN, exitId, preId, innerId}
--   {t="forin", symbols, iterExpr, stateExpr, ctrlExpr, bodyN, exitId, preId}
--   {t="return", block}
--   {t="break"}

local function edgeTargets(e)
    if not e then return {} end
    if e.type == "goto" then return { e.t } end
    if e.type == "cond" or e.type == "forcond" then return { e.A, e.B } end
    return {}
end

local function buildTree(fn, startId, stopSet, loop, prevId)
    local out, exits = {}, {}
    local cur = startId
    local last = prevId
    local guard = 0
    while cur do
        guard = guard + 1
        if guard > 100000 then error("cffstruct: walk loop guard") end
        if stopSet[cur] or fn.visited[cur] then
            exits[cur] = true
            break
        end
        if loop then
            if cur == loop.header then break end
            if not loop.bodySet[cur] then
                -- crossing out of the loop body. If the outside block is a
                -- machine RETURN block (edge=exit) that is NOT the loop's own
                -- exit, the machine returns HERE (e.g. `return mid` inside
                -- the search loop) — materialize the block + its return.
                -- Otherwise it is a break: the first outside block's own
                -- statements still execute on this path (break-path cleanup,
                -- e.g. `parts[#parts+1] = s:sub(start)` right before the
                -- break jump), so emit them, then the break. Mark visited so
                -- a later path converging here cannot re-materialize it.
                fn.visited[cur] = true
                out[#out + 1] = { t = "block", id = cur }
                local eOut = fn.M.blocks[cur].edge
                if eOut and eOut.type == "exit" then
                    -- machine RETURN block (also when the enclosing loop is
                    -- the infinite internal-branch form, whose exitId is nil:
                    -- e.g. the factor's or-diamond false arm returns the
                    -- accumulated value from inside the loop)
                    out[#out + 1] = { t = "return", block = cur }
                else
                    out[#out + 1] = { t = "break" }
                end
                break
            end
        end
        local hdr = fn.headerInfo[cur]
        if hdr and not hdr.done then
            local node, exitId = SS.classifyLoop(fn, cur, hdr, last)
            hdr.done = true
            out[#out + 1] = node
            cur = exitId
            last = nil
            if not cur then break end
            if loop and not loop.bodySet[cur] and cur ~= loop.header then
                -- loop exit jumped outside enclosing body: continue chain there
                loop = nil
                stopSet = stopSet
            end
        end
        fn.visited[cur] = true
        local blk = fn.M.blocks[cur]
        local e = blk.edge
        if not e then
            local blk = fn.M.blocks[cur]
            print("DEBUG no-edge block", cur, "stats:", #blk.stats, "restores:", tostring(blk.restores))
            for i, st in ipairs(blk.stats) do
                if i <= 10 then
                    local desc = st.kind
                    if st.kind == Kind.AssignmentStatement then
                        desc = desc .. ": "
                        for li, l in ipairs(st.lhs) do
                            desc = desc .. (l.kind == Kind.AssignmentVariable and tostring(l.symbol.name) or l.kind) .. "="
                        end
                    end
                    print("   ", i, desc)
                end
            end
            error("cffstruct: block " .. tostring(cur) .. " has no dispatch edge")
        end
        if loop and (e.type == "cond") then
            -- repeat end: one target back to the loop header
            if e.A == loop.header and not loop.bodySet[e.B] then
                out[#out + 1] = { t = "block", id = cur }
                out[#out + 1] = { t = "repeatEnd", condBlock = cur, c = e.c, exitId = e.B }
                break
            elseif e.B == loop.header and not loop.bodySet[e.A] then
                out[#out + 1] = { t = "block", id = cur }
                out[#out + 1] = { t = "repeatEnd", condBlock = cur, c = e.c, exitId = e.A, invert = true }
                break
            end
        end
        if e.type == "goto" then
            out[#out + 1] = { t = "block", id = cur }
            last = cur
            cur = e.t
        elseif e.type == "exit" then
            out[#out + 1] = { t = "block", id = cur }
            out[#out + 1] = { t = "return", block = cur }
            break
        elseif e.type == "cond" or e.type == "forcond" then
            out[#out + 1] = { t = "block", id = cur }
            -- if/else region (loop headers were handled above)
            local A, B = e.A, e.B
            local reachB = reachSet(fn, B, nil)
            local stopA = {}
            for k in pairs(reachB) do stopA[k] = true end
            for k in pairs(stopSet or {}) do stopA[k] = true end
            local thenNodes, exitsA = buildTree(fn, A, stopA, loop, cur)
            local stopB = {}
            for k in pairs(exitsA) do stopB[k] = true end
            for k in pairs(stopSet or {}) do stopB[k] = true end
            local elseNodes, exitsB = buildTree(fn, B, stopB, loop, cur)
            -- merge point
            local merge
            for m in pairs(exitsA) do
                if exitsB[m] then merge = m break end
            end
            if not merge then
                local n = 0
                for _ in pairs(exitsA) do n = n + 1 end
                local nb = 0
                for _ in pairs(exitsB) do nb = nb + 1 end
                if n == 1 and nb == 0 then
                    for m in pairs(exitsA) do merge = m end
                elseif nb == 1 and n == 0 then
                    for m in pairs(exitsB) do merge = m end
                end
            end
            out[#out + 1] = {
                t = "if", condBlock = cur, c = e.c,
                thenN = thenNodes, elseN = elseNodes,
                hasElse = next(elseNodes) ~= nil and next(exitsB) ~= nil or next(elseNodes) ~= nil,
            }
            if not merge then break end
            last = nil
            cur = merge
        else
            error("cffstruct: unknown edge type " .. tostring(e.type))
        end
    end
    return out, exits
end

------------------------------------------------------------- loop classification

-- a marked (suppressed) vararg-capture statement must still publish the
-- vararg register to the materializer
local function registerVarargCapture(fn, st)
    local M = fn.M
    for _, pair in ipairs(statPairs(st)) do
        if isKind(pair.lhs, Kind.AssignmentVariable) then
            local rk = regKeyOf(Ast.VariableExpression(pair.lhs.symbol), M)
            if rk then
                local kid = keyId(rk)
                local r = pair.rhs
                if isKind(r, Kind.VariableExpression) and r.symbol == M.args then
                    fn.varargKey = kid
                elseif isKind(r, Kind.FunctionCallExpression)
                    and isKind(r.base, Kind.VariableExpression) and r.base.symbol == M.pack
                    and isKind(r.args[1], Kind.FunctionCallExpression)
                    and isKind(r.args[1].base, Kind.VariableExpression)
                    and r.args[1].base.symbol == M.selectSym
                    and isNumLit(r.args[1].args[1]) then
                    fn.varargKey = kid
                    fn.varargSelect = r.args[1].args[1].value
                end
            end
        end
    end
end

function SS.classifyLoop(fn, H, hdr, prevId)
    local M = fn.M
    local blocks = M.blocks
    -- repeat: back edge source has a cond edge targeting H
    for t in pairs(hdr.backs) do
        local te = blocks[t].edge
        if te and te.type == "cond" then
            if te.B == H and fn.set[te.A] and not hdr.body[te.A] then
                local bodyNodes
                if t == H then
                    -- self-loop: the latch block's own stats are the body
                    bodyNodes = { { t = "block", id = H } }
                else
                    bodyNodes = buildTree(fn, H, {}, { header = H, bodySet = hdr.body }, nil)
                end
                return { t = "repeat", condBlock = t, c = te.c, bodyN = bodyNodes,
                    exitId = te.A }, te.A
            end
            if te.A == H and fn.set[te.B] and not hdr.body[te.B] then
                local bodyNodes
                if t == H then
                    bodyNodes = { { t = "block", id = H } }
                else
                    bodyNodes = buildTree(fn, H, {}, { header = H, bodySet = hdr.body }, nil)
                end
                return { t = "repeat", condBlock = t, c = te.c, bodyN = bodyNodes,
                    exitId = te.B, invert = true }, te.B
            end
        end
    end
    -- follow GOTO chain inside the loop body to find the condition block
    local chain = {}
    local C = H
    local guard = 0
    while true do
        guard = guard + 1
        if guard > 1000 then error("cffstruct: loop chain guard") end
        local e = blocks[C].edge
        if e and e.type == "goto" and hdr.body[e.t] and e.t ~= H and not fn.headerInfo[e.t] then
            chain[#chain + 1] = C
            C = e.t
        else
            break
        end
    end
    local e = blocks[C].edge
    if e and e.type == "forcond" then
        local cands = SS.preCandidates(fn, H, prevId)
        local lastErr = nil
        for _, pid in ipairs(cands) do
            local saved = {}
            for _, st in ipairs(fn.M.blocks[pid].stats) do saved[#saved + 1] = st end
            -- snapshot suppression marks: a failed buildFor suppresses the
            -- setup statements it popped; the marks must roll back too
            local savedStated, savedPair = {}, {}
            for stx in pairs(fn.inlineStated or {}) do savedStated[stx] = true end
            for stx, mp in pairs(fn.inlinePair or {}) do
                savedPair[stx] = {}
                for pix in pairs(mp) do savedPair[stx][pix] = true end
            end
            local ok, node, exitId = pcall(SS.buildFor, fn, H, C, e, pid, hdr)
            if ok then return node, exitId end
            lastErr = node
            -- restore the block AND the suppression marks
            local restored = {}
            for _, st in ipairs(saved) do restored[#restored + 1] = st end
            fn.M.blocks[pid].stats = restored
            do
                local cleared = {}
                for stx in pairs(fn.inlineStated or {}) do
                    if not savedStated[stx] then cleared[stx] = true end
                end
                for stx in pairs(cleared) do fn.inlineStated[stx] = nil end
                for stx, mp in pairs(fn.inlinePair or {}) do
                    if not savedPair[stx] then
                        fn.inlinePair[stx] = nil
                    else
                        for pix in pairs(mp) do
                            if not savedPair[stx][pix] then mp[pix] = nil end
                        end
                    end
                end
            end
            if os.getenv("DEOB_DEBUG") then
                print("for candidate", pid, "failed:", tostring(node))
            end
        end
        -- fallback: emit the numeric-for as a generic while loop with the
        -- setup and check statements kept verbatim (correct, less pretty)
        local chain2 = { H }
        local cc = H
        for _ = 1, 16 do
            local ee = blocks[cc].edge
            if ee and ee.type == "goto" and hdr.body[ee.t] and ee.t ~= H then
                chain2[#chain2 + 1] = ee.t
                cc = ee.t
            else
                break
            end
        end
        if os.getenv("DEOB_DEBUG") then
            print("[for-fallback] header " .. tostring(H) .. ": " .. tostring(lastErr))
        end
        local bodyNodes = buildTree(fn, e.A, {}, { header = H, bodySet = hdr.body, exitId = e.B }, C)
        return {
            t = "while", condBlock = C, c = e.c,
            bodyN = bodyNodes, exitId = e.B, chainBlocks = chain2,
        }, e.B
    end
    if e and e.type == "cond" and hdr.body[e.A] and hdr.body[e.B] then
        -- compound while condition (`while a and b do ... end` spread across
        -- blocks): the header cond's true-path follows gotos to a SECOND
        -- condition block M that BOTH paths share; M's true-path is the body
        -- (chains back to the header), M's false-path exits the loop. Emit a
        -- while whose body starts with the second-condition computation and a
        -- guard break; the exit continues at M's false-path.
        do
            local function chainTo(startId)
                local ids, cur = {}, startId
                for _ = 1, 10 do
                    if not cur or not blocks[cur] then return nil, nil end
                    local ed = blocks[cur].edge
                    if ed and ed.type == "goto" and hdr.body[ed.t] and ed.t ~= H then
                        ids[#ids + 1] = cur
                        cur = ed.t
                    else
                        return ids, cur
                    end
                end
                return nil, nil
            end
            local function allKills(ids, extraId)
                local function blkKillsOnly(bid)
                    local blkX = blocks[bid]
                    if not blkX then return false end
                    for _, stX in ipairs(blkX.stats) do
                        for _, prX in ipairs(statPairs(stX)) do
                            if not isKind(prX.rhs, Kind.NilExpression) then
                                return false
                            end
                        end
                    end
                    return true
                end
                for _, bid in ipairs(ids or {}) do
                    if not blkKillsOnly(bid) then return false end
                end
                if extraId and not blkKillsOnly(extraId) then return false end
                return true
            end
            local chainA, mA = chainTo(e.A)
            local chainB, mB = chainTo(e.B)
            if mA and mA == mB and mA ~= H and hdr.body[mA] then
                local me = blocks[mA].edge
                if me and me.type == "cond" and not hdr.body[me.B] and me.B ~= mA then
                    local bodyEntry = me.A
                    local reachesBack = false
                    if bodyEntry and blocks[bodyEntry] then
                        local rs = reachSet(fn, bodyEntry, nil)
                        reachesBack = rs[H] or bodyEntry == H
                    end
                    -- the merge block and the short-circuit path must carry
                    -- only kills (their statements have no other home)
                    if reachesBack and allKills(chainB, mA) then
                        fn.visited[mA] = true
                        for _, gb in ipairs(chainA or {}) do fn.visited[gb] = true end
                        local bodyNodes = buildTree(fn, me.A, {},
                            { header = H, bodySet = hdr.body }, mA)
                        return {
                            t = "while", condBlock = H, c = e.c,
                            bodyN = bodyNodes, exitId = me.B,
                            guardBlocks = chainA or {},
                            guardCond = mA, guardC = me.c,
                        }, me.B
                    end
                end
            end
        end
        -- both conditional targets stay inside the loop: the header condition
        -- is an internal branch, not the exit test (classic mid-body break
        -- shape: `while true do local i, j = s:find(...); if not i then
        -- ... break end ... end`). Emit an infinite loop whose body carries
        -- the branch; the exit is the break block(s) inside.
        --
        -- The branch builds use REACH-BASED stop sets (like the regular if
        -- region): a branch that reaches the sibling's blocks must stop at
        -- them so the shared JOIN block materializes once AFTER the branch,
        -- not nested inside one arm (nesting it inside the then-arm made the
        -- or-diamond's false arm skip the join's check entirely and hang).
        local thenNodes, elseNodes
        local joinNodes, joinId = nil, nil
        do
            if os.getenv("DEOB_NO_JOIN") then
                local okA, errA = pcall(function()
                    thenNodes = buildTree(fn, e.A, {}, { header = H, bodySet = hdr.body }, C)
                end)
                local okB, errB = pcall(function()
                    elseNodes = buildTree(fn, e.B, {}, { header = H, bodySet = hdr.body }, C)
                end)
                if okA and okB then
                    local ifNode = { t = "if", condBlock = C, c = e.c,
                        thenN = thenNodes, elseN = elseNodes }
                    return { t = "loop", condBlock = C, bodyN = { ifNode } }, nil
                end
            end
            local reachB3 = reachSet(fn, e.B, nil)
            local stopA3 = {}
            for k in pairs(reachB3) do stopA3[k] = true end
            for k in pairs(stopSet or {}) do stopA3[k] = true end
            local exitsA3, exitsB3 = {}, {}
            local okA, errA = pcall(function()
                thenNodes, exitsA3 = buildTree(fn, e.A, stopA3,
                    { header = H, bodySet = hdr.body }, C)
            end)
            local stopB3 = {}
            for k in pairs(exitsA3 or {}) do stopB3[k] = true end
            for k in pairs(stopSet or {}) do stopB3[k] = true end
            local okB, errB = pcall(function()
                elseNodes, exitsB3 = buildTree(fn, e.B, stopB3,
                    { header = H, bodySet = hdr.body }, C)
            end)
            if okA and okB then
                -- merge point: a block both branch chains converge on
                local merge
                for m in pairs(exitsA3 or {}) do
                    if (exitsB3 or {})[m] then merge = m break end
                end
                if not merge then
                    local nA, nB = 0, 0
                    for _ in pairs(exitsA3 or {}) do nA = nA + 1 end
                    for _ in pairs(exitsB3 or {}) do nB = nB + 1 end
                    if nA == 1 and nB == 0 then
                        for m in pairs(exitsA3) do merge = m end
                    elseif nB == 1 and nA == 0 then
                        for m in pairs(exitsB3) do merge = m end
                    end
                end
                if merge and merge ~= H and fn.set[merge] then
                    local okJ, errJ = pcall(function()
                        joinNodes, joinId = buildTree(fn, merge, stopSet or {},
                            { header = H, bodySet = hdr.body }, C)
                    end)
                    if not okJ then
                        if os.getenv("DEOB_DEBUG") then
                            print("DEBUG loop join build failed", tostring(errJ))
                        end
                        joinNodes, joinId = nil, nil
                    end
                end
                local ifNode = {
                    t = "if", condBlock = C, c = e.c,
                    thenN = thenNodes, elseN = elseNodes,
                }
                local bodyN = { ifNode }
                if joinNodes then
                    for _, jn in ipairs(joinNodes) do bodyN[#bodyN + 1] = jn end
                end
                return { t = "loop", condBlock = C, bodyN = bodyN }, nil
            end
            if os.getenv("DEOB_DEBUG") then
                print("DEBUG loop-in-loop build failed", tostring(errA), tostring(errB))
            end
            -- fall through to the standard classification attempts
        end
    end
    if e and e.type == "cond" then
        -- for-in shape: check block starts with the iterator call
        local iterStat, iterCall
        for i, st in ipairs(blocks[C].stats) do
            if isKind(st, Kind.AssignmentStatement) and #st.rhs >= 1
                and isKind(st.rhs[1], Kind.FunctionCallExpression) then
                iterStat, iterCall = st, st.rhs[1]
                break
            end
        end
        if iterCall and e.A ~= H and fn.set[e.A] and not fn.set[e.B] == false then
            local bodyBlk = blocks[e.A]
            if bodyBlk and bodyBlk.stats[1]
                and isKind(bodyBlk.stats[1], Kind.AssignmentStatement) then
                local cands = SS.preCandidates(fn, H, prevId)
                local lastErr = nil
                for _, pid in ipairs(cands) do
                    local saved = {}
                    for _, st in ipairs(fn.M.blocks[pid].stats) do saved[#saved + 1] = st end
                    local ok, node, exitId = pcall(SS.buildForIn, fn, H, C, e, pid, hdr, iterStat, iterCall)
                    if ok then return node, exitId end
                    lastErr = node
                    local restored = {}
                    for _, st in ipairs(saved) do restored[#restored + 1] = st end
                    fn.M.blocks[pid].stats = restored
                end
                -- the iterator setup could not be resolved (e.g. its defs live
                -- in a block outside every candidate pre block): fall through
                -- to the generic while classification instead of failing the
                -- whole function — a correct while-loop output beats no output
                if os.getenv("DEOB_DEBUG") then
                    print("[forin-fallback] header " .. tostring(H) .. ": " .. tostring(lastErr))
                end
            end
        end
        -- while: A in body, B outside
        if hdr.body[e.A] and not hdr.body[e.B] then
            local bodyNodes = buildTree(fn, e.A, {}, { header = H, bodySet = hdr.body, exitId = e.B }, C)
            for _, cid in ipairs(chain) do
                fn.machineryAll = fn.machineryAll or {}
            end
            return {
                t = "while", condBlock = C, c = e.c,
                bodyN = bodyNodes, exitId = e.B, chainBlocks = chain,
            }, e.B
        end
    end
    if os.getenv("DEOB_DEBUG") then
        print("DEBUG unclassified loop", H, "edge", e and e.type or "nil",
            "chain", #chain)
        local he = blocks[H].edge
        print("  H.edge:", he and he.type or "nil",
            he and he.A or "", he and he.B or "")
        if e then
            print("  C.edge:", e.type, e.A, e.B,
                "A in body:", tostring(hdr.body[e.A]),
                "B in body:", tostring(hdr.body[e.B]))
            for i, st in ipairs(blocks[C].stats) do
                print("   C stat", i, st.kind)
            end
        end
        for t in pairs(hdr.backs) do
            local te = blocks[t].edge
            print("  back src", t, te and te.type or "nil",
                te and (te.A or "") or "", te and (te.B or "") or "")
        end
    end
    error("cffstruct: unclassified loop at header " .. tostring(H))
end

-- numeric for: recover the loop setup as the dependency closure of the
-- check block's reads ({cur, step, isneg, limit}). The closure follows temps
-- and the init/step registers; external variables are left untouched.
function SS.buildFor(fn, H, C, e, prevId, hdr)
    local M = fn.M
    local blocks = M.blocks
    local checkReads = {}
    for _, st in ipairs(blocks[C].stats) do
        collectRegReads(fn, st, checkReads)
    end
    for _, st in ipairs(blocks[C].stats) do
        for _, pair in ipairs(statPairs(st)) do
            if isKind(pair.lhs, Kind.AssignmentVariable) then
                local rk = regKeyOf(Ast.VariableExpression(pair.lhs.symbol), M)
                if rk then fn.machinery[keyId(rk)] = true end
            end
        end
    end
    local pre = prevId and blocks[prevId] or nil
    if not pre then error("cffstruct: for-loop has no pre block") end

    -- position-aware def list over the pre block (resolution + closure)
    local defList = {}
    if os.getenv("DEOB_FOR_DBG") and os.getenv("DEOB_FOR_DEFALL") then
        print("[pre-probe] header " .. tostring(H) .. " pre=" .. tostring(prevId)
            .. " nstats=" .. #pre.stats)
        for idx3, st3 in ipairs(pre.stats) do
            local prs = statPairs(st3)
            local names = {}
            for _, pr in ipairs(prs) do
                names[#names + 1] = isKind(pr.lhs, Kind.AssignmentVariable)
                    and tostring(pr.lhs.symbol.name) .. "=" .. tostring(pr.rhs and pr.rhs.kind or pr.rhs)
                    or "IDX=" .. tostring(pr.rhs and pr.rhs.kind or pr.rhs)
            end
            print("   st#" .. idx3 .. " npairs=" .. #prs .. " [" .. table.concat(names, " | ") .. "]")
        end
    end
    for idx, st in ipairs(pre.stats) do
        for _, pair in ipairs(statPairs(st)) do
            if isKind(pair.lhs, Kind.AssignmentVariable) then
                local rk = regKeyOf(Ast.VariableExpression(pair.lhs.symbol), M)
                if rk then
                    local kid = keyId(rk)
                    defList[kid] = defList[kid] or {}
                    defList[kid][#defList[kid] + 1] = { idx = idx, rhs = pair.rhs }
                end
            end
        end
    end
    if os.getenv("DEOB_FOR_DBG") and os.getenv("DEOB_FOR_DEFALL") then
        print("[defList] header-walk " .. tostring(H) .. " pre=" .. tostring(prevId)
            .. " nstats=" .. #pre.stats)
        for kid, lst in pairs(defList) do
            for _, dfe in ipairs(lst) do
                print("   dl kid=" .. tostring(kid) .. " @" .. tostring(dfe.idx)
                    .. " = " .. tostring(dfe.rhs and dfe.rhs.kind or dfe.rhs))
            end
        end
    end

    local function defBefore(kid, beforeIdx, skipTonumber)
        local list = defList[kid]
        if not list then
            if os.getenv("DEOB_FOR_DBG") then
                print("[defBefore] kid=" .. tostring(kid) .. "<" .. tostring(beforeIdx)
                    .. " NO DEFLIST (param=" .. tostring(fn.nameOf and fn.nameOf[kid] and fn.nameOf[kid].name or "-")
                    .. " forvar=" .. tostring(fn.forVarSyms and fn.forVarSyms[kid] ~= nil) .. ")")
            end
            -- cross-block fallback: enclosing for-loop variables (their defs
            -- were consumed by the outer loop's own buildFor)
            if fn.forVarSyms and fn.forVarSyms[kid] then
                return Ast.VariableExpression(fn.forVarSyms[kid]), "forvar"
            end
            -- the register holds a function parameter (never def'd in blocks)
            if fn.nameOf and fn.nameOf[kid] then
                for _, pk in pairs(fn.paramKids or {}) do
                    if pk == kid then
                        return Ast.VariableExpression(fn.nameOf[kid]), "param"
                    end
                end
            end
            -- cross-block unique-def fallback: the register was defined in a
            -- block BEFORE the pre block (e.g. `n = math.min(#a, #b)` computed
            -- earlier); resolve through that definition — nested reads
            -- resolve at materialization time (resolveRegExpr has the same
            -- cross-block search). When the register has several defs, prefer
            -- the one in a block that DOMINATES the loop header (executed on
            -- every path before the header); other defs are later reuse in
            -- sibling/loop-body blocks
            local foundRhs, foundSym, countX = nil, nil, 0
            local domDefs, domSyms, domBlocks, domPos = {}, {}, {}, {}
            for id in pairs(fn.set) do
                local blkX = fn.M.blocks[id]
                for siX, stX in ipairs(blkX.stats) do
                    for piX, pairX in ipairs(statPairs(stX)) do
                        if isKind(pairX.lhs, Kind.AssignmentVariable)
                            and not isKind(pairX.rhs, Kind.NilExpression) then
                            local rkX = regKeyOf(Ast.VariableExpression(pairX.lhs.symbol), M)
                            if rkX and keyId(rkX) == kid then
                                countX = countX + 1
                                if countX == 1 then
                                    foundRhs = pairX.rhs
                                    foundSym = pairX.lhs.symbol
                                end
                                if fn.cfg and fn.cfg.dom and fn.cfg.dom[H]
                                    and fn.cfg.dom[H][id] then
                                    domDefs[#domDefs + 1] = pairX.rhs
                                    domSyms[#domSyms + 1] = pairX.lhs.symbol
                                    domBlocks[#domBlocks + 1] = id
                                    domPos[#domPos + 1] = { si = siX, pi = piX }
                                end
                            end
                        end
                    end
                end
            end
            -- a var-key register (assigned in several blocks) reaching the
            -- loop header holds a BRANCH MERGE (e.g. `n = #a; if #b < n then
            -- n = #b end`): inlining any single def would freeze one branch,
            -- so emit a read of the variable — its pre-loop assignments
            -- materialize before the loop and carry the merged value
            local isVarKeyReg = fn.varSet0 and fn.varSet0[kid] or false
            if #domDefs == 1 then
                if isVarKeyReg and domSyms[1] then
                    if os.getenv("DEOB_FOR_DBG") then
                        print("[defBefore] kid=" .. tostring(kid)
                            .. " crossblock var-key -> variable read")
                    end
                    return Ast.VariableExpression(domSyms[1]), "varread"
                end
                if os.getenv("DEOB_FOR_DBG") then
                    print("[defBefore] kid=" .. tostring(kid)
                        .. " crossblock dominant def: " .. tostring(domDefs[1].kind))
                end
                return domDefs[1], "crossblock"
            end
            if countX == 1 and foundRhs then
                if isVarKeyReg and foundSym then
                    if os.getenv("DEOB_FOR_DBG") then
                        print("[defBefore] kid=" .. tostring(kid)
                            .. " crossblock unique var-key -> variable read")
                    end
                    return Ast.VariableExpression(foundSym), "varread"
                end
                if os.getenv("DEOB_FOR_DBG") then
                    print("[defBefore] kid=" .. tostring(kid) .. " crossblock unique def: "
                        .. tostring(foundRhs.kind))
                end
                return foundRhs, "crossblock"
            end
            -- several dominant defs: the machine recycles registers across
            -- loops in the same chain (e.g. the i-loop's limit and the k-loop's
            -- limit share one register, both defs dominate the inner header).
            -- The live value at the header comes from the def CLOSEST to it:
            -- the block deepest in the dominator tree (dominated by every
            -- other def block), tie-broken by statement position. Only accept
            -- when that block is unambiguous; sibling blocks (neither
            -- dominating the other) stay unresolved -> candidate fails
            if #domDefs > 1 and fn.cfg and fn.cfg.dom then
                local bestIdx, bestUnique = nil, true
                for di = 1, #domBlocks do
                    local dominatedByAll = true
                    local tie = false
                    for dj = 1, #domBlocks do
                        if dj ~= di and domBlocks[di] ~= domBlocks[dj] then
                            local domOf = fn.cfg.dom[domBlocks[di]]
                            if domOf and domOf[domBlocks[dj]] then
                                -- dj dominates di: fine (di deeper)
                            else
                                local domRev = fn.cfg.dom[domBlocks[dj]]
                                if domRev and domRev[domBlocks[di]] then
                                    -- di dominates dj: di shallower -> not best
                                    dominatedByAll = false
                                else
                                    -- siblings: ambiguous
                                    tie = true
                                end
                            end
                        end
                    end
                    if dominatedByAll and not tie then
                        if bestIdx == nil
                            or domBlocks[di] == domBlocks[bestIdx]
                            or (domPos[di].si > domPos[bestIdx].si)
                            or (domPos[di].si == domPos[bestIdx].si
                                and domPos[di].pi > domPos[bestIdx].pi) then
                            if bestIdx ~= nil and domBlocks[di] ~= domBlocks[bestIdx] then
                                -- two distinct deepest blocks: ambiguous
                                bestUnique = false
                            end
                            bestIdx = di
                        end
                    end
                end
                if bestIdx and bestUnique then
                    if isVarKeyReg and domSyms[bestIdx] then
                        if os.getenv("DEOB_FOR_DBG") then
                            print("[defBefore] kid=" .. tostring(kid)
                                .. " crossblock deepest var-key -> variable read")
                        end
                        return Ast.VariableExpression(domSyms[bestIdx]), "varread"
                    end
                    if os.getenv("DEOB_FOR_DBG") then
                        print("[defBefore] kid=" .. tostring(kid)
                            .. " crossblock deepest def: " .. tostring(domDefs[bestIdx].kind)
                            .. " @" .. tostring(domPos[bestIdx].si) .. "/"
                            .. tostring(domPos[bestIdx].pi))
                    end
                    return domDefs[bestIdx], "crossblock"
                end
            end
            if os.getenv("DEOB_FOR_DBG") then
                print("[defBefore] kid=" .. tostring(kid) .. " crossblock count="
                    .. tostring(countX) .. " dominant=" .. tostring(#domDefs))
            end
            return nil, nil
        end
        for i2 = #list, 1, -1 do
            local dfe = list[i2]
            if dfe.idx < beforeIdx then
                if skipTonumber then
                    local r = dfe.rhs
                    if isKind(r, Kind.OrExpression)
                        and isKind(r.lhs, Kind.FunctionCallExpression)
                        and isKind(r.rhs, Kind.FunctionCallExpression)
                        and isStrLit(r.rhs.args[1])
                        and r.rhs.args[1].value:find("'for'", 1, true) then
                        -- skip tonumber-or-error identity writes
                        beforeIdx = dfe.idx
                    else
                        return dfe.rhs, dfe.idx
                    end
                else
                    return dfe.rhs, dfe.idx
                end
            end
        end
        -- defs exist but none before the needed index: enclosing loop var
        if fn.forVarSyms and fn.forVarSyms[kid] then
            return Ast.VariableExpression(fn.forVarSyms[kid]), "forvar"
        end
        -- the register holds a function parameter: resolve to its param symbol
        if fn.nameOf and fn.nameOf[kid] then
            for _, pk in pairs(fn.paramKids or {}) do
                if pk == kid then
                    return Ast.VariableExpression(fn.nameOf[kid]), "param"
                end
            end
        end
        return nil, nil
    end

    local resolveStack = resolveStack or {}
    local function resolveAt(kid, beforeIdx, depth)
        depth = depth or 0
        if depth > 30 then error("cffstruct: setup resolve depth") end
        if resolveStack[kid] then
            return nil -- resolve cycle: treat as unresolved (candidate fails)
        end
        resolveStack[kid] = true
        local rhs, idx = defBefore(kid, beforeIdx, true)
        if os.getenv("DEOB_FOR_DBG") then
            print("[resolveAt] kid=" .. tostring(kid) .. "<" .. tostring(beforeIdx)
                .. " -> rhs=" .. tostring(rhs and rhs.kind or "NIL")
                .. " idx=" .. tostring(idx) .. " d=" .. depth)
        end
        if not rhs then
            resolveStack[kid] = nil
            return nil
        end
        if idx == "forvar" or idx == "param" or idx == "crossblock"
            or idx == "varread" then
            -- enclosing loop variable / function parameter / def from an
            -- earlier block / branch-merged variable read: stop here (the
            -- def belongs to the outer for, to the parameter list, or to a
            -- prior block; matExpr maps symbols and resolves nested reads)
            resolveStack[kid] = nil
            local cl = cloneExpr(rhs)
            if os.getenv("DEOB_FOR_DBG") then
                print("[resolveAt] marker " .. tostring(idx) .. " kid=" .. tostring(kid)
                    .. " -> clone kind=" .. tostring(cl and cl.kind or cl))
            end
            return cl
        end
        if isKind(rhs, Kind.VariableExpression) then
            resolveStack[kid] = nil
            local rk = regKeyOf(rhs, M)
            if rk then
                return resolveAt(keyId(rk), idx, depth + 1)
            end
            return nil
        end
        local reads = {}
        collectRegReads(fn, rhs, reads)
        local repl, any = {}, false
        for rk in pairs(reads) do
            local sub = resolveAt(rk, idx, depth + 1)
            if sub then
                repl[rk] = sub
                any = true
            end
        end
        if not any then
            resolveStack[kid] = nil
            return cloneExpr(rhs)
        end
        local outExpr = substituteRegs(fn, rhs, repl)
        resolveStack[kid] = nil
        return outExpr
    end

    -- dependency closure over the pre block
    local seeds = {}
    for k in pairs(checkReads) do seeds[k] = true end
    local pending = {}
    for k in pairs(seeds) do pending[k] = math.huge end
    local accepted = {}
    local pendingAtAccept = {}
    local subPair = nil

    for idx = #pre.stats, 1, -1 do
        if next(pending) then
            local st = pre.stats[idx]
            local writes = {}
            local isJmp = false
            local allPairs = true
            for _, pair in ipairs(statPairs(st)) do
                if isKind(pair.lhs, Kind.AssignmentVariable) then
                    if pair.lhs.symbol == M.pos then
                        if isNumLit(pair.rhs) and pair.rhs.value == H then
                            isJmp = true
                        end
                    else
                        local rk = regKeyOf(Ast.VariableExpression(pair.lhs.symbol), M)
                        if rk then writes[keyId(rk)] = pair.rhs end
                    end
                end
            end
            local wanted = false
            for w, b in pairs(pending) do
                if writes[w] and b > idx then wanted = true end
            end
            if isJmp or wanted then
                accepted[st] = true
                -- snapshot the pending set: pairs writing these registers are
                -- harness pairs; sibling pairs survive
                local snap = {}
                for w2 in pairs(pending) do snap[w2] = true end
                pendingAtAccept[st] = snap
                for w, rhs in pairs(writes) do
                    if pending[w] then
                        pending[w] = nil
                        if isKind(rhs, Kind.SubExpression) and not subPair then
                            -- the ctrl adjustment (ctrl = init - step) is the
                            -- LAST for-setup statement, so the first Sub write
                            -- found in the backward scan is it. Earlier Sub
                            -- writes (user `i = lo - 1`, limit `hi - 1`) are
                            -- re-pended through copy chains and must NOT
                            -- replace the captured pair
                            subPair = { kid = w, lhs = rhs.lhs, rhs = rhs.rhs, idx = idx }
                        end
                        local rr = {}
                        collectRegReads(fn, rhs, rr)
                        for rk in pairs(rr) do
                            if not fn.varSet0[rk] or seeds[rk] then
                                if not pending[rk] or idx < pending[rk] then
                                    pending[rk] = idx
                                end
                            end
                        end
                    end
                end
            end
        end
    end
    if not next(accepted) then
        error("cffstruct: numeric-for setup not found (header " .. tostring(H) .. ")")
    end
    if not subPair then
        if os.getenv("DEOB_DEBUG") then
            print("DEBUG for-closure header", H, "pre", prevId, "accepted", (function()
                local n = 0
                for _ in pairs(accepted) do n = n + 1 end
                return n
            end)(), "pending:", (function()
                local t = {}
                for k, v in pairs(pending) do t[#t+1] = k .. "@" .. tostring(v) end
                return table.concat(t, " ")
            end)())
            for i2, st in ipairs(pre.stats) do
                if i2 <= 45 then
                    local nm = st.kind .. ":"
                    if st.kind == Kind.AssignmentStatement then
                        for _, l in ipairs(st.lhs) do
                            nm = nm .. " " .. (l.kind == Kind.AssignmentVariable
                                and tostring(l.symbol.name) or "IDX")
                        end
                    end
                    print("   pre", i2, nm)
                end
            end
        end
        error("cffstruct: for current-register def not found (header " .. tostring(H) .. ")")
    end
    -- accepted statements are boilerplate; accept PER PAIR so sibling pairs
    -- of parallel assignments (e.g. the loop's table initializer) survive
    fn.inlinePair = fn.inlinePair or {}
    local harnessPairs = {}
    for st in pairs(accepted) do
        harnessPairs[st] = {}
        for pi, pair in ipairs(statPairs(st)) do
            if isKind(pair.lhs, Kind.AssignmentVariable) then
                local rk = regKeyOf(Ast.VariableExpression(pair.lhs.symbol), M)
                if rk then fn.machinery[keyId(rk)] = true end
                -- a pair is harness iff its register was wanted by the closure
                -- (in pending at walk time) or it is the pos jump itself
                local kid = rk and keyId(rk) or nil
                if kid and (pendingAtAccept[st] and pendingAtAccept[st][kid]) then
                    harnessPairs[st][pi] = true
                end
            elseif pair.lhs.symbol == M.pos then
                harnessPairs[st][pi] = true
            end
        end
        registerVarargCapture(fn, st)
    end
    do
        local kept = {}
        for _, st in ipairs(pre.stats) do
            local hp = harnessPairs[st]
            if not hp then
                kept[#kept + 1] = st
            else
                local all = #statPairs(st)
                local n = 0
                for pi in pairs(hp) do n = n + 1 end
                if n == all then
                    if os.getenv("DEOB_FOR_DBG") and os.getenv("DEOB_FOR_HARNESS") then
                        local nm = {}
                        for _, l in ipairs(st.lhs) do
                            nm[#nm + 1] = l.kind == Kind.AssignmentVariable
                                and tostring(l.symbol.name) or "IDX"
                        end
                        print("[harness] header=" .. tostring(H)
                            .. " SUPPRESS stmt lhs=[" .. table.concat(nm, ",")
                            .. "] rhs=" .. tostring(st.rhs[1] and st.rhs[1].kind))
                    end
                    fn.inlineStated = fn.inlineStated or {}
                    fn.inlineStated[st] = true
                elseif n > 0 then
                    fn.inlinePair[st] = fn.inlinePair[st] or {}
                    for pi in pairs(hp) do fn.inlinePair[st][pi] = true end
                    kept[#kept + 1] = st -- statement stays with surviving pairs
                end
            end
        end
        pre.stats = kept
    end

    local initKid = regKeyOf(subPair.lhs, M) and keyId(regKeyOf(subPair.lhs, M))
    local stepKid = regKeyOf(subPair.rhs, M) and keyId(regKeyOf(subPair.rhs, M))
    if not initKid or not stepKid then
        error("cffstruct: for init/step registers not found")
    end
    local initExpr = resolveAt(initKid, subPair.idx)
    local stepExpr = resolveAt(stepKid, subPair.idx)
    if not initExpr or not stepExpr then
        error("cffstruct: for init/step unresolved (header " .. tostring(H) .. ")")
    end
    local limitKid = nil
    for k in pairs(checkReads) do
        if k ~= subPair.kid and k ~= initKid and k ~= stepKid and defList[k]
            and not isKind(defList[k][#defList[k]].rhs, Kind.LessThanExpression)
            and not isKind(defList[k][#defList[k]].rhs, Kind.GreaterThanExpression)
            and not isKind(defList[k][#defList[k]].rhs, Kind.NotExpression)
            and not isKind(defList[k][#defList[k]].rhs, Kind.NilExpression) then
            limitKid = k
            if os.getenv("DEOB_FOR_DBG") then
                print("[for-limit] candidate kid=" .. tostring(k)
                    .. " lastdef=" .. tostring(defList[k][#defList[k]].rhs.kind)
                    .. " ndefs=" .. #defList[k])
            end
        end
    end
    if not limitKid then error("cffstruct: for limit register not found") end
    local limitExpr = resolveAt(limitKid, subPair.idx)
    if os.getenv("DEOB_FOR_DBG") then
        print("[for-limit] header=" .. tostring(H) .. " limitKid=" .. tostring(limitKid)
            .. " idx=" .. tostring(subPair.idx)
            .. " expr=" .. tostring(limitExpr and limitExpr.kind or limitExpr))
        local listD = defList[limitKid]
        if listD then
            for _, dfe in ipairs(listD) do
                print("   def@" .. tostring(dfe.idx) .. " = "
                    .. tostring(dfe.rhs and dfe.rhs.kind or dfe.rhs))
            end
        end
        -- dump ALL pre-block def pairs for kids mentioned by the loop reads
        for idx2, st2 in ipairs(pre.stats) do
            for _, pair2 in ipairs(statPairs(st2)) do
                if isKind(pair2.lhs, Kind.AssignmentVariable) then
                    local rk2 = regKeyOf(Ast.VariableExpression(pair2.lhs.symbol), M)
                    if rk2 then
                        print("   predef @" .. idx2 .. " kid=" .. tostring(keyId(rk2))
                            .. " rhs=" .. tostring(pair2.rhs and pair2.rhs.kind or pair2.rhs))
                    else
                        print("   predef @" .. idx2 .. " kid=NOREG lhs=" ..
                            tostring(pair2.lhs.symbol and pair2.lhs.symbol.name))
                    end
                end
            end
        end
    end
    if not limitExpr then
        error("cffstruct: for limit unresolved (header " .. tostring(H) .. ")")
    end

    -- loop var copy in the body entry block
    local innerBlk = blocks[e.A]
    local varKid, varSlot
    for si, st in ipairs(innerBlk.stats) do
        for _, pair in ipairs(statPairs(st)) do
            if isKind(pair.lhs, Kind.AssignmentVariable)
                and isKind(pair.rhs, Kind.VariableExpression)
                and keyId(regKeyOf(pair.rhs, M)) == subPair.kid then
                varKid = keyId(regKeyOf(Ast.VariableExpression(pair.lhs.symbol), M))
            end
            if isKind(pair.rhs, Kind.FunctionCallExpression)
                and isKind(pair.rhs.base, Kind.VariableExpression)
                and pair.rhs.base.symbol == M.alloc
                and isKind(pair.lhs, Kind.AssignmentVariable) then
                varSlot = keyId(regKeyOf(Ast.VariableExpression(pair.lhs.symbol), M))
            end
        end
    end
    if not varKid then varKid = varSlot end
    if not varKid then error("cffstruct: for loop var not found") end
    -- publish the loop var register so nested loops can resolve it as their
    -- limit (e.g. `for c = 1, r` inside `for r = 1, 4`)
    do
        fn.forVarSyms = fn.forVarSyms or {}
        local vsym
        for si, st in ipairs(innerBlk.stats) do
            for _, pair in ipairs(statPairs(st)) do
                if isKind(pair.lhs, Kind.AssignmentVariable)
                    and isKind(pair.rhs, Kind.VariableExpression)
                    and keyId(regKeyOf(pair.rhs, M)) == subPair.kid then
                    vsym = pair.lhs.symbol
                end
            end
        end
        if not vsym then error("cffstruct: for var symbol not found") end
        fn.forVarSyms[varKid] = vsym
        fn.forVarSyms[subPair.kid] = vsym
    end
    do
        -- per-pair strip: drop loop-var copies, alloc calls and upvalue
        -- rebind junk while KEEPING sibling pairs of parallel assignments
        local kept = {}
        for si, st in ipairs(innerBlk.stats) do
            local keptPairs = {}
            for _, pair in ipairs(statPairs(st)) do
                local drop = false
                if isKind(pair.lhs, Kind.AssignmentVariable) then
                    local kid = keyId(regKeyOf(Ast.VariableExpression(pair.lhs.symbol), M))
                    if kid == varKid then drop = true end
                end
                if isKind(pair.rhs, Kind.FunctionCallExpression)
                    and isKind(pair.rhs.base, Kind.VariableExpression)
                    and pair.rhs.base.symbol == M.alloc then
                    drop = true
                end
                if isKind(pair.lhs, Kind.AssignmentIndexing)
                    and isKind(pair.lhs.base, Kind.VariableExpression)
                    and pair.lhs.base.symbol == M.upt then
                    drop = true
                end
                if not drop then keptPairs[#keptPairs + 1] = pair end
            end
            local all = #statPairs(st)
            if #keptPairs == all then
                kept[#kept + 1] = st
            elseif #keptPairs > 0 then
                local lhs2, rhs2 = {}, {}
                for _, p2 in ipairs(keptPairs) do
                    lhs2[#lhs2 + 1] = p2.lhs
                    rhs2[#rhs2 + 1] = p2.rhs
                end
                kept[#kept + 1] = Ast.AssignmentStatement(lhs2, rhs2)
            end
        end
        innerBlk.stats = kept
    end

    local bodyNodes = buildTree(fn, e.A, {}, { header = H, bodySet = hdr.body, exitId = e.B }, C)
    return {
        t = "for", varKid = varKid, ctrlKid = subPair.kid,
        init = initExpr, limit = limitExpr,
        step = stepExpr, bodyN = bodyNodes, exitId = e.B,
        checkBlock = C, preId = prevId,
    }, e.B
end

-- substitute register reads inside an expression with other expressions
function substituteRegs(fn, e, repl, depth)
    depth = depth or 0
    if depth > 30 then error("cffstruct: substitute depth") end
    if type(e) ~= "table" then return e end
    local k = e.kind
    if k == Kind.VariableExpression then
        local rk = regKeyOf(e, fn.M)
        if rk then
            local kid = keyId(rk)
            if repl[kid] then return cloneExpr(repl[kid]) end
        end
        return e
    elseif k == Kind.IndexExpression then
        return Ast.IndexExpression(substituteRegs(fn, e.base, repl, depth + 1),
            substituteRegs(fn, e.index, repl, depth + 1))
    elseif k == Kind.FunctionCallExpression then
        local args = {}
        for _, a in ipairs(e.args) do
            args[#args + 1] = substituteRegs(fn, a, repl, depth + 1)
        end
        return Ast.FunctionCallExpression(substituteRegs(fn, e.base, repl, depth + 1), args)
    elseif k == Kind.NotExpression or k == Kind.LenExpression or k == Kind.NegateExpression then
        local inner = substituteRegs(fn, e.rhs, repl, depth + 1)
        if k == Kind.NotExpression then return Ast.NotExpression(inner) end
        if k == Kind.LenExpression then return Ast.LenExpression(inner) end
        return { kind = k, rhs = inner, isConstant = false }
    elseif e.lhs ~= nil and e.rhs ~= nil then
        local ctor = BINARY_CTORS[k]
        if ctor then
            return ctor(substituteRegs(fn, e.lhs, repl, depth + 1),
                substituteRegs(fn, e.rhs, repl, depth + 1))
        end
        return e
    elseif k == Kind.TableConstructorExpression then
        local entries = {}
        for _, en in ipairs(e.entries) do
            if en.key then
                entries[#entries + 1] = Ast.KeyedTableEntry(
                    substituteRegs(fn, en.key, repl, depth + 1),
                    substituteRegs(fn, en.value, repl, depth + 1))
            else
                entries[#entries + 1] = Ast.TableEntry(substituteRegs(fn, en.value, repl, depth + 1))
            end
        end
        return Ast.TableConstructorExpression(entries)
    end
    return e
end

BINARY_CTORS = {
    [Kind.AddExpression] = Ast.AddExpression,
    [Kind.SubExpression] = Ast.SubExpression,
    [Kind.MulExpression] = Ast.MulExpression,
    [Kind.DivExpression] = Ast.DivExpression,
    [Kind.ModExpression] = Ast.ModExpression,
    [Kind.PowExpression] = Ast.PowExpression,
    [Kind.StrCatExpression] = Ast.StrCatExpression,
    [Kind.LessThanExpression] = Ast.LessThanExpression,
    [Kind.GreaterThanExpression] = Ast.GreaterThanExpression,
    [Kind.LessThanOrEqualsExpression] = Ast.LessThanOrEqualsExpression,
    [Kind.GreaterThanOrEqualsExpression] = Ast.GreaterThanOrEqualsExpression,
    [Kind.EqualsExpression] = Ast.EqualsExpression,
    [Kind.NotEqualsExpression] = Ast.NotEqualsExpression,
    [Kind.OrExpression] = Ast.OrExpression,
    [Kind.AndExpression] = Ast.AndExpression,
}

-- for-in: strip iterator setup, recover iterator expressions
function SS.buildForIn(fn, H, C, e, prevId, hdr, iterStat, iterCall)
    local M = fn.M
    local blocks = M.blocks
    -- strip check-block stats (the iterator call + pos writes)
    local checkReads = {}
    for _, st in ipairs(blocks[C].stats) do
        collectRegReads(fn, st, checkReads)
    end
    for _, st in ipairs(blocks[C].stats) do
        for _, pair in ipairs(statPairs(st)) do
            if isKind(pair.lhs, Kind.AssignmentVariable) then
                local rk = regKeyOf(Ast.VariableExpression(pair.lhs.symbol), M)
                if rk then fn.machinery[keyId(rk)] = true end
            end
        end
    end
    -- pop setup from the pre block
    local pre = prevId and blocks[prevId] or nil
    local defs = {}
    local popped = 0
    if pre then
        local work = {}
        for k in pairs(checkReads) do work[k] = true end
        local readPos = {}
        for ridx, stx in ipairs(pre.stats) do
            local rr = {}
            for _, pr in ipairs(statPairs(stx)) do
                collectRegReads(fn, pr.rhs, rr)
                if isKind(pr.lhs, Kind.AssignmentIndexing) then
                    collectRegReads(fn, pr.lhs.base, rr)
                    collectRegReads(fn, pr.lhs.index, rr)
                end
            end
            for k2 in pairs(rr) do
                readPos[k2] = readPos[k2] or {}
                readPos[k2][#readPos[k2] + 1] = ridx
            end
        end
        local function deadStore(kid, idx)
            local ps = readPos[kid]
            if not ps then return true end
            for _, p in ipairs(ps) do
                if p > idx then return false end
            end
            return true
        end
        local function isBoilerPair(pair, idx)
            if isKind(pair.lhs, Kind.AssignmentVariable) and pair.lhs.symbol == M.pos then
                if isNumLit(pair.rhs) and pair.rhs.value == H then
                    return "jmp"
                end
                return false
            end
            if not isKind(pair.lhs, Kind.AssignmentVariable) then return false end
            local rk = regKeyOf(Ast.VariableExpression(pair.lhs.symbol), M)
            if not rk then return false end
            local kid = keyId(rk)
            local r0 = pair.rhs
            if isKind(r0, Kind.NilExpression) and deadStore(kid, idx) then
                return "pure"
            end
            if (isKind(r0, Kind.StringExpression) or isNumLit(r0))
                and (work[kid] or not deadStore(kid, idx)) then
                return "pure"
            end
            if not work[kid] then return false end
            local r = pair.rhs
            -- index read tmp[k] / copy / table-with-call / nil
            if isKind(r, Kind.IndexExpression) then return "copy" end
            if isKind(r, Kind.NilExpression) then return "copy" end
            if isKind(r, Kind.VariableExpression) then return "copy" end
            if isKind(r, Kind.TableConstructorExpression) then
                for _, en in ipairs(r.entries) do
                    if en.key then return false end
                    if not isKind(en.value, Kind.FunctionCallExpression) then return false end
                end
                return "calltbl"
            end
            if isKind(r, Kind.FunctionCallExpression) then return "copy" end
            return false
        end
        local i = #pre.stats
        while i >= 1 do
            local st = pre.stats[i]
            local allBoiler = #statPairs(st) > 0
            for _, pair in ipairs(statPairs(st)) do
                if not isBoilerPair(pair, i) then
                    if os.getenv("DEOB_DEBUG") then
                        local nm = isKind(pair.lhs, Kind.AssignmentVariable)
                            and tostring(pair.lhs.symbol.name) or "?"
                        print("for-in strip stop at st", i, "target", nm,
                            "rhs", pair.rhs and pair.rhs.kind,
                            "work member:", isKind(pair.lhs, Kind.AssignmentVariable)
                            and tostring(work[keyId(regKeyOf(Ast.VariableExpression(pair.lhs.symbol), M))]) or "?")
                    end
                    allBoiler = false break
                end
            end
            if not allBoiler then break end
            for _, pair in ipairs(statPairs(st)) do
                local kid = nil
                if isKind(pair.lhs, Kind.AssignmentVariable) then
                    local rk = regKeyOf(Ast.VariableExpression(pair.lhs.symbol), M)
                    kid = rk and keyId(rk) or nil
                end
                if kid then
                    -- backward scan: the FIRST setter (latest statement in
                    -- execution order) wins; earlier defs are stale
                    if defs[kid] == nil or isKind(defs[kid], Kind.NilExpression) then
                        defs[kid] = pair.rhs
                    end
                    fn.machinery[kid] = true
                    local reads = {}
                    collectRegReads(fn, pair.rhs, reads)
                    for rk in pairs(reads) do work[rk] = true end
                end
            end
            popped = popped + 1
            i = i - 1
        end
        if popped > 0 then
            -- keep the statements in the block (their register defs stay
            -- visible to the materializer) but suppress emission
            fn.inlineStated = fn.inlineStated or {}
            for j = i + 1, #pre.stats do
                fn.inlineStated[pre.stats[j]] = true
                registerVarargCapture(fn, pre.stats[j])
            end
        end
    end
    if popped == 0 then
        error("cffstruct: for-in setup not found (header " .. tostring(H) .. ")")
    end

    local function resolveSetup(kid, depth)
        depth = depth or 0
        if depth > 20 then error("cffstruct: for-in resolve depth") end
        local d = defs[kid]
        if not d then return nil end
        if isKind(d, Kind.IndexExpression)
            and isKind(d.base, Kind.VariableExpression) then
            -- ENV read: the value is the global (matExpr maps it); do not
            -- recurse into the env table register
            if d.base.symbol == M.env then return cloneExpr(d) end
            local bk = keyId(regKeyOf(d.base, M))
            if defs[bk] and isKind(defs[bk], Kind.TableConstructorExpression) then
                local tbl = defs[bk]
                -- {CALL} with a single expanding call element: the register
                -- holds the N-th return of CALL (Lua table-constructor
                -- expansion) -> marker consumed by the single-call detection
                if #tbl.entries == 1 and isKind(tbl.entries[1], Kind.TableEntry)
                    and isKind(tbl.entries[1].value, Kind.FunctionCallExpression)
                    and isNumLit(d.index) then
                    return { __callReturn = tbl.entries[1].value, __retIdx = d.index.value }
                end
                local en = tbl.entries[d.index.value]
                if en and isKind(en.value, Kind.FunctionCallExpression) then
                    return cloneExpr(en.value)
                end
            end
            if defs[bk] then
                return resolveSetup(bk, depth + 1)
            end
            return d
        end
        if isKind(d, Kind.VariableExpression) then
            local bk = keyId(regKeyOf(d, M))
            if defs[bk] then return resolveSetup(bk, depth + 1) end
        end
        -- register holds a creator table {CALL} built from one expanding
        -- call: the for-in protocol consumes the call's returns directly
        -- (T[1] = iter, T[2] = state, T[3] = ctrl), so emit the call itself
        if isKind(d, Kind.TableConstructorExpression)
            and #d.entries == 1 and isKind(d.entries[1], Kind.TableEntry)
            and isKind(d.entries[1].value, Kind.FunctionCallExpression) then
            return { __callReturn = d.entries[1].value, __retIdx = 1 }
        end
        return cloneExpr(d)
    end

    -- iterator expressions from the iter call lhs
    local iterKid = keyId(regKeyOf(iterCall.base, M))
    local iterExpr = resolveSetup(iterKid)
    if not iterExpr then
        error("cffstruct: for-in iterator unresolved (header " .. tostring(H) .. ")")
    end
    local stateKid = iterCall.args[1] and keyId(regKeyOf(iterCall.args[1], M)) or nil
    local ctrlKid = iterCall.args[2] and keyId(regKeyOf(iterCall.args[2], M)) or nil
    local stateExpr = (stateKid and resolveSetup(stateKid)) or Ast.NilExpression()
    local ctrlExpr = (ctrlKid and resolveSetup(ctrlKid)) or Ast.NilExpression()

    -- single-call form: iter/state/ctrl are returns 1/2/3 of ONE multi-return
    -- call ({ipairs(t)} expanded into F[1],F[2],F[3]) -> `for k,v in ipairs(t) do`
    local callExpr = nil
    do
        local function sameCall(a, b)
            return type(a) == "table" and a.__callReturn ~= nil
                and type(b) == "table" and b.__callReturn ~= nil
                and a.__callReturn == b.__callReturn
        end
        if type(iterExpr) == "table" and iterExpr.__callReturn
            and iterExpr.__retIdx == 1
            and (sameCall(iterExpr, stateExpr) and sameCall(iterExpr, ctrlExpr)
                or (stateExpr == nil or stateExpr.__callReturn == nil)
                    and (ctrlExpr == nil or ctrlExpr.__callReturn == nil)) then
            -- either the full F[1]/F[2]/F[3] expansion of ONE call, or the
            -- creator-table form {CALL} (T[i] = i-th return): both reconstruct
            -- to `for ... in CALL do`
            callExpr = iterExpr.__callReturn
            iterExpr = nil
            stateExpr = nil
            ctrlExpr = nil
        end
    end

    -- loop symbols: lhs[2..n] of the iter call + v1 from the body copy
    local bodyBlk = blocks[e.A]
    local symbols = {}
    -- first symbol: body copies ctrl into it
    local v1Kid
    for si, st in ipairs(bodyBlk.stats) do
        for _, pair in ipairs(statPairs(st)) do
            if isKind(pair.lhs, Kind.AssignmentVariable)
                and isKind(pair.rhs, Kind.VariableExpression) then
                local srcKid = keyId(regKeyOf(pair.rhs, M))
                for _, l in ipairs(iterStat.lhs) do
                    if keyId(regKeyOf(Ast.VariableExpression(l.symbol), M)) == srcKid then
                        v1Kid = keyId(regKeyOf(Ast.VariableExpression(pair.lhs.symbol), M))
                    end
                end
            end
        end
        if v1Kid then break end
    end
    if not v1Kid then error("cffstruct: for-in first loop var not found") end
    symbols[#symbols + 1] = v1Kid
    fn.machinery[v1Kid] = true
    for li = 2, #iterStat.lhs do
        local kid = keyId(regKeyOf(Ast.VariableExpression(iterStat.lhs[li].symbol), M))
        symbols[#symbols + 1] = kid
        fn.machinery[kid] = true
    end
    -- strip the loop var copies + upvalue rebind junk from the body entry
    -- (per-pair: keep sibling pairs of parallel assignments)
    do
        local kept = {}
        for si, st in ipairs(bodyBlk.stats) do
            local keptPairs = {}
            for _, pair in ipairs(statPairs(st)) do
                local drop = false
                if isKind(pair.lhs, Kind.AssignmentVariable) then
                    local kid = keyId(regKeyOf(Ast.VariableExpression(pair.lhs.symbol), M))
                    for _, sk in ipairs(symbols) do
                        if kid == sk then drop = true end
                    end
                end
                if isKind(pair.rhs, Kind.FunctionCallExpression)
                    and isKind(pair.rhs.base, Kind.VariableExpression)
                    and pair.rhs.base.symbol == M.alloc then
                    drop = true
                end
                if isKind(pair.lhs, Kind.AssignmentIndexing)
                    and isKind(pair.lhs.base, Kind.VariableExpression)
                    and pair.lhs.base.symbol == M.upt then
                    drop = true
                end
                if not drop then keptPairs[#keptPairs + 1] = pair end
            end
            local all = #statPairs(st)
            if #keptPairs == all then
                kept[#kept + 1] = st
            elseif #keptPairs > 0 then
                local lhs2, rhs2 = {}, {}
                for _, p2 in ipairs(keptPairs) do
                    lhs2[#lhs2 + 1] = p2.lhs
                    rhs2[#rhs2 + 1] = p2.rhs
                end
                kept[#kept + 1] = Ast.AssignmentStatement(lhs2, rhs2)
            end
        end
        bodyBlk.stats = kept
    end

    -- single-call form: position-aware one-level resolution of the call's
    -- register arguments against the pre block (loop-var slots are shared
    -- with setup registers, so resolveRegExpr cannot see their setup values)
    if callExpr then
        -- positional resolution: locate the statement that built the creator
        -- call and resolve every register read inside it as of that position.
        -- Registers are recycled inside the pre block; materialization-time
        -- resolution (last def wins) can grab an unrelated value — e.g. the
        -- creator table itself for the iterator-function slot, or a dead
        -- string store over the iterator source
        local resolvedPos = false
        do
            local preBlk0 = (prevId and blocks[prevId]) or blocks[H]
            local creatorIdx = nil
            if preBlk0 then
                for idx, st in ipairs(preBlk0.stats) do
                    for _, pair in ipairs(statPairs(st)) do
                        if pair.rhs == callExpr then creatorIdx = idx end
                        if isKind(pair.rhs, Kind.TableConstructorExpression) then
                            for _, en in ipairs(pair.rhs.entries) do
                                if en.value == callExpr then creatorIdx = idx end
                            end
                        end
                    end
                    if creatorIdx then break end
                end
            end
            if creatorIdx then
                -- snap[i] = register defs active BEFORE statement i (a def
                -- recorded at statement j becomes visible at j+1: parallel
                -- assignment semantics, rhs reads see the previous values)
                local snap = {}
                local acc = {}
                for idx, st in ipairs(preBlk0.stats) do
                    snap[idx] = acc
                    local nxt = {}
                    for k, v in pairs(acc) do nxt[k] = v end
                    for _, pair in ipairs(statPairs(st)) do
                        if isKind(pair.lhs, Kind.AssignmentVariable)
                            and type(pair.rhs) == "table"
                            and not isKind(pair.rhs, Kind.NilExpression) then
                            local rk = regKeyOf(Ast.VariableExpression(pair.lhs.symbol), M)
                            if rk then nxt[keyId(rk)] = { rhs = pair.rhs, idx = idx } end
                        end
                    end
                    acc = nxt
                end
                local function posResolve(expr, idx, depth)
                    depth = depth or 0
                    if depth > 10 or type(expr) ~= "table" then return expr end
                    if isKind(expr, Kind.FunctionLiteralExpression) then
                        -- closure bodies have their own scope/upvalues
                        return expr
                    end
                    if isKind(expr, Kind.VariableExpression) then
                        local rk = regKeyOf(expr, M)
                        local kid = rk and keyId(rk) or nil
                        local d = kid and snap[idx] and snap[idx][kid] or nil
                        if d and d.idx < idx then
                            local r2 = d.rhs
                            -- only value-shaped defs are safe to move: no
                            -- calls (side effects) and no closures (identity)
                            if isKind(r2, Kind.StringExpression)
                                or isKind(r2, Kind.NumberExpression)
                                or isKind(r2, Kind.BooleanExpression)
                                or isKind(r2, Kind.VariableExpression)
                                or isKind(r2, Kind.IndexExpression)
                                or isKind(r2, Kind.AddExpression)
                                or isKind(r2, Kind.SubExpression)
                                or isKind(r2, Kind.MulExpression)
                                or isKind(r2, Kind.DivExpression)
                                or isKind(r2, Kind.ModExpression)
                                or isKind(r2, Kind.StrCatExpression)
                                or isKind(r2, Kind.TableConstructorExpression) then
                                return posResolve(cloneExpr(r2), d.idx, depth + 1)
                            end
                        end
                        return expr
                    end
                    for k, v in pairs(expr) do
                        if k ~= "kind" and k ~= "symbol" and k ~= "isConstant"
                            and type(v) == "table" then
                            if v.kind then
                                expr[k] = posResolve(v, idx, depth + 1)
                            else
                                for i, it in ipairs(v) do
                                    if type(it) == "table" and it.kind then
                                        v[i] = posResolve(it, idx, depth + 1)
                                    end
                                end
                            end
                        end
                    end
                    return expr
                end
                callExpr = posResolve(cloneExpr(callExpr), creatorIdx, 0)
                resolvedPos = true
            end
        end
        if not resolvedPos then
            -- fallback: the call's BASE register shares a slot with the
            -- creator table (register reuse); resolve it through the setup
            -- defs so the generic block-wide def search cannot pick the table
            -- construction instead
            if isKind(callExpr.base, Kind.VariableExpression) then
                local bk = keyId(regKeyOf(callExpr.base, M))
                if bk then
                    local okB, d2 = pcall(resolveSetup, bk)
                    if okB and type(d2) == "table" then
                        if d2.__callReturn then
                            callExpr.base = d2.__callReturn.base
                        elseif d2.kind then
                            callExpr.base = d2
                        end
                    end
                end
            end
            local preBlk = (prevId and blocks[prevId]) or blocks[H]
            if preBlk then
                local posMap = {}
                for idx, st in ipairs(preBlk.stats) do
                    for _, pair in ipairs(statPairs(st)) do
                        if isKind(pair.lhs, Kind.AssignmentVariable)
                            and not isKind(pair.rhs, Kind.NilExpression) then
                            local rk = regKeyOf(Ast.VariableExpression(pair.lhs.symbol), M)
                            if rk then posMap[keyId(rk)] = { idx = idx, rhs = pair.rhs } end
                        end
                    end
                end
                local newArgs = {}
                for ai, argx in ipairs(callExpr.args) do
                    local done = false
                    if isKind(argx, Kind.VariableExpression) then
                        local rk = regKeyOf(argx, M)
                        if rk then
                            local pm = posMap[keyId(rk)]
                            if pm then
                                newArgs[ai] = cloneExpr(pm.rhs)
                                done = true
                            end
                        end
                    end
                    if not done then newArgs[ai] = argx end
                end
                callExpr = Ast.FunctionCallExpression(callExpr.base, newArgs)
            end
        end
    end

    local bodyNodes = buildTree(fn, e.A, {}, { header = H, bodySet = hdr.body, exitId = e.B }, C)
    if os.getenv("DEOB_FORIN_DBG") then
        local function kn(x)
            local s = tostring(type(x) == "table" and x.kind or x)
            return s
        end
        local function dumpE(x, ind)
            ind = ind or "  "
            if type(x) == "table" and x.__callReturn then
                print(ind .. "[marker retIdx=" .. tostring(x.__retIdx) .. "]")
                dumpE(x.__callReturn, ind .. "  ")
                return
            end
            if not (type(x) == "table" and x.kind) then print(ind .. tostring(x)) return end
            local desc = kn(x)
            if isKind(x, Kind.FunctionCallExpression) then
                print(ind .. "call:")
                dumpE(x.base, ind .. "  ")
                for _, a in ipairs(x.args) do dumpE(a, ind .. "  arg:") end
            elseif isKind(x, Kind.VariableExpression) then
                print(ind .. "var " .. tostring(x.symbol and x.symbol.name))
            elseif isKind(x, Kind.StringExpression) then
                print(ind .. "str " .. tostring(x.value))
            elseif isKind(x, Kind.NumberExpression) then
                print(ind .. "num " .. tostring(x.value))
            elseif isKind(x, Kind.BinaryExpression) then
                io.write(ind .. "bin(" .. tostring(x.operation) .. ") ")
                dumpE(x.lhs, "")
                io.write(" , ")
                dumpE(x.rhs, "")
                print("")
            elseif isKind(x, Kind.TableConstructorExpression) then
                print(ind .. "tbl:")
                for _, en in ipairs(x.entries) do dumpE(en.value, ind .. "  e:") end
            elseif isKind(x, Kind.IndexExpression) then
                print(ind .. "index:")
                dumpE(x.base, ind .. "  ")
                dumpE(x.index, ind .. "  ")
            else
                print(ind .. desc)
            end
        end
        local function dumpSt(st, ind)
            ind = ind or "  "
            if isKind(st, Kind.AssignmentStatement) then
                io.write(ind .. "ASSIGN ")
                for i, l in ipairs(st.lhs) do
                    if isKind(l, Kind.AssignmentVariable) then
                        io.write(tostring(l.symbol.name) .. (i < #st.lhs and ", " or " "))
                    elseif isKind(l, Kind.AssignmentIndexing) then
                        io.write("IDX[")
                        dumpE(l.base, "")
                        io.write("][")
                        dumpE(l.index, "")
                        io.write("] ")
                    end
                end
                io.write("= ")
                for i, r in ipairs(st.rhs) do
                    dumpE(r, "")
                    io.write(" ")
                end
                print("")
            elseif isKind(st, Kind.LocalVariableDeclaration) then
                print(ind .. "LOCAL x" .. #st.variables)
            else
                print(ind .. kn(st))
            end
        end
        print("[forin @" .. tostring(H) .. "] callExpr=" .. tostring(callExpr ~= nil)
            .. " iterKind=" .. (iterExpr and tostring(iterExpr.kind) or tostring(iterExpr)))
        print("  check block " .. tostring(C) .. " stats:")
        for _, st in ipairs(blocks[C].stats) do dumpSt(st, "    ") end
        print("  pre block " .. tostring(prevId) .. " stats:")
        if prevId then
            for si, st in ipairs(blocks[prevId].stats) do
                io.write("    #" .. si .. " ")
                dumpSt(st, "")
            end
        end
        if callExpr then dumpE(callExpr, "  callExpr>") end
        if iterExpr and not callExpr then dumpE(iterExpr, "  iterExpr>") end
        if stateExpr and not callExpr then dumpE(stateExpr, "  stateExpr>") end
    end
    return {
        t = "forin", symbols = symbols,
        callExpr = callExpr,
        iterExpr = iterExpr, stateExpr = stateExpr, ctrlExpr = ctrlExpr,
        bodyN = bodyNodes, exitId = e.B, checkBlock = C, preId = prevId,
    }, e.B
end

-- candidate pre blocks for a loop header: the walk's previous block first,
-- then other non-back-edge predecessors (scope-cleanup paths may merge into
-- the loop entry without carrying the setup)
function SS.preCandidates(fn, H, prevId)
    local cands = {}
    local seen = {}
    local function add(id)
        if id and fn.set[id] and not seen[id] and id ~= H then
            seen[id] = true
            cands[#cands + 1] = id
        end
    end
    add(prevId)
    if fn.cfg and fn.cfg.preds[H] then
        for p in pairs(fn.cfg.preds[H]) do add(p) end
    end
    return cands
end

SS.buildTree = buildTree
SS.newFn = newFn
SS.quickVarScan = quickVarScan
SS.collectRegReads = collectRegReads
SS.statPairs = statPairs
SS.keyId = keyId
SS.regKeyOf = regKeyOf
SS.cloneExpr = cloneExpr
SS.foldAndOr = foldAndOr
SS.computeCfg = computeCfg
SS.reachSet = reachSet
SS.isIdentName = isIdentName
SS.BINARY_CTORS = BINARY_CTORS
SS.substituteRegs = substituteRegs

return SS
