----------------------------------------------------------------- root: unwrap main wrapper

-- local function main(...) <body> end; main()  =>  <body>
-- (also: local main = function(...) <body> end; main())
function C.unwrapMain(stats)
    local changed = false
    while true do
        local done = false
        for i = 1, #stats - 1 do
            local st = stats[i]
            local fSym, bodyStats, litArgs
            if isKind(st, Kind.LocalFunctionDeclaration) then
                fSym = st.symbol
                bodyStats = st.body and st.body.statements or {}
                litArgs = st.args or {}
            elseif isKind(st, Kind.LocalVariableDeclaration) and #st.symbols == 1
                and #st.expressions == 1
                and isKind(st.expressions[1], Kind.FunctionLiteralExpression) then
                fSym = st.symbols[1]
                local lit = st.expressions[1]
                bodyStats = lit.body and lit.body.statements or {}
                litArgs = lit.args or {}
            end
            if fSym and #bodyStats > 0
                and isKind(stats[#stats], Kind.FunctionCallStatement) then
                local call = stats[#stats]
                local base = call.base
                if isVar(base) and base.symbol == fSym and #(call.args or {}) == 0 then
                    -- fSym must be read nowhere except the def and the call
                    local foreign = 0
                    for j, s2 in ipairs(stats) do
                        if j ~= i and j ~= #stats then
                            local r2 = {}
                            collectStatReads(s2, r2)
                            foreign = foreign + (r2[fSym] or 0)
                            local cr = {}
                            collectClosureReads(s2, cr)
                            foreign = foreign + (cr[fSym] or 0)
                        end
                    end
                    -- the body must not use varargs (the call passes none)
                    local usesVararg = false
                    local function scanV(e)
                        if type(e) ~= "table" or not e.kind then return end
                        if e.kind == Kind.VarargExpression then usesVararg = true end
                        eachChildExpr(e, scanV)
                        if e.base and type(e.base) == "table" and e.base.kind then
                            scanV(e.base)
                        end
                        if e.index and type(e.index) == "table" and e.index.kind then
                            scanV(e.index)
                        end
                    end
                    local function scanStats(list)
                        for _, s3 in ipairs(list) do
                            local k3 = s3.kind
                            if k3 == Kind.AssignmentStatement then
                                for _, r in ipairs(s3.rhs) do scanV(r) end
                            elseif k3 == Kind.FunctionCallStatement then
                                scanV(s3.base)
                                for _, a in ipairs(s3.args or {}) do scanV(a) end
                            elseif k3 == Kind.ReturnStatement then
                                for _, a in ipairs(s3.args or {}) do scanV(a) end
                            elseif k3 == Kind.LocalVariableDeclaration then
                                for _, x in ipairs(s3.expressions or {}) do scanV(x) end
                            elseif k3 == Kind.IfStatement then
                                scanV(s3.condition)
                                for _, ei in ipairs(s3.elseifs or {}) do scanV(ei.condition) end
                            elseif k3 == Kind.WhileStatement or k3 == Kind.RepeatStatement then
                                scanV(s3.condition)
                            elseif k3 == Kind.ForStatement then
                                scanV(s3.initialValue) scanV(s3.finalValue)
                                if s3.incrementBy then scanV(s3.incrementBy) end
                            elseif k3 == Kind.ForInStatement then
                                for _, x in ipairs(s3.expressions or {}) do scanV(x) end
                            end
                            local bodies = {}
                            if k3 == Kind.IfStatement then
                                for _, ei in ipairs(s3.elseifs or {}) do
                                    bodies[#bodies + 1] = ei.body
                                end
                                if s3.elsebody then bodies[#bodies + 1] = s3.elsebody end
                                bodies[#bodies + 1] = s3.body
                            elseif k3 == Kind.WhileStatement or k3 == Kind.RepeatStatement
                                or k3 == Kind.DoStatement or k3 == Kind.ForStatement
                                or k3 == Kind.ForInStatement
                                or k3 == Kind.LocalFunctionDeclaration then
                                bodies[#bodies + 1] = s3.body
                            end
                            for _, b in ipairs(bodies) do
                                if type(b) == "table" and b.statements then
                                    scanStats(b.statements)
                                end
                            end
                            -- closure literals
                            local lits = {}
                            local function findL(e)
                                if type(e) ~= "table" or not e.kind then return end
                                if e.kind == Kind.FunctionLiteralExpression then
                                    lits[#lits + 1] = e
                                    return
                                end
                                eachChildExpr(e, findL)
                                if e.base and type(e.base) == "table" and e.base.kind then
                                    findL(e.base)
                                end
                                if e.index and type(e.index) == "table" and e.index.kind then
                                    findL(e.index)
                                end
                            end
                            if k3 == Kind.AssignmentStatement then
                                for _, r in ipairs(s3.rhs) do findL(r) end
                            elseif k3 == Kind.FunctionCallStatement then
                                findL(s3.base)
                                for _, a in ipairs(s3.args or {}) do findL(a) end
                            elseif k3 == Kind.ReturnStatement then
                                for _, a in ipairs(s3.args or {}) do findL(a) end
                            elseif k3 == Kind.LocalVariableDeclaration then
                                for _, x in ipairs(s3.expressions or {}) do findL(x) end
                            end
                            for _, lit in ipairs(lits) do
                                if lit.body and lit.body.statements then
                                    scanStats(lit.body.statements)
                                end
                            end
                        end
                    end
                    scanStats(bodyStats)
                    if foreign == 0 and not usesVararg then
                        -- splice: drop the trailing empty return if present
                        local last = bodyStats[#bodyStats]
                        if isKind(last, Kind.ReturnStatement) and #(last.args or {}) == 0 then
                            table.remove(bodyStats)
                        end
                        local final = {}
                        for j = 1, i - 1 do final[#final + 1] = stats[j] end
                        for _, b in ipairs(bodyStats) do final[#final + 1] = b end
                        for j = i + 1, #stats - 1 do final[#final + 1] = stats[j] end
                        for k3 = 1, #final do stats[k3] = final[k3] end
                        for k3 = #final + 1, #stats do stats[k3] = nil end
                        changed = true
                        done = true
                        break
                    end
                end
            end
        end
        if not done then break end
    end
    return changed
end

----------------------------------------------------------------- root: declare at def

-- Convert the machine's register-pool declaration (local a, b, c; ... a = x)
-- into human-style declarations at the first definition site:
--   local a = x          (plain defs)
--   local function f(...) (self-recursive function defs)
-- Symbols that are read before their def, or read by closures defined before
-- their def, stay in the pool declaration (their live range spans it).
function C.localizeScope(stats)
    if #stats < 2 or not isKind(stats[1], Kind.LocalVariableDeclaration)
        or #(stats[1].expressions or {}) ~= 0 then
        return false
    end
    local pool = stats[1].symbols or {}
    if #pool == 0 then return false end
    local poolSet = {}
    for _, s in ipairs(pool) do poolSet[s] = true end
    -- first top-level def per symbol
    local firstDef = {}
    for i = 2, #stats do
        local st = stats[i]
        if isKind(st, Kind.AssignmentStatement) then
            for _, l in ipairs(st.lhs) do
                if isKind(l, Kind.AssignmentVariable) and poolSet[l.symbol]
                    and not firstDef[l.symbol] then
                    firstDef[l.symbol] = { idx = i, st = st }
                end
            end
        elseif isKind(st, Kind.LocalFunctionDeclaration) then
            if poolSet[st.symbol] and not firstDef[st.symbol] then
                firstDef[st.symbol] = { idx = i, st = st, isFn = true }
            end
        end
    end
    -- pinning: read before def (linear or by an earlier-defined closure)
    local pinned = {}
    for _, s in ipairs(pool) do
        local fd = firstDef[s]
        if not fd then
            pinned[s] = true
        else
            for j = 2, fd.idx - 1 do
                local r2 = {}
                collectStatReads(stats[j], r2)
                if r2[s] then pinned[s] = true end
                local cr = {}
                collectClosureReads(stats[j], cr)
                if cr[s] then pinned[s] = true end
            end
        end
    end
    -- greedy conversion in statement order; a def can only become a local
    -- declaration when every pool symbol it reads is already declared
    local declared = {}
    for s in pairs(pinned) do declared[s] = true end
    local convert = {}
    for i = 2, #stats do
        local st = stats[i]
        local cand = nil
        if isKind(st, Kind.AssignmentStatement) then
            local ok = #st.lhs > 0
            local syms = {}
            for _, l in ipairs(st.lhs) do
                if isKind(l, Kind.AssignmentVariable) and poolSet[l.symbol]
                    and not pinned[l.symbol] and not declared[l.symbol]
                    and firstDef[l.symbol] and firstDef[l.symbol].idx == i then
                    syms[#syms + 1] = l.symbol
                else
                    ok = false
                end
            end
            if ok then cand = { syms = syms, fn = false } end
        elseif isKind(st, Kind.LocalFunctionDeclaration) then
            local s = st.symbol
            if poolSet[s] and not pinned[s] and not declared[s]
                and firstDef[s] and firstDef[s].idx == i then
                cand = { syms = { s }, fn = true }
            end
        end
        if cand then
            local reads = {}
            if cand.fn then
                for _, s2 in ipairs(st.body.statements or {}) do
                    collectStatReads(s2, reads)
                    collectClosureReads(s2, reads)
                end
            else
                for _, r in ipairs(st.rhs) do collectReads(r, reads) end
            end
            local ok = true
            for s2 in pairs(reads) do
                if poolSet[s2] and not declared[s2] then
                    if not (cand.fn and s2 == st.symbol) then ok = false end
                end
            end
            if ok then
                convert[st] = cand
                for _, s2 in ipairs(cand.syms) do declared[s2] = true end
            else
                for _, s2 in ipairs(cand.syms) do
                    pinned[s2] = true
                    declared[s2] = true
                end
            end
        end
    end
    if not next(convert) then return false end
    -- rebuild the list
    local preSyms = {}
    for _, s in ipairs(pool) do
        if pinned[s] then preSyms[#preSyms + 1] = s end
    end
    local newStats = {}
    if #preSyms > 0 then
        newStats[#newStats + 1] = Ast.LocalVariableDeclaration(preSyms, {})
    end
    for i = 2, #stats do
        local st = stats[i]
        local cv = convert[st]
        if cv and not cv.fn then
            local syms, exprs = {}, {}
            for _, l in ipairs(st.lhs) do syms[#syms + 1] = l.symbol end
            for _, r in ipairs(st.rhs) do exprs[#exprs + 1] = r end
            newStats[#newStats + 1] = Ast.LocalVariableDeclaration(syms, exprs)
        else
            newStats[#newStats + 1] = st
        end
    end
    for k, st in ipairs(newStats) do stats[k] = st end
    for k = #newStats + 1, #stats do stats[k] = nil end
    return true
end

-- apply localization to every function scope in the tree (outermost first:
-- the conversion may create local declarations whose bodies are then walked)
function C.localizeAll(stats)
    C.localizeScope(stats)
    for _, st in ipairs(stats) do
        -- function literals in expressions
        local lits = {}
        local function findL(e)
            if type(e) ~= "table" then return end
            if not e.kind then
                for _, item in ipairs(e) do
                    if type(item) == "table" and item.kind then findL(item) end
                end
                return
            end
            if e.kind == Kind.FunctionLiteralExpression then
                lits[#lits + 1] = e
                return
            end
            if e.kind == Kind.FunctionCallExpression then
                findL(e.base)
                for _, a in ipairs(e.args or {}) do findL(a) end
                return
            end
            if e.kind == Kind.IndexExpression then
                findL(e.base)
                findL(e.index)
                return
            end
            for _, f in ipairs({ "lhs", "rhs", "condition", "value", "expression",
                "true_value", "false_value" }) do
                findL(e[f])
            end
            if e.expressions then
                for _, x in ipairs(e.expressions) do findL(x) end
            end
            if e.entries then
                for _, en in ipairs(e.entries) do
                    if en.key then findL(en.key) end
                    findL(en.value)
                end
            end
        end
        local k = st.kind
        if k == Kind.AssignmentStatement then
            for _, r in ipairs(st.rhs) do findL(r) end
        elseif k == Kind.FunctionCallStatement then
            findL(st.base)
            for _, a in ipairs(st.args or {}) do findL(a) end
        elseif k == Kind.ReturnStatement then
            for _, a in ipairs(st.args or {}) do findL(a) end
        elseif k == Kind.LocalVariableDeclaration then
            for _, x in ipairs(st.expressions or {}) do findL(x) end
        elseif k == Kind.IfStatement then
            findL(st.condition)
            for _, ei in ipairs(st.elseifs or {}) do findL(ei.condition) end
        elseif k == Kind.WhileStatement or k == Kind.RepeatStatement then
            findL(st.condition)
        elseif k == Kind.ForStatement then
            findL(st.initialValue) findL(st.finalValue)
            if st.incrementBy then findL(st.incrementBy) end
        elseif k == Kind.ForInStatement then
            for _, x in ipairs(st.expressions or {}) do findL(x) end
        end
        for _, lit in ipairs(lits) do
            if lit.body and lit.body.statements then
                C.localizeAll(lit.body.statements)
            end
        end
        -- statement bodies + local functions
        local bodies = {}
        if k == Kind.IfStatement then
            for _, ei in ipairs(st.elseifs or {}) do bodies[#bodies + 1] = ei.body end
            if st.elsebody then bodies[#bodies + 1] = st.elsebody end
            bodies[#bodies + 1] = st.body
        elseif k == Kind.WhileStatement or k == Kind.RepeatStatement
            or k == Kind.DoStatement or k == Kind.ForStatement
            or k == Kind.ForInStatement or k == Kind.LocalFunctionDeclaration then
            bodies[#bodies + 1] = st.body
        end
        for _, b in ipairs(bodies) do
            if type(b) == "table" and b.statements then
                C.localizeAll(b.statements)
            end
        end
    end
end

----------------------------------------------------------------- entry points

-- compact a whole materialized function (top-level statement list)
function C.compact(statements)
    local closureReads = {}
    for _, st in ipairs(statements) do
        collectClosureReads(st, closureReads)
    end
    C.compactList(statements, { closureReads = closureReads }, nil, false)
    pcall(function() C.unwrapMain(statements) end)
    pcall(C.localizeAll, statements)
    return statements
end

-- conservative variant for the VM-decompiler path: no P3 global-proxy pass
-- unless explicitly enabled (the VM emitter's symbol naming used to make the
-- free-global heuristic unsafe; passGlobals now guards on name shadowing)
function C.compactVM(statements)
    local closureReads = {}
    for _, st in ipairs(statements) do
        collectClosureReads(st, closureReads)
    end
    local saveP3, saveVM = C.disableP3, C.vmMode
    C.disableP3 = not os.getenv("DEOB_VM_P3") and true or false
    C.vmMode = true
    local ok, err = pcall(function()
        C.compactList(statements, { closureReads = closureReads }, nil, false)
    end)
    C.disableP3 = saveP3
    C.vmMode = saveVM
    if not ok then error(err) end
    pcall(function() C.unwrapMain(statements) end)
    pcall(C.localizeAll, statements)
    return statements
end

return C
