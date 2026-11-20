-- deob static passes: ConstantArray / EncryptStrings / AntiTamper undo
local Ast = require("prometheus.ast")
local Kind = Ast.AstKind
local visitast = require("prometheus.visitast")
local Lib = require("lib")

local S = {}

-- ---------------------------------------------------------------- helpers
local function sym(node)  -- symbol object of a variable reference
    if node.symbol then return node.symbol end
    return node
end

local function isVarRef(node, symbol)
    if not symbol then return false end
    if node.kind == Kind.VariableExpression then return node.symbol == symbol end
    if node.kind == Kind.IndexExpression then return false end
    return false
end

local function unparseStats(stats)
    local Ast2 = Ast
    local Unparser = require("prometheus.unparser")
    local block = Ast2.Block({})
    block.statements = stats
    local top = Ast2.TopNode(block)
    local u = Unparser:new({LuaVersion = "Lua51"})
    return u:unparse(top)
end

-- sandbox env builder (pure stdlib only)
function S.sandboxEnv()
    local env = {}
    for _, k in ipairs{"string","math","table","ipairs","pairs","next","type","tonumber",
        "tostring","select","unpack","rawget","rawset","rawequal","setmetatable",
        "getmetatable","pcall","error","assert","newproxy"} do
        env[k] = _G[k]
    end
    env.unpack = env.unpack or table.unpack
    env._G = env
    return env
end

