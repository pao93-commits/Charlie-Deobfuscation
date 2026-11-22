-- debug_dup.lua: find the pass that creates a duplicate v15 symbol
local scriptDir = debug.getinfo(1, "S").source:sub(2):match("(.*[/%\\])") or "./"
package.path = scriptDir .. "?.lua;" .. scriptDir .. "prometheus-src/?.lua;" .. package.path
local Parser = require("prometheus.parser")
local Enums = require("prometheus.enums")
local Ast = require("prometheus.ast")
local Unparser = require("prometheus.unparser")

local inputPath = arg[1]
local f = io.open(inputPath, "rb")
local src = f:read("*a") f:close()
local ast = Parser:new({LuaVersion = Enums.LuaVersion.Lua51}):parse(src, inputPath)
local stats = ast.body.statements

local Kind = Ast.AstKind
local function countV15(list, seen)
    seen = seen or {}
    local n = 0
    local function scanExpr(e)
        if type(e) ~= "table" or not e.kind then return end
        if (e.kind == Kind.VariableExpression or e.kind == Kind.AssignmentVariable)
            and e.symbol and e.symbol.name == "v15" then
            if not seen[e.symbol] then
                seen[e.symbol] = true
                n = n + 1
            end
        end
        if e.kind == Kind.FunctionLiteralExpression then return end
        if e.kind == Kind.FunctionCallExpression then
            scanExpr(e.base) for _, a in ipairs(e.args or {}) do scanExpr(a) end
        elseif e.kind == Kind.IndexExpression then
            scanExpr(e.base) scanExpr(e.index)
        else
            for _, fl in ipairs({ "lhs", "rhs", "condition", "value", "expression",
                "true_value", "false_value" }) do scanExpr(e[fl]) end
            if e.expressions then for _, x in ipairs(e.expressions) do scanExpr(x) end end
            if e.entries then
                for _, en in ipairs(e.entries) do
                    if en.key then scanExpr(en.key) end
                    scanExpr(en.value)
                end
            end
        end
    end
    local function walk(list2)
        for _, st in ipairs(list2) do
            local k = st.kind
            if k == Kind.ForStatement then
                if st.symbol and st.symbol.name == "v15" and not seen[st.symbol] then
                    seen[st.symbol] = true n = n + 1
                end
                scanExpr(st.initialValue) scanExpr(st.finalValue)
                if st.incrementBy then scanExpr(st.incrementBy) end
            elseif k == Kind.AssignmentStatement then
                for _, l in ipairs(st.lhs) do
                    if l.kind == Kind.AssignmentVariable and l.symbol.name == "v15"
                        and not seen[l.symbol] then seen[l.symbol] = true n = n + 1 end
                    if l.kind == Kind.AssignmentIndexing then
                        scanExpr(l.base) scanExpr(l.index)
                    end
                end
                for _, r in ipairs(st.rhs) do scanExpr(r) end
            elseif k == Kind.FunctionCallStatement then
                scanExpr(st.base) for _, a in ipairs(st.args or {}) do scanExpr(a) end
            elseif k == Kind.LocalVariableDeclaration then
                for _, s in ipairs(st.symbols or {}) do
                    if s.name == "v15" and not seen[s] then seen[s] = true n = n + 1 end
                end
                for _, x in ipairs(st.expressions or {}) do scanExpr(x) end
            elseif k == Kind.IfStatement then
                scanExpr(st.condition)
                for _, ei in ipairs(st.elseifs or {}) do scanExpr(ei.condition) end
            elseif k == Kind.WhileStatement or k == Kind.RepeatStatement then
                scanExpr(st.condition)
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
                if type(b) == "table" and b.statements then walk(b.statements) end
            end
            -- literals
            local lits = {}
            local function findL(e)
                if type(e) ~= "table" or not e.kind then return end
                if e.kind == Kind.FunctionLiteralExpression then
                    lits[#lits + 1] = e return
                end
                if e.kind == Kind.FunctionCallExpression then
                    findL(e.base) for _, a in ipairs(e.args or {}) do findL(a) end
                elseif e.kind == Kind.IndexExpression then
                    findL(e.base) findL(e.index)
                else
                    for _, fl in ipairs({ "lhs", "rhs", "condition", "value",
                        "true_value", "false_value" }) do findL(e[fl]) end
                    if e.expressions then for _, x in ipairs(e.expressions) do findL(x) end end
                end
            end
            if k == Kind.AssignmentStatement then
                for _, r in ipairs(st.rhs) do findL(r) end
            elseif k == Kind.FunctionCallStatement then
                findL(st.base) for _, a in ipairs(st.args or {}) do findL(a) end
            elseif k == Kind.LocalVariableDeclaration then
                for _, x in ipairs(st.expressions or {}) do findL(x) end
            end
            for _, lit in ipairs(lits) do
                if lit.body and lit.body.statements then walk(lit.body.statements) end
            end
        end
    end
    walk(list)
    return n
end

print("parse: v15 symbols = " .. countV15(stats))

local Compact = require("compact")
local function freshBody()
    local a2 = Parser:new({LuaVersion = Enums.LuaVersion.Lua51}):parse(src, inputPath)
    return a2.body.statements[1].body.statements, a2
end

-- env vars must be set before lua starts; accept them from the command line
local noP01 = os.getenv("PROBE_NO_P01")
local noP2 = os.getenv("PROBE_NO_P2")
if noP01 then
    local b = freshBody()
    Compact.compactList(b, { closureReads = {} }, nil, false)
    print("P0P1-off: v15 symbols = " .. countV15(b))
elseif noP2 then
    local b = freshBody()
    Compact.compactList(b, { closureReads = {} }, nil, false)
    print("P2-off: v15 symbols = " .. countV15(b))
else
    local a2 = Parser:new({LuaVersion = Enums.LuaVersion.Lua51}):parse(src, inputPath)
    local stats2 = a2.body.statements
    Compact.compactVM(stats2)
    -- count on the WHOLE tree (v15 reads at any depth)
    print("after full compactVM: v15 symbols = " .. countV15(stats2))
    local addr = function(s) return tostring(s):match("0x%x+") or "?" end
    -- list every v15 symbol with where it appears
    local seen = {}
    local KindL = Ast.AstKind
    local function note(sym, where)
        if sym and sym.name == "v15" and not seen[sym] then
            seen[sym] = true
            print("  v15@" .. addr(sym) .. " first seen: " .. where)
        end
    end
    local function walkL(list, where)
        for _, st in ipairs(list) do
            if st.kind == KindL.ForStatement then
                note(st.symbol, where .. "/forheader")
                walkL(st.body.statements or {}, where .. "/forbody")
            elseif st.kind == KindL.LocalVariableDeclaration then
                for _, s in ipairs(st.symbols or {}) do note(s, where .. "/decl") end
                walkL((st.expressions or {}), where) -- no stmts in exprs
            elseif st.kind == KindL.LocalFunctionDeclaration then
                walkL(st.body.statements or {}, where .. "/fn")
            elseif st.kind == KindL.IfStatement then
                walkL(st.body.statements or {}, where .. "/then")
                for _, ei in ipairs(st.elseifs or {}) do
                    walkL(ei.body.statements or {}, where .. "/ei")
                end
                if st.elsebody then walkL(st.elsebody.statements or {}, where .. "/else") end
            elseif st.kind == KindL.WhileStatement or st.kind == KindL.RepeatStatement
                or st.kind == KindL.DoStatement then
                walkL(st.body.statements or {}, where .. "/loop")
            end
        end
    end
    walkL(stats2, "root")
end
