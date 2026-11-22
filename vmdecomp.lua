-- deobf.lua: universal Prometheus deobfuscator entry point.
-- Usage: lua51 deobf.lua <input.lua> <output.lua> [--vm-only]

local scriptDir = debug.getinfo(1, "S").source:sub(2):match("(.*[/%\\])") or "./"
package.path = scriptDir .. "?.lua;" .. scriptDir .. "vm/?.lua;" .. package.path
local DL = require("dlib")
local Ast = DL.Ast
local Kind = DL.Kind
local VMD = require("vmdec")   -- runtime AST analysis + templates
local VMC = require("vmcode")  -- proto classification + decoding
local VME = require("vmemit")  -- bytecode decompiler

local inputPath, outputPath = arg[1], arg[2]
if not inputPath or not outputPath then
        print("usage: lua51 deobf.lua <input.lua> <output.lua>")
        os.exit(1)
end

local f = io.open(inputPath, "rb")
if not f then error("cannot open " .. inputPath) end
local source = f:read("*a")
f:close()

-- 1. parse
local ast = DL.Parser:new({ LuaVersion = DL.Enums.LuaVersion.Lua51 }):parse(
        source, DL.Source.internal("input", source))
print("[1] parsed ok")

-- 2. locate VM runtime (if any)
local runtimeLit = nil
DL.visitast(ast, function(node)
        if runtimeLit then return end
        if node.kind == Kind.FunctionLiteralExpression then
                local r = VMD.analyzeRuntime(node)
                if r then runtimeLit = node end
        end
end, nil, nil)

if not runtimeLit then
        print("[2] no VM runtime detected")
        os.exit(2)
end
print("[2] VM runtime located")

-- 3. opcode templates + semantic map
local templates = VMD.loadTemplates(os.getenv("PROM_SRC") or (scriptDir .. "prometheus-src"))
local analysis = VMD.analyzeRuntime(runtimeLit)
local opMap = VMD.buildOpcodeMap(analysis.leaves, templates)
local nOps = 0
for _ in pairs(opMap) do nOps = nOps + 1 end
print("[3] opcode semantics recovered (" .. nOps .. " opcodes), slots: " ..
        table.concat(analysis.slots, ","))

-- 4. dynamic capture of the proto graph
local cap, ok, err = DL.captureVmData(source)
if not cap or not cap.tables then
        error("failed to capture VM data: " .. tostring(err))
end
print("[4] captured proto graph: " .. tostring(cap.count) .. " tables, root=" .. tostring(cap.root))

-- 5. classify + normalize protos
local graph = cap.tables
-- root: graph[cap.root] is the wrapper { [1] = rootProto }
local rootWrapper = graph[cap.root]
if not rootWrapper then error("root table missing") end
local rootProto = rootWrapper[1] or rootWrapper

