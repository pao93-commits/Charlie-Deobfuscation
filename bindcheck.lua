-- Binding invariant checker: walks an AST exactly like bindinganalysis.lua
-- would, and reports violations with context. Module interface: M.check(ast, verbose)
local Ast = require("prometheus.ast")
local K = Ast.AstKind

local M = {}

local binary = {}
for _, name in ipairs({'Or', 'And', 'LessThan', 'GreaterThan', 'LessThanOrEquals',
    'GreaterThanOrEquals', 'NotEquals', 'Equals', 'StrCat', 'Add', 'Sub', 'Mul',
    'Div', 'Mod', 'Pow'}) do binary[K[name .. 'Expression']] = true end

function M.check(ast, verbose)
    local active = {}
    local seenAnywhere = {}   -- sym -> first decl context (global uniqueness, like bindinganalysis.declarations)
    local declSite = {}
    local errors = {}
    local path = {}

    local function push(s) path[#path+1] = s end
    local function pop() path[#path+1] = nil end
    local function ctx() return table.concat(path, ">") end
    local function symDesc(sym)
        return tostring(sym and sym.name or "?") .. "#" .. tostring(sym and sym.__id)
    end

    local checkBlock, checkStat, checkExpr, checkFn

    -- declaredSyms: map sym -> true for symbols declared in the current
    -- block's direct scope chain (to catch same-symbol-twice decls)
    checkFn = function(fn, label)
        push(label or "fn")
        local declaredSyms = {}
        for _, a in ipairs(fn.args or {}) do
            if a.kind and a.kind ~= K.VarargExpression then
                if a.symbol then
                    if declaredSyms[a.symbol] then
                        errors[#errors+1] = string.format("SYM TWICE IN PARAMS '%s' at %s",
                            symDesc(a.symbol), ctx())
                    end
                    declaredSyms[a.symbol] = true
                    active[a.symbol] = true
                    if seenAnywhere[a.symbol] then
                        errors[#errors+1] = string.format("DUP DECL (global) '%s' first at %s now param at %s",
                            symDesc(a.symbol), seenAnywhere[a.symbol], ctx())
                    else
                        seenAnywhere[a.symbol] = "param:" .. ctx()
                    end
                else
                    errors[#errors+1] = "PARAM WITHOUT SYMBOL at " .. ctx()
                end
            end
        end
        checkBlock(fn.body, declaredSyms)
        pop()
    end

    checkExpr = function(node)
        if not node or type(node) ~= "table" or type(node.kind) ~= "string" then return end
        local k = node.kind
        if k == K.VariableExpression or k == K.AssignmentVariable
            or k == K.GlobalVariableExpression or k == K.AssignmentGlobalVariable then
            local sym = node.symbol
            if sym and not active[sym] then
                errors[#errors+1] = string.format("DANGLING REF '%s' (decl at %s) at %s",
                    symDesc(sym), declSite[sym] or "?", ctx())
            elseif not sym then
                errors[#errors+1] = string.format("SYMBOL-LESS varref kind=%s at %s", k, ctx())
            end
        elseif binary[k] then checkExpr(node.lhs); checkExpr(node.rhs)
        elseif k == K.NotExpression or k == K.NegateExpression or k == K.LenExpression then
            checkExpr(node.rhs)
        elseif k == K.IndexExpression or k == K.AssignmentIndexing then
            checkExpr(node.base); checkExpr(node.index)
        elseif k == K.FunctionCallExpression or k == K.PassSelfFunctionCallExpression then
            checkExpr(node.base)
            for _, a in ipairs(node.args or {}) do checkExpr(a) end
        elseif k == K.FunctionLiteralExpression then
            checkFn(node, "fnlit")
        elseif k == K.TableConstructorExpression then
            for _, e in ipairs(node.entries or {}) do
                if e.key then checkExpr(e.key) end
                checkExpr(e.value)
            end
        elseif k == K.IfElseExpression then
            checkExpr(node.condition); checkExpr(node.true_value); checkExpr(node.false_value)
            for _, b in ipairs(node.elseifs or {}) do checkExpr(b.condition); checkExpr(b.value) end
        end
    end

    checkBlock = function(node, inherited)
        if not node or node.kind ~= K.Block then
            errors[#errors+1] = "NOT A BLOCK: " .. tostring(node and node.kind) .. " at " .. ctx()
            return
        end
        local declaredSyms = {}
        if inherited then
            for _, s in ipairs(inherited) do declaredSyms[s] = true end
        end
        local declaredHere = {}
        for _, st in ipairs(node.statements or {}) do
            checkStat(st, declaredSyms, declaredHere)
        end
        -- scope exit: deactivate only symbols declared directly in this block
        for _, sym in ipairs(declaredHere) do
            active[sym] = nil
        end
    end

    checkStat = function(st, declaredSyms, declaredHere)
        if not st or type(st) ~= "table" or type(st.kind) ~= "string" then return end
        local k = st.kind
        local function declareSym(sym, desc)
            if declaredSyms[sym] or declaredHere[sym] then
                errors[#errors+1] = string.format("DUPLICATE DECL (scope) '%s' at %s", symDesc(sym), ctx())
            end
            declaredHere[sym] = true
            declaredHere[#declaredHere+1] = sym
            active[sym] = true
            if seenAnywhere[sym] then
                errors[#errors+1] = string.format("DUP DECL (global) '%s' first at %s now at %s",
                    symDesc(sym), seenAnywhere[sym], ctx())
            else
                seenAnywhere[sym] = desc .. ":" .. ctx()
            end
        end
        if k == K.LocalVariableDeclaration then
            for _, e in ipairs(st.expressions or {}) do checkExpr(e) end
            for _, sym in ipairs(st.symbols or {}) do declareSym(sym, "decl") end
        elseif k == K.LocalFunctionDeclaration then
            declareSym(st.symbol, "locfn:" .. tostring(st.symbol and st.symbol.name))
            checkFn(st, "fn:" .. tostring(st.symbol and st.symbol.name))
        elseif k == K.FunctionDeclaration then
            if st.symbol and not active[st.symbol] then
                errors[#errors+1] = string.format("DANGLING FN TARGET '%s' at %s", symDesc(st.symbol), ctx())
            end
            checkFn(st, "gfn:" .. tostring(st.name or "?"))
        elseif k == K.AssignmentStatement then
            for _, l in ipairs(st.lhs or {}) do checkExpr(l) end
            for _, r in ipairs(st.rhs or {}) do checkExpr(r) end
        elseif k == K.ReturnStatement then
            for _, e in ipairs(st.args or {}) do checkExpr(e) end
        elseif k == K.FunctionCallStatement then
            checkExpr(st.base)
            for _, a in ipairs(st.args or {}) do checkExpr(a) end
        elseif k == K.DoStatement then
            push("do"); checkBlock(st.body); pop()
        elseif k == K.IfStatement then
            checkExpr(st.condition)
            push("if"); checkBlock(st.body); pop()
            for _, ei in ipairs(st.elseifs or {}) do
                checkExpr(ei.condition); push("elseif"); checkBlock(ei.body); pop()
            end
            if st.elsebody then push("else"); checkBlock(st.elsebody); pop() end
        elseif k == K.WhileStatement then
            checkExpr(st.condition); push("while"); checkBlock(st.body); pop()
        elseif k == K.RepeatStatement then
            push("repeat"); checkBlock(st.body); checkExpr(st.condition); pop()
        elseif k == K.ForStatement then
            checkExpr(st.initialValue); checkExpr(st.finalValue); checkExpr(st.incrementBy)
            push("for")
            local saved = active[st.symbol]
            if st.symbol then
                active[st.symbol] = true
                if seenAnywhere[st.symbol] then
                    errors[#errors+1] = string.format("DUP DECL (global) '%s' first at %s now for at %s",
                        symDesc(st.symbol), seenAnywhere[st.symbol], ctx())
                else
                    seenAnywhere[st.symbol] = "for:" .. ctx()
                end
            end
            checkBlock(st.body)
            pop()
            if st.symbol then
                if saved then active[st.symbol] = true else active[st.symbol] = nil end
            end
        elseif k == K.ForInStatement then
            for _, e in ipairs(st.expressions or {}) do checkExpr(e) end
            push("forin")
            local savedActive, savedSite = {}, {}
            for _, sym in ipairs(st.symbols or {}) do
                savedActive[sym] = active[sym]; savedSite[sym] = declSite[sym]
                if declaredHere[sym] then
                    errors[#errors+1] = string.format("SYM TWICE IN FORIN '%s' at %s", symDesc(sym), ctx())
                end
                declaredHere[sym] = true
                declaredHere[#declaredHere+1] = sym
                active[sym] = true
                if seenAnywhere[sym] then
                    errors[#errors+1] = string.format("DUP DECL (global) '%s' first at %s now forin at %s",
                        symDesc(sym), seenAnywhere[sym], ctx())
                else
                    seenAnywhere[sym] = "forin:" .. ctx()
                end
            end
            checkBlock(st.body)
            pop()
            for _, sym in ipairs(st.symbols or {}) do
                if savedActive[sym] then active[sym] = true else active[sym] = nil end
                declSite[sym] = savedSite[sym]
            end
        end
    end

    for _, st in ipairs(ast.statements or {}) do
        checkStat(st, {}, {})
    end

    if verbose and #errors > 0 then
        local n = math.min(#errors, verbose)
        for i = 1, n do print("[bindcheck] " .. errors[i]) end
    end
    return errors
end

return M
