-- emit2.lua: direct AST printer for the CFF decompiler output.
-- Prints the materialized tree verbatim (no binding analysis, no renaming):
-- the binding-repair pass already guarantees unique names per scope chain.
local M = {}

local Kind -- set at require time via prometheus.ast

local function escStr(s)
    local out = { '"' }
    for i = 1, #s do
        local b = string.byte(s, i)
        local c = string.sub(s, i, i)
        if b == 34 then out[#out + 1] = '\\"'
        elseif b == 92 then out[#out + 1] = "\\\\"
        elseif b == 10 then out[#out + 1] = "\\n"
        elseif b == 13 then out[#out + 1] = "\\r"
        elseif b < 32 or b > 126 then out[#out + 1] = string.format("\\%d", b)
        else out[#out + 1] = c end
    end
    out[#out + 1] = '"'
    return table.concat(out)
end

local function numStr(v)
    if type(v) == "number" then
        if v == math.floor(v) and math.abs(v) < 2^53 then
            return tostring(v)
        end
        return tostring(v)
    end
    return tostring(v)
end

-- binary operator precedence (Lua)
local binPrec = {
    OrExpression = 1, AndExpression = 2,
    LessThanExpression = 3, GreaterThanExpression = 3,
    LessThanOrEqualsExpression = 3, GreaterThanOrEqualsExpression = 3,
    NotEqualsExpression = 3, EqualsExpression = 3,
    StrCatExpression = 4,
    AddExpression = 5, SubExpression = 5,
    MulExpression = 6, DivExpression = 6, ModExpression = 6,
    PowExpression = 8,
}
local binOp = {
    OrExpression = " or ", AndExpression = " and ",
    LessThanExpression = "<", GreaterThanExpression = ">",
    LessThanOrEqualsExpression = "<=", GreaterThanOrEqualsExpression = ">=",
    NotEqualsExpression = "~=", EqualsExpression = "==",
    StrCatExpression = "..",
    AddExpression = "+", SubExpression = "-", MulExpression = "*",
    DivExpression = "/", ModExpression = "%", PowExpression = "^",
}
-- right-associative operators
local rightAssoc = { StrCatExpression = true, PowExpression = true }

local UNARY_PREC = 7
local POSTFIX_PREC = 9

local exprP, exprC

local function varName(sym)
    return tostring(sym.name)
end

exprP = function(e, prec)
    prec = prec or 0
    local k = e.kind
    -- literal / atom kinds
    if k == "NumberExpression" then
        local s = numStr(e.value)
        if e.value < 0 and prec > UNARY_PREC then return "(" .. s .. ")" end
        return s
    end
    if k == "StringExpression" then return escStr(tostring(e.value)) end
    if k == "BooleanExpression" then return e.value and "true" or "false" end
    if k == "NilExpression" then return "nil" end
    if k == "VarargExpression" then return "..." end
    if k == "VariableExpression" then return varName(e.symbol) end
    if k == "GlobalVariableExpression" then return tostring(e.name) end
    if k == "FunctionLiteralExpression" then
        local args = {}
        for _, a in ipairs(e.args or {}) do
            if a.kind == "VarargExpression" then args[#args + 1] = "..."
            else args[#args + 1] = varName(a.symbol) end
        end
        return "function(" .. table.concat(args, ", ") .. ") "
            .. M.block(e.body, 0) .. " end"
    end
    if k == "IndexExpression" then
        local s = exprP(e.base, POSTFIX_PREC)
        -- a table constructor or function literal cannot be indexed directly
        -- in Lua: `({ ... })[1]` needs the parentheses
        if e.base.kind == "TableConstructorExpression"
            or e.base.kind == "FunctionLiteralExpression" then
            s = "(" .. s .. ")"
        end
        local idx = e.index
        if idx.kind == "StringExpression" and idx.value:match("^[A-Za-z_][A-Za-z0-9_]*$") then
            return s .. "." .. idx.value
        end
        return s .. "[" .. exprC(idx, 0) .. "]"
    end
    if k == "FunctionCallExpression" then
        local args = {}
        for _, a in ipairs(e.args or {}) do args[#args + 1] = exprC(a, 0) end
        local bs = exprP(e.base, POSTFIX_PREC)
        if e.base.kind == "TableConstructorExpression"
            or e.base.kind == "FunctionLiteralExpression" then
            bs = "(" .. bs .. ")"
        end
        return bs .. "(" .. table.concat(args, ", ") .. ")"
    end
    if k == "TableConstructorExpression" then
        local parts = {}
        for _, en in ipairs(e.entries or {}) do
            if en.key then
                parts[#parts + 1] = "[" .. exprC(en.key, 0) .. "] = " .. exprC(en.value, 0)
            else
                parts[#parts + 1] = exprC(en.value, 0)
            end
        end
        return "{" .. table.concat(parts, ", ") .. "}"
    end
    if k == "PassSelfFunctionCallExpression" then
        local args = {}
        for _, a in ipairs(e.args or {}) do args[#args + 1] = exprC(a, 0) end
        return exprP(e.base, POSTFIX_PREC) .. ":" .. tostring(e.name) ..
            "(" .. table.concat(args, ", ") .. ")"
    end
    if k == "NotExpression" then
        local s = "not " .. exprC(e.rhs, UNARY_PREC)
        if prec > UNARY_PREC then return "(" .. s .. ")" end
        return s
    end
    if k == "LenExpression" then
        local s = "#" .. exprC(e.rhs, POSTFIX_PREC)
        if prec > UNARY_PREC then return "(" .. s .. ")" end
        return s
    end
    if k == "NegateExpression" then
        local s = "-" .. exprC(e.rhs, UNARY_PREC)
        if prec > UNARY_PREC then return "(" .. s .. ")" end
        return s
    end
    if k == "IfElseExpression" then
        -- Lua 5.1 has no if-else expression; parenthesize as and/or is unsafe.
        -- Emit as a ternary-like and/or (condition must be truthy-safe).
        error("emit2: IfElseExpression not supported in Lua51 output")
    end
    -- binary
    local op = binOp[k]
    if op then
        local p = binPrec[k]
        local assoc = rightAssoc[k]
        local lp = assoc and p or (p + 1)
        local rp = assoc and (p + 1) or p
        local s = exprC(e.lhs, lp) .. op .. exprC(e.rhs, rp)
        if p < prec then return "(" .. s .. ")" end
        return s
    end
    error("emit2: unknown expression kind " .. tostring(k))
end

-- child expression: force parens via required precedence
exprC = function(e, prec)
    return exprP(e, (prec or 0) + 0.001)
end

local stmts

local function indentStr(n)
    if type(n) == "string" then return n end
    local out = {}
    for i = 1, n do out[i] = "\t" end
    return table.concat(out)
end
local function indlen(ind)
    if type(ind) == "number" then return ind end
    local n = 0
    for _ in ind:gmatch("\t") do n = n + 1 end
    return n
end

local function exprList(list)
    local out = {}
    for _, e in ipairs(list or {}) do out[#out + 1] = exprC(e, 0) end
    return table.concat(out, ", ")
end

local function emitAssignment(lhs, rhs, ind, out)
    local lh, rh = {}, {}
    for _, l in ipairs(lhs) do
        if l.kind == "AssignmentVariable" then lh[#lh + 1] = varName(l.symbol)
        elseif l.kind == "AssignmentIndexing" then
            local base = exprP(l.base, POSTFIX_PREC)
            local idx = l.index
            if idx.kind == "StringExpression" and idx.value:match("^[A-Za-z_][A-Za-z0-9_]*$") then
                lh[#lh + 1] = base .. "." .. idx.value
            else
                lh[#lh + 1] = base .. "[" .. exprC(idx, 0) .. "]"
            end
        elseif l.kind == "AssignmentGlobalVariable" then lh[#lh + 1] = tostring(l.name)
        else lh[#lh + 1] = "?" end
    end
    for _, r in ipairs(rhs) do rh[#rh + 1] = exprC(r, 0) end
    out[#out + 1] = ind .. table.concat(lh, ", ") .. " = " .. table.concat(rh, ", ")
end

stmts = function(list, ind, out)
    if type(ind) == "number" then ind = indentStr(ind) end
    for _, st in ipairs(list or {}) do
        local k = st.kind
        if k == "LocalVariableDeclaration" then
            local names = {}
            for _, s in ipairs(st.symbols or {}) do names[#names + 1] = varName(s) end
            if st.expressions and #st.expressions > 0 then
                out[#out + 1] = ind .. "local " .. table.concat(names, ", ") ..
                    " = " .. exprList(st.expressions)
            else
                out[#out + 1] = ind .. "local " .. table.concat(names, ", ")
            end
        elseif k == "AssignmentStatement" then
            emitAssignment(st.lhs, st.rhs, ind, out)
        elseif k == "FunctionCallStatement" then
            local args = {}
            for _, a in ipairs(st.args or {}) do args[#args + 1] = exprC(a, 0) end
            out[#out + 1] = ind .. exprP(st.base, POSTFIX_PREC) .. "(" .. table.concat(args, ", ") .. ")"
        elseif k == "PassSelfFunctionCallStatement" then
            local args = {}
            for _, a in ipairs(st.args or {}) do args[#args + 1] = exprC(a, 0) end
            out[#out + 1] = ind .. exprP(st.base, POSTFIX_PREC) .. ":" ..
                tostring(st.name) .. "(" .. table.concat(args, ", ") .. ")"
        elseif k == "ReturnStatement" then
            if st.args and #st.args > 0 then
                out[#out + 1] = ind .. "return " .. exprList(st.args)
            else
                out[#out + 1] = ind .. "return"
            end
        elseif k == "BreakStatement" then
            out[#out + 1] = ind .. "break"
        elseif k == "DoStatement" then
            out[#out + 1] = ind .. "do"
            stmts(st.body.statements or {}, indlen(ind) + 1, out)
            out[#out + 1] = ind .. "end"
        elseif k == "IfStatement" then
            out[#out + 1] = ind .. "if " .. exprC(st.condition, 0) .. " then"
            stmts(st.body.statements or {}, indlen(ind) + 1, out)
            for _, ei in ipairs(st.elseifs or {}) do
                out[#out + 1] = ind .. "elseif " .. exprC(ei.condition, 0) .. " then"
                stmts(ei.body.statements or {}, indlen(ind) + 1, out)
            end
            if st.elsebody then
                out[#out + 1] = ind .. "else"
                stmts(st.elsebody.statements or {}, indlen(ind) + 1, out)
            end
            out[#out + 1] = ind .. "end"
        elseif k == "WhileStatement" then
            out[#out + 1] = ind .. "while " .. exprC(st.condition, 0) .. " do"
            stmts(st.body.statements or {}, indlen(ind) + 1, out)
            out[#out + 1] = ind .. "end"
        elseif k == "RepeatStatement" then
            out[#out + 1] = ind .. "repeat"
            stmts(st.body.statements or {}, indlen(ind) + 1, out)
            out[#out + 1] = ind .. "until " .. exprC(st.condition, 0)
        elseif k == "ForStatement" then
            local head = ind .. "for " .. varName(st.symbol) .. " = " ..
                exprC(st.initialValue, 0) .. ", " .. exprC(st.finalValue, 0)
            local step = st.incrementBy
            local isOne = step and step.kind == "NumberExpression" and step.value == 1
            if step and not isOne then
                head = head .. ", " .. exprC(step, 0)
            end
            out[#out + 1] = head .. " do"
            stmts(st.body.statements or {}, indlen(ind) + 1, out)
            out[#out + 1] = ind .. "end"
        elseif k == "ForInStatement" then
            local names, exprs = {}, {}
            for _, s in ipairs(st.symbols or {}) do names[#names + 1] = varName(s) end
            for _, e in ipairs(st.expressions or {}) do exprs[#exprs + 1] = exprC(e, 0) end
            out[#out + 1] = ind .. "for " .. table.concat(names, ", ") ..
                " in " .. table.concat(exprs, ", ") .. " do"
            stmts(st.body.statements or {}, indlen(ind) + 1, out)
            out[#out + 1] = ind .. "end"
        elseif k == "LocalFunctionDeclaration" then
            local args = {}
            for _, a in ipairs(st.args or {}) do
                if a.kind == "VarargExpression" then args[#args + 1] = "..."
                else args[#args + 1] = varName(a.symbol) end
            end
            out[#out + 1] = ind .. "local function " .. varName(st.symbol) ..
                "(" .. table.concat(args, ", ") .. ")"
            stmts(st.body.statements or {}, indlen(ind) + 1, out)
            out[#out + 1] = ind .. "end"
        elseif k == "FunctionDeclaration" then
            local args = {}
            for _, a in ipairs(st.args or {}) do
                if a.kind == "VarargExpression" then args[#args + 1] = "..."
                else args[#args + 1] = varName(a.symbol) end
            end
            local base = "function " .. varName(st.symbol)
            out[#out + 1] = ind .. base .. "(" .. table.concat(args, ", ") .. ")"
            stmts(st.body.statements or {}, indlen(ind) + 1, out)
            out[#out + 1] = ind .. "end"
        else
            error("emit2: unknown statement kind " .. tostring(k))
        end
    end
end

function M.block(block, ind)
    local out = {}
    stmts(block.statements or {}, ind or 0, out)
    return table.concat(out, "\n")
end

function M.unparse(topNode)
    return M.block(topNode.body, 0)
end

Kind = nil
return M
