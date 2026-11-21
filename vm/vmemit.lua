-- vmemit.lua: decompile semantic VM instructions back into a Lua AST.
-- Structured recovery of if/elseif/else, while, numeric for, generic for,
-- repeat, break/continue, closures, multi-value tuples, table constructors.
-- Conditions and for-headers are rebuilt as expressions (exprMode regions);
-- statement contexts use plain variables. The vinl post-pass inlines safe
-- temporaries afterwards. Unrecoverable structures fall back to a readable
-- guarded dispatcher (semantics preserved either way).

local Ast = require("prometheus.ast")
local Kind = Ast.AstKind

local VME = {}

local function isTerminal(op)
        local o = op.op
        return o == "RETURN" or o == "RETURN0" or o == "RETURN1" or o == "RETURN2" or o == "RETURN3"
                or o == "TAILCALL" or o == "TAILCALL0" or o == "TAILCALL1" or o == "TAILCALL2" or o == "TAILCALL3"
end

local binaryCtor = {
        ADD = Ast.AddExpression, SUB = Ast.SubExpression, MUL = Ast.MulExpression,
        DIV = Ast.DivExpression, MOD = Ast.ModExpression, POW = Ast.PowExpression,
        CONCAT = Ast.StrCatExpression, LT = Ast.LessThanExpression, LE = Ast.LessThanOrEqualsExpression,
        GT = Ast.GreaterThanExpression, GE = Ast.GreaterThanOrEqualsExpression,
        EQ = Ast.EqualsExpression, NE = Ast.NotEqualsExpression,
}

local D = {}
D.__index = D

function VME.newDecompiler(ins, constants, params, vararg, opts)
        local self = setmetatable({}, D)
        self.ins = ins
        self.constants = constants or {}
        self.params = params or {}
        self.vararg = vararg and true or false
        self.opts = opts or {}
        self.syms = {}
        self.counter = 0
        self.regs = {}
        self.stmtStack = {}
        self.stmts = nil
        self.paramNames = {}
        self.loopOwned = {}
        self.regOverrides = {}
        self.exprMode = false
        self.upCounter = 0
        -- registers whose current cell is a pending expression created inside
        -- an exprMode region (tracking only; superseded by the shadow model)
        self.pendingOrder = {}
        -- lazily-materialized values: register -> expression node that was
        -- computed inside an expression region and discarded on the region's
        -- register restore. The next statement-mode variable read materializes
        -- it as a real assignment so the read observes the correct value.
        -- Validity model: a shadow dies when a write to the same register
        -- executes on every path from the shadow to the read. Writes are
        -- recorded as (seq, statement-chain) and a write invalidates a read
        -- when its chain is a prefix of the read's chain (same list or an
        -- ancestor). Sibling-branch writes never invalidate.
        self.shadowPending = {}
        self.shadowSeq = {}
        self.writeSeq = 0
        self.lastWrites = {}
        self.symToReg = {}
        self.regionEnd = nil
        -- statement objects emitted as shadow materializations, keyed by the
        -- statement table -> register; used to remove per-iteration resets
        -- when the value is hoisted before an enclosing construct
        self.shadowEmitStmts = {}
        -- names already used by upvalues/params in this scope
        self.usedNames = {}
        self.extraSyms = {}
        if opts.capNames then
                for _, sym in pairs(opts.capNames) do
                        self.usedNames[sym.name] = true
                end
        end
        return self
end

function D:regSym(r)
        local s = self.syms[r]
        if not s then
                local name
                repeat
                        self.counter = self.counter + 1
                        name = "v" .. self.counter
                until not self.usedNames[name]
                self.usedNames[name] = true
                s = Ast.LocalSymbol(name)
                self.syms[r] = s
                self.symToReg[s] = r
        end
        return s
end

function D:varExpr(r)
        if not self.regOverrides[r] then
                local sp = self.shadowPending[r]
                if sp then
                        -- a write to this register since the shadow was created
                        -- invalidates it when the write's statement chain is a
                        -- prefix of the read's chain (same path of execution)
                        local invalidated = false
                        local lw = self.lastWrites[r]
                        if lw then
                                local stack = self.stmtStack or {}
                                for _, w in ipairs(lw) do
                                        if w.seq > (self.shadowSeq[r] or 0) then
                                                local isPrefix = true
                                                for i, l in ipairs(w.chain) do
                                                        if l ~= stack[i] then isPrefix = false break end
                                                end
                                                if isPrefix then invalidated = true break end
                                        end
                                end
                        end
                        if invalidated then
                                self.shadowPending[r] = nil
                                self.shadowSeq[r] = nil
                                if os.getenv("DBG_SHADOW") then
                                        io.stderr:write("[shadow] invalidated reg " .. r .. " at pc " .. tostring(self.curPc) .. "\n")
                                end
                        else
                                -- keep the shadow (truncated/retried parses re-read it)
                                local sym = self:regSym(r)
                                local stat = Ast.AssignmentStatement({ Ast.AssignmentVariable(sym) }, { sp })
                                self.shadowEmitStmts[stat] = r
                                self:emit(stat)
                                self.regs[r] = { var = true }
                                if os.getenv("DBG_SHADOW") then
                                        io.stderr:write("[shadow] materialize reg " .. r .. " at pc " .. tostring(self.curPc) .. "\n")
                                end
                        end
                end
        end
        local ov = self.regOverrides[r]
        if ov then return Ast.VariableExpression(ov) end
        return Ast.VariableExpression(self:regSym(r))
end

function D:constExpr(i)
        local v = self.constants[i]
        if type(v) == "number" then
                if v == 0 and (1 / v < 0) then
                        return Ast.NegateExpression(Ast.NumberExpression(0))
                end
                return Ast.NumberExpression(v)
        end
        if type(v) == "string" then return Ast.StringExpression(v) end
        if type(v) == "boolean" then return Ast.BooleanExpression(v) end
        return Ast.NilExpression()
end

