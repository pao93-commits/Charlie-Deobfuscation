-- compact.lua: readability compaction for materialized CFF/VM output.
--
-- The flattened machine emits one assignment per register operation plus
-- register kills; this pass folds the SSA soup back into human-readable
-- expressions:
--   P0  numeric-for rebuild    (tonumber(x) or error("'for' ...")) desugar
--   P1  while-condition rebuild (short-circuit dispatch chains -> and/or)
--   P2  single-use inlining, dead stores, kill removal (fixpoint)
--   P3  global proxy inlining  (local vb = print; vb("x") -> print("x"))
--
-- The pass works on plain statement lists (arrays of prometheus AST nodes)
-- and recurses into nested control-flow bodies. Function literals are never
-- entered by the linear passes (closure reads resolve at call time).

local Ast = require("prometheus.ast")
local Kind = Ast.AstKind

local C = {}

local function isKind(n, k)
    return type(n) == "table" and n.kind == k
end

local function isNumLit(e)
    return isKind(e, Kind.NumberExpression)
end

local function isStrLit(e)
    return isKind(e, Kind.StringExpression)
end

local function isVar(e)
    return isKind(e, Kind.VariableExpression)
end

----------------------------------------------------------------- walking

-- iterate sub-expressions of an expression node (skips function literals)
local function eachChildExpr(e, fn)
    if type(e) ~= "table" then return end
    local k = e.kind
    if k == Kind.FunctionLiteralExpression then return end
    local fields = { "lhs", "rhs", "base", "index", "condition", "value",
        "expression", "true_value", "false_value" }
    for _, f in ipairs(fields) do
        local c = e[f]
        if type(c) == "table" and c.kind then fn(c) end
    end
    if e.args then
        for _, a in ipairs(e.args) do fn(a) end
    end
    if e.expressions then
        for _, x in ipairs(e.expressions) do fn(x) end
    end
    if e.entries then
        for _, en in ipairs(e.entries) do
            if en.key then fn(en.key) end
            fn(en.value)
        end
    end
end

-- collect symbols read by an expression (closure bodies skipped)
local function collectReads(e, out, count)
    count = count or 0
    if type(e) ~= "table" then return count end
    if isVar(e) then
        out[e.symbol] = (out[e.symbol] or 0) + 1
        return count + 1
    end
    local n = count
    eachChildExpr(e, function(c) n = collectReads(c, out, n) end)
    return n
end

-- is the expression free of calls/varargs (safe to reorder/duplicate)?
local function isPureExpr(e)
    if type(e) ~= "table" then return true end
    local k = e.kind
    if k == Kind.FunctionCallExpression or k == Kind.VarargExpression then
        return false
    end
    if k == Kind.FunctionLiteralExpression then return true end
    local pure = true
    eachChildExpr(e, function(c)
        if not isPureExpr(c) then pure = false end
    end)
    return pure
end

