-- renamer.lua: scope-aware automatic variable renaming for deobfuscated files.
--
-- Machine-obfuscated files carry bindings named v0/v12_x3/a1/x/C/... . This
-- module gives every machine-named local binding a deterministic, readable
-- name based on how it is used (role heuristics), while keeping the rename
-- capture-safe:
--   * each renamed binding receives a name that is unique across the WHOLE
--     file, so printed names can never re-resolve to a different binding;
--   * keywords and the names of referenced globals are forbidden;
--   * bindings whose names already look human (fib, nums, ...) are kept.
--
-- Usage:
--   local Renamer = require("renamer")
--   Renamer.renameFile(ast)          -- whole parsed file
--   Renamer.renameStats(ast.body.statements)
--
-- The rename itself only sets LocalSymbol.name; references share the symbol
-- object, so every read/write site follows automatically.

local Ast = require("prometheus.ast")
local Kind = Ast.AstKind

local Renamer = {}

local KEYWORDS = {
    "and", "break", "do", "else", "elseif", "end", "false", "for", "function",
    "if", "in", "local", "nil", "not", "or", "repeat", "return", "then",
    "true", "until", "while",
}

-- machine-generated spellings: v12, t3, a1_2, *_x4, single letters
local function isMachineName(nm)
    if type(nm) ~= "string" or #nm == 0 then return true end
    if #nm == 1 then return true end
    if nm:match("^[vta]%d+$") then return true end
    if nm:match("^[vta]%d+_%d+$") then return true end
    if nm:match("_x%d+$") then return true end
    return false
end

local function isVarNode(e)
    return type(e) == "table" and (e.kind == Kind.VariableExpression
        or e.kind == Kind.AssignmentVariable) and e.symbol ~= nil
end

-- walk every expression child of a node; does NOT descend into function
-- literal bodies (the collector enters those as child scopes)
local EXPR_FIELDS = { "lhs", "rhs", "condition", "value", "expression",
    "true_value", "false_value", "base", "index", "initialValue",
    "finalValue", "incrementBy", "key" }

local function eachChildExpr(node, fn)
    if type(node) ~= "table" then return end
    if node.kind == nil then
        for _, item in ipairs(node) do
            if type(item) == "table" then eachChildExpr(item, fn) end
        end
        return
    end
    fn(node)
    if node.kind == Kind.FunctionLiteralExpression then
        return
    end
    for _, f in ipairs(EXPR_FIELDS) do
        local c = node[f]
        if type(c) == "table" then eachChildExpr(c, fn) end
    end
    if node.expressions then eachChildExpr(node.expressions, fn) end
    if node.args then eachChildExpr(node.args, fn) end
    if node.entries then
        for _, en in ipairs(node.entries) do
            if type(en) == "table" then
                if en.key then eachChildExpr(en.key, fn) end
                eachChildExpr(en.value, fn)
            end
        end
    end
end

---------------------------------------------------------------- collector

local Collector = {}
Collector.__index = Collector

function Collector.new()
    return setmetatable({
        scopes = {},        -- flat list, parent links (outer scopes first)
        globals = {},       -- name -> true (global reads)
        bindings = {},      -- sym -> info
    }, Collector)
end