local protos, fields = VMC.classify(graph)
print("[5] classified " .. #protos .. " protos; fields known")

local slots = analysis.slots

local function normalizeProto(p)
        local children = {}
        for i, c in ipairs(p[fields.children] or {}) do
                children[i] = normalizeProto(c)
        end
        local params = {}
        for i, pr in ipairs(p[fields.params] or {}) do
                params[i] = pr
        end
        local code = {}
        for i, enc in ipairs(p[fields.code]) do
                local id = enc[1]
                local sem = opMap[id]
                if type(sem) == "table" then sem = sem[1] end
                if not sem then
                        error("unknown opcode id " .. tostring(id) .. " at instruction " .. i)
                end
                code[i] = {
                        op = sem,
                        a = enc[slots[1]],
                        b = enc[slots[2]],
                        c = enc[slots[3]],
                        d = enc[slots[4]],
                }
        end
        return {
                code = code,
                constants = p[fields.constants] or {},
                params = params,
                vararg = p[fields.vararg] == true,
                captures = p[fields.captures] or {},
                maxRegister = p[fields.maxRegister],
                children = children,
        }
end

local normFields = { code = "code", constants = "constants", params = "params",
        vararg = "vararg", captures = "captures", children = "children", maxRegister = "maxRegister" }
local normRoot = normalizeProto(rootProto)
do
        local parts = {}
        for name, k in pairs(fields) do parts[#parts+1] = name .. "=" .. tostring(k) end
        print("[5] fields: " .. table.concat(parts, ", "))
        print("[5] root children: " .. tostring(#normRoot.children) .. ", code len: " .. tostring(#normRoot.code))
end
print("[5] normalized proto tree")

-- 5b. vararg repair: any proto containing a VARARG instruction must be
-- vararg. A misclassified randomized boolean key would otherwise emit `...`
-- inside a non-vararg function, which does not even load.
local function fixVararg(p)
        for _, ins in ipairs(p.code or {}) do
                if ins.op == "VARARG" then p.vararg = true break end
        end
        for _, c in ipairs(p.children or {}) do fixVararg(c) end
end
fixVararg(normRoot)
print("[5b] vararg repair done; root vararg=" .. tostring(normRoot.vararg))

-- 5c. vararg param repair (AST level): any decompiled function whose body
-- uses `...` must have a vararg parameter. Covers ARGS/VARARG reads missed
-- by the flag-based repair (randomized-key misclassification).
local function repairVarargParams(stats)
        for _, st in ipairs(stats) do
                local function walk(node)
                        if type(node) ~= "table" then return end
                        if node.kind == "FunctionLiteralExpression" then
                                local usesVararg = false
                                local function scanVararg(n2)
                                        if type(n2) ~= "table" then return end
                                        if n2.kind == "FunctionLiteralExpression" then return end
                                        if n2.kind == "VarargExpression" then usesVararg = true end
                                        for k2, v2 in pairs(n2) do
                                                if k2 ~= "kind" and type(v2) == "table" then
                                                        if v2.kind then scanVararg(v2)
                                                        else
                                                                for _, item in ipairs(v2) do
                                                                        if type(item) == "table" then scanVararg(item) end
                                                                end
                                                        end
                                                end
                                        end
                                end
                                scanVararg(node.body)
                                local hasVa = false
                                for _, a in ipairs(node.args or {}) do
                                        if a.kind == "VarargExpression" then hasVa = true end
                                end
                                if usesVararg and not hasVa then
                                        node.args[#node.args + 1] = Ast.VarargExpression()
                                end
                                for _, s2 in ipairs(node.body and node.body.statements or {}) do walk(s2) end
                        else
                                for k2, v2 in pairs(node) do
                                        if k2 ~= "kind" and type(v2) == "table" then
                                                if v2.kind then walk(v2)
                                                else
                                                        for _, item in ipairs(v2) do
                                                                if type(item) == "table" then walk(item) end
                                                        end
                                                end
                                        end
                                end
                        end
                end
                walk(st)
        end
end

-- 6. decompile root
local rootDec = VME.decompileProto(normRoot, normFields, {})
print("[6] root decompiled in " .. rootDec.mode .. " mode")

-- 6b. nil-slot guard: a nil expression node (as a list hole OR as a missing
-- operand of a unary/binary expression) crashes the unparser's binding
-- analysis. Find them, replace with nil literals, and log the locations.
local guardFixed = {}
local REQ = {
        AddExpression = {"lhs","rhs"}, SubExpression = {"lhs","rhs"},
        MulExpression = {"lhs","rhs"}, DivExpression = {"lhs","rhs"},
        ModExpression = {"lhs","rhs"}, PowExpression = {"lhs","rhs"},
        StrCatExpression = {"lhs","rhs"}, LessThanExpression = {"lhs","rhs"},
        LessThanOrEqualsExpression = {"lhs","rhs"}, GreaterThanExpression = {"lhs","rhs"},
        GreaterThanOrEqualsExpression = {"lhs","rhs"}, EqualsExpression = {"lhs","rhs"},
        NotEqualsExpression = {"lhs","rhs"}, AndExpression = {"lhs","rhs"},
        OrExpression = {"lhs","rhs"}, NotExpression = {"rhs"},
        NegateExpression = {"rhs"}, LenExpression = {"rhs"},
        IndexExpression = {"base","index"}, AssignmentIndexing = {"base","index"},
        FunctionCallExpression = {"base"}, PassSelfFunctionCallExpression = {"base"},
        TableEntry = {"value"}, KeyedTableEntry = {"key","value"},
        IfStatement = {"condition"}, WhileStatement = {"condition"},
        RepeatStatement = {"condition"},
        IfElseExpression = {"condition","true_value","false_value"},
        ForStatement = {"initialValue","finalValue"},
}
local function guardScan(node, path, depth)
        if type(node) ~= "table" or depth > 40 then return end
        if #path > 140 then path = path .. "/..." end
        local req = node.kind and REQ[node.kind]
        if req then
                for _, field in ipairs(req) do
                        if rawget(node, field) == nil then
                                node[field] = Ast.NilExpression()
                                guardFixed[#guardFixed + 1] = string.format("%s missing %s in %s",
                                        path, field, tostring(node.kind))
                        end
                end
        end
        for _, field in ipairs({ "args", "expressions", "rhs", "lhs", "entries",
                "elseifs", "statements" }) do
                local list = rawget(node, field)
                if type(list) == "table" then
                        for i = 1, 4096 do
                                local item = list[i]
                                if item == nil then
                                        local anyLater = false
                                        for j = i + 1, i + 256 do
                                                if list[j] ~= nil then anyLater = true break end
                                        end
                                        if not anyLater then break end
                                        list[i] = Ast.NilExpression()
                                        guardFixed[#guardFixed + 1] = string.format("%s %s[%d] in %s",
                                                path, field, i, tostring(node.kind))
                                else
                                        guardScan(item, path .. "/" .. field .. i, depth + 1)
                                end
                        end
                end
        end
        for _, field in ipairs({ "base", "index", "condition", "value", "key",
                "initialValue", "finalValue", "incrementBy", "true_value", "false_value",
                "elsebody", "body", "lhs", "rhs" }) do
                local child = rawget(node, field)
                if type(child) == "table" then
                        if child.kind == nil and child.condition == nil and child.value == nil
                                and child.statements == nil and next(child) ~= nil and rawget(child, 1) == nil then
                                -- kind-less wrapper (e.g. elseif branch): scan its fields too
                                for k2, v2 in pairs(child) do
                                        if type(v2) == "table" then
                                                guardScan(v2, path .. "/" .. field .. "." .. tostring(k2), depth + 1)
                                        end
                                end
                        else
                                guardScan(child, path .. "/" .. field, depth + 1)
                        end
                end
        end
end
guardScan({ kind = "Block", statements = rootDec.statements }, "root", 0)
for _, m in ipairs(guardFixed) do print("[6b] nil-slot fixed: " .. m) end

-- 6c. lower IfElseExpression (LuaU-only) into an if/else IIFE so the Lua51
-- unparser accepts it. Bottom-up: children first, then the node itself.
local lowerCount = 0
local function lowerIfElse(node, depth)
        if type(node) ~= "table" or depth > 60 then return end
        for _, field in ipairs({ "args", "expressions", "rhs", "lhs", "entries",
                "elseifs", "statements" }) do
                local list = rawget(node, field)
                if type(list) == "table" then
                        for i = 1, 4096 do
                                if type(list[i]) == "table" then lowerIfElse(list[i], depth + 1) end
                        end
                end
        end
        for _, field in ipairs({ "base", "index", "condition", "value", "key",
                "initialValue", "finalValue", "incrementBy", "true_value", "false_value",
                "elsebody", "body", "lhs", "rhs" }) do
                local child = rawget(node, field)
                if type(child) == "table" then lowerIfElse(child, depth + 1) end
        end
        if node.kind == "IfElseExpression" then
                local cond = rawget(node, "condition")
                local tv = rawget(node, "true_value") or Ast.NilExpression()
                local fv = rawget(node, "false_value") or Ast.NilExpression()
                local iife = Ast.FunctionCallExpression(
                        Ast.FunctionLiteralExpression({}, Ast.Block({
                                Ast.IfStatement(cond,
                                        Ast.Block({ Ast.ReturnStatement({ tv }) }),
                                        {}, Ast.Block({ Ast.ReturnStatement({ fv }) })),
                        })), {})
                for k2 in pairs(node) do rawset(node, k2, nil) end
                for k2, v2 in pairs(iife) do rawset(node, k2, v2) end
                lowerCount = lowerCount + 1
        end
end
lowerIfElse({ kind = "Block", statements = rootDec.statements }, 0)
if lowerCount > 0 then print("[6c] lowered " .. lowerCount .. " IfElseExpression(s) to if/else IIFE") end

repairVarargParams(rootDec.statements)
print("[5c] vararg param repair done")

-- 6d. compaction: fold register soup into readable expressions
if not os.getenv("DEOB_NO_COMPACT") then
        local okC, errC = pcall(function()
                local Compact = require("compact")
                Compact.compactVM(rootDec.statements, true) -- raw emitter output
        end)
        print("[6d] compact " .. (okC and "ok" or ("FAILED: " .. tostring(errC))))
end

-- 7. build output AST: local main = function(...) ... end; main(...)
local args = {}
for _, e in ipairs(rootDec.argExprs or {}) do args[#args + 1] = e end
if rootDec.vararg then args[#args + 1] = Ast.VarargExpression() end

local mainSym = Ast.LocalSymbol("main")
local fnLit = Ast.FunctionLiteralExpression(args, Ast.Block(rootDec.statements))
local outAst = Ast.TopNode(Ast.Block({
        Ast.LocalFunctionDeclaration(mainSym, args, Ast.Block(rootDec.statements)),
        Ast.FunctionCallStatement(Ast.VariableExpression(mainSym), {}),
}))

-- 8. unparse
local okUp, out = xpcall(function() return DL.unparsePretty(outAst) end,
        function(e) return debug.traceback(e, 2) end)
if not okUp then
        io.stderr:write("[unparse error] " .. tostring(out) .. "\n")
        if os.getenv("DBG_LEAK") then
                pcall(function()
                        -- find VariableExpressions referencing symbols not active
                        -- in their lexical scope; report the statement path
                        local active = {}
                        local savedStack = {}
                        local function push() savedStack[#savedStack+1] = active; local nw = {}; for k, v in pairs(active) do nw[k] = v end; active = nw end
                        local function pop() active = savedStack[#savedStack]; savedStack[#savedStack] = nil end
                        local function declareAll(st)
                                if st.kind == "LocalVariableDeclaration" then
                                        for _, s2 in ipairs(st.symbols or {}) do active[s2] = true end
                                elseif st.kind == "ForStatement" then
                                        if st.symbol then active[st.symbol] = true end
                                elseif st.kind == "ForInStatement" then
                                        for _, s2 in ipairs(st.symbols or {}) do active[s2] = true end
                                elseif st.kind == "LocalFunctionDeclaration" then
                                        active[st.symbol] = true
                                        for _, s2 in ipairs(st.args or {}) do active[s2] = true end
                                end
                        end
                        local function checkExpr(e, path)
                                if type(e) ~= "table" or not e.kind then return end
                                if (e.kind == "VariableExpression" or e.kind == "AssignmentVariable")
                                        and e.symbol and not active[e.symbol] then
                                        io.stderr:write("[leak] " .. path .. " symbol=" ..
                                                tostring(e.symbol.name) .. " ptr=" ..
                                                tostring(e.symbol):match("0x%x+") .. "\n")
                                end
                                for _, f in ipairs({ "lhs", "rhs", "base", "index", "condition",
                                        "true_value", "false_value", "initialValue", "finalValue",
                                        "incrementBy" }) do
                                        local c = e[f]
                                        if type(c) == "table" then
                                                if c.kind then checkExpr(c, path .. "/" .. f)
                                                else
                                                        for _, it in ipairs(c) do
                                                                if type(it) == "table" and it.kind then
                                                                        checkExpr(it, path .. "/" .. f)
                                                                end
                                                        end
                                                end
                                        end
                                end
                                for _, f in ipairs({ "args", "expressions" }) do
                                        for _, it in ipairs(e[f] or {}) do
                                                if type(it) == "table" and it.kind then
                                                        checkExpr(it, path .. "/" .. f)
                                                end
                                        end
                                end
                        end
                        local function checkStat(st, path)
                                declareAll(st)
                                for _, f in ipairs({ "lhs", "rhs", "base", "index", "condition",
                                        "true_value", "false_value", "initialValue", "finalValue",
                                        "incrementBy" }) do
                                        local c = st[f]
                                        if type(c) == "table" then
                                                if c.kind then checkExpr(c, path .. "/" .. f)
                                                else
                                                        for _, it in ipairs(c) do
                                                                if type(it) == "table" and it.kind then
                                                                        checkExpr(it, path .. "/" .. f)
                                                                end
                                                        end
                                                end
                                        end
                                end
                                for _, f in ipairs({ "args", "expressions" }) do
                                        for _, it in ipairs(st[f] or {}) do
                                                if type(it) == "table" and it.kind then
                                                        checkExpr(it, path .. "/" .. f)
                                                end
                                        end
                                end
                                if st.kind == "IfStatement" then
                                        checkExpr(st.condition, path .. "/cond")
                                        if st.body then
                                                push()
                                                for _, s2 in ipairs(st.body.statements or {}) do checkStat(s2, path .. "/then") end
                                                pop()
                                        end
                                        for ei, e2 in ipairs(st.elseifs or {}) do
                                                checkExpr(e2.condition, path .. "/elseif" .. ei .. "/cond")
                                                push()
                                                for _, s2 in ipairs(e2.body.statements or {}) do checkStat(s2, path .. "/elseif" .. ei) end
                                                pop()
                                        end
                                        if st.elsebody then
                                                push()
                                                for _, s2 in ipairs(st.elsebody.statements or {}) do checkStat(s2, path .. "/else") end
                                                pop()
                                        end
                                        return
                                end
                                local sub = st.body and st.body.statements
                                if sub then
                                        push()
                                        for _, s2 in ipairs(sub) do checkStat(s2, path .. "/body") end
                                        pop()
                                end
                        end
                        -- predeclare the root local list first
                        for _, st in ipairs(rootDec.statements) do
                                if st.kind == "LocalVariableDeclaration" then
                                        for _, s2 in ipairs(st.symbols or {}) do active[s2] = true end
                                end
                        end
                        for i, st in ipairs(rootDec.statements) do
                                if st.kind == "ForStatement" and st.symbol then
                                        io.stderr:write("[for] stmt" .. i .. " control=" ..
                                                tostring(st.symbol.name) .. " ptr=" ..
                                                tostring(st.symbol):match("0x%x+") .. "\n")
                                end
                                checkStat(st, "root/stmt" .. i)
                        end
                end)
        end
        os.exit(1)
end
local of = io.open(outputPath, "wb")
of:write(out)
of:close()
print("[7] wrote " .. outputPath .. " (" .. #out .. " bytes)")
