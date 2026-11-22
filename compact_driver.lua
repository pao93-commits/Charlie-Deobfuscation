----------------------------------------------------------------- driver

-- per-branch chains for an if-statement: chain[b] is the continuation for
-- branch b (1 = then, 2..n = elseifs, n+1 = else); segments after the branch
-- run only when earlier branches' conditions fail, so they are linked in
-- order with their pre-conditions
local function ifBranchChains(ifSt, idx, stats, parent)
    local tail = afterList(stats, idx + 1, parent)
    local segs = {}
    for _, ei in ipairs(ifSt.elseifs or {}) do
        segs[#segs + 1] = { preCond = ei.condition, stats = ei.body.statements or {} }
    end
    if ifSt.elsebody then
        segs[#segs + 1] = { stats = ifSt.elsebody.statements or {} }
    end
    local chains = {}
    for b = 0, #segs do
        local chain = tail
        for s = #segs, b + 1, -1 do
            local sg = segs[s]
            chain = { stats = sg.stats, from = 1, preCond = sg.preCond, next = chain }
        end
        chains[b + 1] = chain
    end
    return chains
end

function C.compactList(stats, ctx, frames, inBranch)
    ctx = ctx or { closureReads = {} }
    inBranch = inBranch or false
    -- P0/P1 iterate to fixpoint (CFF-specific: the VM emitter emits clean
    -- for/while headers, and these passes misfire on its fallback dispatch
    -- loops)
    if not C.vmMode and not os.getenv("DEOB_NO_P01") then
        for _ = 1, 8 do
            local c1 = passNumericFor(stats)
            local c2 = passWhileCond(stats)
            if not (c1 or c2) then break end
        end
    end
    -- P2 fixpoint: inline/dead + const-prop + string-index + swap + fn-proxy
    if not os.getenv("DEOB_NO_P2") then
        for _ = 1, 16 do
            local c = false
            if passInline(stats, ctx, frames, inBranch) then c = true end
            if passConstProp(stats, ctx, frames) then c = true end
            if not C.disableStringMethods and not os.getenv("DEOB_NO_STRM") then
                if passStringMethods(stats) then c = true end
            end
            if passSwap(stats, ctx, frames) then c = true end
            if passFnProxy(stats, ctx, frames) then c = true end
            if not c then break end
        end
    end
    -- P3
    if not C.disableP3 and not os.getenv("DEOB_NO_P3") then
        pcall(function() passGlobals(stats) end)
    end
    -- recurse into nested function literal bodies (each closure is its own
    -- compaction scope)
    for _, st in ipairs(stats) do
        local lits = {}
        local function findLits(e)
            if type(e) ~= "table" then return end
            if not e.kind then
                -- list field: scan items (arrays only)
                for _, item in ipairs(e) do
                    if type(item) == "table" and item.kind then findLits(item) end
                end
                return
            end
            if e.kind == Kind.FunctionLiteralExpression then
                lits[#lits + 1] = e
                return
            end
            if e.kind == Kind.FunctionCallExpression then
                findLits(e.base)
                for _, a in ipairs(e.args or {}) do findLits(a) end
                return
            end
            if e.kind == Kind.IndexExpression then
                findLits(e.base)
                findLits(e.index)
                return
            end
            for _, f in ipairs({ "lhs", "rhs", "condition", "value", "expression",
                "true_value", "false_value" }) do
                findLits(e[f])
            end
            if e.expressions then
                for _, x in ipairs(e.expressions) do findLits(x) end
            end
            if e.entries then
                for _, en in ipairs(e.entries) do
                    if en.key then findLits(en.key) end
                    findLits(en.value)
                end
            end
        end
        findLits(st)
        if isKind(st, Kind.LocalFunctionDeclaration) and st.body
            and st.body.statements then
            lits[#lits + 1] = { body = st.body, args = st.args }
        end
        for _, lit in ipairs(lits) do
            if lit.body and lit.body.statements and not lit.body.noCompact then
                local innerReads = {}
                for _, s2 in ipairs(lit.body.statements) do
                    collectClosureReads(s2, innerReads)
                end
                -- upvalue symbols of this closure: read by a nested closure,
                -- or read LINEARLY before any in-body def (live-in). Their defs
                -- are observable writes (parent + later calls) and must stay.
                local params2 = {}
                for _, p2 in ipairs(lit.args or {}) do
                    if isVar(p2) then params2[p2.symbol] = true end
                end
                local ext2 = {}
                for k3, v3 in pairs(ctx.externalReads or {}) do ext2[k3] = true end
                do
                    local seenDefs = {}
                    scanUpvals(lit.body.statements, seenDefs, params2, ext2)
                end
                C.compactList(lit.body.statements,
                    { closureReads = innerReads, externalReads = ext2 },
                    nil, false)
            end
        end
    end
    -- recurse into nested bodies with continuation frames
    for idx, st in ipairs(stats) do
        local k = st.kind
        if k == Kind.IfStatement then
            local chains = ifBranchChains(st, idx, stats, frames)
            local bi = 1
            if st.body and st.body.statements then
                C.compactList(st.body.statements, ctx, chains[bi], true)
                bi = bi + 1
            end
            for _, ei in ipairs(st.elseifs or {}) do
                if ei.body and ei.body.statements then
                    C.compactList(ei.body.statements, ctx, chains[bi], true)
                    bi = bi + 1
                end
            end
            if st.elsebody and st.elsebody.statements then
                C.compactList(st.elsebody.statements, ctx, chains[bi], true)
            end
        elseif k == Kind.DoStatement then
            if st.body and st.body.statements and not st.body.noCompact then
                C.compactList(st.body.statements, ctx,
                    afterList(stats, idx + 1, frames), inBranch)
            end
        elseif k == Kind.WhileStatement or k == Kind.RepeatStatement
            or k == Kind.ForStatement or k == Kind.ForInStatement then
            if st.body and st.body.statements and not st.body.noCompact then
                C.compactList(st.body.statements, ctx,
                    loopBodyFrames(st, idx, stats, frames), inBranch)
            end
        end
    end
    return stats
end

