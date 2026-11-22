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
local function seqTouch(seq, sym, inReadD, inDefinedAll)

    -- per statement; returns updated (readD, definedAll)
    local function stmtTouch(st, readD, definedAll)
        if definedAll then return readD, true end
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
            local r2, d2 = seqTouch(st.body.statements or {}, sym, readD, false)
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
                local r2, d2 = seqTouch(seq, sym, readD, false)
                readD = readD or r2
                allDef = allDef and d2
            end
            return readD, allDef
        elseif k == Kind.DoStatement then
            return seqTouch(st.body.statements or {}, sym, readD, definedAll)
        elseif k == Kind.WhileStatement then
            -- cond reads observed above (iteration 1 reads the incoming value);
            -- body may run zero times so its defs never dominate
            local r2 = seqTouch(st.body.statements or {}, sym, readD, false)
            readD = readD or r2
            return readD, false
        elseif k == Kind.ForStatement or k == Kind.ForInStatement then
            local r2 = seqTouch(st.body.statements or {}, sym, readD, false)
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
local function framesTouch(frames, sym)
    local readD, definedAll = false, false
    local f = frames
    while f and not definedAll and not readD do
        if f.wrap then
            local body = f.wrap.body and f.wrap.body.statements or {}
            readD, definedAll = seqTouch(body, sym, readD, definedAll)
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
            readD, definedAll = seqTouch(sub, sym, readD, definedAll)
        end
        f = f.next
    end
    return readD
end

local isPassiveRun -- forward declaration (mutual recursion with the compound check)

