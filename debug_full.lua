-- debug_full.lua: run the exact compactfile pipeline and locate binding errors
local scriptDir = debug.getinfo(1, "S").source:sub(2):match("(.*[/%\\])") or "./"
package.path = scriptDir .. "?.lua;" .. scriptDir .. "prometheus-src/?.lua;" .. package.path
local Parser = require("prometheus.parser")
local Enums = require("prometheus.enums")
local Ast = require("prometheus.ast")
local Unparser = require("prometheus.unparser")
local Compact = require("compact")

local inputPath = arg[1]
local target = arg[2] or "v22"
local f = io.open(inputPath, "rb")
local src = f:read("*a") f:close()
local ast = Parser:new({LuaVersion = Enums.LuaVersion.Lua51}):parse(src, inputPath)
local stats = ast.body.statements

local ok, err = pcall(function()
    Compact.compactVM(stats)
end)
print("compactVM:", ok, err)
local ok2, err2 = pcall(function() Compact.unwrapMain(stats) end)
print("unwrapMain:", ok2, err2)
local Unp = require("prometheus.unparser")
local function tryUnparse(label)
    local u = Unp:new({LuaVersion = Enums.LuaVersion.Lua51, PrettyPrint = true})
    local okU, errU = pcall(function() return u:unparse(ast) end)
    print(label .. ": " .. tostring(okU) .. " " .. tostring(errU and errU:sub(1, 90) or ""))
    return okU
end
tryUnparse("after compactVM")
local ok3, err3 = pcall(function() Compact.localizeAll(stats) end)
print("localizeAll:", ok3, err3)
tryUnparse("after localizeAll")

