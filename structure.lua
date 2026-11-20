-- deob CFG structurer: block graph -> structured Lua statements
local Ast = require("prometheus.ast")
local Kind = Ast.AstKind
local Lib = require("lib")

local St = {}
local nameCounter = 0
local function newName(stem)
    nameCounter = nameCounter + 1
    return Ast.LocalSymbol(stem .. "_" .. nameCounter)
end
local function N(v) return Ast.NumberExpression(v) end
local function V(s) return Ast.VariableExpression(s) end

-- ---------------------------------------------------------------- graph utils

local function computeDoms(ids, succOf, entry)
    local dom = {}
    local all = {}
    for _, id in ipairs(ids) do all[id] = true end
    for _, id in ipairs(ids) do
        dom[id] = {}
        for d in pairs(all) do dom[id][d] = true end
    end
    dom[entry] = {[entry] = true}
    local changed = true
    while changed do
        changed = false
        for _, id in ipairs(ids) do
            if id ~= entry then
                local new = {}
                for d in pairs(all) do new[d] = true end
                local any = false
                for _, p in ipairs(ids) do
                    if succOf[p] and succOf[p][id] then
                        any = true
                        for d in pairs(new) do
                            if not dom[p][d] then new[d] = nil end
                        end
                    end
                end
                if not any then new = {} end
                new[id] = true
                for d in pairs(dom[id]) do
                    if not new[d] then changed = true; dom[id][d] = nil end
                end
                for d in pairs(new) do
                    if not dom[id][d] then changed = true; dom[id][d] = true end
                end
            end
        end
    end
    return dom
end

local function computePostDoms(ids, succOf, roots)
    -- dominators on reversed graph: a node's "predecessors" in the reversed
    -- graph are the node's ORIGINAL successors
    local predOf = {}
    for _, id in ipairs(ids) do predOf[id] = {} end
    for _, p in ipairs(ids) do
        for s in pairs(succOf[p] or {}) do
            predOf[p][s] = true
        end
    end
    local dom = {}
    local all = {}
    for _, id in ipairs(ids) do all[id] = true end
    for _, id in ipairs(ids) do
        dom[id] = {}
        for d in pairs(all) do dom[id][d] = true end
    end
    for _, r in ipairs(roots) do dom[r] = {[r] = true} end
    local changed = true
    while changed do
        changed = false
        for _, id in ipairs(ids) do
            local isRoot = false
            for _, r in ipairs(roots) do if r == id then isRoot = true end end
            if not isRoot then
                local new = nil
                local any = false
                for p in pairs(predOf[id]) do
                    any = true
                    if not new then
                        new = {}
                        for d in pairs(dom[p]) do new[d] = true end
                    else
                        for d in pairs(new) do
                            if not dom[p][d] then new[d] = nil end
                        end
                    end
                end
                if not any then new = {} end
                new[id] = true
                for d in pairs(dom[id]) do
                    if not new[d] then changed = true; dom[id][d] = nil end
                end
                for d in pairs(new) do
                    if not dom[id][d] then changed = true; dom[id][d] = true end
                end
            end
        end
    end
    return dom
end

-- ---------------------------------------------------------------- helpers

local function exprUses(expr, sym)
    local found = false
    Lib.walk(expr, function(n)
        if n.kind == Kind.VariableExpression and n.symbol == sym then found = true end
    end)
    return found
end

