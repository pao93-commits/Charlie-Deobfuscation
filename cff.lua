-- deob CFF devirtualizer v3: dispatcher -> CFG -> structured Lua
local Ast = require("prometheus.ast")
local Kind = Ast.AstKind
local Lib = require("lib")

local C = {}
local function N(v) return Ast.NumberExpression(v) end
local function V(s) return Ast.VariableExpression(s) end
local nameCounter = 0
local allFresh = {}
local function newName(stem)
    nameCounter = nameCounter + 1
    local sym = Ast.LocalSymbol(stem .. nameCounter)
    allFresh[sym] = true
    return sym
end

-- ================================================================ detection

local function findContainer(ast)
    local found
    Lib.walk(ast, function(node)
        if found then return end
        if node.kind == Kind.FunctionLiteralExpression and #node.args >= 5 then
            local posSym = node.args[1].symbol
            local hit = false
            Lib.walk(node, function(n)
                if n.kind == Kind.WhileStatement and n.condition
                    and n.condition.kind == Kind.VariableExpression
                    and n.condition.symbol == posSym
                    and n.body and n.body.statements[1]
                    and n.body.statements[1].kind == Kind.IfStatement then
                    hit = true
                end
            end)
            if hit then found = node end
        end
    end)
    return found
end

local function parseCut(cond)
    -- returns bound, trueCoversLeft
    if cond.kind == Kind.LessThanExpression and cond.lhs.kind == Kind.VariableExpression then
        return Lib.numval(cond.rhs), true
    elseif cond.kind == Kind.GreaterThanExpression then
        if cond.lhs.kind == Kind.NumberExpression then
            return Lib.numval(cond.lhs), true      -- bound > pos
        elseif cond.rhs.kind == Kind.NumberExpression then
            return Lib.numval(cond.rhs), false     -- pos > bound
        end
    end
    return nil
end