-- find the sort function and dump param symbol ids vs body read symbol ids
local KindL = Ast.AstKind
local function findFns(list, out)
    for _, st in ipairs(list) do
        if st.kind == KindL.LocalFunctionDeclaration then
            out[#out + 1] = st
        end
        local bodies = {}
        if st.kind == KindL.IfStatement then
            for _, ei in ipairs(st.elseifs or {}) do bodies[#bodies + 1] = ei.body end
            if st.elsebody then bodies[#bodies + 1] = st.elsebody end
            bodies[#bodies + 1] = st.body
        elseif st.kind == KindL.WhileStatement or st.kind == KindL.RepeatStatement
            or st.kind == KindL.DoStatement or st.kind == KindL.ForStatement
            or st.kind == KindL.ForInStatement then
            bodies[#bodies + 1] = st.body
        end
        for _, b in ipairs(bodies) do
            if type(b) == "table" and b.statements then findFns(b.statements, out) end
        end
        -- function literals in rhs
        local lits = {}
        local function findL(e)
            if type(e) ~= "table" or not e.kind then return end
            if e.kind == KindL.FunctionLiteralExpression then lits[#lits + 1] = e return end
            if e.kind == KindL.FunctionLiteralExpression then return end
            if e.kind == KindL.FunctionCallExpression then
                findL(e.base) for _, a in ipairs(e.args or {}) do findL(a) end
            elseif e.kind == KindL.IndexExpression then
                findL(e.base) findL(e.index)
            else
                for _, fl in ipairs({ "lhs", "rhs", "condition", "value", "expression",
                    "true_value", "false_value" }) do findL(e[fl]) end
                if e.expressions then for _, x in ipairs(e.expressions) do findL(x) end end
                if e.entries then
                    for _, en in ipairs(e.entries) do
                        if en.key then findL(en.key) end
                        findL(en.value)
                    end
                end
            end
        end
        if st.kind == KindL.AssignmentStatement then
            for _, r in ipairs(st.rhs) do findL(r) end
        elseif st.kind == KindL.LocalVariableDeclaration then
            for _, x in ipairs(st.expressions or {}) do findL(x) end
        end
        for _, lit in ipairs(lits) do
            if lit.body and lit.body.statements then findFns(lit.body.statements, out) end
        end
    end
end
local fns = {}
findFns(stats, fns)
for _, fn in ipairs(fns) do
    local pname = "?"
    local p1 = fn.args and fn.args[1]
    if p1 and p1.symbol then pname = tostring(p1.symbol.name) .. "@" ..
        tostring(p1.symbol):match("0x%x+") end
    print("FN " .. tostring(fn.symbol.name) .. " param1=" .. pname)
    -- body reads of a1-named symbols
    local function walk(list2)
        for _, s2 in ipairs(list2) do
            local function se(e)
                if type(e) ~= "table" or not e.kind then return end
                if e.kind == KindL.VariableExpression and e.symbol and e.symbol.name
                    and e.symbol.name:match("^a%d") then
                    print("   read " .. e.symbol.name .. "@" ..
                        tostring(e.symbol):match("0x%x+"))
                end
                if e.kind == KindL.FunctionLiteralExpression then return end
                if e.kind == KindL.FunctionCallExpression then
                    se(e.base) for _, a in ipairs(e.args or {}) do se(a) end
                elseif e.kind == KindL.IndexExpression then
                    se(e.base) se(e.index)
                else
                    for _, fl in ipairs({ "lhs", "rhs", "condition", "value",
                        "true_value", "false_value" }) do se(e[fl]) end
                    if e.expressions then
                        for _, x in ipairs(e.expressions) do se(x) end
                    end
                end
            end
            local k2 = s2.kind
            if k2 == KindL.AssignmentStatement then
                for _, l in ipairs(s2.lhs) do
                    if l.kind == KindL.AssignmentIndexing then
                        se(l.base) se(l.index)
                    end
                end
                for _, r in ipairs(s2.rhs) do se(r) end
            elseif k2 == KindL.FunctionCallStatement then
                se(s2.base) for _, a in ipairs(s2.args or {}) do se(a) end
            elseif k2 == KindL.ReturnStatement then
                for _, a in ipairs(s2.args or {}) do se(a) end
            elseif k2 == KindL.IfStatement then
                se(s2.condition)
                for _, ei in ipairs(s2.elseifs or {}) do se(ei.condition) end
            elseif k2 == KindL.WhileStatement or k2 == KindL.RepeatStatement then
                se(s2.condition)
            elseif k2 == KindL.ForStatement then
                se(s2.initialValue) se(s2.finalValue)
            elseif k2 == KindL.ForInStatement then
                for _, x in ipairs(s2.expressions or {}) do se(x) end
            end
            local bodies2 = {}
            if k2 == KindL.ForStatement or k2 == KindL.ForInStatement
                or k2 == KindL.WhileStatement or k2 == KindL.RepeatStatement
                or k2 == KindL.DoStatement or k2 == KindL.LocalFunctionDeclaration then
                bodies2[#bodies2 + 1] = s2.body
            elseif k2 == KindL.IfStatement then
                bodies2[#bodies2 + 1] = s2.body
                for _, ei in ipairs(s2.elseifs or {}) do bodies2[#bodies2 + 1] = ei.body end
                if s2.elsebody then bodies2[#bodies2 + 1] = s2.elsebody end
            end
            for _, b in ipairs(bodies2) do
                if type(b) == "table" and b.statements then walk(b.statements) end
            end
        end
    end
    if fn.body and fn.body.statements then walk(fn.body.statements) end
end

-- find every reference to the target-named symbol and where it's declared
local function nameOf(sym) return sym and sym.name or "?" end
local up = Unparser:new({LuaVersion = Enums.LuaVersion.Lua51, PrettyPrint = false})
local function dumpStats(list, depth, path)
    for i, st in ipairs(list) do
        local okU, s = pcall(function() return up:unparseStatement(st, 0) end)
        local text = okU and s or ("<unparse-fail:" .. tostring(s) .. ">")
        local hits = text:find(target .. "[^%d]", 1, true) or text:find(target .. "$", 1, true)
        if #text > 160 then text = text:sub(1, 160) .. "..." end
        if hits or not okU then
            print(string.rep(" ", depth) .. path .. "[" .. i .. "] " .. text)
        end
        -- recurse
        local k = st.kind
        local bodies = {}
        if k == Ast.AstKind.IfStatement then
            for _, ei in ipairs(st.elseifs or {}) do bodies[#bodies + 1] = { ei.body, "ei" } end
            if st.elsebody then bodies[#bodies + 1] = { st.elsebody, "else" } end
            bodies[#bodies + 1] = { st.body, "then" }
        elseif k == Ast.AstKind.WhileStatement or k == Ast.AstKind.RepeatStatement
            or k == Ast.AstKind.DoStatement or k == Ast.AstKind.ForStatement
            or k == Ast.AstKind.ForInStatement or k == Ast.AstKind.LocalFunctionDeclaration then
            bodies[#bodies + 1] = { st.body, "body" }
        end
        for _, b in ipairs(bodies) do
            if type(b[1]) == "table" and b[1].statements then
                dumpStats(b[1].statements, depth + 1, path .. "[" .. i .. "]/" .. b[2])
            end
        end
        -- closure literals
        local lits = {}
        local function findL(e)
            if type(e) ~= "table" then return end
            if not e.kind then
                for _, item in ipairs(e) do
                    if type(item) == "table" and item.kind then findL(item) end
                end
                return
            end
            if e.kind == Ast.AstKind.FunctionLiteralExpression then
                lits[#lits + 1] = e
                return
            end
            if e.kind == Ast.AstKind.FunctionCallExpression then
                findL(e.base) for _, a in ipairs(e.args or {}) do findL(a) end
                return
            end
            if e.kind == Ast.AstKind.IndexExpression then
                findL(e.base) findL(e.index)
                return
            end
            for _, fl in ipairs({ "lhs", "rhs", "condition", "value", "expression",
                "true_value", "false_value" }) do
                findL(e[fl])
            end
            if e.expressions then for _, x in ipairs(e.expressions) do findL(x) end end
            if e.entries then
                for _, en in ipairs(e.entries) do
                    if en.key then findL(en.key) end
                    findL(en.value)
                end
            end
        end
        if k == Ast.AstKind.AssignmentStatement then
            for _, r in ipairs(st.rhs) do findL(r) end
        elseif k == Ast.AstKind.FunctionCallStatement then
            findL(st.base) for _, a in ipairs(st.args or {}) do findL(a) end
        elseif k == Ast.AstKind.ReturnStatement then
            for _, a in ipairs(st.args or {}) do findL(a) end
        elseif k == Ast.AstKind.LocalVariableDeclaration then
            for _, x in ipairs(st.expressions or {}) do findL(x) end
        elseif k == Ast.AstKind.IfStatement then
            findL(st.condition)
            for _, ei in ipairs(st.elseifs or {}) do findL(ei.condition) end
        elseif k == Ast.AstKind.WhileStatement or k == Ast.AstKind.RepeatStatement then
            findL(st.condition)
        elseif k == Ast.AstKind.ForStatement then
            findL(st.initialValue) findL(st.finalValue)
            if st.incrementBy then findL(st.incrementBy) end
        elseif k == Ast.AstKind.ForInStatement then
            for _, x in ipairs(st.expressions or {}) do findL(x) end
        end
        for li, lit in ipairs(lits) do
            if lit.body and lit.body.statements then
                dumpStats(lit.body.statements, depth + 1, path .. "[" .. i .. "]/lit" .. li)
            end
        end
    end
end
dumpStats(stats, 0, "root")