-- compound-statement extension: an if/loop whose condition(s) are pure and
-- whose bodies are passive cannot invoke closures across the window either
local function isPassiveCompound(st)
    local k = st.kind
    if k == Kind.IfStatement then
        if not isPureExpr(st.condition) then return false end
        for _, ei in ipairs(st.elseifs or {}) do
            if not isPureExpr(ei.condition) then return false end
        end
        local function bodyPassive(b)
            if not b then return true end
            local stats2 = b.statements or {}
            return isPassiveRun(stats2, 1, #stats2)
        end
        if not bodyPassive(st.body) then return false end
        for _, ei in ipairs(st.elseifs or {}) do
            if not bodyPassive(ei.body) then return false end
        end
        return bodyPassive(st.elsebody)
    elseif k == Kind.WhileStatement then
        if not isPureExpr(st.condition) then return false end
        local stats2 = st.body and st.body.statements or {}
        return isPassiveRun(stats2, 1, #stats2)
    elseif k == Kind.RepeatStatement then
        if not isPureExpr(st.condition) then return false end
        local stats2 = st.body and st.body.statements or {}
        return isPassiveRun(stats2, 1, #stats2)
    elseif k == Kind.ForStatement then
        if not isPureExpr(st.initialValue) or not isPureExpr(st.finalValue) then
            return false
        end
        if st.incrementBy and not isPureExpr(st.incrementBy) then return false end
        local stats2 = st.body and st.body.statements or {}
        return isPassiveRun(stats2, 1, #stats2)
    elseif k == Kind.ForInStatement then
        for _, x in ipairs(st.expressions or {}) do
            if not isPureExpr(x) then return false end
        end
        local stats2 = st.body and st.body.statements or {}
        return isPassiveRun(stats2, 1, #stats2)
    end
    return false
end


-- conservative "passive window": no calls, no varargs, no returns, no control
-- flow between the statements [from, to]; such a window cannot invoke any
-- closure, so pre-initialization defs inside it are unobservable
function isPassiveRun(stats, from, to)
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
            if not isPassiveCompound(st) then return false end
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
            if not isPureExpr(e) then return false end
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
                #(st.body.statements or {})) then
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


----------------------------------------------------------------- P2: inline/dead (flow-aware)

-- Inline single-use defs and drop dead stores. Soundness is guarded by the
-- continuation-frame analysis: reads in sibling branches, loop wraps and the
-- enclosing continuation all count as live uses.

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
        if chkA and chkL == 1 and chkR == 1 and chkV then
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
                    safe = isPassiveRun(stats, i + 1, nextDefIdx - 1)
                end
                if safe and not nameRedeclaredAfter(stats, i, sym.name) then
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
                local why = nil
                if freeVars[sym] then ok = false why = "self-update" end
                if ok then
                    local stop2 = (windowEnd or useIdx) - 1
                    for j2 = i + 1, stop2 do
                        local assigns2 = {}
                        collectAssignsIn(stats[j2], assigns2)
                        for fv in pairs(freeVars) do
                            if assigns2[fv] then ok = false why = "freevar-clobber" end
                        end
                        if assigns2[sym] then ok = false why = "sym-def-between" end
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
                        if (fReads[sym] or 0) > 0 then
                            ok = false
                            why = "branch-freads"
                        end
                    else
                        -- precise path analysis over the continuation
                        if framesTouch(frames, sym) then
                            ok = false
                            why = "frames-touch"
                        end
                    end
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
        if isKind(st, Kind.AssignmentStatement) and #st.lhs == 1 and #st.rhs == 1
            and isKind(st.lhs[1], Kind.AssignmentVariable)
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
                local fReads = frameCount(frames)
                total = reads + (fReads[sym] or 0)
            end
            -- live-in upvalues: defs are observable writes to the parent
            local extLive = ctx.externalReads and ctx.externalReads[sym]
            local removable = total == 0 and not selfRead
                and not ctx.closureReads[sym] and not extLive
            if os.getenv("DEOB_TRACE_INLINE") and not removable and total == 0 then
                io.stderr:write("[deadstore] blocked def of " .. tostring(sym.name)
                    .. " selfRead=" .. tostring(selfRead)
                    .. " closureReads=" .. tostring(ctx.closureReads[sym] ~= nil)
                    .. " extLive=" .. tostring(extLive ~= nil)
                    .. "\n")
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
                    and isPassiveRun(stats, i + 1, nextDefIdx - 1)
            end
            if removable then
                if os.getenv("DEOB_TRACE_INLINE") then
                    io.stderr:write("[deadstore-removed] def of " .. tostring(sym.name)
                        .. " at " .. i .. " selfRead=" .. tostring(selfRead)
                        .. " closureReads=" .. tostring(ctx.closureReads[sym] ~= nil)
                        .. " extLive=" .. tostring(extLive ~= nil)
                        .. " reads=" .. reads .. "\n")
                end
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
    __tracePass("passConstProp", stats)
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
            and not (ctx.externalReads and ctx.externalReads[st.lhs[1].symbol])
            and not nameRedeclaredAfter(stats, i, st.lhs[1].symbol.name) then
            local sym = st.lhs[1].symbol
            local lit = st.rhs[1]
            local litKind = lit.kind
            local litValue = lit.value
            -- window: linear statements until the first def of sym - ANY def
            -- closes the window (a nested def inside an if/loop re-executes or
            -- conditionally changes the value, so reads beyond it may observe
            -- something other than this literal)
            local readStmts = {}
            local windowEnd = nil
            for j = i + 1, #stats do
                local sj = stats[j]
                local a2 = {}
                collectAssignsIn(sj, a2)
                if a2[sym] then windowEnd = j break end
                local r2 = {}
                collectStatReads(sj, r2)
                if (r2[sym] or 0) > 0 then
                    readStmts[#readStmts + 1] = sj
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
                end
            else
                local fReads = frameCount(frames)
                canDrop = #readStmts == 0 and (fReads[sym] or 0) == 0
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
            if not (c1 or c2) then break end
        end
    end
    -- P2 fixpoint: inline/dead + const-prop + string-index + swap + fn-proxy.
    -- The aggressive folding passes (const-prop/string/swap/fn-proxy) are
    -- disabled in raw mode: the VM emitter's register choreography (forin
    -- desugar copy-backs) depends on exact statement shapes.
    if not os.getenv("DEOB_NO_P2") then
        for _ = 1, 16 do
            local c = false
            if C.disableNewPasses then
                -- raw VM emitter output: flow-aware inline only (sound on the
                -- register choreography; the folding passes stay off)
                if passInline(stats, ctx, frames, inBranch) then c = true end
            else
                if passInline(stats, ctx, frames, inBranch) then c = true end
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
function C.compactVM(statements, raw)
    local closureReads = {}
    for _, st in ipairs(statements) do
        collectClosureReads(st, closureReads)
    end
    local saveP3, saveVM = C.disableP3, C.vmMode
    local saveNew = C.disableNewPasses
    C.disableP3 = not os.getenv("DEOB_VM_P3") and true or false
    C.vmMode = true
    C.disableNewPasses = raw and true or false
    local ok, err = pcall(function()
        C.compactList(statements, { closureReads = closureReads }, nil, false)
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

return C