-- collect symbols ASSIGNED in a statement subtree (nested bodies AND nested
-- function literals included: closures mutate upvalues when they run, so any
-- assignment they contain is a potential interleaved write)
local function collectAssignsIn(st, out)
    if type(st) ~= "table" then return end
    local k = st.kind
    if k == Kind.AssignmentStatement then
        for _, l in ipairs(st.lhs) do
            if isKind(l, Kind.AssignmentVariable) then
                out[l.symbol] = true
            end
        end
    elseif k == Kind.LocalVariableDeclaration then
        for _, s in ipairs(st.symbols or {}) do out[s] = true end
    elseif k == Kind.ForStatement then
        if st.symbol then out[st.symbol] = true end
    elseif k == Kind.ForInStatement then
        for _, s in ipairs(st.symbols or {}) do out[s] = true end
    elseif k == Kind.FunctionLiteralExpression then
        -- reached via expression scan below
    end
    -- nested statement bodies
    local bodies = {}
    if k == Kind.IfStatement then
        for _, ei in ipairs(st.elseifs or {}) do
            bodies[#bodies + 1] = ei.body
        end
        if st.elsebody then bodies[#bodies + 1] = st.elsebody end
        bodies[#bodies + 1] = st.body
    elseif k == Kind.WhileStatement or k == Kind.RepeatStatement
        or k == Kind.DoStatement
        or k == Kind.ForStatement or k == Kind.ForInStatement
        or k == Kind.LocalFunctionDeclaration then
        bodies[#bodies + 1] = st.body
    end
    for _, b in ipairs(bodies) do
        if type(b) == "table" and b.statements then
            for _, s2 in ipairs(b.statements) do collectAssignsIn(s2, out) end
        end
    end
    -- expressions (including function literal bodies)
    local exprs = {}
    if k == Kind.AssignmentStatement then
        for _, r in ipairs(st.rhs) do exprs[#exprs + 1] = r end
    elseif k == Kind.FunctionCallStatement then
        exprs[#exprs + 1] = st.base
        for _, a in ipairs(st.args or {}) do exprs[#exprs + 1] = a end
    elseif k == Kind.LocalFunctionDeclaration then
        for _, a in ipairs(st.args or {}) do exprs[#exprs + 1] = a end
    elseif k == Kind.ReturnStatement then
        for _, a in ipairs(st.args or {}) do exprs[#exprs + 1] = a end
    elseif k == Kind.IfStatement then
        exprs[#exprs + 1] = st.condition
        for _, ei in ipairs(st.elseifs or {}) do exprs[#exprs + 1] = ei.condition end
    elseif k == Kind.WhileStatement or k == Kind.RepeatStatement then
        exprs[#exprs + 1] = st.condition
    elseif k == Kind.ForStatement then
        exprs[#exprs + 1] = st.initialValue
        exprs[#exprs + 1] = st.finalValue
        if st.incrementBy then exprs[#exprs + 1] = st.incrementBy end
    elseif k == Kind.ForInStatement then
        for _, x in ipairs(st.expressions or {}) do exprs[#exprs + 1] = x end
    elseif k == Kind.LocalVariableDeclaration then
        for _, x in ipairs(st.expressions or {}) do exprs[#exprs + 1] = x end
    end
    local function scanExpr(e)
        if type(e) ~= "table" then return end
        if e.kind == Kind.FunctionLiteralExpression then
            for _, s2 in ipairs(e.body and e.body.statements or {}) do
                collectAssignsIn(s2, out)
            end
            return
        end
        eachChildExpr(e, scanExpr)
        if e.base and type(e.base) == "table" and e.base.kind then scanExpr(e.base) end
        if e.index and type(e.index) == "table" and e.index.kind then scanExpr(e.index) end
    end
    for _, e in ipairs(exprs) do scanExpr(e) end
end

-- collect symbols ASSIGNED in a statement subtree (nested bodies included,
-- function literals EXCLUDED: closure writes are not linear defs)
local function collectLinearAssigns(st, out, skipNested)
    if type(st) ~= "table" then return end
    local k = st.kind
    if k == Kind.AssignmentStatement then
        for _, l in ipairs(st.lhs) do
            if isKind(l, Kind.AssignmentVariable) then out[l.symbol] = true end
        end
    elseif k == Kind.LocalVariableDeclaration then
        for _, s2 in ipairs(st.symbols or {}) do out[s2] = true end
    end
    local bodies = {}
    if k == Kind.IfStatement then
        for _, ei in ipairs(st.elseifs or {}) do bodies[#bodies + 1] = ei.body end
        if st.elsebody then bodies[#bodies + 1] = st.elsebody end
        bodies[#bodies + 1] = st.body
    elseif k == Kind.WhileStatement or k == Kind.RepeatStatement
        or k == Kind.DoStatement
        or k == Kind.ForStatement or k == Kind.ForInStatement
        or k == Kind.LocalFunctionDeclaration then
        bodies[#bodies + 1] = st.body
    end
    if skipNested then return end
    for _, b in ipairs(bodies) do
        if type(b) == "table" and b.statements then
            for _, s2 in ipairs(b.statements) do collectLinearAssigns(s2, out) end
        end
    end
end

-- collect symbols READ in a statement subtree (nested bodies included,
-- function literals excluded)
local function collectStatReads(st, out, skipNested)
    if type(st) ~= "table" then return end
    local k = st.kind
    if k == Kind.AssignmentStatement then
        for _, l in ipairs(st.lhs) do
            if isKind(l, Kind.AssignmentIndexing) then
                collectReads(l.base, out)
                collectReads(l.index, out)
            end
        end
        for _, r in ipairs(st.rhs) do collectReads(r, out) end
    elseif k == Kind.FunctionCallStatement then
        collectReads(st.base, out)
        for _, a in ipairs(st.args or {}) do collectReads(a, out) end
    elseif k == Kind.LocalFunctionDeclaration then
        for _, a in ipairs(st.args or {}) do collectReads(a, out) end
    elseif k == Kind.ReturnStatement then
        for _, a in ipairs(st.args or {}) do collectReads(a, out) end
    elseif k == Kind.LocalVariableDeclaration then
        for _, x in ipairs(st.expressions or {}) do collectReads(x, out) end
    elseif k == Kind.IfStatement then
        collectReads(st.condition, out)
        for _, ei in ipairs(st.elseifs or {}) do collectReads(ei.condition, out) end
    elseif k == Kind.WhileStatement or k == Kind.RepeatStatement then
        collectReads(st.condition, out)
    elseif k == Kind.ForStatement then
        collectReads(st.initialValue, out)
        collectReads(st.finalValue, out)
        if st.incrementBy then collectReads(st.incrementBy, out) end
    elseif k == Kind.ForInStatement then
        for _, x in ipairs(st.expressions or {}) do collectReads(x, out) end
    end
    local bodies = {}
    if k == Kind.IfStatement then
        for _, ei in ipairs(st.elseifs or {}) do
            bodies[#bodies + 1] = ei.body
        end
        if st.elsebody then bodies[#bodies + 1] = st.elsebody end
        bodies[#bodies + 1] = st.body
    elseif k == Kind.WhileStatement or k == Kind.RepeatStatement
        or k == Kind.DoStatement
        or k == Kind.ForStatement or k == Kind.ForInStatement
        or k == Kind.LocalFunctionDeclaration then
        bodies[#bodies + 1] = st.body
    end
    if skipNested then return end
    for _, b in ipairs(bodies) do
        if type(b) == "table" and b.statements then
            for _, s2 in ipairs(b.statements) do collectStatReads(s2, out) end
        end
    end
end

-- replace reads of `sym` in a statement subtree with `expr` (moves the node);
-- function literal bodies are skipped
local function replaceSymIn(st, sym, expr)
    if type(st) ~= "table" then return end
    local function repExpr(e)
        if type(e) ~= "table" then return e end
        if isVar(e) and e.symbol == sym then
            return expr -- move the original node
        end
        local k = e.kind
        if k == Kind.FunctionLiteralExpression then return e end
        if k == Kind.FunctionCallExpression then
            e.base = repExpr(e.base)
            for i, a in ipairs(e.args) do e.args[i] = repExpr(a) end
            return e
        end
        if k == Kind.IndexExpression then
            e.base = repExpr(e.base)
            e.index = repExpr(e.index)
            return e
        end
        for _, f in ipairs({ "lhs", "rhs", "condition", "value", "expression",
            "true_value", "false_value" }) do
            local c = e[f]
            if type(c) == "table" and c.kind then e[f] = repExpr(c) end
        end
        if e.expressions then
            for i, x in ipairs(e.expressions) do e.expressions[i] = repExpr(x) end
        end
        if e.entries then
            for _, en in ipairs(e.entries) do
                if en.key then en.key = repExpr(en.key) end
                en.value = repExpr(en.value)
            end
        end
        return e
    end
    local k = st.kind
    if k == Kind.AssignmentStatement then
        for _, l in ipairs(st.lhs) do
            if isKind(l, Kind.AssignmentIndexing) then
                l.base = repExpr(l.base)
                l.index = repExpr(l.index)
            end
        end
        for i, r in ipairs(st.rhs) do st.rhs[i] = repExpr(r) end
    elseif k == Kind.FunctionCallStatement then
        st.base = repExpr(st.base)
        for i2, a in ipairs(st.args or {}) do st.args[i2] = repExpr(a) end
    elseif k == Kind.LocalFunctionDeclaration then
        for i2, a in ipairs(st.args or {}) do st.args[i2] = repExpr(a) end
    elseif k == Kind.ReturnStatement then
        for i, a in ipairs(st.args or {}) do st.args[i] = repExpr(a) end
    elseif k == Kind.IfStatement then
        st.condition = repExpr(st.condition)
        for _, ei in ipairs(st.elseifs or {}) do ei.condition = repExpr(ei.condition) end
    elseif k == Kind.WhileStatement or k == Kind.RepeatStatement then
        st.condition = repExpr(st.condition)
    elseif k == Kind.ForStatement then
        st.initialValue = repExpr(st.initialValue)
        st.finalValue = repExpr(st.finalValue)
        if st.incrementBy then st.incrementBy = repExpr(st.incrementBy) end
    elseif k == Kind.ForInStatement then
        for i, x in ipairs(st.expressions or {}) do st.expressions[i] = repExpr(x) end
    elseif k == Kind.LocalVariableDeclaration then
        for i, x in ipairs(st.expressions or {}) do st.expressions[i] = repExpr(x) end
    end
    local bodies = {}
    if k == Kind.IfStatement then
        for _, ei in ipairs(st.elseifs or {}) do
            bodies[#bodies + 1] = ei.body
        end
        if st.elsebody then bodies[#bodies + 1] = st.elsebody end
        bodies[#bodies + 1] = st.body
    elseif k == Kind.WhileStatement or k == Kind.RepeatStatement
        or k == Kind.DoStatement
        or k == Kind.ForStatement or k == Kind.ForInStatement
        or k == Kind.LocalFunctionDeclaration then
        bodies[#bodies + 1] = st.body
    end
    for _, b in ipairs(bodies) do
        if type(b) == "table" and b.statements then
            for _, s2 in ipairs(b.statements) do replaceSymIn(s2, sym, expr) end
        end
    end
end

-- collect symbols read inside any function literal in the subtree (upvalues).
-- Must visit literals at EVERY nesting depth: eachChildExpr skips literals, so
-- this walker handles expressions manually.
local function collectClosureReads(st, out)
    if type(st) ~= "table" then return end
    local function scanExpr(e)
        if type(e) ~= "table" or not e.kind then return end
        if e.kind == Kind.FunctionLiteralExpression then
            -- params are fresh bindings, not upvalue reads
            local reads = {}
            for _, s2 in ipairs(e.body and e.body.statements or {}) do
                collectStatReads(s2, reads)
                collectClosureReads(s2, out)
            end
            for s2 in pairs(reads) do out[s2] = true end
            return
        end
        if e.kind == Kind.VariableExpression then return end
        if e.kind == Kind.FunctionCallExpression then
            scanExpr(e.base)
            for _, a in ipairs(e.args or {}) do scanExpr(a) end
            return
        end
        if e.kind == Kind.IndexExpression then
            scanExpr(e.base)
            scanExpr(e.index)
            return
        end
        for _, f in ipairs({ "lhs", "rhs", "condition", "value", "expression",
            "true_value", "false_value" }) do
            local c = e[f]
            if type(c) == "table" and c.kind then scanExpr(c) end
        end
        if e.expressions then
            for _, x in ipairs(e.expressions) do scanExpr(x) end
        end
        if e.entries then
            for _, en in ipairs(e.entries) do
                if en.key then scanExpr(en.key) end
                scanExpr(en.value)
            end
        end
    end
    local k = st.kind
    if k == Kind.AssignmentStatement then
        for _, l in ipairs(st.lhs) do
            if isKind(l, Kind.AssignmentIndexing) then
                scanExpr(l.base)
                scanExpr(l.index)
            end
        end
        for _, r in ipairs(st.rhs) do scanExpr(r) end
    elseif k == Kind.FunctionCallStatement then
        scanExpr(st.base)
        for _, a in ipairs(st.args or {}) do scanExpr(a) end
    elseif k == Kind.LocalFunctionDeclaration then
        for _, a in ipairs(st.args or {}) do scanExpr(a) end
        for _, s2 in ipairs(st.body and st.body.statements or {}) do
            collectClosureReads(s2, out)
        end
    elseif k == Kind.ReturnStatement then
        for _, a in ipairs(st.args or {}) do scanExpr(a) end
    elseif k == Kind.IfStatement then
        scanExpr(st.condition)
        for _, ei in ipairs(st.elseifs or {}) do scanExpr(ei.condition) end
    elseif k == Kind.WhileStatement or k == Kind.RepeatStatement then
        scanExpr(st.condition)
    elseif k == Kind.ForStatement then
        scanExpr(st.initialValue)
        scanExpr(st.finalValue)
        if st.incrementBy then scanExpr(st.incrementBy) end
    elseif k == Kind.ForInStatement then
        for _, x in ipairs(st.expressions or {}) do scanExpr(x) end
    elseif k == Kind.LocalVariableDeclaration then
        for _, x in ipairs(st.expressions or {}) do scanExpr(x) end
    end
    local bodies = {}
    if k == Kind.IfStatement then
        for _, ei in ipairs(st.elseifs or {}) do
            bodies[#bodies + 1] = ei.body
        end
        if st.elsebody then bodies[#bodies + 1] = st.elsebody end
        bodies[#bodies + 1] = st.body
    elseif k == Kind.WhileStatement or k == Kind.RepeatStatement
        or k == Kind.DoStatement
        or k == Kind.ForStatement or k == Kind.ForInStatement then
        bodies[#bodies + 1] = st.body
    end
    for _, b in ipairs(bodies) do
        if type(b) == "table" and b.statements then
            for _, s2 in ipairs(b.statements) do collectClosureReads(s2, out) end
        end
    end
end

-- sequential scan for upvalue detection: a symbol read before any in-body
-- linear def (respecting statement and nesting order) is live-in from the
-- parent -> its defs in this closure are observable writes
local function scanUpvals(stats, seenDefs, params2, ext2)
    for _, st in ipairs(stats) do
        local own = {}
        collectStatReads(st, own, true)
        for s3 in pairs(own) do
            if not seenDefs[s3] and not params2[s3] then ext2[s3] = true end
        end
        local a3 = {}
        collectLinearAssigns(st, a3, true)
        for s3 in pairs(a3) do seenDefs[s3] = true end
        local k = st.kind
        local bodies = {}
        if k == Kind.IfStatement then
            collectReads(st.condition, {})
            for _, ei in ipairs(st.elseifs or {}) do bodies[#bodies + 1] = ei.body end
            if st.elsebody then bodies[#bodies + 1] = st.elsebody end
            bodies[#bodies + 1] = st.body
        elseif k == Kind.WhileStatement or k == Kind.RepeatStatement
            or k == Kind.DoStatement
            or k == Kind.ForStatement or k == Kind.ForInStatement
            or k == Kind.LocalFunctionDeclaration then
            bodies[#bodies + 1] = st.body
        end
        for _, b in ipairs(bodies) do
            if type(b) == "table" and b.statements then
                scanUpvals(b.statements, seenDefs, params2, ext2)
            end
        end
    end
end

-- local bindings re-declared after index i (for/forin headers, local decls,
-- local functions): removing a def of the same name would extend its live
-- range across the shadowing declaration and break binding analysis
local function nameRedeclaredAfter(stats, i, name)
    if not name then return false end
    for j = i + 1, #stats do
        local st = stats[j]
        local k = st.kind
        if k == Kind.ForStatement then
            if st.symbol and st.symbol.name == name then return true end
        elseif k == Kind.ForInStatement then
            for _, s2 in ipairs(st.symbols or {}) do
                if s2.name == name then return true end
            end
        elseif k == Kind.LocalVariableDeclaration then
            for _, s2 in ipairs(st.symbols or {}) do
                if s2.name == name then return true end
            end
        elseif k == Kind.LocalFunctionDeclaration then
            if st.symbol and st.symbol.name == name then return true end
        end
    end
    return false
end

----------------------------------------------------------------- P0: numeric for

-- match: X = tonumber(X) or error("'for' <what> must be a number")
local function matchTonumberOrError(st)
    if not isKind(st, Kind.AssignmentStatement) then return nil end
    if #st.lhs ~= 1 or #st.rhs ~= 1 then return nil end
    local l, r = st.lhs[1], st.rhs[1]
    if not isKind(l, Kind.AssignmentVariable) then return nil end
    if not isKind(r, Kind.OrExpression) then return nil end
    local callN, callE = r.lhs, r.rhs
    if not isKind(callN, Kind.FunctionCallExpression)
        or not isKind(callE, Kind.FunctionCallExpression) then return nil end
    if not (isVar(callN.base) and callN.base.symbol.name == "tonumber") then return nil end
    if not (isVar(callE.base) and callE.base.symbol.name == "error") then return nil end
    if #callN.args ~= 1 or not isVar(callN.args[1]) then return nil end
    if callN.args[1].symbol ~= l.symbol then return nil end
    if #callE.args ~= 1 or not isStrLit(callE.args[1]) then return nil end
    local what = callE.args[1].value:match("^'for' (.+) must be a number$")
    if not what then return nil end
    return { sym = l.symbol, what = what, st = st }
end

local function passNumericFor(stats)
    local changed = false
    local i = 1
    while i <= #stats do
        local m = matchTonumberOrError(stats[i])
        if m then
            -- collect the other two within a small lookahead window
            local found = { initial = m }
            local j = i + 1
            local limit = math.min(i + 10, #stats)
            while j <= limit do
                local m2 = matchTonumberOrError(stats[j])
                if m2 and not found[m2.what] then found[m2.what] = m2 end
                if found.initial and found.limit and found.step then break end
                j = j + 1
            end
            if found.initial and found.limit and found.step then
                -- locate the following while loop
                local wIdx = nil
                for k2 = j, math.min(j + 8, #stats) do
                    if isKind(stats[k2], Kind.WhileStatement) then wIdx = k2 break end
                end
                if wIdx then
                    local W = stats[wIdx]
                    local body = W.body and W.body.statements or {}
                    -- find the loop-var copy: var = <initial sym>
                    local copyIdx, initSym = nil, found.initial.sym
                    for bi = 1, #body do
                        local bst = body[bi]
                        if isKind(bst, Kind.AssignmentStatement) and #bst.lhs == 1
                            and isKind(bst.lhs[1], Kind.AssignmentVariable)
                            and #bst.rhs == 1 and isVar(bst.rhs[1])
                            and bst.rhs[1].symbol == initSym then
                            copyIdx = bi
                            break
                        end
                    end
                    if copyIdx then
                        local varSym = body[copyIdx].lhs[1].symbol
                        -- header expressions: the most recent defs of the three
                        -- registers BEFORE the tonumber statements
                        local function headerExprOf(triple)
                            for k3 = i - 1, math.max(1, i - 12), -1 do
                                local st3 = stats[k3]
                                if isKind(st3, Kind.AssignmentStatement)
                                    and #st3.lhs == 1 and #st3.rhs == 1
                                    and isKind(st3.lhs[1], Kind.AssignmentVariable)
                                    and st3.lhs[1].symbol == triple.sym
                                    and not isKind(st3.rhs[1], Kind.NilExpression) then
                                    return st3.rhs[1], st3
                                end
                            end
                            return nil, nil
                        end
                        local initE, initDef = headerExprOf(found.initial)
                        local limitE, limitDef = headerExprOf(found.limit)
                        local stepE, stepDef = headerExprOf(found.step)
                        -- resolve one copy level through single-def temps
                        local function resolve1(e)
                            if e and isVar(e) then
                                for k3 = i - 1, math.max(1, i - 12), -1 do
                                    local st3 = stats[k3]
                                    if isKind(st3, Kind.AssignmentStatement)
                                        and #st3.lhs == 1 and #st3.rhs == 1
                                        and isKind(st3.lhs[1], Kind.AssignmentVariable)
                                        and st3.lhs[1].symbol == e.symbol
                                        and not isKind(st3.rhs[1], Kind.NilExpression) then
                                        return st3.rhs[1], st3
                                    end
                                end
                            end
                            return e, nil
                        end
                        if initE then initE, initDef = resolve1(initE) end
                        if limitE then limitE, limitDef = resolve1(limitE) end
                        if stepE then stepE, stepDef = resolve1(stepE) end
                        -- build the for statement
                        local fs = Ast.ForStatement(varSym,
                            initE or Ast.VariableExpression(found.initial.sym),
                            limitE or Ast.VariableExpression(found.limit.sym),
                            stepE, Ast.Block({}))
                        local dropSyms = {}
                        for _, tag in ipairs({ "initial", "limit", "step" }) do
                            dropSyms[found[tag].sym] = true
                        end
                        -- the loop body: everything except the var copy
                        local newBody = {}
                        for bi2, bst2 in ipairs(body) do
                            if bi2 ~= copyIdx then newBody[#newBody + 1] = bst2 end
                        end
                        fs.body = Ast.Block(newBody)
                        -- step literal 1 -> two-expression header
                        if stepE and isNumLit(stepE) and stepE.value == 1 then
                            fs.incrementBy = nil
                        end
                        -- replace the while with the for; remove the triple and
                        -- the pre-copy defs (they feed only the header)
                        stats[wIdx] = fs
                        local removed = {}
                        local function markRemove(st4)
                            if st4 then removed[st4] = true end
                        end
                        for _, tag in ipairs({ "initial", "limit", "step" }) do
                            markRemove(found[tag].st)
                        end
                        markRemove(initDef)
                        markRemove(limitDef)
                        markRemove(stepDef)
                        local out2 = {}
                        for _, st4 in ipairs(stats) do
                            if not removed[st4] then out2[#out2 + 1] = st4 end
                        end
                        for k4, st4 in ipairs(out2) do stats[k4] = st4 end
                        for k4 = #out2 + 1, #stats do stats[k4] = nil end
                        changed = true
                        -- do not advance: the new for may enable more folding
                        i = 1
                        goto continue
                    end
                end
            end
        end
        i = i + 1
        ::continue::
    end
    return changed
end

----------------------------------------------------------------- P1: while condition

-- rebuild a flattened short-circuit dispatch chain:
--   <c1 eval> ... <c2 eval> ...  while <garbage cond> do <body> <re-eval tail> end
-- The body's trailing pure-var-def statements are the per-iteration re-eval of
-- the condition components; every boolean (comparison) def in that tail is one
-- short-circuit component of the real condition.
local function passWhileCond(stats)
    local changed = false
    local Unparser = require("prometheus.unparser")
    local up = Unparser:new({ LuaVersion = "Lua51", PrettyPrint = false })
    local function sig(st)
        local ok, s2 = pcall(function() return up:unparseStatement(st, 0) end)
        return ok and (s2:gsub("%s+", "")) or tostring(st)
    end
    for si = 1, #stats do
        local W = stats[si]
        if isKind(W, Kind.WhileStatement) then
            local body = W.body and W.body.statements or {}
            -- the re-eval tail = the largest suffix of the body that structurally
            -- equals the statements immediately before the while (the cloned
            -- condition evaluation)
            local maxK = math.min(12, si - 1, #body)
            local K = 0
            for k2 = maxK, 1, -1 do
                local ok = true
                for m = 1, k2 do
                    if sig(stats[si - k2 + m - 1]) ~= sig(body[#body - k2 + m]) then
                        ok = false
                        break
                    end
                end
                if ok then K = k2 break end
            end
            if K > 0 then
                local tailStart = #body - K + 1
                -- boolean (comparison) defs in the tail = short-circuit components
                local comps = {}
                local tailSyms = {}
                local fold = {}
                for bi = tailStart, #body do
                    local bst = body[bi]
                    tailSyms[bst.lhs[1].symbol] = true
                    local rhs = bst.rhs[1]
                    local isBool = rhs.kind == Kind.LessThanExpression
                        or rhs.kind == Kind.GreaterThanExpression
                        or rhs.kind == Kind.LessThanOrEqualsExpression
                        or rhs.kind == Kind.GreaterThanOrEqualsExpression
                        or rhs.kind == Kind.EqualityExpression
                        or rhs.kind == Kind.InequalityExpression
                        or rhs.kind == Kind.AndExpression
                        or rhs.kind == Kind.OrExpression
                        or rhs.kind == Kind.NotExpression
                    if isBool then
                        local snap = {}
                        for k3, v3 in pairs(fold) do snap[k3] = v3 end
                        comps[#comps + 1] = { st = bst, rhs = rhs, foldNow = snap }
                        fold[bst.lhs[1].symbol] = rhs
                    else
                        fold[bst.lhs[1].symbol] = rhs
                    end
                end
                -- the condition must reference tail-defined symbols
                local condSyms = {}
                collectReads(W.condition, condSyms)
                local touches = false
                for s2 in pairs(condSyms) do
                    if tailSyms[s2] then touches = true end
                end
                if touches and #comps > 0 then
                    -- fold each component with the def state as of its own
                    -- position (sequential short-circuit evaluation)
                    local function resolveE(e, depth, fold)
                        depth = depth or 0
                        if depth > 40 or type(e) ~= "table" then return e end
                        if isVar(e) and fold[e.symbol] then
                            return resolveE(fold[e.symbol], depth + 1, fold)
                        end
                        local k2 = e.kind
                        if k2 == Kind.FunctionCallExpression then
                            e.base = resolveE(e.base, depth + 1, fold)
                            for i2, a in ipairs(e.args) do e.args[i2] = resolveE(a, depth + 1, fold) end
                            return e
                        end
                        if k2 == Kind.IndexExpression then
                            e.base = resolveE(e.base, depth + 1, fold)
                            e.index = resolveE(e.index, depth + 1, fold)
                            return e
                        end
                        for _, f in ipairs({ "lhs", "rhs" }) do
                            local c = e[f]
                            if type(c) == "table" and c.kind then e[f] = resolveE(c, depth + 1, fold) end
                        end
                        return e
                    end
                    local condExpr
                    for ci, comp in ipairs(comps) do
                        local e2 = resolveE(comp.rhs, 0, comp.foldNow)
                        if ci == 1 then
                            condExpr = e2
                        else
                            condExpr = Ast.AndExpression(condExpr, e2)
                        end
                    end
                    -- safety: tail symbols must not be READ before a re-def in
                    -- (a) the body proper (sequential: an earlier body def or a
                    -- pre def makes later reads safe), (b) statements after the
                    -- loop
                    local unsafe = false
                    do
                        local covered = {}
                        for bi3 = 1, si - K - 1 do
                            local a3 = {}
                            collectAssignsIn(stats[bi3], a3)
                            for s2 in pairs(a3) do covered[s2] = true end
                        end
                        for bi3 = 1, tailStart - 1 do
                            local reads2 = {}
                            collectStatReads(body[bi3], reads2)
                            for s2 in pairs(tailSyms) do
                                if reads2[s2] and not covered[s2] then unsafe = true end
                            end
                            local a3 = {}
                            collectAssignsIn(body[bi3], a3)
                            for s2 in pairs(a3) do covered[s2] = true end
                        end
                    end
                    if not unsafe then
                        local safeFrom = {}
                        for ai = si + 1, #stats do
                            local reads2 = {}
                            collectStatReads(stats[ai], reads2)
                            local assigns2 = {}
                            collectAssignsIn(stats[ai], assigns2)
                            for s2 in pairs(tailSyms) do
                                if not safeFrom[s2] and reads2[s2] then unsafe = true end
                            end
                            for s2 in pairs(assigns2) do safeFrom[s2] = true end
                        end
                    end
                    if not unsafe then
                        -- splice: remove the pre-clone statements, shrink the body
                        local newBody = {}
                        for bi = 1, tailStart - 1 do
                            newBody[#newBody + 1] = body[bi]
                        end
                        W.condition = condExpr
                        W.body = Ast.Block(newBody)
                        local keep = {}
                        for bi = 1, si - K - 1 do
                            keep[#keep + 1] = stats[bi]
                        end
                        keep[#keep + 1] = W
                        for ai = si + 1, #stats do
                            keep[#keep + 1] = stats[ai]
                        end
                        for k4, st4 in ipairs(keep) do stats[k4] = st4 end
                        for k4 = #keep + 1, #stats do stats[k4] = nil end
                        changed = true
                        si = si - 1 -- rescan this position
                    end
                end
            end
        end
    end
    return changed
end

----------------------------------------------------------------- P2: inline/dead

local function passInline(stats, ctx)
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
            -- find the use window (count ALL uses, not just the first)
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
                local assigns = {}
                collectAssignsIn(sj, assigns)
                if assigns[sym] then
                    windowEnd = j
                    break
                end
            end
            if isNil then
                -- kill: removable when nothing reads it before the next def
                if not useSt and not (ctx.externalReads and ctx.externalReads[sym])
                    and not nameRedeclaredAfter(stats, i, sym.name) then
                    table.remove(stats, i)
                    changed = true
                    consumed = true
                end
            elseif useCount == 1 and useSt and not ctx.closureReads[sym]
                and not (ctx.externalReads and ctx.externalReads[sym])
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
                and not hasObject
                and not (ctx.externalReads and ctx.externalReads[sym]) then
                -- impure rhs: only into the immediately following statement's
                -- own expressions (not nested bodies, not loop conditions)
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
                -- self-referencing def (X = X + 1) is an UPDATE and must stay;
                -- if the symbol itself is assigned in the window (e.g. inside
                -- the loop that contains the use) it is loop-carried and the
                -- register read must stay
                if ok then
                    local freeVars = {}
                    collectReads(rhs, freeVars)
                    if freeVars[sym] then ok = false end
                    if ok and ctx.loopVars then
                        for fv in pairs(freeVars) do
                            if ctx.loopVars[fv]
                                or (fv.name and ctx.loopVars[fv.name]) then
                                ok = false
                            end
                        end
                    end
                    if ok then
                        -- only statements BETWEEN the def and the use matter:
                        -- assignments after the use cannot change the value the
                        -- use reads
                        local stop2 = useIdx or (windowEnd or #stats)
                        for j2 = i + 1, stop2 do
                            local assigns2 = {}
                            collectAssignsIn(stats[j2], assigns2)
                            for fv in pairs(freeVars) do
                                if assigns2[fv] and stats[j2] ~= useSt then ok = false end
                            end
                            if assigns2[sym] and stats[j2] ~= stats[i] then ok = false end
                        end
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
    -- dead stores with impure rhs: convert call rhs to a call statement
    i = 1
    while i <= #stats do
        local st = stats[i]
        if isKind(st, Kind.AssignmentStatement) and #st.lhs == 1 and #st.rhs == 1
            and isKind(st.lhs[1], Kind.AssignmentVariable)
            and not ctx.closureReads[st.lhs[1].symbol]
            and not (ctx.externalReads and ctx.externalReads[st.lhs[1].symbol])
            and not nameRedeclaredAfter(stats, i, st.lhs[1].symbol.name) then
            local sym = st.lhs[1].symbol
            local rhs = st.rhs[1]
            local reads = 0
            for j = i + 1, #stats do
                local r2 = {}
                collectStatReads(stats[j], r2)
                reads = reads + (r2[sym] or 0)
                local a2 = {}
                collectAssignsIn(stats[j], a2)
                if a2[sym] then break end
            end
            if reads == 0 then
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

----------------------------------------------------------------- P3: global proxies

local function passGlobals(stats)
    -- X = <global> defs: if every def of X at this level is the same global
    -- and X has no closure reads, replace reads of X with the global.
    -- The rhs counts as a global ONLY if its symbol is assigned nowhere in
    -- the function (locals like a2/v5 are copies, not globals).
    local assigned = {}
    for _, st in ipairs(stats) do
        collectAssignsIn(st, assigned)
    end
    local changed = false
    local defInfo = {}   -- sym -> { global = name, count = n }
    local bad = {}
    for _, st in ipairs(stats) do
        if isKind(st, Kind.AssignmentStatement) then
            for li, l in ipairs(st.lhs) do
                if isKind(l, Kind.AssignmentVariable) then
                    local r = st.rhs[li]
                    local info = defInfo[l.symbol]
                    if isVar(r) and r.symbol.name and not assigned[r.symbol] then
                        if not info then
                            defInfo[l.symbol] = { global = r.symbol.name, count = 1 }
                        elseif info.global == r.symbol.name then
                            info.count = info.count + 1
                        else
                            bad[l.symbol] = true
                        end
                    else
                        bad[l.symbol] = true
                    end
                end
            end
        end
    end
    for sym in pairs(bad) do defInfo[sym] = nil end
    -- replace reads (excluding the def rhs itself)
    for _, st in ipairs(stats) do
        if isKind(st, Kind.AssignmentStatement) then
            for li, l in ipairs(st.lhs) do
                if isKind(l, Kind.AssignmentVariable) and defInfo[l.symbol] then
                    local r = st.rhs[li]
                    if isVar(r) and r.symbol.name == defInfo[l.symbol].global then
                        st.rhs[li] = Ast.NilExpression() -- marker; dropped below
                    end
                end
            end
        end
    end
    -- now replace all remaining reads of proxy syms
    local function rep(st)
        for sym, info in pairs(defInfo) do
            replaceSymIn(st, sym, Ast.GlobalVariableExpression(info.global))
        end
    end
    for _, st in ipairs(stats) do rep(st) end
    -- drop the def statements whose rhs is now the nil marker
    local out = {}
    for _, st in ipairs(stats) do
        local drop = false
        if isKind(st, Kind.AssignmentStatement) then
            drop = #st.lhs > 0
            for li, l in ipairs(st.lhs) do
                if not (isKind(l, Kind.AssignmentVariable) and defInfo[l.symbol]
                    and isKind(st.rhs[li], Kind.NilExpression)) then
                    drop = false
                end
            end
        end
        if not drop then out[#out + 1] = st end
    end
    if #out ~= #stats then changed = true end
    for k, st in ipairs(out) do stats[k] = st end
    for k = #out + 1, #stats do stats[k] = nil end
    return changed
end

----------------------------------------------------------------- driver

function C.compactList(stats, ctx)
    ctx = ctx or { closureReads = {} }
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
    -- P2 fixpoint
    if not os.getenv("DEOB_NO_P2") then
        for _ = 1, 12 do
            if not passInline(stats, ctx) then break end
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
                    { closureReads = innerReads, externalReads = ext2,
                        loopVars = ctx.loopVars })
            end
        end
    end
    -- recurse into nested bodies
    for _, st in ipairs(stats) do
        local bodies = {}
        if isKind(st, Kind.IfStatement) then
            for _, ei in ipairs(st.elseifs or {}) do bodies[#bodies + 1] = ei.body end
            if st.elsebody then bodies[#bodies + 1] = st.elsebody end
            bodies[#bodies + 1] = st.body
        elseif isKind(st, Kind.WhileStatement) or isKind(st, Kind.RepeatStatement)
            or isKind(st, Kind.DoStatement)
            or isKind(st, Kind.ForStatement) or isKind(st, Kind.ForInStatement)
            or isKind(st, Kind.LocalFunctionDeclaration) then
            bodies[#bodies + 1] = st.body
        end
        for _, b in ipairs(bodies) do
            if type(b) == "table" and b.statements and not b.noCompact then
                local ctx2 = ctx
                if isKind(st, Kind.WhileStatement) or isKind(st, Kind.RepeatStatement)
                    or isKind(st, Kind.ForStatement) or isKind(st, Kind.ForInStatement) then
                    -- symbols the loop header re-reads every iteration and
                    -- symbols read after the loop are live beyond this list
                    local ext = {}
                    for k3, v3 in pairs(ctx.externalReads or {}) do ext[k3] = true end
                    local lv2 = {}
                    for k3, v3 in pairs(ctx.loopVars or {}) do lv2[k3] = true end
                    if isKind(st, Kind.ForStatement) and st.symbol then
                        lv2[st.symbol] = true
                        if st.symbol.name then lv2[st.symbol.name] = true end
                    end
                    if isKind(st, Kind.ForInStatement) then
                        for _, s3 in ipairs(st.symbols or {}) do
                            lv2[s3] = true
                            if s3.name then lv2[s3.name] = true end
                        end
                    end
                    local hdr = {}
                    if isKind(st, Kind.WhileStatement) or isKind(st, Kind.RepeatStatement) then
                        collectReads(st.condition, hdr)
                    elseif isKind(st, Kind.ForStatement) then
                        collectReads(st.initialValue, hdr)
                        collectReads(st.finalValue, hdr)
                        if st.incrementBy then collectReads(st.incrementBy, hdr) end
                    else
                        for _, x in ipairs(st.expressions or {}) do collectReads(x, hdr) end
                    end
                    for k3 in pairs(hdr) do ext[k3] = true end
                    for ai2 = _, #stats do
                        local r3 = {}
                        collectStatReads(stats[ai2], r3)
                        for k3 in pairs(r3) do ext[k3] = true end
                    end
                    ctx2 = { closureReads = ctx.closureReads, externalReads = ext,
                        loopVars = lv2 }
                end
                C.compactList(b.statements, ctx2)
            end
        end
    end
    return stats
end

-- compact a whole materialized function (top-level statement list)
function C.compact(statements)
    -- closure reads are computed per function scope; statements carry nested
    -- literals, so gather them once
    local closureReads = {}
    for _, st in ipairs(statements) do
        collectClosureReads(st, closureReads)
    end
    return C.compactList(statements, { closureReads = closureReads })
end

-- conservative variant for the VM-decompiler path: no P3 global-proxy pass
-- (the VM emitter's symbol naming makes the free-global heuristic unsafe)
function C.compactVM(statements)
    local closureReads = {}
    for _, st in ipairs(statements) do
        collectClosureReads(st, closureReads)
    end
    local saveP3, saveVM = C.disableP3, C.vmMode
    C.disableP3 = true
    C.vmMode = true
    local ok, err = pcall(function()
        C.compactList(statements, { closureReads = closureReads })
    end)
    C.disableP3 = saveP3
    C.vmMode = saveVM
    if not ok then error(err) end
    return statements
end

return C