function Collector:newScope(parent)
    local sc = { parent = parent, bindings = {}, seq = {}, children = {} }
    self.scopes[#self.scopes + 1] = sc
    if parent then
        parent.children[#parent.children + 1] = sc
        parent.seq[#parent.seq + 1] = { child = sc }
    end
    return sc
end

function Collector:lookup(sc, sym)
    local cur = sc
    while cur do
        local b = cur.bindings[sym]
        if b then return b, cur end
        cur = cur.parent
    end
    return nil
end

function Collector:declare(sc, sym, info)
    if not sym or not sym.name then return nil end
    if sc.bindings[sym] then return sc.bindings[sym] end
    info = info or {}
    info.sym = sym
    info.scope = sc
    info.defs = info.defs or {}
    info.reads = info.reads or 0
    info.captured = info.captured or false
    sc.bindings[sym] = info
    self.bindings[sym] = info
    sc.seq[#sc.seq + 1] = { b = info }
    return info
end

function Collector:readExpr(sc, e, ctx)
    if e == nil then return end
    eachChildExpr(e, function(node)
        if node.kind == Kind.FunctionLiteralExpression then
            if ctx and ctx.walkFn then ctx.walkFn(node, node.args, ctx) end
            return
        end
        if isVarNode(node) then
            local b = self:lookup(sc, node.symbol)
            if b then
                b.reads = b.reads + 1
                if sc ~= b.scope then b.captured = true end
            elseif node.kind == Kind.VariableExpression
                and type(node.symbol.name) == "string" then
                self.globals[node.symbol.name] = true
            end
        elseif node.kind == Kind.GlobalVariableExpression
            and type(node.name) == "string" then
            self.globals[node.name] = true
        end
    end)
end

local function rhsShape(rhs, selfSym)
    if rhs == nil then return "decl" end
    local k = rhs.kind
    if k == Kind.FunctionLiteralExpression then return "fn" end
    if k == Kind.TableConstructorExpression then
        if #rhs.entries == 0 then return "table" end
        if #rhs.entries == 1 and rhs.entries[1] and rhs.entries[1].key == nil
            and rhs.entries[1].value
            and rhs.entries[1].value.kind == Kind.VarargExpression then
            return "args"
        end
        return "table"
    end
    if k == Kind.StringExpression then return "str" end
    if k == Kind.NumberExpression then return "num" end
    if k == Kind.BooleanExpression then return tostring(rhs.value) end
    if k == Kind.NilExpression then return "nil" end
    if k == Kind.AddExpression and isVarNode(rhs.lhs) and rhs.lhs.symbol == selfSym then
        return "addacc"
    end
    if k == Kind.StrCatExpression and isVarNode(rhs.lhs) and rhs.lhs.symbol == selfSym then
        return "concatacc"
    end
    return "plain"
end

local function walkIf(self, st, sc, ctx)

    local function freshCtx(loopDelta)
        return {
            loopDepth = ctx.loopDepth + (loopDelta or 0),
            fnDepth = ctx.fnDepth,
        }
    end

    local function bodyScope(body, subCtx)
        if body and body.statements then
            local child = self:newScope(sc)
            self:walkList(body.statements, child, subCtx)
        end
    end

    self:readExpr(sc, st.condition, ctx)
    bodyScope(st.body, freshCtx(0))
    -- min/max pattern: a single-assignment then-body `x = v` whose condition
    -- compares x (classic lo/hi update)
    local body = st.body and st.body.statements or {}
    if #body == 1 and body[1].kind == Kind.AssignmentStatement
        and #body[1].lhs == 1 and body[1].lhs[1].kind == Kind.AssignmentVariable
        and #body[1].rhs == 1 then
        local sym = body[1].lhs[1].symbol
        local b = self:lookup(sc, sym)
        if b then
            local cond = st.condition
            local function cmpDir(e)
                if e and (e.kind == Kind.LessThanExpression
                    or e.kind == Kind.GreaterThanExpression) then
                    local l, r = e.lhs, e.rhs
                    if isVarNode(l) and l.symbol == sym then
                        return e.kind == Kind.LessThanExpression and "hi" or "lo"
                    end
                    if isVarNode(r) and r.symbol == sym then
                        return e.kind == Kind.LessThanExpression and "lo" or "hi"
                    end
                end
                return nil
            end
            local dir = cmpDir(cond)
            if not dir and cond and cond.kind == Kind.AndExpression then
                dir = cmpDir(cond.lhs) or cmpDir(cond.rhs)
            end
            if dir then
                b.defs[#b.defs + 1] = { form = dir, st = body[1] }
            end
        end
    end
    for _, ei in ipairs(st.elseifs or {}) do
        self:readExpr(sc, ei.condition, ctx)
        bodyScope(ei.body, freshCtx(0))
    end
    if st.elsebody then
        bodyScope(st.elsebody, freshCtx(0))
    end
end

-- collect defs/reads for a whole statement list into the scope
function Collector:walkList(stats, sc, ctx)
    ctx = {
        loopDepth = (ctx and ctx.loopDepth) or 0,
        fnDepth = (ctx and ctx.fnDepth) or 0,
    }

    local function walkFn(lit, args)
        local child = self:newScope(sc)
        child.isFn = true
        for _, a in ipairs(args or {}) do
            if isVarNode(a) then
                self:declare(child, a.symbol, {})
            end
        end
        self:walkList(lit.body and lit.body.statements or {}, child, {
            loopDepth = 0,
            fnDepth = ctx.fnDepth + 1,
        })
    end
    ctx.walkFn = walkFn

    local function bodyScope(body, loopDelta)
        if body and body.statements then
            local child = self:newScope(sc)
            self:walkList(body.statements, child, {
                loopDepth = ctx.loopDepth + (loopDelta or 0),
                fnDepth = ctx.fnDepth,
            })
        end
    end

    for _, st in ipairs(stats) do
        local k = st.kind
        if k == Kind.LocalVariableDeclaration then
            local n = #st.symbols or 0
            for i = 1, n do
                local expr = st.expressions and st.expressions[i] or nil
                -- reads first: `local x = x + 1` reads the OUTER x
                if expr then self:readExpr(sc, expr, ctx) end
                local b = self:declare(sc, st.symbols[i], {})
                if b then
                    b.defs[#b.defs + 1] = { form = rhsShape(expr, st.symbols[i]) }
                end
            end
        elseif k == Kind.AssignmentStatement then
            for li, l in ipairs(st.lhs) do
                if l.kind == Kind.AssignmentVariable then
                    local b = self:lookup(sc, l.symbol)
                    if b then
                        b.defs[#b.defs + 1] = {
                            form = rhsShape(st.rhs and st.rhs[li] or nil, l.symbol),
                        }
                    end
                elseif l.kind == Kind.AssignmentIndexing then
                    self:readExpr(sc, l.base, ctx)
                    self:readExpr(sc, l.index, ctx)
                end
            end
            for _, r in ipairs(st.rhs or {}) do self:readExpr(sc, r, ctx) end
        elseif k == Kind.FunctionCallStatement then
            self:readExpr(sc, st.base, ctx)
            for _, a in ipairs(st.args or {}) do self:readExpr(sc, a, ctx) end
        elseif k == Kind.ReturnStatement then
            for _, a in ipairs(st.args or {}) do self:readExpr(sc, a, ctx) end
        elseif k == Kind.IfStatement then
            walkIf(self, st, sc, ctx)
        elseif k == Kind.WhileStatement then
            self:readExpr(sc, st.condition, ctx)
            bodyScope(st.body, 1)
        elseif k == Kind.RepeatStatement then
            bodyScope(st.body, 1)
            self:readExpr(sc, st.condition, ctx)
        elseif k == Kind.ForStatement then
            self:readExpr(sc, st.initialValue, ctx)
            self:readExpr(sc, st.finalValue, ctx)
            if st.incrementBy then self:readExpr(sc, st.incrementBy, ctx) end
            local child = self:newScope(sc)
            child.isLoop = true
            local b = self:declare(child, st.symbol, {})
            if b then
                b.defs[#b.defs + 1] = { form = "for" }
            end
            self:walkList(st.body and st.body.statements or {}, child, {
                loopDepth = ctx.loopDepth + 1,
                fnDepth = ctx.fnDepth,
            })
        elseif k == Kind.ForInStatement then
            for _, e in ipairs(st.expressions or {}) do self:readExpr(sc, e, ctx) end
            local child = self:newScope(sc)
            child.isLoop = true
            for si, s in ipairs(st.symbols or {}) do
                local b = self:declare(child, s, {})
                if b then
                    b.defs[#b.defs + 1] = { form = "forin", slot = si }
                end
            end
            self:walkList(st.body and st.body.statements or {}, child, {
                loopDepth = ctx.loopDepth + 1,
                fnDepth = ctx.fnDepth,
            })
            -- an unread key var gets the placeholder name _
            do
                local kb = child.bindings[st.symbols[1]]
                if kb and kb.reads == 0 and not kb.captured
                    and isMachineName(kb.sym.name) then
                    kb.defs[#kb.defs + 1] = { form = "unused" }
                end
            end
        elseif k == Kind.DoStatement then
            bodyScope(st.body, 0)
        elseif k == Kind.LocalFunctionDeclaration then
            local b = self:declare(sc, st.symbol, {})
            if b then
                b.defs[#b.defs + 1] = { form = "fn" }
            end
            walkFn(st, st.args)
        else
            for _, f in ipairs(EXPR_FIELDS) do
                if st[f] then self:readExpr(sc, st[f], ctx) end
            end
            if st.expressions then self:readExpr(sc, st.expressions, ctx) end
            if st.args then self:readExpr(sc, st.args, ctx) end
            if st.entries then
                for _, en in ipairs(st.entries or {}) do self:readExpr(sc, en, ctx) end
            end
        end
    end
end
Collector.walkIf = walkIf

---------------------------------------------------------------- roles

local ROLE_POOL = {
    sum = { "sum", "acc", "total" },
    count = { "count", "total", "n" },
    concat = { "s", "out", "buf" },
    str = { "str", "s", "tag" },
    flag = { "flag", "ok", "found" },
    first = { "first" },
    lo = { "lo", "min" },
    hi = { "hi", "max" },
    table = { "t", "list", "data" },
    args = { "args" },
    num = { "n", "x", "step" },
}
local LOOP_NAMES = { "i", "j", "k", "u", "m", "n" }
local FORIN_NAMES = { "k", "v" }

local LETTERS = "abcdefghijklmnopqrstuvwxyz"

local function pick(pool, taken)
    for _, nm in ipairs(pool) do
        if not taken[nm] then
            taken[nm] = true
            return nm
        end
    end
    local base = pool[1]
    local i = 2
    while taken[base .. i] do i = i + 1 end
    taken[base .. i] = true
    return base .. i
end

local function nextLetter(state, taken)
    while true do
        state.n = (state.n or 0) + 1
        local base = (state.n - 1) % 26 + 1
        local round = math.floor((state.n - 1) / 26)
        local nm = LETTERS:sub(base, base)
        if round > 0 then nm = nm .. (round + 1) end
        if not taken[nm] then
            taken[nm] = true
            return nm
        end
    end
end

local function classify(b, loopDepth)
    local forms = {}
    for _, d in ipairs(b.defs) do
        if d.form ~= "decl" then
            forms[d.form] = (forms[d.form] or 0) + 1
        end
    end

    -- helper: are all value-def forms within the allowed set?
    local function only(allowed)
        for f in pairs(forms) do
            if not allowed[f] then return false end
        end
        return true
    end

    if forms["for"] then return "loop", math.max(0, loopDepth or 0) end
    if forms["unused"] and forms["forin"] and not forms["plain"] then
        return "unused"
    end
    if forms["forin"] then return "forin" end
    if forms["addacc"] and only({ addacc = true, num = true }) then
        if b.captured and b.reads <= 3 then return "count" end
        return "sum"
    end
    if forms["concatacc"] and only({ concatacc = true, str = true }) then
        return "concat"
    end
    if forms["true"] and forms["false"] and only({ ["true"] = true, ["false"] = true }) then
        return "first"
    end
    if (forms["true"] or forms["false"]) and only({ ["true"] = true, ["false"] = true }) then
        return "flag"
    end
    if forms["lo"] and only({ lo = true, plain = true }) then return "lo" end
    if forms["hi"] and only({ hi = true, plain = true }) then return "hi" end
    if forms["table"] and only({ table = true }) then return "table" end
    if forms["args"] and only({ args = true }) then return "args" end
    if forms["str"] and only({ str = true }) then return "str" end
    if forms["num"] and only({ num = true }) then return "num" end
    return nil
end

function Renamer.renameStats(stats)
    local C = Collector.new()
    local root = C:newScope(nil)
    C:walkList(stats, root, nil)

    -- forbidden: keywords + every referenced global
    local taken = {}
    for _, kw in ipairs(KEYWORDS) do taken[kw] = true end
    for nm in pairs(C.globals) do taken[nm] = true end
    -- reserve human names: two bindings must never end up with the
    -- same printed name (capture safety)
    for sym in pairs(C.bindings) do
        -- only human-looking names stay and block their spelling; machine
        -- names all get replaced, so their spellings are free to reuse
        if type(sym.name) == "string" and not isMachineName(sym.name) then
            taken[sym.name] = true
        end
    end

    local state = {}
    local assigned = {}
    -- pass A: collect machine-named bindings in file order
    local ordered = {}
    local function collect(sc)
        for _, ent in ipairs(sc.seq) do
            if ent.child then
                collect(ent.child)
            elseif ent.b and isMachineName(ent.b.sym.name) then
                ordered[#ordered + 1] = ent.b
            end
        end
    end
    collect(root)
    -- pass B: role names first (so k/v/i/j stay free for loops), letters last
    local trace = os.getenv("DEOB_TRACE_RENAME")
    local deferred = {}
    for _, b in ipairs(ordered) do
        local loopDepth = 0
        do
            local p = b.scope.parent
            while p do
                if p.isLoop then loopDepth = loopDepth + 1 end
                p = p.parent
            end
        end
        local role, arg = classify(b, loopDepth)
        if trace then
            local forms = {}
            for _, d in ipairs(b.defs) do
                forms[#forms + 1] = tostring(d.form)
            end
            io.stderr:write(string.format(
                "[rename] %-6s captured=%s reads=%d defs=[%s] role=%s\n",
                tostring(b.sym.name), tostring(b.captured), b.reads,
                table.concat(forms, ","), tostring(role)))
        end
        local nm
        if role == "loop" then
            nm = pick({ LOOP_NAMES[(arg % #LOOP_NAMES) + 1] }, taken)
        elseif role == "forin" then
            nm = pick(FORIN_NAMES, taken)
        elseif role == "unused" then
            nm = pick({ "_" }, taken)
        elseif ROLE_POOL[role] then
            nm = pick(ROLE_POOL[role], taken)
        else
            deferred[#deferred + 1] = b
        end
        if nm then assigned[b.sym] = nm end
    end
    -- pass C: letter names for the remaining bindings
    for _, b in ipairs(deferred) do
        assigned[b.sym] = nextLetter(state, taken)
    end

    for sym, nm in pairs(assigned) do
        sym.name = nm
    end
    return assigned
end

function Renamer.renameFile(ast)
    local stats = ast.body and ast.body.statements or {}
    return Renamer.renameStats(stats)
end

return Renamer