local function collectLeaves(ifStat, lo, hi, out)
    local branches = {}
    local curLo, curHi = lo, hi
    local function emitBody(body, blo, bhi)
        local stats = body and body.statements or {}
        if #stats == 1 and stats[1].kind == Kind.IfStatement then
            return collectLeaves(stats[1], blo, bhi, out)
        end
        out[#out+1] = {lo = blo, hi = bhi, block = body}
        return true
    end
    local function walkBranches(stat)
        local cut, coversLeft
        if stat.condition then
            cut, coversLeft = parseCut(stat.condition)
            if not cut then return nil end
        end
        -- first branch (condition)
        local blo, bhi
        if cut then
            if coversLeft then blo, bhi = curLo, cut
            else blo, bhi = cut, curHi end
        else
            blo, bhi = curLo, curHi
        end
        if not emitBody(stat.body, blo, bhi) then return nil end
        if cut then
            if coversLeft then curLo = cut else curHi = cut end
        end
        -- elseifs
        for _, ei in ipairs(stat.elseifs or {}) do
            local c2, cl2 = parseCut(ei.condition)
            if not c2 then return nil end
            local e2lo, e2hi
            if cl2 then e2lo, e2hi = curLo, c2
            else e2lo, e2hi = c2, curHi end
            local stats = ei.body and ei.body.statements or {}
            if #stats == 1 and stats[1].kind == Kind.IfStatement then
                local saveLo, saveHi = curLo, curHi
                curLo, curHi = e2lo, e2hi
                local ok = collectLeaves(stats[1], e2lo, e2hi, out)
                curLo, curHi = saveLo, saveHi
                if not ok then return nil end
            else
                if not emitBody(ei.body, e2lo, e2hi) then return nil end
            end
            if cl2 then curLo = c2 else curHi = c2 end
        end
        -- else
        if stat.elsebody then
            if not emitBody(stat.elsebody, curLo, curHi) then return nil end
        end
        return true
    end
    if not walkBranches(ifStat) then return nil end
    return true
end

local function blockTransfer(block, posSym)
    local value = "UNCHANGED"
    local env = {}
    local evalExpr
    evalExpr = function(e)
        if e.kind == Kind.VariableExpression then
            if e.symbol == posSym then
                return value == "UNCHANGED" and nil or value
            end
            if env[e.symbol] ~= nil then
                return Ast.NumberExpression(env[e.symbol])
            end
            return e
        end
        if e.lhs ~= nil or e.rhs ~= nil then
            local l = evalExpr(e.lhs)
            local r = evalExpr(e.rhs)
            if l == e.lhs and r == e.rhs then return e end
            return Lib.rebuildExpr(e, l, r)
        end
        return e
    end
    for _, st in ipairs(block.statements) do
        if st.kind == Kind.AssignmentStatement then
            local assignsPos = false
            for i, l in ipairs(st.lhs) do
                if l.kind == Kind.AssignmentVariable and l.symbol == posSym then
                    assignsPos = true
                    value = evalExpr(st.rhs[i]) or Ast.NilExpression()
                end
            end
            if not assignsPos then
                for i, l in ipairs(st.lhs) do
                    if l.kind == Kind.AssignmentVariable then
                        local rv = st.rhs[i]
                        if rv and rv.kind == Kind.NumberExpression and Lib.numval(rv) then
                            env[l.symbol] = Lib.numval(rv)
                        else
                            env[l.symbol] = nil
                        end
                    end
                end
            end
        end
    end
    if value == "UNCHANGED" then return nil end
    if os.getenv("DEOB_DEBUG") then
        local function dump(e)
            if e == nil or type(e) ~= "table" then return tostring(e) end
            local l2 = e.lhs and dump(e.lhs) or ""
            local r2 = e.rhs and dump(e.rhs) or ""
            if e.kind == Kind.VariableExpression then return "<var>" end
            if e.kind == Kind.NumberExpression then return tostring(Lib.numval(e)) end
            if e.kind == Kind.NilExpression then return "nil" end
            if e.lhs or e.rhs then return "(" .. l2 .. " " .. e.kind .. " " .. r2 .. ")" end
            return e.kind
        end
        Lib.log("  [dbg] pos value: " .. dump(value))
    end
    local function info(v)
        local k = v.kind
        if k == Kind.NilExpression then return {type = "return"} end
        if k == Kind.NumberExpression then return {type = "goto", target = Lib.numval(v)} end
        if k == Kind.OrExpression and v.rhs.kind == Kind.NumberExpression then
            local f = Lib.numval(v.rhs)
            if v.lhs.kind == Kind.AndExpression and v.lhs.rhs.kind == Kind.NumberExpression then
                return {type = "cond", cond = v.lhs.lhs, t = Lib.numval(v.lhs.rhs), f = f}
            end
            return {type = "cond", cond = v.lhs, t = nil, f = f}
        end
        if k == Kind.AndExpression and v.rhs.kind == Kind.NumberExpression then
            return {type = "cond", cond = v.lhs, t = Lib.numval(v.rhs), f = nil}
        end
        return {type = "opaque"}
    end
    return info(value)
end

-- ================================================================ machinery

local function identifyMachinery(giant, container)
    local M = {closureByArity = {}, emptyTables = {}}
    if not giant or giant.kind ~= Kind.AssignmentStatement then return M end
    local creators = {}
    local helperBodies = {}
    for i, l in ipairs(giant.lhs) do
        local v = giant.rhs[i]
        if v and v.kind == Kind.FunctionLiteralExpression then
            if v == container then M.container = l.symbol end
            local nparams = #v.args
            local body = v.body.statements
            if nparams == 1 and v.args[1].kind == Kind.VarargExpression and #body == 1
                and body[1].kind == Kind.ReturnStatement
                and body[1].args[1].kind == Kind.TableConstructorExpression then
                M.pack = l.symbol
            end
            if nparams == 1 and v.args[1].kind ~= Kind.VarargExpression and #body == 1
                and body[1].kind == Kind.ReturnStatement
                and body[1].args[1].kind == Kind.FunctionCallExpression
                and #body[1].args[1].args == 3 then
                M.unpackPacked = l.symbol
            end
            if nparams == 3 then
                local intercept = false
                Lib.walk(v, function(n)
                    if n.kind == Kind.IfStatement and n.condition
                        and n.condition.kind == Kind.AndExpression then
                        intercept = true
                    end
                end)
                if intercept then M.callFunction = l.symbol end
            end
            -- allocUpval: zero-param, ends with `return <counter>`
            if nparams == 0 then
                local hasCounter = false
                Lib.walk(v, function(n)
                    if n.kind == Kind.AssignmentStatement and n.rhs[1]
                        and n.rhs[1].kind == Kind.AddExpression then
                        hasCounter = true
                    end
                end)
                if hasCounter and not M.allocUpval then M.allocUpval = l.symbol end
            end
            -- freeUpval: one-param, decrements
            if nparams == 1 and v.args[1].kind ~= Kind.VarargExpression then
                local dec = false
                Lib.walk(v, function(n)
                    if n.kind == Kind.AssignmentStatement and n.rhs[1]
                        and n.rhs[1].kind == Kind.SubExpression then
                        dec = true
                    end
                end)
                if dec and not M.freeUpval then M.freeUpval = l.symbol end
                helperBodies[#helperBodies+1] = v
            end
        elseif v and v.kind == Kind.TableConstructorExpression and #v.entries == 0 then
            M.emptyTables[#M.emptyTables+1] = l.symbol
        end
    end
    -- second pass: closure creators (needs M.container set first)
    for i, l in ipairs(giant.lhs) do
        local v = giant.rhs[i]
        if v and v.kind == Kind.FunctionLiteralExpression and v ~= container then
            local calls = {}
            Lib.walk(v, function(m)
                if m.kind == Kind.FunctionCallExpression and m.base.kind == Kind.VariableExpression
                    and m.base.symbol == M.container then
                    calls[#calls+1] = m
                end
            end)
            if #calls == 1 then
                local call = calls[1]
                -- vararg creator: container(pos, pack({...}), upvals, proxy, env)
                -- fixed-arity creator: container(pos, {a1..aN, n=N}, upvals, proxy, env)
                if call.args[2] and call.args[2].kind == Kind.FunctionCallExpression then
                    creators[#creators+1] = {fn = v, vararg = true}
                    if os.getenv("DEOB_DEBUG") then
                        Lib.log("  [dbg] machinery: creator(vararg) sym=" .. tostring(l.symbol and l.symbol.name))
                    end
                else
                    local pt = call.args[2]
                    if pt and pt.kind == Kind.TableConstructorExpression then
                        -- arity from the n= entry; the number may be mutated
                        -- (NumbersToExpressions), so evaluate literal trees
                        local function evalLit(e)
                            if e.kind == Kind.NumberExpression then return Lib.numval(e) end
                            if e.kind == Kind.UnaryMinusExpression then
                                local v = evalLit(e.rhs); if v then return -v end
                            end
                            if e.lhs and e.rhs then
                                local l, r = evalLit(e.lhs), evalLit(e.rhs)
                                if l and r then
                                    if e.kind == Kind.AddExpression then return l + r end
                                    if e.kind == Kind.SubExpression then return l - r end
                                    if e.kind == Kind.MulExpression then return l * r end
                                    if e.kind == Kind.ModExpression then return l % r end
                                end
                            end
                            return nil
                        end
                        local arity
                        for _, e in ipairs(pt.entries) do
                            if e.kind == Kind.KeyedTableEntry then
                                -- the n key may be a literal "n" or an unresolved
                                -- pool read (r[k]) whose string value only appears
                                -- after the constant-array undo; fall back to the
                                -- positional entry count (n == number of args)
                                local keyName = e.key and e.key.kind == Kind.StringExpression
                                    and e.key.value or nil
                                if keyName == "n" then arity = evalLit(e.value) end
                            end
                        end
                        if not arity then
                            local posCount = 0
                            for _, e in ipairs(pt.entries) do
                                if e.kind == Kind.TableEntry then posCount = posCount + 1 end
                            end
                            arity = posCount > 0 and posCount or nil
                        end
                        if arity then
                            creators[#creators+1] = {fn = v, arity = arity}
                            if os.getenv("DEOB_DEBUG") then
                                Lib.log("  [dbg] machinery: creator(arity=" .. tostring(arity) .. ") sym=" ..
                                    tostring(l.symbol and l.symbol.name))
                            end
                        elseif os.getenv("DEOB_DEBUG") then
                            Lib.log("  [dbg] machinery: UNCLASSIFIED(no n=) sym=" .. tostring(l.symbol and l.symbol.name))
                        end
                    elseif os.getenv("DEOB_DEBUG") then
                        Lib.log("  [dbg] machinery: UNCLASSIFIED(arg2=" ..
                            tostring(call.args[2] and call.args[2].kind) .. ") sym=" .. tostring(l.symbol and l.symbol.name))
                    end
                end
            elseif os.getenv("DEOB_DEBUG") then
                Lib.log("  [dbg] machinery: fn with " .. #calls .. " container calls, sym=" ..
                    tostring(l.symbol and l.symbol.name) .. " nparams=" .. tostring(v.args and #v.args))
            end
        end
    end
    -- map creator + helper symbols
    for i, l in ipairs(giant.lhs) do
        local v = giant.rhs[i]
        for _, cr in ipairs(creators) do
            if cr.fn == v then cr.symbol = l.symbol end
        end
    end
    M.creatorBySym = {}
    for _, cr in ipairs(creators) do
        if cr.symbol then M.creatorBySym[cr.symbol] = cr end
    end
    return M
end

-- pick the upvalue-cell table: the empty-table symbol referenced in dispatcher
-- blocks (reference-count tables only appear inside helper functions)
local function pickUpvalsTable(M, leaves)
    for _, leaf in ipairs(leaves) do
        Lib.walk(leaf.block, function(n)
            if n.kind == Kind.VariableExpression then
                for _, cand in ipairs(M.emptyTables or {}) do
                    if n.symbol == cand then M.upvalsTable = cand end
                end
            end
        end)
    end
end

-- ================================================================ main undo

function C.undo(ast)
    local container = findContainer(ast)
    if not container then Lib.log("  [Cff] no container"); return false end
    local posSym = container.args[1].symbol
    local argsSym = container.args[2].symbol
    local upvalsSym = container.args[3].symbol
    local envSym = container.args[5].symbol

    local regSyms, retSym, spillSym = {}, nil, nil
    for _, st in ipairs(container.body.statements) do
        if st.kind == Kind.LocalVariableDeclaration then
            if #st.expressions == 0 then
                for _, s in ipairs(st.symbols) do regSyms[#regSyms+1] = s end
            elseif #st.expressions == 1 and st.expressions[1].kind == Kind.TableConstructorExpression
                and #st.expressions[1].entries == 0 then
                spillSym = st.symbols[1]
            end
        end
    end
    retSym = regSyms[1]
    local regSet = {}
    for _, s in ipairs(regSyms) do regSet[s] = true end
    if os.getenv("DEOB_DEBUG") then
        Lib.log(string.format("  [dbg] container locals: %d plain regs, spill=%s",
            #regSyms, tostring(spillSym and spillSym.name)))
        for _, st in ipairs(container.body.statements) do
            if st.kind == Kind.LocalVariableDeclaration then
                local names = {}
                for _, s in ipairs(st.symbols) do names[#names+1] = tostring(s.name) end
                Lib.log(string.format("  [dbg] local decl: (%s) exprs=%d first-expr=%s",
                    table.concat(names, ","), #st.expressions,
                    st.expressions[1] and tostring(st.expressions[1].kind) or "-"))
            end
        end
    end

    -- enclosing wrapper function
    local wrapperFn
    Lib.walk(ast, function(n)
        if not wrapperFn and n.kind == Kind.FunctionLiteralExpression then
            Lib.walk(n, function(m)
                if m == container then wrapperFn = n end
            end)
        end
    end)
    if not wrapperFn then Lib.log("  [Cff] no wrapper fn"); return false end
    local giant = wrapperFn.body.statements[1]
    local M = identifyMachinery(giant, container)
    if not (M.container and M.pack and M.callFunction and M.unpackPacked) then
        if not M.container then Lib.log("  [Cff] m: container") end
        if not M.pack then Lib.log("  [Cff] m: pack") end
        if not M.callFunction then Lib.log("  [Cff] m: callFunction") end
        if not M.unpackPacked then Lib.log("  [Cff] m: unpackPacked") end
        return false
    end

    -- dispatcher leaves -> blocks
    local whileStat
    for _, st in ipairs(container.body.statements) do
        if st.kind == Kind.WhileStatement then whileStat = st; break end
    end
    local leaves = {}
    if not whileStat or not collectLeaves(whileStat.body.statements[1], -1e18, 1e18, leaves) then
        Lib.log("  [Cff] dispatch tree not recognized")
        return false
    end
    -- gather every referenced block id (jump targets, closure entries, start)
    local startId
    Lib.walk(wrapperFn.body.statements[#wrapperFn.body.statements], function(n)
        if n.kind == Kind.FunctionCallExpression and n.base.kind == Kind.VariableExpression then
            local cr = M.creatorBySym[n.base.symbol]
            if cr and cr.vararg and n.args[1] and n.args[1].kind == Kind.NumberExpression then
                startId = Lib.numval(n.args[1])
            end
        end
    end)
    local referenced = {}
    for _, leaf in ipairs(leaves) do
        local t = blockTransfer(leaf.block, posSym)
        if t then
            if os.getenv("DEOB_DEBUG") and t.type == "opaque" then
                Lib.log("  [dbg] opaque transfer in leaf (" .. tostring(leaf.lo) .. "," ..
                    tostring(leaf.hi) .. ")")
            end
            for _, key in ipairs{"target", "t", "f"} do
                if t[key] then referenced[t[key]] = true end
            end
        end
        Lib.walk(leaf.block, function(n)
            if n.kind == Kind.FunctionCallExpression and n.base.kind == Kind.VariableExpression
                and M.creatorBySym[n.base.symbol]
                and n.args[1] and n.args[1].kind == Kind.NumberExpression then
                referenced[Lib.numval(n.args[1])] = true
            end
        end)
    end
    referenced[startId] = true
    local blockById = {}
    local unassigned = {}
    for _, leaf in ipairs(leaves) do
        local id
        for rid in pairs(referenced) do
            local inside = rid > leaf.lo and rid < leaf.hi
            if leaf.lo == -1e18 then inside = rid < leaf.hi end
            if leaf.hi == 1e18 then inside = rid > leaf.lo end
            if inside then
                if id then Lib.log("  [Cff] leaf id ambiguous"); return false end
                id = rid
            end
        end
        if not id then
            unassigned[#unassigned+1] = leaf
        else
            local t = blockTransfer(leaf.block, posSym)
            if not t then Lib.log("  [Cff] block without transfer"); return false end
            blockById[id] = {id = id, stats = leaf.block.statements, transfer = t}
        end
    end
    if #unassigned > 0 then
        -- Unreferenced leaves are dead blocks: pos only ever holds a referenced
        -- id (start id or a jump/closure target), so a leaf whose interval holds
        -- no referenced id can never execute. Drop them instead of bailing.
        if os.getenv("DEOB_DEBUG") then
            local rlist = {}
            for rid in pairs(referenced) do rlist[#rlist+1] = rid end
            table.sort(rlist)
            Lib.log("  [dbg] referenced ids: " .. table.concat(rlist, ","))
            Lib.log(string.format("  [dbg] counts: leaves=%d referenced=%d", #leaves, #rlist))
            for _, leaf in ipairs(unassigned) do
                Lib.log(string.format("  [dbg] dropped dead leaf interval (%s, %s) stats=%d",
                    tostring(leaf.lo), tostring(leaf.hi),
                    leaf.block and leaf.block.statements and #leaf.block.statements or -1))
            end
        end
        Lib.log(string.format("  [Cff] dropped %d dead block(s)", #unassigned))
        local deadSet = {}
        for _, leaf in ipairs(unassigned) do deadSet[leaf] = true end
        local alive = {}
        for _, leaf in ipairs(leaves) do
            if not deadSet[leaf] then alive[#alive+1] = leaf end
        end
        leaves = alive
    end
    pickUpvalsTable(M, leaves)
    if not M.upvalsTable then Lib.log("  [Cff] m: upvalsTable"); return false end
    if not startId or not blockById[startId] then
        Lib.log("  [Cff] start block not found (startId=" .. tostring(startId) ..
            ", creators=" .. tostring((function() local n=0; for _ in pairs(M.creatorBySym) do n=n+1 end; return n end)()) .. ")")
        return false
    end

    -- identify the real return register: return-transfer blocks assign it via
    -- pack(...) (epilogue). The declaration order is shuffled, so the first
    -- declared local is NOT necessarily the return register.
    do
        local realRet
        for _, leaf in ipairs(leaves) do
            local t = blockTransfer(leaf.block, posSym)
            if t and t.type == "return" then
                for _, st in ipairs(leaf.block.statements) do
                    if st.kind == Kind.AssignmentStatement and #st.lhs == 1
                        and st.lhs[1].kind == Kind.AssignmentVariable
                        and regSet[st.lhs[1].symbol]
                        and st.rhs[1] and st.rhs[1].kind == Kind.FunctionCallExpression
                        and st.rhs[1].base.kind == Kind.VariableExpression
                        and st.rhs[1].base.symbol == M.pack then
                        realRet = st.lhs[1].symbol
                        break
                    end
                end
                if realRet then break end
            end
        end
        if realRet then
            retSym = realRet
        end
        -- retSym stays in regSet: outside return blocks it is reused as an
        -- ordinary register and must be mapped like one
    end

    -- ================================================================ helpers
    local functions = {}
    local function getFn(entryId)
        if not functions[entryId] then
            functions[entryId] = {entryId = entryId, children = {}, arity = 0,
                vararg = false, built = false,
                fc = {names = {}, cellByReg = {}, caps = {}, paramNames = {},
                      singleDefs = {}, spill = {}, extras = {}, owned = {},
                      varargSym = nil, pendingReturn = nil}}
        end
        return functions[entryId]
    end

    local function ctxIsGlobalName(v)
        return type(v) == "string" and v:match("^[A-Za-z_][A-Za-z_0-9]*$") ~= nil
    end

    local function fcInfo(fc, sym)
        return fc.names[sym]
    end

    -- expression rewriting
    local function rw(e, fc)
        if e == nil or type(e) ~= "table" or not e.kind then return e end
        local k = e.kind
        if k == Kind.FunctionCallExpression and e.base.kind == Kind.VariableExpression then
            local s = e.base.symbol
            if s == M.callFunction then
                local fn = rw(e.args[1], fc)
                local args = {}
                for i = 3, #e.args do
                    local a = e.args[i]
                    local expanded = false
                    if a.kind == Kind.FunctionCallExpression and a.base.kind == Kind.VariableExpression
                        and a.base.symbol == M.unpackPacked then
                        local inner = a.args[1]
                        if inner and inner.kind == Kind.FunctionCallExpression
                            and inner.base.kind == Kind.VariableExpression
                            and inner.base.symbol == M.pack then
                            for _, x in ipairs(inner.args) do args[#args+1] = rw(x, fc) end
                            expanded = true
                        elseif inner and inner.kind == Kind.TableConstructorExpression then
                            for _, en in ipairs(inner.entries) do
                                if en.kind == Kind.TableEntry then
                                    args[#args+1] = rw(en.value, fc)
                                end
                            end
                            expanded = true
                        elseif inner and inner.kind == Kind.VariableExpression
                            and inner.symbol == fc.varargSym then
                            args[#args+1] = Ast.VarargExpression()
                            expanded = true
                        end
                    end
                    if not expanded then args[#args+1] = rw(a, fc) end
                end
                return Ast.FunctionCallExpression(fn, args)
            end
        end
        if k == Kind.FunctionCallExpression then
            local inner = e.args[1]
            if e.base.kind == Kind.VariableExpression and e.base.symbol == M.unpackPacked
                and inner and inner.kind == Kind.VariableExpression
                and inner.symbol == fc.varargSym then
                return Ast.VarargExpression()
            end
        end
        if k == Kind.IndexExpression and e.base.kind == Kind.VariableExpression then
            local bs = e.base.symbol
            if bs == M.upvalsTable then
                local idx = e.index
                if idx.kind == Kind.VariableExpression then
                    -- a registry/cell slot held in a reg (U[v] where v = c())
                    local cell = fc.cellByReg[idx.symbol]
                        or (fc.names[idx.symbol] and fc.names[idx.symbol].state == "upid"
                            and fc.names[idx.symbol].nameSym or nil)
                    if cell then
                        return V(cell)
                    end
                    -- an upvalue read through a cap alias: U[cap] is the cap
                    if fc.capSet and fc.capSet[idx.symbol] then
                        return V(idx.symbol)
                    end
                end
                if idx.kind == Kind.IndexExpression and idx.base.kind == Kind.VariableExpression
                    and idx.base.symbol == upvalsSym
                    and idx.index.kind == Kind.NumberExpression then
                    local cap = fc.caps[Lib.numval(idx.index)]
                    if cap then
                        if os.getenv("DEOB_DEBUG") then
                            Lib.log(string.format("  [dbg] rw: upvalsTable[o[%d]] -> %s (owned: %s)",
                                Lib.numval(idx.index), tostring(cap.name),
                                tostring(fc.owned[cap] ~= nil)))
                        end
                        return V(cap)
                    end
                end
                if os.getenv("DEOB_DEBUG") then
                    local info = idx.kind == Kind.VariableExpression and fc.names[idx.symbol] or nil
                    Lib.log("  [dbg] rw: unresolved upvalsTable index (idx kind " ..
                        tostring(idx.kind) .. ", caps n=" .. tostring(#fc.caps) ..
                        ", idx sym=" .. tostring(idx.kind == Kind.VariableExpression and idx.symbol.name or "-") ..
                        ", state=" .. tostring(info and info.state or "-") .. ")")
                end
            elseif bs == upvalsSym then
                if e.index.kind == Kind.NumberExpression then
                    local cap = fc.caps[Lib.numval(e.index)]
                    if cap then
                        if os.getenv("DEOB_DEBUG") then
                            Lib.log(string.format("  [dbg] rw: upvalue %d -> %s (owned by this fc: %s)",
                                Lib.numval(e.index), tostring(cap.name),
                                tostring(fc.owned[cap] ~= nil)))
                        end
                        return V(cap)
                    end
                end
                if os.getenv("DEOB_DEBUG") then
                    Lib.log("  [dbg] rw: unresolved upvals index (idx kind " ..
                        tostring(e.index and e.index.kind) .. ", caps n=" .. tostring(#fc.caps) .. ")")
                end
            elseif bs == spillSym and e.index.kind == Kind.NumberExpression then
                local n2 = Lib.numval(e.index)
                if not fc.spill[n2] then
                    fc.spill[n2] = newName("s")
                    fc.extras[fc.spill[n2]] = true
                    fc.owned[fc.spill[n2]] = true
                end
                return V(fc.spill[n2])
            elseif bs == argsSym and e.index.kind == Kind.NumberExpression then
                -- parameter re-read: args[N] = the Nth incoming argument
                local pi = Lib.numval(e.index)
                local pn = fc.paramNames[pi]
                if pn then return V(pn) end
            elseif e.base.symbol == envSym and e.index.kind == Kind.VariableExpression then
                local info = fc.names[e.index.symbol]
                if info and info.globalName then
                    return Ast.GlobalVariableExpression(info.globalName)
                end
            end
        end
        if k == Kind.VariableExpression then
            local info = fc.names[e.symbol]
            if info then
                if info.state == "vararg" then return Ast.VarargExpression() end
                return V(info.nameSym)
            end
            return e
        end
        if k == Kind.TableConstructorExpression then
            local entries = {}
            for _, en in ipairs(e.entries) do
                local key = en.key and rw(en.key, fc) or nil
                local val = rw(en.value, fc)
                if en.kind == Kind.KeyedTableEntry then
                    entries[#entries+1] = Ast.KeyedTableEntry(key, val)
                else
                    entries[#entries+1] = Ast.TableEntry(val)
                end
            end
            return Ast.TableConstructorExpression(entries)
        end
        if k == Kind.FunctionCallExpression then
            local base = rw(e.base, fc)
            local args = {}
            for _, a in ipairs(e.args) do args[#args+1] = rw(a, fc) end
            return Ast.FunctionCallExpression(base, args)
        end
        if e.lhs ~= nil or e.rhs ~= nil then
            local l, r = rw(e.lhs, fc), rw(e.rhs, fc)
            if l == e.lhs and r == e.rhs then return e end
            return Lib.rebuildExpr(e, l, r)
        end
        if k == Kind.IndexExpression then
            local b, i2 = rw(e.base, fc), rw(e.index, fc)
            if b == e.base and i2 == e.index then return e end
            return Ast.IndexExpression(b, i2)
        end
        return e
    end

    local function rewriteLhs(l, fc)
        if l.kind == Kind.AssignmentVariable then
            local info = fc.names[l.symbol]
            if info and info.nameSym then return Ast.AssignmentVariable(info.nameSym) end
            return l
        elseif l.kind == Kind.AssignmentIndexing then
            -- spill writes
            if l.base.kind == Kind.VariableExpression and l.base.symbol == spillSym
                and l.index.kind == Kind.NumberExpression then
                local n2 = Lib.numval(l.index)
                if not fc.spill[n2] then
                    fc.spill[n2] = newName("s")
                    fc.extras[fc.spill[n2]] = true
                    fc.owned[fc.spill[n2]] = true
                end
                return Ast.AssignmentVariable(fc.spill[n2])
            end
            -- closure-registry / upvalue-cell writes: U[<cellreg>] = X and
            -- U[Q[n]] = X become plain assignments to the reconstructed variable
            if l.base.kind == Kind.VariableExpression and l.base.symbol == M.upvalsTable then
                local idx = l.index
                if idx.kind == Kind.VariableExpression then
                    local cell = fc.cellByReg[idx.symbol]
                        or (fc.names[idx.symbol] and fc.names[idx.symbol].state == "upid"
                            and fc.names[idx.symbol].nameSym or nil)
                    if cell then
                        return Ast.AssignmentVariable(cell)
                    end
                    if fc.capSet and fc.capSet[idx.symbol] then
                        return Ast.AssignmentVariable(idx.symbol)
                    end
                end
                if idx.kind == Kind.IndexExpression and idx.base.kind == Kind.VariableExpression
                    and idx.base.symbol == upvalsSym
                    and idx.index.kind == Kind.NumberExpression
                    and fc.caps[Lib.numval(idx.index)] then
                    return Ast.AssignmentVariable(fc.caps[Lib.numval(idx.index)])
                end
            end
            return Ast.AssignmentIndexing(rw(l.base, fc), rw(l.index, fc))
        end
        return l
    end

    local function rewriteBlockStats(stats, fc, isReturnBlock)
        local out = {}
        local i = 1
        while i <= #stats do
            local st = stats[i]
            local k = st.kind
            if k == Kind.AssignmentStatement then
                local assignsPos = false
                for _, l in ipairs(st.lhs) do
                    if l.kind == Kind.AssignmentVariable and l.symbol == posSym then
                        assignsPos = true
                    end
                end
                if assignsPos then
                    -- keep non-pos components
                    local lhs, rhs = {}, {}
                    for li, l in ipairs(st.lhs) do
                        if not (l.kind == Kind.AssignmentVariable and l.symbol == posSym) then
                            lhs[#lhs+1] = rewriteLhs(l, fc)
                            rhs[#rhs+1] = rw(st.rhs[li], fc)
                        end
                    end
                    if #lhs > 0 then
                        out[#out+1] = Ast.AssignmentStatement(lhs, rhs)
                    end
                    i = i + 1
                elseif #st.lhs == 1 and st.lhs[1].kind == Kind.AssignmentIndexing
                    and st.lhs[1].base.kind == Kind.VariableExpression
                    and st.lhs[1].base.symbol == envSym
                    and st.lhs[1].index.kind == Kind.VariableExpression
                    and fc.names[st.lhs[1].index.symbol]
                    and fc.names[st.lhs[1].index.symbol].globalName then
                    -- global write
                    local gname = fc.names[st.lhs[1].index.symbol].globalName
                    out[#out+1] = Ast.AssignmentStatement(
                        {Ast.AssignmentGlobalVariable(gname)}, {rw(st.rhs[1], fc)})
                    -- drop preceding tmp = "name"
                    if out[#out-1] and out[#out-1].kind == Kind.AssignmentStatement
                        and #out[#out-1].lhs == 1
                        and out[#out-1].lhs[1].kind == Kind.AssignmentVariable
                        and out[#out-1].lhs[1].symbol == st.lhs[1].index.symbol then
                        table.remove(out, #out-1)
                    end
                    i = i + 1
                elseif #st.lhs == 1 and st.lhs[1].kind == Kind.AssignmentVariable
                    and st.rhs[1].kind == Kind.StringExpression
                    and ctxIsGlobalName(st.rhs[1].value) then
                    -- global name holder
                    local info = fc.names[st.lhs[1].symbol]
                    if info then
                        info.globalName = st.rhs[1].value
                    else
                        do
                            local gs = newName("g")
                            fc.owned[gs] = true
                            fc.names[st.lhs[1].symbol] = {state = "local",
                                nameSym = gs, globalName = st.rhs[1].value}
                            if os.getenv("DEOB_DEBUG") then
                                Lib.log(string.format("  [dbg] global-holder for reg %s -> g-name %s",
                                    tostring(st.lhs[1].symbol.name), tostring(gs.name)))
                            end
                        end
                    end
                    i = i + 1
                elseif #st.lhs == 1 and st.lhs[1].kind == Kind.AssignmentVariable
                    and st.rhs[1].kind == Kind.FunctionCallExpression
                    and st.rhs[1].base.kind == Kind.VariableExpression
                    and st.rhs[1].base.symbol == M.allocUpval
                    and #st.rhs[1].args == 0 then
                    local cell = newName("u")
                    fc.owned[cell] = true
                    fc.cellByReg[st.lhs[1].symbol] = cell
                    fc.names[st.lhs[1].symbol] = {state = "upid", nameSym = cell}
                    i = i + 1
                elseif #st.lhs == 1 and st.lhs[1].kind == Kind.AssignmentVariable
                    and st.rhs[1].kind == Kind.FunctionCallExpression
                    and st.rhs[1].base.kind == Kind.VariableExpression
                    and st.rhs[1].base.symbol == M.freeUpval then
                    i = i + 1
                elseif #st.lhs == 1 and st.lhs[1].kind == Kind.AssignmentVariable
                    and regSet[st.lhs[1].symbol]
                    and st.rhs[1].kind == Kind.NilExpression then
                    i = i + 1
                elseif #st.lhs == 1 and st.lhs[1].kind == Kind.AssignmentVariable
                    and isReturnBlock and st.lhs[1].symbol == retSym then
                    fc.pendingReturn = rw(st.rhs[1], fc)
                    i = i + 1
                elseif #st.lhs == 1 and st.lhs[1].kind == Kind.AssignmentVariable
                    and fc.names[st.lhs[1].symbol]
                    and fc.names[st.lhs[1].symbol].state == "capref" then
                    -- dead alias assignment (the cap register IS the upvalue)
                    i = i + 1
                else
                    local lhs, rhs = {}, {}
                    for li, l in ipairs(st.lhs) do
                        lhs[#lhs+1] = rewriteLhs(l, fc)
                        rhs[#rhs+1] = rw(st.rhs[li], fc)
                    end
                    if #lhs > 0 then
                        out[#out+1] = Ast.AssignmentStatement(lhs, rhs)
                    end
                    i = i + 1
                end
            elseif k == Kind.FunctionCallStatement then
                local e = Ast.FunctionCallExpression(st.base, st.args)
                local r = rw(e, fc)
                if r and r.kind == Kind.FunctionCallExpression then
                    out[#out+1] = Ast.FunctionCallStatement(r.base, r.args)
                end
                i = i + 1
            elseif k == Kind.DoStatement then
                for _, s2 in ipairs(rewriteBlockStats(st.body.statements, fc)) do
                    out[#out+1] = s2
                end
                i = i + 1
            else
                if os.getenv("DEOB_DEBUG") then
                    passKinds = passKinds or {}
                    passKinds[st.kind] = (passKinds[st.kind] or 0) + 1
                end
                out[#out+1] = st
                i = i + 1
            end
        end
        return out
    end
    C._passKinds = function() return passKinds end

    -- machinery symbols referenced by rebuilt bodies: sym -> role. Collected
    -- during the reference gate; if every referenced role is a hoistable
    -- function-literal helper (pack/unpackPacked/callFunction/...), the helpers
    -- are re-emitted as top-level locals instead of bailing.
    local hoistCandidates = {}

    -- ================================================================ per-function build
    local function buildFunction(f)
        if f.built then return true end
        f.built = true
        local fc = f.fc
        -- resolve captured upvalues against the parent's final mappings
        do
            local pf = f.parentFc
            if pf and f.capsExprs then
                for ci, v in pairs(f.capsExprs) do
                    if v ~= nil and v.kind == Kind.VariableExpression then
                        fc.caps[ci] = pf.cellByReg[v.symbol]
                            or (pf.names[v.symbol] and pf.names[v.symbol].nameSym)
                    elseif v ~= nil and v.kind == Kind.IndexExpression
                        and v.base.kind == Kind.VariableExpression
                        and v.base.symbol == upvalsSym
                        and v.index.kind == Kind.NumberExpression then
                        fc.caps[ci] = pf.caps[Lib.numval(v.index)]
                    elseif v ~= nil and v.kind == Kind.FunctionCallExpression
                        and #v.args == 0 then
                        local ucell = newName("u")
                        fc.caps[ci] = ucell
                        fc.extras[ucell] = true
                        fc.owned[ucell] = true
                    end
                end
            end
        end
        -- reachable blocks
        local reach = {}
        local stack = {f.entryId}
        while #stack > 0 do
            local id = table.remove(stack)
            if id and not reach[id] and blockById[id] then
                reach[id] = true
                local t = blockById[id].transfer
                for _, key in ipairs{"target", "t", "f"} do
                    if t[key] then stack[#stack+1] = t[key] end
                end
            end
        end
        f.reach = reach
        -- register usage
        local used = {}
        for id in pairs(reach) do
            Lib.walk(blockById[id].stats, function(n)
                if n.kind == Kind.VariableExpression and regSet[n.symbol] then
                    used[n.symbol] = true
                end
            end)
            local t = blockById[id].transfer
            if t.cond then
                Lib.walk(t.cond, function(n)
                    if n.kind == Kind.VariableExpression and regSet[n.symbol] then
                        used[n.symbol] = true
                    end
                end)
            end
        end
        for s in pairs(used) do
            local rs = newName("r")
            fc.names[s] = {state = "local", nameSym = rs}
            fc.owned[rs] = true
        end
        -- cap-index registers: a reg assigned exactly once, from Q[n] (the
        -- closure's upvalue list), is a stable alias for that cap. Map every
        -- read/write of it straight to the cap variable.
        do
            local capAssigns, multi = {}, {}
            for id in pairs(reach) do
                for _, st in ipairs(blockById[id].stats) do
                    if st.kind == Kind.AssignmentStatement and #st.lhs == 1
                        and st.lhs[1].kind == Kind.AssignmentVariable
                        and st.rhs[1] and st.rhs[1].kind == Kind.IndexExpression
                        and st.rhs[1].base.kind == Kind.VariableExpression
                        and st.rhs[1].base.symbol == upvalsSym
                        and st.rhs[1].index.kind == Kind.NumberExpression
                        and fc.caps[Lib.numval(st.rhs[1].index)] then
                        local reg = st.lhs[1].symbol
                        if capAssigns[reg] then multi[reg] = true end
                        capAssigns[reg] = Lib.numval(st.rhs[1].index)
                    end
                end
            end
            fc.capSet = fc.capSet or {}
            for _, cap in pairs(fc.caps) do fc.capSet[cap] = true end
            for reg, n in pairs(capAssigns) do
                if not multi[reg] then
                    fc.names[reg] = {state = "capref", nameSym = fc.caps[n]}
                end
            end
        end
        -- entry block: params & vararg (param bindings may be inside parallel
        -- assignments like `a, b = args[1], 2`)
        local entry = blockById[f.entryId]
        do
            local keep = {}
            for _, st in ipairs(entry.stats) do
                if st.kind == Kind.AssignmentStatement then
                    local keptLhs, keptRhs = {}, {}
                    for li, l in ipairs(st.lhs) do
                        local rhs = st.rhs[li]
                        local boundParam = false
                        if l.kind == Kind.AssignmentVariable and rhs ~= nil then
                            if rhs.kind == Kind.IndexExpression
                                and rhs.base.kind == Kind.VariableExpression
                                and rhs.base.symbol == argsSym
                                and rhs.index.kind == Kind.NumberExpression
                                and Lib.numval(rhs.index) <= f.arity then
                                local reg = l.symbol
                                local pn = fc.names[reg] and fc.names[reg].nameSym or newName("p")
                                fc.paramNames[Lib.numval(rhs.index)] = pn
                                fc.names[reg] = {state = "local", nameSym = pn}
                                fc.owned[pn] = true
                                boundParam = true
                                if os.getenv("DEOB_DEBUG") then
                                    Lib.log(string.format("  [dbg] entry drop: param %d -> %s (fn %s, arity %d)",
                                        Lib.numval(rhs.index), tostring(pn.name), tostring(f.entryId), f.arity))
                                end
                            elseif rhs.kind == Kind.VariableExpression and rhs.symbol == argsSym then
                                fc.varargSym = l.symbol
                                fc.names[l.symbol] = {state = "vararg"}
                                boundParam = true
                            end
                        end
                        if not boundParam then
                            keptLhs[#keptLhs+1] = l
                            keptRhs[#keptRhs+1] = rhs
                        end
                    end
                    if #keptLhs > 0 then
                        keep[#keep+1] = Ast.AssignmentStatement(keptLhs, keptRhs)
                    end
                else
                    keep[#keep+1] = st
                end
            end
            entry.stats = keep
            if os.getenv("DEOB_DEBUG") then
                local npn = 0
                for _ in pairs(fc.paramNames) do npn = npn + 1 end
                Lib.log(string.format("  [dbg] fn %s entry: %d stats kept, paramNames=%d, arity=%d",
                    tostring(f.entryId), #keep, npn, f.arity))
                for _, st in ipairs(keep) do
                    Lib.log("    [dbg] entry stat: " .. tostring(st.kind) ..
                        (st.kind == Kind.AssignmentStatement and (" lhs1=" ..
                            tostring(st.lhs[1].symbol and st.lhs[1].symbol.name) .. " rhs1=" ..
                            tostring(st.rhs[1] and st.rhs[1].kind)) or ""))
                end
            end
        end
        -- closure discovery
        for id in pairs(reach) do
            Lib.walk(blockById[id].stats, function(n)
                if n.kind == Kind.FunctionCallExpression and n.base.kind == Kind.VariableExpression then
                    local cr = M.creatorBySym[n.base.symbol]
                    if cr and n.args[1] and n.args[1].kind == Kind.NumberExpression then
                        local target = Lib.numval(n.args[1])
                        local child = getFn(target)
                        child.arity = cr.vararg and 0 or cr.arity
                        child.vararg = cr.vararg and true or false
                        -- store the RAW cap expressions; they are resolved
                        -- lazily at child-build time with the parent's FINAL
                        -- fc mappings (the rewrite may reassign names, e.g.
                        -- allocUpval registers become cells)
                        local capsExprs = {}
                        local ce = n.args[2]
                        if ce and ce.kind == Kind.TableConstructorExpression then
                            for ci, en in ipairs(ce.entries) do
                                capsExprs[ci] = en.value
                            end
                        end
                        child.capsExprs = capsExprs
                        child.parentFc = fc
                        f.children[#f.children+1] = child
                    elseif cr then
                        if os.getenv("DEOB_DEBUG") then
                            Lib.log("  [dbg] creator call with non-literal id in block " ..
                                tostring(id) .. " (arg kind: " .. tostring(n.args[1] and n.args[1].kind) .. ")")
                        end
                    end
                end
            end)
        end
        -- rewrite reachable blocks
        for id in pairs(reach) do
            blockById[id].out = rewriteBlockStats(blockById[id].stats, fc,
                blockById[id].transfer and blockById[id].transfer.type == "return")
        end
        -- structurize
        local St = require("structure")
        local body, ok = St.structure(nil, fc, f, blockById, {
            posSym = posSym, retSym = retSym, regSet = regSet, M = M,
            rw = rw,
        })
        if not ok then
            Lib.log("  [Cff] structuring failed at function " .. tostring(f.entryId))
            return false
        end
        -- assemble
        local params = {}
        for i = 1, f.arity do
            params[i] = fc.paramNames[i] or newName("p")
        end
        if f.vararg then params[#params+1] = Ast.VarargExpression() end
        local paramSet = {}
        for _, p in ipairs(params) do
            -- params entries are LocalSymbol objects (or the VarargExpression)
            if type(p) == "table" and p.kind == "LocalSymbol" then
                paramSet[p] = true
            end
        end
        local decls = {}
        for _, info in pairs(fc.names) do
            if info.nameSym and not paramSet[info.nameSym] then
                decls[#decls+1] = info.nameSym
            end
        end
        for s in pairs(fc.extras) do
            decls[#decls+1] = s
        end
        local bodyStats = {}
        if #decls > 0 then
            bodyStats[#bodyStats+1] = Ast.LocalVariableDeclaration(decls, {})
        end
        for _, s in ipairs(body) do bodyStats[#bodyStats+1] = s end
        -- declaration repair: every fresh symbol this function OWNS and
        -- references in its own body (excluding nested function literals,
        -- which carry their own decls) must be declared here
        do
            local have = {}
            for _, s in ipairs(decls) do have[s] = true end
            for _, p in ipairs(params) do
                if type(p) == "table" and p.kind == "LocalSymbol" then
                    have[p] = true
                end
            end
            local missing = {}
            local function scanLocal(node)
                if type(node) ~= "table" then return end
                if node.kind == Kind.FunctionLiteralExpression then return end
                if (node.kind == Kind.VariableExpression
                    or node.kind == Kind.AssignmentVariable) and node.symbol then
                    if allFresh[node.symbol] and fc.owned[node.symbol] and not have[node.symbol] then
                        missing[node.symbol] = true
                    end
                end
                if node.kind == Kind.Block or (node.statements and type(node.statements) == "table") then
                    for _, st in ipairs(node.statements or {}) do scanLocal(st) end
                end
                if node.kind == Kind.IfStatement then
                    for _, ei in ipairs(node.elseifs or {}) do
                        scanLocal(ei.condition); scanLocal(ei.body)
                    end
                    if node.elsebody then scanLocal(node.elsebody) end
                end
                if node.entries then
                    for _, e in ipairs(node.entries) do
                        if e.key then scanLocal(e.key) end
                        scanLocal(e.value)
                    end
                end
                for _, fld in ipairs{"lhs", "rhs", "base", "index", "condition",
                    "true_value", "false_value", "initialValue", "finalValue", "incrementBy"} do
                    local c = node[fld]
                    if type(c) == "table" and type(c.kind) == "string" then scanLocal(c) end
                end
                for _, fld in ipairs{"args", "expressions"} do
                    local c = node[fld]
                    if type(c) == "table" then
                        for _, item in ipairs(c) do
                            if type(item) == "table" and type(item.kind) == "string" then scanLocal(item) end
                        end
                    end
                end
            end
            for _, st in ipairs(bodyStats) do scanLocal(st) end
            for s in pairs(missing) do
                decls[#decls+1] = s
                have[s] = true
            end
            if next(missing) then
                bodyStats[1] = Ast.LocalVariableDeclaration(decls, {})
            end
        end
        if os.getenv("DEOB_DEBUG") then
            local dn = {}
            for _, s in ipairs(decls) do dn[#dn+1] = tostring(s.name) end
            Lib.log(string.format("  [dbg] fn %s decls(%d): %s", tostring(f.entryId), #decls, table.concat(dn, ",")))
        end
        f.fnAst = Ast.FunctionLiteralExpression(params, Ast.Block(bodyStats))
        -- build children, then inline their literals at creation sites
        local remainingCreator = {}
        for _, ch in ipairs(f.children) do
            if not buildFunction(ch) then return false end
        end
        local childAst = {}
        for _, ch in ipairs(f.children) do childAst[ch.entryId] = ch.fnAst end
        for _, st in ipairs(bodyStats) do
            Lib.walk(st, function(n)
                if n.kind == Kind.FunctionCallExpression and n.base.kind == Kind.VariableExpression
                    and M.creatorBySym[n.base.symbol] then
                    if os.getenv("DEOB_DEBUG") then
                        local a1 = n.args[1]
                        Lib.log(string.format("  [dbg] inline walk: creator %s call id=%s in fn %s -> child=%s",
                            tostring(n.base.symbol.name),
                            a1 and a1.kind == Kind.NumberExpression and tostring(Lib.numval(a1)) or (a1 and a1.kind or "?"),
                            tostring(f.entryId),
                            tostring(a1 and a1.kind == Kind.NumberExpression and childAst[Lib.numval(a1)] ~= nil)))
                    end
                end
                if n.kind == Kind.FunctionCallExpression and n.base.kind == Kind.VariableExpression
                    and M.creatorBySym[n.base.symbol]
                    and n.args[1] and n.args[1].kind == Kind.NumberExpression then
                    local target = Lib.numval(n.args[1])
                    local chAst = childAst[target]
                    if chAst then
                        for k2, v2 in pairs(chAst) do n[k2] = v2 end
                    else
                        remainingCreator[#remainingCreator+1] = target
                    end
                end
            end)
        end
        if #remainingCreator > 0 then
            Lib.log("  [Cff] creator call(s) without inlinable child (id " ..
                table.concat(remainingCreator, ",") .. ") in fn " .. tostring(f.entryId) ..
                " - devirtualization unsafe")
            return false
        end
        -- rewrite env-param accesses (env[k]) into plain global accesses: the
        -- rebuilt code runs in the chunk's own environment and the env param
        -- is bound to `getfenv() or _ENV` at the wrapper call site, so
        -- env["string"] is semantically the global `string`. String-literal
        -- slot values are tracked sequentially per block so indices like
        -- `loc = "string" ... env[loc]` resolve too.
        do
            local rwStats
            local knownStr
            -- resolve a string constant from a literal or a tracked slot copy
            local function strval(r, slots)
                if not r then return nil end
                if r.kind == Kind.StringExpression then return r.value end
                if r.kind == Kind.VariableExpression and r.symbol then
                    local v = slots[r.symbol]
                    if type(v) == "string" then return v end
                end
                return nil
            end
            knownStr = function(e, slots)
                if not e then return nil end
                if e.kind == Kind.StringExpression then return e.value end
                if e.kind == Kind.VariableExpression and e.symbol then
                    local v = slots[e.symbol]
                    if type(v) == "string" then return v end
                end
                return nil
            end
            local rwExpr
            rwExpr = function(e, slots)
                if type(e) ~= "table" or not e.kind then return e end
                if e.kind == Kind.IndexExpression and e.base.kind == Kind.VariableExpression
                    and e.base.symbol == envSym then
                    local s = knownStr(e.index, slots)
                    if s then return Ast.GlobalVariableExpression(s) end
                    -- dynamic key: the VM's env is the chunk's own environment
                    -- (bound via getfenv() at the wrapper), so a dynamic access
                    -- is equivalent to a _G access; rewrite it so the rebuilt
                    -- body no longer references the env parameter
                    local idx = rwExpr(e.index, slots)
                    return Ast.IndexExpression(Ast.GlobalVariableExpression("_G"), idx)
                end
                if e.lhs ~= nil or e.rhs ~= nil then
                    return Lib.rebuildExpr(e, rwExpr(e.lhs, slots), rwExpr(e.rhs, slots))
                end
                if e.kind == Kind.FunctionCallExpression then
                    local b = rwExpr(e.base, slots)
                    local args = {}
                    for _, a in ipairs(e.args) do args[#args+1] = rwExpr(a, slots) end
                    if b == e.base and #args == #e.args then
                        local same = true
                        for ai, a in ipairs(args) do if a ~= e.args[ai] then same = false break end end
                        if same then return e end
                    end
                    return Ast.FunctionCallExpression(b, args)
                end
                if e.kind == Kind.IndexExpression then
                    local b, i2 = rwExpr(e.base, slots), rwExpr(e.index, slots)
                    if b == e.base and i2 == e.index then return e end
                    return Ast.IndexExpression(b, i2)
                end
                if e.kind == Kind.FunctionLiteralExpression then
                    local inner = rwStats(e.body and e.body.statements or {}, {})
                    return Ast.FunctionLiteralExpression(e.args, Ast.Block(inner))
                end
                return e
            end
            rwStats = function(stats, slots)
                local out = {}
                for _, st in ipairs(stats) do
                    local k = st.kind
                    if k == Kind.AssignmentStatement then
                        local lhs, rhs = {}, {}
                        for li, l in ipairs(st.lhs) do
                            if l.kind == Kind.AssignmentIndexing then
                                local b, i2 = rwExpr(l.base, slots), rwExpr(l.index, slots)
                                if b.kind == Kind.VariableExpression and b.symbol == envSym then
                                    local s = knownStr(i2, slots)
                                    if s then
                                        lhs[#lhs+1] = Ast.AssignmentGlobalVariable(s)
                                        rhs[#rhs+1] = rwExpr(st.rhs[li], slots)
                                    else
                                        lhs[#lhs+1] = Ast.AssignmentIndexing(b, i2)
                                        rhs[#rhs+1] = rwExpr(st.rhs[li], slots)
                                    end
                                else
                                    if b == l.base and i2 == l.index then lhs[#lhs+1] = l
                                    else lhs[#lhs+1] = Ast.AssignmentIndexing(b, i2) end
                                    rhs[#rhs+1] = rwExpr(st.rhs[li], slots)
                                end
                            else
                                lhs[#lhs+1] = l
                                rhs[#rhs+1] = rwExpr(st.rhs[li], slots)
                            end
                        end
                        out[#out+1] = Ast.AssignmentStatement(lhs, rhs)
                        for li, r in ipairs(rhs) do
                            local l = lhs[li]
                            local sym = l and (l.symbol or (l.base and nil))
                            if sym and r then
                                local sv = strval(r, slots)
                                if sv then slots[sym] = sv
                                else slots[sym] = nil end
                            end
                        end
                    elseif k == Kind.LocalVariableDeclaration then
                        local exprs = {}
                        for li, e2 in ipairs(st.expressions) do exprs[#exprs+1] = rwExpr(e2, slots) end
                        out[#out+1] = Ast.LocalVariableDeclaration(st.symbols, exprs)
                        for li, sym in ipairs(st.symbols) do
                            local r = exprs[li]
                            local sv = strval(r, slots)
                            if sv then slots[sym] = sv
                            else slots[sym] = nil end
                        end
                    elseif k == Kind.FunctionCallStatement then
                        out[#out+1] = Ast.FunctionCallStatement(rwExpr(st.base, slots),
                            (function() local t = {} for _, a in ipairs(st.args) do t[#t+1] = rwExpr(a, slots) end return t end)())
                    elseif k == Kind.ReturnStatement then
                        local args = {}
                        for _, a in ipairs(st.args) do args[#args+1] = rwExpr(a, slots) end
                        out[#out+1] = Ast.ReturnStatement(args)
                    elseif k == Kind.DoStatement then
                        local inner = {}
                        for sk, sv in pairs(slots) do inner[sk] = sv end
                        out[#out+1] = Ast.DoStatement(Ast.Block(rwStats(st.body.statements, inner)))
                    elseif k == Kind.IfStatement then
                        local function swBlock(b)
                            if not b then return nil end
                            local inner = {}
                            for sk, sv in pairs(slots) do inner[sk] = sv end
                            return Ast.Block(rwStats(b.statements, inner))
                        end
                        local elseifs = {}
                        for _, ei in ipairs(st.elseifs or {}) do
                            elseifs[#elseifs+1] = {condition = rwExpr(ei.condition, slots),
                                body = swBlock(ei.body)}
                        end
                        out[#out+1] = Ast.IfStatement(rwExpr(st.condition, slots),
                            swBlock(st.body), elseifs, swBlock(st.elsebody))
                    elseif k == Kind.WhileStatement then
                        local inner = {}
                        for sk, sv in pairs(slots) do inner[sk] = sv end
                        out[#out+1] = Ast.WhileStatement(
                            Ast.Block(rwStats(st.body.statements, inner)), rwExpr(st.condition, slots))
                    elseif k == Kind.RepeatStatement then
                        local inner = {}
                        for sk, sv in pairs(slots) do inner[sk] = sv end
                        out[#out+1] = Ast.RepeatStatement(rwExpr(st.condition, slots),
                            Ast.Block(rwStats(st.body.statements, inner)))
                    elseif k == Kind.ForStatement then
                        local inner = {}
                        for sk, sv in pairs(slots) do inner[sk] = sv end
                        out[#out+1] = Ast.ForStatement(st.scope and st.id or st.id,
                            rwExpr(st.initialValue, slots), rwExpr(st.finalValue, slots),
                            rwExpr(st.incrementBy, slots),
                            Ast.Block(rwStats(st.body.statements, inner)))
                    elseif k == Kind.ForInStatement then
                        local exprs = {}
                        for _, e2 in ipairs(st.expressions) do exprs[#exprs+1] = rwExpr(e2, slots) end
                        out[#out+1] = Ast.ForInStatement(st.symbols or st.ids, exprs,
                            Ast.Block(rwStats(st.body.statements, {})))
                    else
                        out[#out+1] = st
                    end
                end
                return out
            end
            bodyStats = rwStats(bodyStats, {})
            -- fnAst was built from the pre-rewrite list; re-point it
            if f.fnAst and f.fnAst.body then f.fnAst.body.statements = bodyStats end
        end
        -- unrecoverable-reference gate: after rewriting, the rebuilt body must
        -- not reference ANY machinery symbol or container param. The sweep
        -- would nil those out (producing broken semantics). Function-literal
        -- helpers referenced by rebuilt bodies are collectable candidates for
        -- top-level hoisting (see post-build pass); everything else bails and
        -- lets the driver fall back to static-only mode.
        do
            local bad = {}
            for _, key in ipairs{"container", "pack", "unpackPacked", "callFunction",
                "allocUpval", "freeUpval", "upvalsTable"} do
                if M[key] then bad[M[key]] = key end
            end
            for sym in pairs(M.creatorBySym) do bad[sym] = "creator" end
            for i2, l2 in ipairs(giant.lhs) do
                if l2.symbol then
                    local v2 = giant.rhs[i2]
                    if v2 and v2.kind == Kind.FunctionLiteralExpression then
                        bad[l2.symbol] = "helper"
                    elseif v2 and v2.kind == Kind.TableConstructorExpression then
                        bad[l2.symbol] = "table"
                    elseif v2 and v2.kind == Kind.NumberExpression then
                        bad[l2.symbol] = "counter"
                    else
                        bad[l2.symbol] = "helper"
                    end
                end
            end
            bad[posSym] = "pos"
            bad[argsSym] = "args"
            bad[upvalsSym] = "upvals"
            bad[envSym] = "env"
            if spillSym then bad[spillSym] = "spill" end
            if retSym then bad[retSym] = "ret" end
            if os.getenv("DEOB_DUMP_FN") == tostring(f.entryId) then
                local Unparser2 = require("prometheus.unparser")
                local up2 = Unparser2:new({LuaVersion = "Lua51"})
                local okTxt, txt = pcall(function()
                    return up2:unparseBlock({statements = bodyStats}, 0)
                end)
                local fh2 = io.open("/tmp/cff_body_" .. tostring(f.entryId) .. ".lua", "w")
                if fh2 then fh2:write(tostring(txt)); fh2:close() end
                Lib.log("  [dbg] dumped body of fn " .. tostring(f.entryId) ..
                    " (" .. #bodyStats .. " stats, ok=" .. tostring(okTxt) .. ")")
                -- per-statement kinds + pos-ref counts + individual unparse
                local posRefs = {}
                local roleCount = {}
                local function cntPos(node)
                    if type(node) ~= "table" then return end
                    if (node.kind == Kind.VariableExpression or node.kind == Kind.AssignmentVariable)
                        and bad[node.symbol] then
                        posRefs[#posRefs+1] = node
                        local rl = bad[node.symbol]
                        roleCount[rl] = (roleCount[rl] or 0) + 1
                    end
                    if node.kind == Kind.FunctionLiteralExpression then return end
                    for _, fld in ipairs{"lhs", "rhs", "base", "index", "condition",
                        "true_value", "false_value", "value", "initialValue", "finalValue", "incrementBy"} do
                        local c = node[fld]
                        if type(c) == "table" then
                            if c.kind then cntPos(c)
                            else for _, item in ipairs(c) do
                                if type(item) == "table" then
                                    if item.kind then cntPos(item)
                                    elseif type(item.value) == "table" and item.value.kind then cntPos(item.value) end
                                end
                            end end
                        end
                    end
                    for _, fld in ipairs{"args", "expressions"} do
                        local c = node[fld]
                        if type(c) == "table" then
                            for _, item in ipairs(c) do
                                if type(item) == "table" and item.kind then cntPos(item) end
                            end
                        end
                    end
                    if node.entries then
                        for _, e2 in ipairs(node.entries) do
                            if e2.key then cntPos(e2.key) end
                            cntPos(e2.value)
                        end
                    end
                    if node.kind == Kind.IfStatement then
                        for _, ei in ipairs(node.elseifs or {}) do
                            cntPos(ei.condition); cntPos(ei.body)
                        end
                        if node.elsebody then cntPos(node.elsebody) end
                    end
                    if type(node.body) == "table" and node.body.statements then
                        for _, s3 in ipairs(node.body.statements) do cntPos(s3) end
                    end
                    if node.statements then
                        for _, s3 in ipairs(node.statements) do cntPos(s3) end
                    end
                end
                for si, st in ipairs(bodyStats) do
                    posRefs = {}
                    roleCount = {}
                    cntPos(st)
                    local rc = {}
                    for rl, c2 in pairs(roleCount) do rc[#rc+1] = rl .. ":" .. c2 end
                    local one = select(2, pcall(function()
                        return up2:unparseBlock({statements = {st}}, 0)
                    end))
                    Lib.log(string.format("  [dbg]   stat#%d kind=%s badrefs=%d [%s] src=%s",
                        si, tostring(st.kind), #posRefs, table.concat(rc, ","),
                        tostring(one) and tostring(one):gsub("%s+", " "):sub(1, 120) or "?"))
                end
            end
            local badKind, badCount, badSymName = nil, 0, nil
            local function scanBad(node)
                if type(node) ~= "table" then return end
                if (node.kind == Kind.VariableExpression
                    or node.kind == Kind.AssignmentVariable) and bad[node.symbol] then
                    if not badKind then
                        badKind = bad[node.symbol]
                        badSymName = tostring(node.symbol and node.symbol.name)
                    end
                    badCount = badCount + 1
                    hoistCandidates[node.symbol] = bad[node.symbol]
                end
                if node.kind == Kind.FunctionLiteralExpression then return end -- children checked separately
                if node.entries then
                    for _, e in ipairs(node.entries) do
                        if e.key then scanBad(e.key) end
                        scanBad(e.value)
                    end
                end
                for _, fld in ipairs{"lhs", "rhs", "base", "index", "condition",
                    "true_value", "false_value", "initialValue", "finalValue", "incrementBy", "value"} do
                    local c = node[fld]
                    if type(c) == "table" then
                        if c.kind then scanBad(c)
                        else for _, item in ipairs(c) do
                            if type(item) == "table" then
                                if item.kind then scanBad(item)
                                elseif item.value and item.value.kind then scanBad(item.value) end
                            end
                        end end
                    end
                end
                for _, fld in ipairs{"args", "expressions"} do
                    local c = node[fld]
                    if type(c) == "table" then
                        for _, item in ipairs(c) do
                            if type(item) == "table" and item.kind then scanBad(item) end
                        end
                    end
                end
                if node.kind == Kind.IfStatement then
                    for _, ei in ipairs(node.elseifs or {}) do
                        scanBad(ei.condition); scanBad(ei.body)
                    end
                    if node.elsebody then scanBad(node.elsebody) end
                end
                if type(node.body) == "table" and node.body.statements then
                    for _, st in ipairs(node.body.statements) do scanBad(st) end
                end
                if node.statements then
                    for _, st in ipairs(node.statements) do scanBad(st) end
                end
            end
            for si, st in ipairs(bodyStats) do
                badKind, badCount, badSymName = nil, 0, nil
                scanBad(st)
                if badKind and os.getenv("DEOB_DEBUG") then
                    local okTxt, txt = pcall(function()
                        local Unparser2 = require("prometheus.unparser")
                        local up2 = Unparser2:new({LuaVersion = "Lua51"})
                        return up2:unparseBlock({statements = {st}}, 0)
                    end)
                    Lib.log(string.format("  [dbg] bad ref stmt #%d sym=%s kind=%s src=%s",
                        si, badSymName, tostring(st.kind), okTxt and tostring(txt):sub(1, 3000) or "?"))
                end
            end
            local keepMachinery = false
            for sym, role in pairs(hoistCandidates) do
                if role == "helper" then
                    -- collectable for top-level hoisting
                elseif role == "pack" or role == "unpackPacked" or role == "callFunction"
                    or role == "args" or role == "table" or role == "creator"
                    or role == "counter" then
                    -- legitimately referenced: the rebuilt function keeps its
                    -- signature/params, and register-file tables survive until
                    -- the VM devirtualization pass eliminates them
                else
                    -- machinery param references (pos/upvals/env/spill/ret):
                    -- keep the machinery line alive so they stay valid
                    keepMachinery = true
                    Lib.log(string.format("  [Cff] %d %s reference(s) (sym %s) in fn %s - keeping machinery line",
                        badCount, role, tostring(sym and sym.name), tostring(f.entryId)))
                end
            end
            M.keepMachinery = keepMachinery
        end
        return true
    end

    -- sweep residual machinery references from rebuilt bodies
    local machinerySyms = {}
    for _, key in ipairs{"container", "pack", "unpackPacked", "callFunction",
        "allocUpval", "freeUpval", "upvalsTable"} do
        if M[key] then machinerySyms[M[key]] = key end
    end
    for sym in pairs(M.creatorBySym) do machinerySyms[sym] = "creator" end
    -- every function literal and empty table on the machinery line is machinery
    for i, l in ipairs(giant.lhs) do
        local v = giant.rhs[i]
        if v and v.kind == Kind.FunctionLiteralExpression then
            machinerySyms[l.symbol] = machinerySyms[l.symbol] or "helper"
        elseif v and v.kind == Kind.TableConstructorExpression and #v.entries == 0 then
            -- register-file tables are kept: the rebuilt VM runtime still uses
            -- them and the VM devirtualization pass removes them afterwards
        elseif v and v.kind == Kind.NumberExpression then
            machinerySyms[l.symbol] = "counter"
        end
    end
    local sweepStats
    local function sweepExpr(e)
        if e == nil or type(e) ~= "table" or not e.kind then return e end
        if e.kind == Kind.FunctionCallExpression and e.base.kind == Kind.VariableExpression
            and (machinerySyms[e.base.symbol] == "allocUpval"
                 or machinerySyms[e.base.symbol] == "freeUpval") then
            return Ast.NumberExpression(0)
        end
        if e.kind == Kind.VariableExpression and machinerySyms[e.base and e.base.symbol or e.symbol] then
            return Ast.NilExpression()
        end
        if e.kind == Kind.VariableExpression and machinerySyms[e.symbol] then
            return Ast.NilExpression()
        end
        if e.lhs ~= nil or e.rhs ~= nil then
            local l, r = sweepExpr(e.lhs), sweepExpr(e.rhs)
            if l == e.lhs and r == e.rhs then return e end
            return Lib.rebuildExpr(e, l, r)
        end
        if e.kind == Kind.FunctionCallExpression then
            local b = sweepExpr(e.base)
            local args = {}
            for _, a in ipairs(e.args) do args[#args+1] = sweepExpr(a) end
            return Ast.FunctionCallExpression(b, args)
        end
        if e.kind == Kind.IndexExpression then
            local b, i2 = sweepExpr(e.base), sweepExpr(e.index)
            if b == e.base and i2 == e.index then return e end
            return Ast.IndexExpression(b, i2)
        end
        return e
    end
    sweepStats = function(stats)
        local out = {}
        for _, st in ipairs(stats) do
            local drop = false
            if st.kind == Kind.FunctionCallStatement and st.base.kind == Kind.VariableExpression
                and machinerySyms[st.base.symbol] then
                drop = true
            elseif st.kind == Kind.AssignmentStatement then
                for _, l in ipairs(st.lhs) do
                    local sym = l.symbol or (l.base and l.base.symbol)
                    if sym and machinerySyms[sym] then drop = true end
                end
            elseif st.kind == Kind.LocalVariableDeclaration then
                for _, s2 in ipairs(st.symbols) do
                    if machinerySyms[s2] then drop = true end
                end
            end
            if not drop then
                -- sweep expressions inside the statement
                if st.kind == Kind.AssignmentStatement then
                    local lhs, rhs = {}, {}
                    for li, l in ipairs(st.lhs) do
                        if l.kind == Kind.AssignmentIndexing then
                            lhs[#lhs+1] = Ast.AssignmentIndexing(
                                sweepExpr(l.base), sweepExpr(l.index))
                        else
                            lhs[#lhs+1] = l
                        end
                        rhs[#rhs+1] = sweepExpr(st.rhs[li])
                    end
                    out[#out+1] = Ast.AssignmentStatement(lhs, rhs)
                elseif st.kind == Kind.FunctionCallStatement then
                    out[#out+1] = Ast.FunctionCallStatement(
                        sweepExpr(st.base), (function() local t = {} for _, a in ipairs(st.args) do t[#t+1] = sweepExpr(a) end return t end)())
                elseif st.kind == Kind.DoStatement then
                    out[#out+1] = Ast.DoStatement(Ast.Block(sweepStats(st.body.statements)))
                elseif st.kind == Kind.ReturnStatement then
                    local args = {}
                    for _, a in ipairs(st.args) do args[#args+1] = sweepExpr(a) end
                    out[#out+1] = Ast.ReturnStatement(args)
                else
                    -- generic recursion for control flow / declarations
                    local kind = st.kind
                    if kind == Kind.IfStatement then
                        local function swBlock(b)
                            if not b then return nil end
                            return Ast.Block(sweepStats(b.statements))
                        end
                        local elseifs = {}
                        for _, ei in ipairs(st.elseifs or {}) do
                            elseifs[#elseifs+1] = {condition = sweepExpr(ei.condition),
                                body = swBlock(ei.body)}
                        end
                        out[#out+1] = Ast.IfStatement(sweepExpr(st.condition),
                            swBlock(st.body), elseifs, swBlock(st.elsebody))
                    elseif kind == Kind.WhileStatement then
                        out[#out+1] = Ast.WhileStatement(
                            Ast.Block(sweepStats(st.body.statements)), sweepExpr(st.condition))
                    elseif kind == Kind.RepeatStatement then
                        out[#out+1] = Ast.RepeatStatement(sweepExpr(st.condition),
                            Ast.Block(sweepStats(st.body.statements)))
                    elseif kind == Kind.ForStatement then
                        out[#out+1] = Ast.ForStatement(st.scope and st.id or st.id,
                            sweepExpr(st.initialValue), sweepExpr(st.finalValue),
                            sweepExpr(st.incrementBy),
                            Ast.Block(sweepStats(st.body.statements)))
                    elseif kind == Kind.ForInStatement then
                        local exprs = {}
                        for _, e2 in ipairs(st.expressions) do exprs[#exprs+1] = sweepExpr(e2) end
                        out[#out+1] = Ast.ForInStatement(st.symbols or st.ids, exprs,
                            Ast.Block(sweepStats(st.body.statements)))
                    elseif kind == Kind.LocalVariableDeclaration then
                        local exprs = {}
                        for _, e2 in ipairs(st.expressions) do exprs[#exprs+1] = sweepExpr(e2) end
                        out[#out+1] = Ast.LocalVariableDeclaration(st.symbols, exprs)
                    elseif kind == Kind.LocalFunctionDeclaration then
                        out[#out+1] = Ast.LocalFunctionDeclaration(st.symbol, st.args,
                            Ast.Block(sweepStats(st.body.statements)))
                    elseif kind == Kind.FunctionDeclaration then
                        out[#out+1] = Ast.FunctionDeclaration(st.target, st.indices or {}, st.args,
                            Ast.Block(sweepStats(st.body.statements)))
                    elseif kind == Kind.NopStatement then
                        -- drop
                    else
                        out[#out+1] = st
                    end
                end
            end
        end
        return out
    end
    C._sweepStats = sweepStats

    local root = getFn(startId)
    root.vararg = true
    if os.getenv("DEOB_DEBUG") then
        Lib.log("  [dbg] root entry block id: " .. tostring(startId))
        local eb = blockById[startId]
        Lib.log("  [dbg] entry block stats: " .. #eb.stats)
        local function dumpNode(n, depth)
            local out = string.rep(" ", depth) .. tostring(n.kind)
            if n.kind == Kind.NumberExpression then out = out .. " " .. tostring(Lib.numval(n)) end
            if n.kind == Kind.StringExpression then out = out .. " " .. tostring(n.value) end
            if n.symbol and n.symbol.name then out = out .. " [sym:" .. n.symbol.name .. "]" end
            Lib.log(out)
            for _, fld in ipairs{"lhs", "rhs", "condition", "base", "index", "true_value", "false_value"} do
                if type(n[fld]) == "table" and n[fld].kind then dumpNode(n[fld], depth + 1) end
            end
            for _, fld in ipairs{"statements", "args", "rhs", "expressions", "entries"} do
                if type(n[fld]) == "table" then
                    for _, c in ipairs(n[fld]) do
                        if type(c) == "table" and c.kind then dumpNode(c, depth + 1) end
                    end
                end
            end
        end
        for bi, st in ipairs(eb.stats) do
            dumpNode(st, 1)
        end
        -- same search as the inline step, run pre-build
        do
            local foundAny = false
            local function directScan(stats, bid)
                for _, st in ipairs(stats) do
                    if st.kind == Kind.AssignmentStatement and st.rhs[1]
                        and st.rhs[1].kind == Kind.FunctionCallExpression
                        and st.rhs[1].args[1] and st.rhs[1].args[1].kind == Kind.NumberExpression
                        and Lib.numval(st.rhs[1].args[1]) == 16615136
                        and st.rhs[1].args[2] and st.rhs[1].args[2].kind == Kind.TableConstructorExpression
                        and #st.rhs[1].args[2].entries == 0 then
                        foundAny = true
                        Lib.log("  [dbg] directScan: found call in block " .. tostring(bid))
                    end
                end
            end
            for bid, blk in pairs(blockById) do
                directScan(blk.stats, bid)
                Lib.walk(blk.stats, function(m)
                    if m.kind == Kind.FunctionCallExpression
                        and m.args[1] and m.args[1].kind == Kind.NumberExpression
                        and Lib.numval(m.args[1]) == 16615136
                        and m.args[2] and m.args[2].kind == Kind.TableConstructorExpression
                        and #m.args[2].entries == 0 then
                        Lib.log("  [dbg] walkScan: found call in block " .. tostring(bid))
                    end
                end)
            end
            Lib.log("  [dbg] pre-build search found: " .. tostring(foundAny))
        end
    end
    if not buildFunction(root) then return false end

    -- hoist helpers referenced by rebuilt bodies: re-emit their original
    -- function-literal bindings as top-level locals so the references stay
    -- valid after the machinery line is dropped. Dependency-closed over the
    -- hoist set (a helper may call another helper, e.g. createVarargClosure
    -- calls pack); the sweep must keep their references, so the symbols are
    -- removed from machinerySyms below.
    local hoistDecls = nil
    if next(hoistCandidates) and not M.keepMachinery then
        local symToIdx = {}
        for i2, l2 in ipairs(giant.lhs) do symToIdx[l2.symbol] = i2 end
        local hoist = {}
        local queue = {}
        for sym, role3 in pairs(hoistCandidates) do
            if role3 == "helper" then
                if not hoist[sym] then hoist[sym] = true; queue[#queue+1] = sym end
            end
        end
        local okHoist = true
        local seen = {}
        while #queue > 0 and okHoist do
            local sym = table.remove(queue)
            if not seen[sym] then
                seen[sym] = true
                local idx = symToIdx[sym]
                local rhs = idx and giant.rhs[idx]
                if not rhs or rhs.kind ~= Kind.FunctionLiteralExpression then
                    okHoist = false
                    Lib.log(string.format("  [Cff] helper hoist: sym %s is not a function literal - keeping machinery line",
                        tostring(sym and sym.name)))
                    break
                end
                Lib.walk(rhs, function(n3)
                    if n3.kind == Kind.VariableExpression and machinerySyms[n3.symbol]
                        and not hoist[n3.symbol] then
                        local role2 = machinerySyms[n3.symbol]
                        if role2 == "helper" or role2 == "pack" or role2 == "unpackPacked"
                            or role2 == "callFunction" then
                            hoist[n3.symbol] = true
                            queue[#queue+1] = n3.symbol
                        elseif role2 == "creator" or role2 == "table" or role2 == "counter" then
                            -- creators/tables/counters stay on the machinery
                            -- line; the rebuilt body references them in place
                        else
                            okHoist = false
                        end
                    end
                end)
            end
        end
        if not okHoist then
            Lib.log("  [Cff] helper hoist: non-function dependency - keeping machinery line")
            hoistDecls = nil
            M.keepMachinery = true
        end
        -- topo order: helper decls must precede helpers they reference
        local deps = {}
        for sym in pairs(hoist) do
            local idx = symToIdx[sym]
            local list = {}
            if idx then
                Lib.walk(giant.rhs[idx], function(n3)
                    if n3.kind == Kind.VariableExpression and hoist[n3.symbol] and n3.symbol ~= sym then
                        list[n3.symbol] = true
                    end
                end)
            end
            deps[sym] = list
        end
        local order, placed, guardCount = {}, {}, 0
        local function place(sym)
            if placed[sym] then return end
            guardCount = guardCount + 1
            if guardCount > 200 then error("cff hoist: dependency cycle") end
            for dep in pairs(deps[sym]) do place(dep) end
            placed[sym] = true
            order[#order+1] = sym
        end
        local okTopo, topoErr = pcall(function()
            for sym in pairs(hoist) do place(sym) end
        end)
        if not okTopo then
            Lib.log("  [Cff] helper hoist: " .. tostring(topoErr) .. " - keeping machinery line")
            hoistDecls = nil
            M.keepMachinery = true
        end
        hoistDecls = {}
        for _, sym in ipairs(order) do
            local idx = symToIdx[sym]
            hoistDecls[#hoistDecls+1] = Ast.LocalVariableDeclaration({sym}, {giant.rhs[idx]})
        end
        for sym in pairs(hoist) do machinerySyms[sym] = nil end
        local names = {}
        for _, sym in ipairs(order) do names[#names+1] = tostring(sym.name) end
        Lib.log("  [Cff] hoisted " .. #order .. " helper(s) for rebuilt references: " .. table.concat(names, ","))
    end

    -- root output: statements of the root function body, replacing the wrapper's
    -- return call; drop the machinery giant-assignment (its symbols are the
    -- removed wrapper's params and would dangle at top level)
    local outStats = {}
    local topRetIdx = nil
    for idx, st in ipairs(ast.body.statements) do
        if st.kind == Kind.ReturnStatement and #st.args == 1
            and st.args[1].kind == Kind.FunctionCallExpression
            and st.args[1].base == wrapperFn then
            topRetIdx = idx
        end
    end
    -- native item initializers: the container's first params are the function
    -- node's item params (tonumber, error, unpack, ...), bound positionally to
    -- the wrapper call's native arguments; rebuilt code references them, so
    -- re-declare each referenced item symbol with its native initializer
    local itemInit = {}
    do
        local wrapperCallArgs = nil
        if topRetIdx then
            local ret = ast.body.statements[topRetIdx]
            if ret.args[1].args then wrapperCallArgs = ret.args[1].args end
        end
        if wrapperCallArgs then
            local Unparser = require("prometheus.unparser")
            local up = Unparser:new({LuaVersion = "Lua51"})
            local Parser2 = require("prometheus.parser")
            local Enums2 = require("prometheus.enums")
            for i = 1, math.min(#(wrapperFn.args or {}), #wrapperCallArgs) do
                local psym = wrapperFn.args[i].symbol
                local native = wrapperCallArgs[i]
                if psym and native and native.kind then
                    local ok2, frag = pcall(function()
                        return up:unparseExpression(native, 0)
                    end)
                    if os.getenv("DEOB_DEBUG") then
                        Lib.log(string.format("  [dbg] itemInit %d: param=%s argkind=%s ok=%s frag=%s",
                            i, tostring(psym.name), tostring(native.kind), tostring(ok2),
                            tostring(frag and frag:sub(1, 60))))
                    end
                    if ok2 and type(frag) == "string" then
                        local p2 = Parser2:new({LuaVersion = Enums2.LuaVersion.Lua51})
                        local ok3, ast2 = pcall(function()
                            return p2:parse("return " .. frag, "=deob-item")
                        end)
                        if ok3 and ast2 and ast2.body.statements[1] then
                            itemInit[psym] = ast2.body.statements[1].args[1]
                        elseif os.getenv("DEOB_DEBUG") then
                            Lib.log("  [dbg] itemInit reparse failed: " .. tostring(ast2))
                        end
                    end
                end
            end
        end
    end
    local bodyBlock = root.fnAst.body
    local rootStats
    if M.keepMachinery then
        -- the rebuilt body references the machinery (helpers, register file,
        -- creators) in place: keep the machinery line and skip the sweep
        rootStats = bodyBlock.statements
    else
        rootStats = sweepStats(bodyBlock.statements)
    end
    -- hoisted helper decls go first (they may reference native item params,
    -- so they must precede the item scan but follow the item decls that the
    -- scan prepends)
    if hoistDecls then
        for i2 = #hoistDecls, 1, -1 do
            table.insert(rootStats, 1, hoistDecls[i2])
        end
    end
    if M.keepMachinery then
        -- the machinery symbols were the wrapper's params; at chunk level they
        -- need a declaration before the machinery assignment
        local msyms = {}
        for _, l2 in ipairs(giant.lhs) do
            if l2.symbol then msyms[#msyms+1] = l2.symbol end
        end
        if #msyms > 0 then
            table.insert(rootStats, 1, Ast.LocalVariableDeclaration(msyms, {}))
        end
        table.insert(rootStats, 2, giant)
    end
    -- declare referenced item symbols
    do
        local needed = {}
        Lib.walk({kind = "Block", statements = rootStats}, function(n)
            if n.kind == Kind.VariableExpression and itemInit[n.symbol] then
                needed[n.symbol] = true
            end
        end)
        if os.getenv("DEOB_DEBUG") then
            local names = {}
            for sym in pairs(needed) do names[#names+1] = tostring(sym.name) end
            local inits = {}
            for sym in pairs(itemInit) do inits[#inits+1] = tostring(sym.name) end
            Lib.log("  [dbg] itemInit needed: " .. table.concat(names, ",") ..
                " | available: " .. table.concat(inits, ","))
            -- independent scan of rootStats for comparison
            local indep = {}
            local function scan(node)
                if type(node) ~= "table" then return end
                if node.kind == Kind.VariableExpression and node.symbol and itemInit[node.symbol] then
                    indep[node.symbol] = true
                end
                for k2, v2 in pairs(node) do
                    if k2 ~= "kind" and type(v2) == "table" then
                        if v2.kind then scan(v2)
                        elseif #v2 > 0 then
                            for _, item in ipairs(v2) do
                                if type(item) == "table" then
                                    if item.kind then scan(item)
                                    elseif item.value and type(item.value) == "table" and item.value.kind then scan(item.value) end
                                end
                            end
                        end
                    end
                end
            end
            for _, st in ipairs(rootStats) do scan(st) end
            local names2 = {}
            for sym in pairs(indep) do names2[#names2+1] = tostring(sym.name) end
            Lib.log("  [dbg] independent scan found: " .. table.concat(names2, ","))
        end
        local decls = {}
        for sym in pairs(needed) do
            decls[#decls+1] = Ast.LocalVariableDeclaration({sym}, {itemInit[sym]})
        end
        for i = #decls, 1, -1 do
            table.insert(rootStats, 1, decls[i])
        end
    end
    for idx, st in ipairs(ast.body.statements) do
        if idx == topRetIdx then
            for _, s in ipairs(rootStats) do outStats[#outStats+1] = s end
        elseif st == giant then
            -- machinery definition line: dropped
        else
            outStats[#outStats+1] = st
        end
    end
    if os.getenv("DEOB_DEBUG") then
        local Kind2 = Kind
        for oi, st in ipairs(outStats) do
            if oi <= 30 then
                local hasP = false
                Lib.walk(st, function(n)
                    if n.kind == Kind2.VariableExpression and n.symbol and tostring(n.symbol.name) == "p" then
                        hasP = true
                    end
                end)
                if hasP then
                    Lib.log("  [dbg] p-ref in outStats[" .. oi .. "] kind=" .. tostring(st.kind) ..
                        " isRoot=" .. tostring((function()
                            for _, s2 in ipairs(rootStats) do if s2 == st then return true end end
                            return false
                        end)()))
                end
            end
        end
    end
    -- chunk-level fresh-name closure: fresh symbols (r/s/u/g-prefixed) are
    -- unique, so any fresh name referenced somewhere but not declared in any
    -- reachable scope gets declared once at the top level. This can only
    -- affect residual leaks from shared-block rewrites.
    do
        local declared = {}
        local referenced = {}
        local function scanChunk(node)
            if type(node) ~= "table" then return end
            if node.kind == Kind.LocalVariableDeclaration then
                for _, s in ipairs(node.symbols or {}) do
                    if allFresh[s] then declared[s] = true end
                end
            end
            if (node.kind == Kind.VariableExpression
                or node.kind == Kind.AssignmentVariable) and node.symbol then
                referenced[node.symbol] = true
            end
            if node.kind == Kind.Block or (node.statements and type(node.statements) == "table") then
                for _, st in ipairs(node.statements or {}) do scanChunk(st) end
            end
            if node.kind == Kind.IfStatement then
                for _, ei in ipairs(node.elseifs or {}) do
                    scanChunk(ei.condition); scanChunk(ei.body)
                end
                if node.elsebody then scanChunk(node.elsebody) end
            end
            if node.entries then
                for _, e in ipairs(node.entries) do
                    if e.key then scanChunk(e.key) end
                    scanChunk(e.value)
                end
            end
            for _, fld in ipairs{"lhs", "rhs", "base", "index", "condition",
                "true_value", "false_value", "initialValue", "finalValue", "incrementBy"} do
                local c = node[fld]
                if type(c) == "table" and type(c.kind) == "string" then scanChunk(c) end
            end
            for _, fld in ipairs{"args", "expressions"} do
                local c = node[fld]
                if type(c) == "table" then
                    for _, item in ipairs(c) do
                        if type(item) == "table" and type(item.kind) == "string" then scanChunk(item) end
                    end
                end
            end
            if type(node.body) == "table" and node.body.statements then
                scanChunk(node.body)
            end
        end
        for _, st in ipairs(outStats) do scanChunk(st) end
        local leaked = {}
        for sym in pairs(referenced) do
            if allFresh[sym] and not declared[sym] then leaked[#leaked+1] = sym end
        end
        if #leaked > 0 then
            Lib.log(string.format("  [Cff] hoisting %d undeclared fresh symbol(s) to chunk scope", #leaked))
            -- find the root decls line (first LocalVariableDeclaration at top)
            local declIdx = nil
            for i, st in ipairs(outStats) do
                if st.kind == Kind.LocalVariableDeclaration then declIdx = i; break end
            end
            if not declIdx then
                table.insert(outStats, 1, Ast.LocalVariableDeclaration({}, {}))
                declIdx = 1
            end
            local dl = outStats[declIdx]
            for _, s in ipairs(leaked) do
                dl.symbols[#dl.symbols+1] = s
            end
        end
    end
    -- the CFG structuring may attach the SAME block object to several
    -- constructs (shared paths, multi-site closures); the binding analysis
    -- requires unique block objects, so re-encountered function-literal
    -- bodies are deep-copied in place (symbols stay shared)
    do
        local memo = {}
        local function cp(node)
            if memo[node] then return memo[node] end
            local t = {}
            memo[node] = t
            for k, v in pairs(node) do
                if k == "symbol" then t[k] = v
                elseif type(v) == "table" then t[k] = cp(v)
                else t[k] = v end
            end
            return t
        end
        local seenBodies, dupBodies, seenNodes = {}, {}, {}
        -- iterative traversal (the rebuilt AST nests deeper than the Lua
        -- C-call recursion limit); shared nodes are visited once
        local function markBodies(roots)
            local stack = {}
            for _, st in ipairs(roots) do stack[#stack+1] = st end
            while #stack > 0 do
                local node = table.remove(stack)
                if type(node) == "table" and not seenNodes[node] then
                    seenNodes[node] = true
                    if node.kind == Kind.FunctionLiteralExpression and node.body then
                        if seenBodies[node.body] then dupBodies[node.body] = true end
                        seenBodies[node.body] = true
                    end
                    for k, v in pairs(node) do
                        if k ~= "kind" and type(v) == "table" then stack[#stack+1] = v end
                    end
                end
            end
        end
        markBodies(outStats)
        if next(dupBodies) then
            local function rewrite(roots)
                local stack = {}
                local rewrittenNodes = {}
                for _, st in ipairs(roots) do stack[#stack+1] = st end
                while #stack > 0 do
                    local node = table.remove(stack)
                    if type(node) == "table" and not rewrittenNodes[node] then
                        rewrittenNodes[node] = true
                        if node.kind == Kind.FunctionLiteralExpression and node.body
                            and dupBodies[node.body] then
                            local c = cp(node)
                            for k in pairs(node) do node[k] = nil end
                            for k, v in pairs(c) do node[k] = v end
                        else
                            for k, v in pairs(node) do
                                if k ~= "kind" and type(v) == "table" then stack[#stack+1] = v end
                            end
                        end
                    end
                end
            end
            rewrite(outStats)
            local n = 0
            for _ in pairs(dupBodies) do n = n + 1 end
            Lib.log("  [Cff] deep-copied " .. n .. " shared function body(ies) for unique-block binding")
        end
    end
    ast.body = Ast.Block(outStats)
    return true
end

C._findContainer = findContainer

return C
