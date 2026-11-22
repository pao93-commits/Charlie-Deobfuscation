----------------------------------------------------------------- P2: inline/dead (flow-aware)

-- Inline single-use defs and drop dead stores. Soundness is guarded by the
-- continuation-frame analysis: reads in sibling branches, loop wraps and the
-- enclosing continuation all count as live uses.

local function passInline(stats, ctx, frames, inBranch)
    local changed = false
    local i = 1
    while i <= #stats do
        local st = stats[i]
        local consumed = false
        if isKind(st, Kind.AssignmentStatement) and #st.lhs == 1 and #st.rhs == 1
            and isKind(st.lhs[1], Kind.AssignmentVariable) then
            local sym = st.lhs[1].symbol
            local rhs = st.rhs[1]
            local isNil = isKind(rhs, Kind.NilExpression)
            local pure = isPureExpr(rhs)
            -- never move constructor/literal-valued defs: re-evaluation creates
            -- a fresh object (wrong inside loops, wrong for identity)
            local hasObject = false
            local function scanObj(e)
                if type(e) ~= "table" then return end
                local k = e.kind
                if k == Kind.TableConstructorExpression
                    or k == Kind.FunctionLiteralExpression then
                    hasObject = true
                end
                eachChildExpr(e, scanObj)
            end
            scanObj(rhs)
            -- linear use window: reads recurse into nested bodies; the window
            -- closes ONLY on an unconditional def of sym in this list
            local useSt, useIdx, useCount, windowEnd = nil, nil, 0, nil
            for j = i + 1, #stats do
                local sj = stats[j]
                local reads = {}
                collectStatReads(sj, reads)
                local rc = reads[sym] or 0
                if rc > 0 then
                    if not useSt then useSt = sj useIdx = j end
                    useCount = useCount + rc
                end
                local lassigns = {}
                collectLinearAssigns(sj, lassigns, true)
                if lassigns[sym] then
                    windowEnd = j
                    break
                end
            end
            -- continuation counts (beyond this list)
            local fReads, fDefs = frameCount(frames)
            local totalReads = useCount + (fReads[sym] or 0)
            if isNil then
                -- pre-initialization kill: the nil must be unobservable
                local nextDefIdx = nil
                for j = i + 1, #stats do
                    local a2 = {}
                    collectLinearAssigns(stats[j], a2, true)
                    if a2[sym] then nextDefIdx = j break end
                end
                local safe = false
                if not nextDefIdx then
                    -- stays nil until scope exit (the declaration default is
                    -- nil too), provided nothing downstream reads it
                    safe = (fReads[sym] or 0) == 0
                else
                    -- a passive window cannot invoke closures, so the nil is
                    -- never observed before the next def
                    safe = isPassiveRun(stats, i + 1, nextDefIdx - 1)
                end
                if safe and not nameRedeclaredAfter(stats, i, sym.name) then
                    table.remove(stats, i)
                    changed = true
                    consumed = true
                end
            elseif useCount == 1 and useSt and not ctx.closureReads[sym]
                and not hasObject
                and isKind(useSt, Kind.ReturnStatement)
                and isKind(rhs, Kind.TableConstructorExpression)
                and #rhs.entries == 1
                and isKind(rhs.entries[1], Kind.TableEntry)
                and not isKind(rhs.entries[1].value, Kind.VarargExpression) then
                -- machine return protocol: ret = pack(value) materializes as
                -- X = {value}; return X -> return value
                useSt.args[1] = rhs.entries[1].value
                table.remove(stats, i)
                changed = true
                consumed = true
            elseif useCount == 1 and useSt and not ctx.closureReads[sym]
                and not hasObject then
                -- single linear use; the def must dominate the use and nothing
                -- downstream may observe the def's value after the window
                local ok = true
                if not pure then
                    ok = (useSt == stats[i + 1])
                    if ok then
                        local k2 = useSt.kind
                        if k2 == Kind.WhileStatement or k2 == Kind.RepeatStatement then
                            ok = false -- per-iteration evaluation
                        elseif k2 == Kind.FunctionCallStatement then
                            -- discard-call base position: inlining a call there
                            -- would evaluate it twice (f(x)() pattern)
                            ok = false
                        end
                    end
                end
                -- free vars of rhs must not be reassigned in the window; a
                -- self-referencing def (X = X + 1) is an UPDATE and must stay
                local freeVars = {}
                collectReads(rhs, freeVars)
                if freeVars[sym] then ok = false end
                if ok then
                    local stop2 = (windowEnd or useIdx) - 1
                    for j2 = i + 1, stop2 do
                        local assigns2 = {}
                        collectAssignsIn(stats[j2], assigns2)
                        for fv in pairs(freeVars) do
                            if assigns2[fv] then ok = false end
                        end
                        if assigns2[sym] then ok = false end
                    end
                end
                -- downstream liveness: after the window (or if the window never
                -- closes) the def's value must not be read anywhere
                if ok then
                    if windowEnd then
                        -- an unconditional def closes the window; everything
                        -- after reads the new value - safe
                    elseif inBranch then
                        -- sibling branches may define sym and feed shared
                        -- continuation reads; strict rule: no reads at all
                        if (fReads[sym] or 0) > 0 then ok = false end
                    else
                        -- precise path analysis over the continuation
                        if framesTouch(frames, sym) then ok = false end
                    end
                end
                if ok then
                    replaceSymIn(useSt, sym, rhs)
                    table.remove(stats, i)
                    changed = true
                    consumed = true
                end
            end
        end
        if not consumed then i = i + 1 end
    end
    -- dead stores: value never read anywhere before the next (unconditional)
    -- def; impure call rhs is preserved as a bare call statement
    i = 1
    while i <= #stats do
        local st = stats[i]
        if isKind(st, Kind.AssignmentStatement) and #st.lhs == 1 and #st.rhs == 1
            and isKind(st.lhs[1], Kind.AssignmentVariable)
            and not ctx.closureReads[st.lhs[1].symbol]
            and not nameRedeclaredAfter(stats, i, st.lhs[1].symbol.name) then
            local sym = st.lhs[1].symbol
            local rhs = st.rhs[1]
            local reads = 0
            local windowEnd = nil
            for j = i + 1, #stats do
                local r2 = {}
                collectStatReads(stats[j], r2)
                reads = reads + (r2[sym] or 0)
                local a2 = {}
                collectLinearAssigns(stats[j], a2, true)
                if a2[sym] then windowEnd = j break end
            end
            local total
            if windowEnd then
                total = reads -- frames read the redefined value
            else
                local fReads = frameCount(frames)
                total = reads + (fReads[sym] or 0)
            end
            if total == 0 then
                if isPureExpr(rhs) then
                    table.remove(stats, i)
                    changed = true
                elseif isKind(rhs, Kind.FunctionCallExpression) then
                    stats[i] = Ast.FunctionCallStatement(rhs.base, rhs.args)
                    changed = true
                    i = i + 1
                else
                    i = i + 1
                end
            else
                i = i + 1
            end
        else
            i = i + 1
        end
    end
    return changed
