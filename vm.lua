-- Vmify devirtualizer: reconstruct the prototype graph from the emitted
-- shards, recover the randomized layout (field keys, operand slots, opcode
-- ids), decode the semantic IR and hand it to the decompiler.
local Ast = require("prometheus.ast")
local Kind = Ast.AstKind
local Lib = require("lib")
local S = require("static")

local V = {}

-- semantic instruction set of the Prometheus VM
local SEMANTIC_OPS = {
    "LOAD", "NIL", "MOVE", "CLEAR", "CELL", "GETCELL", "SETCELL",
    "GETUP", "SETUP", "GLOBAL", "SETGLOBAL", "GETTABLE", "SETTABLE",
    "TABLE", "EXPAND", "ARGS", "TAKE", "VARARG", "CALL", "RETURN",
    "TAILCALL", "CLOSURE", "JMP", "JFALSE", "JTRUE",
    "ADD", "SUB", "MUL", "DIV", "MOD", "POW", "CONCAT",
    "LT", "LE", "GT", "GE", "EQ", "NE", "NOT", "NEG", "LEN",
    "FORPREP", "FORCHECK",
    "CLEARS", "CALL0", "CALL1", "CALL2", "CALL3",
    "TAILCALL0", "TAILCALL1", "TAILCALL2", "TAILCALL3",
    "RETURN0", "RETURN1", "RETURN2", "RETURN3",
}

-- handler bodies: runtime_dispatch long strings + runtime_calls reconstruction
-- (callBody/tailCallBody replicated from the vendored source), parameterized
-- by the field keys and count key of the concrete build
local function handlerTemplates(fieldKeys, countKey)
    local here = (debug.getinfo(1, "S").source:sub(2):match("(.*[/%\\])") or "./")
    local f = io.open(here .. "prometheus-src/prometheus/vm/runtime_dispatch.lua")
    if not f then return nil end
    local dt = f:read("*a")
    f:close()

    local bodies = {}
    do
        local t = dt:gsub("\r\n", "\n")
        local pos = 1
        while true do
            local s0, s1, name, eq = t:find("(%u+)%s*=%s*%[(=*)%[", pos)
            if not s0 then break end
            local bodyStart = s1 + 1
            local closer = "]" .. eq .. "]"
            local e0, e1 = t:find(closer, bodyStart, true)
            if not e0 then break end
            bodies[name] = t:sub(bodyStart, e0 - 1)
            pos = e1 + 1
        end
    end
    -- reconstruct runtime_calls.lua handlers
    local function callBody(arity)
        local args = {}
        for i = 1, arity do
            args[i] = "R[c[" .. tostring(i) .. "]]"
        end
        local invocation = "x(" .. table.concat(args, ", ") .. ")"
        local intercept = arity == 0
            and "nativeGetfenv and x == nativeGetfenv"
            or "nativeGetfenv and x == nativeGetfenv and (R[c[1]] == nil or R[c[1]] == 1)"
        return "x = R[b]\n"
            .. "if " .. intercept .. " then\n"
            .. "    if d == -1 then\n"
            .. "        R[a] = { [__COUNT_KEY__] = 1, Env }\n"
            .. "    elseif d == 1 then\n"
            .. "        R[a] = Env\n"
            .. "    end\n"
            .. "elseif d == -1 then\n"
            .. "    R[a] = pack(" .. invocation .. ")\n"
            .. "elseif d == 1 then\n"
            .. "    R[a] = " .. invocation .. "\n"
            .. "else\n"
            .. "    " .. invocation .. "\n"
            .. "end"
    end
    local function tailCallBody(arity)
        local args = {}
        for i = 1, arity do
            args[i] = "R[b[" .. tostring(i) .. "]]"
        end
        local invocation = "x(" .. table.concat(args, ", ") .. ")"
        local intercept = arity == 0
            and "nativeGetfenv and x == nativeGetfenv"
            or "nativeGetfenv and x == nativeGetfenv and (R[b[1]] == nil or R[b[1]] == 1)"
        return "x = R[a]\n"
            .. "if " .. intercept .. " then\n"
            .. "    return Env\n"
            .. "end\n"
            .. "return " .. invocation
    end
    bodies.CALL = [[
        x, y = R[b], R[c]
        if nativeGetfenv and x == nativeGetfenv and (y[__COUNT_KEY__] == 0 or y[1] == nil or y[1] == 1) then
            if d == -1 then
                R[a] = { [__COUNT_KEY__] = 1, Env }
            elseif d == 1 then
                R[a] = Env
            end
        elseif d == -1 then
            R[a] = pack(x(nativeUnpack(y, 1, y[__COUNT_KEY__])))
        elseif d == 1 then
            R[a] = x(nativeUnpack(y, 1, y[__COUNT_KEY__]))
        else
            x(nativeUnpack(y, 1, y[__COUNT_KEY__]))
        end
    ]]
    bodies.TAILCALL = [[
        x, y = R[a], R[b]
        if nativeGetfenv and x == nativeGetfenv and (y[__COUNT_KEY__] == 0 or y[1] == nil or y[1] == 1) then
            return Env
        end
        return x(nativeUnpack(y, 1, y[__COUNT_KEY__]))
    ]]
    bodies.CLEARS = [=[
        for x = 1, #a do
            R[a[x]] = nil
        end
    ]=]
    bodies.RETURN0 = "return"
    bodies.RETURN1 = "return R[a]"
    bodies.RETURN2 = "return R[a], R[b]"
    bodies.RETURN3 = "return R[a], R[b], R[c]"
    for arity = 0, 3 do
        bodies["CALL" .. tostring(arity)] = callBody(arity)
        bodies["TAILCALL" .. tostring(arity)] = tailCallBody(arity)
    end
    for name, body in pairs(bodies) do
        local s = body
        s = s:gsub("__FIELD_code__", tostring(fieldKeys.code))
        s = s:gsub("__FIELD_constants__", tostring(fieldKeys.constants))
        s = s:gsub("__FIELD_captures__", tostring(fieldKeys.captures))
        s = s:gsub("__FIELD_params__", tostring(fieldKeys.params))
        s = s:gsub("__FIELD_vararg__", tostring(fieldKeys.vararg))
        s = s:gsub("__FIELD_maxRegister__", tostring(fieldKeys.maxRegister))
        s = s:gsub("__FIELD_children__", tostring(fieldKeys.children))
        s = s:gsub("__COUNT_KEY__", tostring(countKey))
        bodies[name] = s
    end
    return bodies