-- inline single definitions into an expression (with dominance check callback)
local function inlineExpr(expr, fc, domOf, blockId, depth)
    depth = depth or 0
    if depth > 12 or expr == nil then return expr end
    local function rewrite(e)
        if e == nil or type(e) ~= "table" or not e.kind then return e end
        if e.kind == Kind.VariableExpression then
            local sd = fc.singleDefs[e.symbol]
            if sd and domOf and domOf[blockId] and domOf[blockId][sd.block] then
                return rewrite(inlineExpr(sd.rhs, fc, domOf, blockId, depth + 1))
            end
            return e
        end
        local function rec(x) return rewrite(x) end
        if e.lhs ~= nil or e.rhs ~= nil then
            local l, r = rec(e.lhs), rec(e.rhs)
            if l == e.lhs and r == e.rhs then return e end
            return Lib.rebuildExpr(e, l, r)
        end
        if e.kind == Kind.FunctionCallExpression then
            local b = rec(e.base)
            local args = {}
            for _, a in ipairs(e.args) do args[#args+1] = rec(a) end
            return Ast.FunctionCallExpression(b, args)
        end
        if e.kind == Kind.IndexExpression then
            local b, i = rec(e.base), rec(e.index)
            if b == e.base and i == e.index then return e end
            return Ast.IndexExpression(b, i)
        end
        if e.kind == Kind.TableConstructorExpression then
            local entries = {}
            for _, en in ipairs(e.entries) do
                local k2 = en.key and rec(en.key) or nil
                local v2 = rec(en.value)
                if en.kind == Kind.KeyedTableEntry then
                    entries[#entries+1] = Ast.KeyedTableEntry(k2, v2)
                else
                    entries[#entries+1] = Ast.TableEntry(v2)
                end
            end
            return Ast.TableConstructorExpression(entries)
        end
        return e
    end
    return rewrite(expr)
end

-- ---------------------------------------------------------------- structurer

function St.structure(_, fc, f, B, opts)
    local M = opts.M
    local regSet = opts.regSet
    local retSym = opts.retSym
    local rw = opts.rw or function(e) return e end

    -- collect ids
    local ids = {}
    for id in pairs(f.reach) do ids[#ids+1] = id end

    -- single definitions (for inlining)
    fc.singleDefs = {}
    local defCount = {}
    for _, id in ipairs(ids) do
        for _, st in ipairs(B[id].out or {}) do
            if st.kind == Kind.AssignmentStatement then
                for li, l in ipairs(st.lhs) do
                    if l.kind == Kind.AssignmentVariable and regSet[l.symbol] then
                        defCount[l.symbol] = (defCount[l.symbol] or 0) + 1
                        fc.singleDefs[l.symbol] = {block = id, rhs = st.rhs[li]}
                    end
                end
            end
        end
    end
    for sym, c in pairs(defCount) do
        if c > 1 then fc.singleDefs[sym] = nil end
    end

    -- CFG successors
    local succOf = {}
    for _, id in ipairs(ids) do
        succOf[id] = {}
        local t = B[id].transfer
        if t.type == "goto" then succOf[id][t.target] = true
        elseif t.type == "cond" then
            if t.t then succOf[id][t.t] = true end
            if t.f then succOf[id][t.f] = true end
        end
    end

    -- dominators & back edges
    local dom = computeDoms(ids, succOf, f.entryId)
    fc.dom = dom
    local backEdges = {}
    for _, x in ipairs(ids) do
        for y in pairs(succOf[x]) do
            if dom[y] and dom[y][x] then
                backEdges[#backEdges+1] = {from = x, to = y}
            end
        end
    end

    -- loop records grouped by header
    local loopByHeader = {}
    for _, be in ipairs(backEdges) do
        local h = be.to
        local L = loopByHeader[h]
        if not L then
            L = {header = h, nodes = {}, backEdges = {}, exits = nil, kind = nil}
            loopByHeader[h] = L
        end
        L.backEdges[#L.backEdges+1] = be
    end
    for h, L in pairs(loopByHeader) do
        -- natural loop: nodes that can reach a back-edge source without passing h
        local inLoop = {[h] = true}
        local stack = {}
        for _, be in ipairs(L.backEdges) do
            if not inLoop[be.from] then
                inLoop[be.from] = true
                stack[#stack+1] = be.from
            end
        end
        while #stack > 0 do
            local x = table.remove(stack)
            for _, p in ipairs(ids) do
                if succOf[p] and succOf[p][x] and not inLoop[p] then
                    inLoop[p] = true
                    stack[#stack+1] = p
                end
            end
        end
        L.nodes = inLoop
    end

    -- classify loops
    local function findForSetup(h)
        -- predecessor of h with 'for' tonumber fingerprints
        for _, p in ipairs(ids) do
            if succOf[p] and succOf[p][h] and B[p].out then
                local rI, rF, rS
                local inits = {}
                for _, st in ipairs(B[p].out) do
                    if st.kind == Kind.AssignmentStatement and #st.lhs == 1
                        and st.lhs[1].kind == Kind.AssignmentVariable then
                        local rhs = st.rhs[1]
                        -- tonumber(x) or error("...")
                        if rhs.kind == Kind.OrExpression
                            and rhs.lhs.kind == Kind.FunctionCallExpression
                            and rhs.rhs.kind == Kind.FunctionCallExpression then
                            local msg
                            Lib.walk(rhs.rhs, function(n)
                                if n.kind == Kind.StringExpression then msg = n.value end
                            end)
                            local reg = st.lhs[1].symbol
                            if msg and msg:find("initial value must be a number") then rI = reg
                            elseif msg and msg:find("'for' limit must be a number") then rF = reg
                            elseif msg and msg:find("'for' step must be a number") then rS = reg end
                        end
                    end
                end
                if rI and rF and rS then
                    -- init exprs: first assignments to rI/rF/rS in this block
                    local first = {}
                    for _, st in ipairs(B[p].out) do
                        if st.kind == Kind.AssignmentStatement then
                            for li, l in ipairs(st.lhs) do
                                if l.kind == Kind.AssignmentVariable then
                                    local s = l.symbol
                                    if (s == rI or s == rF or s == rS) and not first[s] then
                                        first[s] = st.rhs[li]
                                    end
                                end
                            end
                        end
                    end
                    -- current register: assigned rI - rS in this block
                    local rC
                    for _, st in ipairs(B[p].out) do
                        if st.kind == Kind.AssignmentStatement then
                            for li, l in ipairs(st.lhs) do
                                local rhs = st.rhs[li]
                                if rhs.kind == Kind.SubExpression then
                                    local l2, r2 = rhs.lhs, rhs.rhs
                                    if l2.kind == Kind.VariableExpression and r2.kind == Kind.VariableExpression
                                        and ((l2.symbol == rI and r2.symbol == rS)
                                             or (l2.symbol == rS and r2.symbol == rI)) then
                                        rC = l.symbol
                                    end
                                end
                            end
                        end
                    end
                    if rC then
                        return {setup = p, rI = rI, rF = rF, rS = rS, rC = rC,
                            init = first[rI], final = first[rF], step = first[rS]}
                    end
                end
            end
        end
        return nil
    end

    local function classifyLoop(h, L)
        -- repeat: header transfer is (cond and exit) or header
        local ht = B[h].transfer
        if ht.type == "cond" and ht.f == h then
            L.kind = "repeat"
            L.check = h
            L.exit = ht.t
            L.entry = h
            return true
        end
        -- repeat: back edge K->h where K has cond with f == h (check block)
        for _, be in ipairs(L.backEdges) do
            local K = be.from
            local kt = B[K] and B[K].transfer
            if K ~= h and kt and kt.type == "cond" and kt.f == h and kt.t and kt.t ~= h
                and B[h].transfer.type ~= "cond" then
                L.kind = "repeat"
                L.check = K
                L.exit = kt.t
                L.entry = h
                return true
            end
        end
        -- repeat: check cond lives in the back-edge source itself
        -- (a) cond t == h: loop while true, exit when falsy (polarity flipped)
        -- (b) cond f == h: exit when truthy (standard repeat-until)
        for _, be in ipairs(L.backEdges) do
            local G = be.from
            local gt = B[G] and B[G].transfer
            if G ~= h and gt and gt.type == "cond"
                and ((gt.t == h and gt.f and gt.f ~= h) or (gt.f == h and gt.t and gt.t ~= h))
                and B[h].transfer.type ~= "cond" then
                L.kind = "repeat"
                L.check = G
                L.exit = gt.t == h and gt.f or gt.t
                L.entry = h
                L.condTrueLoops = (gt.t == h)
                return true
            end
        end
        -- repeat: back edge G->h via goto; the check cond lives in a
        -- predecessor K of G (JTRUE exit / fall-through to JMP start)
        do
            local predOf = {}
            for _, x in ipairs(ids) do
                local t2 = B[x] and B[x].transfer
                if t2 and t2.type == "goto" and t2.target then
                    predOf[t2.target] = predOf[t2.target] or {}
                    predOf[t2.target][x] = true
                end
            end
            for _, be in ipairs(L.backEdges) do
                local G = be.from
                if G ~= h and B[G] and B[G].transfer.type == "goto" then
                    for K in pairs(predOf[G] or {}) do
                        local kt = B[K] and B[K].transfer
                        if K ~= h and kt and kt.type == "cond" and kt.f == G
                            and kt.t and kt.t ~= h and kt.t ~= G
                            and B[h].transfer.type ~= "cond" then
                            L.kind = "repeat"
                            L.check = K
                            L.exit = kt.t
                            L.entry = h
                            return true
                        end
                    end
                end
            end
        end
        local setup = findForSetup(h)
        if setup then
            L.kind = "for"
            L.setup = setup
            L.exit = ht.f
            L.entry = ht.t
            return true
        end
        -- for-in: header contains iterator call assignment
        for _, st in ipairs(B[h].out or {}) do
            if st.kind == Kind.AssignmentStatement
                and st.rhs[1] and st.rhs[1].kind == Kind.FunctionCallExpression
                and st.rhs[1].base.kind == Kind.VariableExpression
                and #st.rhs[1].args == 2
                and ht.type == "cond" then
                L.kind = "forin"
                L.iterStat = st
                L.exit = ht.f
                L.entry = ht.t
                return true
            end
        end
        -- plain while
        if ht.type == "cond" and ht.t and ht.f then
            L.kind = "while"
            L.exit = ht.f
            L.entry = ht.t
            return true
        end
        if os.getenv("DEOB_DEBUG") then
            Lib.log(string.format("  [dbg] classifyLoop failed: header %s kind=%s t.type=%s t=%s f=%s backedges=%d",
                tostring(h), tostring(L.kind), tostring(ht.type), tostring(ht.t), tostring(ht.f), #L.backEdges))
            for _, be in ipairs(L.backEdges) do
                local G = be.from
                local gt = B[G] and B[G].transfer
                Lib.log(string.format("    [dbg] backedge from %s: type=%s target=%s t=%s f=%s",
                    tostring(G), tostring(gt and gt.type), tostring(gt and gt.target),
                    tostring(gt and gt.t), tostring(gt and gt.f)))
                for _, x in ipairs(ids) do
                    local t2 = B[x] and B[x].transfer
                    if t2 and t2.type == "goto" and t2.target == G then
                        Lib.log(string.format("      [dbg] pred-of-G %s: type=%s t=%s f=%s",
                            tostring(x), tostring(t2.type), tostring(t2.t), tostring(t2.f)))
                    end
                    if t2 and t2.type == "cond" and (t2.t == G or t2.f == G) then
                        Lib.log(string.format("      [dbg] cond-pred-of-G %s: t=%s f=%s",
                            tostring(x), tostring(t2.t), tostring(t2.f)))
                    end
                end
            end
        end
        return false
    end

    -- emitSeq state
    local emitted = {}
    f.hasContinue = false
    f.fallback = false

    local emitSeq  -- forward

    local function condExpr(c, blockId)
        return inlineExpr(fc.rw and fc.rw(c, fc) or c, fc, nil, blockId)
    end

    emitSeq = function(startId, stopSet, loopStack, depth)
        local out = {}
        local id = startId
        local guard = 0
        while true do
            guard = guard + 1
            if guard > 5000 or depth > 60 then
                f.fallback = true
                if os.getenv("DEOB_DEBUG") then
                    Lib.log(string.format(
                        "  [dbg] fallback at structure.lua:393 block=%s guard=%d depth=%d fn=%s",
                        tostring(id), guard, depth, tostring(f.entryId)))
                    if guard > 5000 then
                        local bt = B[id] and B[id].transfer
                        Lib.log(string.format("  [dbg] stuck block %s: type=%s target=%s t=%s f=%s emitted=%s inLoopByHeader=%s",
                            tostring(id), tostring(bt and bt.type), tostring(bt and bt.target),
                            tostring(bt and bt.t), tostring(bt and bt.f), tostring(emitted[id]),
                            tostring(loopByHeader[id] ~= nil)))
                    end
                end
                return out, "hardstop"
            end
            if id == nil then
                return out, "returned"
            end
            if stopSet[id] then
                return out, "stop"
            end
            do
                local innermost = (loopStack.order or {})[#(loopStack.order or {})]
                if innermost and innermost.kind == "repeat" and id == innermost.check then
                    -- repeat body ends at the check block: emit its stats, signal end
                    if emitted[id] then return out, "repeatend" end
                    emitted[id] = true
                    for _, s2 in ipairs(B[id].out or {}) do out[#out+1] = s2 end
                    return out, "repeatend"
                end
            end
            -- loop header reached from outside its loop: emit the whole loop
            if loopByHeader[id] and not loopStack[id] and not emitted[id] then
                local stats2, how = emitLoop(id, loopStack, depth)
                for _, s in ipairs(stats2 or {}) do out[#out+1] = s end
                if f.fallback then return out, "hardstop" end
                if how == "returned" then return out, "returned" end
                if how == "notloop" then
                    -- header treated as ordinary block: retry this id
                    id = id
                else
                    emitted[id] = true
                    id = loopByHeader[id].exit
                end
            else
                local b = B[id]
                if not b then return out, "returned" end
                if emitted[id] then
                    -- branch into already emitted code: treat as stop (loop close)
                    return out, "stop"
                end
                emitted[id] = true
                for _, s in ipairs(b.out or {}) do out[#out+1] = s end
                local t = b.transfer
                if t.type == "return" then
                -- pending return value recorded during rewrite
                local pv = fc.pendingReturn
                fc.pendingReturn = nil
                if pv and pv.kind == Kind.FunctionCallExpression
                    and pv.base.kind == Kind.VariableExpression
                    and pv.base.symbol == M.pack then
                    local args = {}
                    for _, a in ipairs(pv.args) do
                        if a.kind == Kind.FunctionCallExpression and a.base.kind == Kind.VariableExpression
                            and a.base.symbol == M.unpackPacked then
                            args[#args+1] = a.args[1]  -- return f(...)
                        else
                            args[#args+1] = a
                        end
                    end
                    out[#out+1] = Ast.ReturnStatement(args)
                elseif pv then
                    out[#out+1] = Ast.ReturnStatement({pv})
                else
                    out[#out+1] = Ast.ReturnStatement({})
                end
                return out, "returned"
            elseif t.type == "goto" then
                id = t.target
            elseif t.type == "opaque" then
                f.fallback = true
                if os.getenv("DEOB_DEBUG") then Lib.log("  [dbg] fallback at structure.lua:447 (block " .. tostring(id or h or "?") .. ")") end
                return out, "hardstop"
            elseif t.type == "cond" then
                -- loop headers are handled by the loop machinery below
                if loopByHeader[id] and not loopStack[id] then
                    local stats2, how = emitLoop(id, loopStack, depth)
                    for _, s in ipairs(stats2 or {}) do out[#out+1] = s end
                    if how == "returned" then return out, "returned" end
                    if f.fallback then return out, "hardstop" end
                    id = loopByHeader[id].exit
                else
                    -- break / continue guards first
                    local innermost = nil
                    for i = #(loopStack.order or {}), 1, -1 do
                        innermost = loopStack.order[i]
                        break
                    end
                    -- try: t-side chain ends at break/continue target
                    local function chainEnd(start)
                        local cur = start
                        local stats = {}
                        local n = 0
                        while cur and B[cur] and B[cur].transfer.type == "goto" and n < 100 do
                            stats[#stats+1] = cur
                            cur = B[cur].transfer.target
                            n = n + 1
                        end
                        return cur, stats
                    end
                    local function inLoopBody(target)
                        if not innermost then return false end
                        return innermost.nodes and innermost.nodes[target] or false
                    end
                    local function isBreak(tgt)
                        return innermost and tgt == innermost.exit and inLoopBody(id)
                    end
                    local function isContinue(tgt)
                        return innermost and tgt == innermost.header and inLoopBody(id)
                            and not (innermost.canonicalFrom == id)
                    end
                    local tEnd, tStats = chainEnd(t.t)
                    local cond = inlineExpr(rw(t.cond, fc), fc, fc.dom, id)
                    if tEnd and isBreak(tEnd) then
                        -- if c then <tStats> break end
                        local branch = {}
                        for _, bid in ipairs(tStats) do
                            emitted[bid] = true
                            for _, s in ipairs(B[bid].out or {}) do branch[#branch+1] = s end
                        end
                        branch[#branch+1] = Ast.BreakStatement()
                        out[#out+1] = Ast.IfStatement(cond, Ast.Block(branch), {}, nil)
                        id = t.f
                    elseif t.t and isContinue(t.t) then
                        f.hasContinue = true
                        return out, "hardstop"
                    elseif t.f and isContinue(t.f) then
                        f.hasContinue = true
                        return out, "hardstop"
                    else
                        -- general conditional: find join via post-dominator
                        local J = fc.ipd and fc.ipd[id] or nil
                        if not J then J = fc.ipdRaw and fc.ipdRaw[id] or nil end
                        local fEnd, fStats = chainEnd(t.f)
                        local bothReturn = false
                        if not J then
                            -- no join: if both arms end in returns, emit if/else
                            -- with two return branches (virtual exit)
                            local tEnd2, tStats2 = chainEnd(t.t)
                            bothReturn = tEnd2 and fEnd
                                and B[tEnd2] and B[tEnd2].transfer.type == "return"
                                and B[fEnd] and B[fEnd].transfer.type == "return"
                        end
                        if not J and bothReturn then
                            local thenStats = emitSeq(t.t, {}, loopStack, depth + 1)
                            if f.fallback then return out, "hardstop" end
                            local elseStats = emitSeq(t.f, {}, loopStack, depth + 1)
                            if f.fallback then return out, "hardstop" end
                            out[#out+1] = Ast.IfStatement(cond, Ast.Block(thenStats),
                                {}, (#(elseStats or {}) > 0 and Ast.Block(elseStats) or nil))
                            return out, "returned"
                        end
                        if not J then
                            -- one arm terminates in a return, the other continues:
                            -- emit a single-sided if and keep walking the live arm
                            local tEnd2 = tEnd
                            local tIsRet = tEnd2 and B[tEnd2]
                                and B[tEnd2].transfer.type == "return"
                            local fIsRet = fEnd and B[fEnd]
                                and B[fEnd].transfer.type == "return"
                            if tIsRet and not fIsRet then
                                local thenStats = emitSeq(t.t, {}, loopStack, depth + 1)
                                if f.fallback then return out, "hardstop" end
                                out[#out+1] = Ast.IfStatement(cond, Ast.Block(thenStats), {}, nil)
                                id = t.f
                            elseif fIsRet and not tIsRet then
                                local elseStats = emitSeq(t.f, {}, loopStack, depth + 1)
                                if f.fallback then return out, "hardstop" end
                                out[#out+1] = Ast.IfStatement(cond, Ast.Block({}), {},
                                    (#(elseStats or {}) > 0 and Ast.Block(elseStats) or nil))
                                id = t.t
                            else
                                f.fallback = true
                                return out, "hardstop"
                            end
                        end
                        if J then
                        local thenStats, howT
                        if t.t == J then
                            thenStats = {}
                            howT = "stop"
                        else
                            thenStats, howT = emitSeq(t.t, {[J] = true}, loopStack, depth + 1)
                        end
                        local elseStats, howF
                        if t.f == J then
                            elseStats = nil
                        else
                            elseStats, howF = emitSeq(t.f, {[J] = true}, loopStack, depth + 1)
                        end
                        if f.fallback then return out, "hardstop" end
                        local elseBody = elseStats and #elseStats > 0 and Ast.Block(elseStats) or nil
                        out[#out+1] = Ast.IfStatement(cond, Ast.Block(thenStats), {}, elseBody)
                        id = J
                        end
                    end
                end
            else
                f.fallback = true
                if os.getenv("DEOB_DEBUG") then Lib.log("  [dbg] fallback at structure.lua:532 (block " .. tostring(id or h or "?") .. ")") end
                return out, "hardstop"
            end
            end
        end
    end

    emitLoop = function(h, loopStack, depth)
        local L = loopByHeader[h]
        if not L or not classifyLoop(h, L) then
            -- not a structurable loop: drop the loop record and treat the
            -- header as an ordinary block (e.g. back edge into a return block)
            loopByHeader[h] = nil
            return {}, "notloop"
        end
        local headerStats = {}
        for _, s in ipairs(B[h].out or {}) do headerStats[#headerStats+1] = s end
        if L.kind == "repeat" then
            if L.check == h then
                -- shape 1: check fused into the header; body = header stats
                emitted[h] = true
                local chk = h
                local cond = inlineExpr(rw(B[chk].transfer.cond, fc), fc, fc.dom, chk)
                if B[chk].transfer.t == h then cond = Ast.NotExpression(cond) end
                return {Ast.RepeatStatement(cond, Ast.Block(headerStats))}, "repeatend"
            end
            -- shape 2: check block K; header's stats open the body
            loopStack.order = loopStack.order or {}
            loopStack[L.header] = true
            table.insert(loopStack.order, L)
            local bodyStats = {}
            for _, s in ipairs(headerStats) do bodyStats[#bodyStats+1] = s end
            local how
            local ht2 = B[h].transfer
            if ht2.type == "goto" and ht2.target then
                local s2, how2 = emitSeq(ht2.target, {}, loopStack, depth + 1)
                for _, s in ipairs(s2 or {}) do bodyStats[#bodyStats+1] = s end
                how = how2
            else
                how = "repeatend"
            end
            loopStack[L.header] = nil
            table.remove(loopStack.order)
            if f.fallback then return {}, "hardstop" end
            local chk = L.check
            local cond = inlineExpr(rw(B[chk].transfer.cond, fc), fc, fc.dom, chk)
            if L.condTrueLoops or B[chk].transfer.t == h then cond = Ast.NotExpression(cond) end
            return {Ast.RepeatStatement(cond, Ast.Block(bodyStats))}, how
        end
        -- while / for / forin: header stats precede the loop statement
        emitted[h] = true
        loopStack.order = loopStack.order or {}
        loopStack[L.header] = true
        table.insert(loopStack.order, L)
        local bodyStart = L.entry
        local bodyStats, how = emitSeq(bodyStart, {[h] = true}, loopStack, depth + 1)
        loopStack[L.header] = nil
        table.remove(loopStack.order)
        if f.fallback then return {}, "hardstop" end
        local out = {}
        for _, s in ipairs(headerStats) do out[#out+1] = s end
        if L.kind == "for" then
            local su = L.setup
            local lvName
            local inner = B[bodyStart]
            if inner then
                local keep = {}
                for _, st in ipairs(inner.out or {}) do
                    local dropped = false
                    if st.kind == Kind.AssignmentStatement and #st.lhs == 1
                        and st.lhs[1].kind == Kind.AssignmentVariable
                        and st.rhs[1].kind == Kind.VariableExpression
                        and st.rhs[1].symbol == su.rC then
                        lvName = fc.names[st.lhs[1].symbol]
                        lvName = lvName and lvName.nameSym
                        dropped = true
                    end
                    if not dropped then keep[#keep+1] = st end
                end
                inner.out = keep
            end
            local lv = lvName or Ast.LocalSymbol("i_" .. tostring(nameCounter + 1)); nameCounter = nameCounter + 1
            -- the AST expects the control variable as a LocalSymbol (the
            -- unparser prints symbol.name), not a VariableExpression wrapper
            out[#out+1] = Ast.ForStatement(lv,
                inlineExpr(su.init, fc, nil, su.setup),
                inlineExpr(su.final, fc, nil, su.setup),
                inlineExpr(su.step, fc, nil, su.setup),
                Ast.Block(bodyStats))
        elseif L.kind == "forin" then
            local st = L.iterStat
            -- loop var names: LHS registers (skip the control register)
            local names = {}
            local ctrlSym
            do
                -- control register = first LHS; transfer cond references it
                local t = B[h].transfer
                local condRegs = {}
                Lib.walk(t.cond, function(n)
                    if n.kind == Kind.VariableExpression then condRegs[n.symbol] = true end
                end)
                for li, l in ipairs(st.lhs) do
                    if l.kind == Kind.AssignmentVariable and condRegs[l.symbol] then
                        ctrlSym = l.symbol
                    end
                end
            end
            for li, l in ipairs(st.lhs) do
                if l.kind == Kind.AssignmentVariable and l.symbol ~= ctrlSym then
                    local info = fc.names[l.symbol]
                    names[#names+1] = info and info.nameSym
                        or Ast.LocalSymbol("k_" .. tostring(nameCounter + 1))
                end
            end
            -- drop lv1 = ctrl statements in body
            local inner = B[bodyStart]
            if inner and ctrlSym then
                local keep = {}
                for _, s2 in ipairs(inner.out or {}) do
                    local drop = false
                    if s2.kind == Kind.AssignmentStatement and #s2.lhs == 1
                        and s2.lhs[1].kind == Kind.AssignmentVariable
                        and s2.rhs[1].kind == Kind.VariableExpression
                        and s2.rhs[1].symbol == ctrlSym then
                        drop = true
                    end
                    if not drop then keep[#keep+1] = s2 end
                end
                inner.out = keep
            end
            local iterExpr = inlineExpr(rw(st.rhs[1], fc), fc, nil, h)
            out[#out+1] = Ast.ForInStatement(names, {iterExpr}, Ast.Block(bodyStats))
        else
            local cond = inlineExpr(rw(B[h].transfer.cond, fc), fc, fc.dom, h)
            out[#out+1] = Ast.WhileStatement(Ast.Block(bodyStats), cond)
        end
        return out, how
    end

    -- post-dominator joins for conditionals (break edges removed)
    do
        -- identify loop exits
        local exitBlocks = {}
        local breakEdge = {}
        for h, L in pairs(loopByHeader) do
            if classifyLoop(h, L) then
                exitBlocks[L.exit] = true
            end
        end
        local reduced = {}
        for _, x in ipairs(ids) do
            reduced[x] = {}
            for y in pairs(succOf[x]) do
                -- drop edges into loop exits unless from the loop header
                local isBreak = exitBlocks[y] and not loopByHeader[x]
                if not isBreak then reduced[x][y] = true end
            end
        end
        -- roots: blocks with no successors in reduced graph (returns + pure exits)
        local roots = {}
        for _, x in ipairs(ids) do
            local n = 0
            for _ in pairs(reduced[x]) do n = n + 1 end
            if n == 0 then roots[#roots+1] = x end
            local t = B[x].transfer
            if t.type == "return" then roots[#roots+1] = x end
        end
        local ok, pd = pcall(computePostDoms, ids, reduced, roots)
        if os.getenv("DEOB_DEBUG") then
            Lib.log(string.format("  [dbg] postdom ok=%s pd=%s roots=%d ids=%d (fn %s)",
                tostring(ok), tostring(pd ~= nil), #roots, #ids, tostring(f.entryId)))
            if os.getenv("DEOB_DEBUG_IPD") and ok and pd and f.entryId == 2334546 then
                for _, x in ipairs(ids) do
                    local lst = {}
                    for d in pairs(pd[x] or {}) do lst[#lst+1] = tostring(d) end
                    table.sort(lst)
                    Lib.log("  [dbg] pd[" .. tostring(x) .. "] = {" .. table.concat(lst, ",") .. "}")
                end
            end
        end
        if ok and pd then
            fc.ipd = {}
            for _, x in ipairs(ids) do
                -- immediate post-dominator: closest strict post-dominator
                local best, bestSize
                for d in pairs(pd[x] or {}) do
                    if d ~= x then
                        -- strict pd: d postdominates x, and every other pd of x
                        -- that is != d postdominates... approximate: choose pd with
                        -- the smallest postdominator set (closest to exit chain)
                        local size = 0
                        for _ in pairs(pd[d]) do size = size + 1 end
                        if not best or size > bestSize then
                            best = d
                            bestSize = size
                        end
                    end
                end
                fc.ipd[x] = best
            end
        end
        -- fallback joins: post-dominators on the RAW graph (break edges kept)
        -- used when the reduced-graph ipd is missing for a conditional
        do
            local rawSucc = {}
            for _, x in ipairs(ids) do
                rawSucc[x] = {}
                for y in pairs(succOf[x]) do rawSucc[x][y] = true end
            end
            local rawRoots = {}
            for _, x in ipairs(ids) do
                local n = 0
                for _ in pairs(rawSucc[x]) do n = n + 1 end
                if n == 0 then rawRoots[#rawRoots+1] = x end
                local t = B[x].transfer
                if t.type == "return" then rawRoots[#rawRoots+1] = x end
            end
            local okRaw, pdRaw = pcall(computePostDoms, ids, rawSucc, rawRoots)
            if okRaw and pdRaw then
                fc.ipdRaw = {}
                for _, x in ipairs(ids) do
                    local best, bestSize
                    for d in pairs(pdRaw[x] or {}) do
                        if d ~= x then
                            local size = 0
                            for _ in pairs(pdRaw[d]) do size = size + 1 end
                            if not best or size > bestSize then
                                best = d
                                bestSize = size
                            end
                        end
                    end
                    fc.ipdRaw[x] = best
                end
            end
        end
    end

    -- emit from entry
    local stack = {order = {}}
    local body, how = emitSeq(f.entryId, {}, stack, 0)
    if f.fallback or f.hasContinue then
        return nil, false
    end
    return body, true
end

-- replace creator calls with the rebuilt child function literals
function St.inlineClosures(bodyStats, f)
    local M = f.fc.machinery
    local function walkStats(stats)
        for i, st in ipairs(stats) do
            Lib.walk(st, function(n)
                if n.kind == Kind.FunctionCallExpression and n.base.kind == Kind.VariableExpression
                    and M.creatorBySym and M.creatorBySym[n.base.symbol]
                    and n.args[1] and n.args[1].kind == Kind.NumberExpression then
                    local target = Lib.numval(n.args[1])
                    local ch = f.childAst and f.childAst[target]
                    if ch then
                        -- replace via mutation: copy fields of the function literal
                        for k2, v2 in pairs(ch) do n[k2] = v2 end
                        setmetatable(n, getmetatable(ch))
                        n.kind = ch.kind
                    end
                end
            end)
        end
    end
    walkStats(bodyStats)
end

return St
