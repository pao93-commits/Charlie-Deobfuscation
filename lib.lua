-- deob lib: shared helpers for the Prometheus deobfuscator
local Ast = require("prometheus.ast")
local Kind = Ast.AstKind
local visitast = require("prometheus.visitast")

local function isVarNode(e)
    return type(e) == "table" and e.kind == Kind.VariableExpression
        and e.symbol ~= nil
end
local analyzeBindings = require("prometheus.bindinganalysis")

local Lib = {}

function Lib.log(msg)
    io.stderr:write(msg .. "\n")
end

-- number normalization: Prometheus NumberExpression.value may be a string
function Lib.numval(node)
    local v = node.value
    if type(v) == "number" then return v end
    if type(v) == "string" then
        local s = v:lower()
        if s:sub(1, 2) == "0b" then
            local r = 0
            for i = 3, #s do
                local c = s:sub(i, i)
                if c == "1" then r = r * 2 + 1
                elseif c == "0" then r = r * 2
                else return nil end
            end
            return r
        end
        return tonumber(v)
    end
    return nil
end

local function num(x) return Ast.NumberExpression(x) end

-- evaluate binary op with Lua 5.1 number semantics; returns value or nil
function Lib.evalBin(kind, l, r)
    if kind == Kind.AddExpression then return l + r end
    if kind == Kind.SubExpression then return l - r end
    if kind == Kind.MulExpression then return l * r end
    if kind == Kind.DivExpression then return l / r end
    if kind == Kind.ModExpression then return math.fmod(l, r) end
    if kind == Kind.PowExpression then return l ^ r end
    return nil
end

local ARITH = {}
for _, k in ipairs{"AddExpression","SubExpression","MulExpression","DivExpression","ModExpression","PowExpression"} do
    ARITH[k] = true
end
Lib.ARITH = ARITH

-- Safe constant folding pass over the whole AST.
-- Only folds pure literal arithmetic; never touches expressions with variables.
function Lib.foldConstants(ast)
    local count = 0
    local function isNum(node) return node.kind == Kind.NumberExpression end
    local function lit(node)
        if node.kind == Kind.NumberExpression then
            local v = Lib.numval(node)
            if v ~= nil then return v end
        end
        return nil
    end
    local function unaryOK(v)  -- reject non-finite results
        return v == v and v ~= math.huge and v ~= -math.huge
    end
    visitast(ast, nil, function(node)
        local k = node.kind
        if ARITH[k] and isNum(node.lhs) and isNum(node.rhs) then
            local l, r = lit(node.lhs), lit(node.rhs)
            if l and r then
                local ok, v = pcall(Lib.evalBin, k, l, r)
                if ok and unaryOK(v) then
                    count = count + 1
                    return num(v)
                end
            end
        elseif k == Kind.NegateExpression and isNum(node.rhs) then
            local v = lit(node.rhs)
            if v and unaryOK(-v) then count = count + 1; return num(-v) end
        elseif k == Kind.StrCatExpression and node.lhs.kind == Kind.StringExpression
            and node.rhs.kind == Kind.StringExpression then
            count = count + 1
            return Ast.StringExpression(node.lhs.value .. node.rhs.value)
        elseif k == Kind.IfElseExpression and node.condition.kind == Kind.BooleanExpression then
            count = count + 1
            return node.condition.value and node.true_value or node.false_value
        elseif k == Kind.AndExpression then
            -- and: if lhs is a false/nil literal -> lhs; can't fold true (rhs may be needed)
            if node.lhs.kind == Kind.NilExpression then count = count + 1; return node.lhs end
            if node.lhs.kind == Kind.BooleanExpression and node.lhs.value == false then
                count = count + 1; return node.lhs
            end
        elseif k == Kind.OrExpression then
            -- or: if lhs is a truthy literal -> lhs
            if node.lhs.kind == Kind.BooleanExpression and node.lhs.value == true then
                count = count + 1; return node.lhs
            end
        end
        return nil
    end)
    return count
end