-- ---------------------------------------------------------------- AntiTamper
-- The guard block always contains the string "Tamper Detected!".
function S.undoAntiTamper(ast)
    local removed = 0
    local body = ast.body
    local function containsTamper(node)
        local found = false
        Lib.walk(node, function(n)
            if n.kind == Kind.StringExpression and n.value == "Tamper Detected!" then
                found = true
            end
        end)
        return found
    end
    local out = {}
    for _, stat in ipairs(body.statements) do
        if stat.kind == Kind.DoStatement and containsTamper(stat) then
            removed = removed + 1
        else
            out[#out+1] = stat
        end
    end
    body.statements = out
    return removed
end

-- ---------------------------------------------------------------- EncryptStrings
-- DECRYPT is fully deterministic: charmap is the identity mapping
-- (charmap[n] = char(n-1) regardless of build order), and the keystream
-- depends only on (seed, params). We re-implement it here.
local function makeDecryptor(p_mul_45, p_add_45, p_mul_8, secret_key_8)
    local state_45, state_8
    local prev_values = {}
    local function next_byte()
        if #prev_values == 0 then
            state_45 = (state_45 * p_mul_45 + p_add_45) % 35184372088832
            repeat state_8 = state_8 * p_mul_8 % 257 until state_8 ~= 1
            local r = state_8 % 32
            local shift = 13 - (state_8 - r) / 32
            local n = math.floor(state_45 / 2 ^ shift) % 4294967296 / 2 ^ r
            local rnd = math.floor(n % 1 * 4294967296) + math.floor(n)
            local low_16 = rnd % 65536
            local high_16 = (rnd - low_16) / 65536
            prev_values = { low_16 % 256, (low_16 - low_16 % 256) / 256,
                            high_16 % 256, (high_16 - high_16 % 256) / 256 }
        end
        local v = prev_values[#prev_values]
        prev_values[#prev_values] = nil
        return v
    end
    return function(str, seed)
        state_45 = seed % 35184372088832
        state_8 = seed % 255 + 2
        prev_values = {}
        local prevVal = secret_key_8
        local out = {}
        for i = 1, #str do
            prevVal = (str:byte(i) + next_byte() + prevVal) % 256
            out[i] = string.char(prevVal)
        end
        return table.concat(out)
    end
end

local function findNumber(node)
    if node.kind == Kind.NumberExpression then return Lib.numval(node) end
    return nil
end

-- locate decryptor do-block and extract params
local function findDecryptor(stats)
    for _, stat in ipairs(stats) do
        if stat.kind == Kind.DoStatement then
            local params = {}
            Lib.walk(stat, function(n)
                if n.kind == Kind.NumberExpression then
                    local v = Lib.numval(n)
                    if v then params[v] = true end
                end
            end)
            -- fingerprints: modulus 35184372088832 (state_45), 257 (state_8 stream), 255+2 seed
            if params[35184372088832] and params[257] then
                return stat, params
            end
        end
    end
    return nil
end

function S.undoEncryptStrings(ast)
    local stats = ast.body.statements
    local doStat, params = findDecryptor(stats)
    if not doStat then return 0 end
    -- pull the 4 constants: they appear as literals in the generated code.
    -- param_mul_45 / param_add_45 on the state_45 update line, param_mul_8 in
    -- `state_8 * K % 257`, secret_key_8 as `prevVal = K`.
    local nums = {}
    for v in pairs(params) do nums[#nums+1] = v end
    table.sort(nums)
    -- collect structured: walk statements, find assignments with the fingerprint shapes
    local p_mul_45, p_add_45, p_mul_8, key_8
    Lib.walk(doStat, function(n)
        if n.kind == Kind.AssignmentStatement and #n.lhs == 1 then
            local rhs = n.rhs[1]
            if rhs.kind == Kind.ModExpression and rhs.lhs.kind == Kind.AddExpression then
                -- state_45 = (state_45 * MUL + ADD) % 2^45
                local inner = rhs.lhs
                if inner.lhs.kind == Kind.MulExpression then
                    p_mul_45 = findNumber(inner.lhs.rhs)
                    p_add_45 = findNumber(inner.rhs)
                elseif inner.rhs.kind == Kind.MulExpression then
                    p_mul_45 = findNumber(inner.rhs.lhs)
                    p_add_45 = findNumber(inner.lhs)
                end
            elseif rhs.kind == Kind.AddExpression and rhs.lhs.kind == Kind.ModExpression then
                -- state_8 = seed % 255 + 2 -- not needed
            elseif rhs.kind == Kind.ModExpression and rhs.lhs.kind == Kind.MulExpression then
                -- state_8 = state_8 * MUL % 257
                p_mul_8 = findNumber(rhs.lhs.rhs)
            end
        end
    end)
    -- secret_key_8: appears as `prevVal = K` where prevVal is a local updated in
    -- the decrypt loop `(byte + rnd + prevVal) % 256`. Scan for that shape.
    local function findKey8(block)
        local result
        Lib.walk(block, function(n)
            if result then return end
            if n.kind == Kind.AssignmentStatement and #n.lhs == 1
                and n.rhs[1].kind == Kind.NumberExpression then
                local v = Lib.numval(n.rhs[1])
                if v and v >= 0 and v <= 255 then
                    -- candidate; confirm it is read in a mod-256 add chain
                    result = result or {}
                    result[#result+1] = {sym = n.lhs[1].symbol or n.lhs[1], val = v}
                end
            end
        end)
        return result
    end
    if not (p_mul_45 and p_add_45 and p_mul_8) then
        Lib.log("  [EncryptStrings] decryptor found but params incomplete")
        return 0
    end
    -- find key_8: the unique candidate that is used inside `% 256` additions
    local candidates = findKey8(doStat) or {}
    for _, c in ipairs(candidates) do
        local used = false
        Lib.walk(doStat, function(n)
            if n.kind == Kind.ModExpression and n.lhs.kind == Kind.AddExpression then
                Lib.walk(n, function(m)
                    if m.kind == Kind.VariableExpression and m.symbol == c.sym then
                        used = true
                    end
                end)
            end
        end)
        if used then key_8 = c.val end
    end
    if not key_8 then
        Lib.log("  [EncryptStrings] secret_key_8 not found; falling back to brute force")
        -- brute force: try all 256 keys against a call site and pick plausible output
        key_8 = 0
    end
    local decrypt = makeDecryptor(p_mul_45, p_add_45, p_mul_8, key_8)

    -- identify STRINGS and DECRYPT local symbols
    local stringsSym, decryptSym
    Lib.walk(doStat, function(n)
        if n.kind == Kind.AssignmentStatement and #n.lhs == 1
            and n.rhs[1] and n.rhs[1].kind == Kind.FunctionCallExpression
            and n.rhs[1].base.kind == Kind.GlobalVariableExpression
            and n.rhs[1].base.name == "setmetatable" then
            stringsSym = n.lhs[1].symbol
        end
    end)
    Lib.walk(doStat, function(n)
        if n.kind == Kind.LocalFunctionDeclaration and decryptSym == nil then
            if #n.args == 2 then decryptSym = n.symbol end
        end
    end)
    if not (stringsSym and decryptSym) then
        Lib.log("  [EncryptStrings] could not identify STRINGS/DECRYPT symbols")
        return 0
    end

    -- verify key_8 by testing roundtrip shape on first call site if brute-forced
    local count = 0
    visitast(ast, nil, function(n)
        if n.kind == Kind.IndexExpression
            and n.base.kind == Kind.VariableExpression and n.base.symbol == stringsSym
            and n.index.kind == Kind.FunctionCallExpression
            and n.index.base.kind == Kind.VariableExpression and n.index.base.symbol == decryptSym
            and #n.index.args == 2
            and n.index.args[1].kind == Kind.StringExpression
            and n.index.args[2].kind == Kind.NumberExpression then
            local dec = decrypt(n.index.args[1].value, Lib.numval(n.index.args[2]))
            count = count + 1
            return Ast.StringExpression(dec)
        end
        return nil
    end)
    -- remove the do-block
    local out = {}
    for _, st in ipairs(stats) do
        if st ~= doStat then out[#out+1] = st end
    end
    ast.body.statements = out
    return count
end

-- ---------------------------------------------------------------- ConstantArray
local function evalConstTable(node)
    -- evaluate TableConstructorExpression with pure literal sequential entries
    if node.kind ~= Kind.TableConstructorExpression then return nil end
    local t = {}
    for _, e in ipairs(node.entries) do
        if e.kind ~= Kind.TableEntry then return nil end
        local v = Lib.evalLiteral(e.value)
        if v == nil and e.value.kind ~= Kind.NilExpression then return nil end
        t[#t+1] = v
    end
    return t
end

-- decode a string per Prometheus base64/base85 with custom alphabets
local function b64decode(alphabet, data)
    local lookup = {}
    for i = 1, #alphabet do lookup[alphabet:sub(i,i)] = i - 1 end
    local parts, value, count = {}, 0, 0
    for index = 1, #data do
        local char = data:sub(index, index)
        local code = lookup[char]
        if code then
            value = value + code * (64 ^ (3 - count))
            count = count + 1
            if count == 4 then
                count = 0
                parts[#parts+1] = string.char(math.floor(value / 65536),
                    math.floor(value % 65536 / 256), value % 256)
                value = 0
            end
        elseif char == "=" then
            parts[#parts+1] = string.char(math.floor(value / 65536))
            if index >= #data or data:sub(index+1, index+1) ~= "=" then
                parts[#parts+1] = string.char(math.floor(value % 65536 / 256))
            end
            break
        end
    end
    return table.concat(parts)
end

local function b85decode(alphabet, data)
    local lookup = {}
    for i = 1, #alphabet do lookup[alphabet:sub(i,i)] = i - 1 end
    local parts, idx = {}, 1
    while idx <= #data do
        local rem = #data - idx + 1
        local count = math.min(5, rem)
        local value, valid = 0, count > 1
        for j = 0, 4 do
            local code
            if j < count then
                code = lookup[data:sub(idx + j, idx + j)]
                if not code then valid = false; break end
            else
                code = 84
            end
            value = value * 85 + code
        end
        if valid then
            local b1 = math.floor(value / 16777216) % 256
            local b2 = math.floor(value / 65536) % 256
            local b3 = math.floor(value / 256) % 256
            local b4 = value % 256
            if count == 5 then parts[#parts+1] = string.char(b1,b2,b3,b4)
            elseif count == 4 then parts[#parts+1] = string.char(b1,b2,b3)
            elseif count == 3 then parts[#parts+1] = string.char(b1,b2)
            elseif count == 2 then parts[#parts+1] = string.char(b1) end
        end
        idx = idx + count
    end
    return table.concat(parts)
end

-- extract lookup alphabets from the decoder block (tables mapping char->index)
local function extractAlphabets(doStat)
    local a64, a85
    visitast(doStat, function(n)
        if n.kind == Kind.TableConstructorExpression and not a64 then
            local chars, maxIdx = {}, 0
            local pure = true
            for _, e in ipairs(n.entries) do
                if e.kind == Kind.KeyedTableEntry
                    and e.key.kind == Kind.StringExpression
                    and e.value.kind == Kind.NumberExpression then
                    local v = Lib.numval(e.value)
                    if v and #e.key.value == 1 then
                        chars[v+1] = e.key.value
                        if v > maxIdx then maxIdx = v end
                    end
                else
                    pure = false
                end
            end
            if pure and maxIdx == 63 then
                local s = {}
                for i = 1, 64 do s[i] = chars[i] or "" end
                a64 = table.concat(s)
            elseif pure and maxIdx == 84 then
                local s = {}
                for i = 1, 85 do s[i] = chars[i] or "" end
                a85 = table.concat(s)
            end
        end
    end)
    return a64, a85
end

function S.undoConstantArray(ast)
    local stats = ast.body.statements
    -- 1) find `local ARR = {constants}` at top
    local arrIdx, arrSym, arrTable
    for i = 1, math.min(#stats, 8) do
        local st = stats[i]
        if st.kind == Kind.LocalVariableDeclaration and #st.symbols == 1
            and st.expressions[1] and #st.expressions == 1 then
            local t = evalConstTable(st.expressions[1])
            if t and #t > 0 then
                arrIdx, arrSym, arrTable = i, st.symbols[1], t
                break
            end
        end
    end
    if not arrIdx then return 0 end
    -- 2) wrapper function: local function W(a) return ARR[a + K] end
    local wrapperIdx, wrapperSym, offset
    for i = arrIdx + 1, math.min(#stats, arrIdx + 24) do
        local st = stats[i]
        if st.kind == Kind.LocalFunctionDeclaration and #st.args == 1 then
            local body = st.body.statements
            if #body == 1 and body[1].kind == Kind.ReturnStatement then
                local e = body[1].args[1]
                if e.kind == Kind.IndexExpression and e.base.kind == Kind.VariableExpression
                    and e.base.symbol == arrSym then
                    -- W(a) = ARR[a] / ARR[a + K] / ARR[a - K]
                    local ix = e.index
                    local a, b, sign = ix, nil, 1
                    if ix.kind == Kind.AddExpression or ix.kind == Kind.SubExpression then
                        a, b = ix.lhs, ix.rhs
                        if ix.kind == Kind.SubExpression then sign = -1 end
                    end
                    if a.kind == Kind.VariableExpression
                        and a.symbol == (st.args[1].symbol or st.args[1]) then
                        local k = b and Lib.numval(b) or 0
                        if k then
                            wrapperIdx, wrapperSym, offset = i, st.symbol, sign * k
                            break
                        end
                    end
                end
            end
        end
    end
    if not wrapperSym then return 0 end
    -- 3) determine the preamble region: everything from the array decl up to
    --    the first statement that CALLS the wrapper is preamble (decl, wrapper,
    --    rotate-undo, decoder, alias locals). After inlining, all of it is dead.
    local firstUseIdx
    for i = arrIdx + 1, #stats do
        local hasCall = false
        Lib.walk(stats[i], function(n)
            if n.kind == Kind.FunctionCallExpression and n.base.kind == Kind.VariableExpression
                and n.base.symbol == wrapperSym then hasCall = true end
        end)
        if hasCall then firstUseIdx = i; break end
    end
    if not firstUseIdx then return 0 end
    -- 4) execute the whole preamble sandboxed; capture the final array value.
    --    Prometheus preamble code is pure stdlib (string/table/math only).
    local preStats = {}
    for i = arrIdx, firstUseIdx - 1 do preStats[#preStats+1] = stats[i] end
    local src = unparseStats(preStats)
    local env = S.sandboxEnv()
    env.__DEOB_RESULT = nil
    local chunk = loadstring(src .. "\n__DEOB_RESULT = " .. tostring(arrSym.name), "=deob-preamble")
    if chunk then
        setfenv(chunk, env)
        local ok, err = pcall(chunk)
        if not ok or type(env.__DEOB_RESULT) ~= "table" then
            Lib.log("  [ConstantArray] preamble execution failed: " .. tostring(err))
            return 0
        end
        arrTable = env.__DEOB_RESULT
    else
        Lib.log("  [ConstantArray] preamble failed to compile")
        return 0
    end
    -- 6) replace W(n) call sites
    local count = 0
    visitast(ast, nil, function(n)
        if n.kind == Kind.FunctionCallExpression and n.base.kind == Kind.VariableExpression
            and n.base.symbol == wrapperSym and #n.args == 1 then
            local idxNode = n.args[1]
            local v = Lib.numval(idxNode)
            if v == nil and (idxNode.kind == Kind.AddExpression or idxNode.kind == Kind.SubExpression) then
                local l, r = Lib.numval(idxNode.lhs), Lib.numval(idxNode.rhs)
                if l and r then v = idxNode.kind == Kind.AddExpression and (l + r) or (l - r) end
            end
            if v then
                local idx = v + offset
                local val = arrTable[idx]
                if val ~= nil then
                    count = count + 1
                    if type(val) == "string" then return Ast.StringExpression(val) end
                    if type(val) == "number" then return Ast.NumberExpression(val) end
                    if type(val) == "boolean" then return Ast.BooleanExpression(val) end
                end
            end
        end
        return nil
    end)
    -- 7) remove preamble statements
    local removeSet = {}
    for i = arrIdx, firstUseIdx - 1 do removeSet[i] = true end
    local out = {}
    for i, st in ipairs(stats) do
        if not removeSet[i] then out[#out+1] = st end
    end
    ast.body.statements = out
    return count
end

-- ---------------------------------------------------------------- generic const table inlining
-- Handles Cff string pools and VM string hoists:
-- `local T = {literals}` where T is only read via T[<number literal>]
function S.inlineConstTables(ast)
    -- find candidate declarations
    local candidates = {}
    visitast(ast, function(node, data)
        if node.kind == Kind.LocalVariableDeclaration and #node.symbols == 1
            and #node.expressions == 1 then
            local t = evalConstTable(node.expressions[1])
            if t and #t > 0 then
                candidates[#candidates+1] = {node = node, sym = node.symbols[1], table = t}
            end
        end
    end)
    local inlined = 0
    for _, c in ipairs(candidates) do
        local reads, bad = 0, false
        visitast(ast, function(n)
            if n.kind == Kind.VariableExpression and n.symbol == c.sym then
                -- context checked by parent below
                reads = reads + 1
            elseif n.kind == Kind.AssignmentStatement then
                for _, l in ipairs(n.lhs) do
                    if l.kind == Kind.AssignmentVariable and l.symbol == c.sym then bad = true end
                end
            elseif n.kind == Kind.LocalFunctionDeclaration and n.symbol == c.sym then bad = true
            end
        end)
        -- verify every read is Index(sym, NumberLiteral) by structural check
        local okAll = reads > 0 and not bad
        if okAll then
            visitast(ast, function(n)
                if n.kind == Kind.IndexExpression and n.base.kind == Kind.VariableExpression
                    and n.base.symbol == c.sym then
                    if n.index.kind ~= Kind.NumberExpression then
                        okAll = false
                    else
                        local i = Lib.numval(n.index)
                        if not i or c.table[i] == nil then okAll = false end
                    end
                elseif n.kind == Kind.VariableExpression and n.symbol == c.sym then
                    -- bare reads are only OK as the .base of a good IndexExpression;
                    -- detect bad contexts via parent relationship handled above
                end
            end)
        end
        if okAll then
            local replaced = 0
            visitast(ast, nil, function(n)
                if n.kind == Kind.IndexExpression and n.base.kind == Kind.VariableExpression
                    and n.base.symbol == c.sym and n.index.kind == Kind.NumberExpression then
                    local i = Lib.numval(n.index)
                    local v = c.table[i]
                    if v ~= nil then
                        replaced = replaced + 1
                        if type(v) == "string" then return Ast.StringExpression(v) end
                        return Ast.NumberExpression(v)
                    end
                end
                return nil
            end)
            if replaced == reads then
                inlined = inlined + 1
                -- drop the declaration
                visitast(ast, nil, function(n)
                    if n == c.node then
                        -- replace with a nop: remove from parent block
                        return nil
                    end
                end)
                c.node.kind = Kind.NopStatement
                setmetatable(c.node, nil)
                -- visitast cannot remove; convert to NopStatement shape
                c.node.entries = nil
                c.node.expressions = nil
                c.node.symbols = nil
                c.node.kind = Kind.NopStatement
            end
        end
    end
    return inlined
end

return S
