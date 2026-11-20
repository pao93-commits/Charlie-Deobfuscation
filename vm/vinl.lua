-- vinl.lua: safe post-pass inliner for the decompiled register code.
-- Operates on statement lists (Prometheus AST). Uses symbol-object identity.
-- Rules: a candidate `v = expr` is inlined iff v has exactly one non-nil
-- direct write in the list, no nested writes anywhere, exactly one read in
-- the list subtree (excluding function literals), the read occurs before any
-- other write of v (including nil resets), and expr is side-effect free.

local Ast = require("prometheus.ast")
local Kind = Ast.AstKind

local VL = {}

local function isSymNode(node)
        return node and (node.kind == Kind.VariableExpression or node.kind == Kind.AssignmentVariable)
                and node.symbol
end

local function symOf(node)
        return isSymNode(node) and node.symbol or nil
end

-- pure expression check
local function isPure(e)
        if not e or not e.kind then return false end
        local k = e.kind
        if k == Kind.FunctionCallExpression or k == Kind.VarargExpression
                or k == Kind.FunctionLiteralExpression then
                return false
        end
        if k == Kind.TableConstructorExpression then
                for _, entry in ipairs(e.entries or {}) do
                        if not isPure(entry.value) then return false end
                        if entry.key and not isPure(entry.key) then return false end
                end
                return true
        end
        if k == Kind.NumberExpression or k == Kind.StringExpression or k == Kind.BooleanExpression
                or k == Kind.NilExpression then
                return true
        end
        -- binary/unary/index: check children
        local children = {}
        if e.lhs then children[#children + 1] = e.lhs end
        if e.rhs then children[#children + 1] = e.rhs end
        if e.base then children[#children + 1] = e.base end
        if e.index then children[#children + 1] = e.index end
        if e.condition then children[#children + 1] = e.condition end
        if e.true_value then children[#children + 1] = e.true_value end
        if e.false_value then children[#children + 1] = e.false_value end
        for _, c in ipairs(children) do
                if not isPure(c) then return false end
        end
        return true
end

-- mutate-walk an expression, calling cb on every expression node; if cb returns
-- a replacement, splice it in place.
local function visitExpr(e, cb)
        if not e or not e.kind then return e end
        local repl = cb(e)
        if repl then return repl end
        local k = e.kind
        if k == Kind.IndexExpression then
                e.base = visitExpr(e.base, cb)
                e.index = visitExpr(e.index, cb)
        elseif k == Kind.FunctionCallExpression then
                e.base = visitExpr(e.base, cb)
                for i, a in ipairs(e.args or {}) do e.args[i] = visitExpr(a, cb) end
        elseif k == Kind.TableConstructorExpression then
                for _, entry in ipairs(e.entries or {}) do
                        entry.value = visitExpr(entry.value, cb)
                        if entry.key then entry.key = visitExpr(entry.key, cb) end
                end
        elseif k == Kind.FunctionLiteralExpression then
                -- do not descend (symbol scoping)
                return e
        elseif k == Kind.IfElseExpression then
                e.condition = visitExpr(e.condition, cb)
                e.true_value = visitExpr(e.true_value, cb)
                e.false_value = visitExpr(e.false_value, cb)
        elseif e.lhs ~= nil and e.rhs ~= nil and not e.body then
                -- generic binary
                if e.lhs.kind then e.lhs = visitExpr(e.lhs, cb) end
                if e.rhs.kind then e.rhs = visitExpr(e.rhs, cb) end
        elseif e.rhs ~= nil and e.lhs == nil then
                if e.rhs.kind then e.rhs = visitExpr(e.rhs, cb) end
        end
        return e
end

-- walk statement's expressions (no sub-statement lists, no function literals)
local function visitStatExprs(s, cb)
        if not s or not s.kind then return end
        local k = s.kind
        if k == Kind.LocalVariableDeclaration then
                for i, e in ipairs(s.expressions or {}) do s.expressions[i] = visitExpr(e, cb) end
        elseif k == Kind.AssignmentStatement then
                for i, t in ipairs(s.lhs or {}) do
                        if t.kind == Kind.AssignmentIndexing then
                                t.base = visitExpr(t.base, cb)
                                t.index = visitExpr(t.index, cb)
                        end
                end
                for i, e in ipairs(s.rhs or {}) do s.rhs[i] = visitExpr(e, cb) end
        elseif k == Kind.ReturnStatement then
                for i, e in ipairs(s.args or {}) do s.args[i] = visitExpr(e, cb) end
        elseif k == Kind.FunctionCallStatement or k == Kind.PassSelfFunctionCallStatement then
                if s.base then s.base = visitExpr(s.base, cb) end
                for i, a in ipairs(s.args or {}) do s.args[i] = visitExpr(a, cb) end
        elseif k == Kind.IfStatement then
                s.condition = visitExpr(s.condition, cb)
        elseif k == Kind.WhileStatement then
                s.condition = visitExpr(s.condition, cb)
        elseif k == Kind.RepeatStatement then
                s.condition = visitExpr(s.condition, cb)
        elseif k == Kind.ForStatement then
                s.initialValue = visitExpr(s.initialValue, cb)
                s.finalValue = visitExpr(s.finalValue, cb)
                s.incrementBy = visitExpr(s.incrementBy, cb)
        elseif k == Kind.ForInStatement then
                for i, e in ipairs(s.expressions or {}) do s.expressions[i] = visitExpr(e, cb) end
        end
end

-- enumerate sub-lists of a statement (bodies), in execution order
local function subLists(s)
        local out = {}
        if not s or not s.kind then return out end
        local k = s.kind
        if k == Kind.IfStatement then
                out[#out + 1] = s.body.statements
                for _, ei in ipairs(s.elseifs or {}) do out[#out + 1] = ei.body.statements end
                if s.elsebody then out[#out + 1] = s.elsebody.statements end
        elseif k == Kind.WhileStatement or k == Kind.DoStatement then
                out[#out + 1] = s.body.statements
        elseif k == Kind.RepeatStatement then
                out[#out + 1] = s.body.statements
        elseif k == Kind.ForStatement or k == Kind.ForInStatement then
                out[#out + 1] = s.body.statements
        end
        return out
end

local function isFnLiteralExpr(e)
        if not e then return false end
        if e.kind == Kind.FunctionLiteralExpression then return true end
        local found = false
        visitExpr(e, function(n)
                if n.kind == Kind.FunctionLiteralExpression then found = true end
                return nil
        end)
        return found
end

-- events of symbol usage inside a statement subtree (excluding fn literals)
-- returns: reads = [positions in flattened order], writes = [(pos, isNilRhs)]
local function statEvents(s, sym, pos, events)
        pos = pos or { n = 0 }
        if not s or not s.kind then return pos, events end
        local k = s.kind
        -- expressions of this statement
        local readHits = {}
        visitStatExprs(s, function(e)
                if e.kind == Kind.VariableExpression and e.symbol == sym then
                        pos.n = pos.n + 1
                        events.reads[#events.reads + 1] = pos.n
                end
                if e.kind == Kind.FunctionLiteralExpression then
                        return e -- skip
                end
                return nil
        end)
        if k == Kind.AssignmentStatement then
                for _, t in ipairs(s.lhs or {}) do
                        if t.kind == Kind.AssignmentVariable and t.symbol == sym then
                                local isNil = #s.rhs == 1 and s.rhs[1].kind == Kind.NilExpression
                                pos.n = pos.n + 1
                                events.writes[#events.writes + 1] = { pos = pos.n, nilRhs = isNil }
                        end
                end
        elseif k == Kind.LocalVariableDeclaration then
                for _, sym2 in ipairs(s.symbols or {}) do
                        if sym2 == sym then
                                local isNil = #s.expressions == 0 or (#s.expressions == 1 and s.expressions[1].kind == Kind.NilExpression)
                                pos.n = pos.n + 1
                                events.writes[#events.writes + 1] = { pos = pos.n, nilRhs = isNil }
                        end
                end
        end
        -- sub-lists (excluding function literals) in order
        for _, list in ipairs(subLists(s)) do
                for _, ss in ipairs(list) do
                        statEvents(ss, sym, pos, events)
                end
        end
        return pos, events
end

-- count direct (non-nested) writes of each symbol in list
local function directWrites(list, counts)
        for _, s in ipairs(list) do
                local k = s.kind
                if k == Kind.AssignmentStatement then
                        for _, t in ipairs(s.lhs or {}) do
                                local sym = symOf(t)
                                if sym then
                                        counts[sym] = counts[sym] or { writes = 0, nonNil = 0 }
                                        counts[sym].writes = counts[sym].writes + 1
                                        if not (#s.rhs == 1 and s.rhs[1].kind == Kind.NilExpression) then
                                                counts[sym].nonNil = counts[sym].nonNil + 1
                                        end
                                end
                        end
                elseif k == Kind.LocalVariableDeclaration then
                        for _, sym in ipairs(s.symbols or {}) do
                                counts[sym] = counts[sym] or { writes = 0, nonNil = 0 }
                                counts[sym].writes = counts[sym].writes + 1
                                if #s.expressions > 0 and not (#s.expressions == 1 and s.expressions[1].kind == Kind.NilExpression) then
                                        counts[sym].nonNil = counts[sym].nonNil + 1
                                end
                        end
                end
        end
end

-- recursively count writes in nested lists (excluding fn literal bodies)
local function nestedWriteCount(s, sym)
        local n = 0
        for _, list in ipairs(subLists(s)) do
                for _, ss in ipairs(list) do
                        local k = ss.kind
                        if k == Kind.AssignmentStatement then
                                for _, t in ipairs(ss.lhs or {}) do
                                        if symOf(t) == sym then n = n + 1 end
                                end
                        elseif k == Kind.LocalVariableDeclaration then
                                for _, s2 in ipairs(ss.symbols or {}) do
                                        if s2 == sym then n = n + 1 end
                                end
                        end
                        n = n + nestedWriteCount(ss, sym)
                end
        end
        return n
end

-- total reads of sym in a statement subtree (excluding fn literals)
local function readCount(s, sym)
        local n = 0
        visitStatExprs(s, function(e)
                if e.kind == Kind.VariableExpression and e.symbol == sym then n = n + 1 end
                return nil
        end)
        for _, list in ipairs(subLists(s)) do
                for _, ss in ipairs(list) do
                        n = n + readCount(ss, sym)
                end
        end
        return n
end

-- find and replace the first VariableExpression(sym) after a given statement
-- index; returns true if replaced
local function replaceFirstRead(list, startIdx, sym, repl)
        for i = startIdx, #list do
                local s = list[i]
                local replaced = false
                visitStatExprs(s, function(e)
                        if not replaced and e.kind == Kind.VariableExpression and e.symbol == sym then
                                replaced = true
                                return repl
                        end
                        return nil
                end)
                if replaced then return true end
                for _, sub in ipairs(subLists(s)) do
                        local ok = replaceFirstRead(sub, 1, sym, repl)
                        if ok then return true end
                end
        end
        return false
end

-- one inline pass over a list; returns true if changed
local function firstReadStmtIdx(list, startIdx, sym)
        for i = startIdx, #list do
                local s = list[i]
                local found = false
                visitStatExprs(s, function(e)
                        if not found and e.kind == Kind.VariableExpression and e.symbol == sym then
                                found = true
                        end
                        return nil
                end)
                if found then return i end
                for _, sub in ipairs(subLists(s)) do
                        if firstReadStmtIdx(sub, 1, sym) then return i end
                end
        end
        return nil
end

local function writesAnyOf(s, syms)
        local hit = false
        for sym in pairs(syms) do
                local ev2 = { reads = {}, writes = {} }
                statEvents(s, sym, { n = 0 }, ev2)
                if #ev2.writes > 0 then hit = true break end
        end
        return hit
end

local function logRemove(list, i, tag)
        if not os.getenv("DBG_CLEAN") then return end
        local ok, Unp = pcall(function() return require("prometheus.unparser") end)
        local txt = "?"
        if ok and list[i] then
                local up = Unp:new({ LuaVersion = "Lua51" })
                local ok2, t2 = pcall(function() return up:unparseBlock({ statements = { list[i] } }, 0) end)
                if ok2 then txt = t2 end
        end
        io.stderr:write("[clean " .. tag .. "] removed: " .. tostring(txt):gsub("%s+", " ") .. "\n")
end

local function inlinePass(list, globalReads, protected)
        local changed = false
        local counts = {}
        directWrites(list, counts)
        for i, s in ipairs(list) do
                local k = s.kind
                local sym, exprNode, isSimpleAssign = nil, nil, false
                if k == Kind.AssignmentStatement and #s.lhs == 1 and #s.rhs == 1 then
                        sym = symOf(s.lhs[1])
                        exprNode = s.rhs[1]
                        isSimpleAssign = exprNode.kind ~= Kind.NilExpression
                elseif k == Kind.LocalVariableDeclaration and #s.symbols == 1 and #s.expressions == 1 then
                        sym = s.symbols[1]
                        exprNode = s.expressions[1]
                        isSimpleAssign = exprNode.kind ~= Kind.NilExpression
                end
                if sym and not protected[sym] and isSimpleAssign and isPure(exprNode) then
                        local c = counts[sym]
                        if c and c.nonNil == 1 and nestedWriteCount(s, sym) == 0 then
                                local totalReads = 0
                                for j = 1, #list do
                                        if j ~= i then
                                                totalReads = totalReads + readCount(list[j], sym)
                                        end
                                end
                                local globalR = globalReads and globalReads[sym] or 0
                                if totalReads == 1 and globalR == 1 then
                                        -- order check: walk events from i+1; first event must be the read,
                                        -- and no write (nil or otherwise) may precede it
                                        local pos, events = statEvents(s, sym, nil, { reads = {}, writes = {} })
                                        local events2 = { reads = {}, writes = {} }
                                        local p2 = { n = 0 }
                                        for j = i + 1, #list do
                                                statEvents(list[j], sym, p2, events2)
                                        end
                                        local firstIsRead = (#events2.reads > 0)
                                                and (#events2.writes == 0 or events2.reads[1] < events2.writes[1].pos)
                                        if firstIsRead then
                                                -- the source expression itself reads variables; none of
                                                -- them may be reassigned between the store and the single
                                                -- downstream read, or the substitution changes semantics
                                                local srcSyms = {}
                                                visitExpr(exprNode, function(e)
                                                        if e.kind == Kind.VariableExpression and e.symbol then
                                                                srcSyms[e.symbol] = true
                                                        end
                                                        return nil
                                                end)
                                                local readIdx = firstReadStmtIdx(list, i + 1, sym)
                                                local blocked = false
                                                if readIdx then
                                                        for j = i + 1, readIdx - 1 do
                                                                if writesAnyOf(list[j], srcSyms) then
                                                                        blocked = true
                                                                        break
                                                                end
                                                        end
                                                else
                                                        blocked = true
                                                end
                                                if not blocked then
                                                        local ok = replaceFirstRead(list, i + 1, sym, exprNode)
                                                        if ok then
                                                                -- remove the write statement
                                                                if s.kind == Kind.AssignmentStatement then
                                                                        logRemove(list, i, "inline")
                                                                        table.remove(list, i)
                                                                else
                                                                        -- local decl: keep as declaration without value
                                                                        s.expressions = {}
                                                                end
                                                                changed = true
                                                        end
                                                end
                                        end
                                end
                        end
                end
        end
        return changed
end

-- dead assignment removal: `v = expr` where v is never read afterwards in the
-- entire list tree (excluding fn literals) and expr is pure
local function countAllReads(list, sym)
        local n = 0
        for _, s in ipairs(list) do
                n = n + readCount(s, sym)
        end
        return n
end

local function deadPass(list, globalReads, protected)
        local changed = false
        for i = #list, 1, -1 do
                local s = list[i]
                local k = s.kind
                if k == Kind.AssignmentStatement and #s.lhs == 1 and #s.rhs == 1 then
                        local sym = symOf(s.lhs[1])
                        if sym and not protected[sym] and isPure(s.rhs[1]) then
                                local reads = globalReads[sym] or 0
                                if reads == 0 then
                                        logRemove(list, i, "dead")
                                        table.remove(list, i)
                                        changed = true
                                end
                        end
                end
        end
        return changed
end

local function allLists(statements, out)
        out = out or {}
        out[#out + 1] = statements
        for _, s in ipairs(statements) do
                for _, sub in ipairs(subLists(s)) do
                        allLists(sub, out)
                end
        end
        return out
end

local function computeGlobalReads(statements)
        local map = {}
        local lists = allLists(statements)
        -- collect function literal bodies reachable from a statement's expressions
        -- (visitExpr skips them for scoping reasons, but reads inside a closure
        -- are observable upvalue reads and MUST count for dead-store analysis)
        local function fnBodiesOfExpr(e, out)
                if not e or not e.kind then return end
                if e.kind == Kind.FunctionLiteralExpression then
                        if e.body and e.body.statements then out[#out + 1] = e.body.statements end
                        return
                end
                for _, f in ipairs({ "lhs", "rhs", "base", "index", "condition",
                        "true_value", "false_value" }) do
                        if type(e[f]) == "table" and e[f].kind then fnBodiesOfExpr(e[f], out) end
                end
                -- array-valued fields (AssignmentStatement.rhs/.lhs, call args, ...)
                for _, f in ipairs({ "args", "expressions", "lhs", "rhs" }) do
                        local list = e[f]
                        if type(list) == "table" and list.kind == nil then
                                for _, item in ipairs(list) do
                                        if type(item) == "table" then fnBodiesOfExpr(item, out) end
                                end
                        end
                end
                if e.entries then
                        for _, en in ipairs(e.entries) do
                                if en.key then fnBodiesOfExpr(en.key, out) end
                                if en.value then fnBodiesOfExpr(en.value, out) end
                        end
                end
        end
        local function countReads(ss)
                visitStatExprs(ss, function(e)
                        if e.kind == Kind.VariableExpression and e.symbol then
                                map[e.symbol] = (map[e.symbol] or 0) + 1
                        end
                        return nil
                end)
                for _, sub in ipairs(subLists(ss)) do
                        for _, ss2 in ipairs(sub) do countReads(ss2) end
                end
                local bodies = {}
                fnBodiesOfExpr(ss, bodies)
                for _, body in ipairs(bodies) do
                        for _, ss2 in ipairs(body) do countReads(ss2) end
                end
        end
        for _, list in ipairs(lists) do
                for _, s in ipairs(list) do
                        countReads(s)
                end
        end
        return map
end


-- remove `v = nil` statements where v's next event is a write (value unused)
local function nilDropPass(list)
        local changed = false
        for i = #list, 1, -1 do
                local s = list[i]
                if s.kind == Kind.AssignmentStatement and #s.lhs == 1 and #s.rhs == 1
                        and s.rhs[1].kind == Kind.NilExpression then
                        local sym = symOf(s.lhs[1])
                        if sym then
                                -- collect events after this statement
                                local p2 = { n = 0 }
                                local events2 = { reads = {}, writes = {} }
                                for j = i + 1, #list do
                                        statEvents(list[j], sym, p2, events2)
                                end
                                -- also nested sub-lists of statements BEFORE i can read v later at
                                -- runtime (loops) -- conservative: only drop when no reads at all after
                                local firstRead = events2.reads[1]
                                local firstWrite = events2.writes[1] and events2.writes[1].pos
                                local anyRead = #events2.reads > 0
                                if not anyRead then
                                        table.remove(list, i)
                                        changed = true
                                end
                        end
                end
        end
        return changed
end

function VL.clean(statements, protected)
        if os.getenv("NO_CLEAN") then return statements end
        protected = protected or {}
        local lists = allLists(statements)
        for _ = 1, 10 do
                local changed = false
                local globalReads = computeGlobalReads(statements)
                for _, list in ipairs(lists) do
                        if not os.getenv("NO_INLINE") and inlinePass(list, globalReads, protected) then changed = true end
                end
                if changed then
                        lists = allLists(statements)
                end
                local globalReads2 = computeGlobalReads(statements)
                for _, list in ipairs(lists) do
                        if not os.getenv("NO_DEAD") and deadPass(list, globalReads2, protected) then changed = true end
                end
                local lists3 = allLists(statements)
                for _, list in ipairs(lists3) do
                        if nilDropPass(list) then changed = true end
                end
                if not changed then break end
                lists = allLists(statements)
        end
        return statements
end

return VL