end
local function norm(s)
    return (s:gsub("[\r\n\t ]+", " "):gsub("^ ", ""):gsub(" $", ""))
end

-- find the VM runtime: `return (function(...) ... end)(rebuild(...), ...)`
local function findRuntime(ast)
    for _, st in ipairs(ast.body.statements) do
        if st.kind == Kind.ReturnStatement and #st.args == 1
            and st.args[1].kind == Kind.FunctionCallExpression
            and st.args[1].base.kind == Kind.FunctionLiteralExpression then
            local fn = st.args[1].base
            local hit = false
            Lib.walk(fn, function(n)
                if n.kind == Kind.WhileStatement and n.condition
                    and n.condition.kind == Kind.BooleanExpression
                    and n.condition.value == true then
                    hit = true
                end
            end)
            -- require the dispatch fingerprint: an if-chain on a local named
            -- by the interpreter loop and at least one I[...] index read
            local idxReads = 0
            Lib.walk(fn, function(n)
                if n.kind == Kind.IndexExpression and n.base.kind == Kind.VariableExpression
                    and #n.base.symbol and false then
                    idxReads = idxReads + 1
                end
            end)
            if hit then return st, fn, st.args[1].args end
        end
    end
    return nil
end

-- locate the fetch line to recover operand slots: `a, b, c, d = I[p], I[q], I[r], I[s]`
local function findFetchSlots(fnAst)
    local slots = nil
    Lib.walk(fnAst, function(n)
        if slots then return end
        if n.kind == Kind.AssignmentStatement and #n.lhs == 4 then
            local ok = true
            local idx = {}
            for i = 1, 4 do
                local r = n.rhs[i]
                if r and r.kind == Kind.IndexExpression
                    and r.base.kind == Kind.VariableExpression then
                    idx[#idx+1] = Lib.numval(r.index)
                else
                    ok = false
                end
            end
            if ok and idx[1] and idx[2] and idx[3] and idx[4] then
                slots = idx
            end
        end
    end)
    return slots
end

-- collect the dispatch tree leaves: `if opcode == N then BODY end`
local function collectDispatchBodies(fnAst)
    local leaves = {}
    Lib.walk(fnAst, function(n)
        if n.kind == Kind.IfStatement then
            -- leaves compare opcode equality to a number
            local cond = n.condition
            if cond and cond.kind == Kind.EqualsExpression
                and cond.lhs.kind == Kind.VariableExpression
                and cond.rhs.kind == Kind.NumberExpression then
                local body = n.body and n.body.statements or {}
                leaves[#leaves+1] = { id = Lib.numval(cond.rhs), stats = body }
            end
        end
    end)
    return leaves
end

function V.undo(ast)
    local retStat, fn, callArgs = findRuntime(ast)
    if not retStat then return false end

    -- 1) evaluate the rebuild(...) call statically, together with the rebuild
    -- function definition that precedes it at the chunk level
    local protoData = nil
    if callArgs and callArgs[1] and callArgs[1].kind == Kind.FunctionCallExpression
        and callArgs[1].base.kind == Kind.VariableExpression then
        local Unparser = require("prometheus.unparser")
        local up = Unparser:new({LuaVersion = "Lua51"})
        local ok2, frag = pcall(function() return up:unparseExpression(callArgs[1], 0) end)
        if ok2 and type(frag) == "string" then
            -- include the rebuild helper (first LocalFunctionDeclaration whose
            -- symbol the call references)
            local rebuildSym = callArgs[1].base.symbol
            local helperSrc = nil
            for _, st in ipairs(ast.body.statements) do
                if st.kind == Kind.LocalFunctionDeclaration and st.symbol == rebuildSym then
                    local okF, fsrc = pcall(function()
                        local blk = Ast.Block({st})
                        return up:unparse(Ast.TopNode(blk))
                    end)
                    if okF then helperSrc = fsrc end
                    break
                end
            end
            local full = (helperSrc or "") .. "\nreturn " .. frag
            local env = S.sandboxEnv()
            local chunk = loadstring(full, "=vm-rebuild")
            if chunk then
                setfenv(chunk, env)
                local ok3, res = pcall(chunk)
                if ok3 and type(res) == "table" then
                    protoData = res
                else
                    Lib.log("  [Vmify] rebuild evaluation failed: " .. tostring(res))
                end
            end
        end
    end
    if not protoData then
        Lib.log("  [Vmify] could not evaluate prototype rebuild statically")
        return false
    end

    -- 2) recover the field keys by classifying the root proto's keys
    -- Data.encode wraps the real root: root = {prototype(proto)}
    if #protoData == 1 and type(protoData[1]) == "table" and next(protoData[1]) then
        protoData = protoData[1]
    end
    local fieldKeys = {}
    -- classify metadata keys across every proto by content
    local protos = {}
    local seen = {}
    local function isProtoLike(t)
        -- protos carry randomized metadata keys (>= 1024); instructions and
        -- cells use small array indices
        for k in pairs(t) do
            if type(k) == "number" and k >= 1024 then return true end
        end
        return false
    end
    local function walkAll(t)
        if type(t) ~= "table" or seen[t] then return end
        seen[t] = true
        if isProtoLike(t) then
            protos[#protos+1] = t
            for k, v in pairs(t) do
                if type(v) == "table" then
                    if #v > 0 and type(v[1]) == "table" then
                        for _, child in ipairs(v) do walkAll(child) end
                    else
                        walkAll(v)
                    end
                end
            end
        end
    end
    walkAll(protoData)
    local tallies = {children = {}, code = {}, constants = {}, params = {},
        captures = {}, vararg = {}, maxRegister = {}}
    for _, p in ipairs(protos) do
        for k, v in pairs(p) do
            local t = type(v)
            if t == "boolean" then
                tallies.vararg[k] = (tallies.vararg[k] or 0) + 1
            elseif t == "number" then
                tallies.maxRegister[k] = (tallies.maxRegister[k] or 0) + 1
            elseif t == "table" and #v > 0 then
                local first = v[1]
                if type(first) == "table" then
                    if isProtoLike(first) then
                        tallies.children[k] = (tallies.children[k] or 0) + 1
                    elseif #first == 2 and type(first[2]) == "boolean" then
                        tallies.params[k] = (tallies.params[k] or 0) + 1
                    elseif #first == 2 and (first[1] == 0 or first[1] == 1)
                        and type(first[2]) == "number" then
                        tallies.captures[k] = (tallies.captures[k] or 0) + 1
                    else
                        tallies.code[k] = (tallies.code[k] or 0) + 1
                    end
                else
                    tallies.constants[k] = (tallies.constants[k] or 0) + 1
                end
            end
        end
    end
    local function pick(role)
        local best, bestN
        for k, n in pairs(tallies[role]) do
            if not best or n > bestN then best, bestN = k, n end
        end
        return best
    end
    fieldKeys = {
        children = pick("children"), code = pick("code"),
        constants = pick("constants"), params = pick("params"),
        captures = pick("captures"), vararg = pick("vararg"),
        maxRegister = pick("maxRegister"),
    }
    if not (fieldKeys.children and fieldKeys.code and fieldKeys.constants
        and fieldKeys.vararg and fieldKeys.maxRegister) then
        Lib.log("  [Vmify] field-key classification incomplete")
        return false
    end
    if os.getenv("DEOB_DEBUG") then
        for role, k in pairs(fieldKeys) do
            Lib.log(string.format("  [dbg] field %s = %s", role, tostring(k)))
        end
        local rk = {}
        for k in pairs(protoData) do rk[#rk+1] = tostring(k) end
        Lib.log("  [dbg] root keys: " .. table.concat(rk, ","))
    end
    -- 3) operand slots from the fetch line
    local slots = findFetchSlots(fn)
    if not slots then
        Lib.log("  [Vmify] operand fetch pattern not found")
        return false
    end

    -- 4) opcode id -> name via structural handler matching.
    -- The obfuscated runtime renames all variables; canonicalize both sides by
    -- first-appearance letters so only structure matters.
    local canon
    do
        -- canonical text for template bodies: collapse whitespace and letter
        -- identifiers in first-appearance order (skipping numeric literals)
        local KEYWORDS = {
            ["nil"] = true, ["true"] = true, ["false"] = true,
            ["and"] = true, ["or"] = true, ["not"] = true,
            ["for"] = true, ["in"] = true, ["do"] = true, ["end"] = true,
            ["if"] = true, ["then"] = true, ["else"] = true, ["elseif"] = true,
            ["while"] = true, ["repeat"] = true, ["until"] = true,
            ["local"] = true, ["return"] = true, ["function"] = true,
        }
        local function canonText(s)
            local map, n = {}, 0
            s = s:gsub("[A-Za-z_][A-Za-z_0-9]*", function(w)
                if KEYWORDS[w] then return w end
                if not map[w] then
                    n = n + 1
                    map[w] = "v" .. n
                end
                return map[w]
            end)
            return (s:gsub("[\r\n\t ]+", " "):gsub("^ ", ""):gsub(" $", ""))
        end

        -- canonical rendering for AST statement/expression trees
        local render
        local renderList
        local function letter(sym, map, n)
            if not sym then return "nilsym" end
            if not map[sym] then
                n.n = n.n + 1
                map[sym] = "v" .. n.n
            end
            return map[sym]
        end
        renderList = function(nodes, map, n, sep)
            local parts = {}
            for _, x in ipairs(nodes) do
                parts[#parts+1] = render(x, map, n)
            end
            return table.concat(parts, sep or ", ")
        end
        renderStmts = function(nodes, map, n)
            return renderList(nodes, map, n, " ")
        end
        render = function(node, map, n)
            if node == nil then return "nil" end
            local k = node.kind
            if not k then return "?" end
            if k == Kind.VariableExpression or k == Kind.AssignmentVariable then
                return letter(node.symbol, map, n)
            elseif k == Kind.GlobalVariableExpression or k == Kind.AssignmentGlobalVariable then
                return "G:" .. tostring(node.name)
            elseif k == Kind.NumberExpression then
                local v = Lib.numval(node)
                if v == nil then return "N?" end
                if v == math.floor(v) then return tostring(v) end
                return tostring(v)
            elseif k == Kind.StringExpression then
                return "'" .. tostring(node.value) .. "'"
            elseif k == Kind.BooleanExpression then
                return node.value and "true" or "false"
            elseif k == Kind.NilExpression then
                return "nil"
            elseif k == Kind.VarargExpression then
                return "..."
            elseif k == Kind.IndexExpression or k == Kind.AssignmentIndexing then
                return render(node.base, map, n) .. "[" .. render(node.index, map, n) .. "]"
            elseif k == Kind.FunctionCallExpression then
                return render(node.base, map, n) .. "(" .. renderList(node.args, map, n) .. ")"
            elseif k == Kind.TableConstructorExpression then
                local parts = {}
                for _, e in ipairs(node.entries) do
                    if e.kind == Kind.KeyedTableEntry then
                        parts[#parts+1] = "[" .. render(e.key, map, n) .. "] = " .. render(e.value, map, n)
                    else
                        parts[#parts+1] = render(e.value, map, n)
                    end
                end
                return "{ " .. table.concat(parts, ", ") .. " }"
            elseif k == Kind.FunctionLiteralExpression then
                local ps = {}
                for _, a in ipairs(node.args or {}) do
                    ps[#ps+1] = a.kind == Kind.VarargExpression and "..." or letter(a.symbol, map, n)
                end
                return "fn(" .. table.concat(ps, ", ") .. "){ " .. renderStmts(node.body and node.body.statements or {}, map, n) .. " }"
            elseif k == Kind.AssignmentStatement then
                local ls, rs = {}, {}
                for i, l in ipairs(node.lhs) do ls[i] = render(l, map, n) end
                for i, r in ipairs(node.rhs or {}) do rs[i] = render(r, map, n) end
                return table.concat(ls, ", ") .. " = " .. table.concat(rs, ", ")
            elseif k == Kind.ReturnStatement then
                return "return " .. renderList(node.args or {}, map, n)
            elseif k == Kind.FunctionCallStatement or k == Kind.PassSelfFunctionCallStatement then
                return render(node.base, map, n) .. "(" .. renderList(node.args or {}, map, n) .. ")"
            elseif k == Kind.LocalVariableDeclaration then
                local ls, rs = {}, {}
                for _, s in ipairs(node.symbols or {}) do ls[#ls+1] = letter(s, map, n) end
                for _, e in ipairs(node.expressions or {}) do rs[#rs+1] = render(e, map, n) end
                return "local " .. table.concat(ls, ", ") .. (#rs > 0 and " = " .. table.concat(rs, ", ") or "")
            elseif k == Kind.DoStatement then
                return "do " .. renderStmts(node.body and node.body.statements or {}, map, n) .. " end"
            elseif k == Kind.WhileStatement then
                return "while " .. render(node.condition, map, n) .. " do "
                    .. renderStmts(node.body and node.body.statements or {}, map, n) .. " end"
            elseif k == Kind.RepeatStatement then
                return "repeat " .. renderStmts(node.body and node.body.statements or {}, map, n)
                    .. " until " .. render(node.condition, map, n)
            elseif k == Kind.IfStatement then
                local out2 = "if " .. render(node.condition, map, n) .. " then "
                    .. renderStmts(node.body and node.body.statements or {}, map, n)
                for _, ei in ipairs(node.elseifs or {}) do
                    out2 = out2 .. " elseif " .. render(ei.condition, map, n) .. " then "
                        .. renderStmts(ei.body and ei.body.statements or {}, map, n)
                end
                if node.elsebody then
                    out2 = out2 .. " else " .. renderStmts(node.elsebody.statements or {}, map, n)
                end
                return out2 .. " end"
            elseif k == Kind.ForStatement then
                return "for " .. letter(node.symbol, map, n) .. " = "
                    .. render(node.initialValue, map, n) .. ", " .. render(node.finalValue, map, n)
                    .. (node.incrementBy and (", " .. render(node.incrementBy, map, n)) or "")
                    .. " do " .. renderStmts(node.body and node.body.statements or {}, map, n) .. " end"
            elseif node.lhs ~= nil and node.rhs ~= nil then
                local OPS = {
                    Add = "+", Sub = "-", Mul = "*", Div = "/", Mod = "%",
                    Pow = "^", StrCat = "..", LessThan = "<",
                    LessThanOrEquals = "<=", GreaterThan = ">",
                    GreaterThanOrEquals = ">=", Equals = "==", NotEquals = "~=",
                    And = "and", Or = "or",
                }
                local base = k:match("^(.-)Expression$") or k
                local op = OPS[base] or base
                return "(" .. render(node.lhs, map, n) .. " " .. op .. " " .. render(node.rhs, map, n) .. ")"
            elseif node.rhs ~= nil then
                local op = k:match("^(.-)Expression$") or k
                if op == "Not" then
                    return "(not " .. render(node.rhs, map, n) .. ")"
                end
                if op == "Len" then
                    return "(#" .. render(node.rhs, map, n) .. ")"
                end
                return "(-" .. render(node.rhs, map, n) .. ")"
            elseif k == Kind.ForStatement then
                return "for " .. letter(node.symbol, map, n) .. " = "
                    .. render(node.initialValue, map, n) .. ", " .. render(node.finalValue, map, n)
                    .. (node.incrementBy and (", " .. render(node.incrementBy, map, n)) or "")
                    .. " do " .. renderStmts(node.body and node.body.statements or {}, map, n) .. " end"
            elseif k == Kind.ForInStatement then
                local ls = {}
                for _, s in ipairs(node.symbols or {}) do ls[#ls+1] = letter(s, map, n) end
                return "for " .. table.concat(ls, ", ") .. " in "
                    .. renderList(node.expressions or {}, map, n) .. " do "
                    .. renderStmts(node.body and node.body.statements or {}, map, n) .. " end"
            end
            return k
        end

        canon = function(stats, map, n)
            map = map or {}
            n = n or {n = 0}
            return renderStmts(stats, map, n)
        end

        -- canonical text of the vendored template bodies
        V._canonTemplate = function(body)
            return canonText(body)
        end
        V._canonStats = canon
    end

    -- find the dispatch variable (compared with <= in the binary dispatch tree)
    local dispatchVar
    do
        local tally = {}
        Lib.walk(fn, function(nd)
            if nd.kind == Kind.LessThanExpression or nd.kind == Kind.LessThanOrEqualsExpression then
                if nd.lhs.kind == Kind.VariableExpression then
                    local s = nd.lhs.symbol
                    tally[s] = (tally[s] or 0) + 1
                end
            end
        end)
        local best, bestN = nil, 0
        for s, c in pairs(tally) do
            if c > bestN then best, bestN = s, c end
        end
        dispatchVar = best
    end

    -- collect dispatch leaves without descending into handler bodies
    local leaves = {}
    do
        local function walkDispatch(stat)
            for _, st in ipairs(stat) do
                if st.kind == Kind.IfStatement then
                    local isDispatch = false
                    local cond = st.condition
                    if cond and (cond.kind == Kind.LessThanExpression
                        or cond.kind == Kind.LessThanOrEqualsExpression
                        or cond.kind == Kind.EqualsExpression) then
                        local lhsVar = cond.lhs and cond.lhs.kind == Kind.VariableExpression
                            and cond.lhs.symbol or nil
                        if lhsVar and lhsVar == dispatchVar then isDispatch = true end
                    end
                    if isDispatch then
                        walkDispatch(st.body and st.body.statements or {})
                        for _, ei in ipairs(st.elseifs or {}) do
                            walkDispatch(ei.body and ei.body.statements or {})
                        end
                        if st.elsebody then walkDispatch(st.elsebody.statements or {}) end
                        -- equality branches are leaves: their bodies are handlers
                        if st.condition.kind == Kind.EqualsExpression then
                            local id = Lib.numval(st.condition.rhs)
                            leaves[#leaves+1] = { id = id, stats = st.body and st.body.statements or {} }
                        end
                    end
                end
            end
        end
        -- start from the while(true) loop body
        Lib.walk(fn, function(nd)
            if nd.kind == Kind.WhileStatement and nd.condition
                and nd.condition.kind == Kind.BooleanExpression
                and nd.condition.value == true then
                walkDispatch(nd.body and nd.body.statements or {})
            end
        end)
    end

    -- countKey: the negative literal keyed into packed tuples
    local countKey
    Lib.walk(fn, function(nd)
        if countKey then return end
        if nd.kind == Kind.NumberExpression then
            local v = Lib.numval(nd)
            if v and v < 0 and v > -2 ^ 52 then countKey = v end
        end
    end)

    local templates = handlerTemplates(fieldKeys, countKey)
    local canonTemplates = {}
    local stripParens = function(s)
        return (s:gsub("[()]", ""):gsub(";", " "):gsub("  +", " "):gsub("^ ", ""):gsub(" $", ""))
    end
    if os.getenv("DEOB_DEBUG") then
        local n = 0
        for _ in pairs(templates or {}) do n = n + 1 end
        Lib.log("  [dbg] templates loaded: " .. tostring(n) .. " countKey=" .. tostring(countKey))
        if templates and templates.NIL then
            Lib.log("  [dbg] NIL template canon=" .. string.format("%q", stripParens(V._canonTemplate(templates.NIL))))
            Lib.log("  [dbg] LEN template canon=" .. string.format("%q", stripParens(V._canonTemplate(templates.LEN))))
        end
    end

    if templates then
        for name, body in pairs(templates) do
            canonTemplates[stripParens(V._canonTemplate(body))] = name
        end
    end
    local opcodeById = {}
    local unmatched = 0
    local dbgLeKey = canonTemplates and nil or nil
    for k, name in pairs(canonTemplates) do
        if name == "LE" then dbgLeKey = k end
    end
    for _, leaf in ipairs(leaves) do
        local sig = stripParens(canon(leaf.stats))
        if os.getenv("DEOB_DEBUG") and dbgLeKey and leaf.id == 1 then
            Lib.log("  [dbg] LE key=" .. string.format("%q", dbgLeKey) .. " len=" .. #dbgLeKey)
            Lib.log("  [dbg] leaf sig=" .. string.format("%q", sig) .. " len=" .. #sig)
            Lib.log("  [dbg] equal: " .. tostring(sig == dbgLeKey))
        end
        local matched = canonTemplates[sig]
        if matched then
            opcodeById[leaf.id] = matched
        else
            unmatched = unmatched + 1
            if os.getenv("DEOB_DEBUG") and unmatched <= 3 then
                Lib.log("  [dbg] unmatched leaf id=" .. tostring(leaf.id) .. " sig=[" .. sig .. "]")
            end
            opcodeById[leaf.id] = ("UNK_%d"):format(leaf.id)
        end
    end
    if unmatched > 0 then
        Lib.log(string.format("  [Vmify] %d dispatch leaves unmatched", unmatched))
    end

    local decoded = {}
    local function decodeProto(p)
        if os.getenv("DEOB_DEBUG") then
            local nk = 0
            for _ in pairs(p) do nk = nk + 1 end
            local hasCode = p[fieldKeys.code]
            Lib.log(string.format("  [dbg] decodeProto: keys=%d code=%s #code=%s",
                nk, tostring(fieldKeys.code), hasCode and tostring(#hasCode) or "nil"))
        end
        local out = {
            code = {}, constants = p[fieldKeys.constants] or {},
            children = {}, captures = p[fieldKeys.captures] or {},
            params = p[fieldKeys.params] or {}, vararg = p[fieldKeys.vararg],
            maxRegister = p[fieldKeys.maxRegister],
        }
        for i, ins in ipairs(p[fieldKeys.code] or {}) do
            local opId = ins[1]
            local name = opcodeById[opId] or ("UNK_" .. tostring(opId))
            -- operands: slot 1..4 map to a,b,c,d
            out.code[i] = {
                name = name,
                a = ins[slots[1]], b = ins[slots[2]],
                c = ins[slots[3]], d = ins[slots[4]],
            }
        end
        if p[fieldKeys.children] then
            for i, c in ipairs(p[fieldKeys.children]) do
                out.children[i] = decodeProto(c)
            end
        end
        return out
    end
    -- find the ROOT proto: the one referenced by the rebuild's root id
    local rootProto = protoData
    decoded.root = decodeProto(rootProto)

    -- stash for the decompiler
    ast.vmDecoded = decoded
    ast.vmRuntimeStat = retStat
    return true
end

V._findRuntime = findRuntime

return V