function D:emit(stat)
        if os.getenv("DBG_EMIT") and stat and stat.kind == "AssignmentStatement" then
                local oktxt, txt = pcall(function()
                        local Up = require("prometheus.unparser")
                        local up = Up:new({ LuaVersion = "Lua51" })
                        return up:unparseBlock({ statements = { stat } }, 0)
                end)
                io.stderr:write(string.format("[emit] depth=%d pc=%s stmts=%d %s\n",
                        self.depth or 0, tostring(self.curPc), self.stmts and #self.stmts or -1,
                        oktxt and txt:gsub("%s+", " ") or "?"))
        end
        self.stmts[#self.stmts + 1] = stat
end

function D:freshSym()
        local name
        repeat
                self.counter = self.counter + 1
                name = "v" .. self.counter
        until not self.usedNames[name]
        self.usedNames[name] = true
        return Ast.LocalSymbol(name)
end

-- freeze an expression into a fresh temp if it references local variables
-- (guards against later register reuse changing the value)
function D:snapExpr(e)
        local hasVar = false
        local function check(x)
                if hasVar or not x or not x.kind then return end
                if x.kind == Kind.VariableExpression then
                        hasVar = true
                        return
                end
                if x.kind == Kind.FunctionLiteralExpression then return end
                for _, key in ipairs({ "lhs", "rhs", "base", "index", "condition", "true_value", "false_value" }) do
                        local v = x[key]
                        if type(v) == "table" then
                                if v.kind then check(v) else
                                        for _, vv in ipairs(v) do check(vv) end
                                end
                        end
                end
        end
        check(e)
        if not hasVar then return e end
        local sym = self:freshSym()
        self.extraSyms[#self.extraSyms + 1] = sym
        self:emit(Ast.LocalVariableDeclaration({ sym }, { e }))
        return Ast.VariableExpression(sym)
end

-- value cells:
--   { var = true }                        -> variable slot
--   { node = expr, uses = n, fx = bool }  -> pending expression (exprMode)
--   { tuple = { elems, tail } }           -> multi-value tuple
--   { builder = { entries } }             -> table under construction

function D:readReg(r)
        local cell = self.regs[r]
        if not cell then
                self.regs[r] = { var = true }
                return self:varExpr(r)
        end
        if cell.var then
                local ve = self:varExpr(r)
                if self.exprMode and self:regClobbersLater(r) then
                        -- freeze the value: a later op in this region rewrites
                        -- the register, so the expression must observe the
                        -- current value, not the rewritten one
                        local sym = self:freshSym()
                        self.extraSyms[#self.extraSyms + 1] = sym
                        self:emit(Ast.LocalVariableDeclaration({ sym }, { ve }))
                        return Ast.VariableExpression(sym)
                end
                return ve
        end
        if cell.tuple then error("tuple read as scalar (reg " .. r .. ")") end
        if cell.builder then
                local node = self:materializeTable(cell.builder)
                self.regs[r] = { var = true }
                if self.exprMode then
                        return node
                end
                local sym = self:regSym(r)
                self:emit(Ast.AssignmentStatement({ Ast.AssignmentVariable(sym) }, { node }))
                return Ast.VariableExpression(sym)
        end
        -- pending expression
        cell.uses = (cell.uses or 0) + 1
        if self.exprMode and not cell.fx and cell.uses == 1
                and not self:nodeClobbersLater(cell.node) then
                return cell.node
        end
        local sym = self:regSym(r)
        self:emit(Ast.AssignmentStatement({ Ast.AssignmentVariable(sym) }, { cell.node }))
        self.regs[r] = { var = true }
        return Ast.VariableExpression(sym)
end

function D:materializeTable(builder)
        local entries = {}
        for _, e in ipairs(builder.entries) do
                if e.kind == "kv" then
                        entries[#entries + 1] = Ast.KeyedTableEntry(e.key, e.value)
                else
                        for _, v in ipairs(e.values) do
                                entries[#entries + 1] = Ast.TableEntry(v)
                        end
                end
        end
        return Ast.TableConstructorExpression(entries)
end

function D:readTuple(r)
        local cell = self.regs[r]
        if not cell or not cell.tuple then
                error("expected tuple in register " .. tostring(r))
        end
        cell.uses = (cell.uses or 0) + 1
        return cell.tuple
end

function D:writeNode(r, node, fx)
        if self.exprMode then
                if not self.pendingSeen then self.pendingSeen = {} end
                if not self.pendingSeen[r] then
                        self.pendingSeen[r] = true
                        self.pendingOrder[#self.pendingOrder + 1] = r
                end
                self.regs[r] = { node = node, uses = 0, fx = fx and true or false }
        else
                local sym = self:regSym(r)
                self:emit(Ast.AssignmentStatement({ Ast.AssignmentVariable(sym) }, { node }))
                self.regs[r] = { var = true }
        end
end

function D:writeVar(r)
        self.regs[r] = { var = true }
end

-- collect the registers referenced as variables inside a node
function D:nodeVarRegs(node, out)
        out = out or {}
        if type(node) ~= "table" or not node.kind then return out end
        if node.kind == "VariableExpression" and node.symbol then
                local r = self.symToReg[node.symbol]
                if r then out[r] = true end
                return out
        end
        if node.kind == "FunctionLiteralExpression" then return out end
        for _, f in ipairs({ "lhs", "rhs", "base", "index", "condition",
                "true_value", "false_value" }) do
                local c = node[f]
                if type(c) == "table" then
                        if c.kind then self:nodeVarRegs(c, out)
                        else
                                for _, it in ipairs(c) do
                                        if type(it) == "table" then self:nodeVarRegs(it, out) end
                                end
                        end
                end
        end
        return out
end

-- would any register referenced by this node be rewritten later inside the
-- current expression region? if so the node must be snapped (materialized)
-- instead of being folded inline, or the captured variable reference would
-- observe the rewritten value
function D:nodeClobbersLater(node)
        local regs = self:nodeVarRegs(node)
        if next(regs) == nil or not self.regionEnd or not self.curPc then return false end
        for p = self.curPc + 1, self.regionEnd - 1 do
                local i = self.ins[p]
                if i then
                        local wr = self:opWriteReg(i)
                        if wr and regs[wr] then return true end
                end
        end
        return false
end

-- is this register itself rewritten later inside the current region?
function D:regClobbersLater(r)
        if not self.regionEnd or not self.curPc then return false end
        for p = self.curPc + 1, self.regionEnd - 1 do
                local i = self.ins[p]
                if i then
                        local wr = self:opWriteReg(i)
                        if wr == r then return true end
                end
        end
        return false
end

function D:snapshotRegs()
        local copy = {}
        for k, v in pairs(self.regs) do copy[k] = v end
        return copy
end

function D:restoreRegs(snap)
        self.regs = {}
        for k, v in pairs(snap) do self.regs[k] = v end
end

-- restore the register snapshot after an expression region: pending
-- expression cells become shadow entries (lazily materialized on the next
-- variable read) instead of being eagerly spilled, so captured expression
-- nodes keep referencing registers whose generated assignments stay correct
function D:restoreRegsAfterRegion(snap)
        for r, cell in pairs(self.regs) do
                if cell and not cell.var then
                        if cell.builder then
                                -- tables constructed inside the region must be
                                -- materialized before the region ends: the loop
                                -- or branch that follows indexes the variable
                                local node = self:materializeTable(cell.builder)
                                local sym = self:regSym(r)
                                self:emit(Ast.AssignmentStatement({ Ast.AssignmentVariable(sym) }, { node }))
                                self.regs[r] = { var = true }
                                if os.getenv("DBG_SHADOW") then
                                        io.stderr:write("[shadow] builder spill reg " .. r .. "\n")
                                end
                        elseif cell.node then
                                self.shadowPending[r] = cell.node
                                self.shadowSeq[r] = self.writeSeq
                                if os.getenv("DBG_SHADOW") then
                                        io.stderr:write("[shadow] set reg " .. r .. " after region ending pc " .. tostring(self.curPc) .. "\n")
                                end
                        end
                end
        end
        self:restoreRegs(snap)
end

-- ---------------------------------------------------------------- ops

function D:consumeAndOr(op, pc)
        local tested = op.a
        local moveOp = self.ins[pc - 1]
        if not moveOp or moveOp.op ~= "MOVE" or moveOp.a ~= tested then return nil end
        local result = moveOp.b
        local isAnd = op.op == "JFALSE"
        local skip = op.b
        local rightNode
        -- capture the left operand BEFORE consuming the right side: the right's
        -- ops may rewrite the tested register
        local leftNode = self:readReg(tested)
        local p = pc + 1
        while true do
                local i = self.ins[p]
                if not i then return nil end
                if i.op == "MOVE" and i.a == result and self.ins[p + 1] and self.ins[p + 1].op == "JMP" then
                        local jmp = self.ins[p + 1]
                        local clearOp = self.ins[jmp.a]
                        if clearOp and clearOp.op == "CLEAR" and clearOp.a == tested and jmp.a == skip then
                                rightNode = self:readReg(i.b)
                                p = jmp.a + 1
                                break
                        end
                end
                local nextPc = self:consumeOp(p, true)
                if not nextPc then return nil end
                p = nextPc
        end
        local node = isAnd and Ast.AndExpression(leftNode, rightNode) or Ast.OrExpression(leftNode, rightNode)
        self:writeNode(result, node, false)
        return p
end

-- VM-variant short-circuit pattern (e.g. while-loop conditions):
--   <left computed into tested earlier in the region>
--   [optional] MOVE result <- tested
--   JFALSE/JTRUE tested -> skip
--   <right computed into rightReg>
--   MOVE result <- rightReg
--   [hygiene ops]
--   JMP -> join (join > skip; ops in [skip, join) are hygiene only)
-- Returns the join pc after writing And/Or(result) or nil if no match.
function D:consumeAndOrRelaxed(op, pc)
        local tested = op.a
        local skip = op.b
        local isAnd = op.op == "JFALSE"
        if not skip or skip <= pc + 1 or skip >= #self.ins then return nil end
        -- capture the left operand BEFORE the right-side scan: the scan's ops
        -- may rewrite the tested register
        local leftNode
        do
                local lc = self.regs[tested]
                if lc and lc.node then
                        leftNode = lc.node
                        self.regs[tested] = { var = true }
                else
                        leftNode = self:readReg(tested)
                end
                if os.getenv("DBG_ANDOR") then
                        io.stderr:write("[andor] pc=" .. pc .. " ins=" .. #self.ins .. " leftKind=" .. tostring(leftNode and leftNode.kind)
                                .. " leftVar=" .. tostring(leftNode and leftNode.symbol and leftNode.symbol.name) .. "\n")
                end
        end
        -- right side must be branch-free until the MOVE that ends it
        local movePc, result, rightReg, joinPc = nil, nil, nil, nil
        local p = pc + 1
        while p < skip do
                local i = self.ins[p]
                if not i then return nil end
                if i.op == "MOVE" then
                        -- lookahead: JMP within a few hygiene ops
                        local q = p + 1
                        while q <= p + 4 and q < skip do
                                local h = self.ins[q]
                                if not h then break end
                                if h.op == "JMP" then
                                        movePc, result, rightReg, joinPc = p, i.a, i.b, h.a
                                        break
                                elseif h.op == "NIL" or h.op == "CLEAR" or h.op == "CLEARS" then
                                        q = q + 1
                                else
                                        break
                                end
                        end
                        if movePc then break end
                elseif i.op == "JFALSE" or i.op == "JTRUE" or i.op == "JMP" then
                        return nil -- nested/other control flow: not this pattern
                end
                local nextPc = self:consumeOp(p, true)
                if not nextPc then return nil end
                p = nextPc
        end
        if not movePc then return nil end
        if joinPc <= skip then return nil end
        -- ops in [skip, joinPc) must be hygiene only
        for j = skip, joinPc - 1 do
                local h = self.ins[j]
                if h and h.op ~= "NIL" and h.op ~= "CLEAR" and h.op ~= "CLEARS" then
                        return nil
                end
        end
        local rightNode
        do
                local rc = self.regs[rightReg]
                if rc and rc.node then
                        rightNode = rc.node
                        self.regs[rightReg] = { var = true }
                else
                        rightNode = self:readReg(rightReg)
                end
        end
        local node = isAnd and Ast.AndExpression(leftNode, rightNode) or Ast.OrExpression(leftNode, rightNode)
        self:writeNode(result, node, false)
        return joinPc
end

function D:consumeIfElse(op, pc)
        local cond = op.a
        local falseStart = op.b
        local clearOp = self.ins[falseStart]
        if not clearOp or clearOp.op ~= "CLEAR" or clearOp.a ~= cond then return nil end
        local moveOp = self.ins[pc + 1]
        if not moveOp or moveOp.op ~= "MOVE" then return nil end
        local result = moveOp.a
        local jmpOp = self.ins[pc + 2]
        if not jmpOp or jmpOp.op ~= "JMP" then return nil end
        local finish = jmpOp.a
        local trueVal = self:readReg(moveOp.b)
        local p = falseStart + 1
        local falseVal = nil
        while p < finish do
                local i = self.ins[p]
                if i.op == "MOVE" and i.a == result then
                        falseVal = self:readReg(i.b)
                end
                p = p + 1
        end
        if not falseVal then return nil end
        self:writeNode(result, Ast.IfElseExpression(self:readReg(cond), trueVal, falseVal), false)
        return finish
end

function D:consumeOp(pc, inRegion)
        local op = self.ins[pc]
        if not op then return nil end
        local o = op.op
        if os.getenv("DBG_TRACE") then
                io.stderr:write(string.format("[trace] depth=%d pc=%d %s stmts=%d expr=%s\n",
                        self.depth or 0, pc, o, self.stmts and #self.stmts or -1,
                        tostring(self.exprMode)))
        end
        self.curPc = pc
        do
                local wr = self:opWriteReg(op)
                if wr then
                        self.writeSeq = self.writeSeq + 1
                        local lw = self.lastWrites[wr]
                        if not lw then lw = {} self.lastWrites[wr] = lw end
                        local chain = {}
                        for i, l in ipairs(self.stmtStack or {}) do chain[i] = l end
                        lw[#lw + 1] = { seq = self.writeSeq, chain = chain }
                end
        end

        if o == "JFALSE" or o == "JTRUE" then
                local p = self:consumeAndOr(op, pc)
                if p then return p end
                local p2 = self:consumeIfElse(op, pc)
                if p2 then return p2 end
                local p3 = self:consumeAndOrRelaxed(op, pc)
                if p3 then return p3 end
                return nil
        end

        if o == "LOAD" then
                self:writeNode(op.a, self:constExpr(op.b), false)
                return pc + 1
        elseif o == "NIL" then
                self:writeNode(op.a, Ast.NilExpression(), false)
                return pc + 1
        elseif o == "MOVE" then
                self:writeNode(op.a, self:readReg(op.b), false)
                return pc + 1
        elseif o == "CLEAR" then
                -- register hygiene only (proven dead by the VM's nil tracking): drop it,
                -- keep the previous cell so deferred tuple expressions stay valid
                return pc + 1
        elseif o == "CLEARS" then
                -- same as CLEAR: hygiene, no semantic reads
                return pc + 1
        elseif o == "CELL" then
                local v = self:readReg(op.b)
                if not self.exprMode then
                        local sym = self:regSym(op.a)
                        self:emit(Ast.AssignmentStatement({ Ast.AssignmentVariable(sym) }, { v }))
                end
                self.regs[op.a] = { var = true }
                return pc + 1
        elseif o == "GETCELL" then
                self:writeNode(op.a, self:readReg(op.b), false)
                return pc + 1
        elseif o == "SETCELL" then
                local v = self:readReg(op.b)
                if not self.exprMode then
                        local sym = self:regSym(op.a)
                        self:emit(Ast.AssignmentStatement({ Ast.AssignmentVariable(sym) }, { v }))
                end
                self.regs[op.a] = { var = true }
                return pc + 1
        elseif o == "GETUP" then
                self:writeNode(op.a, Ast.VariableExpression(self:upvalueSym(op.b)), false)
                return pc + 1
        elseif o == "SETUP" then
                local v = self:readReg(op.b)
                if not self.exprMode then
                        local sym = self:upvalueSym(op.a)
                        self:emit(Ast.AssignmentStatement({ Ast.AssignmentVariable(sym) }, { v }))
                end
                return pc + 1
        elseif o == "GLOBAL" then
                self:writeNode(op.a, Ast.GlobalVariableExpression(tostring(self.constants[op.b])), false)
                return pc + 1
        elseif o == "SETGLOBAL" then
                local v = self:readReg(op.b)
                if not self.exprMode then
                        self:emit(Ast.AssignmentStatement({ Ast.AssignmentGlobalVariable(tostring(self.constants[op.a])) }, { v }))
                end
                return pc + 1
        elseif o == "GETTABLE" then
                self:writeNode(op.a, Ast.IndexExpression(self:readReg(op.b), self:readReg(op.c)), false)
                return pc + 1
        elseif o == "SETTABLE" then
                local target = self.regs[op.a]
                if target and target.builder then
                        local key = self:snapExpr(self:readReg(op.b))
                        local value = self:snapExpr(self:readReg(op.c))
                        target.builder.entries[#target.builder.entries + 1] = { kind = "kv", key = key, value = value }
                        return pc + 1
                end
                local base = self:readReg(op.a)
                local key = self:readReg(op.b)
                local value = self:readReg(op.c)
                if not self.exprMode then
                        self:emit(Ast.AssignmentStatement({ Ast.AssignmentIndexing(base, key) }, { value }))
                else
                        error("SETTABLE inside expression region")
                end
                return pc + 1
        elseif o == "TABLE" then
                self.regs[op.a] = { builder = { entries = {} } }
                return pc + 1
        elseif o == "EXPAND" then
                local target = self.regs[op.a]
                if not (target and target.builder) then
                        error("EXPAND on non-builder register " .. op.a)
                end
                local tuple = self:readTuple(op.c)
                local values = {}
                for _, e in ipairs(tuple.elems or {}) do
                        if os.getenv("DBG_SNAP") then
                                io.stderr:write("[expand elem] kind=" .. tostring(e and e.kind) .. "\n")
                        end
                        values[#values + 1] = self:snapExpr(e)
                end
                if tuple.tail then values[#values + 1] = tuple.tail end
                target.builder.entries[#target.builder.entries + 1] = { kind = "arr", values = values }
                return pc + 1
        elseif o == "ARGS" then
                local elems = {}
                for _, r in ipairs(op.b or {}) do
                        elems[#elems + 1] = self:readReg(r)
                end
                local tail = nil
                if op.c and op.c ~= 0 then
                        local tailCell = self.regs[op.c]
                        if tailCell and tailCell.tuple then
                                local tt = self:readTuple(op.c)
                                if #tt.elems == 0 and tt.tail then
                                        tail = tt.tail
                                else
                                        error("ARGS tail: unexpected tuple shape")
                                end
                        else
                                tail = self:readReg(op.c)
                        end
                end
                self.regs[op.a] = { tuple = { elems = elems, tail = tail }, uses = 0 }
                return pc + 1
        elseif o == "TAKE" then
                local cell = self.regs[op.b]
                if cell and cell.multiret then
                        -- results of an already-emitted multi-assignment call:
                        -- each TAKE reads its lhs slot
                        local t = cell.multiret[op.c]
                        if t == nil then
                                self:writeNode(op.a, Ast.NilExpression(), false)
                        elseif type(t) == "number" then
                                self:writeNode(op.a, Ast.VariableExpression(self:regSym(t)), false)
                        else
                                self:writeNode(op.a, Ast.VariableExpression(t), false)
                        end
                        return pc + 1
                end
                if cell and cell.tuple then
                        local tuple = self:readTuple(op.b)
                        local idx = op.c
                        if tuple.elems[idx] then
                                self:writeNode(op.a, tuple.elems[idx], false)
                        elseif tuple.tail or tuple.captures then
                                -- the tail is a multi-value expression (call or
                                -- vararg). TAKEs from one tuple can be spread
                                -- across the block (iterator value at the loop
                                -- top, next-control at the bottom), so capture
                                -- ALL returns exactly ONCE into locals sized by
                                -- the highest TAKE index ahead, then every TAKE
                                -- (here and later) reads its capture slot.
                                if tuple.tail and not tuple.captures then
                                        local maxIdx = op.c
                                        local j = pc + 1
                                        while true do
                                                local i2 = self.ins[j]
                                                if not i2 or j > pc + 8192 then break end
                                                if self:opWriteReg(i2) == op.b then break end
                                                if i2.op == "TAKE" and i2.b == op.b
                                                        and not tuple.elems[i2.c] and i2.c > maxIdx then
                                                        maxIdx = i2.c
                                                end
                                                j = j + 1
                                        end
                                        local syms = {}
                                        for i = 1, maxIdx do
                                                syms[i] = self:freshSym()
                                                self.extraSyms[#self.extraSyms + 1] = syms[i]
                                        end
                                        self:emit(Ast.LocalVariableDeclaration(syms, { tuple.tail }))
                                        tuple.captures = syms
                                        tuple.tail = nil
                                end
                                local cap = tuple.captures[op.c]
                                if cap then
                                        self:writeNode(op.a, Ast.VariableExpression(cap), false)
                                else
                                        self:writeNode(op.a, Ast.NilExpression(), false)
                                end
                        else
                                error("TAKE index out of tuple range at pc " .. pc)
                        end
                        return pc + 1
                end
                self:writeNode(op.a, Ast.IndexExpression(self:readReg(op.b), Ast.NumberExpression(op.c)), false)
                return pc + 1
        elseif o == "VARARG" then
                self.regs[op.a] = { tuple = { elems = {}, tail = Ast.VarargExpression() }, uses = 0 }
                return pc + 1
        elseif o == "CALL" or o == "CALL0" or o == "CALL1" or o == "CALL2" or o == "CALL3" then
                return self:consumeCall(op, pc)
        elseif o == "CLOSURE" then
                self:writeNode(op.a, self:buildClosure(op.b), true)
                return pc + 1
        elseif o == "NOT" then
                self:writeNode(op.a, Ast.NotExpression(self:readReg(op.b)), false)
                return pc + 1
        elseif o == "NEG" then
                self:writeNode(op.a, Ast.NegateExpression(self:readReg(op.b)), false)
                return pc + 1
        elseif o == "LEN" then
                self:writeNode(op.a, Ast.LenExpression(self:readReg(op.b)), false)
                return pc + 1
        elseif binaryCtor[o] then
                local lb = self:readReg(op.b)
                local lc2 = self:readReg(op.c)
                if os.getenv("DBG_ANDOR") then
                        io.stderr:write(string.format("[bin] pc=%d %s b=%d c=%d lk=%s lv=%s rk=%s rv=%s ins=%d\n",
                                pc, o, op.b or -1, op.c or -1,
                                tostring(lb.kind), tostring(lb.symbol and lb.symbol.name),
                                tostring(lc2.kind), tostring(lc2.symbol and lc2.symbol.name),
                                #self.ins))
                end
                self:writeNode(op.a, binaryCtor[o](lb, lc2), false)
                return pc + 1
        elseif o == "FORCHECK" then
                -- only reachable in dispatcher mode
                local nanCheck = Ast.NotEqualsExpression(self:readReg(op.d), self:readReg(op.d))
                local gtZero = Ast.GreaterThanExpression(self:readReg(op.d), Ast.NumberExpression(0))
                local posCase = Ast.LessThanOrEqualsExpression(self:readReg(op.b), self:readReg(op.c))
                local negCase = Ast.GreaterThanOrEqualsExpression(self:readReg(op.b), self:readReg(op.c))
                self:writeNode(op.a, Ast.IfElseExpression(nanCheck, Ast.BooleanExpression(false),
                        Ast.IfElseExpression(gtZero, posCase, negCase)), false)
                return pc + 1
        elseif o == "FORPREP" then
                -- dispatcher mode: header effects are re-computed by FORCHECK; treat as no-op
                if self.exprMode then return nil end
                return pc + 1
        end
        return nil
end

function D:makeCall(fnReg, argReg, isList)
        local fnNode = self:readReg(fnReg)
        local args = {}
        if isList then
                for _, r in ipairs(argReg) do
                        args[#args + 1] = self:readReg(r)
                end
        else
                local tuple = self:readTuple(argReg)
                for _, e in ipairs(tuple.elems or {}) do args[#args + 1] = e end
                if tuple.tail then args[#args + 1] = tuple.tail end
        end
        return fnNode, args
end

function D:consumeCall(op, pc)
        local o = op.op
        local mode = op.d
        local isFixed = o:match("^CALL%d$") ~= nil
        if mode == -1 then
                local targets = {}
                local p = pc + 1
                while self.ins[p] and self.ins[p].op == "TAKE" and self.ins[p].b == op.a
                        and self.ins[p].c == #targets + 1 do
                        targets[#targets + 1] = self.ins[p].a
                        p = p + 1
                end
                if #targets > 0 and not self.exprMode then
                        -- TAKEs from one call tuple can be spread across the
                        -- block (e.g. generic-for: iterator state at the loop
                        -- top, value re-TAKEs inside the body). Scan ahead for
                        -- non-adjacent TAKEs and size the assignment so every
                        -- result is captured exactly once.
                        local maxIdx = #targets
                        local j = p
                        while true do
                                local i2 = self.ins[j]
                                if not i2 or j > pc + 8192 then break end
                                if self:opWriteReg(i2) == op.a then break end
                                if i2.op == "TAKE" and i2.b == op.a and i2.c > maxIdx then
                                        maxIdx = i2.c
                                end
                                j = j + 1
                        end
                        local fnNode, args = self:makeCall(op.b, op.c, isFixed)
                        local lhs = {}
                        for i = 1, maxIdx do
                                local r = targets[i]
                                if r == nil then
                                        -- result only consumed by a later TAKE:
                                        -- give it a virtual register slot; its
                                        -- symbol lands in the prologue locals,
                                        -- so references from any pc-block bind
                                        self.virtCounter = (self.virtCounter or 0) + 1
                                        local vr = 100000 + self.virtCounter
                                        targets[i] = vr
                                        lhs[i] = Ast.AssignmentVariable(self:regSym(vr))
                                else
                                        local sym = self:regSym(r)
                                        lhs[i] = Ast.AssignmentVariable(sym)
                                        self.regs[r] = { var = true }
                                end
                        end
                        self:emit(Ast.AssignmentStatement(lhs, { Ast.FunctionCallExpression(fnNode, args) }))
                        -- keep the result tuple reachable: later TAKEs from
                        -- op.a map onto the assignment's lhs slots
                        self.regs[op.a] = { multiret = targets, uses = 0 }
                        return p
                end
        end
        local fnNode, args = self:makeCall(op.b, op.c, isFixed)
        if mode == -1 then
                self.regs[op.a] = { tuple = { elems = {}, tail = Ast.FunctionCallExpression(fnNode, args) }, uses = 0 }
        elseif mode == 1 then
                self:writeNode(op.a, Ast.FunctionCallExpression(fnNode, args), true)
        else
                if self.exprMode then error("void call inside expression region") end
                self:emit(Ast.FunctionCallStatement(fnNode, args))
        end
        return pc + 1
end

-- ---------------------------------------------------------------- closures & upvalues

function D:upvalueSym(uid)
        local sym = self.opts.capNames and self.opts.capNames[uid]
        if sym then
                return sym
        end
        self.upCounter = self.upCounter + 1
        return Ast.LocalSymbol("up" .. self.upCounter)
end

function D:buildClosure(childIndex)
        local childProto = self.children[childIndex]
        if not childProto then error("missing child function " .. childIndex) end
        local childCaps = childProto.captures or {}
        local capNames = {}
        for i, cap in ipairs(childCaps) do
                if cap[1] == 0 then
                        capNames[i] = self:captureParentSym(cap[2])
                else
                        capNames[i] = self:upvalueSym(cap[2])
                end
        end
        local childDec = VME.decompileProto(childProto, self.fields, { capNames = capNames })
        if os.getenv("DBG_CHILD") then
                io.stderr:write("[child " .. tostring(childIndex) .. "] mode=" .. tostring(childDec.mode) .. "\n")
        end
        local childBlk = Ast.Block(childDec.statements)
        -- dispatcher-fallback output is a faithful pc-interpreter: the
        -- compaction pass must not touch its register choreography
        if childDec.mode == "dispatcher" then childBlk.noCompact = true end
        return Ast.FunctionLiteralExpression(childDec.argExprs, childBlk)
end

function D:captureParentSym(r)
        local cell = self.regs[r]
        if cell and cell.var then return self:regSym(r) end
        local sym = self:regSym(r)
        if cell and cell.node then
                self:emit(Ast.AssignmentStatement({ Ast.AssignmentVariable(sym) }, { cell.node }))
        elseif cell and cell.builder then
                local node = self:materializeTable(cell.builder)
                self:emit(Ast.AssignmentStatement({ Ast.AssignmentVariable(sym) }, { node }))
        end
        self.regs[r] = { var = true }
        return sym
end

-- ---------------------------------------------------------------- expression regions

-- Parse ops [startPc, endPc) as a pure expression region. Returns nothing;
-- caller then uses readReg on the target register. Side-effectful ops inside
-- the region emit their statements normally.
function D:buildExprRegion(startPc, endPc, closureSet)
        local savedMode = self.exprMode
        local savedRegs = self:snapshotRegs()
        local savedEnd = self.regionEnd
        self.exprMode = true
        self.regionEnd = endPc
        local p = startPc
        while p < endPc do
                if closureSet and not closureSet[p] then
                        p = p + 1
                else
                        local nxt = self:consumeOp(p, false)
                        if not nxt then
                                self.exprMode = savedMode
                                self.regionEnd = savedEnd
                                error("non-expression op at pc " .. p .. " in region [" .. startPc .. "," .. endPc .. ")")
                        end
                        p = nxt
                end
        end
        self.exprMode = savedMode
        self.regionEnd = savedEnd
        return savedRegs
end

-- consume the non-closure ops of a closure span as ordinary statements;
-- hygiene ops (NIL/CLEAR/CLEARS) are left for the expression region
function D:consumeNonClosureStatements(startPc, endPc, closureSet)
        local p = startPc
        while p < endPc do
                if closureSet and not closureSet[p] then
                        local o = self.ins[p] and self.ins[p].op
                        if o == "NIL" or o == "CLEAR" or o == "CLEARS" then
                                p = p + 1
                        else
                                local nxt = self:consumeOp(p, false)
                                if not nxt then
                                        error("non-statement op at pc " .. p .. " in closure span")
                                end
                                p = nxt
                        end
                else
                        p = p + 1
                end
        end
end

-- read a register as an expression (exprMode); caller restores regs after
function D:readExpr(r)
        local saved = self.exprMode
        self.exprMode = true
        local node = self:readReg(r)
        self.exprMode = saved
        return node
end

-- ---------------------------------------------------------------- statement parsing

function D:withStmts(fn)
        local saved = self.stmts
        self.stmts = {}
        self.stmtStack[#self.stmtStack + 1] = self.stmts
        local ok, a, b = pcall(fn)
        local out = self.stmts
        self.stmtStack[#self.stmtStack] = nil
        self.stmts = saved
        if not ok then error(a) end
        return out, a, b
end

function D:returnArgs(op)
        local o = op.op
        if o == "RETURN0" then return {} end
        if o == "RETURN1" then return { self:readReg(op.a) } end
        if o == "RETURN2" then return { self:readReg(op.a), self:readReg(op.b) } end
        if o == "RETURN3" then return { self:readReg(op.a), self:readReg(op.b), self:readReg(op.c) } end
        if o == "RETURN" then
                local cell = self.regs[op.a]
                if cell and cell.tuple then
                        local tuple = self:readTuple(op.a)
                        local args = {}
                        for _, e in ipairs(tuple.elems or {}) do args[#args + 1] = e end
                        if tuple.tail then args[#args + 1] = tuple.tail end
                        return args
                end
                return { self:readReg(op.a) }
        end
        if o == "TAILCALL" then
                local fnNode, args = self:makeCall(op.a, op.b, false)
                return { Ast.FunctionCallExpression(fnNode, args) }
        end
        if o:match("^TAILCALL%d$") then
                local fnNode = self:readReg(op.a)
                local args = {}
                for _, r in ipairs(op.b or {}) do args[#args + 1] = self:readReg(r) end
                return { Ast.FunctionCallExpression(fnNode, args) }
        end
        error("not a terminal op: " .. o)
end

function D:detectGenericFor(pc)
        local op = self.ins[pc]
        if not op or op.op ~= "CALL2" or op.d ~= -1 or type(op.c) ~= "table" then return nil end
        if os.getenv("DEOB_DEBUG_GFOR") then
                local parts = {}
                for j = pc, pc + 9 do
                        local i = self.ins[j]
                        parts[#parts + 1] = i and (i.op .. "(a=" .. tostring(i.a) ..
                                ",b=" .. tostring(i.b) .. ",c=" .. tostring(type(i.c) == "table" and "tbl" or i.c) ..
                                ",d=" .. tostring(i.d) .. ")") or "-"
                end
                print("[gfor?] pc=" .. pc .. ": " .. table.concat(parts, " | ") ..
                        "  c1=" .. tostring(op.c[1]) .. " c2=" .. tostring(op.c[2]))
        end
        local take1 = self.ins[pc + 1]
        local nilOp = self.ins[pc + 2]
        local eqOp = self.ins[pc + 3]
        local jtrue = self.ins[pc + 4]
        local moveOp = self.ins[pc + 5]
        if not (take1 and take1.op == "TAKE" and take1.b == op.a and take1.c == 1) then return nil end
        if not (nilOp and nilOp.op == "NIL") then return nil end
        if not (eqOp and eqOp.op == "EQ" and eqOp.b == take1.a and eqOp.c == nilOp.a) then return nil end
        if not (jtrue and jtrue.op == "JTRUE" and jtrue.a == eqOp.a) then return nil end
        if not (moveOp and moveOp.op == "MOVE" and moveOp.a == op.c[2] and moveOp.b == take1.a) then return nil end
        local p = pc + 6
        local idRegs = {}
        -- loop vars appear as TAKE(tuple) [MOVE dst] pairs after the control
        -- check; the body reads the MOVE destination (or the take register
        -- directly when no move follows). Collect them in return order.
        while true do
                local i1 = self.ins[p]
                if i1 and i1.op == "TAKE" and i1.b == op.a then
                        p = p + 1
                        local i2 = self.ins[p]
                        if i2 and i2.op == "MOVE" and i2.b == i1.a then
                                idRegs[#idRegs + 1] = i2.a
                                p = p + 1
                        else
                                idRegs[#idRegs + 1] = i1.a
                        end
                else break end
        end
        while self.ins[p] and self.ins[p].op == "CLEAR" do p = p + 1 end
        local backPc = nil
        for j = p, jtrue.b - 1 do
                local i = self.ins[j]
                if i and i.op == "JMP" and i.a == pc then backPc = j end
        end
        if not backPc then return nil end
        local g = { ids = idRegs, exit = jtrue.b, backPc = backPc, bodyStart = p,
                iter = op.b, state = op.c[1], control = op.c[2], results = op.a, callPc = pc }
        if os.getenv("DEOB_DEBUG_GFOR") then
                local ids2 = {}
                for _, r in ipairs(idRegs) do ids2[#ids2 + 1] = tostring(r) end
                print("[gfor=] pc=" .. pc .. " ids={" .. table.concat(ids2, ",") ..
                        "} bodyStart=" .. tostring(p) .. " backPc=" .. tostring(backPc))
        end
        return g
end

function D:findRepeatHeads()
        self.repeatHeads = {}
        for pc, op in ipairs(self.ins) do
                if op.op == "JMP" and op.a <= pc then
                        local head = op.a
                        if not self.repeatHeads[head] and not self:detectGenericFor(head) then
                                for j = head, pc do
                                        local i = self.ins[j]
                                        if i and i.op == "JTRUE" and i.b > pc then
                                                self.repeatHeads[head] = { J = j, L = pc, T = i.b }
                                                break
                                        end
                                end
                        end
                end
        end
end

function D:opWriteReg(op)
        local o = op.op
        if o == "LOAD" or o == "NIL" or o == "MOVE" or o == "CELL" or o == "GETCELL"
                or o == "GETUP" or o == "GLOBAL" or o == "GETTABLE" or o == "TABLE" or o == "ARGS"
                or o == "TAKE" or o == "VARARG" or o == "CLOSURE" or o == "NOT" or o == "NEG"
                or o == "LEN" or o == "CLEAR" or binaryCtor[o] then
                return op.a
        end
        if o:match("^CALL") then
                if op.d == 0 then return nil end
                return op.a
        end
        return nil
end

function D:opReadRegs(op)
        local o = op.op
        local out = {}
        if o == "MOVE" or o == "GETCELL" or o == "NOT" or o == "NEG" or o == "LEN"
                or o == "CELL" or o == "SETCELL" or o == "SETUP" then
                out = { op.b }
        elseif o == "GETTABLE" or o == "SETTABLE" then
                out = { op.a, op.b, op.c }
        elseif o == "EXPAND" then
                out = { op.c }
        elseif o == "ARGS" then
                for _, r in ipairs(op.b or {}) do out[#out + 1] = r end
                if op.c and op.c ~= 0 then out[#out + 1] = op.c end
        elseif o == "TAKE" then
                out = { op.b }
        elseif binaryCtor[o] then
                out = { op.b, op.c }
        elseif o:match("^CALL%d$") then
                out = { op.b }
                for _, r in ipairs(op.c or {}) do out[#out + 1] = r end
        elseif o == "CALL" then
                out = { op.b }
        end
        return out
end

function D:handleRepeat(pc, info, mark)
        local J, L, T = info.J, info.L, info.T
        local condReg = self.ins[J].a
        local boundary, boundary_closure = self:exprClosureBoundary(pc, J, { condReg })
        if mark.pc < pc then
                local ok0, err0 = pcall(function()
                        self:consumeStatRange(mark.pc, pc)
                end)
                if not ok0 then error("repeat-pre statements: " .. tostring(err0)) end
        end
        local body = self:parseStatements(pc, { untilPc = boundary,
                loopCtx = { check = boundary, exit = T, head = pc, backPc = L } })
        if os.getenv("DBG_REPEAT") then
                local dumper = require("dumper")
                io.stderr:write("[repeat] pc=" .. pc .. " boundary=" .. boundary .. " J=" .. J .. "\n" .. dumper.dump(body) .. "\n")
        end
        -- rebuild condition as expression
        self:truncateTo(mark)
        if mark.pc < pc then
                -- truncateTo dropped the pre-body statements consumed by the
                -- linear walk and the first pass; re-emit them before the loop
                local ok0, err0 = pcall(function()
                        self:consumeStatRange(mark.pc, pc)
                end)
                if not ok0 then error("repeat-pre statements: " .. tostring(err0)) end
        end
        local snap
        local ok, err = pcall(function()
                self:consumeNonClosureStatements(boundary, J, boundary_closure)
                snap = self:buildExprRegion(boundary, J, boundary_closure)
        end)
        if not ok then error("repeat cond region: " .. tostring(err)) end
        local condNode = self:readExpr(condReg)
        self:restoreRegsAfterRegion(snap)
        self:spillShadowsForBody(body)
        self:emit(Ast.RepeatStatement(condNode, Ast.Block(body)))
        local p = J + 1
        while p < L do
                local nxt = self:consumeOp(p, false)
                if not nxt then error("unexpected op in repeat cleanup1 at " .. p) end
                p = nxt
        end
        p = L + 1
        while p < T do
                local nxt = self:consumeOp(p, false)
                if not nxt then error("unexpected op in repeat cleanup2 at " .. p) end
                p = nxt
        end
        return T
end

-- nested statement lists of a statement (excluding function literals)
local function subListsOf(st)
        local out = {}
        if not st or not st.kind then return out end
        local k = st.kind
        if k == "IfStatement" then
                out[#out + 1] = st.body and st.body.statements
                for _, ei in ipairs(st.elseifs or {}) do out[#out + 1] = ei.body and ei.body.statements end
                if st.elsebody then out[#out + 1] = st.elsebody.statements end
        elseif k == "WhileStatement" or k == "DoStatement" or k == "RepeatStatement"
                or k == "ForStatement" or k == "ForInStatement" then
                out[#out + 1] = st.body and st.body.statements
        end
        return out
end

-- remove shadow-materialized assignments for the given registers from a
-- statement tree (they would otherwise reset the value on every iteration)
function D:removeShadowEmits(body, regs)
        local function clean(list)
                if not list then return end
                for i = #list, 1, -1 do
                        local st = list[i]
                        local r = st and self.shadowEmitStmts[st]
                        if r and regs[r] then
                                table.remove(list, i)
                        else
                                for _, sub in ipairs(subListsOf(st)) do clean(sub) end
                        end
                end
        end
        clean(body)
end

-- spill shadow values for registers written inside a parsed body: the
-- construct's writes reassign them on their execution paths, so the
-- pre-construct value must be established before the construct runs
function D:spillShadowsForBody(body)
        if not body then return end
        local writtenRegs = {}
        local function visitStat(st)
                if not st or not st.kind then return end
                if st.kind == "AssignmentStatement" then
                        for _, l in ipairs(st.lhs or {}) do
                                if l.kind == "AssignmentVariable" and l.symbol then
                                        local r = self.symToReg[l.symbol]
                                        if r then writtenRegs[r] = true end
                                elseif l.kind == "AssignmentIndexing" and l.base
                                        and l.base.kind == "VariableExpression" and l.base.symbol then
                                        local r = self.symToReg[l.base.symbol]
                                        if r then writtenRegs[r] = true end
                                end
                        end
                end
                for _, sub in ipairs(subListsOf(st)) do
                        for _, s2 in ipairs(sub or {}) do visitStat(s2) end
                end
        end
        for _, st in ipairs(body) do visitStat(st) end
        for r in pairs(writtenRegs) do
                if self.shadowPending[r] then
                        -- a shadow whose node references a loop-owned symbol
                        -- cannot be hoisted before the construct (the symbol's
                        -- declaration lives inside it); leave it for the
                        -- in-body reads to materialize
                        local hoistable = true
                        local syms = {}
                        local function collectSyms(n)
                                if type(n) ~= "table" or not n.kind then return end
                                if n.kind == "VariableExpression" and n.symbol then
                                        syms[n.symbol] = true
                                        return
                                end
                                if n.kind == "FunctionLiteralExpression" then return end
                                for _, f in ipairs({ "lhs", "rhs", "base", "index", "condition",
                                        "true_value", "false_value" }) do
                                        local c = n[f]
                                        if type(c) == "table" then
                                                if c.kind then collectSyms(c)
                                                else
                                                        for _, it in ipairs(c) do
                                                                if type(it) == "table" then collectSyms(it) end
                                                        end
                                                end
                                        end
                                end
                        end
                        collectSyms(self.shadowPending[r])
                        for sym in pairs(syms) do
                                if self.loopOwned[sym] then hoistable = false break end
                        end
                        if hoistable then
                                self:removeShadowEmits(body, { [r] = true })
                                local sym = self:regSym(r)
                                self:emit(Ast.AssignmentStatement({ Ast.AssignmentVariable(sym) }, { self.shadowPending[r] }))
                                self.shadowPending[r] = nil
                                self.shadowSeq[r] = nil
                                if os.getenv("DBG_SHADOW") then
                                        io.stderr:write("[shadow] hoist spill reg " .. r .. "\n")
                                end
                        end
                end
        end
end

function D:handleNumericFor(pc, mark)
        local op = self.ins[pc]
        local check = pc + 1
        local fc = self.ins[check]
        local jf = self.ins[check + 1]
        if not (fc and fc.op == "FORCHECK" and fc.b == op.a and fc.c == op.b and fc.d == op.c) then
                return nil
        end
        if not (jf and jf.op == "JFALSE" and jf.a == fc.a) then return nil end
        local exitT = jf.b
        local backPc, advance = nil, nil
        for j = check + 2, exitT - 1 do
                local i = self.ins[j]
                if i and i.op == "JMP" and i.a == check then
                        backPc = j
                        local mv = self.ins[j - 1]
                        if mv and mv.op == "MOVE" and mv.a == op.a then
                                advance = j - 2
                        else
                                advance = j - 1
                        end
                end
        end
        if not backPc then return nil end
        -- rebuild init/limit/step as expressions from the region before FORPREP
        self:truncateTo(mark)
        local boundary, boundary_closure = self:exprClosureBoundary(mark.pc, pc, { op.a, op.b, op.c }, true)
        io.stderr:write("[fornum] pc=" .. pc .. " mark.pc=" .. mark.pc .. " boundary=" .. boundary .. " a=" .. op.a .. " b=" .. op.b .. " c=" .. op.c .. "\n")
        local ok, err = pcall(function()
                self:consumeStatRange(mark.pc, boundary)
        end)
        if not ok then error("for-pre statements: " .. tostring(err)) end
        local snap
        local ok2, err2 = pcall(function()
                self:consumeNonClosureStatements(boundary, pc, boundary_closure)
                snap = self:buildExprRegion(boundary, pc, boundary_closure)
        end)
        if not ok2 then error("for-init region: " .. tostring(err2)) end
        local initNode = self:readExpr(op.a)
        local limitNode = self:readExpr(op.b)
        local stepNode = self:readExpr(op.c)
        self:restoreRegsAfterRegion(snap)
        local loopSym
        if os.getenv("OLD_LOOPNAMES") then
                loopSym = Ast.LocalSymbol("v" .. (self.counter + 1))
                self.counter = self.counter + 1
        else
                loopSym = self:freshSym()
                self.counter = self.counter + 1
        end
        self.loopOwned[loopSym] = true
        self.regOverrides[op.a] = loopSym
        self.regs[op.a] = { var = true }
        local body
        local okB, errB = pcall(function()
                body = self:parseStatements(check + 2, { untilPc = advance,
                        loopCtx = { check = check, exit = exitT, backPc = backPc, advance = advance } })
        end)
        self.regOverrides[op.a] = nil
        self.regs[op.a] = { var = true }
        if not okB then error(errB) end
        self:spillShadowsForBody(body)
        self:emit(Ast.ForStatement(loopSym, initNode, limitNode, stepNode, Ast.Block(body)))
        return exitT
end

function D:handleGenericFor(pc, mark)
        local g = self:detectGenericFor(pc)
        if not g then error("handleGenericFor without pattern") end
        -- rebuild iterator/state/control expressions from the region before CALL2
        self:truncateTo(mark)
        local boundary, boundary_closure = self:exprClosureBoundary(mark.pc, pc, { g.iter, g.state, g.control })
        local ok, err = pcall(function()
                self:consumeStatRange(mark.pc, boundary)
        end)
        if not ok then error("gfor-pre statements: " .. tostring(err)) end
        local snap
        local ok2, err2 = pcall(function()
                self:consumeNonClosureStatements(boundary, pc, boundary_closure)
                snap = self:buildExprRegion(boundary, pc, boundary_closure)
        end)
        if not ok2 then error("gfor region: " .. tostring(err2)) end
        local fNode = self:readExpr(g.iter)
        local stateNode = self:readExpr(g.state)
        local controlNode = self:readExpr(g.control)
        self:restoreRegsAfterRegion(snap)
        local syms = {}
        self.regOverrides[g.results] = nil
        for _, r in ipairs(g.ids) do
                local sym
                if os.getenv("OLD_LOOPNAMES") then
                        sym = Ast.LocalSymbol("v" .. (self.counter + 1))
                else
                        sym = self:freshSym()
                end
                self.counter = self.counter + 1
                self.loopOwned[sym] = true
                self.regOverrides[r] = sym
                syms[#syms + 1] = sym
                self.regs[r] = { var = true }
        end
        local body
        local okB, errB = pcall(function()
                body = self:parseStatements(g.bodyStart, { untilPc = g.backPc,
                        loopCtx = { check = pc, exit = g.exit, backPc = g.backPc } })
        end)
        for _, r in ipairs(g.ids) do
                self.regOverrides[r] = nil
                self.regs[r] = { var = true }
        end
        if not okB then error(errB) end
        self.regs[g.results] = { var = true }
        self:spillShadowsForBody(body)
        self:emit(Ast.ForInStatement(syms, { fNode, stateNode, controlNode }, Ast.Block(body)))
        return g.exit
end

function D:handleBranch(op, pc, mark, loopCtx)
        local T = op.b
        self:truncateTo(mark)
        -- for while loops the condition region starts at the back-edge target
        local S = nil
        if op.op == "JFALSE" then
                for j = pc + 1, T - 1 do
                        local i = self.ins[j]
                        if i and i.op == "JMP" and i.a <= pc then
                                S = i.a
                                break
                        end
                end
        end
        local condStart, cond_closure
        if S then
                -- while-loop condition: the whole back-edge..test range is the
                -- condition and re-evaluates every iteration, so it is consumed
                -- entirely in expression mode (no dependency closure)
                condStart = S
                cond_closure = nil
        else
                condStart, cond_closure = self:exprClosureBoundary(mark.pc, pc, { op.a })
        end
        if condStart > mark.pc then
                local ok0, err0 = pcall(function()
                        self:consumeStatRange(mark.pc, condStart)
                end)
                if not ok0 then error("pre-cond statements: " .. tostring(err0)) end
        end
        local snap
        local ok, err = pcall(function()
                self:consumeNonClosureStatements(condStart, pc, cond_closure)
                snap = self:buildExprRegion(condStart, pc, cond_closure)
        end)
        if not ok then error("cond region: " .. tostring(err)) end
        local cellDump = "nil"
        if self.regs[op.a] then
                cellDump = (self.regs[op.a].var and "var") or (self.regs[op.a].tuple and "tuple") or "node:" .. tostring(self.regs[op.a].node and self.regs[op.a].node.kind)
        end
        local condNode = self:readExpr(op.a)
        self:restoreRegsAfterRegion(snap)
        io.stderr:write("[cond] pc=" .. pc .. " condStart=" .. condStart .. " cell=" .. cellDump .. " kind=" .. condNode.kind .. "\n")

        if op.op == "JFALSE" then
                if S then
                        local backPc = nil
                        for j = pc + 1, T - 1 do
                                local i = self.ins[j]
                                if i and i.op == "JMP" and i.a == S then
                                        backPc = j
                                        break
                                end
                        end
                        local body = self:parseStatements(pc + 1, { untilPc = backPc,
                                loopCtx = { check = S, exit = T, backPc = backPc } })
                        self:spillShadowsForBody(body)
                        self:emit(Ast.WhileStatement(Ast.Block(body), condNode))
                        return T
                end
                return self:handleIf(op, pc, condNode, loopCtx)
        end
        local condInv = Ast.NotExpression(condNode)
        local fake = { op = "JFALSE", b = T }
        return self:handleIf(fake, pc, condInv, loopCtx)
end

function D:handleIf(op, pc, condNode, loopCtx)
        local T = op.b
        local jmpAt = self.ins[T - 1]
        if jmpAt and jmpAt.op == "JMP" then
                if jmpAt.a == T then
                        local body = self:parseStatements(pc + 1, { untilPc = T - 1,
                                loopCtx = loopCtx })
                        self:spillShadowsForBody(body)
                        self:emit(Ast.IfStatement(condNode, Ast.Block(body), {}, nil))
                        return T
                elseif jmpAt.a > T then
                        local body = self:parseStatements(pc + 1, { untilPc = T - 1,
                                loopCtx = loopCtx })
                        local elseList = self:parseStatements(T, { untilPc = jmpAt.a,
                                loopCtx = loopCtx })
                        self:spillShadowsForBody(body)
                        self:spillShadowsForBody(elseList)
                        self:emit(Ast.IfStatement(condNode, Ast.Block(body), {}, Ast.Block(elseList)))
                        return jmpAt.a
                end
        end
        local body = self:parseStatements(pc + 1, { untilPc = T, loopCtx = loopCtx })
        self:spillShadowsForBody(body)
        self:emit(Ast.IfStatement(condNode, Ast.Block(body), {}, nil))
        return T
end

function D:parseStatements(pc, stop)
        stop = stop or {}
        local list
        local endPc
        list, endPc = self:withStmts(function()
                return self:parseInner(pc, stop.untilPc, stop.loopCtx)
        end)
        self.depth = (self.depth or 0) - 1
        return list, endPc
end

function D:truncateTo(mark)
        -- drop statements emitted since the mark and restore register state
        while #self.stmts > mark.len do
                self.stmts[#self.stmts] = nil
        end
        self:restoreRegs(mark.regs)
end

function D:markState(pc)
        return { len = #self.stmts, regs = self:snapshotRegs(), pc = pc }
end

function D:exprClosureBoundary(fromPc, toPc, targetRegs, forceTargets)
        -- closure over data dependencies; a register whose def is NOT included
        -- stays a statement. A register stops the recursion when it is accessed
        -- (read or written) anywhere in [from, toPc) outside the closure, meaning
        -- its def is a real statement rather than part of this expression.
        local defs = {}
        for i = fromPc, toPc - 1 do
                local w = self:opWriteReg(self.ins[i])
                if w then defs[w] = i end
        end
        local access = {}
        for i = fromPc, toPc - 1 do
                local op = self.ins[i]
                local w = self:opWriteReg(op)
                if w then
                        access[w] = access[w] or {}
                        table.insert(access[w], i)
                end
                for _, rr in ipairs(self:opReadRegs(op)) do
                        access[rr] = access[rr] or {}
                        table.insert(access[rr], i)
                end
        end
        local closure = {}
        local force = {}
        if forceTargets then
                for _, r in ipairs(targetRegs) do force[r] = true end
        end
        local function add(r, depth)
                depth = depth or 0
                if depth > 500 then return end
                local dp = defs[r]
                if force[r] then
                        if dp and not closure[dp] then
                                closure[dp] = true
                                for _, rr in ipairs(self:opReadRegs(self.ins[dp])) do
                                        add(rr, depth + 1)
                                end
                        end
                        return
                end
                local acc = access[r]
                if acc then
                        for _, pc in ipairs(acc) do
                                if pc ~= dp and not closure[pc] then
                                        return -- accessed elsewhere: real statement
                                end
                        end
                end
                if dp and not closure[dp] then
                        closure[dp] = true
                        for _, rr in ipairs(self:opReadRegs(self.ins[dp])) do
                                add(rr, depth + 1)
                        end
                end
        end
        for _ = 1, 4 do
                local before = 0
                for _ in pairs(closure) do before = before + 1 end
                for _, r in ipairs(targetRegs) do
                        add(r)
                end
                local after = 0
                for _ in pairs(closure) do after = after + 1 end
                if after == before then break end
        end
        local minPc = toPc
        for p in pairs(closure) do
                if p < minPc then minPc = p end
        end
        return minPc, closure
end

-- Registers that live across block boundaries (or are captured) are
-- variables; everything else is an inlinable temporary.
function D:computeVarRegs()
        local n = #self.ins
        local leaders = { [1] = true }
        for pc, op in ipairs(self.ins) do
                if op.op == "JMP" then
                        if op.a >= 1 and op.a <= n + 1 then leaders[op.a] = true end
                        if self.ins[pc + 1] then leaders[pc + 1] = true end
                elseif op.op == "JFALSE" or op.op == "JTRUE" then
                        if op.b >= 1 and op.b <= n + 1 then leaders[op.b] = true end
                        if self.ins[pc + 1] then leaders[pc + 1] = true end
                elseif isTerminal(op) and self.ins[pc + 1] then
                        leaders[pc + 1] = true
                end
        end
        local blockList = {}
        for pc in pairs(leaders) do
                blockList[#blockList + 1] = pc
        end
        table.sort(blockList)
        local blockOf = {}
        for bi, start in ipairs(blockList) do
                local finish = (blockList[bi + 1] or n + 2) - 1
                for pc = start, math.min(finish, n) do
                        blockOf[pc] = bi
                end
        end
        -- per-instruction use/def
        local useAt, defAt = {}, {}
        for pc, op in ipairs(self.ins) do
                local u, d = {}, nil
                if op.op == "JMP" or op.op == "JFALSE" or op.op == "JTRUE" then
                        u = {}
                        if op.op ~= "JMP" then u[op.a] = true end
                elseif isTerminal(op) then
                        local ok, args = pcall(function() return self:returnArgs(op) end)
                        -- terminal args reference registers via readReg; approximate by opReadRegs
                        u = {}
                        for _, r in ipairs(self:opReadRegs(op)) do u[r] = true end
                else
                        d = self:opWriteReg(op)
                        u = {}
                        for _, r in ipairs(self:opReadRegs(op)) do u[r] = true end
                end
                useAt[pc], defAt[pc] = u, d
        end
        -- fixpoint over blocks
        local liveIn, liveOut = {}, {}
        local changed = true
        local guard = 0
        while changed and guard < 1000 do
                guard = guard + 1
                changed = false
                for bi = #blockList, 1, -1 do
                        local start = blockList[bi]
                        local finish = (blockList[bi + 1] or n + 2) - 1
                        -- successors
                        local succs = {}
                        local lastPc = math.min(finish, n)
                        local op = self.ins[lastPc]
                        if op then
                                if op.op == "JMP" then
                                        succs[1] = op.a
                                elseif op.op == "JFALSE" or op.op == "JTRUE" then
                                        succs[1] = op.b
                                        succs[2] = lastPc + 1
                                elseif isTerminal(op) then
                                        succs = {}
                                else
                                        succs[1] = lastPc + 1
                                end
                        end
                        local out = {}
                        for _, s in ipairs(succs) do
                                local li = liveIn[s]
                                if li then
                                        for r in pairs(li) do out[r] = true end
                                end
                        end
                        local inn = {}
                        for r in pairs(out) do inn[r] = true end
                        -- walk block backward
                        for pc = lastPc, start, -1 do
                                local d = defAt[pc]
                                if d and inn[d] then inn[d] = nil end
                                for r in pairs(useAt[pc]) do inn[r] = true end
                        end
                        local keyOut, keyIn = liveOut[bi], liveIn[bi]
                        local same = function(a, b)
                                local ca, cb = 0, 0
                                for _ in pairs(a or {}) do ca = ca + 1 end
                                for _ in pairs(b or {}) do cb = cb + 1 end
                                if ca ~= cb then return false end
                                for r in pairs(a or {}) do
                                        if not (b or {})[r] then return false end
                                end
                                return true
                        end
                        if not same(keyOut, out) or not same(keyIn, inn) then
                                liveOut[bi], liveIn[bi] = out, inn
                                changed = true
                        end
                end
        end
        local vars = {}
        for bi, out in pairs(liveOut) do
                for r in pairs(out) do vars[r] = true end
        end
        for r in pairs(liveIn[1] or {}) do vars[r] = true end
        -- variable reads always go through a register copy (readVariable emits
        -- MOVE temp, varReg): a register used >=2 times as a MOVE source is a
        -- variable even when its whole lifetime stays inside one block
        local moveSrc = {}
        for _, op in ipairs(self.ins) do
                if op.op == "MOVE" and op.b then
                        moveSrc[op.b] = (moveSrc[op.b] or 0) + 1
                end
        end
        for r, c in pairs(moveSrc) do
                if c >= 2 then vars[r] = true end
        end
        -- registers assigned in more than one block are variables (loop-carried
        -- or reassigned locals); temps live inside a single block
        local defBlocks = {}
        for pc, op in ipairs(self.ins) do
                local w = self:opWriteReg(op)
                if w and blockOf[pc] then
                        defBlocks[w] = defBlocks[w] or {}
                        defBlocks[w][blockOf[pc]] = true
                end
        end
        for r, blocks in pairs(defBlocks) do
                local cnt = 0
                for _ in pairs(blocks) do cnt = cnt + 1 end
                if cnt >= 2 then vars[r] = true end
        end
        self.varRegs = vars
end

-- consume ops [fromPc, toPc) as normal statements
function D:consumeStatRange(fromPc, toPc)
        local p = fromPc
        while p < toPc do
                local nxt = self:consumeOp(p, false)
                if not nxt then
                        error("non-expression op at " .. p .. " in statement range")
                end
                p = nxt
        end
        return p
end

function D:parseInner(pc, untilPc, loopCtx)
        self.depth = (self.depth or 0) + 1
        if self.depth > 80 then
                error("parse depth exceeded at pc " .. pc)
        end
        local mark = self:markState(pc)
        while true do
                if untilPc and pc >= untilPc then
                        self.depth = self.depth - 1
                        return pc
                end
                local op = self.ins[pc]
                if not op then
                        self.depth = self.depth - 1
                        return pc
                end
                local o = op.op

                if isTerminal(op) then
                        local args = self:returnArgs(op)
                        self:emit(Ast.ReturnStatement(args))
                        -- consume the dead tail after the return (hygiene ops +
                        -- unreachable returns) so the structured parse covers
                        -- the whole instruction stream
                        local p = pc + 1
                        while self.ins[p] do
                                local o2 = self.ins[p].op
                                if o2 == "RETURN0" or o2 == "RETURN1" then
                                        p = p + 1
                                else
                                        local nxt = self:consumeOp(p, false)
                                        if not nxt then break end
                                        p = nxt
                                end
                        end
                        self.depth = self.depth - 1
                        return p
                end

                if o == "JMP" then
                        if loopCtx then
                                if op.a == loopCtx.check then
                                        self.depth = self.depth - 1
                                        return pc + 1
                                end
                                if loopCtx.advance and op.a == loopCtx.advance then
                                        self:emit(Ast.ContinueStatement())
                                        self.depth = self.depth - 1
                                        return pc + 1
                                end
                                if loopCtx.backPc and op.a == loopCtx.backPc then
                                        self:emit(Ast.ContinueStatement())
                                        self.depth = self.depth - 1
                                        return pc + 1
                                end
                                if loopCtx.exit and op.a == loopCtx.exit then
                                        self:emit(Ast.BreakStatement())
                                        self.depth = self.depth - 1
                                        return pc + 1
                                end
                        end
                        self.depth = self.depth - 1
                        return -op.a
                end

                local nextMark
                if self.repeatHeads and self.repeatHeads[pc] then
                        local info = self.repeatHeads[pc]
                        self.repeatHeads[pc] = nil
                        local nxt = self:handleRepeat(pc, info, mark)
                        mark = self:markState(nxt)
                        pc = nxt
                elseif self:detectGenericFor(pc) then
                        local nxt = self:handleGenericFor(pc, mark)
                        mark = self:markState(nxt)
                        pc = nxt
                elseif o == "FORPREP" then
                        io.stderr:write("[forprep] pc=" .. pc .. " mark.pc=" .. mark.pc .. "\n")
                local nxt = self:handleNumericFor(pc, mark)
                        if not nxt then
                                error("unrecognized FORPREP pattern at " .. pc)
                        end
                        mark = self:markState(nxt)
                        pc = nxt
                elseif o == "JFALSE" or o == "JTRUE" then
                        io.stderr:write("[branch] pc=" .. pc .. " mark.pc=" .. mark.pc .. " mark.len=" .. mark.len .. "\n")
                local nxt = self:handleBranch(op, pc, mark, loopCtx)
                        mark = self:markState(nxt)
                        pc = nxt
                else
                        local nxt = self:consumeOp(pc, false)
                        if not nxt then
                                error("unhandled op " .. o .. " at pc " .. pc)
                        end
                        pc = nxt
                end
        end
end

-- ---------------------------------------------------------------- dispatcher fallback

function D:emitDispatcher()
        local statements = {}
        local pcSym = Ast.LocalSymbol("pc")
        local leaders = { [1] = true }
        for pc, op in ipairs(self.ins) do
                if op.op == "JMP" or op.op == "JFALSE" or op.op == "JTRUE" then
                        local t = op.op == "JMP" and op.a or op.b
                        if t and t >= 1 and t <= #self.ins + 1 then leaders[t] = true end
                        if self.ins[pc + 1] then leaders[pc + 1] = true end
                elseif isTerminal(op) and self.ins[pc + 1] then
                        leaders[pc + 1] = true
                end
        end
        local blockList = {}
        for pc in pairs(leaders) do
                blockList[#blockList + 1] = pc
        end
        table.sort(blockList)
        local branches = {}
        for bi, start in ipairs(blockList) do
                local finish = (blockList[bi + 1] or (#self.ins + 2)) - 1
                self.stmts = {}
                self.stmtStack = { self.stmts }
                local endKind, endValue, retArgs = nil, nil, nil
                local p = start
                while p <= finish do
                        local op = self.ins[p]
                        if isTerminal(op) then
                                retArgs = self:returnArgs(op)
                                endKind = "return"
                                break
                        elseif op.op == "JMP" then
                                endValue = op.a
                                endKind = "jmp"
                                break
                        elseif op.op == "JFALSE" or op.op == "JTRUE" then
                                local cond = self:readReg(op.a)
                                local t = op.b
                                local fallthrough = blockList[bi + 1] or (#self.ins + 1)
                                local tBranch, fBranch
                                if op.op == "JFALSE" then
                                        tBranch, fBranch = fallthrough, t
                                else
                                        tBranch, fBranch = t, fallthrough
                                end
                                self:emit(Ast.IfStatement(cond,
                                        Ast.Block({ Ast.AssignmentStatement({ Ast.AssignmentVariable(pcSym) },
                                                { Ast.NumberExpression(tBranch) }) }),
                                        {}, Ast.Block({ Ast.AssignmentStatement({ Ast.AssignmentVariable(pcSym) },
                                                { Ast.NumberExpression(fBranch) }) })))
                                endKind = "br"
                                break
                        else
                                local nxt = self:consumeOp(p, false)
                                if not nxt then
                                        error("dispatcher: unhandled op " .. op.op .. " at " .. p)
                                end
                                p = nxt
                        end
                end
                local blockStmts = self.stmts
                self.stmtStack = {}
                self.stmts = nil
                if endKind == "jmp" and endValue then
                        blockStmts[#blockStmts + 1] = Ast.AssignmentStatement(
                                { Ast.AssignmentVariable(pcSym) }, { Ast.NumberExpression(endValue) })
                elseif endKind == nil then
                        blockStmts[#blockStmts + 1] = Ast.AssignmentStatement(
                                { Ast.AssignmentVariable(pcSym) }, { Ast.NumberExpression(finish + 1) })
                elseif endKind == "return" then
                        blockStmts[#blockStmts + 1] = Ast.ReturnStatement(retArgs)
                end
                branches[start] = blockStmts
        end
        local root = nil
        local lastIf = nil
        for _, pc in ipairs(blockList) do
                local block = Ast.Block(branches[pc] or {})
                local guard = Ast.EqualsExpression(Ast.VariableExpression(pcSym), Ast.NumberExpression(pc))
                if not root then
                        root = Ast.IfStatement(guard, block, {}, nil)
                        lastIf = root
                else
                        lastIf.elseifs[#lastIf.elseifs + 1] = {
                                condition = guard,
                                body = block,
                        }
                end
        end
        statements[#statements + 1] = Ast.AssignmentStatement(
                { Ast.AssignmentVariable(pcSym) }, { Ast.NumberExpression(1) })
        statements[#statements + 1] = Ast.WhileStatement(Ast.Block({ root }), Ast.VariableExpression(pcSym))
        return statements, { pcSym = pcSym }
end

-- ---------------------------------------------------------------- top level

function VME.decompileProto(proto, fields, opts)
        opts = opts or {}
        local params = proto.params or {}
        local vararg = proto.vararg == true

        local function run(structured)
                local self = VME.newDecompiler(proto.code, proto.constants, params, vararg, opts)
                self.children = proto.children or {}
                self.fields = fields
                if structured then
                        pcall(function()
                                self:findRepeatHeads()
                                self:computeVarRegs()
                                if os.getenv("DBG_VARS") then
                                        local vv = {}
                                        for r in pairs(self.varRegs) do vv[#vv+1] = r end
                                        table.sort(vv)
                                        local parts = {}
                                        for _, r in ipairs(vv) do parts[#parts+1] = r end
                                        io.stderr:write("[varRegs] " .. table.concat(parts, ",") .. "\n")
                                end
                                -- captured parent registers are variables too
                                for _, child in ipairs(proto.children or {}) do
                                        for _, cap in ipairs(child.captures or {}) do
                                                if cap[1] == 0 then self.varRegs[cap[2]] = true end
                                        end
                                end
                                -- FORPREP control registers and loop variables
                                for _, op in ipairs(self.ins) do
                                        if op.op == "FORPREP" then
                                                self.varRegs[op.a] = true
                                                self.varRegs[op.b] = true
                                                self.varRegs[op.c] = true
                                        end
                                end
                        end)
                end
                local argExprs = {}
                for i, p in ipairs(params) do
                        local nm = "a" .. i
                        self.paramNames[p[1]] = nm
                        local sym = Ast.LocalSymbol(nm)
                        self.syms[p[1]] = sym
                        self.regs[p[1]] = { var = true }
                        argExprs[#argExprs + 1] = Ast.VariableExpression(sym)
                end
                local result
                if structured then
                        local statements, endPc
                        -- reset register state: stale overrides from a previous
                        -- child's failed structured attempt otherwise leak into
                        -- this one (nondeterministic structured/fallback flips)
                        self.regOverrides = {}
                        self.regs = {}
                        for i, p in ipairs(params) do
                                self.regs[p[1]] = { var = true }
                        end
                        local ok, err = pcall(function()
                                statements, endPc = self:parseStatements(1, {})
                        end)
                        if os.getenv("DBG_CHILD") then
                                io.stderr:write("[struct] ok=" .. tostring(ok) .. " endPc=" .. tostring(endPc)
                                        .. " need=" .. tostring(#self.ins + 1)
                                        .. (ok and "" or (" err=" .. tostring(err))) .. "\n")
                        end
                        if ok and endPc and endPc > 0 and endPc >= #self.ins + 1 then
                                result = { statements = statements, argExprs = argExprs, vararg = vararg,
                                        locals = self.syms, mode = "structured" }
                        else
                                if not ok then io.stderr:write("[structured fail] " .. tostring(err) .. "\n") end
                        end
                end
                if not result then
                        local statements, extra
                        -- dispatcher fallback re-parses from scratch: drop stale
                        -- register state (esp. loop regOverrides) from a failed
                        -- structured attempt, which would otherwise emit references
                        -- to loop symbols no ForStatement ever declares
                        self.regOverrides = {}
                        self.regs = {}
                        for i, p in ipairs(params) do
                                self.regs[p[1]] = { var = true }
                        end
                        local ok2, err2 = pcall(function()
                                statements, extra = self:emitDispatcher()
                        end)
                        if not ok2 then
                                error("decompile failed (dispatcher): " .. tostring(err2))
                        end
                        result = { statements = statements, argExprs = argExprs, vararg = vararg,
                                locals = self.syms, mode = "dispatcher", extra = extra }
                end

                local paramNameSet = {}
                for _, nm in pairs(self.paramNames) do paramNameSet[nm] = true end
                local seenNames = {}
                local declSyms = {}
                for _, sym in pairs(result.locals or {}) do
                        if not paramNameSet[sym.name] and not seenNames[sym.name]
                                and not self.loopOwned[sym] then
                                seenNames[sym.name] = true
                                declSyms[#declSyms + 1] = sym
                        end
                end
                if result.extra and result.extra.pcSym then
                        if not seenNames[result.extra.pcSym.name] then
                                seenNames[result.extra.pcSym.name] = true
                                table.insert(declSyms, 1, result.extra.pcSym)
                        end
                end
                -- snapshot symbols are declared by their own LocalVariableDeclaration
                if #declSyms > 0 then
                        table.insert(result.statements, 1,
                                Ast.LocalVariableDeclaration(declSyms, {}))
                end
                if os.getenv("NO_VINL") then
                        if #declSyms > 0 then
                                table.insert(result.statements, 1, Ast.LocalVariableDeclaration(declSyms, {}))
                        end
                        return result
                end
                local VL = require("vinl")
                local protected = {}
                for sym in pairs(self.loopOwned) do protected[sym] = true end
                for _, sym in ipairs(self.extraSyms or {}) do protected[sym] = true end
                if result.extra and result.extra.pcSym then protected[result.extra.pcSym] = true end
                VL.clean(result.statements, protected)
                return result
        end

        return run(true)
end

return VME