-- collect all statements of a block, flattening nested do..end blocks created by steps
function Lib.flattenDo(block, depth)
    depth = depth or 0
    if depth > 64 then return end
    local out = {}
    for _, stat in ipairs(block.statements) do
        if stat.kind == Kind.DoStatement then
            Lib.flattenDo(stat.body, depth + 1)
            for _, s2 in ipairs(stat.body.statements) do out[#out+1] = s2 end
        else
            out[#out+1] = stat
        end
    end
    block.statements = out
end

-- rebuild an expression node from rewritten lhs/rhs, respecting arity:
-- unary kinds take only rhs; binary kinds take (lhs, rhs)
local UNARY_KINDS = {}
for _, k in ipairs{"NotExpression", "NegateExpression", "LenExpression"} do
    UNARY_KINDS[Kind[k]] = true
end
function Lib.rebuildExpr(e, l, r)
    local ctor = Ast[e.kind]
    if not ctor or type(ctor) ~= "function" then return e end
    if UNARY_KINDS[e.kind] then return ctor(r) end
    return ctor(l, r)
end

-- evaluate a pure Lua table-constructor AST into a Lua value (literals only)
function Lib.evalLiteral(node)
    local k = node.kind
    if k == Kind.NilExpression then return nil end
    if k == Kind.BooleanExpression then return node.value end
    if k == Kind.StringExpression then return node.value end
    if k == Kind.NumberExpression then
        return Lib.numval(node)
    end
    return nil, false
end

-- resolve the Cff string pool: `local T = {"s1","s2",...}` whose symbol is only
-- read via T[<literal>] -- replace every read with the literal and drop the decl
function Lib.resolveStringPool(ast)
    local stats = ast.body.statements
    local poolSym, poolIdx, poolTbl
    for i, st in ipairs(stats) do
        if st.kind == Kind.LocalVariableDeclaration and #st.symbols == 1
            and #st.expressions == 1
            and st.expressions[1].kind == Kind.TableConstructorExpression then
            local entries = st.expressions[1].entries
            if #entries > 0 then
                local allStr = true
                for _, e in ipairs(entries) do
                    if e.kind ~= Kind.TableEntry or e.value == nil
                        or e.value.kind ~= Kind.StringExpression then
                        allStr = false; break
                    end
                end
                if allStr then
                    poolSym, poolIdx = st.symbols[1], i
                    poolTbl = st.expressions[1]
                    break
                end
            end
        end
    end
    if not poolSym then return 0 end
    -- validate usage: only IndexExpression(pool, NumberLiteral) reads, no writes
    local reads, bad = 0, false
    visitast(ast, function(n)
        if n.kind == Kind.AssignmentStatement then
            for _, l in ipairs(n.lhs) do
                if l.kind == Kind.AssignmentVariable and l.symbol == poolSym then bad = true end
                if l.kind == Kind.AssignmentIndexing and l.base.kind == Kind.VariableExpression
                    and l.base.symbol == poolSym then bad = true end
            end
        elseif n.kind == Kind.LocalFunctionDeclaration and n.symbol == poolSym then
            bad = true
        end
    end)
    if bad then return 0 end
    local bareVars = 0
    visitast(ast, function(n)
        if n.kind == Kind.IndexExpression and n.base.kind == Kind.VariableExpression
            and n.base.symbol == poolSym then
            if n.index.kind ~= Kind.NumberExpression then bad = true end
            reads = reads + 1
        elseif n.kind == Kind.VariableExpression and n.symbol == poolSym then
            bareVars = bareVars + 1
        end
    end)
    -- every VariableExpression(pool) must be the base of an IndexExpression
    if bad or reads == 0 or bareVars ~= reads then return 0 end
    local values = {}
    for _, e in ipairs(poolTbl.entries) do values[#values+1] = e.value.value end
    local replaced = 0
    visitast(ast, nil, function(n)
        if n.kind == Kind.IndexExpression and n.base.kind == Kind.VariableExpression
            and n.base.symbol == poolSym and n.index.kind == Kind.NumberExpression then
            local i = Lib.numval(n.index)
            local v = i and values[i]
            if v ~= nil then
                replaced = replaced + 1
                return Ast.StringExpression(v)
            end
        end
        return nil
    end)
    if replaced ~= reads then return 0 end
    stats[poolIdx] = Ast.NopStatement()
    return replaced
end

-- generic structural walker: works on any node, no binding assumptions
local EXPR_CHILD_FIELDS = {"lhs","rhs","base","index","condition","true_value","false_value","value"}
local walkSeen
local function walkNode(node, cb)
    if type(node) ~= "table" then return end
    -- accept bare arrays of nodes (e.g. statement lists) as walk roots
    if node.kind == nil and node.statements == nil and #node > 0 then
        local isArray = true
        for _, item in ipairs(node) do
            if type(item) ~= "table" or (item.kind == nil and item.statements == nil) then
                isArray = false; break
            end
        end
        if isArray then
            if walkSeen[node] then return end
            walkSeen[node] = true
            for _, item in ipairs(node) do walkNode(item, cb) end
            return
        end
    end
    if walkSeen[node] then return end
    walkSeen[node] = true
    if type(node.kind) == "string" then cb(node) end
    if node.kind == Kind.Block or (node.statements and type(node.statements) == "table") then
        for _, st in ipairs(node.statements or {}) do walkNode(st, cb) end
    end
    if node.kind == Kind.IfStatement then
        for _, ei in ipairs(node.elseifs or {}) do walkNode(ei.body, cb); walkNode(ei.condition, cb) end
        if node.elsebody then walkNode(node.elsebody, cb) end
    end
    if node.entries then
        for _, e in ipairs(node.entries) do
            if e.key then walkNode(e.key, cb) end
            walkNode(e.value, cb)
        end
    end
    for _, f in ipairs(EXPR_CHILD_FIELDS) do
        local c = node[f]
        if type(c) == "table" and type(c.kind) == "string" then walkNode(c, cb) end
    end
    for _, f in ipairs{"lhs", "rhs", "args", "expressions", "symbols"} do
        local c = node[f]
        if type(c) == "table" then
            for _, item in ipairs(c) do
                if type(item) == "table" and type(item.kind) == "string" then
                    walkNode(item, cb)
                end
            end
        end
    end
    if node.args then
        for _, a in ipairs(node.args) do
            if type(a) == "table" and a.kind then walkNode(a, cb) end
        end
    end
    if node.expressions then
        for _, a in ipairs(node.expressions) do walkNode(a, cb) end
    end
    if type(node.body) == "table" and node.body.statements then
        walkNode(node.body, cb)
    end
end
function Lib.walk(node, cb)
    local prev = walkSeen
    walkSeen = {}
    walkNode(node, cb)
    walkSeen = prev
end

-- Build a fresh copy of statement lists with bindings analyzed
function Lib.reanalyze(ast)
    analyzeBindings(ast)
    return ast
end

function Lib.isConstLiteral(node)
    local v = Lib.evalLiteral(node)
    return v ~= nil or node.kind == Kind.NilExpression
end

-- Unwrap `return (function(...) body end)(...)` chains (WrapInFunction step).
-- Returns number of unwraps.
function Lib.unwrapTopFunction(ast)
    local n = 0
    while true do
        local stats = ast.body.statements
        if #stats ~= 1 then break end
        local ret = stats[1]
        if ret.kind ~= Kind.ReturnStatement or #ret.args ~= 1 then break end
        local call = ret.args[1]
        if call.kind ~= Kind.FunctionCallExpression then break end
        local fn = call.base
        if fn.kind ~= Kind.FunctionLiteralExpression then break end
        -- require vararg function called with vararg (WrapInFunction shape)
        local args = call.args
        if #args ~= 1 or args[1].kind ~= Kind.VarargExpression then
            if #args ~= 0 then break end
        end
        if #fn.args > 1 then break end
        if #fn.args == 1 and fn.args[1].kind ~= Kind.VarargExpression then break end
        ast.body = fn.body
        n = n + 1
    end
    return n
end

-- Execute the encrypted string pool preamble in a sandbox and inline the
-- decoded values. Machine variants ship arbitrary decoders (custom base64,
-- LCG, byte shuffle, rotation); running the actual preamble is robust
-- against every variant because it is plain Lua over the stdlib.
-- Returns the number of inlined reads, or 0 when the shape is not matched.
function Lib.executeStringPool(ast)
    local stats = ast.body.statements

    -- 1. find the pool declaration: local x = { "s1", "s2", ... } (strings)
    local poolIdx, poolSym, poolTbl
    for i, st in ipairs(stats) do
        if st.kind == Kind.LocalVariableDeclaration and #st.symbols == 1
            and #st.expressions == 1
            and st.expressions[1].kind == Kind.TableConstructorExpression then
            local entries = st.expressions[1].entries
            local allStr = #entries > 0
            for _, e in ipairs(entries) do
                if e.kind ~= Kind.TableEntry or e.value == nil
                    or (e.value.kind ~= Kind.StringExpression
                        and e.value.kind ~= Kind.NumberExpression) then
                    allStr = false; break
                end
            end
            if allStr then
                poolIdx, poolSym, poolTbl = i, st.symbols[1], st.expressions[1]
                break
            end
        end
    end
    if not poolSym then return 0 end

    -- 2. find the pool reader: local function R(a) return pool[a + OFF] end
    local readerSym, readerOff, readerIdx
    for i, st in ipairs(stats) do
        if st.kind == Kind.LocalFunctionDeclaration and #st.args == 1 then
            local body = st.body and st.body.statements or {}
            if #body == 1 and body[1].kind == Kind.ReturnStatement
                and body[1].args[1] and body[1].args[1].kind == Kind.IndexExpression then
                local idx = body[1].args[1]
                if idx.base.kind == Kind.VariableExpression
                    and idx.base.symbol == poolSym then
                    local off = 0
                    local ii = idx.index
                    if ii.kind == Kind.NumberExpression then
                        off = 0 -- reader(a) = pool[a]; offset unused
                    elseif ii.kind == Kind.AddExpression
                        and isVarNode(ii.lhs) and ii.lhs.symbol == st.args[1].symbol
                        and ii.rhs.kind == Kind.NumberExpression then
                        off = Lib.numval(ii.rhs) or 0
                    elseif ii.kind == Kind.SubExpression
                        and isVarNode(ii.lhs) and ii.lhs.symbol == st.args[1].symbol
                        and ii.rhs.kind == Kind.NumberExpression then
                        off = -(Lib.numval(ii.rhs) or 0)
                    else
                        off = nil
                    end
                    if off ~= nil then
                        readerSym, readerOff, readerIdx = st.symbol, off, i
                        break
                    end
                end
            end
        end
    end

    -- 3. collect the preamble: consecutive statements from the pool decl that
    -- reference poolSym or region-locals AND whose runtime calls only hit
    -- stdlib globals (never region-local function values)
    local regionSyms = { [poolSym] = true }
    local regionNames = { [tostring(poolSym.name)] = true }
    -- dangerous statements run the MACHINE itself: they consume the chunk
    -- vararg (`select(l[4], ...)` in the dispatch call) or carry the big
    -- machinery closure. Preamble statements never do either.
    local function isMachineryScale(st)
        local bad = false
        Lib.walk(st, function(n)
            if n.kind == Kind.VarargExpression then bad = true end
            if n.kind == Kind.FunctionLiteralExpression and #n.args >= 3 then
                bad = true
            end
            if n.kind == Kind.AssignmentStatement and #n.lhs >= 8 then
                bad = true
            end
        end)
        return bad
    end
    local function touchesRegion(st)
        local hit = false
        Lib.walk(st, function(n)
            if hit then return end
            if n.kind == Kind.VariableExpression or n.kind == Kind.AssignmentVariable then
                if n.symbol and (regionSyms[n.symbol]
                    or regionNames[tostring(n.symbol.name)]) then
                    hit = true
                end
            elseif n.kind == Kind.IndexExpression or n.kind == Kind.AssignmentIndexing then
                if n.base and n.base.kind == Kind.VariableExpression
                    and n.base.symbol and (regionSyms[n.base.symbol]
                    or regionNames[tostring(n.base.symbol.name)]) then
                    hit = true
                end
            end
        end)
        return hit
    end
    -- dependency closure: repeatedly include statements that reference any
    -- region local (machine decoders may have been flattened to top level,
    -- so the preamble is no longer contiguous). Machinery-scale statements
    -- are never included; gaps inside the final range are filled so the
    -- executed chunk sees every local it references.
    local included = {}
    local maxInc = poolIdx
    for _ = 1, 8 do
        local changed = false
        for i = poolIdx + 1, #stats do
            if not included[i] and not isMachineryScale(stats[i])
                and touchesRegion(stats[i]) then
                included[i] = true
                maxInc = math.max(maxInc, i)
                changed = true
                local st = stats[i]
                if st.kind == Kind.LocalFunctionDeclaration then
                    regionSyms[st.symbol] = true
                    regionNames[tostring(st.symbol.name)] = true
                end
                if st.kind == Kind.LocalVariableDeclaration then
                    for _, s2 in ipairs(st.symbols or {}) do
                        regionSyms[s2] = true
                        regionNames[tostring(s2.name)] = true
                    end
                end
            end
        end
        if not changed then break end
    end
    local lastIdx = maxInc
    -- fill gaps: statements between poolIdx and lastIdx that were not pulled
    -- in by the closure (e.g. pure stdlib bindings) are still needed at
    -- runtime unless they are machinery scale
    for i = poolIdx + 1, lastIdx do
        if not included[i] and isMachineryScale(stats[i]) then
            -- the machinery sits inside the candidate range: refuse to
            -- execute through it
            lastIdx = i - 1
            break
        end
    end
    -- the reader must be inside the region
    if readerIdx and (readerIdx < poolIdx or readerIdx > lastIdx) then
        readerSym = nil
    end

    -- 4. run the region in a sandbox and capture EVERY top-level region
    -- local (the pool itself plus derived constant tables like
    -- `local l = { S(...), ... }` that the machinery reads)
    local regionLocals = {}
    do
        local seen = {}
        local function note(sym)
            if sym and not seen[sym] then
                seen[sym] = true
                regionLocals[#regionLocals + 1] = sym
            end
        end
        for i = poolIdx, lastIdx do
            local st = stats[i]
            if st.kind == Kind.LocalVariableDeclaration then
                for _, s2 in ipairs(st.symbols or {}) do note(s2) end
            elseif st.kind == Kind.LocalFunctionDeclaration then
                note(st.symbol)
            end
        end
    end
    local Up = require("prometheus.unparser")
    local Enums = require("prometheus.enums")
    local up = Up:new({ LuaVersion = Enums.LuaVersion.Lua51, PrettyPrint = false })
    local srcParts = {}
    for i = poolIdx, lastIdx do
        srcParts[#srcParts + 1] = up:unparseStatement(stats[i], 0)
    end
    local retNames = {}
    for _, s2 in ipairs(regionLocals) do
        retNames[#retNames + 1] = tostring(s2.name)
    end
    srcParts[#srcParts + 1] = "return " .. table.concat(retNames, ", ")
    local src = table.concat(srcParts, "\n")
    local chunk, cerr = loadstring(src, "pool_preamble")
    if not chunk then
        if os.getenv("DEOB_DEBUG") then
            io.stderr:write("[pool-exec] loadstring failed: " .. tostring(cerr)
                .. "\n--- src (lines 10-18) ---\n")
            local li = 0
            for line in src:gmatch("([^\n]*)\n") do
                li = li + 1
                if li >= 12 and li <= 16 then
                    io.stderr:write(li .. ": " .. line .. "\n")
                end
            end
            io.stderr:write("---\n")
        end
        return 0
    end
    local sandbox = setmetatable({}, {
        __index = function(_, k)
            local wl = { string = string, table = table, math = math,
                tostring = tostring, tonumber = tonumber, ipairs = ipairs,
                pairs = pairs, select = select, unpack = unpack,
                setmetatable = setmetatable, getmetatable = getmetatable,
                type = type, rawget = rawget, rawset = rawset,
                next = next, error = error, assert = assert, pcall = pcall }
            return wl[k]
        end,
    })
    local results = { pcall(setfenv(chunk, sandbox)) }
    if not results[1] then
        if os.getenv("DEOB_DEBUG") then
            io.stderr:write("[pool-exec] run failed: " .. tostring(results[2])
                .. "\n--- src ---\n" .. src:sub(1, 400) .. "\n---\n")
        end
        return 0
    end
    -- map symbol -> captured value
    local captured = {}
    for si, sym in ipairs(regionLocals) do
        captured[sym] = results[si + 1]
    end
    local pool = captured[poolSym]
    if type(pool) ~= "table" then
        if os.getenv("DEOB_DEBUG") then
            io.stderr:write("[pool-exec] pool capture is "
                .. type(pool) .. "\n")
        end
        return 0
    end
    if os.getenv("DEOB_DEBUG") then
        io.stderr:write("[pool-exec] region locals: " .. #regionLocals
            .. " lastIdx=" .. lastIdx .. " poolIdx=" .. poolIdx .. "\n")
        for _, sym in ipairs(regionLocals) do
            local v = captured[sym]
            local tv = type(v)
            io.stderr:write("  " .. tostring(sym.name) .. " = " .. tv)
            if tv == "table" then io.stderr:write(" (#" .. #v .. ")") end
            io.stderr:write("\n")
        end
    end

    -- 5. inline reads across the whole tree
    local values = {}
    for i, v in ipairs(pool) do values[i] = v end
    -- const tables: region locals holding tables of only strings/numbers
    local constTables = {}
    for sym, val in pairs(captured) do
        if sym ~= poolSym and type(val) == "table" then
            local okConst = true
            for _, item in pairs(val) do
                local tv = type(item)
                if tv ~= "string" and tv ~= "number" then okConst = false break end
            end
            if okConst then constTables[sym] = val end
        end
    end
    local replaced = 0
    local function poolLiteral(idx, tbl)
        local i = tonumber(idx)
        local v = i and tbl[i]
        if v == nil then return nil end
        if type(v) == "number" then return Ast.NumberExpression(v) end
        return Ast.StringExpression(tostring(v))
    end
    -- pool aliases: locals whose every def is a direct pool/alias copy
    -- (`l = q` inside the machinery). Their numeric reads resolve to the
    -- same values.
    local aliases = {}
    local function scanAliases()
        local newAliases = 0
        visitast(ast, function(n)
            if n.kind == Kind.AssignmentStatement and #n.lhs == 1
                and n.lhs[1].kind == Kind.AssignmentVariable
                and n.rhs[1] and n.rhs[1].kind == Kind.VariableExpression then
                local src = n.rhs[1].symbol
                local dst = n.lhs[1].symbol
                if src == poolSym or aliases[src] then
                    if dst ~= poolSym and not aliases[dst] then
                        aliases[dst] = true
                        newAliases = newAliases + 1
                    end
                end
            elseif n.kind == Kind.LocalVariableDeclaration
                and #n.symbols == 1 and #n.expressions == 1
                and n.expressions[1].kind == Kind.VariableExpression then
                local src = n.expressions[1].symbol
                local dst = n.symbols[1]
                if src == poolSym or aliases[src] then
                    if dst ~= poolSym and not aliases[dst] then
                        aliases[dst] = true
                        newAliases = newAliases + 1
                    end
                end
            end
        end)
        return newAliases
    end
    for _ = 1, 8 do
        if scanAliases() == 0 then break end
    end
    visitast(ast, nil, function(n)
        if readerSym and n.kind == Kind.FunctionCallExpression
            and n.base.kind == Kind.VariableExpression
            and n.base.symbol == readerSym and #n.args == 1
            and n.args[1].kind == Kind.NumberExpression then
            local e = poolLiteral((Lib.numval(n.args[1]) or 0) + readerOff, values)
            if e then replaced = replaced + 1; return e end
        end
        if n.kind == Kind.IndexExpression
            and n.base.kind == Kind.VariableExpression
            and n.index.kind == Kind.NumberExpression then
            local bs = n.base.symbol
            if bs == poolSym or aliases[bs] then
                local e = poolLiteral(Lib.numval(n.index), values)
                if e then replaced = replaced + 1; return e end
            end
            local ct = constTables[bs]
            if ct then
                local e = poolLiteral(Lib.numval(n.index), ct)
                if e then replaced = replaced + 1; return e end
            end
        end
        return nil
    end)
    if replaced == 0 then return 0 end

    -- 6. drop the preamble statements
    for i = lastIdx, poolIdx, -1 do
        stats[i] = Ast.NopStatement()
    end
    return replaced
end

return Lib
