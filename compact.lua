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
local visitast = require("prometheus.visitast")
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
-- the field list is a module-level constant: these walkers run millions of
-- times on large inputs, so per-call table allocation is measurable overhead
local CHILD_EXPR_FIELDS = { "lhs", "rhs", "base", "index", "condition", "value",
    "expression", "true_value", "false_value" }
local function eachChildExpr(e, fn)
    if type(e) ~= "table" then return end
    if e.kind == Kind.FunctionLiteralExpression then return end
    for fi = 1, #CHILD_EXPR_FIELDS do
        local c = e[CHILD_EXPR_FIELDS[fi]]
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

-- collect symbols read by an expression (closure bodies skipped).
-- iterative with an explicit stack: no per-call closure allocation, these
-- run millions of times on large inputs
local function collectReads(e, out, count)
    count = count or 0
    if type(e) ~= "table" then return count end
    local stack = { e }
    local top = 1
    while top > 0 do
        local cur = stack[top]
        stack[top] = nil
        top = top - 1
        if type(cur) == "table" then
            if isVar(cur) then
                out[cur.symbol] = (out[cur.symbol] or 0) + 1
                count = count + 1
            elseif cur.kind ~= Kind.FunctionLiteralExpression then
                if cur.args then
                    for ai = 1, #cur.args do
                        top = top + 1
                        stack[top] = cur.args[ai]
                    end
                end
                if cur.expressions then
                    for xi = 1, #cur.expressions do
                        top = top + 1
                        stack[top] = cur.expressions[xi]
                    end
                end
                if cur.entries then
                    for ei = 1, #cur.entries do
                        local en = cur.entries[ei]
                        if en.key then
                            top = top + 1
                            stack[top] = en.key
                        end
                        top = top + 1
                        stack[top] = en.value
                    end
                end
                for fi = 1, #CHILD_EXPR_FIELDS do
                    local c = cur[CHILD_EXPR_FIELDS[fi]]
                    if type(c) == "table" and c.kind then
                        top = top + 1
                        stack[top] = c
                    end
                end
            end
        end
    end
    return count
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