end

----------------------------------------------------------------- P2b: constant propagation

-- Propagate literal defs (numbers, strings, booleans, nil) into every read
-- before the next unconditional redef, then drop the def. Literals are pure
-- values, so substitution is always evaluation-safe.
local function passConstProp(stats, ctx, frames)
    local changed = false
    local i = 1
    while i <= #stats do
        local st = stats[i]
        if isKind(st, Kind.AssignmentStatement) and #st.lhs == 1 and #st.rhs == 1
            and isKind(st.lhs[1], Kind.AssignmentVariable)
            and (isNumLit(st.rhs[1]) or isStrLit(st.rhs[1])
                or isKind(st.rhs[1], Kind.BooleanExpression)
                or isKind(st.rhs[1], Kind.NilExpression))
            and not ctx.closureReads[st.lhs[1].symbol]
            and not nameRedeclaredAfter(stats, i, st.lhs[1].symbol.name) then
            local sym = st.lhs[1].symbol
            local lit = st.rhs[1]
            local litKind = lit.kind
            local litValue = lit.value
            -- window: reads until the unconditional redef
            local readStmts, readCount = {}, 0
            local windowEnd = nil
            for j = i + 1, #stats do
                local r2 = {}
                collectStatReads(stats[j], r2)
                if (r2[sym] or 0) > 0 then
                    readStmts[#readStmts + 1] = stats[j]
                    readCount = readCount + r2[sym]
                end
                local a2 = {}
                collectLinearAssigns(stats[j], a2, true)
                if a2[sym] then windowEnd = j break end
            end
            local canDrop = false
            if windowEnd then
                canDrop = true
            else
                local fReads = frameCount(frames)
                if (fReads[sym] or 0) == 0 then canDrop = true end
            end
            if canDrop then
                local function fresh()
                    if litKind == Kind.NumberExpression then
                        return Ast.NumberExpression(litValue)
                    elseif litKind == Kind.StringExpression then
                        return Ast.StringExpression(litValue)
                    elseif litKind == Kind.BooleanExpression then
                        return Ast.BooleanExpression(litValue)
                    end
                    return Ast.NilExpression()
                end
                for _, rst in ipairs(readStmts) do
                    replaceSymIn(rst, sym, fresh)
                end
                table.remove(stats, i)
                changed = true
            else
                i = i + 1
            end
        else
            i = i + 1
        end
    end
    return changed
end

----------------------------------------------------------------- P2c: string indexing

-- X = Y["k"] where Y provably holds a string -> X = string["k"] (the string
-- metatable routes __index to the string library for every string).
-- Rejected when Y is redefined anywhere in the enclosing loop (loop-carried).
local function passStringMethods(stats)
    local changed = false
    -- vals[sym] = { s = "literal" } when the current value is a known string
    local function classify(e)
        if isStrLit(e) then return { s = e.value } end
        return nil
    end
    local function rewriteExpr(e, vals, dirty)
        local n = 0
        local function walk(x)
            if type(x) ~= "table" or not x.kind then return end
            if x.kind == Kind.FunctionLiteralExpression then return end
            if x.kind == Kind.IndexExpression and isVar(x.base)
                and not dirty[x.base.symbol]
                and vals[x.base.symbol] and vals[x.base.symbol].s
                and isStrLit(x.index) then
                x.base = Ast.GlobalVariableExpression("string")
                n = n + 1
            end
            eachChildExpr(x, walk)
            if x.base and type(x.base) == "table" and x.base.kind then walk(x.base) end
            if x.index and type(x.index) == "table" and x.index.kind then walk(x.index) end
        end
        walk(e)
        return n > 0
    end
    local function defsOf(st)
        local out = {}
        collectAssignsIn(st, out)
        return out
    end
    local function walk(stats, vals, dirty)
        for _, st in ipairs(stats) do
            local k = st.kind
            -- rewrite reads with the current map first
            local rd = false
            if k == Kind.AssignmentStatement then
                for _, l in ipairs(st.lhs) do
                    if isKind(l, Kind.AssignmentIndexing) then
                        rd = rewriteExpr(l.base, vals, dirty) or rd
                        rd = rewriteExpr(l.index, vals, dirty) or rd
                    end
                end
                for _, r in ipairs(st.rhs) do rd = rewriteExpr(r, vals, dirty) or rd end
            elseif k == Kind.FunctionCallStatement then
                rd = rewriteExpr(st.base, vals, dirty) or rd
                for _, a in ipairs(st.args or {}) do rd = rewriteExpr(a, vals, dirty) or rd end
            elseif k == Kind.ReturnStatement then
                for _, a in ipairs(st.args or {}) do rd = rewriteExpr(a, vals, dirty) or rd end
            elseif k == Kind.LocalVariableDeclaration then
                for _, x in ipairs(st.expressions or {}) do rd = rewriteExpr(x, vals, dirty) or rd end
            elseif k == Kind.IfStatement then
                rd = rewriteExpr(st.condition, vals, dirty) or rd
                for _, ei in ipairs(st.elseifs or {}) do
                    rd = rewriteExpr(ei.condition, vals, dirty) or rd
                end
            elseif k == Kind.WhileStatement then
                -- cond re-evaluates after body defs: dirty syms unusable
                rd = rewriteExpr(st.condition, vals, dirty) or rd
            elseif k == Kind.RepeatStatement then
                rd = rewriteExpr(st.condition, vals, dirty) or rd
            elseif k == Kind.ForStatement then
                rd = rewriteExpr(st.initialValue, vals, dirty) or rd
                rd = rewriteExpr(st.finalValue, vals, dirty) or rd
                if st.incrementBy then
                    rd = rewriteExpr(st.incrementBy, vals, dirty) or rd
                end
            elseif k == Kind.ForInStatement then
                for _, x in ipairs(st.expressions or {}) do
                    rd = rewriteExpr(x, vals, dirty) or rd
                end
            end
            if rd then changed = true end
            -- update the value map from defs
            local function upd(sym, e)
                vals[sym] = classify(e)
            end
            local bodyDirty = nil
            if k == Kind.AssignmentStatement then
                for li, l in ipairs(st.lhs) do
                    if isKind(l, Kind.AssignmentVariable) then
                        upd(l.symbol, st.rhs[li])
                    end
                end
            elseif k == Kind.LocalVariableDeclaration then
                for si, s in ipairs(st.symbols or {}) do
                    upd(s, (st.expressions or {})[si])
                end
            elseif k == Kind.ForStatement or k == Kind.ForInStatement then
                if st.symbol then vals[st.symbol] = nil end
                for _, s in ipairs(st.symbols or {}) do vals[s] = nil end
            elseif k == Kind.LocalFunctionDeclaration then
                vals[st.symbol] = nil
            end
            -- descend
            if k == Kind.IfStatement then
                local branches = {}
                if st.body then branches[#branches + 1] = st.body.statements end
                for _, ei in ipairs(st.elseifs or {}) do
                    branches[#branches + 1] = ei.body.statements
                end
                if st.elsebody then branches[#branches + 1] = st.elsebody.statements end
                local maps = {}
                for _, seq in ipairs(branches) do
                    local m2 = {}
                    for s2, v2 in pairs(vals) do m2[s2] = v2 end
                    walk(seq, m2, dirty)
                    maps[#maps + 1] = m2
                end
                -- merge: agree -> keep, disagree -> unknown
                for s2, v2 in pairs(vals) do
                    local agree = true
                    for _, m2 in ipairs(maps) do
                        local w2 = m2[s2]
                        if w2 == nil and v2 == nil then
                            -- both unknown: fine
                        elseif w2 == nil or v2 == nil
                            or not w2.s or not v2.s or w2.s ~= v2.s then
                            agree = false
                        end
                    end
                    if not agree then vals[s2] = nil end
                end
            elseif k == Kind.DoStatement then
                walk(st.body.statements or {}, vals, dirty)
            elseif k == Kind.WhileStatement or k == Kind.RepeatStatement
                or k == Kind.ForStatement or k == Kind.ForInStatement then
                -- defs anywhere in the body make syms dirty for the whole body
                -- and the (re-evaluated) condition
                local d2 = {}
                for s2 in pairs(defsOf(st)) do d2[s2] = true end
                local vals2 = {}
                for s2, v2 in pairs(vals) do
                    if not d2[s2] then vals2[s2] = v2 end
                end
                if st.condition and k == Kind.RepeatStatement then
                    -- repeat cond evaluates AFTER the body: use post-body map
                end
                walk(st.body.statements or {}, vals2, d2)
                if k == Kind.RepeatStatement and st.condition then
                    local post = {}
                    for s2, v2 in pairs(vals2) do post[s2] = v2 end
                    for s2 in pairs(defsOf(st)) do post[s2] = nil end
                    rewriteExpr(st.condition, post, {})
                end
                -- after the loop: body defs invalidate (zero iterations for
                -- while/for means the parent value survives, but the LAST
                -- iteration value is what escapes - be conservative)
                for s2 in pairs(defsOf(st)) do vals[s2] = nil end
            end
        end
    end
    walk(stats, {}, {})
    return changed
end

----------------------------------------------------------------- P2d: swap / merge

-- t = x; x = e; y = t   =>   y, x = x, e        (old-value save idiom)
-- a = e; b = e          =>   a, b = e           (same-rhs merge, pure e)
local function passSwap(stats, ctx, frames)
    local changed = false
    local Unparser = require("prometheus.unparser")
    local up = Unparser:new({ LuaVersion = "Lua51", PrettyPrint = false })
    local function sig(e)
        local ok, s2 = pcall(function() return up:unparseExpression(e, 0) end)
        return ok and (s2:gsub("%s+", "")) or nil
    end
    local function single(st)
        return isKind(st, Kind.AssignmentStatement) and #st.lhs == 1 and #st.rhs == 1
            and isKind(st.lhs[1], Kind.AssignmentVariable)
    end
    local i = 1
    while i <= #stats do
        local s1, s2 = stats[i], stats[i + 1]
        if s1 and s2 and single(s1) and single(s2) then
            local a, b = s1.lhs[1].symbol, s2.lhs[1].symbol
            -- same-rhs merge
            if a ~= b and isPureExpr(s1.rhs[1]) then
                local sig1, sig2 = sig(s1.rhs[1]), sig(s2.rhs[1])
                if sig1 and sig1 == sig2 then
                    local newSt = Ast.AssignmentStatement(
                        { s1.lhs[1], s2.lhs[1] }, { s1.rhs[1], s2.rhs[1] })
                    stats[i] = newSt
                    table.remove(stats, i + 1)
                    changed = true
                    -- do not advance: re-examine at this position
                    goto continue
                end
            end
            -- swap triple: s1: t = x ; s2: x = e ; s3: y = t
            local s3 = stats[i + 2]
            if s3 and single(s3) then
                local t, x, y = a, b, s3.lhs[1].symbol
                if t ~= x and t ~= y and x ~= y
                    and isVar(s1.rhs[1]) and s1.rhs[1].symbol == x
                    and isVar(s3.rhs[1]) and s3.rhs[1].symbol == t then
                    local e = s2.rhs[1]
                    local eReads = {}
                    collectReads(e, eReads)
                    if not eReads[t] then
                        -- t's value flows only into s3
                        local fReads = frameCount(frames)
                        local other = 0
                        for j = i + 1, #stats do
                            if stats[j] ~= s3 then
                                local r2 = {}
                                collectStatReads(stats[j], r2)
                                other = other + (r2[t] or 0)
                            end
                            local a2 = {}
                            collectLinearAssigns(stats[j], a2, true)
                            if a2[t] then break end
                        end
                        if other == 0 and (fReads[t] or 0) == 0 then
                            local newSt = Ast.AssignmentStatement(
                                { s3.lhs[1], s2.lhs[1] },
                                { Ast.VariableExpression(x), e })
                            stats[i] = newSt
                            table.remove(stats, i + 1)
                            table.remove(stats, i + 1)
                            changed = true
                            goto continue
                        end
                    end
                end
            end
        end
        i = i + 1
        ::continue::
    end
    return changed
end

----------------------------------------------------------------- P2e: def-target rename

-- vA = <expr>; vB = vA   =>   vB = <expr>
-- Unifies the machine's def-site/copy-site pairs onto the canonical name that
-- later call sites actually use. Requires the copy to be adjacent, vA to be
-- unread afterwards (until its next def) and vA to have no closure reads.
local function passFnProxy(stats, ctx, frames)
    local changed = false
    local i = 1
    while i + 1 <= #stats do
        local s1, s2 = stats[i], stats[i + 1]
        if isKind(s1, Kind.AssignmentStatement) and #s1.lhs == 1 and #s1.rhs == 1
            and isKind(s1.lhs[1], Kind.AssignmentVariable)
            and isKind(s2, Kind.AssignmentStatement) and #s2.lhs == 1 and #s2.rhs == 1
            and isKind(s2.lhs[1], Kind.AssignmentVariable)
            and isVar(s2.rhs[1]) then
            local vA = s1.lhs[1].symbol
            local vB = s2.rhs[1].symbol
            if vA == s2.rhs[1].symbol and vA ~= vB
                and not (isVar(s1.rhs[1]) and s1.rhs[1].symbol == vB) then
                local freeVars = {}
                collectReads(s1.rhs[1], freeVars)
                local ok = not freeVars[vA]
                    and not ctx.closureReads[vA]
                -- vA must be unread between the copy and its next def, and
                -- unread in the continuation when no redef closes the window
                if ok then
                    local redefd = false
                    for j = i + 2, #stats do
                        local r2 = {}
                        collectStatReads(stats[j], r2)
                        if (r2[vA] or 0) > 0 then ok = false break end
                        local a2 = {}
                        collectLinearAssigns(stats[j], a2, true)
                        if a2[vA] then redefd = true break end
                    end
                    if ok and not redefd then
                        local fReads = frameCount(frames)
                        if (fReads[vA] or 0) > 0 then ok = false end
                    end
                end
                if ok then
                    s1.lhs[1].symbol = vB
                    table.remove(stats, i + 1)
                    changed = true
                    -- stay at i: the renamed def may chain (vB = vA; vC = vB)
                else
                    i = i + 1
                end
            else
                i = i + 1
            end
        else
            i = i + 1
        end
    end
    return changed
end

