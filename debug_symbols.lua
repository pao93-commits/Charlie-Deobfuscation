-- debug_symbols.lua: print symbol identity for the sort/join/counter functions
local scriptDir = debug.getinfo(1, "S").source:sub(2):match("(.*[/%\\])") or "./"
package.path = scriptDir .. "?.lua;" .. scriptDir .. "prometheus-src/?.lua;" .. package.path
local Parser = require("prometheus.parser")
local Enums = require("prometheus.enums")
local Ast = require("prometheus.ast")
local Compact = require("compact")

local inputPath = arg[1]
local f = io.open(inputPath, "rb")
local src = f:read("*a") f:close()
local ast = Parser:new({LuaVersion = Enums.LuaVersion.Lua51}):parse(src, inputPath)
local stats = ast.body.statements
Compact.compactVM(stats)
pcall(function() Compact.unwrapMain(stats) end)

local Kind = Ast.AstKind
-- find local function declarations and dump their param symbols + body reads
local function scan(list, path)
    for i, st in ipairs(list) do
        if st.kind == Kind.LocalFunctionDeclaration then
            local params = {}
            for _, a in ipairs(st.args or {}) do
                params[#params + 1] = tostring(a.symbol):gsub("table: ", "") ..
                    "(" .. tostring(a.symbol.name) .. ")"
            end
            print(path .. "[" .. i .. "] LocalFunction " .. tostring(st.symbol.name)
                .. " params={" .. table.concat(params, ",") .. "}")
        elseif st.kind == Kind.LocalVariableDeclaration then
            for _, x in ipairs(st.expressions or {}) do
                if x.kind == Kind.FunctionLiteralExpression then
                    local params = {}
                    for _, a in ipairs(x.args or {}) do
                        params[#params + 1] = tostring(a.symbol):gsub("table: ", "") ..
                            "(" .. tostring(a.symbol.name) .. ")"
                    end
                    print(path .. "[" .. i .. "] Literal params={" ..
                        table.concat(params, ",") .. "}")
                end
            end
        end
        -- report reads of a1-named symbols inside function bodies
        local function walkStmts(list2, p2)
            for _, s2 in ipairs(list2) do
                local function scanExpr(e)
                    if type(e) ~= "table" or not e.kind then return end
                    if e.kind == Kind.VariableExpression and e.symbol
                        and e.symbol.name and e.symbol.name:match("^a%d") then
                        print(p2 .. " read " .. tostring(e.symbol):gsub("table: ", "")
                            .. "(" .. e.symbol.name .. ")")
                    end
                    if e.kind == Kind.FunctionLiteralExpression then return end
                    if e.kind == Kind.FunctionCallExpression then
                        scanExpr(e.base)
                        for _, a in ipairs(e.args or {}) do scanExpr(a) end
                        return
                    end
                    if e.kind == Kind.IndexExpression then
                        scanExpr(e.base) scanExpr(e.index)
                        return
                    end
                    for _, fl in ipairs({ "lhs", "rhs", "condition", "value",
                        "expression", "true_value", "false_value" }) do
                        scanExpr(e[fl])
                    end
                    if e.expressions then
                        for _, x in ipairs(e.expressions) do scanExpr(x) end
                    end
                end
                local k2 = s2.kind
                if k2 == Kind.AssignmentStatement then
                    for _, r in ipairs(s2.rhs) do scanExpr(r) end
                elseif k2 == Kind.FunctionCallStatement then
                    scanExpr(s2.base)
                    for _, a in ipairs(s2.args or {}) do scanExpr(a) end
                elseif k2 == Kind.ReturnStatement then
                    for _, a in ipairs(s2.args or {}) do scanExpr(a) end
                elseif k2 == Kind.IfStatement then
                    scanExpr(s2.condition)
                elseif k2 == Kind.WhileStatement or k2 == Kind.RepeatStatement then
                    scanExpr(s2.condition)
                elseif k2 == Kind.ForStatement then
                    scanExpr(s2.initialValue) scanExpr(s2.finalValue)
                end
                -- recurse bodies
                local bodies = {}
                if k2 == Kind.ForStatement or k2 == Kind.ForInStatement
                    or k2 == Kind.WhileStatement or k2 == Kind.RepeatStatement
                    or k2 == Kind.DoStatement or k2 == Kind.LocalFunctionDeclaration then
                    bodies[#bodies + 1] = s2.body
                elseif k2 == Kind.IfStatement then
                    bodies[#bodies + 1] = s2.body
                    for _, ei in ipairs(s2.elseifs or {}) do bodies[#bodies + 1] = ei.body end
                    if s2.elsebody then bodies[#bodies + 1] = s2.elsebody end
                end
                for _, b in ipairs(bodies) do
                    if type(b) == "table" and b.statements then
                        walkStmts(b.statements, p2 .. "/b")
                    end
                end
            end
        end
        local body = nil
        if st.kind == Kind.LocalFunctionDeclaration then body = st.body end
        if st.kind == Kind.LocalVariableDeclaration then
            for _, x in ipairs(st.expressions or {}) do
                if x.kind == Kind.FunctionLiteralExpression then body = x.body end
            end
        end
        if body and body.statements then
            walkStmts(body.statements, path .. "[" .. i .. "]")
        end
        -- recurse into nested statement bodies at this level
        local bodies = {}
        local k = st.kind
        if k == Kind.ForStatement or k == Kind.ForInStatement or k == Kind.WhileStatement
            or k == Kind.RepeatStatement or k == Kind.DoStatement then
            bodies[#bodies + 1] = st.body
        elseif k == Kind.IfStatement then
            bodies[#bodies + 1] = st.body
            for _, ei in ipairs(st.elseifs or {}) do bodies[#bodies + 1] = ei.body end
            if st.elsebody then bodies[#bodies + 1] = st.elsebody end
        end
        for _, b in ipairs(bodies) do
            if type(b) == "table" and b.statements then
                scan(b.statements, path .. "[" .. i .. "]")
            end
        end
    end
end
scan(stats, "root")