-- hazard scan used when inlining a def whose RHS reads mutable state (table
-- fields / globals): a statement subtree may invalidate such a read when it
-- (a) writes a table field or a global, or (b) calls anything (a call can run
-- arbitrary code that mutates the observed table/global). Nested bodies and
-- function-literal bodies are included: any of them may execute in the window.
local function collectHazardsIn(st, out)
    if type(st) ~= "table" then return end
    local k = st.kind
    if k == Kind.AssignmentStatement or k == Kind.CompoundAddStatement
        or k == Kind.CompoundSubStatement or k == Kind.CompoundMulStatement
        or k == Kind.CompoundDivStatement or k == Kind.CompoundModStatement
        or k == Kind.CompoundPowStatement or k == Kind.CompoundConcatStatement then
        for _, l in ipairs(st.lhs or {}) do
            if isKind(l, Kind.AssignmentIndexing) then out.indexWrite = true end
            if isKind(l, Kind.AssignmentGlobalVariable) then out.globalWrite = true end
        end
    end
    if k == Kind.FunctionCallStatement then out.call = true end
    -- nested statement bodies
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
    for _, b in ipairs(bodies) do
        if type(b) == "table" and b.statements then
            for _, s2 in ipairs(b.statements) do collectHazardsIn(s2, out) end
        end
    end
    -- expressions (including function literal bodies)
    local exprs = {}
    if k == Kind.AssignmentStatement or k == Kind.CompoundAddStatement
        or k == Kind.CompoundSubStatement or k == Kind.CompoundMulStatement
        or k == Kind.CompoundDivStatement or k == Kind.CompoundModStatement
        or k == Kind.CompoundPowStatement or k == Kind.CompoundConcatStatement then
        for _, r in ipairs(st.rhs or {}) do exprs[#exprs + 1] = r end
        for _, l in ipairs(st.lhs or {}) do
            if isKind(l, Kind.AssignmentIndexing) then
                exprs[#exprs + 1] = l.base
                exprs[#exprs + 1] = l.index
            end
        end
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
        if e.kind == Kind.FunctionCallExpression
            or e.kind == Kind.PassSelfFunctionCallExpression then
            out.call = true
        end
        if e.kind == Kind.FunctionLiteralExpression then
            for _, s2 in ipairs(e.body and e.body.statements or {}) do
                collectHazardsIn(s2, out)
            end
            return
        end
        eachChildExpr(e, scanExpr)
        if e.base and type(e.base) == "table" and e.base.kind then scanExpr(e.base) end
        if e.index and type(e.index) == "table" and e.index.kind then scanExpr(e.index) end
    end
    for _, e in ipairs(exprs) do scanExpr(e) end
end

-- does this expression read mutable state (a table field or a global)? A def
-- whose RHS has such reads may only be inlined across hazard-free statements
local function hasVolatileRead(e)
    if type(e) ~= "table" then return false end
    local k = e.kind
    if k == Kind.IndexExpression or k == Kind.GlobalVariableExpression then
        return true
    end
    local found = false
    eachChildExpr(e, function(c)
        if not found and hasVolatileRead(c) then found = true end
    end)
    if not found and e.base and type(e.base) == "table" and e.base.kind then
        found = hasVolatileRead(e.base)
    end
    if not found and e.index and type(e.index) == "table" and e.index.kind then
        found = hasVolatileRead(e.index)
    end
    return found
end

-- expression-level walker for collectAssignsIn: module-level so the hot
-- path allocates no closures per call (forward declaration: the scanner
-- recurses back into collectAssignsIn for function-literal bodies)
local collectAssignsIn
local function scanExprAssigns(e, out)
    if type(e) ~= "table" then return end
    if e.kind == Kind.FunctionLiteralExpression then
        for _, s2 in ipairs(e.body and e.body.statements or {}) do
            collectAssignsIn(s2, out)
        end
        return
    end
    -- the callback must carry `out`: a bare scanExprAssigns reference drops
    -- it, and a function literal nested deeper in the expression tree then
    -- recurses into collectAssignsIn with out == nil
    eachChildExpr(e, function(c2)
        scanExprAssigns(c2, out)
    end)
end

-- collect symbols ASSIGNED in a statement subtree (nested bodies AND nested
-- function literals included: closures mutate upvalues when they run, so any
-- assignment they contain is a potential interleaved write)
local COMPOUND_KINDS = nil  -- populated after Kind table is fully built
local function isCompoundKind(k)
    if COMPOUND_KINDS then return COMPOUND_KINDS[k] end
    return k == Kind.AssignmentStatement or k == Kind.CompoundAddStatement
        or k == Kind.CompoundSubStatement or k == Kind.CompoundMulStatement
        or k == Kind.CompoundDivStatement or k == Kind.CompoundModStatement
        or k == Kind.CompoundPowStatement or k == Kind.CompoundConcatStatement
end

collectAssignsIn = function(st, out)
    if type(st) ~= "table" then return end
    local k = st.kind
    if isCompoundKind(k) then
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
    if isCompoundKind(k) then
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
    for _, e in ipairs(exprs) do scanExprAssigns(e, out) end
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

-- reads that evaluate before any nested body of the statement runs: if
-- conditions, elseif conditions, numeric-for bounds, generic-for iterators.
-- Used when a window closes on a NESTED def: the nested def executes after
-- these reads, so they still observe the incoming (pre-closer) value.
-- sym-aware: a WHILE condition re-evaluates after the body each iteration,
-- so its reads only observe the incoming value when the body NEVER defines
-- sym; a REPEAT condition always runs after the body (never included).
local function collectPreBodyReads(st, out, sym)
    local k = st.kind
    if k == Kind.IfStatement then
        collectReads(st.condition, out)
        for _, ei in ipairs(st.elseifs or {}) do collectReads(ei.condition, out) end
    elseif k == Kind.WhileStatement then
        local a3 = {}
        for _, bs in ipairs(st.body and st.body.statements or {}) do
            collectAssignsIn(bs, a3)
        end
        if not a3[sym] then collectReads(st.condition, out) end
    elseif k == Kind.ForStatement then
        collectReads(st.initialValue, out)
        collectReads(st.finalValue, out)
        if st.incrementBy then collectReads(st.incrementBy, out) end
    elseif k == Kind.ForInStatement then
        for _, x in ipairs(st.expressions or {}) do collectReads(x, out) end
    end
end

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
            -- expr may be a node (moved) or a factory (fresh node per site)
            if type(expr) == "function" then return expr() end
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
        or k == Kind.ForStatement or k == Kind.ForInStatement then
        bodies[#bodies + 1] = st.body
    end
    -- NOTE: LocalFunctionDeclaration bodies are deliberately NOT walked: a
    -- closure body is call-time code, and a def-value substitution is only
    -- valid for reads that observe the def in linear execution order
    for _, b in ipairs(bodies) do
        if type(b) == "table" and b.statements then
            for _, s2 in ipairs(b.statements) do replaceSymIn(s2, sym, expr) end
        end
    end
end

-- rebind every reference of a symbol object to another symbol object
local function renameSymIn(st, from, to)
    if type(st) ~= "table" then return end
    local function rep(e)
        if type(e) ~= "table" then return end
        if e.kind == nil then
            for _, item in ipairs(e) do
                if type(item) == "table" then rep(item) end
            end
            return
        end
        if (e.kind == Kind.VariableExpression or e.kind == Kind.AssignmentVariable)
            and e.symbol == from then
            e.symbol = to
            return
        end
        for _, f in ipairs({ "lhs", "rhs", "condition", "value", "expression",
            "true_value", "false_value", "base", "index", "initialValue",
            "finalValue", "incrementBy" }) do
            local c = e[f]
            if type(c) == "table" then
                if c.kind then rep(c)
                else
                    for _, item in ipairs(c) do
                        if type(item) == "table" then rep(item) end
                    end
                end
            end
        end
        if e.expressions then
            for _, x in ipairs(e.expressions) do
                if type(x) == "table" then rep(x) end
            end
        end
        if e.args then
            for _, x in ipairs(e.args) do
                if type(x) == "table" then rep(x) end
            end
        end
        if e.entries then
            for _, en in ipairs(e.entries) do
                if type(en) == "table" then
                    if en.key then rep(en.key) end
                    rep(en.value)
                end
            end
        end
        if e.body and type(e.body) == "table" and e.body.statements then
            for _, s3 in ipairs(e.body.statements) do renameSymIn(s3, from, to) end
        end
    end
    rep(st)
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

----------------------------------------------------------------- flow frames

-- A continuation describes everything that may execute after the current
-- statement list completes, as a linked list of frames:
--   { stats = L, from = j }                      linear remainder of list L
--   { stats = L, from = 1, wrap = W, cond = E }  next loop iteration (whole
--                                                body L plus condition E when
--                                                the loop re-evaluates it)
--   { stats = L, from = 1, preCond = E }         elseif branch: condition E is
--                                                evaluated before body L runs
-- Branch bodies of an if-chain appear as plain statement-list frames; they are
-- mutually exclusive with the branch being processed, which the touch analysis
-- accounts for by treating their defs as non-dominating.

local function frameEach(frame, visitStmt, visitExpr)
    local f = frame
    while f do
        if f.wrap then
            local body = f.wrap.body and f.wrap.body.statements or {}
            for _, st in ipairs(body) do visitStmt(st) end
            if f.cond and visitExpr then visitExpr(f.cond) end
        end
        if f.preCond and visitExpr then visitExpr(f.preCond) end
        local stats = f.stats or {}
        for j = f.from or 1, #stats do visitStmt(stats[j]) end
        f = f.next
    end
end

-- count reads/defs of every symbol anywhere in the continuation
local function frameCount(frame)
    local reads, defs = {}, {}
    frameEach(frame,
        function(st)
            collectStatReads(st, reads)
            collectAssignsIn(st, defs)
        end,
        function(e) collectReads(e, reads) end)
    return reads, defs
end

local function afterList(stats, from, parent)
    if from > #stats then return parent end
    return { stats = stats, from = from, next = parent }
end

-- continuation shared by every branch of an if-chain: rest of list + parent
local function branchFrames(ifSt, idx, stats, parent)
    local tail = afterList(stats, idx + 1, parent)
    local chain = tail
    if ifSt.elsebody and ifSt.elsebody.statements then
        chain = { stats = ifSt.elsebody.statements, from = 1, next = chain }
    end
    for k = #(ifSt.elseifs or {}), 1, -1 do
        local ei = ifSt.elseifs[k]
        chain = { stats = ei.body.statements or {}, from = 1,
            preCond = ei.condition, next = chain }
    end
    return chain
end

-- continuation for a loop body: the loop wrap (whole body + condition when
-- re-evaluated each iteration), then the rest of the list, then the parent
local function loopBodyFrames(loopSt, idx, stats, parent)
    local cond = nil
    if loopSt.kind == Kind.WhileStatement or loopSt.kind == Kind.RepeatStatement then
        cond = loopSt.condition
    end
    local body = loopSt.body and loopSt.body.statements or {}
    return { stats = body, from = 1, wrap = loopSt, cond = cond,
        next = afterList(stats, idx + 1, parent) }
end

----------------------------------------------------------------- touch analysis

-- Abstract interpretation of "does anything downstream read the value defined
-- by a def of `sym` before a redefinition?" for a statement sequence.
--   readD      some read of sym that observes the incoming (pre-def) value on
--              some path before that path redefines sym
--   definedAll every path redefines sym by the end of the sequence
local function seqTouch(seq, sym, inReadD, inDefinedAll, skipSt, skipSt2)

    -- per statement; returns updated (readD, definedAll)
    local function stmtTouch(st, readD, definedAll)
        if definedAll then return readD, true end
        if st == skipSt or st == skipSt2 then return readD, false end
        local k = st.kind
        -- an unconditional return terminates every value flow through it
        if k == Kind.ReturnStatement then
            local rd = {}
            collectStatReads(st, rd, true)
            if rd[sym] then readD = true end
            return readD, true
        end
        -- unconditional top-level def of sym? (for/forin headers, local decls,
        -- plain assignments at this nesting level)
        local lin = {}
        collectLinearAssigns(st, lin, true)
        local hasDef = lin[sym] and true or false
        if k == Kind.RepeatStatement then
            -- body runs at least once, then the condition re-evaluates
            local r2, d2 = seqTouch(st.body.statements or {}, sym, readD, false,
                skipSt, skipSt2)
            readD = readD or r2
            local condRd = {}
            collectReads(st.condition, condRd)
            if condRd[sym] and not d2 then readD = true end
            return readD, d2
        end
        -- reads at this nesting level (conditions, rhs, args) observe the
        -- incoming value; they always execute before a top-level def
        local top = {}
        collectStatReads(st, top, true)
        if top[sym] then readD = true end
        if hasDef then return readD, true end
        if k == Kind.IfStatement then
            -- per-path sequencing; every branch must redefine for dominance
            local allDef = (st.elsebody ~= nil)
            local seqs = {}
            if st.body then seqs[#seqs + 1] = st.body.statements end
            for _, ei in ipairs(st.elseifs or {}) do
                seqs[#seqs + 1] = ei.body.statements
            end
            if st.elsebody then seqs[#seqs + 1] = st.elsebody.statements end
            for _, seq in ipairs(seqs) do
                local r2, d2 = seqTouch(seq, sym, readD, false, skipSt, skipSt2)
                readD = readD or r2
                allDef = allDef and d2
            end
            return readD, allDef
        elseif k == Kind.DoStatement then
            return seqTouch(st.body.statements or {}, sym, readD, definedAll,
                skipSt, skipSt2)
        elseif k == Kind.WhileStatement then
            -- cond reads observed above (iteration 1 reads the incoming value);
            -- body may run zero times so its defs never dominate
            local r2 = seqTouch(st.body.statements or {}, sym, readD, false,
                skipSt, skipSt2)
            readD = readD or r2
            return readD, false
        elseif k == Kind.ForStatement or k == Kind.ForInStatement then
            local r2 = seqTouch(st.body.statements or {}, sym, readD, false,
                skipSt, skipSt2)
            readD = readD or r2
            return readD, false
        end
        -- any other kind: reads already observed above; nested defs (closure
        -- literals etc.) do not dominate
        return readD, false
    end

    local readD, definedAll = inReadD or false, inDefinedAll or false
    for _, st in ipairs(seq) do
        if definedAll then break end
        readD, definedAll = stmtTouch(st, readD, definedAll)
    end
    return readD, definedAll
end

-- walk the continuation frames in execution order; stop early once every path
-- has redefined sym; report whether the pre-def value was read
local function framesTouch(frames, sym, skipSt, skipSt2)
    local readD, definedAll = false, false
    local f = frames
    if os.getenv("DEOB_TRACE_FT") then
        io.stderr:write("[ft] sym=" .. tostring(sym.name) .. " wrap=" .. tostring(f and f.wrap ~= nil)
            .. " skip1=" .. tostring(skipSt ~= nil) .. " skip2=" .. tostring(skipSt2 ~= nil) .. "\n")
    end
    while f and not definedAll and not readD do
        if f.wrap then
            local body = f.wrap.body and f.wrap.body.statements or {}
            readD, definedAll = seqTouch(body, sym, readD, definedAll, skipSt,
                skipSt2)
            if os.getenv("DEOB_TRACE_FT") then
                io.stderr:write("[ft] wrap scan -> readD=" .. tostring(readD)
                    .. " definedAll=" .. tostring(definedAll)
                    .. " bodyN=" .. tostring(#body) .. "\n")
            end
            if f.cond and not definedAll then
                local condRd = {}
                collectReads(f.cond, condRd)
                if condRd[sym] then readD = true end
            end
        end
        if f.preCond and not definedAll and not readD then
            local pc = {}
            collectReads(f.preCond, pc)
            if pc[sym] then readD = true end
        end
        if not definedAll and not readD and f.stats then
            local sub = {}
            for j = f.from or 1, #f.stats do sub[#sub + 1] = f.stats[j] end
            readD, definedAll = seqTouch(sub, sym, readD, definedAll, skipSt,
                skipSt2)
            if os.getenv("DEOB_TRACE_FT") then
                io.stderr:write("[ft] stats scan from=" .. tostring(f.from)
                    .. " n=" .. tostring(#sub) .. " -> readD=" .. tostring(readD)
                    .. " definedAll=" .. tostring(definedAll) .. "\n")
            end
        end
        f = f.next
    end
    return readD
end

local isPassiveRun -- forward declaration (mutual recursion with the compound check)
local isPureCall, isPureCallTable -- forward (defined with the purity analyzer)

-- compound-statement extension: an if/loop whose condition(s) are pure and
-- whose bodies are passive cannot invoke closures across the window either
local function isPassiveCompound(st, pureFns)
    local k = st.kind
    if k == Kind.IfStatement then
        if not isPureExpr(st.condition) then return false end
        for _, ei in ipairs(st.elseifs or {}) do
            if not isPureExpr(ei.condition) then return false end
        end
        local function bodyPassive(b)
            if not b then return true end
            local stats2 = b.statements or {}
            return isPassiveRun(stats2, 1, #stats2, pureFns)
        end
        if not bodyPassive(st.body) then return false end
        for _, ei in ipairs(st.elseifs or {}) do
            if not bodyPassive(ei.body) then return false end
        end
        return bodyPassive(st.elsebody)
    elseif k == Kind.WhileStatement then
        if not isPureExpr(st.condition) then return false end
        local stats2 = st.body and st.body.statements or {}
        return isPassiveRun(stats2, 1, #stats2, pureFns)
    elseif k == Kind.RepeatStatement then
        if not isPureExpr(st.condition) then return false end
        local stats2 = st.body and st.body.statements or {}
        return isPassiveRun(stats2, 1, #stats2, pureFns)
    elseif k == Kind.ForStatement then
        if not isPureExpr(st.initialValue) or not isPureExpr(st.finalValue) then
            return false
        end
        if st.incrementBy and not isPureExpr(st.incrementBy) then return false end
        local stats2 = st.body and st.body.statements or {}
        return isPassiveRun(stats2, 1, #stats2, pureFns)
    elseif k == Kind.ForInStatement then
        for _, x in ipairs(st.expressions or {}) do
            if not isPureExpr(x) then return false end
        end
        local stats2 = st.body and st.body.statements or {}
        return isPassiveRun(stats2, 1, #stats2, pureFns)
    end
    return false
end


-- calls that cannot invoke user closures: builtins and provably-pure locals
local BUILTIN_CALLS = {
    print = true, tostring = true, tonumber = true, type = true,
    ipairs = true, pairs = true, next = true, select = true,
    unpack = true, rawget = true, rawequal = true, setmetatable = true,
    getmetatable = true,
}

local function isClosureInertCall(e, pureFns)
    if type(e) ~= "table" or e.kind ~= Kind.FunctionCallExpression then
        return false
    end
    local b = e.base
    if b and b.kind == Kind.GlobalVariableExpression and BUILTIN_CALLS[b.name] then
        return true
    end
    if b and b.kind == Kind.IndexExpression and b.base
        and b.base.kind == Kind.GlobalVariableExpression
        and (b.base.name == "string" or b.base.name == "table"
            or b.base.name == "math") then
        return true
    end
    if b and b.base == nil and isPureCall(e, pureFns) then
        return true
    end
    return false
end

-- conservative "passive window": no calls, no varargs, no returns, no control
-- flow between the statements [from, to]; such a window cannot invoke any
-- closure, so pre-initialization defs inside it are unobservable.
-- pureFns relaxes this: calls to pure locals / builtin globals cannot reach
-- a closure either.
function isPassiveRun(stats, from, to, pureFns)
    for j = from, to do
        local st = stats[j]
        if not st then return false end
        local k = st.kind
        if k == Kind.ReturnStatement then
            -- execution ends here; passive only when no arg can run code
            -- (a call arg could still invoke closures observing the window)
            for _, a in ipairs(st.args or {}) do
                if not isPureExpr(a) then return false end
            end
            return true
        end
        if k ~= Kind.AssignmentStatement and k ~= Kind.LocalVariableDeclaration
            and k ~= Kind.DoStatement then
            -- compound statements qualify when they cannot run arbitrary code
            if not isPassiveCompound(st, pureFns) then return false end
            if k == Kind.ReturnStatement then
                -- already handled above
            end
        end
        local okStmt = true
        if k == Kind.AssignmentStatement then
            for _, l in ipairs(st.lhs) do
                if not isKind(l, Kind.AssignmentVariable) then okStmt = false end
            end
        end
        local function exprPure(e)
            if type(e) ~= "table" then return true end
            if not isPureExpr(e) then
                if pureFns and isClosureInertCall(e, pureFns) then
                    return true
                end
                return false
            end
            -- isPureExpr treats function literals as pure (creating a closure
            -- runs nothing) - correct for observability
            return true
        end
        if k == Kind.AssignmentStatement then
            for _, r in ipairs(st.rhs) do
                if not exprPure(r) then okStmt = false end
            end
        elseif k == Kind.LocalVariableDeclaration then
            for _, r in ipairs(st.expressions or {}) do
                if not exprPure(r) then okStmt = false end
            end
        elseif k == Kind.DoStatement then
            if not isPassiveRun(st.body.statements or {}, 1,
                #(st.body.statements or {}), pureFns) then
                okStmt = false
            end
        end
        if not okStmt then return false end
    end
    return true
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
    -- the argument may be the variable itself (VM form) or a folded constant
    -- (CFF fallback form, e.g. tonumber(1))
    if #callN.args ~= 1 then return nil end
    local argN = callN.args[1]
    if isVar(argN) then
        if argN.symbol ~= l.symbol then return nil end
    elseif not (isNumLit(argN) or isStrLit(argN)) then
        return nil
    end
    if #callE.args ~= 1 or not isStrLit(callE.args[1]) then return nil end
    local what = callE.args[1].value:match("^'for' (.+) must be a number$")
    if not what then return nil end
    -- the header value is the tonumber argument (var or folded constant)
    return { sym = l.symbol, what = what, st = st, arg = argN }
end

----------------------------------------------------------------- P0b2: break-else flatten

-- `if c then break else X end` inside a loop is equivalent to
-- `if c then break end; X` (X runs exactly when the branch is not taken).
-- Same for then-branches ending in return. Only when the then-branch's LAST
-- statement is break/return.
local function passBreakElse(stats)
    local changed = false
    for i = 1, #stats do
        local st = stats[i]
        if isKind(st, Kind.IfStatement) and st.elsebody
            and #(st.elseifs or {}) == 0
            and st.elsebody.statements and #st.elsebody.statements > 0 then
            local thenStats = st.body and st.body.statements or {}
            local last = thenStats[#thenStats]
            if last and (isKind(last, Kind.BreakStatement)
                or isKind(last, Kind.ReturnStatement)) then
                local elseStats = st.elsebody.statements
                st.elsebody = nil
                for k2 = #elseStats, 1, -1 do
                    table.insert(stats, i + 1, elseStats[k2])
                end
                changed = true
            end
        end
        -- recurse
        local k = st and st.kind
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
            if type(b) == "table" and b.statements and not b.noCompact then
                if passBreakElse(b.statements) then changed = true end
            end
        end
    end
    return changed
end

----------------------------------------------------------------- P0c: dead locals

-- Remove never-referenced symbols from valueless local declarations and
-- drop declarations that become empty. References are counted across the
-- whole enclosing tree (nested bodies + closures), so an upvalue candidate
-- is never removed.
local function collectAllSymbolRefs(stats, out)
    local function walk(st)
        if type(st) ~= "table" then return end
        if st.kind == nil then
            for _, item in ipairs(st) do
                if type(item) == "table" then walk(item) end
            end
            return
        end
        local k = st.kind
        if k == Kind.VariableExpression or k == Kind.AssignmentVariable then
            if st.symbol then out[st.symbol] = (out[st.symbol] or 0) + 1 end
            return
        end
        if k == Kind.LocalVariableDeclaration then
            for _, s2 in ipairs(st.symbols or {}) do
                out[s2] = (out[s2] or 0) + 1
            end
        elseif k == Kind.ForStatement and st.symbol then
            out[st.symbol] = (out[st.symbol] or 0) + 1
        elseif k == Kind.ForInStatement then
            for _, s2 in ipairs(st.symbols or {}) do
                out[s2] = (out[s2] or 0) + 1
            end
        elseif k == Kind.LocalFunctionDeclaration then
            out[st.symbol] = (out[st.symbol] or 0) + 1
        end
        -- expression fields
        for _, f in ipairs({ "lhs", "rhs", "condition", "value", "expression",
            "true_value", "false_value", "base", "index", "initialValue",
            "finalValue", "incrementBy" }) do
            local c = st[f]
            if type(c) == "table" then
                if c.kind then walk(c)
                else
                    for _, item in ipairs(c) do
                        if type(item) == "table" then walk(item) end
                    end
                end
            end
        end
        if st.expressions then
            for _, x in ipairs(st.expressions) do
                if type(x) == "table" then walk(x) end
            end
        end
        if st.args then
            for _, x in ipairs(st.args) do
                if type(x) == "table" then walk(x) end
            end
        end
        if st.entries then
            for _, en in ipairs(st.entries) do
                if type(en) == "table" then
                    if en.key then walk(en.key) end
                    walk(en.value)
                end
            end
        end
        -- function literal args/bodies in expression position
        if k == Kind.FunctionLiteralExpression then
            for _, a in ipairs(st.args or {}) do
                if type(a) == "table" and a.kind == Kind.VariableExpression then
                    out[a.symbol] = (out[a.symbol] or 0) + 1
                end
            end
            walk(st.body)
            return
        end
        -- statement bodies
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
                for _, s3 in ipairs(b.statements) do walk(s3) end
            end
        end
    end
    for _, st in ipairs(stats) do walk(st) end
end

local function passDeadLocals(stats)
    local changed = false
    for i = 1, #stats do
        local st = stats[i]
        if isKind(st, Kind.LocalVariableDeclaration)
            and #(st.expressions or {}) == 0 and #(st.symbols or {}) > 0 then
            local refs = {}
            collectAllSymbolRefs(stats, refs)
            local kept, removed = {}, 0
            for _, s2 in ipairs(st.symbols) do
                if (refs[s2] or 0) <= 1 then
                    -- only the declaration itself references it
                    removed = removed + 1
                else
                    kept[#kept + 1] = s2
                end
            end
            if removed > 0 then
                if #kept == 0 then
                    table.remove(stats, i)
                    i = i - 1
                else
                    st.symbols = kept
                end
                changed = true
            end
        end
        -- recurse into nested bodies
        local k = st and st.kind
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
            if type(b) == "table" and b.statements
                and not b.noCompact then
                if passDeadLocals(b.statements) then changed = true end
            end
        end
    end
    return changed
end

----------------------------------------------------------------- P0d: alias merge

-- Machine function splits: `local function f(...) B end; g = f;` where g is
-- the binding every caller uses and f is immediately redefined (or dead)
-- afterwards. Merge: rename the declaration to g and drop the copy. A later
-- redefinition of f keeps a fresh binding so its callers still see the new
-- value.
--
-- Soundness conditions:
--   * g is not read or written before the copy (the copy is its first def)
--   * f is not read before the declaration
--   * the declaration's body does not read f (self-calls must go through g)
--   * f is not read between the copy and its next redefinition
local function passAliasMerge(stats)
    local changed = false
    local i = 1
    if os.getenv("DEOB_TRACE_MERGE") then
        local kinds = {}
        for j = 1, math.min(8, #stats) do
            kinds[#kinds + 1] = j .. ":" .. tostring(stats[j].kind)
        end
        io.stderr:write("[merge] list(" .. #stats .. "): " .. table.concat(kinds, " ") .. "\n")
    end
    while i <= #stats do
        local st = stats[i]
        if os.getenv("DEOB_TRACE_MERGE") and i <= 6 then
            io.stderr:write("[merge] stmt" .. i .. " " .. tostring(st.kind))
            if st.kind == Kind.AssignmentStatement then
                io.stderr:write(" lhs1=" .. tostring(st.lhs[1].kind)
                    .. " rhs1=" .. tostring(st.rhs[1] and st.rhs[1].kind))
            end
            io.stderr:write("\n")
        end
        local f = nil
        if isKind(st, Kind.LocalFunctionDeclaration) then
            f = st.symbol
        elseif isKind(st, Kind.LocalVariableDeclaration) and #st.symbols == 1
            and #st.expressions == 1
            and isKind(st.expressions[1], Kind.FunctionLiteralExpression) then
            f = st.symbols[1]
        end
        local nxt = stats[i + 1]
        local g = nil
        if f and nxt and isKind(nxt, Kind.AssignmentStatement)
            and #nxt.lhs == 1 and #nxt.rhs == 1
            and isKind(nxt.lhs[1], Kind.AssignmentVariable)
            and isKind(nxt.rhs[1], Kind.VariableExpression)
            and nxt.rhs[1].symbol == f then
            g = nxt.lhs[1].symbol
        end
        if f and os.getenv("DEOB_TRACE_MERGE") and i <= 4 then
            local extra = ""
            if nxt and nxt.kind == Kind.AssignmentStatement then
                extra = " rhsSym=" .. tostring(nxt.rhs[1].symbol)
                    .. " sameObj=" .. tostring(nxt.rhs[1].symbol == f)
                    .. " gName=" .. tostring(nxt.lhs[1].symbol.name)
            end
            io.stderr:write("[merge] i=" .. i .. " f=" .. tostring(f.name)
                .. " nxt=" .. tostring(nxt and nxt.kind) .. extra .. "\n")
        end
        if f and g then
            -- g must have no DEFS and no reads/captures outside the merged
            -- declaration before the copy. Reads of g inside the declaration
            -- body are the self-recursion pattern and are sound (the copy
            -- runs before any call). Valueless spill declarations do not
            -- count as defs - the merge rewrites them.
            local gClean = true
            for j = 1, i - 1 do
                local spillOnly = isKind(stats[j], Kind.LocalVariableDeclaration)
                    and #(stats[j].expressions or {}) == 0
                local a2 = {}
                collectAssignsIn(stats[j], a2)
                if a2[g] and not spillOnly then gClean = false end
                local a3 = {}
                collectAssignsIn(stats[j], a3)
                if a3[f] and not spillOnly then gClean = false end
            end
            -- reads/captures of g strictly before the declaration: they read
            -- the spill slot; after the merge they would read the function
            -- binding. Sound only when the value is nil in both cases - keep
            -- it strict: refuse.
            for j = 1, i - 1 do
                local r2 = {}
                collectStatReads(stats[j], r2)
                local c2 = {}
                collectClosureReads(stats[j], c2)
                if r2[g] or c2[g] then gClean = false end
                local c3 = {}
                collectClosureReads(stats[j], c3)
                local r3 = {}
                collectStatReads(stats[j], r3)
                if r3[f] or c3[f] then gClean = false end
            end
            -- the declaration body must not read f (self-calls via g only)
            if gClean and st.body and st.body.statements then
                local br = {}
                for _, bs in ipairs(st.body.statements) do
                    collectStatReads(bs, br)
                    collectClosureReads(bs, br)
                end
                if br[f] then gClean = false end
            end
            if gClean then
                -- find the next def of f after the copy
                local redefIdx = nil
                for j = i + 2, #stats do
                    local a4 = {}
                    collectAssignsIn(stats[j], a4)
                    if a4[f] then redefIdx = j break end
                end
                -- no reads of f between the copy and its redefinition
                local readBetween = false
                local scanEnd = (redefIdx or (#stats + 1)) - 1
                for j = i + 2, scanEnd do
                    local r5 = {}
                    collectStatReads(stats[j], r5)
                    local c5 = {}
                    collectClosureReads(stats[j], c5)
                    if r5[f] or c5[f] then readBetween = true end
                end
                -- reads of f AFTER the redefinition get a fresh binding
                local f2 = nil
                if redefIdx then
                    f2 = Ast.LocalSymbol(tostring(f.name))
                end
                if not readBetween then
                    -- drop g from the spill declaration (it becomes the
                    -- function binding)
                    if isKind(stats[1], Kind.LocalVariableDeclaration)
                        and #(stats[1].expressions or {}) == 0 then
                        local kept = {}
                        for _, s3 in ipairs(stats[1].symbols or {}) do
                            if s3 ~= g then kept[#kept + 1] = s3 end
                        end
                        if #kept == 0 then
                            table.remove(stats, 1)
                            i = i - 1
                            redefIdx = redefIdx - 1
                        else
                            stats[1].symbols = kept
                        end
                    end
                    -- rename the declaration symbol to g
                    if isKind(st, Kind.LocalFunctionDeclaration) then
                        st.symbol = g
                    else
                        st.symbols[1] = g
                    end
                    -- references from the redefinition onward: fresh f2
                    if f2 then
                        for j = redefIdx, #stats do
                            renameSymIn(stats[j], f, f2)
                        end
                        -- declare f2: append to the spill decl (or create one)
                        if isKind(stats[1], Kind.LocalVariableDeclaration)
                            and #(stats[1].expressions or {}) == 0 then
                            table.insert(stats[1].symbols, f2)
                        else
                            table.insert(stats, 1,
                                Ast.LocalVariableDeclaration({ f2 }, {}))
                            i = i + 1
                            redefIdx = redefIdx + 1
                        end
                    end
                    table.remove(stats, i + 1) -- drop the copy
                    changed = true
                    -- do not advance: the merged decl may cascade
                end
            end
        end
        -- recurse into nested bodies
        local k = st and st.kind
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
            if type(b) == "table" and b.statements and not b.noCompact then
                if passAliasMerge(b.statements) then changed = true end
            end
        end
        i = i + 1
    end
    return changed
end

----------------------------------------------------------------- LEN operand repair

-- replace LenExpression operands that read `sym` with `expr` (clone per site)
-- descends into statement bodies and conditions exactly like collectStatReads
local function rewriteLenOperand(node, sym, expr)
    if type(node) ~= "table" then return end
    if node.kind == Kind.FunctionLiteralExpression then return end
    if node.kind == Kind.LenExpression then
        if isVar(node.rhs) and node.rhs.symbol == sym then
            -- expr is a VariableExpression (guaranteed by the caller's match):
            -- a fresh node sharing the symbol object is the correct clone
            node.rhs = Ast.VariableExpression(expr.symbol)
            return
        end
        -- nested LEN chains: recurse into the operand
        rewriteLenOperand(node.rhs, sym, expr)
        return
    end
    if node.kind == Kind.IfStatement then
        rewriteLenOperand(node.condition, sym, expr)
        for _, ei in ipairs(node.elseifs or {}) do
            rewriteLenOperand(ei.condition, sym, expr)
        end
        for _, b in ipairs({ node.body, node.elsebody }) do
            if b and b.statements then
                for _, s2 in ipairs(b.statements) do rewriteLenOperand(s2, sym, expr) end
            end
        end
        return
    end
    if node.kind == Kind.WhileStatement or node.kind == Kind.RepeatStatement then
        rewriteLenOperand(node.condition, sym, expr)
        if node.body and node.body.statements then
            for _, s2 in ipairs(node.body.statements) do rewriteLenOperand(s2, sym, expr) end
        end
        return
    end
    if node.kind == Kind.ForStatement then
        rewriteLenOperand(node.initialValue, sym, expr)
        rewriteLenOperand(node.finalValue, sym, expr)
        if node.incrementBy then rewriteLenOperand(node.incrementBy, sym, expr) end
        if node.body and node.body.statements then
            for _, s2 in ipairs(node.body.statements) do rewriteLenOperand(s2, sym, expr) end
        end
        return
    end
    if node.kind == Kind.ForInStatement then
        for _, x in ipairs(node.expressions or {}) do rewriteLenOperand(x, sym, expr) end
        if node.body and node.body.statements then
            for _, s2 in ipairs(node.body.statements) do rewriteLenOperand(s2, sym, expr) end
        end
        return
    end
    if node.kind == Kind.DoStatement then
        if node.body and node.body.statements then
            for _, s2 in ipairs(node.body.statements) do rewriteLenOperand(s2, sym, expr) end
        end
        return
    end
    for _, f in ipairs({ "lhs", "rhs", "base", "index", "condition",
        "true_value", "false_value", "initialValue", "finalValue",
        "incrementBy", "key", "value", "expression" }) do
        local c = node[f]
        if type(c) == "table" then
            if c.kind then rewriteLenOperand(c, sym, expr)
            else
                for _, it in ipairs(c) do
                    if type(it) == "table" then rewriteLenOperand(it, sym, expr) end
                end
            end
        end
    end
    if node.expressions then
        for _, x in ipairs(node.expressions) do rewriteLenOperand(x, sym, expr) end
    end
    if node.args then
        for _, x in ipairs(node.args) do rewriteLenOperand(x, sym, expr) end
    end
    if node.entries then
        for _, en in ipairs(node.entries) do
            if type(en) == "table" then
                if en.key then rewriteLenOperand(en.key, sym, expr) end
                rewriteLenOperand(en.value, sym, expr)
            end
        end
    end
end

-- does any closure literal in this list capture `sym`?
local function ctxHasClosureRead(stats, sym)
    for _, st in ipairs(stats) do
        local r = {}
        collectClosureReads(st, r)
        if r[sym] then return true end
    end
    return false
end

-- VM emitter register-reuse artifact:
--   X = E1; X = L; [local] Y = X;  ... if #Y == X ...
-- The machine evaluated LEN between the two defs of X (the operand register
-- was reused for the constant), so the LEN's true operand was E1. Rewrite
-- `#Y` to `#E1`, substitute L for the remaining reads of X, and drop the
-- dead chain. Only fires when the shape is exact and Y is single-purpose.
local function symReadsInLenOperand(node, sym)
    if type(node) ~= "table" then return false end
    if node.kind == Kind.FunctionLiteralExpression then return false end
    if node.kind == Kind.LenExpression then
        local r = {}
        collectReads(node.rhs, r)
        if r[sym] then return true end
        return false
    end
    for _, f in ipairs({ "lhs", "rhs", "base", "index", "condition",
        "true_value", "false_value", "initialValue", "finalValue",
        "incrementBy", "key", "value", "expression" }) do
        local c = node[f]
        if type(c) == "table" then
            if c.kind then
                if symReadsInLenOperand(c, sym) then return true end
            else
                for _, it in ipairs(c) do
                    if type(it) == "table" and symReadsInLenOperand(it, sym) then
                        return true
                    end
                end
            end
        end
    end
    if node.expressions then
        for _, x in ipairs(node.expressions) do
            if symReadsInLenOperand(x, sym) then return true end
        end
    end
    if node.args then
        for _, x in ipairs(node.args) do
            if symReadsInLenOperand(x, sym) then return true end
        end
    end
    if node.entries then
        for _, en in ipairs(node.entries) do
            if type(en) == "table" then
                if en.key and symReadsInLenOperand(en.key, sym) then return true end
                if symReadsInLenOperand(en.value, sym) then return true end
            end
        end
    end
    return false
end

local function passLenCopyRepair(stats)
    local changed = false
    for i = 1, #stats - 1 do
        local s1 = stats[i]
        if isKind(s1, Kind.AssignmentStatement) and #s1.lhs == 1 and #s1.rhs == 1
            and isKind(s1.lhs[1], Kind.AssignmentVariable)
            and isKind(s1.rhs[1], Kind.VariableExpression) then
            local X = s1.lhs[1].symbol
            local E1 = s1.rhs[1]
            -- next def of X with no reads of X in between
            local j = i + 1
            local s2, s2i = nil, nil
            while j <= #stats do
                local r2 = {}
                collectStatReads(stats[j], r2)
                if (r2[X] or 0) > 0 then break end
                local a2 = {}
                collectLinearAssigns(stats[j], a2, true)
                if a2[X] then s2 = stats[j] s2i = j break end
                j = j + 1
            end
            if s2 and isKind(s2, Kind.AssignmentStatement) and #s2.lhs == 1
                and #s2.rhs == 1 and isKind(s2.lhs[1], Kind.AssignmentVariable)
                and s2.lhs[1].symbol == X then
                local L = s2.rhs[1]
                -- copy Y = X (decl or assign) after s2
                local k = s2i + 1
                local copySt, copyIdx, copySym, copyIsDecl = nil, nil, nil, false
                while k <= #stats do
                    local sk = stats[k]
                    if isKind(sk, Kind.LocalVariableDeclaration)
                        and #sk.symbols == 1 and #(sk.expressions or {}) == 1
                        and isKind(sk.expressions[1], Kind.VariableExpression)
                        and sk.expressions[1].symbol == X then
                        copySt, copyIdx, copySym, copyIsDecl = sk, k, sk.symbols[1], true
                        break
                    end
                    local rk = {}
                    collectStatReads(sk, rk)
                    if (rk[X] or 0) > 0 then break end
                    local ak = {}
                    collectLinearAssigns(sk, ak, true)
                    if ak[X] then break end
                    k = k + 1
                end
                if copySt then
                    -- Y must be single-def, uncaptured, and its only reads
                    -- must be LEN operands; X's remaining reads (until X's
                    -- next redef or list end) get substituted with L
                    local ok = not ctxHasClosureRead(stats, copySym)
                    local yDefs = 0
                    local xReads = {}
                    local yLenReads = 0
                    local yOtherReads = 0
                    for m = copyIdx + 1, #stats do
                        local sm = stats[m]
                        local rm = {}
                        collectStatReads(sm, rm)
                        if (rm[copySym] or 0) > 0 then
                            if symReadsInLenOperand(sm, copySym) then
                                yLenReads = yLenReads + 1
                            else
                                yOtherReads = yOtherReads + 1
                            end
                        end
                        local am = {}
                        collectAssignsIn(sm, am)
                        if am[copySym] then yDefs = yDefs + 1 end
                        if (rm[X] or 0) > 0 then xReads[#xReads + 1] = sm end
                        local ax = {}
                        collectLinearAssigns(sm, ax, true)
                        if ax[X] then break end
                    end
                    if ok and yOtherReads == 0 and yLenReads > 0 and yDefs == 0 then
                        -- rewrite LEN operands: #Y -> #E1
                        for m = copyIdx + 1, #stats do
                            local sm = stats[m]
                            local rm = {}
                            collectStatReads(sm, rm)
                            if (rm[copySym] or 0) > 0 then
                                rewriteLenOperand(sm, copySym, E1)
                            end
                            local ax = {}
                            collectLinearAssigns(sm, ax, true)
                            if ax[X] then break end
                        end
                        -- substitute X reads with L
                        for _, sm in ipairs(xReads) do
                            replaceSymIn(sm, X, L)
                        end
                        -- drop the chain
                        stats[copyIdx] = false
                        stats[s2i] = false
                        stats[i] = false
                        local out = {}
                        for _, st in ipairs(stats) do
                            if st ~= false then out[#out + 1] = st end
                        end
                        for k2 = 1, #out do stats[k2] = out[k2] end
                        for k2 = #out + 1, #stats do stats[k2] = nil end
                        changed = true
                        return changed -- list shifted; caller re-runs
                    end
                end
            end
        end
    end
    return changed
end

----------------------------------------------------------------- structural repairs

local frameCollectDefs -- forward (defined with the flow frames)

-- copy propagation for VARIABLE sources: X = V (V a plain variable, not
-- redefined in the window) -> substitute V at every read of X and drop the
-- def. Machine register copies (a = i2; t[a] = ...) collapse to direct uses.
local function passCopyProp(stats, ctx, frames)
    local changed = false
    local i = 1
    while i <= #stats do
        local st = stats[i]
        if isKind(st, Kind.AssignmentStatement) and #st.lhs == 1 and #st.rhs == 1
            and isKind(st.lhs[1], Kind.AssignmentVariable)
            and isKind(st.rhs[1], Kind.VariableExpression) then
            local sym = st.lhs[1].symbol
            local src = st.rhs[1].symbol
            if sym ~= src and not ctx.closureReads[sym]
                and not (ctx.externalReads and ctx.externalReads[sym]) then
                -- window: reads of sym until its next def; src must not be
                -- redefined in the window (its value would differ)
                local ok = true
                local readStmts = {}
                local winEnd = nil
                for j = i + 1, #stats do
                    local sj = stats[j]
                    local a2 = {}
                    collectAssignsIn(sj, a2)
                    if a2[sym] then winEnd = j break end
                    local r2 = {}
                    collectStatReads(sj, r2)
                    if (r2[sym] or 0) > 0 then readStmts[#readStmts + 1] = sj end
                    local a3 = {}
                    collectLinearAssigns(sj, a3, true)
                    if a3[src] then ok = false break end
                    -- nested defs of src also change the value on re-entry
                    local nested = {}
                    collectAssignsIn(sj, nested)
                    if nested[src] then ok = false break end
                end
                -- continuation: frames must not redefine src before a read of
                -- sym, and must not read sym without src being intact
                if ok and frames then
                    -- positional continuation analysis for the copy:
                    --   * wrap (loop re-entry): the def re-executes at the top
                    --     of the body, so reads AFTER it observe src (safe);
                    --     reads BEFORE it observe the stale value (refuse)
                    --   * wrap conditions (while/repeat) evaluate after the
                    --     body ran, so the def already re-executed (safe)
                    --   * f.next (after the loop): reads of sym before a
                    --     redefinition observe the last def's value, which is
                    --     NOT src's post-loop value (loop vars are scoped to
                    --     the loop) - refuse
                    local f = frames
                    local seenDef = false
                    while f and ok do
                        if f.wrap and f.wrap.body and f.wrap.body.statements then
                            seenDef = false
                            for _, bs in ipairs(f.wrap.body.statements) do
                                local a5 = {}
                                collectLinearAssigns(bs, a5, true)
                                if a5[sym] then seenDef = true end
                                if not seenDef then
                                    local r5 = {}
                                    collectStatReads(bs, r5)
                                    if (r5[sym] or 0) > 0 then ok = false break end
                                end
                                local a6 = {}
                                collectAssignsIn(bs, a6)
                                if a6[sym] then seenDef = true end
                            end
                        end
                        -- wrap condition reads: the def re-executed already
                        if ok and f.wrap and f.wrap.cond then
                            local cr = {}
                            collectReads(f.wrap.cond, cr)
                            -- a while-condition read on a body that may run
                            -- ZERO times sees the pre-loop value: refuse
                            if (cr[sym] or 0) > 0
                                and f.wrap.kind == Kind.WhileStatement then
                                ok = false
                            end
                        end
                        if ok and f.preCond then
                            local pc = {}
                            collectReads(f.preCond, pc)
                            if (pc[sym] or 0) > 0 then ok = false end
                        end
                        if ok and f.stats then
                            for j = f.from or 1, #f.stats do
                                local sj = f.stats[j]
                                local a7 = {}
                                collectLinearAssigns(sj, a7, true)
                                if a7[sym] then break end
                                local r7 = {}
                                collectStatReads(sj, r7)
                                if (r7[sym] or 0) > 0 then ok = false break end
                            end
                        end
                        f = f.next
                    end
                end
                if os.getenv("DEOB_TRACE_CP2") then
                    io.stderr:write("[cp2] sym=" .. tostring(sym.name) .. " src="
                        .. tostring(src.name) .. " ok=" .. tostring(ok)
                        .. " reads=" .. #readStmts .. " winEnd=" .. tostring(winEnd ~= nil)
                        .. "\n")
                end
                if ok and #readStmts > 0 then
                    for _, rst in ipairs(readStmts) do
                        replaceSymIn(rst, sym, function()
                            return Ast.VariableExpression(src)
                        end)
                    end
                    table.remove(stats, i)
                    changed = true
                    goto continue1
                end
            end
        end
        i = i + 1
        ::continue1::
    end
    return changed
end

----------------------------------------------------------------- P2b2: straight-line value propagation

-- Eager copy propagation over ONE statement list with a value environment.
-- The machine output (register choreography from the CFF/VM decompilers and
-- ProxifyLocals proxies) defines every intermediate through single-use alias
-- chains (`d = b; e = d(c - 1)`, `b3 = table.concat; f(b3(list))`,
-- `e = 2; f = d < e; if f then`, dead `x = nil` spills). This pass collapses
-- them:
--   * `x = E` / `local x = E` with a propagatable RHS records env[x] = E
--     (fully substituted with the current environment); later reads of x -
--     until x's next def - are rewritten to E.
--   * Clone-class RHS: call-free AND volatility-free (no t[k] / global reads).
--     Safe to duplicate, so multi-read windows propagate too (fresh clone per
--     site).
--   * Move-class RHS: table constructors, index/global reads, calls. Such an
--     expression is evaluated exactly once today, so it may only MOVE: the
--     RHS node is transferred to its single read site and the def is dropped.
--     Requires exactly one read in the window (list-level AND nested), no
--     closure reads, no continuation-frame reads, and a hazard-free gap (no
--     calls, index writes or global writes between def and use). Vararg RHS
--     never propagates (multi-value truncation differs at a call site).
--   * A def whose sym is never read up to its next def (recursive scan of the
--     list + continuation frames + sibling branches) is dropped; multi-target
--     statements shed the dead targets (pure RHS only).
-- Soundness: env entries are invalidated whenever the entry sym or any symbol
-- read by its (substituted) RHS is reassigned - recursively, including loop
-- bodies and closure literals; entries never read themselves; non-inert call
-- statements kill entries with volatile content; while/repeat conditions
-- substitute per-entry only when neither the entry sym nor a dep is assigned
-- inside the loop (they re-evaluate after the body); if/for headers evaluate
-- once, so they substitute freely. If-branches are walked inline with an env
-- snapshot (move-class entries dropped) so straight-line propagation crosses
-- one-level conditionals; loop bodies are NOT walked here (they re-execute;
-- their own compactList invocation handles them).

-- deep clone of an expression node; symbol objects keep their identity and
-- function literals are never cloned (they are never propagated either).
-- Structural clone over the known expression fields: the parser attaches
-- cyclic scope metadata (`scope`/`parentScope`/`children`) to nodes, so a
-- generic pairs() walk must not be used here.
local CLONE_CHILD_FIELDS = { "lhs", "rhs", "base", "index", "condition",
    "value", "expression", "true_value", "false_value" }
local function cloneExpr(e)
    if type(e) ~= "table" then return e end
    local k = e.kind
    if k == "LocalSymbol" or k == "GlobalSymbol" then return e end
    if k == Kind.FunctionLiteralExpression then return e end
    local c = { kind = k }
    for fi = 1, #CLONE_CHILD_FIELDS do
        local f = CLONE_CHILD_FIELDS[fi]
        local v = e[f]
        if type(v) == "table" and v.kind then c[f] = cloneExpr(v) end
    end
    if e.args then
        local a2 = {}
        for i, v in ipairs(e.args) do a2[i] = cloneExpr(v) end
        c.args = a2
    end
    if e.expressions then
        local x2 = {}
        for i, v in ipairs(e.expressions) do x2[i] = cloneExpr(v) end
        c.expressions = x2
    end
    if e.entries then
        local en2 = {}
        for i, en in ipairs(e.entries) do
            en2[i] = { kind = en.kind }
            if en.key then en2[i].key = cloneExpr(en.key) end
            en2[i].value = cloneExpr(en.value)
        end
        c.entries = en2
    end
    -- scalar fields (value, isConstant, symbol, name, passSelfFunctionName)
    if e.symbol ~= nil then c.symbol = e.symbol end
    if e.name ~= nil then c.name = e.name end
    if e.passSelfFunctionName ~= nil then
        c.passSelfFunctionName = e.passSelfFunctionName
    end
    if e.isConstant ~= nil then c.isConstant = e.isConstant end
    if e.value ~= nil then c.value = e.value end
    return c
end

-- expression-level read replacement (mirrors replaceSymIn's repExpr, but
-- returns the expression instead of mutating a statement slot)
local function substExprNode(e, sym, mk)
    if type(e) ~= "table" then return e end
    if isVar(e) and e.symbol == sym then return mk() end
    local k = e.kind
    if k == Kind.FunctionLiteralExpression then return e end
    if k == Kind.FunctionCallExpression then
        e.base = substExprNode(e.base, sym, mk)
        for i, a in ipairs(e.args) do e.args[i] = substExprNode(a, sym, mk) end
        return e
    end
    if k == Kind.IndexExpression then
        e.base = substExprNode(e.base, sym, mk)
        e.index = substExprNode(e.index, sym, mk)
        return e
    end
    for _, f in ipairs(CHILD_EXPR_FIELDS) do
        local c = e[f]
        if type(c) == "table" and c.kind then e[f] = substExprNode(c, sym, mk) end
    end
    if e.expressions then
        for i, x in ipairs(e.expressions) do
            e.expressions[i] = substExprNode(x, sym, mk)
        end
    end
    if e.entries then
        for _, en in ipairs(e.entries) do
            if en.key then en.key = substExprNode(en.key, sym, mk) end
            en.value = substExprNode(en.value, sym, mk)
        end
    end
    return e
end

----------------------------------------------------------------- P2b1: pack-index unfold

-- The register protocol materializes a multi-value call as a packed table:
--   X = { CALL } ; ... X[1] ... X[2] ...
-- The ORIGINAL program called CALL directly in a multi-value position, so the
-- honest rendering replaces every literal-index read X[k] with
-- select(k, CALL): in a final-argument/value position select(k, ...) expands
-- to the k-th..N-th values (restoring the original expansion, e.g.
-- print("E", bounds(4, -2, 9, 7) printing both bounds); in a truncated
-- (non-final) position it yields exactly the k-th value, matching X[k].
-- Soundness: X must have ONLY literal-index reads (no other reads/writes, no
-- captures); CALL re-executes once per read site, so multi-read packs require
-- a pure call; single-read packs move the call node 1:1; the call's argument
-- symbols must not be reassigned between the def and any read site.
local function passPackIndex(stats, ctx)
    if os.getenv("DEOB_NO_PK") then return false end
    local changed = false
    local function indexReads(st, out)
        -- collect literal-index reads X[k] of the def sym (out.sym); nested
        -- bodies are scanned too (their soundness is gated by the arg-stability
        -- + purity checks below); closure literals are skipped
        if type(st) ~= "table" then return end
        local k = st.kind
        local function scanExpr(e)
            if type(e) ~= "table" or not e.kind then return end
            if e.kind == Kind.FunctionLiteralExpression then return end
            if e.kind == Kind.IndexExpression and isVar(e.base)
                and e.base.symbol == out.sym
                and isKind(e.index, Kind.NumberExpression) then
                out.reads[#out.reads + 1] = { node = e, idx = out.curIdx }
                return
            end
            if e.kind == Kind.IndexExpression and isVar(e.base)
                and e.base.symbol == out.sym then
                out.nonLiteral = true
                return
            end
            local function rec(x)
                if type(x) == "table" and x.kind then scanExpr(x) end
            end
            for _, f in ipairs({ "lhs", "rhs", "base", "index", "condition",
                "value", "expression", "true_value", "false_value" }) do
                rec(e[f])
            end
            if e.args then for _, a in ipairs(e.args) do rec(a) end end
            if e.expressions then
                for _, a in ipairs(e.expressions) do rec(a) end
            end
            if e.entries then
                for _, en in ipairs(e.entries) do
                    if en.key then rec(en.key) end
                    rec(en.value)
                end
            end
        end
        if isCompoundKind(k) then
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
        elseif k == Kind.ReturnStatement then
            for _, a in ipairs(st.args or {}) do scanExpr(a) end
        elseif k == Kind.LocalVariableDeclaration then
            for _, x in ipairs(st.expressions or {}) do scanExpr(x) end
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
        end
        -- nested bodies and closure literals: any X read inside a nested body
        -- runs in a different execution context -> refuse this def entirely
        local bodies = {}
        if k == Kind.IfStatement then
            for _, ei in ipairs(st.elseifs or {}) do
                bodies[#bodies + 1] = ei.body
            end
            if st.elsebody then bodies[#bodies + 1] = st.elsebody end
            bodies[#bodies + 1] = st.body
        elseif k == Kind.WhileStatement or k == Kind.RepeatStatement
            or k == Kind.DoStatement or k == Kind.ForStatement
            or k == Kind.ForInStatement or k == Kind.LocalFunctionDeclaration then
            bodies[#bodies + 1] = st.body
        end
        for _, b in ipairs(bodies) do
            if type(b) == "table" and b.statements then
                for _, s2 in ipairs(b.statements) do indexReads(s2, out) end
            end
        end
    end

    local i = 1
    while i <= #stats do
        local advanced = false
        local st = stats[i]
        local sym, callNode = nil, nil
        if isKind(st, Kind.LocalVariableDeclaration) and #st.symbols == 1
            and #(st.expressions or {}) == 1
            and isKind(st.expressions[1], Kind.TableConstructorExpression)
            and #st.expressions[1].entries == 1
            and isKind(st.expressions[1].entries[1], Kind.TableEntry)
            and st.expressions[1].entries[1].key == nil
            and isKind(st.expressions[1].entries[1].value, Kind.FunctionCallExpression) then
            sym = st.symbols[1]
            callNode = st.expressions[1].entries[1].value
        elseif isKind(st, Kind.AssignmentStatement) and #st.lhs == 1 and #st.rhs == 1
            and isKind(st.lhs[1], Kind.AssignmentVariable)
            and isKind(st.rhs[1], Kind.TableConstructorExpression)
            and #st.rhs[1].entries == 1
            and isKind(st.rhs[1].entries[1], Kind.TableEntry)
            and st.rhs[1].entries[1].key == nil
            and isKind(st.rhs[1].entries[1].value, Kind.FunctionCallExpression) then
            sym = st.lhs[1].symbol
            callNode = st.rhs[1].entries[1].value
        end
        if sym and type(sym) == "table" and sym.kind == "LocalSymbol"
            and not ctx.closureReads[sym]
            and not (ctx.externalReads and ctx.externalReads[sym]) then
            local found = { sym = sym, reads = {}, nonLiteral = false }
            -- the pack slot is a machine register: it is often REUSED for other
            -- values later, so the read window closes at the next def of sym
            local winEnd = #stats + 1
            for j = i + 1, #stats do
                local a0 = {}
                collectAssignsIn(stats[j], a0)
                if a0[sym] then winEnd = j break end
            end
            for j = i + 1, winEnd - 1 do
                found.curIdx = j
                indexReads(stats[j], found)
            end
            -- any other reference form (bare read, non-literal index) refuses
            local bareReads = 0
            if not found.nonLiteral then
                local total = 0
                for j = i + 1, winEnd - 1 do
                    local r2 = {}
                    collectStatReads(stats[j], r2)
                    total = total + (r2[sym] or 0)
                end
                bareReads = total - #found.reads
            end
            if not found.nonLiteral and bareReads <= 0 and #found.reads >= 1 then
                -- argument stability between the def and EACH read site: the
                -- re-executed call observes the arguments at the read site, so
                -- only dep re-assignments BETWEEN the def and that site matter
                -- (register slots are reused later in the list - writes after
                -- the last read are irrelevant)
                local argDeps = {}
                collectReads(callNode, argDeps)
                local stable = true
                for _, rd in ipairs(found.reads) do
                    for j = i + 1, rd.idx do
                        local a2 = {}
                        collectAssignsIn(stats[j], a2)
                        for d3 in pairs(argDeps) do
                            if a2[d3] then
                                stable = false
                                break
                            end
                        end
                        if not stable then break end
                    end
                    if not stable then break end
                end
                local pureCall = isPureCall(callNode, ctx.pureFns)
                if stable and (pureCall or #found.reads == 1) then
                    -- (stability was verified per read site below)
                    -- replace each X[k] with select(k, CALL)
                    local function splice(e, rd, sel)
                        if type(e) ~= "table" then return e end
                        if e == rd then return sel end
                        local k2 = e.kind
                        if k2 == Kind.FunctionLiteralExpression then return e end
                        if k2 == Kind.FunctionCallExpression then
                            if e.base == rd then e.base = sel
                            else e.base = splice(e.base, rd, sel) end
                            for ii, a in ipairs(e.args) do
                                e.args[ii] = splice(a, rd, sel)
                            end
                            return e
                        end
                        if k2 == Kind.IndexExpression then
                            if e.base == rd then e.base = sel
                            else e.base = splice(e.base, rd, sel) end
                            if e.index == rd then e.index = sel
                            else e.index = splice(e.index, rd, sel) end
                            return e
                        end
                        for _, f in ipairs({ "lhs", "rhs", "condition", "value",
                            "expression", "true_value", "false_value" }) do
                            if type(e[f]) == "table" and e[f].kind then
                                e[f] = splice(e[f], rd, sel)
                            end
                        end
                        if e.expressions then
                            for ii, x in ipairs(e.expressions) do
                                e.expressions[ii] = splice(x, rd, sel)
                            end
                        end
                        if e.entries then
                            for _, en in ipairs(e.entries) do
                                if en.key then en.key = splice(en.key, rd, sel) end
                                en.value = splice(en.value, rd, sel)
                            end
                        end
                        return e
                    end
                    local function spliceSt(st4, rd, sel)
                        local k2 = st4.kind
                        if isCompoundKind(k2) then
                            for _, l in ipairs(st4.lhs) do
                                if isKind(l, Kind.AssignmentIndexing) then
                                    l.base = splice(l.base, rd, sel)
                                    l.index = splice(l.index, rd, sel)
                                end
                            end
                            for ii, r in ipairs(st4.rhs) do
                                st4.rhs[ii] = splice(r, rd, sel)
                            end
                        elseif k2 == Kind.FunctionCallStatement then
                            st4.base = splice(st4.base, rd, sel)
                            for ii, a in ipairs(st4.args or {}) do
                                st4.args[ii] = splice(a, rd, sel)
                            end
                        elseif k2 == Kind.ReturnStatement then
                            for ii, a in ipairs(st4.args or {}) do
                                st4.args[ii] = splice(a, rd, sel)
                            end
                        elseif k2 == Kind.LocalVariableDeclaration then
                            for ii, x in ipairs(st4.expressions or {}) do
                                st4.expressions[ii] = splice(x, rd, sel)
                            end
                        elseif k2 == Kind.IfStatement then
                            st4.condition = splice(st4.condition, rd, sel)
                            for _, ei in ipairs(st4.elseifs or {}) do
                                ei.condition = splice(ei.condition, rd, sel)
                            end
                        elseif k2 == Kind.WhileStatement or k2 == Kind.RepeatStatement then
                            st4.condition = splice(st4.condition, rd, sel)
                        elseif k2 == Kind.ForStatement then
                            st4.initialValue = splice(st4.initialValue, rd, sel)
                            st4.finalValue = splice(st4.finalValue, rd, sel)
                            if st4.incrementBy then
                                st4.incrementBy = splice(st4.incrementBy, rd, sel)
                            end
                        elseif k2 == Kind.ForInStatement then
                            for ii, x in ipairs(st4.expressions or {}) do
                                st4.expressions[ii] = splice(x, rd, sel)
                            end
                        end
                        -- recurse into nested bodies (reads there were
                        -- collected too)
                        local bodies2 = {}
                        if k2 == Kind.IfStatement then
                            for _, ei in ipairs(st4.elseifs or {}) do
                                bodies2[#bodies2 + 1] = ei.body
                            end
                            if st4.elsebody then bodies2[#bodies2 + 1] = st4.elsebody end
                            bodies2[#bodies2 + 1] = st4.body
                        elseif k2 == Kind.WhileStatement or k2 == Kind.RepeatStatement
                            or k2 == Kind.DoStatement or k2 == Kind.ForStatement
                            or k2 == Kind.ForInStatement then
                            bodies2[#bodies2 + 1] = st4.body
                        end
                        for _, b in ipairs(bodies2) do
                            if type(b) == "table" and b.statements then
                                for _, s2 in ipairs(b.statements) do
                                    spliceSt(s2, rd, sel)
                                end
                            end
                        end
                        return st4
                    end
                    for _, rd in ipairs(found.reads) do
                        local rNode = rd.node
                        local args2 = {}
                        for ai, a in ipairs(callNode.args or {}) do
                            args2[ai] = cloneExpr(a)
                        end
                        local call2 = { kind = Kind.FunctionCallExpression,
                            base = cloneExpr(callNode.base), args = args2 }
                        local repl
                        if (rNode.index.value or 0) == 1 then
                            -- the first value: the bare call reproduces the
                            -- original semantics in every argument position
                            -- (final: full expansion; non-final: truncation)
                            repl = call2
                        else
                            repl = { kind = Kind.FunctionCallExpression,
                                base = Ast.GlobalVariableExpression("select"),
                                args = { { kind = Kind.NumberExpression,
                                    value = rNode.index.value }, call2 } }
                        end
                        for j = i + 1, #stats do
                            spliceSt(stats[j], rNode, repl)
                        end
                    end
                    table.remove(stats, i)
                    changed = true
                    -- do not advance: the next def shifted into this position
                    advanced = true
                    goto continuePk
                end
            end
        end
        ::continuePk::
        if not advanced then i = i + 1 end
    end
    return changed
end

-- visit every call expression in a statement subtree (nested bodies included,
-- closure literals skipped) - used by the move-hazard check to distinguish
-- pure intervening calls from impure ones
local function scanCallsIn(st, fn)
    if type(st) ~= "table" then return end
    local function walkExpr(e)
        if type(e) ~= "table" or not e.kind then return end
        if e.kind == Kind.FunctionLiteralExpression then return end
        if e.kind == Kind.FunctionCallExpression
            or e.kind == Kind.PassSelfFunctionCallExpression then
            fn(e)
        end
        for _, f in ipairs({ "lhs", "rhs", "base", "index", "condition",
            "value", "expression", "true_value", "false_value" }) do
            local c = e[f]
            if type(c) == "table" and c.kind then walkExpr(c) end
        end
        if e.args then for _, a in ipairs(e.args) do walkExpr(a) end end
        if e.expressions then
            for _, x in ipairs(e.expressions) do walkExpr(x) end
        end
        if e.entries then
            for _, en in ipairs(e.entries) do
                if en.key then walkExpr(en.key) end
                walkExpr(en.value)
            end
        end
    end
    local k = st.kind
    if isCompoundKind(k) then
        for _, l in ipairs(st.lhs) do
            if isKind(l, Kind.AssignmentIndexing) then
                walkExpr(l.base)
                walkExpr(l.index)
            end
        end
        for _, r in ipairs(st.rhs) do walkExpr(r) end
    elseif k == Kind.FunctionCallStatement then
        walkExpr(st.base)
        for _, a in ipairs(st.args or {}) do walkExpr(a) end
    elseif k == Kind.ReturnStatement then
        for _, a in ipairs(st.args or {}) do walkExpr(a) end
    elseif k == Kind.LocalVariableDeclaration then
        for _, x in ipairs(st.expressions or {}) do walkExpr(x) end
    elseif k == Kind.IfStatement then
        walkExpr(st.condition)
        for _, ei in ipairs(st.elseifs or {}) do walkExpr(ei.condition) end
    elseif k == Kind.WhileStatement or k == Kind.RepeatStatement then
        walkExpr(st.condition)
    elseif k == Kind.ForStatement then
        walkExpr(st.initialValue)
        walkExpr(st.finalValue)
        if st.incrementBy then walkExpr(st.incrementBy) end
    elseif k == Kind.ForInStatement then
        for _, x in ipairs(st.expressions or {}) do walkExpr(x) end
    end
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
            for _, s2 in ipairs(b.statements) do scanCallsIn(s2, fn) end
        end
    end
end

-- does the expression subtree contain any call? (closure-captured state makes
-- call-containing moves sensitive to ANY intervening assignment)
local function hasCallExpr(e)
    if type(e) ~= "table" or not e.kind then return false end
    local k = e.kind
    if k == Kind.FunctionCallExpression or k == Kind.PassSelfFunctionCallExpression then
        return true
    end
    if k == Kind.FunctionLiteralExpression then return false end
    for _, f in ipairs(CHILD_EXPR_FIELDS) do
        local c = e[f]
        if type(c) == "table" and c.kind and hasCallExpr(c) then return true end
    end
    if e.args then
        for _, a in ipairs(e.args) do
            if hasCallExpr(a) then return true end
        end
    end
    if e.expressions then
        for _, x in ipairs(e.expressions) do
            if hasCallExpr(x) then return true end
        end
    end
    if e.entries then
        for _, en in ipairs(e.entries) do
            if en.key and hasCallExpr(en.key) then return true end
            if hasCallExpr(en.value) then return true end
        end
    end
    return false
end

local function passValueProp(stats, ctx, frames)
    if os.getenv("DEOB_NO_VP") then return false end
    local changed = false
    local env = {}       -- sym -> { expr, deps, cls, defSt, defIdx, tpos, decl }
    local pending = {}   -- sym -> { sym, st, idx, tpos, decl } (dead-check window)
    local flagged = {}   -- statement table -> true (remove whole statement)
    local prunes = {}    -- statement table -> { [tpos] = true } (shed targets)

    local function symValid(s2)
        return type(s2) == "table" and s2.kind == "LocalSymbol"
    end

    -- close a pending dead-check window. The scan reads-first per statement so
    -- `x = x + 1` keeps the previous def alive, and stops at the first redef.
    local function closePending(sym, uptoIdx)
        local p = pending[sym]
        if not p then return end
        pending[sym] = nil
        local live = false
        if p.decl then
            -- a DECLARATION owns the name for the whole rest of the scope: it
            -- must survive if the symbol is referenced AT ALL after it (read
            -- or written, at any nesting depth). Pruning a name whose later
            -- def remains would silently turn that def into a global write.
            for j = p.idx + 1, #stats do
                local r2 = {}
                collectStatReads(stats[j], r2)
                if (r2[sym] or 0) > 0 then live = true break end
                local a2 = {}
                collectLinearAssigns(stats[j], a2, true)
                if a2[sym] then live = true break end
            end
        else
            for j = p.idx + 1, uptoIdx do
                local r2 = {}
                collectStatReads(stats[j], r2)
                if (r2[sym] or 0) > 0 then live = true break end
                -- only a TOP-LEVEL linear def closes the window: assignments
                -- nested in loop bodies / branches / closures may run after
                -- reads further down this list, which observe this def's value
                local a2 = {}
                collectLinearAssigns(stats[j], a2, true)
                if a2[sym] then break end
            end
        end
        if not live and (ctx.closureReads[sym]
            or (ctx.externalReads and ctx.externalReads[sym])) then
            live = true
        end
        if not live and framesTouch(frames, sym) then live = true end
        if not live then
            -- loop wrap conditions re-evaluate AFTER the body, so they read
            -- the body's LAST def of sym - not the first one (seqTouch's
            -- dominance stops at the first def and skips the cond check).
            -- If OUR def is that last top-level def, the condition reads it.
            local f = frames
            while f and not live do
                if f.wrap and f.cond then
                    local condRd = {}
                    collectReads(f.cond, condRd)
                    if (condRd[sym] or 0) > 0 then
                        -- the condition re-evaluates after EVERY iteration and
                        -- reads the last EXECUTED def of sym - which may be a
                        -- nested (branch) def, not the last top-level one. Any
                        -- def of sym in the wrap body may therefore feed the
                        -- condition: stay conservative and keep ours.
                        local a3 = {}
                        for _, bs in ipairs(f.wrap.body and f.wrap.body.statements or {}) do
                            collectAssignsIn(bs, a3)
                        end
                        if a3[sym] then live = true end
                    end
                end
                f = f.next
            end
        end
        if live then return end
        changed = true
        prunes[p.st] = prunes[p.st] or {}
        prunes[p.st][p.tpos] = true
    end

    -- sym redefined at statement i: close its window, drop its value
    local function killDef(sym, i)
        if symValid(sym) and pending[sym] then closePending(sym, i) end
        env[sym] = nil
    end

    local function killDeps(sym)
        for s3, e3 in pairs(env) do
            if e3.deps[sym] then env[s3] = nil end
        end
    end

    -- volatile-content entries die when arbitrary code runs (a call may mutate
    -- the table/global the entry's expression reads)
    local function killVolatile()
        for s3, e3 in pairs(env) do
            if hasVolatileRead(e3.expr) then env[s3] = nil end
        end
    end

    -- substitute the current environment into one statement's top-level
    -- expressions. Move-class entries transfer their node 1:1 (the def is
    -- flagged and the entry consumed); clone-class entries clone per site.
    -- Move eligibility for THIS use site is decided BEFORE any substitution:
    -- a refused move must leave the read untouched (the node would otherwise
    -- be shared between the def's RHS and the read site, evaluating twice).
    local function substStatement(st, useIdx)
        if next(env) == nil then return end
        local k = st.kind
        local moved = nil
        for s3, e3 in pairs(env) do
            if e3.cls == "move" then
                local okMove = true
                for j = e3.defIdx + 1, useIdx - 1 do
                    local h = {}
                    collectHazardsIn(stats[j], h)
                    if h.indexWrite or h.globalWrite then
                        okMove = false
                        break
                    end
                    if h.call then
                        -- intervening calls only matter when the moved
                        -- expression reads mutable state, or when an impure
                        -- call would reorder against the moved call
                        if hasVolatileRead(e3.expr) then
                            okMove = false
                            break
                        end
                        local impure = false
                        scanCallsIn(stats[j], function(cn)
                            if not isPureCall(cn, ctx.pureFns) then
                                impure = true
                            end
                        end)
                        if impure then
                            okMove = false
                            break
                        end
                    end
                    -- a moved expression that CALLS anything may read state
                    -- through captured upvalues (invisible at the call node):
                    -- ANY assignment between the def and the use site can
                    -- change what the callee observes - refuse such moves
                    -- across assignments entirely
                    if not okMove then break end
                    if hasCallExpr(e3.expr) then
                        local a4 = {}
                        collectAssignsIn(stats[j], a4)
                        if next(a4) ~= nil then
                            okMove = false
                            break
                        end
                    end
                end
                if okMove and e3.decl and #(e3.defSt.symbols or {}) > 1 then
                    okMove = false
                end
                if okMove and not e3.decl and #(e3.defSt.lhs or {}) > 1 then
                    okMove = false
                end
                e3.okMove = okMove
            end
        end
        for s3, e3 in pairs(env) do
            local isMove = e3.cls == "move"
            if isMove and not e3.okMove then
                -- refused: leave this statement's reads of the sym untouched
                -- and consume the entry (its single read keeps the def alive)
                env[s3] = nil
            else
                local hit = false
                local function mk()
                    hit = true
                    if isMove then return e3.expr end
                    return cloneExpr(e3.expr)
                end
            if isCompoundKind(k) then
                for _, l in ipairs(st.lhs) do
                    if isKind(l, Kind.AssignmentIndexing) then
                        l.base = substExprNode(l.base, s3, mk)
                        l.index = substExprNode(l.index, s3, mk)
                    end
                end
                for i, r in ipairs(st.rhs) do st.rhs[i] = substExprNode(r, s3, mk) end
            elseif k == Kind.FunctionCallStatement then
                st.base = substExprNode(st.base, s3, mk)
                for i2, a in ipairs(st.args or {}) do
                    st.args[i2] = substExprNode(a, s3, mk)
                end
            elseif k == Kind.ReturnStatement then
                for i2, a in ipairs(st.args or {}) do
                    st.args[i2] = substExprNode(a, s3, mk)
                end
            elseif k == Kind.LocalVariableDeclaration then
                for i2, x in ipairs(st.expressions or {}) do
                    st.expressions[i2] = substExprNode(x, s3, mk)
                end
            elseif k == Kind.IfStatement then
                st.condition = substExprNode(st.condition, s3, mk)
                for _, ei in ipairs(st.elseifs or {}) do
                    ei.condition = substExprNode(ei.condition, s3, mk)
                end
            elseif k == Kind.ForStatement then
                st.initialValue = substExprNode(st.initialValue, s3, mk)
                st.finalValue = substExprNode(st.finalValue, s3, mk)
                if st.incrementBy then
                    st.incrementBy = substExprNode(st.incrementBy, s3, mk)
                end
            elseif k == Kind.ForInStatement then
                for i2, x in ipairs(st.expressions or {}) do
                    st.expressions[i2] = substExprNode(x, s3, mk)
                end
            end
            -- a move entry is only consumed when THIS statement actually
            -- substituted its single read (mk() fired); flagging the def
            -- without the substitution would leave a dangling reference
            if isMove and hit then moved = moved or {} moved[s3] = e3 end
            end
        end
        -- consume move entries (each has exactly one read: this statement)
        if moved then
            for s3, e3 in pairs(moved) do
                flagged[e3.defSt] = true
                changed = true
                env[s3] = nil
            end
        end
    end

    -- record a def (assignment target or local declaration name); decides the
    -- propagation class from the substituted RHS and the window read counts
    local function recordDef(sym, rhs, st, idx, tpos, isDecl)
        if not symValid(sym) then return end
        pending[sym] = { sym = sym, st = st, idx = idx, tpos = tpos, decl = isDecl }
        env[sym] = nil
        if rhs == nil then return end
        if isKind(rhs, Kind.VarargExpression) then return end
        if isKind(rhs, Kind.FunctionLiteralExpression) then return end
        if ctx.closureReads[sym] or (ctx.externalReads and ctx.externalReads[sym]) then
            return
        end
        -- window: reads of sym until its next def (recursive assigns close);
        -- reads counted BEFORE the closing assign so `x = x + 1` counts
        local topReads, allReads = 0, 0
        for j = idx + 1, #stats do
            local r2 = {}
            collectStatReads(stats[j], r2, true)
            topReads = topReads + (r2[sym] or 0)
            local r3 = {}
            collectStatReads(stats[j], r3)
            allReads = allReads + (r3[sym] or 0)
            -- only a top-level linear def closes the window (see closePending)
            local a2 = {}
            collectLinearAssigns(stats[j], a2, true)
            if a2[sym] then break end
        end
        -- single-target defs only for the move class (the def statement must
        -- be droppable as a whole)
        local singleDef = true
        if isDecl then
            singleDef = #(st.symbols or {}) == 1
        else
            singleDef = #(st.lhs or {}) == 1 and #(st.rhs or {}) == 1
        end

        if isKind(rhs, Kind.TableConstructorExpression) then
            -- allocation must stay 1:1 (reads must observe the SAME table)
            cls = (singleDef and topReads == 1 and allReads == 1) and "move" or nil
        elseif pure and not volatile then
            cls = "clone"
        else
            -- volatile reads (t[k], globals) and calls: movable 1:1 only
            cls = (singleDef and topReads == 1 and allReads == 1) and "move" or nil
        end
        if cls == nil then return end
        if os.getenv("DEOB_NO_MOVE") and cls == "move" then return end
        if cls == "move" and framesTouch(frames, sym) then return end
        -- eager substitution of the current environment into the RHS (mutates
        -- the original node for move-class, a clone for clone-class)
        local node = rhs
        if cls == "clone" then node = cloneExpr(rhs) end
        for s3, e3 in pairs(env) do
            local function mk() return cloneExpr(e3.expr) end
            node = substExprNode(node, s3, mk)
        end
        local deps = {}
        collectReads(node, deps)
        if deps[sym] then return end -- self-referential (x = x + 1): no entry
        env[sym] = { expr = node, deps = deps, cls = cls,
            defSt = st, defIdx = idx, tpos = tpos, decl = isDecl }
    end

    local i = 1
    while i <= #stats do
        local st = stats[i]
        local k = st.kind
        if isCompoundKind(k) then
            substStatement(st, i)
            local targets, tpos = {}, {}
            for lp, l in ipairs(st.lhs) do
                if isKind(l, Kind.AssignmentVariable) and symValid(l.symbol) then
                    targets[#targets + 1] = l.symbol
                    tpos[#targets] = lp
                end
            end
            for _, s2 in ipairs(targets) do killDef(s2, i) end
            local seen, dup = {}, false
            for _, s2 in ipairs(targets) do
                if seen[s2] then dup = true end
                seen[s2] = true
            end
            if not dup and #targets == #st.rhs and #targets >= 1 then
                for tp = 1, #targets do
                    recordDef(targets[tp], st.rhs[tp], st, i, tpos[tp], false)
                end
            end
            for _, s2 in ipairs(targets) do killDeps(s2) end
            -- index writes invalidate volatile entries reading the written base
            for _, l in ipairs(st.lhs) do
                if isKind(l, Kind.AssignmentIndexing) and isVar(l.base) then
                    killVolatile()
                    break
                end
            end
            i = i + 1
        elseif k == Kind.LocalVariableDeclaration then
            substStatement(st, i)
            local nsym, nexp = #st.symbols, #(st.expressions or {})
            for sp = 1, nsym do
                killDef(st.symbols[sp], i)
            end
            for sp = 1, nsym do
                local s2 = st.symbols[sp]
                if nexp == 0 then
                    pending[s2] = { sym = s2, st = st, idx = i, tpos = sp, decl = true }
                elseif nexp >= sp then
                    recordDef(s2, st.expressions[sp], st, i, sp, true)
                else
                    -- multi-value initializer (`local a, b = f()`): the trailing
                    -- names take extra returns - no value tracking
                    pending[s2] = { sym = s2, st = st, idx = i, tpos = sp, decl = true }
                end
            end
            for sp = 1, nsym do killDeps(st.symbols[sp]) end
            i = i + 1
        elseif k == Kind.LocalFunctionDeclaration then
            killDef(st.symbol, i)
            local a2 = {}
            collectAssignsIn(st, a2)
            for s3 in pairs(a2) do killDeps(s3) end
            killVolatile()
            i = i + 1
        elseif k == Kind.FunctionCallStatement then
            substStatement(st, i)
            local callNode = Ast.FunctionCallExpression(st.base, st.args or {})
            local inert = isClosureInertCall(callNode, ctx.pureFns)
                or isPureCall(callNode, ctx.pureFns)
            if not inert then killVolatile() end
            i = i + 1
        elseif k == Kind.ReturnStatement or k == Kind.BreakStatement then
            if k == Kind.ReturnStatement then substStatement(st, i) end
            i = i + 1
        elseif k == Kind.IfStatement then
            substStatement(st, i)
            local a2 = {}
            collectAssignsIn(st, a2)
            -- walk branches inline: straight-line propagation crosses one-level
            -- conditionals; each branch gets a snapshot of the current env
            -- (clone entries only - moves never cross into a branch) and its
            -- own dead-check windows against the sibling continuation
            local branches = {}
            if st.body and st.body.statements then
                branches[#branches + 1] = st.body.statements
            end
            for _, ei in ipairs(st.elseifs or {}) do
                if ei.body and ei.body.statements then
                    branches[#branches + 1] = ei.body.statements
                end
            end
            if st.elsebody and st.elsebody.statements then
                branches[#branches + 1] = st.elsebody.statements
            end
            for _, bstats in ipairs(branches) do
                local snap = {}
                for s3, e3 in pairs(env) do
                    if e3.cls ~= "move" then snap[s3] = e3 end
                end
                -- swap in the snapshot for the branch walk
                local saved = env
                env = snap
                local ch = passValueProp(bstats, ctx,
                    branchFrames(st, i, stats, frames))
                env = saved
                if ch then changed = true end
            end
            -- continuation: entries whose sym or a dep is assigned anywhere in
            -- the if die; pending windows of those syms close here (the scan
            -- includes the whole if statement, post-branch-walk)
            for s3 in pairs(a2) do
                if pending[s3] then closePending(s3, i) end
            end
            for s3, e3 in pairs(env) do
                local dead = a2[s3]
                if not dead then
                    for d3 in pairs(e3.deps) do
                        if a2[d3] then dead = true break end
                    end
                end
                if dead then env[s3] = nil end
            end
            i = i + 1
        elseif k == Kind.DoStatement then
            substStatement(st, i)
            local a2 = {}
            collectAssignsIn(st, a2)
            for s3 in pairs(a2) do
                if pending[s3] then closePending(s3, i) end
                killDeps(s3)
                env[s3] = nil
            end
            i = i + 1
        elseif k == Kind.WhileStatement or k == Kind.RepeatStatement then
            -- condition re-evaluates after the body: substitute per-entry only
            -- when neither the entry sym nor a dep is assigned in the loop,
            -- and only clone-class entries (a moved node would re-execute)
            local a2 = {}
            collectAssignsIn(st, a2)
            local cond = st.condition
            for s3, e3 in pairs(env) do
                if e3.cls == "clone" then
                    local ok = not a2[s3]
                    if ok then
                        for d3 in pairs(e3.deps) do
                            if a2[d3] then ok = false break end
                        end
                    end
                    if ok then
                        cond = substExprNode(cond, s3, function()
                            return cloneExpr(e3.expr)
                        end)
                    end
                end
            end
            st.condition = cond
            for s3 in pairs(a2) do
                if pending[s3] then closePending(s3, i) end
                killDeps(s3)
                env[s3] = nil
            end
            killVolatile()
            i = i + 1
        elseif k == Kind.ForStatement or k == Kind.ForInStatement then
            -- headers evaluate once at loop entry: substitute freely
            substStatement(st, i)
            local a2 = {}
            collectAssignsIn(st, a2)
            for s3 in pairs(a2) do
                if pending[s3] then closePending(s3, i) end
                killDeps(s3)
                env[s3] = nil
            end
            i = i + 1
        else
            i = i + 1
        end
    end

    -- close remaining windows at the end of the list
    for s3 in pairs(pending) do
        closePending(s3, #stats)
    end

    -- apply target prunes (only pure RHS may be shed) and drop dead statements
    for st2, tmap in pairs(prunes) do
        local any = false
        for _ in pairs(tmap) do any = true end
        if any and not flagged[st2] then
            if isKind(st2, Kind.LocalVariableDeclaration) then
                local nexp = #(st2.expressions or {})
                local keptS, keptE = {}, {}
                for sp = 1, #(st2.symbols or {}) do
                    if not tmap[sp] then
                        keptS[#keptS + 1] = st2.symbols[sp]
                        if nexp >= sp then
                            keptE[#keptE + 1] = st2.expressions[sp]
                        end
                    elseif nexp >= sp and not isPureExpr(st2.expressions[sp]) then
                        -- impure initializer must still run: keep the target
                        keptS[#keptS + 1] = st2.symbols[sp]
                        keptE[#keptE + 1] = st2.expressions[sp]
                        tmap[sp] = nil
                    end
                end
                if #keptS == 0 then
                    flagged[st2] = true
                else
                    st2.symbols = keptS
                    st2.expressions = keptE
                end
            elseif isKind(st2, Kind.AssignmentStatement)
                and #st2.lhs == #st2.rhs then
                local keptL, keptR = {}, {}
                for sp = 1, #st2.lhs do
                    if not tmap[sp] then
                        keptL[#keptL + 1] = st2.lhs[sp]
                        keptR[#keptR + 1] = st2.rhs[sp]
                    elseif not isPureExpr(st2.rhs[sp]) then
                        keptL[#keptL + 1] = st2.lhs[sp]
                        keptR[#keptR + 1] = st2.rhs[sp]
                        tmap[sp] = nil
                    end
                end
                if #keptL == 0 then
                    flagged[st2] = true
                else
                    st2.lhs = keptL
                    st2.rhs = keptR
                end
            end
        end
    end
    local out, n = {}, 0
    for j = 1, #stats do
        if not flagged[stats[j]] then
            n = n + 1
            out[n] = stats[j]
        end
    end
    if n ~= #stats then
        for j = 1, n do stats[j] = out[j] end
        for j = #stats, n + 1, -1 do stats[j] = nil end
        changed = true
    end
    return changed
end
-- remove IfStatements whose every branch body is empty AND whose conditions
-- are pure (no side effects to preserve)
local function ifIsEmpty(b)
    if not b then return true end
    local sts = b.statements or {}
    for _, s2 in ipairs(sts) do
        local k = s2.kind
        if k ~= Kind.DoStatement or #(s2.body and s2.body.statements or {}) > 0 then
            return false
        end
    end
    return true
end

local function passEmptyIf(stats)
    local changed = false
    for i = #stats, 1, -1 do
        local st = stats[i]
        if isKind(st, Kind.IfStatement) then
            local allEmpty = ifIsEmpty(st.body)
            for _, ei in ipairs(st.elseifs or {}) do
                if not ifIsEmpty(ei.body) then allEmpty = false end
            end
            if st.elsebody and not ifIsEmpty(st.elsebody) then allEmpty = false end
            if allEmpty then
                local conds = { st.condition }
                for _, ei in ipairs(st.elseifs or {}) do
                    conds[#conds + 1] = ei.condition
                end
                local pure = true
                for _, c in ipairs(conds) do
                    if not isPureExpr(c) then pure = false end
                end
                if pure then
                    table.remove(stats, i)
                    changed = true
                end
            end
        end
    end
    return changed
end

-- repeat-condition temps: the machine evaluates the until-condition into a
-- register at the END of the body (X = <cond>; ... until X). When the LAST
-- body statement is the only def of X, its rhs is pure, and X is read only
-- by the until condition, substitute and drop.
local function passRepeatCond(stats, ctx)
    local changed = false
    for i = 1, #stats do
        local st = stats[i]
        if isKind(st, Kind.RepeatStatement) and st.body and st.body.statements then
            local body = st.body.statements
            local last = body[#body]
            if last and isKind(last, Kind.AssignmentStatement) and #last.lhs == 1
                and #last.rhs == 1 and isKind(last.lhs[1], Kind.AssignmentVariable)
                and isPureExpr(last.rhs[1]) then
                local sym = last.lhs[1].symbol
                -- single def in the body
                local defCount = 0
                for _, bs in ipairs(body) do
                    local a2 = {}
                    collectAssignsIn(bs, a2)
                    if a2[sym] then defCount = defCount + 1 end
                end
                local condRd = {}
                collectReads(st.condition, condRd)
                -- the rhs must not read sym itself: a self-updating last def
                -- (n = n + 7) is an accumulator, not a condition materialization
                local rhsReads = {}
                collectReads(last.rhs[1], rhsReads)
                if defCount == 1 and (condRd[sym] or 0) > 0
                    and not rhsReads[sym] then
                    -- X must be unread in the body before the last def, unread
                    -- after the loop, and not captured
                    local bodyReads = false
                    for bi = 1, #body - 1 do
                        local r2 = {}
                        collectStatReads(body[bi], r2)
                        if (r2[sym] or 0) > 0 then bodyReads = true end
                    end
                    local ok = not bodyReads
                        and not ctx.closureReads[sym]
                        and not (ctx.externalReads and ctx.externalReads[sym])
                    if ok then
                        -- replaceSymIn on the repeat STATEMENT handles the
                        -- condition (passing the bare condition expression
                        -- would silently match no branch and leave the read)
                        replaceSymIn(st, sym, last.rhs[1])
                        table.remove(body, #body)
                        changed = true
                    end
                end
            end
        end
    end
    return changed
end

-- copy-forward: X = E; Y = X  =>  Y = E, with X's remaining copy-value reads
-- rewritten to Y. The machine splits updates across register copies
-- (a = g2 + 7; g2 = a; until a >= 30  ->  g2 = g2 + 7; until g2 >= 30).
-- Reads of X after the copy observe the copied value until X's next def;
-- each such read is replaced with Y only when Y is not redefined in between.
local function passCopyForward(stats, ctx, frames)
    local changed = false
    local i = 1
    while i + 1 <= #stats do
        local s1, s2 = stats[i], stats[i + 1]
        local function single(st)
            return isKind(st, Kind.AssignmentStatement) and #st.lhs == 1
                and #st.rhs == 1 and isKind(st.lhs[1], Kind.AssignmentVariable)
        end
        if single(s1) and single(s2) and isVar(s2.rhs[1])
            and s1.lhs[1].symbol == s2.rhs[1].symbol
            and s1.lhs[1].symbol ~= s2.lhs[1].symbol then
            local X = s1.lhs[1].symbol
            local Y = s2.lhs[1].symbol
            local E = s1.rhs[1]
            local eReads = {}
            collectReads(E, eReads)
            local wrapIsSelf = frames and frames.wrap and frames.wrap.body
                and frames.wrap.body.statements == stats
                and frames.wrap.kind == Kind.RepeatStatement
            if not eReads[X] and not ctx.closureReads[X]
                and not (ctx.externalReads and ctx.externalReads[X]) then
                -- collect X's copy-value reads:
                --  (a) statements after s2 up to X's next linear def (that
                --      def's own rhs reads still observe the copy value)
                --  (b) the wrap condition when this list is a repeat body
                local reads = {}
                local ok = true
                local j = i + 2
                while j <= #stats do
                    local sj = stats[j]
                    local lin = {}
                    collectLinearAssigns(sj, lin, true)
                    local r2 = {}
                    collectStatReads(sj, r2)
                    if (r2[X] or 0) > 0 then
                        reads[#reads + 1] = { st = sj }
                    end
                    if lin[X] then break end
                    -- Y redefined before a later read invalidates those reads
                    if lin[Y] then ok = false break end
                    j = j + 1
                end
                local wrapReads = {}
                if ok and wrapIsSelf then
                    local cr = {}
                    collectReads(frames.wrap.cond, cr)
                    if (cr[X] or 0) > 0 then
                        wrapReads[#wrapReads + 1] = true
                    end
                end
                if ok and #reads > 0 or (ok and wrapIsSelf and #wrapReads > 0) then
                    -- verify no Y defs inside any read statement alongside the
                    -- read (the read would observe the NEW Y)
                    for _, rit in ipairs(reads) do
                        local a2 = {}
                        collectAssignsIn(rit.st, a2)
                        if a2[Y] and (function()
                            local r3 = {}
                            collectStatReads(rit.st, r3)
                            return (r3[X] or 0) > 0
                        end)() then
                            -- a def of Y and a read of X in the same statement:
                            -- only safe when the read is in the rhs and the def
                            -- is the target (rhs evaluates first) - keep simple:
                            -- refuse unless the statement IS the next X def
                            local lin2 = {}
                            collectLinearAssigns(rit.st, lin2, true)
                            if not lin2[X] then ok = false end
                        end
                    end
                end
                if ok and (#reads > 0 or #wrapReads > 0) then
                    -- the copy statement becomes the real def
                    s2.rhs[1] = E
                    for _, rit in ipairs(reads) do
                        replaceSymIn(rit.st, X, Ast.VariableExpression(Y))
                    end
                    if #wrapReads > 0 then
                        replaceSymIn(frames.wrap.cond, X, Ast.VariableExpression(Y))
                    end
                    table.remove(stats, i)
                    changed = true
                    goto continueF
                end
            end
        end
        i = i + 1
        ::continueF::
    end
    return changed
end

----------------------------------------------------------------- P1b: while-true guard unwrap

-- The CFF emitter renders a short-circuit loop condition as a flattened guard:
--   X = C0 ; while true do if X then <... X = C2 ... if X then A else B;break> end end
-- The pre-loop C0 evaluation is carried in X and (wrongly) never re-checked on
-- later iterations, and the "condition false" exit path loops forever. The
-- original program is `while C0 and C2 do A end; B'` - restore it:
--   while C0 do <... if C2 then A else break> end ; B'
-- with B's non-break statements hoisted after the loop (they run exactly once
-- on the short-circuit exit, which is what the break already did).
-- Shape guards: literal-true condition, body == one guard if (no elseif/else),
-- guard condition reads X, X defined immediately before the loop with a pure
-- RHS and re-defined inside the guard body, X never captured by a closure in
-- this list, and the inner C2-if's else ends in break.
local function passWhileTrueGuard(stats)
    local changed = false
    local removeSt, insertAfter = {}, {}
    for si = 1, #stats do
        local W = stats[si]
        if isKind(W, Kind.WhileStatement) and isKind(W.condition, Kind.BooleanExpression)
            and W.condition.value == true and W.body and W.body.statements
            and #W.body.statements == 1 then
            local guard = W.body.statements[1]
            if isKind(guard, Kind.IfStatement) and not guard.elsebody
                and #(guard.elseifs or {}) == 0 and isVar(guard.condition)
                and type(guard.condition.symbol) == "table"
                and guard.condition.symbol.kind == "LocalSymbol" then
                local X = guard.condition.symbol
                -- find X's pure def, walking back over pure single-var copy
                -- statements (the machine spills the guard value into a
                -- scratch slot right before the loop: `X = C0 ; t = X ; while`)
                local defRhs = nil
                for j = si - 1, math.max(1, si - 4), -1 do
                    local pj = stats[j]
                    if isKind(pj, Kind.AssignmentStatement) and #pj.lhs == 1
                        and #pj.rhs == 1 and isKind(pj.lhs[1], Kind.AssignmentVariable)
                        and pj.lhs[1].symbol == X and isPureExpr(pj.rhs[1]) then
                        defRhs = pj.rhs[1]
                        break
                    elseif isKind(pj, Kind.AssignmentStatement) and #pj.lhs == 1
                        and #pj.rhs == 1 and isKind(pj.lhs[1], Kind.AssignmentVariable)
                        and isKind(pj.rhs[1], Kind.VariableExpression)
                        and pj.lhs[1].symbol ~= X then
                        -- a copy of another guard-adjacent value: keep walking
                    elseif isKind(pj, Kind.LocalVariableDeclaration)
                        and #pj.symbols == 1 and #(pj.expressions or {}) == 1
                        and pj.symbols[1] == X and isPureExpr(pj.expressions[1]) then
                        defRhs = pj.expressions[1]
                        break
                    else
                        break
                    end
                end
                if defRhs then
                    -- X must be re-defined inside the guard body (the C2 leg)
                    local a2 = {}
                    for _, bs in ipairs(guard.body and guard.body.statements or {}) do
                        collectAssignsIn(bs, a2)
                    end
                    -- C0 must read at least one symbol the loop re-defines:
                    -- the repair makes C0 the per-iteration condition, which is
                    -- only meaningful when the body can change it (when the
                    -- emitter folded C0 into loop-invariant terms, e.g.
                    -- `v54 = v51 - 1 >= 1`, the honest condition is lost and
                    -- the repair would build a loop that never exits)
                    local c0Deps = {}
                    collectReads(defRhs, c0Deps)
                    local c0Mutable = false
                    for d3 in pairs(c0Deps) do
                        if a2[d3] then c0Mutable = true break end
                    end
                    -- X must not be captured by any closure in this list (the
                    -- repair changes X's pre-loop value for decl defs)
                    local cr = {}
                    for _, st4 in ipairs(stats) do collectClosureReads(st4, cr) end
                    -- the C2-if: LAST statement of the guard body, no elseifs,
                    -- else-branch ending in break
                    local gstats = guard.body and guard.body.statements or {}
                    local inner = gstats[#gstats]
                    local innerOk = isKind(inner, Kind.IfStatement)
                        and #(inner.elseifs or {}) == 0
                        and inner.elsebody and inner.elsebody.statements
                        and #inner.elsebody.statements >= 1
                        and isKind(inner.elsebody.statements[#inner.elsebody.statements],
                            Kind.BreakStatement)
                    if a2[X] and c0Mutable and innerOk and not cr[X] then
                        local elseSts = inner.elsebody.statements
                        local hoist = {}
                        for hi = 1, #elseSts - 1 do
                            hoist[#hoist + 1] = elseSts[hi]
                        end
                        -- rebuild: while C0 do <guard body> ... else break ;
                        -- hoist after. The C0 def itself stays: spilling copies
                        -- between it and the loop may still read X (they die in
                        -- later passes once the guard no longer consumes X).
                        W.condition = cloneExpr(defRhs)
                        W.body.statements = gstats
                        inner.elsebody.statements = { elseSts[#elseSts] }
                        insertAfter[si] = hoist
                        changed = true
                    end
                end
            end
        end
    end
    if changed then
        local out, n = {}, 0
        for j = 1, #stats do
            local st4 = stats[j]
            if not removeSt[st4] then
                n = n + 1
                out[n] = st4
                if insertAfter[j] then
                    for _, h in ipairs(insertAfter[j]) do
                        n = n + 1
                        out[n] = h
                    end
                end
            end
        end
        for k4 = 1, n do stats[k4] = out[k4] end
        for k4 = #stats, n + 1, -1 do stats[k4] = nil end
    end
    return changed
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
                        -- CFF fallback form: the header value lives inside the
                        -- tonumber(...) wrapper itself
                        if found.initial.arg and not isVar(found.initial.arg) then
                            initE = found.initial.arg
                        end
                        if found.limit.arg and not isVar(found.limit.arg) then
                            limitE = found.limit.arg
                        end
                        if found.step.arg and not isVar(found.step.arg) then
                            stepE = found.step.arg
                        end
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


local __trace_n = 0
local function __tracePass(name, stats)
    if not os.getenv("DEOB_TRACE_PASSES") then return end
    __trace_n = __trace_n + 1
    local UpT3 = require("prometheus.unparser")
    local upT3 = UpT3:new({ LuaVersion = "Lua51", PrettyPrint = false })
    local parts = {}
    for ti = 1, (os.getenv("DEOB_TRACE_PASSES") == "2" and #stats or math.min(3, #stats)) do
        local okT3, sT3 = pcall(function() return upT3:unparseStatement(stats[ti], 0) end)
        local t3 = okT3 and sT3 or tostring(sT3)
        if #t3 > 30 then t3 = t3:sub(1, 30) .. "..." end
        parts[#parts + 1] = "[" .. ti .. "] " .. t3
    end
    io.stderr:write("[pass " .. __trace_n .. "] " .. name .. " n=" .. #stats
        .. " | " .. table.concat(parts, " ") .. "\n")
end

----------------------------------------------------------------- P2 classic (raw VM emitter path)


local function passInlineClassic(stats, ctx)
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
                and not (ctx.externalReads and ctx.externalReads[sym])
                and (function()
                    -- the single use must be LINEAR: a read inside a closure
                    -- body executes at call time and cannot be substituted
                    local linR = {}
                    collectStatReads(useSt, linR, true)
                    return (linR[sym] or 0) > 0
                end)() then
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
                            if os.getenv("DEOB_TRACE_PURE") then
                                local bsym = isVar(rhs) and rhs.symbol
                                    or (rhs.base and isVar(rhs.base) and rhs.base.symbol)
                                local a2p = ctx.pureFns and ctx.pureFns.a
                                local rs = bsym
                                for _ = 1, 8 do
                                    local nx = a2p and a2p[rs]
                                    if not nx then break end
                                    rs = nx
                                end
                                io.stderr:write("[pure] baseSym=" .. tostring(bsym and bsym.name)
                                    .. " resolved=" .. tostring(rs and rs.name)
                                    .. " pure=" .. tostring(rs and ctx.pureFns and ctx.pureFns.p[rs])
                                    .. " inP=" .. tostring(ctx.pureFns and ctx.pureFns.p[bsym])
                                    .. " inA=" .. tostring(a2p and a2p[bsym] ~= nil) .. "\n")
                            end
                        elseif k2 == Kind.FunctionCallStatement then
                            -- only the BASE position is problematic; argument
                            -- positions are plain value uses
                            local inBase = false
                            local function scanBase(e)
                                if type(e) ~= "table" then return end
                                if isVar(e) and e.symbol == sym then
                                    inBase = true
                                end
                                if type(e) == "table" then
                                    for _, f in ipairs({ "base", "index" }) do
                                        if e[f] then scanBase(e[f]) end
                                    end
                                end
                            end
                            scanBase(st.base)
                            if inBase then ok = false why = "call-base" end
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


----------------------------------------------------------------- P2: inline/dead (flow-aware)

-- Inline single-use defs and drop dead stores. Soundness is guarded by the
-- continuation-frame analysis: reads in sibling branches, loop wraps and the
-- enclosing continuation all count as live uses.


-- collect the statement objects that define each symbol across the
-- continuation frames (used by the deadstore liveness check)
frameCollectDefs = function(frames, out)
    local f = frames
    while f do
        if f.stats then
            for j = f.from or 1, #f.stats do
                local a2 = {}
                collectAssignsIn(f.stats[j], a2)
                for s2 in pairs(a2) do
                    out[s2] = out[s2] or {}
                    out[s2][f.stats[j]] = true
                end
            end
        end
        if f.wrap and f.wrap.body and f.wrap.body.statements then
            for _, bs in ipairs(f.wrap.body.statements) do
                local a2 = {}
                collectAssignsIn(bs, a2)
                for s2 in pairs(a2) do
                    out[s2] = out[s2] or {}
                    out[s2][bs] = true
                end
            end
        end
        f = f.next
    end
end


----------------------------------------------------------------- purity analysis

-- A local function is PURE when its body:
--   * assigns no upvalues (variables declared outside it)
--   * calls only pure local functions or read-only stdlib globals
-- Pure calls may be moved/removed/duplicated like plain expressions.
local PURE_GLOBALS = {
    string = true, table = true, math = true,
    tostring = true, tonumber = true, ipairs = true, pairs = true,
    select = true, type = true, unpack = true, next = true,
    rawget = true, rawequal = true, rawlen = true,
}

-- scope walk: binds[sym] = { scopeDepth = n, isParam = bool }
local function analyzePurity(stats)
    local fns = {}        -- sym -> fn literal (local function bindings)
    local scopeOf = {}    -- sym -> scope table
    local declaredIn = {} -- fnScope -> set of syms declared inside
    local callDeps = {}   -- sym -> set of callee syms
    local globalCalls = {}-- sym -> set of global names called
    local upvalWrites = {}-- sym -> true (writes something from outside)
    local upvalReads = {} -- fnSym -> { sym = true } upvalues the fn reads
    local localDefs = {}  -- fnSym -> calleeSym -> { rhs nodes } (defs inside
                          -- that function's body; rhs false = nil initializer)

    local scopes = {}
    -- isFn marks a function-body scope; fnOwner is the nearest enclosing
    -- function scope (self included). An upvalue write is a def whose host
    -- scope lives in a DIFFERENT function than the writing scope - writes
    -- from nested blocks (loop/if bodies) of the same function are local.
    local function newScope(parent, isFn)
        local sc = { parent = parent, syms = {},
            fnOwner = isFn and nil or (parent and parent.fnOwner or nil) }
        if isFn then sc.fnOwner = sc end
        scopes[#scopes + 1] = sc
        return sc
    end
    local function lookup(sc, sym)
        local cur = sc
        while cur do
            if cur.syms[sym] then return cur end
            cur = cur.parent
        end
        return nil
    end

    local walkStats -- forward (walkExpr recurses into literal bodies)
    -- ownSym: when e is a function literal directly assigned to a named
    -- local/def, ownSym is that symbol - the body's side effects (upvalue
    -- writes, indexed writes, impure calls) belong to THIS function, not to
    -- the enclosing one
    local function walkExpr(sc, e, ownerSym, ownSym)
        if type(e) ~= "table" then return end
        if e.kind == nil then
            for _, item in ipairs(e) do
                if type(item) == "table" then walkExpr(sc, item, ownerSym) end
            end
            return
        end
        local k = e.kind
        if k == Kind.FunctionLiteralExpression then
            local child = newScope(sc, true)
            for _, a in ipairs(e.args or {}) do
                if a.kind == Kind.VariableExpression and a.symbol then
                    child.syms[a.symbol] = true
                    scopeOf[a.symbol] = child
                end
            end
            walkStats(child, e.body and e.body.statements or {}, ownSym or ownerSym)
            return
        end
        if ownerSym and k == Kind.VariableExpression and e.symbol then
            -- an upvalue read observes mutable captured state: if that symbol
            -- is assigned anywhere in the analyzed tree, the read result may
            -- change between calls, so the function is not pure
            local host2 = lookup(sc, e.symbol)
            if host2 and host2.fnOwner ~= sc.fnOwner then
                local ur = upvalReads[ownerSym] or {}
                ur[e.symbol] = true
                upvalReads[ownerSym] = ur
            end
        end
        if ownerSym and (k == Kind.FunctionCallExpression
            or k == Kind.FunctionCallStatement) then
            local b = e.base
            if b and b.kind == Kind.VariableExpression and b.symbol then
                local host = lookup(sc, b.symbol)
                if host then
                    callDeps[ownerSym] = callDeps[ownerSym] or {}
                    callDeps[ownerSym][b.symbol] = true
                else
                    globalCalls[ownerSym] = globalCalls[ownerSym] or {}
                    globalCalls[ownerSym][tostring(b.symbol.name)] = true
                end
            elseif b and b.kind == Kind.GlobalVariableExpression then
                globalCalls[ownerSym] = globalCalls[ownerSym] or {}
                globalCalls[ownerSym][tostring(b.name)] = true
            elseif b and b.kind == Kind.IndexExpression
                and b.base and b.base.kind == Kind.GlobalVariableExpression then
                globalCalls[ownerSym] = globalCalls[ownerSym] or {}
                globalCalls[ownerSym][tostring(b.base.name)] = true
            end
        end
        for _, f in ipairs({ "lhs", "rhs", "condition", "value", "expression",
            "true_value", "false_value", "base", "index", "initialValue",
            "finalValue", "incrementBy", "key" }) do
            local c = e[f]
            if type(c) == "table" then
                if c.kind then walkExpr(sc, c, ownerSym)
                else
                    for _, item in ipairs(c) do
                        if type(item) == "table" then walkExpr(sc, item, ownerSym) end
                    end
                end
            end
        end
        if e.expressions then
            for _, x in ipairs(e.expressions) do walkExpr(sc, x, ownerSym) end
        end
        if e.args then
            for _, x in ipairs(e.args) do walkExpr(sc, x, ownerSym) end
        end
        if e.entries then
            for _, en in ipairs(e.entries) do
                if type(en) == "table" then
                    if en.key then walkExpr(sc, en.key, ownerSym) end
                    walkExpr(sc, en.value, ownerSym)
                end
            end
        end
    end

    walkStats = function(sc, list, ownerSym)
        for _, st in ipairs(list) do
            local k = st.kind
            if k == Kind.LocalVariableDeclaration then
                for si, s2 in ipairs(st.symbols or {}) do
                    sc.syms[s2] = true
                    scopeOf[s2] = sc
                    if ownerSym and sc.fnOwner then
                        local ld = localDefs[ownerSym] or {}
                        localDefs[ownerSym] = ld
                        local lst = ld[s2] or {}
                        ld[s2] = lst
                        lst[#lst + 1] = st.expressions[si] or false
                    end
                end
                for _, x in ipairs(st.expressions or {}) do
                    walkExpr(sc, x, ownerSym,
                        (#st.symbols == 1 and x.kind == Kind.FunctionLiteralExpression)
                        and st.symbols[1] or nil)
                    if x.kind == Kind.FunctionLiteralExpression and #st.symbols == 1 then
                        fns[st.symbols[1]] = x
                    end
                end
            elseif k == Kind.AssignmentStatement then
                for li, l in ipairs(st.lhs) do
                    if l.kind == Kind.AssignmentVariable and l.symbol
                        and ownerSym and sc.fnOwner then
                        local ld = localDefs[ownerSym] or {}
                        localDefs[ownerSym] = ld
                        local lst = ld[l.symbol] or {}
                        ld[l.symbol] = lst
                        lst[#lst + 1] = st.rhs[li] or false
                    end
                end
                for _, l in ipairs(st.lhs) do
                    if l.kind == Kind.AssignmentVariable and l.symbol then
                        local host = lookup(sc, l.symbol)
                        if not host and ownerSym then
                            upvalWrites[ownerSym] = true
                        end
                        if host and host.fnOwner ~= sc.fnOwner and ownerSym then
                            -- writes a local declared in another function
                            upvalWrites[ownerSym] = true
                        end
                    elseif l.kind == Kind.AssignmentIndexing then
                        -- indexed write (t[k] = v): the base may alias a
                        -- caller's table (parameter/upvalue), so the write is
                        -- an observable side effect - function is impure
                        if ownerSym then
                            upvalWrites[ownerSym] = true
                        end
                    end
                end
                for _, r in ipairs(st.rhs or {}) do
                    walkExpr(sc, r, ownerSym,
                        (#st.lhs == 1 and r.kind == Kind.FunctionLiteralExpression
                            and st.lhs[1].kind == Kind.AssignmentVariable)
                        and st.lhs[1].symbol or nil)
                    if r.kind == Kind.FunctionLiteralExpression
                        and #st.lhs == 1
                        and st.lhs[1].kind == Kind.AssignmentVariable then
                        fns[st.lhs[1].symbol] = r
                        if os.getenv("DEOB_TRACE_PURITY") == "2" then
                            io.stderr:write("[purity-reg] " .. tostring(st.lhs[1].symbol.name)
                                .. " @" .. tostring(st.lhs[1].symbol):match("0x(%x+)") .. "\n")
                        end
                    end
                end
            elseif k == Kind.FunctionCallStatement then
                walkExpr(sc, st, ownerSym)
            elseif k == Kind.ReturnStatement then
                for _, a in ipairs(st.args or {}) do walkExpr(sc, a, ownerSym) end
            elseif k == Kind.LocalFunctionDeclaration then
                sc.syms[st.symbol] = true
                scopeOf[st.symbol] = sc
                fns[st.symbol] = { kind = Kind.FunctionLiteralExpression,
                    args = st.args, body = st.body }
                local child = newScope(sc, true)
                for _, a in ipairs(st.args or {}) do
                    if a.kind == Kind.VariableExpression and a.symbol then
                        child.syms[a.symbol] = true
                        scopeOf[a.symbol] = child
                    end
                end
                walkStats(child, st.body and st.body.statements or {}, st.symbol)
            elseif k == Kind.IfStatement then
                walkExpr(sc, st.condition, ownerSym)
                local b1 = newScope(sc)
                walkStats(b1, st.body and st.body.statements or {}, ownerSym)
                for _, ei in ipairs(st.elseifs or {}) do
                    walkExpr(sc, ei.condition, ownerSym)
                    local b2 = newScope(sc)
                    walkStats(b2, ei.body and ei.body.statements or {}, ownerSym)
                end
                if st.elsebody then
                    local b3 = newScope(sc)
                    walkStats(b3, st.elsebody.statements or {}, ownerSym)
                end
            elseif k == Kind.WhileStatement or k == Kind.RepeatStatement then
                walkExpr(sc, st.condition, ownerSym)
                local b = newScope(sc)
                walkStats(b, st.body and st.body.statements or {}, ownerSym)
            elseif k == Kind.ForStatement then
                walkExpr(sc, st.initialValue, ownerSym)
                walkExpr(sc, st.finalValue, ownerSym)
                if st.incrementBy then walkExpr(sc, st.incrementBy, ownerSym) end
                local b = newScope(sc)
                if st.symbol then
                    b.syms[st.symbol] = true
                    scopeOf[st.symbol] = b
                end
                walkStats(b, st.body and st.body.statements or {}, ownerSym)
            elseif k == Kind.ForInStatement then
                for _, x in ipairs(st.expressions or {}) do walkExpr(sc, x, ownerSym) end
                local b = newScope(sc)
                for _, s2 in ipairs(st.symbols or {}) do
                    b.syms[s2] = true
                    scopeOf[s2] = b
                end
                walkStats(b, st.body and st.body.statements or {}, ownerSym)
            elseif k == Kind.DoStatement then
                local b = newScope(sc)
                walkStats(b, st.body and st.body.statements or {}, ownerSym)
            else
                walkExpr(sc, st, ownerSym)
            end
        end
    end

    local root = newScope(nil)
    walkStats(root, stats, nil)
    if os.getenv("DEOB_TRACE_PURITY") then
        local names2 = {}
        for s2 in pairs(fns) do names2[#names2 + 1] = tostring(s2.name) end
        table.sort(names2)
        io.stderr:write("[purity-fns] " .. table.concat(names2, ",") .. "\n")
    end

    -- function aliases: X = Y copies the function value; purity flows through
    local aliasOf = {}
    visitast(Ast.TopNode(Ast.Block(stats)), function(n)
        if n.kind == Kind.AssignmentStatement and #n.lhs == 1
            and n.lhs[1].kind == Kind.AssignmentVariable
            and n.rhs[1] and n.rhs[1].kind == Kind.VariableExpression then
            local dst, src = n.lhs[1].symbol, n.rhs[1].symbol
            if dst ~= src then aliasOf[dst] = src end
        end
    end)
    local function resolveSym(s2)
        for _ = 1, 16 do
            local nxt = aliasOf[s2]
            if not nxt then break end
            s2 = nxt
        end
        return s2
    end

    -- does every def of `sym` inside fnSym's body resolve to a pure global
    -- (method) value? (e.g. v61 = table["concat"] -> table.concat)
    local function resolvesToPureGlobal(fnSym, sym, seen)
        local defs = localDefs[fnSym] and localDefs[fnSym][sym]
        if not defs or #defs == 0 then return false end
        for _, rhs in ipairs(defs) do
            if rhs == false or rhs == nil then return false end
            local k2 = rhs.kind
            if k2 == Kind.GlobalVariableExpression then
                if not PURE_GLOBALS[tostring(rhs.name)] then return false end
            elseif k2 == Kind.IndexExpression then
                local b = rhs.base
                local basePure = false
                if b and b.kind == Kind.GlobalVariableExpression then
                    basePure = PURE_GLOBALS[tostring(b.name)] == true
                elseif b and b.kind == Kind.VariableExpression then
                    if seen[b.symbol] then return false end
                    seen[b.symbol] = true
                    basePure = resolvesToPureGlobal(fnSym, b.symbol, seen)
                end
                if not (basePure
                    and rhs.index and rhs.index.kind == Kind.StringExpression) then
                    return false
                end
            elseif k2 == Kind.VariableExpression then
                if seen[rhs.symbol] then return false end
                seen[rhs.symbol] = true
                if not resolvesToPureGlobal(fnSym, rhs.symbol, seen) then
                    return false
                end
            else
                return false
            end
        end
        return true
    end

    -- fixpoint: a function is impure if it writes upvalues, calls impure
    -- globals, or calls impure local functions
    local pure = {}
    for s2 in pairs(fns) do pure[s2] = true end
    -- symbols assigned anywhere in the analyzed tree (closures included):
    -- an upvalue read of one of these observes mutable state
    local mutatedSyms = {}
    for _, st2 in ipairs(stats) do
        collectAssignsIn(st2, mutatedSyms)
    end
    for _ = 1, 24 do
        local changed = false
        for s2 in pairs(fns) do
            if pure[s2] then
                if upvalWrites[s2] then
                    pure[s2] = false changed = true
                    if os.getenv("DEOB_TRACE_PURITY") then
                        io.stderr:write("[purity] " .. tostring(s2.name)
                            .. " false: upvalWrites\n")
                    end
                else
                    for uv in pairs(upvalReads[s2] or {}) do
                        if mutatedSyms[uv] then
                            pure[s2] = false changed = true
                            if os.getenv("DEOB_TRACE_PURITY") then
                                io.stderr:write("[purity] " .. tostring(s2.name)
                                    .. " false: mutated upvalue read "
                                    .. tostring(uv.name) .. "\n")
                            end
                            break
                        end
                    end
                end
                if pure[s2] then
                    for g in pairs(globalCalls[s2] or {}) do
                        if not PURE_GLOBALS[g] then
                            pure[s2] = false changed = true
                            if os.getenv("DEOB_TRACE_PURITY") then
                                io.stderr:write("[purity] " .. tostring(s2.name)
                                    .. " false: global " .. tostring(g) .. "\n")
                            end
                        end
                    end
                    for d in pairs(callDeps[s2] or {}) do
                        local rs = resolveSym(d)
                        local bad = false
                        if fns[rs] then
                            bad = not pure[rs]
                        elseif not resolvesToPureGlobal(s2, d, {}) then
                            bad = true
                        end
                        if bad then
                            pure[s2] = false changed = true
                            if os.getenv("DEOB_TRACE_PURITY") then
                                io.stderr:write("[purity] " .. tostring(s2.name)
                                    .. " false: dep " .. tostring(d.name)
                                    .. " resolves to " .. tostring(rs.name)
                                    .. " (fns=" .. tostring(fns[rs] ~= nil) .. ")\n")
                            end
                        end
                    end
                end
            end
        end
        -- aliases inherit (only when the alias target is itself a function)
        for dst, src in pairs(aliasOf) do
            if fns[resolveSym(src)] and pure[dst] ~= pure[resolveSym(src)] then
                pure[dst] = pure[resolveSym(src)]
                changed = true
                if os.getenv("DEOB_TRACE_PURITY") then
                    io.stderr:write("[purity] alias " .. tostring(dst.name)
                        .. " <- " .. tostring(src.name) .. " = "
                        .. tostring(pure[dst]) .. "\n")
                end
            end
        end
        if not changed then break end
    end
    return pure, aliasOf
end


isPureCall = function(e, pureFns)
    if not pureFns then return false end
    if type(e) == "table" and e.kind == Kind.FunctionCallExpression
        and isVar(e.base) then
        local sym = e.base.symbol
        local a = pureFns.a
        for _ = 1, 16 do
            -- stop at the first symbol with a recorded function purity
            if pureFns.p[sym] ~= nil then break end
            local nxt = a and a[sym]
            if not nxt then break end
            sym = nxt
        end
        return pureFns.p[sym] == true
    end
    return false
end

isPureCallTable = function(e, pureFns)
    if not pureFns then return false end
    if type(e) == "table" and e.kind == Kind.TableConstructorExpression
        and #e.entries == 1 and e.entries[1] and e.entries[1].kind == Kind.TableEntry
        and e.entries[1].value then
        return isPureCall(e.entries[1].value, pureFns)
    end
    return false
end

local function passInline(stats, ctx, frames, inBranch)
    __tracePass("passInline", stats)
    local changed = false
    local i = 1
    while i <= #stats do
        local st = stats[i]
        local consumed = false
        local chkA = isKind(st, Kind.AssignmentStatement)
        local chkL = chkA and #st.lhs or -1
        local chkR = chkA and #st.rhs or -1
        local chkV = chkA and isKind(st.lhs[1], Kind.AssignmentVariable) or false
        if os.getenv("DEOB_TRACE_INLINE") then
            local UpT2 = require("prometheus.unparser")
            local upT2 = UpT2:new({ LuaVersion = "Lua51", PrettyPrint = false })
            local okT2, sT2 = pcall(function() return upT2:unparseStatement(st, 0) end)
            local txt2 = okT2 and sT2 or tostring(sT2)
            if #txt2 > 40 then txt2 = txt2:sub(1, 40) .. "..." end
            io.stderr:write("[inline] visit i=" .. i .. " A=" .. tostring(chkA)
                .. " L=" .. tostring(chkL) .. " R=" .. tostring(chkR)
                .. " V=" .. tostring(chkV)
                .. " lhskind=" .. tostring(chkA and st.lhs[1].kind or "?")
                .. " | " .. txt2 .. "\n")
        end
        -- single-symbol local declarations with an initializer behave like
        -- assignments for inlining (the def IS the declaration)
        local isDecl = isKind(st, Kind.LocalVariableDeclaration)
            and #st.symbols == 1 and #(st.expressions or {}) == 1
        if isDecl then
            chkA, chkL, chkR, chkV = true, 1, 1, true
        end
        if (chkA and chkL == 1 and chkR == 1 and chkV) or isDecl then
            local sym = isDecl and st.symbols[1] or st.lhs[1].symbol
            local rhs = isDecl and st.expressions[1] or st.rhs[1]
            local isNil = isKind(rhs, Kind.NilExpression)
            local pure = isPureExpr(rhs)
                or isPureCall(rhs, ctx.pureFns)
            if os.getenv("DEOB_TRACE_PURE") and rhs.kind == Kind.FunctionCallExpression
                and isVar(rhs.base) and not pure then
                local bsym = rhs.base.symbol
                local a2p = ctx.pureFns and ctx.pureFns.a
                local rs = bsym
                for _ = 1, 8 do
                    local nx = a2p and a2p[rs]
                    if not nx then break end
                    rs = nx
                end
                io.stderr:write("[pure] base=" .. tostring(bsym.name)
                    .. " resolved=" .. tostring(rs and rs.name)
                    .. " pureOfResolved=" .. tostring(ctx.pureFns and ctx.pureFns.p[rs])
                    .. " hasAlias=" .. tostring(a2p and a2p[bsym] ~= nil) .. "\n")
            end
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
            -- closes on ANY def of sym - a nested-only def (inside a branch or
            -- loop) may execute before the reads within it, so those reads
            -- cannot be attributed to this def and the inline is refused
            local useSt, useIdx, useCount, windowEnd = nil, nil, 0, nil
            for j = i + 1, #stats do
                local sj = stats[j]
                local assigns2 = {}
                collectAssignsIn(sj, assigns2)
                local topAssigns = {}
                collectLinearAssigns(sj, topAssigns, true)
                if assigns2[sym] and not topAssigns[sym] then
                    -- nested-only def: the outer value does not flow past it
                    windowEnd = j
                    useSt = nil
                    break
                end
                local reads = {}
                collectStatReads(sj, reads)
                local rc = reads[sym] or 0
                if rc > 0 then
                    if not useSt then useSt = sj useIdx = j end
                    useCount = useCount + rc
                end
                if topAssigns[sym] then
                    windowEnd = j
                    break
                end
            end
            if os.getenv("DEOB_TRACE_INLINE") then
                io.stderr:write("[inline] scanned i=" .. i .. " sym=" .. tostring(sym.name)
                    .. " useCount=" .. useCount .. "\n")
            end
            -- continuation counts (beyond this list)
            local fReads, fDefs = frameCount(frames)
            local totalReads = useCount + (fReads[sym] or 0)
            if os.getenv("DEOB_TRACE_INLINE") then
                io.stderr:write("[inline] def of " .. tostring(sym.name) .. " at " .. i
                    .. " useCount=" .. useCount
                    .. " useSt=" .. tostring(useSt ~= nil)
                    .. " windowEnd=" .. tostring(windowEnd ~= nil)
                    .. " fReads=" .. tostring(fReads[sym] or 0)
                    .. " nil=" .. tostring(isNil)
                    .. " hasObj=" .. tostring(hasObject)
                    .. " kind=" .. tostring(rhs.kind)
                    .. "\n")
            end
            -- pre-initialization kill: the nil must be unobservable.
            -- A copy of a nil-valued var (X = Y where Y currently holds nil)
            -- is equivalent to X = nil - resolve through the copy.
            local effNil = isNil
            if not effNil and isVar(rhs) then
                local ysym = rhs.symbol
                for k = i - 1, 1, -1 do
                    local st3 = stats[k]
                    if isKind(st3, Kind.AssignmentStatement) and #st3.lhs == 1
                        and isKind(st3.lhs[1], Kind.AssignmentVariable)
                        and st3.lhs[1].symbol == ysym then
                        effNil = isKind(st3.rhs[1], Kind.NilExpression)
                        break
                    end
                    if isKind(st3, Kind.LocalVariableDeclaration)
                        and #(st3.expressions or {}) == 0 then
                        -- a bare declaration (no initializers) defaults to nil
                        local hit = false
                        for _, s3 in ipairs(st3.symbols or {}) do
                            if s3 == ysym then hit = true break end
                        end
                        if hit then
                            effNil = true
                            break
                        end
                    end
                    local defs3 = {}
                    collectLinearAssigns(st3, defs3, true)
                    if defs3[ysym] then break end
                end
            end
            if os.getenv("DEOB_TRACE_INLINE") == "2" and useCount == 1 and useSt and not hasObject then
                io.stderr:write("[inline-1u?] def of " .. tostring(sym.name) .. " at " .. i
                    .. " closureReads=" .. tostring(ctx.closureReads[sym] ~= nil)
                    .. " externalReads=" .. tostring(ctx.externalReads and ctx.externalReads[sym] ~= nil)
                    .. "\n")
            end
            -- effNil pre-init kill: the nil must be unobservable. When the
            -- removal is NOT safe the def still flows through the single-use
            -- inline below (substituting the rhs at its read site is always
            -- value-correct, nil or not)
            local effNilRemoved = false
            if effNil and not (ctx.externalReads and ctx.externalReads[sym]) then
                local nextDefIdx = nil
                for j = i + 1, #stats do
                    local a2 = {}
                    collectLinearAssigns(stats[j], a2, true)
                    if a2[sym] then nextDefIdx = j break end
                end
                local safe = false
                if not nextDefIdx then
                    -- stays nil until scope exit: nothing may read it at all
                    -- (linear reads, continuation reads, loop wraps)
                    safe = totalReads == 0
                else
                    -- a passive window cannot invoke closures, so the nil is
                    -- never observed before the next def
                    safe = isPassiveRun(stats, i + 1, nextDefIdx - 1, ctx.pureFns)
                end
                if safe and not nameRedeclaredAfter(stats, i, sym.name) then
                    table.remove(stats, i)
                    changed = true
                    consumed = true
                    effNilRemoved = true
                end
            end
            if not consumed and useCount == 1 and useSt and not ctx.closureReads[sym]
                and not (ctx.externalReads and ctx.externalReads[sym])
                and isKind(useSt, Kind.ReturnStatement)
                and isKind(rhs, Kind.TableConstructorExpression)
                and #rhs.entries == 1
                and isKind(rhs.entries[1], Kind.TableEntry)
                and not isKind(rhs.entries[1].value, Kind.VarargExpression) then
                -- NOTE: hasObject does NOT gate this branch - the pack table
                -- itself is discarded, only its single entry moves into the
                -- return, so no fresh object is ever moved or duplicated
                -- machine return protocol: ret = pack(value) materializes as
                -- X = {value}; return X -> return value
                useSt.args[1] = rhs.entries[1].value
                table.remove(stats, i)
                changed = true
                consumed = true
            elseif useCount == 1 and useSt and not ctx.closureReads[sym]
                and not (ctx.externalReads and ctx.externalReads[sym])
                and not hasObject
                and (function()
                    -- the single use must be LINEAR: a read inside a closure
                    -- body executes at call time and cannot be substituted
                    local linR = {}
                    collectStatReads(useSt, linR, true)
                    return (linR[sym] or 0) > 0
                end)() then
                if os.getenv("DEOB_TRACE_INLINE") == "2" then
                    io.stderr:write("[inline-1u] def of " .. tostring(sym.name) .. " at " .. i .. "\n")
                end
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
                            -- discard-call BASE position only: inlining an impure
                            -- call into f(x)() would change when the callee value
                            -- is produced relative to the args. Reads in the
                            -- ARGUMENTS are plain substitutions and stay safe.
                            local baseReads = {}
                            collectReads(useSt.base, baseReads)
                            if baseReads[sym] then ok = false end
                        end
                    end
                end
                -- free vars of rhs must not be reassigned in the window; a
                -- self-referencing def (X = X + 1) is an UPDATE and must stay
                local freeVars = {}
                collectReads(rhs, freeVars)
                local why = nil
                if freeVars[sym] then ok = false why = "self-update" end
                -- a RHS that reads mutable state (table field / global) may only
                -- cross statements that cannot invalidate the read: no table or
                -- global writes, no calls. This is what keeps swap triples
                -- (tmp = t[i]; t[i] = t[j]; t[j] = tmp) intact.
                local volatileRhs = hasVolatileRead(rhs)
                if ok then
                    local stop2 = (windowEnd or useIdx) - 1
                    for j2 = i + 1, stop2 do
                        local assigns2 = {}
                        collectAssignsIn(stats[j2], assigns2)
                        for fv in pairs(freeVars) do
                            if assigns2[fv] then ok = false why = "freevar-clobber" end
                        end
                        if assigns2[sym] then ok = false why = "sym-def-between" end
                        if ok and volatileRhs then
                            local hz = {}
                            collectHazardsIn(stats[j2], hz)
                            if hz.indexWrite or hz.globalWrite or hz.call then
                                ok = false
                                why = "volatile-read-hazard"
                            end
                        end
                        if not ok then break end
                    end
                end
                -- downstream liveness: after the window (or if the window never
                -- closes) the def's value must not be read anywhere
                if ok then
                    if windowEnd then
                        -- an unconditional def closes the window; everything
                        -- after reads the new value - safe
                    else
                        if volatileRhs then
                            -- the value flows into the continuation frames: a
                            -- table/global write or call anywhere in there may
                            -- invalidate the read, so keep the local
                            ok = false
                            why = "volatile-read-frames"
                        elseif framesTouch(frames, sym, st, useSt) then
                            ok = false
                            why = "frames-touch"
                        end
                    end
                end
                -- LEN-operand guard: number/bool/nil literals can never be a
                -- valid # operand (see passConstProp); refuse to create one
                if ok and (isNumLit(rhs) or isKind(rhs, Kind.BooleanExpression)
                    or isKind(rhs, Kind.NilExpression))
                    and symReadsInLenOperand(useSt, sym) then
                    ok = false
                    why = "len-operand"
                end
                if ok then
                    if os.getenv("DEOB_TRACE_INLINE") then
                        io.stderr:write("[inline-ok] def of " .. tostring(sym.name)
                            .. " at " .. i .. " -> use at " .. tostring(useIdx) .. "\n")
                    end
                    replaceSymIn(useSt, sym, rhs)
                    table.remove(stats, i)
                    changed = true
                    consumed = true
                elseif os.getenv("DEOB_TRACE_INLINE") then
                    local fvn = {}
                    for fv in pairs(freeVars) do fvn[#fvn + 1] = tostring(fv.name) end
                    io.stderr:write("[inline] refuse def of " .. tostring(sym.name)
                        .. " why=" .. tostring(why)
                        .. " freeVars={" .. table.concat(fvn, ",") .. "}"
                        .. " windowEnd=" .. tostring(windowEnd ~= nil)
                        .. " inBranch=" .. tostring(inBranch)
                        .. " fReads=" .. tostring((fReads[sym] or 0))
                        .. " extLive=" .. tostring(ctx.externalReads and ctx.externalReads[sym] ~= nil)
                        .. " useKind=" .. tostring(useSt and useSt.kind)
                        .. "\n")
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
        local isDeclDS = isKind(st, Kind.LocalVariableDeclaration)
            and #st.symbols == 1 and #(st.expressions or {}) == 1
        -- NOTE: no nameRedeclaredAfter guard here - a dead store's value is
        -- never read, so a later same-named declaration (shadowing loop var,
        -- fresh local) cannot observe its removal
        if isDeclDS or (isKind(st, Kind.AssignmentStatement)
                and #st.lhs == 1 and #st.rhs == 1
                and isKind(st.lhs[1], Kind.AssignmentVariable)) then
            local sym = isDeclDS and st.symbols[1] or st.lhs[1].symbol
            local rhs = isDeclDS and st.expressions[1] or st.rhs[1]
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
            -- a self-referencing rhs (X = X + 1) is an UPDATE, not a store
            local selfRead = false
            do
                local r0 = {}
                collectStatReads(st, r0)
                selfRead = (r0[sym] or 0) > 0
            end
            local total
            if windowEnd then
                total = reads -- frames read the redefined value
            else
                -- precise: does any continuation path read the incoming
                -- value before redefining it? (loop bodies that redefine sym
                -- do not observe the stored value on those paths) - but any
                -- OTHER def in the continuation also shifts the observed
                -- value (it used to be shadowed by ours), so refuse
                -- framesTouch alone is the sound test: it reports a read of
                -- the incoming (pre-def) value on any continuation path before
                -- that path redefines sym. A sibling-branch redefinition with
                -- no reads of our value is not observable.
                local liveOut = frames and framesTouch(frames, sym, st) or false
                total = reads + (liveOut and 1 or 0)
            end
            -- live-in upvalues: defs are observable writes to the parent
            local extLive = ctx.externalReads and ctx.externalReads[sym]
            local removable = total == 0 and not selfRead
                and not ctx.closureReads[sym] and not extLive
            if os.getenv("DEOB_TRACE_INLINE") and not removable then
                io.stderr:write("[deadstore] state def of " .. tostring(sym.name)
                    .. " total=" .. total .. " reads=" .. reads
                    .. " selfRead=" .. tostring(selfRead)
                    .. " closureReads=" .. tostring(ctx.closureReads[sym] ~= nil)
                    .. " extLive=" .. tostring(extLive ~= nil)
                    .. " winEnd=" .. tostring(windowEnd ~= nil) .. "\n")
            end
            if not removable and reads == 0 and ctx.closureReads[sym] then
                -- ONLY closure reads remain (no linear reads): the value is
                -- unobservable when it is overwritten before any closure
                -- could run (passive window)
                local nextDefIdx = nil
                for j = i + 1, #stats do
                    local a2 = {}
                    collectLinearAssigns(stats[j], a2, true)
                    if a2[sym] then nextDefIdx = j break end
                end
                removable = nextDefIdx ~= nil
                    and isPassiveRun(stats, i + 1, nextDefIdx - 1, ctx.pureFns)
            end
            if removable then
                if os.getenv("DEOB_TRACE_INLINE") then
                    local UpD = require("prometheus.unparser")
                    local upD = UpD:new({ LuaVersion = "Lua51", PrettyPrint = false })
                    local okD, sD = pcall(function() return upD:unparseStatement(st, 0) end)
                    io.stderr:write("[deadstore-removed] def of " .. tostring(sym.name)
                        .. " at " .. i .. " selfRead=" .. tostring(selfRead)
                        .. " closureReads=" .. tostring(ctx.closureReads[sym] ~= nil)
                        .. " extLive=" .. tostring(extLive ~= nil)
                        .. " reads=" .. reads
                        .. " | " .. (okD and sD or "?") .. "\n")
                end
                if isPureExpr(rhs) or isPureCall(rhs, ctx.pureFns)
                    or isPureCallTable(rhs, ctx.pureFns) then
                    table.remove(stats, i)
                    changed = true
                elseif isKind(rhs, Kind.FunctionCallExpression)
                    and not isDeclDS then
                    stats[i] = Ast.FunctionCallStatement(rhs.base, rhs.args)
                    changed = true
                    i = i + 1
                else
                    if os.getenv("DEOB_TRACE_INLINE") then
                        local dbgC = nil
                        if isKind(rhs, Kind.FunctionCallExpression)
                            and isVar(rhs.base) then
                            dbgC = tostring(rhs.base.symbol.name) .. "="
                                .. tostring(ctx.pureFns and ctx.pureFns.p[rhs.base.symbol])
                        elseif isKind(rhs, Kind.TableConstructorExpression)
                            and rhs.entries[1] and rhs.entries[1].value
                            and rhs.entries[1].value.kind == Kind.FunctionCallExpression
                            and isVar(rhs.entries[1].value.base) then
                            local cs = rhs.entries[1].value.base.symbol
                            dbgC = tostring(cs.name) .. "="
                                .. tostring(ctx.pureFns and ctx.pureFns.p[cs])
                                .. " ptr=" .. tostring(cs):match("0x(%x+)")
                            if ctx.pureFns then
                                for sk in pairs(ctx.pureFns.p) do
                                    if sk.name == cs.name then
                                        dbgC = dbgC .. " mapPtr=" .. tostring(sk):match("0x(%x+)")
                                    end
                                end
                            end
                            -- fresh re-analysis of the current list
                            pcall(function()
                                local pZ = analyzePurity(stats)
                                dbgC = dbgC .. " fresh[" .. tostring(pZ[cs]) .. "]"
                            end)
                        end
                        local nMap = 0
                        local keyNames = {}
                        if ctx.pureFns and ctx.pureFns.p then
                            for sk in pairs(ctx.pureFns.p) do
                                nMap = nMap + 1
                                keyNames[#keyNames + 1] = tostring(sk.name)
                            end
                        end
                        table.sort(keyNames)
                        io.stderr:write("[deadstore-KEPT] " .. tostring(sym.name)
                            .. " rhs=" .. tostring(rhs.kind)
                            .. " pureExpr=" .. tostring(isPureExpr(rhs))
                            .. " pureCall=" .. tostring(isPureCall(rhs, ctx.pureFns))
                            .. " pureCallTable=" .. tostring(isPureCallTable(rhs, ctx.pureFns))
                            .. " [" .. tostring(dbgC) .. "]"
                            .. " mapSize=" .. nMap
                            .. "\n")
                        if os.getenv("DEOB_TRACE_INLINE") == "2" then
                            local UpK = require("prometheus.unparser")
                            local upK = UpK:new({ LuaVersion = "Lua51", PrettyPrint = false })
                            for ki = 1, math.min(#stats, 20) do
                                local stK = stats[ki]
                                local okK, sK = pcall(function()
                                    return upK:unparseStatement(stK, 0) end)
                                local txt = okK and sK or tostring(sK)
                                if #txt > 50 then txt = txt:sub(1, 50) .. "..." end
                                io.stderr:write("[kept-dump] " .. ki .. " "
                                    .. tostring(stK and stK.kind) .. " | " .. txt .. "\n")
                            end
                        end
                    end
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
    __tracePass("passConstProp", stats)
    local changed = false
    local i = 1
    while i <= #stats do
        local st = stats[i]
        local isDeclCp = isKind(st, Kind.LocalVariableDeclaration)
            and #st.symbols == 1 and #(st.expressions or {}) == 1
        local cpAssign = isKind(st, Kind.AssignmentStatement) and #st.lhs == 1
            and #st.rhs == 1 and isKind(st.lhs[1], Kind.AssignmentVariable)
        if (cpAssign or isDeclCp)
            and (function()
                local e = isDeclCp and st.expressions[1] or st.rhs[1]
                return isNumLit(e) or isStrLit(e)
                    or isKind(e, Kind.BooleanExpression)
                    or isKind(e, Kind.NilExpression)
            end)()
            and not ctx.closureReads[isDeclCp and st.symbols[1] or st.lhs[1].symbol]
            and not (ctx.externalReads
                and ctx.externalReads[isDeclCp and st.symbols[1] or st.lhs[1].symbol])
            and not nameRedeclaredAfter(stats, i,
                (isDeclCp and st.symbols[1] or st.lhs[1].symbol).name) then
            local sym = isDeclCp and st.symbols[1] or st.lhs[1].symbol
            local lit = isDeclCp and st.expressions[1] or st.rhs[1]
            local litKind = lit.kind
            local litValue = lit.value
            if os.getenv("DEOB_TRACE_CP") and tostring(sym.name) == os.getenv("DEOB_TRACE_CP") then
                io.stderr:write("[cp] def of " .. tostring(sym.name) .. " at " .. i
                    .. " closureReads=" .. tostring(ctx.closureReads[sym] ~= nil)
                    .. " extReads=" .. tostring(ctx.externalReads and ctx.externalReads[sym] ~= nil)
                    .. " redeclAfter=" .. tostring(nameRedeclaredAfter(stats, i, sym.name))
                    .. "\n")
            end
            -- window: linear statements until the first def of sym - ANY def
            -- closes the window (a nested def inside an if/loop re-executes or
            -- conditionally changes the value, so reads beyond it may observe
            -- something other than this literal)
            local readStmts = {}
            local windowEnd = nil
            local hasClosureRead = false
            for j = i + 1, #stats do
                local sj = stats[j]
                local a2 = {}
                collectAssignsIn(sj, a2)
                if a2[sym] then
                    -- nested-only closer: its pre-body reads (conditions,
                    -- bounds) still observe this literal
                    local lin2 = {}
                    collectLinearAssigns(sj, lin2, true)
                    if not lin2[sym] then
                        local cr = {}
                        collectPreBodyReads(sj, cr, sym)
                        if (cr[sym] or 0) > 0 then
                            readStmts[#readStmts + 1] = { cond = sj }
                        end
                    end
                    windowEnd = j
                    break
                end
                local r2 = {}
                collectStatReads(sj, r2)
                if (r2[sym] or 0) > 0 then
                    readStmts[#readStmts + 1] = sj
                    -- a read that lives inside a closure body is call-time
                    -- code: the closure may run after other defs, so the
                    -- literal can be neither substituted there nor dropped
                    local linR = {}
                    collectStatReads(sj, linR, true)
                    if (r2[sym] or 0) > (linR[sym] or 0) then
                        hasClosureRead = true
                    end
                end
            end
            local canDrop = false
            if windowEnd then
                -- drop only when the closing def is unconditional (top-level
                -- in this list); a plain single assignment may also receive
                -- the substitution (self-fold, e.g. X = T[X])
                local cs = stats[windowEnd]
                local lass = {}
                collectLinearAssigns(cs, lass, true)
                if lass[sym] then
                    canDrop = true
                    if isKind(cs, Kind.AssignmentStatement) and #cs.lhs == 1 then
                        local r2 = {}
                        collectStatReads(cs, r2)
                        if (r2[sym] or 0) > 0 then
                            readStmts[#readStmts + 1] = cs
                        end
                    end
                else
                    -- the closer is nested (branch/loop def): reads BEFORE the
                    -- closer still observe this literal - substitute and keep
                    -- the def (the deadstore pass removes it once nothing
                    -- observes it)
                    canDrop = false
                end
            else
                -- no linear closer: the wrap condition of a repeat/while may
                -- still observe this def (repeat: cond runs after the body;
                -- while: cond reads carry across iterations). Fold into the
                -- condition when this def is the body's ONLY def of sym.
                if frames and #readStmts == 0 and frames.wrap
                    and frames.wrap.cond then
                    local bodySt = frames.wrap.body and frames.wrap.body.statements or {}
                    local defCount = 0
                    for _, bs in ipairs(bodySt) do
                        local a3 = {}
                        collectAssignsIn(bs, a3)
                        if a3[sym] then defCount = defCount + 1 end
                    end
                    if defCount == 1 then
                        local crd = {}
                        collectReads(frames.wrap.cond, crd)
                        if (crd[sym] or 0) > 0 then
                            replaceSymIn(frames.wrap.cond, sym, function()
                                if litKind == Kind.NumberExpression then
                                    return Ast.NumberExpression(litValue)
                                elseif litKind == Kind.StringExpression then
                                    return Ast.StringExpression(litValue)
                                elseif litKind == Kind.BooleanExpression then
                                    return Ast.BooleanExpression(litValue)
                                end
                                return Ast.NilExpression()
                            end)
                            -- the def is now unobservable: drop it
                            canDrop = true
                        end
                    end
                end
                if not canDrop then
                    -- linear reads already observe this def; substitute into
                    -- them and drop only when no continuation path still
                    -- reads the variable
                    local liveOut = frames and framesTouch(frames, sym, st) or false
                    canDrop = not liveOut
                end
            end
            if hasClosureRead then
                -- a closure reads sym at call time: the def must stay (the
                -- closure may observe a re-def or the literal itself) and the
                -- literal must not be folded into the closure body
                canDrop = false
            end
            -- LEN-operand guard: a number/bool/nil literal can never be a
            -- valid # operand, so substituting it there can only create
            -- broken code (the machine's register choreography lost the
            -- true operand). Refuse the propagation for such literals.
            local lenBlocked = false
            if litKind == Kind.NumberExpression
                or litKind == Kind.BooleanExpression
                or litKind == Kind.NilExpression then
                for _, rst in ipairs(readStmts) do
                    local probe = type(rst) == "table" and rst.cond or rst
                    if probe and symReadsInLenOperand(probe, sym) then
                        lenBlocked = true
                    end
                end
            end
            do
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
                    if not lenBlocked then
                    -- skip statements whose sym reads are all inside closure
                    -- bodies (call-time code, may run after later defs)
                    local fullR = {}
                    collectStatReads(rst.cond or rst, fullR)
                    local linR = {}
                    collectStatReads(rst.cond or rst, linR, true)
                    if (fullR[sym] or 0) > (linR[sym] or 0) then
                        -- closure-only read entry: no substitution
                    else
                    if os.getenv("DEOB_TRACE_CP") and tostring(sym.name) == os.getenv("DEOB_TRACE_CP") then
                        local UpT4 = require("prometheus.unparser")
                        local upT4 = UpT4:new({ LuaVersion = "Lua51", PrettyPrint = false })
                        local txt4 = select(2, pcall(function()
                            if type(rst) == "table" and rst.cond then
                                return upT4:unparseExpression(rst.cond, 0)
                            end
                            return upT4:unparseStatement(rst, 0)
                        end))
                        io.stderr:write("[cp-sub] " .. tostring(sym.name)
                            .. " <- " .. tostring(litValue) .. " in: "
                            .. tostring(txt4) .. "\n")
                    end
                    if os.getenv("DEOB_TRACE_CP") and tostring(sym.name) == os.getenv("DEOB_TRACE_CP")
                        and rst.kind == Kind.WhileStatement then
                        local a9 = {}
                        collectAssignsIn(rst, a9)
                        io.stderr:write("[cp-sub] while defines sym=" .. tostring(a9[sym] ~= nil)
                            .. " bodyStmts=" .. #(rst.body and rst.body.statements or {}) .. "\n")
                    end
                    if type(rst) == "table" and rst.cond then
                        replaceSymIn(rst.cond, sym, fresh)
                    else
                        replaceSymIn(rst, sym, fresh)
                    end
                    end
                    end
                end
            end
            if canDrop and lenBlocked then
                -- the LEN-operand read still observes the variable: keep the def
                canDrop = false
            end
            if canDrop then
                if os.getenv("DEOB_TRACE_CP") then
                    io.stderr:write("[cp-drop] sym=" .. tostring(sym.name)
                        .. " lenBlocked=" .. tostring(lenBlocked)
                        .. " readStmts=" .. #readStmts .. " at=" .. i .. "\n")
                    local UpD = require("prometheus.unparser")
                    local upD = UpD:new({ LuaVersion = "Lua51", PrettyPrint = false })
                    for di = 1, math.min(i + 4, #stats) do
                        local okD, sD = pcall(function() return upD:unparseStatement(stats[di], 0) end)
                        local tD = okD and sD or tostring(sD)
                        if #tD > 60 then tD = tD:sub(1, 60) .. "..." end
                        io.stderr:write("[cp-drop]   " .. di .. " " .. tD .. "\n")
                    end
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
    __tracePass("passStringMethods", stats)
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
            if x.kind == Kind.IndexExpression and isStrLit(x.base)
                and isStrLit(x.index) then
                -- ("lit").name == string.name for every string: route the
                -- call through the library for readability
                x.base = Ast.GlobalVariableExpression("string")
                n = n + 1
            end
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
-- tmp = E1; X = E2; Y = tmp  =>  Y, X = E1, E2   (generalized: X and Y may be
--                                                 index targets, E1 == X,
--                                                 Y == E2; multi-assign keeps
--                                                 the read-before-write order)
-- a = e; b = e          =>   a, b = e           (same-rhs merge, pure e)
local function passSwap(stats, ctx, frames)
    __tracePass("passSwap", stats)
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
    local function singleAny(st)
        return isKind(st, Kind.AssignmentStatement) and #st.lhs == 1 and #st.rhs == 1
            and (isKind(st.lhs[1], Kind.AssignmentVariable)
                or isKind(st.lhs[1], Kind.AssignmentIndexing))
    end
    -- structural equality restricted to the shapes that may appear in a swap
    -- triple (variables by symbol identity, index chains, literals)
    local function sameExpr(a, b)
        if type(a) ~= "table" or type(b) ~= "table" then return a == b end
        if a == b then return true end
        local k = a.kind
        if k ~= b.kind then return false end
        if isVar(a) then return a.symbol == b.symbol end
        if k == Kind.IndexExpression or k == Kind.AssignmentIndexing then
            return sameExpr(a.base, b.base) and sameExpr(a.index, b.index)
        end
        if k == Kind.NumberExpression or k == Kind.StringExpression
            or k == Kind.BooleanExpression or k == Kind.NilExpression then
            return a.value == b.value
        end
        return false
    end
    -- s1 may be a 1:1 local declaration or a single-variable assignment
    local function defOf(st)
        if type(st) ~= "table" then return nil end
        if isKind(st, Kind.AssignmentStatement) and #st.lhs == 1 and #st.rhs == 1
            and isKind(st.lhs[1], Kind.AssignmentVariable) then
            return st.lhs[1].symbol, st.rhs[1]
        end
        if isKind(st, Kind.LocalVariableDeclaration)
            and #st.symbols == 1 and #(st.expressions or {}) == 1 then
            return st.symbols[1], st.expressions[1]
        end
        return nil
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
                    if not eReads[t] and not ctx.closureReads[t] then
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
                        if other == 0 and not framesTouch(frames, t) then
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
        -- generalized swap triple with index targets:
        --   tmp = E1 ; X = E2 ; Y = tmp   where E1 == X and Y == E2
        --   =>   Y, X = E1, E2
        -- multi-assign evaluates both RHS before any write, which preserves the
        -- exact read-before-write choreography of the triple
        do
            local s3 = stats[i + 2]
            local t, e1 = defOf(s1)
            if t and s2 and singleAny(s2) and s3 and singleAny(s3) then
                local xN = s2.lhs[1]
                local yN = s3.lhs[1]
                local e2 = s2.rhs[1]
                local pureChain = isPureExpr(e1) and isPureExpr(e2)
                if pureChain
                    and isVar(s3.rhs[1]) and s3.rhs[1].symbol == t
                    and sameExpr(e1, xN) and sameExpr(yN, e2)
                    and not sameExpr(xN, yN) then
                    local eReads = {}
                    collectReads(e2, eReads)
                    local e1Reads = {}
                    collectReads(e1, e1Reads)
                    if not eReads[t] and not e1Reads[t] and not ctx.closureReads[t] then
                        -- t's value flows only into s3
                        local other = 0
                        for j = i + 3, #stats do
                            local r2 = {}
                            collectStatReads(stats[j], r2)
                            other = other + (r2[t] or 0)
                            local a2 = {}
                            collectLinearAssigns(stats[j], a2, true)
                            if a2[t] then break end
                        end
                        if other == 0 and not framesTouch(frames, t) then
                            local newSt = Ast.AssignmentStatement(
                                { s3.lhs[1], s2.lhs[1] },
                                { e1, e2 })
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
    if os.getenv("DEOB_TRACE_FNPROXY") then
        io.stderr:write("[fnproxy] enter, stats=" .. #stats .. "\n")
        if os.getenv("DEOB_TRACE_FNPROXY") == "2" then
            local Up = require("prometheus.unparser")
            local up2 = Up:new({ LuaVersion = "Lua51", PrettyPrint = false })
            for ti = 1, math.min(14, #stats) do
                local okT, sT = pcall(function()
                    return up2:unparseStatement(stats[ti], 0)
                end)
                local txt = okT and sT or tostring(sT)
                if #txt > 60 then txt = txt:sub(1, 60) .. "..." end
                io.stderr:write("  [" .. ti .. "] " .. txt .. "\n")
            end
        end
    end
    local i = 1
    while i + 1 <= #stats do
        local s1, s2 = stats[i], stats[i + 1]
        if os.getenv("DEOB_TRACE_FNPROXY") == "3" and i <= 12 then
            io.stderr:write("[fnproxy] i=" .. i
                .. " s1=" .. tostring(s1 and s1.kind)
                .. " s2=" .. tostring(s2 and s2.kind)
                .. " s2rhs=" .. tostring(s2 and s2.rhs and s2.rhs[1] and s2.rhs[1].kind)
                .. "\n")
        end
        if isKind(s1, Kind.AssignmentStatement) and #s1.lhs == 1 and #s1.rhs == 1
            and isKind(s1.lhs[1], Kind.AssignmentVariable)
            and isKind(s2, Kind.AssignmentStatement) and #s2.lhs == 1 and #s2.rhs == 1
            and isKind(s2.lhs[1], Kind.AssignmentVariable)
            and isVar(s2.rhs[1]) then
            local vA = s1.lhs[1].symbol
            local vB = s2.lhs[1].symbol
            if os.getenv("DEOB_TRACE_FNPROXY") == "3" and i <= 12 then
                io.stderr:write("[fnproxy]   vA=" .. tostring(vA and vA.name)
                    .. " vB=" .. tostring(vB and vB.name)
                    .. " s1rhs=" .. tostring(s1.rhs[1].kind)
                    .. " eq=" .. tostring(vA == s2.rhs[1].symbol)
                    .. "\n")
            end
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
                    if os.getenv("DEOB_TRACE_FNPROXY") then
                        io.stderr:write("[fnproxy] renamed def at " .. i .. ": "
                            .. tostring(vA.name) .. " -> " .. tostring(vB.name) .. "\n")
                    end
                    s1.lhs[1].symbol = vB
                    table.remove(stats, i + 1)
                    changed = true
                    -- stay at i: the renamed def may chain (vB = vA; vC = vB)
                else
                    if os.getenv("DEOB_TRACE_FNPROXY") then
                        io.stderr:write("[fnproxy] refused at " .. i .. ": "
                            .. tostring(vA.name) .. " -> " .. tostring(vB.name)
                            .. " freeVars[vA]=" .. tostring(freeVars[vA] ~= nil)
                            .. " closureReads=" .. tostring(ctx.closureReads[vA] ~= nil)
                            .. "\n")
                    end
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


----------------------------------------------------------------- P2f: forin copy-back fold

-- The VM emitter materializes `for ... in ipairs(t)` as:
--   X = ipairs; local a, b, c = X(Y); X = a; Z = b; W = c; for k, v in X, Z, W
-- Fold the copy-backs into the header: for k, v in a, b, c (defs dropped).
local function passForinCopies(stats, ctx, frames)
    local changed = false
    -- decl form: local a, b, c = <expr>; for k, v in a, b, c do  =>
    -- for k, v in <expr> do (the decl's three locals feed only the header)
    local i2 = 1
    while i2 + 1 <= #stats do
        local decl, forin2 = stats[i2], stats[i2 + 1]
        if isKind(decl, Kind.LocalVariableDeclaration)
            and #decl.symbols == 3 and #(decl.expressions or {}) == 1
            and isKind(forin2, Kind.ForInStatement)
            and #forin2.expressions == 3 then
            local hdrOk = true
            local hdrSyms = {}
            for _, x in ipairs(forin2.expressions) do
                if not isVar(x) then hdrOk = false break end
                hdrSyms[#hdrSyms + 1] = x.symbol
            end
            if hdrOk then
                local same = true
                for si = 1, 3 do
                    if decl.symbols[si] ~= hdrSyms[si] then same = false break end
                end
                if same then
                    -- the three symbols must have no other defs/reads anywhere
                    -- in this list (or closures), and no later redefs
                    local ok = true
                    for _, sym in ipairs(hdrSyms) do
                        for j = 1, #stats do
                            local stj = stats[j]
                            if stj ~= decl and stj ~= forin2 then
                                local r2 = {}
                                collectStatReads(stj, r2)
                                if (r2[sym] or 0) > 0 then ok = false end
                                local a2 = {}
                                collectAssignsIn(stj, a2)
                                if a2[sym] then ok = false end
                            end
                        end
                        local cr = {}
                        if ctx and ctx.closureReads and ctx.closureReads[sym] then ok = false end
                        if ctx and ctx.externalReads and ctx.externalReads[sym] then ok = false end
                        local fReads = frameCount(frames)
                        if (fReads[sym] or 0) > 0 then ok = false end
                    end
                    if ok then
                        forin2.expressions = { decl.expressions[1] }
                        table.remove(stats, i2)
                        changed = true
                        -- do not advance: more folds may follow
                        goto continue2
                    end
                end
            end
        end
        i2 = i2 + 1
        ::continue2::
    end
    local i = 1
    while i + 3 <= #stats do
        local s1, s2, s3, forin = stats[i], stats[i + 1], stats[i + 2], stats[i + 3]
        local function single(st)
            return isKind(st, Kind.AssignmentStatement) and #st.lhs == 1
                and #st.rhs == 1 and isKind(st.lhs[1], Kind.AssignmentVariable)
                and isVar(st.rhs[1])
        end
        if single(s1) and single(s2) and single(s3)
            and isKind(forin, Kind.ForInStatement) and #forin.expressions == 3 then
            local X = s1.lhs[1].symbol
            local Z = s2.lhs[1].symbol
            local W = s3.lhs[1].symbol
            local a = s1.rhs[1].symbol
            local b = s2.rhs[1].symbol
            local c = s3.rhs[1].symbol
            -- the header must read exactly the copy targets
            local hdr = {}
            for _, x in ipairs(forin.expressions) do
                if isVar(x) then hdr[#hdr + 1] = x.symbol end
            end
            if #hdr == 3 and hdr[1] == X and hdr[2] == Z and hdr[3] == W
                and a ~= b and b ~= c and a ~= c
                and X ~= a and Z ~= b and W ~= c then
                -- a/b/c must be single-assignment locals whose only reads are
                -- these copy-backs (their defs stay, feeding the header)
                local ok = true
                for _, sym in ipairs({ a, b, c }) do
                    for j = 1, #stats do
                        local stj = stats[j]
                        if stj ~= s1 and stj ~= s2 and stj ~= s3 then
                            local r2 = {}
                            collectStatReads(stj, r2)
                            if (r2[sym] or 0) > 0 then ok = false end
                            local a2 = {}
                            collectAssignsIn(stj, a2)
                            if a2[sym] and not (isKind(stj, Kind.LocalVariableDeclaration)) then
                                -- extra defs disqualify (we keep the decl only)
                                ok = false
                            end
                        end
                    end
                    if ctx.closureReads and ctx.closureReads[sym] then ok = false end
                    if ctx.externalReads and ctx.externalReads[sym] then ok = false end
                end
                -- X/Z/W must not be read anywhere else (their defs go away)
                if ok then
                    for _, sym in ipairs({ X, Z, W }) do
                        for j = 1, #stats do
                            local stj = stats[j]
                            if stj ~= s1 and stj ~= s2 and stj ~= s3 and stj ~= forin then
                                local r2 = {}
                                collectStatReads(stj, r2)
                                if (r2[sym] or 0) > 0 then ok = false end
                            end
                        end
                        local fReads = frameCount(frames)
                        if (fReads[sym] or 0) > 0 then ok = false end
                        if ctx.closureReads and ctx.closureReads[sym] then ok = false end
                    end
                end
                if ok then
                    -- retarget the header to a/b/c and drop the copies
                    forin.expressions = {
                        Ast.VariableExpression(a),
                        Ast.VariableExpression(b),
                        Ast.VariableExpression(c),
                    }
                    table.remove(stats, i)
                    table.remove(stats, i)
                    table.remove(stats, i)
                    changed = true
                    -- do not advance: more folds may follow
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

-- X = <real global> (GlobalVariableExpression rhs): if every def of X at this
-- level is the same global and X has no closure reads, replace reads of X
-- with the global. Copies of LOCALS (loop vars, parameters, upvalues) are
-- NEVER treated as globals - they are handled by the inline passes.
local function passGlobals(stats, ctx)
    local changed = false
    local defInfo = {}   -- sym -> global name
    local bad = {}
    -- local names declared anywhere (shadowing guard)
    local localNames = {}
    local function noteSym(s)
        if s and s.name then localNames[s.name] = true end
    end
    -- walk EVERY statement (nested bodies AND closure literals included):
    -- a proxy candidate is only valid when ALL of its defs, at any depth, are
    -- the very same global read
    local function walk(list)
        for _, st in ipairs(list) do
            local k = st.kind
            if k == Kind.AssignmentStatement then
                for li, l in ipairs(st.lhs) do
                    if isKind(l, Kind.AssignmentVariable) then
                        local r = st.rhs[li]
                        if isKind(r, Kind.GlobalVariableExpression)
                            and type(r.name) == "string" then
                            local info = defInfo[l.symbol]
                            if not info then
                                defInfo[l.symbol] = r.name
                            elseif info == r.name then
                                -- repeated same-global def: fine
                            else
                                bad[l.symbol] = true
                            end
                        else
                            bad[l.symbol] = true
                        end
                    end
                end
            elseif k == Kind.LocalVariableDeclaration then
                for _, s in ipairs(st.symbols or {}) do noteSym(s) end
            elseif k == Kind.ForStatement then
                noteSym(st.symbol)
            elseif k == Kind.ForInStatement then
                for _, s in ipairs(st.symbols or {}) do noteSym(s) end
            elseif k == Kind.LocalFunctionDeclaration then
                noteSym(st.symbol)
                for _, a in ipairs(st.args or {}) do
                    if isVar(a) then noteSym(a.symbol) end
                end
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
                or k == Kind.DoStatement or k == Kind.ForStatement
                or k == Kind.ForInStatement or k == Kind.LocalFunctionDeclaration then
                bodies[#bodies + 1] = st.body
            end
            for _, b in ipairs(bodies) do
                if type(b) == "table" and b.statements then walk(b.statements) end
            end
            -- closure literals in expressions
            local lits = {}
            local function findL(e)
                if type(e) ~= "table" or not e.kind then return end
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
                for _, f in ipairs({ "lhs", "rhs", "condition", "value",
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
                findL(st.initialValue)
                findL(st.finalValue)
                if st.incrementBy then findL(st.incrementBy) end
            elseif k == Kind.ForInStatement then
                for _, x in ipairs(st.expressions or {}) do findL(x) end
            end
            for _, lit in ipairs(lits) do
                if lit.body and lit.body.statements then
                    walk(lit.body.statements)
                    for _, a in ipairs(lit.args or {}) do
                        if isVar(a) then noteSym(a.symbol) end
                    end
                end
            end
        end
    end
    walk(stats)
    for sym in pairs(bad) do defInfo[sym] = nil end
    -- the global name must not be shadowed by any local declaration
    for sym, gname in pairs(defInfo) do
        if localNames[gname] then defInfo[sym] = nil end
    end
    -- a closure may observe the proxy variable at any call time; its def must
    -- stay, so the substitution is refused
    for sym in pairs(defInfo) do
        if ctx and ctx.closureReads and ctx.closureReads[sym] then
            defInfo[sym] = nil
        end
    end
    if not next(defInfo) then return false end
    -- mark the def rhs with a nil marker, then replace all remaining reads
    for _, st in ipairs(stats) do
        if isKind(st, Kind.AssignmentStatement) then
            for li, l in ipairs(st.lhs) do
                if isKind(l, Kind.AssignmentVariable) and defInfo[l.symbol] then
                    local r = st.rhs[li]
                    if isKind(r, Kind.GlobalVariableExpression)
                        and r.name == defInfo[l.symbol] then
                        st.rhs[li] = Ast.NilExpression() -- marker; dropped below
                    end
                end
            end
        end
    end
    for _, st in ipairs(stats) do
        for sym, gname in pairs(defInfo) do
            replaceSymIn(st, sym, Ast.GlobalVariableExpression(gname))
        end
    end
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
    if os.getenv("DEOB_TRACE_LIST") then
        local UpT = require("prometheus.unparser")
        local upT = UpT:new({ LuaVersion = "Lua51", PrettyPrint = false })
        local first = stats[1]
        local txt = ""
        if first then
            local okT, sT = pcall(function() return upT:unparseStatement(first, 0) end)
            txt = okT and sT or tostring(sT)
            if #txt > 40 then txt = txt:sub(1, 40) .. "..." end
        end
        io.stderr:write("[list] enter n=" .. #stats .. " first=" .. txt .. "\n")
    end
    -- P0/P1 iterate to fixpoint (CFF-specific: the VM emitter emits clean
    -- for/while headers, and these passes misfire on its fallback dispatch
    -- loops)
    if not C.vmMode and not os.getenv("DEOB_NO_P01") then
        for _ = 1, 8 do
            local c1 = passNumericFor(stats)
            local c2 = passWhileCond(stats)
            local c2b = passWhileTrueGuard(stats)
            local c3 = passLenCopyRepair(stats)
            local c4 = passEmptyIf(stats)
            local c5 = passRepeatCond(stats, ctx)
            if not (c1 or c2 or c2b or c3 or c4 or c5) then break end
        end
    end
    -- P2 fixpoint: inline/dead + const-prop + string-index + swap + fn-proxy.
    -- The aggressive folding passes (const-prop/string/swap/fn-proxy) are
    -- disabled in raw mode: the VM emitter's register choreography (forin
    -- desugar copy-backs) depends on exact statement shapes.
    local function runP2()
        if os.getenv("DEOB_NO_P2") then return end
        for _ = 1, 16 do
            local c = false
            -- refresh the purity map as bodies simplify: a function whose
            -- calls were register-copied (`v61 = v60[v59]`) becomes a plain
            -- `table.concat(...)` call once string-method folding runs, and
            -- only the fresh analysis can see it is pure
            -- refresh ONLY for the list the flag was bound to (nested lists
            -- share the ctx table and must not clobber the root purity map)
            if ctx.refreshPurity == stats then
                pcall(function()
                    -- analyzePurity returns (pureMap, aliasOf) directly
                    local pP2, aP2 = analyzePurity(stats)
                    ctx.pureFns = { p = pP2, a = aP2 }
                end)
            end
            if C.disableNewPasses then
                -- raw VM emitter output: flow-aware inline only (sound on the
                -- register choreography; the folding passes stay off)
                if passInline(stats, ctx, frames, inBranch) then c = true end
            else
                if passInline(stats, ctx, frames, inBranch) then c = true end
                if passCopyProp(stats, ctx, frames) then c = true end
                if passPackIndex(stats, ctx) then c = true end
                if passValueProp(stats, ctx, frames) then c = true end
                if passCopyForward(stats, ctx, frames) then c = true end
                if passConstProp(stats, ctx, frames) then c = true end
                if not C.disableStringMethods and not os.getenv("DEOB_NO_STRM") then
                    if passStringMethods(stats) then c = true end
                end
                if passFnProxy(stats, ctx, frames) then c = true end
                if passSwap(stats, ctx, frames) then c = true end
                if passForinCopies(stats, ctx, frames) then c = true end
            end
            if not c then break end
        end
    end
    runP2()
    -- P3
    if not C.disableP3 and not os.getenv("DEOB_NO_P3") then
        pcall(function() passGlobals(stats, ctx) end)
    end
    -- recurse into nested function literal bodies (each closure is its own
    -- compaction scope)
    for _, st in ipairs(stats) do
        local lits = {}
        -- enumerate the statement's expressions per kind, then find literals
        local exprs = {}
        local kst = st.kind
        if kst == Kind.AssignmentStatement then
            for _, l in ipairs(st.lhs) do
                if isKind(l, Kind.AssignmentIndexing) then
                    exprs[#exprs + 1] = l.base
                    exprs[#exprs + 1] = l.index
                end
            end
            for _, r in ipairs(st.rhs) do exprs[#exprs + 1] = r end
        elseif kst == Kind.FunctionCallStatement then
            exprs[#exprs + 1] = st.base
            for _, a in ipairs(st.args or {}) do exprs[#exprs + 1] = a end
        elseif kst == Kind.ReturnStatement then
            for _, a in ipairs(st.args or {}) do exprs[#exprs + 1] = a end
        elseif kst == Kind.LocalVariableDeclaration then
            for _, x in ipairs(st.expressions or {}) do exprs[#exprs + 1] = x end
        elseif kst == Kind.IfStatement then
            exprs[#exprs + 1] = st.condition
            for _, ei in ipairs(st.elseifs or {}) do exprs[#exprs + 1] = ei.condition end
        elseif kst == Kind.WhileStatement or kst == Kind.RepeatStatement then
            exprs[#exprs + 1] = st.condition
        elseif kst == Kind.ForStatement then
            exprs[#exprs + 1] = st.initialValue
            exprs[#exprs + 1] = st.finalValue
            if st.incrementBy then exprs[#exprs + 1] = st.incrementBy end
        elseif kst == Kind.ForInStatement then
            for _, x in ipairs(st.expressions or {}) do exprs[#exprs + 1] = x end
        end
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
        for _, e2 in ipairs(exprs) do findLits(e2) end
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
                -- sibling closures of this literal capture the enclosing
                -- scope's locals (the machine's closures share one register
                -- file): every sibling body must treat those symbols as live,
                -- or a body like `reset = function() sum = 0 end` loses its
                -- def because ITS OWN list shows no reads of sum
                for k3, v3 in pairs(ctx.closureReads or {}) do
                    ext2[k3] = true
                    innerReads[k3] = true
                end
                local pOk2, pFns2, pAl2 = pcall(analyzePurity, lit.body.statements)
                C.compactList(lit.body.statements,
                    { closureReads = innerReads, externalReads = ext2,
                      pureFns = pOk2 and { p = pFns2, a = pAl2 } or nil },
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
    -- second round: nested bodies are compacted now, so windows that closed
    -- on nested defs may have opened up
    runP2()
    -- structural repairs again: nested compaction may have emptied if-branches
    -- or exposed repeat-condition temps
    if not C.vmMode and not os.getenv("DEOB_NO_P01") then
        for _ = 1, 4 do
            local c4 = passEmptyIf(stats)
            local c4b = passWhileTrueGuard(stats)
            local c5 = passRepeatCond(stats, ctx)
            if not (c4 or c4b or c5) then break end
        end
    end
    return stats
end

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
                        end
                    end
                    -- NOTE: closure literal bodies are NOT scanned: a `...`
                    -- inside them refers to their own parameters, not main's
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
    -- pinning: read before def (linear or by an earlier-defined closure), or
    -- ASSIGNED in a nested body before the first top-level def (such a def
    -- would otherwise write a global instead of the declared local)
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
                local a2 = {}
                collectAssignsIn(stats[j], a2)
                if a2[s] then pinned[s] = true end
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
            -- parallel defs containing function literals cannot become local
            -- function declarations (single-symbol form) - keep as assignment
            if ok and #st.lhs > 1 then
                for _, r in ipairs(st.rhs) do
                    if isKind(r, Kind.FunctionLiteralExpression) then ok = false end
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
            local rhsIsLit = false
            local lit = nil
            if cand.fn then
                for _, s2 in ipairs(st.body.statements or {}) do
                    collectStatReads(s2, reads)
                    collectClosureReads(s2, reads)
                end
            else
                if isKind(st.rhs[1], Kind.FunctionLiteralExpression) then
                    rhsIsLit = true
                    lit = st.rhs[1]
                    -- the literal body may read the symbol being declared
                    -- (self-recursion): that requires the `local function` form
                    for _, s2 in ipairs(lit.body and lit.body.statements or {}) do
                        collectStatReads(s2, reads)
                        collectClosureReads(s2, reads)
                    end
                else
                    for _, r in ipairs(st.rhs) do collectReads(r, reads) end
                end
            end
            local ok = true
            for s2 in pairs(reads) do
                if poolSet[s2] and not declared[s2] then
                    -- a function literal body reading its own future name is
                    -- fine in the `local function` form
                    local selfRead = (rhsIsLit or cand.fn)
                        and #cand.syms == 1 and s2 == cand.syms[1]
                    if not selfRead then ok = false end
                end
            end
            if ok then
                if rhsIsLit and #cand.syms == 1 then
                    cand.lit = lit
                end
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
            if cv.lit then
                -- local function f(args) <body> end: puts f in scope of its
                -- own body (self-recursion) - required when the body reads f
                newStats[#newStats + 1] = Ast.LocalFunctionDeclaration(
                    st.lhs[1].symbol, cv.lit.args, cv.lit.body)
            else
                local syms, exprs = {}, {}
                for _, l in ipairs(st.lhs) do syms[#syms + 1] = l.symbol end
                for _, r in ipairs(st.rhs) do exprs[#exprs + 1] = r end
                newStats[#newStats + 1] = Ast.LocalVariableDeclaration(syms, exprs)
            end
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

----------------------------------------------------------------- decl form repairs

-- local X = function(args) body end  ->  local function X(args) body end
-- (identical semantics; the local-function form is the human idiom and also
-- enables self-recursion)
local function passFnDecl(stats)
    local changed = false
    for i = 1, #stats do
        local st = stats[i]
        if isKind(st, Kind.LocalVariableDeclaration) and #st.symbols == 1
            and #(st.expressions or {}) == 1
            and isKind(st.expressions[1], Kind.FunctionLiteralExpression)
            and not nameRedeclaredAfter(stats, i, st.symbols[1].name) then
            -- no reads of the symbol before the decl (they would see nil in
            -- both forms anyway, but keep it strict)
            local prior = false
            for j = 1, i - 1 do
                local r2 = {}
                collectStatReads(stats[j], r2)
                if r2[st.symbols[1]] then prior = true end
                local c2 = {}
                collectClosureReads(stats[j], c2)
                if c2[st.symbols[1]] then prior = true end
            end
            if not prior then
                stats[i] = Ast.LocalFunctionDeclaration(st.symbols[1],
                    st.expressions[1].args, st.expressions[1].body)
                changed = true
            end
        end
    end
    return changed
end

-- if A then B else if C then D end end  ->  if A then B elseif C then D end
local function passElseIfMerge(stats)
    local changed = false
    for i = 1, #stats do
        local st = stats[i]
        if isKind(st, Kind.IfStatement) and st.elsebody
            and #(st.elsebody.statements or {}) == 1
            and isKind(st.elsebody.statements[1], Kind.IfStatement)
            and #(st.elseifs or {}) == 0 then
            local inner = st.elsebody.statements[1]
            st.elseifs = { { condition = inner.condition, body = inner.body } }
            for _, ei in ipairs(inner.elseifs or {}) do
                st.elseifs[#st.elseifs + 1] = ei
            end
            st.elsebody = inner.elsebody
            changed = true
        end
    end
    return changed
end

----------------------------------------------------------------- pool re-scoping

-- The CFF/VM materializers hoist working registers into one top-level
-- declaration (local a, s, b, ...). Once compaction has removed the dead
-- uses, many registers are block-local again: all defs and reads live inside
-- one block and the first def precedes every other site in execution order.
-- Re-scope by converting the first def (a direct statement of the common
-- block) into a local declaration there and dropping the pool symbol.
local function passRescopePool(stats)
    local changed = false
    local pool = stats[1]
    if not isKind(pool, Kind.LocalVariableDeclaration)
        or #(pool.expressions or {}) ~= 0 or #(pool.symbols or {}) == 0 then
        return false
    end
    for round = 1, 8 do
        local roundChanged = false
        for _, sym in ipairs(pool.symbols) do
            local sites = {}
            local captured = false
            local order = 0
            -- walkExpr(e, chain): reads inside expressions; closures capture
            local function walkExpr(e, chain)
                if type(e) ~= "table" then return end
                if e.kind == Kind.FunctionLiteralExpression then
                    local r = {}
                    collectClosureReads(Ast.Block({ Ast.ReturnStatement(e) }), r)
                    if r[sym] then captured = true end
                    return
                end
                if isVar(e) and e.symbol == sym then
                    order = order + 1
                    local ch = {}
                    for _, c in ipairs(chain) do ch[#ch + 1] = c end
                    sites[#sites + 1] = { order = order, chain = ch, read = true }
                    return
                end
                eachChildExpr(e, function(c) walkExpr(c, chain) end)
            end
            local function walkList(list, chain)
                local ch2 = {}
                for _, c in ipairs(chain) do ch2[#ch2 + 1] = c end
                ch2[#ch2 + 1] = list
                for idx, st in ipairs(list) do
                    order = order + 1
                    local stmtOrder = order
                    if st.kind == Kind.AssignmentStatement then
                        for _, l in ipairs(st.lhs) do
                            if isKind(l, Kind.AssignmentVariable) and l.symbol == sym then
                                local chC = {}
                                for _, c in ipairs(ch2) do chC[#chC + 1] = c end
                                sites[#sites + 1] = { order = stmtOrder, chain = chC,
                                    list = list, idx = idx, defSt = st, read = false }
                            end
                        end
                        for _, r in ipairs(st.rhs) do walkExpr(r, ch2) end
                    elseif st.kind == Kind.LocalVariableDeclaration then
                        for _, x in ipairs(st.expressions or {}) do walkExpr(x, ch2) end
                    elseif st.kind == Kind.FunctionCallStatement then
                        walkExpr(st, ch2)
                    elseif st.kind == Kind.ReturnStatement then
                        walkExpr(st, ch2)
                    elseif st.kind == Kind.IfStatement then
                        walkExpr(st.condition, ch2)
                        for _, ei in ipairs(st.elseifs or {}) do
                            walkExpr(ei.condition, ch2)
                        end
                    elseif st.kind == Kind.WhileStatement or st.kind == Kind.RepeatStatement then
                        walkExpr(st.condition, ch2)
                    elseif st.kind == Kind.ForStatement then
                        walkExpr(st.initialValue, ch2)
                        walkExpr(st.finalValue, ch2)
                        if st.incrementBy then walkExpr(st.incrementBy, ch2) end
                    elseif st.kind == Kind.ForInStatement then
                        for _, x in ipairs(st.expressions or {}) do walkExpr(x, ch2) end
                    end
                    local bodies = {}
                    if st.kind == Kind.IfStatement then
                        for _, ei in ipairs(st.elseifs or {}) do
                            bodies[#bodies + 1] = ei.body
                        end
                        if st.elsebody then bodies[#bodies + 1] = st.elsebody end
                        bodies[#bodies + 1] = st.body
                    elseif st.kind == Kind.WhileStatement or st.kind == Kind.RepeatStatement
                        or st.kind == Kind.DoStatement or st.kind == Kind.ForStatement
                        or st.kind == Kind.ForInStatement
                        or st.kind == Kind.LocalFunctionDeclaration then
                        bodies[#bodies + 1] = st.body
                    end
                    for _, b in ipairs(bodies) do
                        if type(b) == "table" and b.statements then
                            walkList(b.statements, ch2)
                        end
                    end
                end
            end
            walkList(stats, {})
            if os.getenv("DEOB_TRACE_POOL") then
                io.stderr:write("[pool] sym=" .. tostring(sym.name)
                    .. " sites=" .. #sites .. " captured=" .. tostring(captured) .. "\n")
            end
            if captured or #sites == 0 then
                goto nextSym
            end
            -- common list: longest shared chain prefix tail
            local common = sites[1].chain[#sites[1].chain]
            for si = 2, #sites do
                local a, b = sites[si - 1].chain, sites[si].chain
                local n = math.min(#a, #b)
                local keep = 0
                for k = 1, n do
                    if a[k] == b[k] then keep = k else break end
                end
                local tail = a[keep]
                -- keep the SHALLOWER of the previous common and this pair's tail
                local depthPrev = 0
                for k, c in ipairs(sites[si - 1].chain) do
                    if c == common then depthPrev = k break end
                end
                local depthNew = 0
                for k, c in ipairs(sites[si].chain) do
                    if c == tail then depthNew = k break end
                end
                if depthNew < depthPrev then common = tail end
            end
            -- first def site in walk order; must be a direct statement of common
            local firstDef = nil
            for _, si in ipairs(sites) do
                if not si.read then firstDef = si break end
            end
            if not firstDef or firstDef.list ~= common or not firstDef.idx
                or not firstDef.defSt
                or not isKind(firstDef.defSt, Kind.AssignmentStatement)
                or #firstDef.defSt.lhs ~= 1 or #firstDef.defSt.rhs ~= 1 then
                goto nextSym
            end
            -- every other site must come after the first def in walk order
            local okOrder = true
            for _, si in ipairs(sites) do
                if si ~= firstDef and si.order <= firstDef.order then
                    okOrder = false
                end
            end
            if okOrder then
                common[firstDef.idx] = Ast.LocalVariableDeclaration(
                    { sym }, { firstDef.defSt.rhs[1] })
                local kept = {}
                for _, s2 in ipairs(pool.symbols) do
                    if s2 ~= sym then kept[#kept + 1] = s2 end
                end
                pool.symbols = kept
                roundChanged = true
                changed = true
            end
            ::nextSym::
        end
        if #pool.symbols == 0 then
            table.remove(stats, 1)
            changed = true
            break
        end
        if not roundChanged then break end
    end
    return changed
end

----------------------------------------------------------------- entry points----------------------------------------------------------------- entry points----------------------------------------------------------------- entry points

-- compact a whole materialized function (top-level statement list)
function C.compact(statements)
    local closureReads = {}
    for _, st in ipairs(statements) do
        collectClosureReads(st, closureReads)
    end
    local pureOk, pureFns, pureAlias = pcall(analyzePurity, statements)
    C.compactList(statements, { closureReads = closureReads,
        pureFns = pureOk and { p = pureFns, a = pureAlias } or nil,
        refreshPurity = statements }, nil, false)
    pcall(function() C.unwrapMain(statements) end)
    pcall(C.localizeAll, statements)
    -- structural cleanup: merge machine function splits and drop dead
    -- spill declarations (iterate: merging opens new dead locals)
    for _ = 1, 4 do
        local c1 = pcall(passAliasMerge, statements) and passAliasMerge(statements)
        local c2 = passDeadLocals(statements)
        local c3 = passBreakElse(statements)
        local c4 = pcall(passRescopePool, statements) and passRescopePool(statements)
        local c5 = pcall(passFnDecl, statements) and passFnDecl(statements)
        local c6 = pcall(passElseIfMerge, statements) and passElseIfMerge(statements)
        if not (c1 or c2 or c3 or c4 or c5 or c6) then break end
    end
    pcall(C.localizeAll, statements)
    return statements
end

-- conservative variant for the VM-decompiler path: no P3 global-proxy pass
-- unless explicitly enabled (the VM emitter's symbol naming used to make the
-- free-global heuristic unsafe; passGlobals now guards on name shadowing)
function C.compactVM(statements, raw)
    local closureReads = {}
    for _, st in ipairs(statements) do
        collectClosureReads(st, closureReads)
    end
    local pOkV, pFnsV, pAlV = pcall(analyzePurity, statements)
    local saveP3, saveVM = C.disableP3, C.vmMode
    local saveNew = C.disableNewPasses
    C.disableP3 = not os.getenv("DEOB_VM_P3") and true or false
    C.vmMode = true
    C.disableNewPasses = raw and true or false
    local ok, err = pcall(function()
        C.compactList(statements, { closureReads = closureReads,
            pureFns = (pOkV and { p = pFnsV, a = pAlV }) or nil }, nil, false)
    end)
    C.disableP3 = saveP3
    C.vmMode = saveVM
    C.disableNewPasses = saveNew
    if not ok then error(err) end
    if not raw then
        pcall(function() C.unwrapMain(statements) end)
        pcall(C.localizeAll, statements)
    end
    return statements
end

C.analyzePurity = analyzePurity
return C
