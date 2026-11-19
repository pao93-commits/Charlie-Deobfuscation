-- lift.lua
--
-- Turns Prometheus register VM programs back into Lua source.
--
-- The instruction set is recovered by vm/recognize.lua, so lifting is a plain
-- symbolic interpretation of the (decoded) instructions: each basic block is
-- walked with an expression cache for registers, single-use temporaries are
-- inlined, and the resulting basic blocks go through control.lua to rebuild
-- `if`/`while`/`break` structure.
--
-- Semantics follow Prometheus's generated runtime (vm/runtime_dispatch.lua and
-- vm/runtime_calls.lua) one instruction at a time.

local Ir = require("deob.ir")
local Control = require("deob.control")

local Lift = {}

local MAX_REGISTER_DECLARATIONS = 190

--------------------------------------------------------------------------
-- Instruction decoding
--------------------------------------------------------------------------

local function decode(instruction, opcodes, slots)
	if type(instruction) ~= "table" then return nil end
	local name = opcodes[instruction[1]]
	if not name then return nil end
	return {
		op = name,
		a = instruction[slots.a],
		b = instruction[slots.b],
		c = instruction[slots.c],
		d = instruction[slots.d],
		raw = instruction,
	}
end

local terminals = {
	RETURN = true, RETURN0 = true, RETURN1 = true, RETURN2 = true, RETURN3 = true,
	TAILCALL = true, TAILCALL0 = true, TAILCALL1 = true, TAILCALL2 = true, TAILCALL3 = true,
	JMP = true, JFALSE = true, JTRUE = true,
}

local function readsOf(instruction)
	local op = instruction.op
	local out = {}
	local function add(value)
		if type(value) == "number" then
			out[#out + 1] = value
		elseif type(value) == "table" then
			for _, entry in ipairs(value) do
				if type(entry) == "number" then out[#out + 1] = entry end
			end
		end
	end
	if op == "MOVE" or op == "CELL" or op == "GETCELL" or op == "GETUP"
		or op == "SETUP" or op == "SETGLOBAL" or op == "TAKE" or op == "RETURN" then
		if op == "SETGLOBAL" then add(instruction.b) else add(instruction.b) end
	elseif op == "SETCELL" then
		add(instruction.a); add(instruction.b)
	elseif op == "GETTABLE" then
		add(instruction.b); add(instruction.c)
	elseif op == "SETTABLE" then
		add(instruction.a); add(instruction.b); add(instruction.c)
	elseif op == "EXPAND" then
		add(instruction.a); add(instruction.c)
	elseif op == "ARGS" then
		add(instruction.b)
		if instruction.c ~= 0 and instruction.c ~= nil then add(instruction.c) end
	elseif op == "CALL" then
		add(instruction.b); add(instruction.c)
	elseif op == "TAILCALL" then
		add(instruction.a); add(instruction.b)
	elseif op == "JFALSE" or op == "JTRUE" then
		add(instruction.a)
	elseif op == "FORPREP" then
		add(instruction.a); add(instruction.b); add(instruction.c)
	elseif op == "FORCHECK" then
		add(instruction.b); add(instruction.c); add(instruction.d)
	elseif op == "CLEARS" then
		add(instruction.a)
	elseif op == "RETURN1" then
		add(instruction.a)
	elseif op == "RETURN2" then
		add(instruction.a); add(instruction.b)
	elseif op == "RETURN3" then
		add(instruction.a); add(instruction.b); add(instruction.c)
	elseif op:match("^CALL%d$") then
		add(instruction.b)
		add(instruction.c)
	elseif op:match("^TAILCALL%d$") then
		add(instruction.a)
		add(instruction.b)
	elseif op == "ADD" or op == "SUB" or op == "MUL" or op == "DIV" or op == "MOD"
		or op == "POW" or op == "CONCAT" or op == "LT" or op == "LE" or op == "GT"
		or op == "GE" or op == "EQ" or op == "NE" then
		add(instruction.b); add(instruction.c)
	elseif op == "NOT" or op == "NEG" or op == "LEN" then
		add(instruction.b)
	end
	return out
end

local function destOf(instruction)
	local op = instruction.op
	if op == "LOAD" or op == "NIL" or op == "MOVE" or op == "CELL" or op == "GETCELL"
		or op == "GETUP" or op == "GLOBAL" or op == "GETTABLE" or op == "TABLE"
		or op == "ARGS" or op == "TAKE" or op == "VARARG" or op == "CLOSURE"
		or op == "FORCHECK" or op == "ADD" or op == "SUB" or op == "MUL"
		or op == "DIV" or op == "MOD" or op == "POW" or op == "CONCAT"
		or op == "LT" or op == "LE" or op == "GT" or op == "GE" or op == "EQ"
		or op == "NE" or op == "NOT" or op == "NEG" or op == "LEN" then
		return instruction.a
	end
	if op == "CALL" then
		if instruction.d == 0 then return nil end
		return instruction.a
	end
	if op == "CALL0" or op == "CALL1" or op == "CALL2" or op == "CALL3" then
		if instruction.d == 0 then return nil end
		return instruction.a
	end
	return nil
end

--------------------------------------------------------------------------
-- Block decomposition
--------------------------------------------------------------------------

local function buildBlocks(instructions)
	local count = #instructions
	local leaders = { [1] = true, [count + 1] = true }
	for pc = 1, count do
		local instruction = instructions[pc]
		if instruction then
			if instruction.op == "JMP" then
				leaders[pc + 1] = true
				leaders[instruction.a] = true
			elseif instruction.op == "JFALSE" or instruction.op == "JTRUE" then
				leaders[pc + 1] = true
				leaders[instruction.b] = true
			elseif terminals[instruction.op] then
				leaders[pc + 1] = true
			end
		end
	end
	local starts = {}
	for pc = 1, count + 1 do
		if leaders[pc] then starts[#starts + 1] = pc end
	end
	local blocks = {}
	local byStart = {}
	for index = 1, #starts - 1 do
		local block = {
			id = starts[index],
			first = starts[index],
			last = starts[index + 1] - 1,
			stmts = {},
			term = { t = "none" },
		}
		blocks[#blocks + 1] = block
		byStart[block.id] = block
	end
	return blocks, byStart, starts
end

--------------------------------------------------------------------------
-- Liveness
--------------------------------------------------------------------------

local function computeLiveness(blocks, byStart)
	local reads, defs = {}, {}
	for _, block in ipairs(blocks) do
		local readSet, defSet = {}, {}
		for pc = block.first, block.last do
			local instruction = block.instructions[pc]
			if instruction then
				for _, reg in ipairs(readsOf(instruction)) do
					if not defSet[reg] then readSet[reg] = true end
				end
				local dest = destOf(instruction)
				if dest then defSet[dest] = true end
			end
		end
		reads[block.id], defs[block.id] = readSet, defSet
	end

	local liveIn, liveOut = {}, {}
	for _, block in ipairs(blocks) do
		liveIn[block.id], liveOut[block.id] = {}, {}
	end

	local function successorsOf(block)
		local term = block.term
		if term.t == "jmp" then return { term.target } end
		if term.t == "cond" then return { term.trueTarget, term.falseTarget } end
		return {}
	end

	local changed = true
	local iterations = 0
	while changed and iterations < 100 do
		changed = false
		iterations = iterations + 1
		for index = #blocks, 1, -1 do
			local block = blocks[index]
			local out = {}
			for _, target in ipairs(successorsOf(block)) do
				local targetIn = liveIn[target]
				if targetIn then
					for reg in pairs(targetIn) do out[reg] = true end
				end
			end
			local inSet = {}
			for reg in pairs(reads[block.id]) do inSet[reg] = true end
			for reg in pairs(out) do
				if not defs[block.id][reg] then inSet[reg] = true end
			end
			local function differ(a, b)
				for key in pairs(a) do if not b[key] then return true end end
				for key in pairs(b) do if not a[key] then return true end end
				return false
			end
			if differ(out, liveOut[block.id]) or differ(inSet, liveIn[block.id]) then
				liveOut[block.id], liveIn[block.id] = out, inSet
				changed = true
			end
		end
	end
	return liveIn, liveOut
end

--------------------------------------------------------------------------
-- Lifting
--------------------------------------------------------------------------

local binaryOperators = {
	ADD = "+", SUB = "-", MUL = "*", DIV = "/", MOD = "%", POW = "^",
	CONCAT = "..", LT = "<", LE = "<=", GT = ">", GE = ">=", EQ = "==", NE = "~=",
}

local unaryOperators = { NOT = "not", NEG = "-", LEN = "#" }

local function newContext(context)
	return {
		opcodes = context.opcodes,
		slots = context.slots,
		protos = context.protos,
	}
end

local liftFunction

-- Lift one prototype into an IR block.
-- parameters: proto param registers, upvalues: IR expressions for GETUP/SETUP.
local function liftPrototype(proto, upvalues, context, isRoot)
	local ctx = newContext(context)
	local code = proto.code or {}
	local constants = proto.constants or {}
	local instructions = {}
	for pc = 1, #code do
		instructions[pc] = decode(code[pc], ctx.opcodes, ctx.slots)
	end
	local blocks, byStart, starts = buildBlocks(instructions)
	for _, block in ipairs(blocks) do block.instructions = instructions end

	-- Terminators.
	local function nextBlockId(pc)
		for _, start in ipairs(starts) do
			if start > pc then return start end
		end
		return nil
	end

	-- Compute terminators before liveness.
	for _, block in ipairs(blocks) do
		local last = instructions[block.last]
		if not last then
			block.term = { t = "stop" }
		elseif last.op == "JMP" then
			block.term = { t = "jmp", target = last.a }
		elseif last.op == "JFALSE" then
			block.term = { t = "cond", cond = nil, raw = last,
				trueTarget = nextBlockId(block.last), falseTarget = last.b }
		elseif last.op == "JTRUE" then
			block.term = { t = "cond", cond = nil, raw = last,
				trueTarget = last.b, falseTarget = nextBlockId(block.last) }
		end
	end

	local _, liveOut = computeLiveness(blocks, byStart)

	-- Register naming.
	local registerNames = {}
	local usedRegisters = {}
	local function registerName(reg)
		if not registerNames[reg] then
			registerNames[reg] = "r" .. tostring(reg)
			usedRegisters[#usedRegisters + 1] = reg
		end
		return registerNames[reg]
	end

	local upvalueExpressions = upvalues or {}

	local function constant(index)
		return constants[index]
	end

	local constantExpressionValue

	local function constantExpression(index)
		local value = constants[index]
		if type(value) == "number" then return Ir.num(value) end
		if type(value) == "string" then return Ir.str(value) end
		if type(value) == "boolean" then return Ir.bool(value) end
		if type(value) == "table" then
			-- Nested constant tables (used by table constructors baked as data).
			local items = {}
			for key, entry in pairs(value) do
				if type(key) == "number" and key >= 1 and key == math.floor(key) then
					items[key] = { value = constantExpressionValue(entry) }
				end
			end
			return Ir.table(items)
		end
		return Ir.nilValue()
	end

	constantExpressionValue = function(value)
		if type(value) == "number" then return Ir.num(value) end
		if type(value) == "string" then return Ir.str(value) end
		if type(value) == "boolean" then return Ir.bool(value) end
		return Ir.nilValue()
	end

	-- Materialise or inline a definition.
	local blockInline = {}
	for _, block in ipairs(blocks) do
		block.inline = {}
		block.remainingAfter = {}
		local remaining = {}
		for index = block.last, block.first, -1 do
			local instruction = instructions[index]
			if instruction then
				for _, reg in ipairs(readsOf(instruction)) do
					remaining[reg] = (remaining[reg] or 0) + 1
				end
				local dest = destOf(instruction)
				if dest then
					block.remainingAfter[index] = 0
					block.inline[index] = remaining[dest] or 0
					remaining[dest] = 0
				end
			end
		end
	end

	local emitted = {}
	local function valueOf(env, reg)
		if reg == nil then return Ir.nilValue() end
		local cached = env[reg]
		if cached then return cached end
		return Ir.var(registerName(reg))
	end

	local function define(block, index, env, expression, forceVariable)
		local instruction = instructions[index]
		local dest = destOf(instruction)
		if not dest then return end
		local inlineCount = block.inline[index] or 0
		local live = liveOut[block.id] and liveOut[block.id][dest]
		if not forceVariable and inlineCount == 1 and not live then
			env[dest] = expression
			return
		end
		env[dest] = nil
		local name = registerName(dest)
		block.stmts[#block.stmts + 1] = Ir.assign({ Ir.var(name) }, { expression })
		env[dest] = Ir.var(name)
	end

	local function materialise(env, reg)
		if env[reg] == nil then return end
		local name = registerName(reg)
		local stmts = env.__block.stmts
		stmts[#stmts + 1] = Ir.assign({ Ir.var(name) }, { env[reg] })
		env[reg] = Ir.var(name)
	end

	local function callArguments(env, operand)
		local args = {}
		if type(operand) == "table" then
			for _, reg in ipairs(operand) do
				args[#args + 1] = valueOf(env, reg)
			end
		end
		return args
	end

	local function tupleOf(env, reg)
		local cached = env[reg]
		if cached and cached.k == "tuple" then return cached end
		return nil
	end

	local function argumentsFromTuple(tuple, env)
		if not tuple then return {}, nil end
		local args = {}
		for _, value in ipairs(tuple.values) do
			args[#args + 1] = value
		end
		return args, tuple.tail
	end

	local function buildCall(env, callee, operand, mode)
		-- operand is either an array of registers or a register holding a tuple.
		if type(operand) == "table" then
			local args = {}
			for _, reg in ipairs(operand) do
				args[#args + 1] = valueOf(env, reg)
			end
			return Ir.call(callee, args)
		end
		local tuple = tupleOf(env, operand)
		if tuple then
			local args, tail = argumentsFromTuple(tuple, env)
			if tail then
				args[#args + 1] = Ir.raw("unpack(" .. Ir.renderExpression(tail) .. ")")
			end
			return Ir.call(callee, args)
		end
		return Ir.raw("--[[ vm call: unsupported argument tuple ]]")
	end

	local function tupleStatement(tuple, env)
		-- A tuple that is never consumed by a call still has to be materialised
		-- so that later blocks can read it.
		local items = {}
		for _, value in ipairs(tuple.values) do
			items[#items + 1] = { value = value }
		end
		if tuple.tail then items[#items + 1] = { value = tuple.tail } end
		return Ir.table(items)
	end

	for _, block in ipairs(blocks) do
		local env = {}
		env.__block = block
		for pc = block.first, block.last do
			local instruction = instructions[pc]
			local terminator = pc == block.last and terminals[instruction and instruction.op or ""]
			if instruction then
				local op = instruction.op
				if op == "LOAD" then
					define(block, pc, env, constantExpression(instruction.b))
				elseif op == "NIL" then
					define(block, pc, env, Ir.nilValue())
				elseif op == "MOVE" then
					define(block, pc, env, valueOf(env, instruction.b))
				elseif op == "CLEAR" then
					env[instruction.a] = nil
				elseif op == "CLEARS" then
					for _, reg in ipairs(instruction.a or {}) do env[reg] = nil end
				elseif op == "CELL" then
					define(block, pc, env, Ir.table({ { value = valueOf(env, instruction.b) } }))
				elseif op == "GETCELL" then
					define(block, pc, env, Ir.index(valueOf(env, instruction.b), Ir.num(1)))
				elseif op == "SETCELL" then
					block.stmts[#block.stmts + 1] = Ir.assign(
						{ Ir.index(valueOf(env, instruction.a), Ir.num(1)) },
						{ valueOf(env, instruction.b) })
				elseif op == "GETUP" then
					local cell = upvalueExpressions[instruction.b]
					if cell then
						define(block, pc, env, Ir.index(cell, Ir.num(1)))
					else
						define(block, pc, env, Ir.index(
							Ir.var("up" .. tostring(instruction.b)), Ir.num(1)))
					end
				elseif op == "SETUP" then
					local cell = upvalueExpressions[instruction.a]
					if cell == nil then cell = Ir.var("up" .. tostring(instruction.a)) end
					block.stmts[#block.stmts + 1] = Ir.assign(
						{ Ir.index(cell, Ir.num(1)) },
						{ valueOf(env, instruction.b) })
				elseif op == "GLOBAL" then
					local name = constant(instruction.b)
					if type(name) == "string" then
						define(block, pc, env, Ir.global(name))
					else
						define(block, pc, env, Ir.index(Ir.raw("_G"),
							constantExpression(instruction.b)))
					end
				elseif op == "SETGLOBAL" then
					local name = constant(instruction.a)
					local target = type(name) == "string" and Ir.global(name)
						or Ir.index(Ir.raw("_G"), constantExpression(instruction.a))
					block.stmts[#block.stmts + 1] = Ir.assign({ target },
						{ valueOf(env, instruction.b) })
				elseif op == "GETTABLE" then
					define(block, pc, env, Ir.index(valueOf(env, instruction.b),
						valueOf(env, instruction.c)))
				elseif op == "SETTABLE" then
					local table = valueOf(env, instruction.a)
					local key = valueOf(env, instruction.b)
					local value = valueOf(env, instruction.c)
					if table.k == "table" then
						table.items[#table.items + 1] = { key = key, value = value }
					else
						block.stmts[#block.stmts + 1] = Ir.assign({ Ir.index(table, key) }, { value })
					end
				elseif op == "TABLE" then
					define(block, pc, env, Ir.table({}))
				elseif op == "EXPAND" then
					local table = env[instruction.a]
					local tuple = tupleOf(env, instruction.c)
					if table and table.k == "table" and tuple then
						for _, value in ipairs(tuple.values) do
							table.items[#table.items + 1] = { value = value }
						end
					end
				elseif op == "ARGS" then
					local values = {}
					for _, reg in ipairs(instruction.b or {}) do
						values[#values + 1] = valueOf(env, reg)
					end
					local tail = nil
					if instruction.c ~= 0 and instruction.c ~= nil then
						local tuple = tupleOf(env, instruction.c)
						if tuple then
							for _, value in ipairs(tuple.values) do values[#values + 1] = value end
							tail = tuple.tail
						else
							tail = valueOf(env, instruction.c)
						end
					end
					env[instruction.a] = { k = "tuple", values = values, tail = tail }
				elseif op == "TAKE" then
					local base = env[instruction.b]
					if base and base.k == "tuple" then
						local values = base.values
						local index = instruction.c
						if type(index) == "number" and values[index] then
							define(block, pc, env, values[index])
						else
							define(block, pc, env, Ir.raw("--[[ vm take $" .. tostring(index) .. " ]]"))
						end
					elseif base and base.k == "varargs" then
						define(block, pc, env, Ir.raw("select(" .. tostring(instruction.c) .. ", ...)"))
					else
						define(block, pc, env, Ir.index(valueOf(env, instruction.b),
							Ir.num(instruction.c)))
					end
				elseif op == "VARARG" then
					env[instruction.a] = { k = "varargs" }
				elseif op == "CALL" or op == "CALL0" or op == "CALL1" or op == "CALL2"
					or op == "CALL3" then
					local callee = valueOf(env, instruction.b)
					local expression = buildCall(env, callee, instruction.c, instruction.d)
					if instruction.d == 0 then
						block.stmts[#block.stmts + 1] = Ir.callStmt(expression)
					else
						define(block, pc, env, expression)
					end
				elseif op == "TAILCALL" then
					local callee = valueOf(env, instruction.a)
					block.tailReturn = {
						t = "ret",
						values = { buildCall(env, callee, instruction.b, -1) },
					}
				elseif op:match("^TAILCALL%d$") then
					local callee = valueOf(env, instruction.a)
					block.tailReturn = {
						t = "ret",
						values = { buildCall(env, callee, instruction.b, -1) },
					}
				elseif op == "CLOSURE" then
					local child = (proto.children or {})[instruction.b]
					if child then
						local childUpvalues = {}
						for index, capture in ipairs(child.captures or {}) do
							if capture[1] == 0 then
								materialise(env, capture[2])
								childUpvalues[index] = valueOf(env, capture[2])
							else
								childUpvalues[index] = upvalueExpressions[capture[2]]
									or Ir.var("up" .. tostring(capture[2]))
							end
						end
						local lifted = liftPrototype(child, childUpvalues, context, false)
						define(block, pc, env, lifted.functionExpression, true)
					end
				elseif op == "JMP" or op == "JFALSE" or op == "JTRUE" then
					-- handled as the terminator below
				elseif op == "RETURN0" then
					block.terminated = { t = "ret", values = {} }
				elseif op == "RETURN1" then
					block.terminated = { t = "ret", values = { valueOf(env, instruction.a) } }
				elseif op == "RETURN2" then
					block.terminated = { t = "ret", values = {
						valueOf(env, instruction.a), valueOf(env, instruction.b) } }
				elseif op == "RETURN3" then
					block.terminated = { t = "ret", values = {
						valueOf(env, instruction.a), valueOf(env, instruction.b),
						valueOf(env, instruction.c) } }
				elseif op == "RETURN" then
					local tuple = tupleOf(env, instruction.a)
					if tuple then
						local values = {}
						for _, value in ipairs(tuple.values) do values[#values + 1] = value end
						if tuple.tail then
							values[#values + 1] = Ir.raw("unpack("
								.. Ir.renderExpression(tuple.tail) .. ")")
						end
						block.terminated = { t = "ret", values = values }
					else
						block.terminated = { t = "ret", values = {
							Ir.raw("unpack(" .. Ir.renderExpression(valueOf(env, instruction.a)) .. ")"),
						} }
					end
				elseif binaryOperators[op] then
					define(block, pc, env, Ir.bin(binaryOperators[op],
						valueOf(env, instruction.b), valueOf(env, instruction.c)))
				elseif unaryOperators[op] then
					define(block, pc, env, Ir.un(unaryOperators[op],
						valueOf(env, instruction.b)))
				elseif op == "FORPREP" then
					-- The VM only coerces the three control values to numbers.
					block.stmts[#block.stmts + 1] = Ir.comment(
						"for-loop control: " .. registerName(instruction.a) .. ", "
						.. registerName(instruction.b) .. ", "
						.. registerName(instruction.c))
				elseif op == "FORCHECK" then
					local step = valueOf(env, instruction.d or instruction.c)
					local from = valueOf(env, instruction.b)
					local limit = valueOf(env, instruction.c)
					define(block, pc, env, Ir.bin("or",
						Ir.bin("and", Ir.bin(">", step, Ir.num(0)),
							Ir.bin("<=", from, limit)),
						Ir.bin(">=", from, limit)))
				end
			end
		end

		-- Terminator handling for the last instruction.
		local last = instructions[block.last]
		if block.terminated then
			block.term = block.terminated
		elseif block.tailReturn then
			block.term = block.tailReturn
		elseif last and last.op == "JFALSE" then
			block.term = {
				t = "cond",
				cond = Ir.negate(valueOf(env, last.a)),
				trueTarget = nextBlockId(block.last),
				falseTarget = last.b,
			}
		elseif last and last.op == "JTRUE" then
			block.term = {
				t = "cond",
				cond = valueOf(env, last.a),
				trueTarget = last.b,
				falseTarget = nextBlockId(block.last),
			}
		elseif last and last.op == "JMP" then
			block.term = { t = "jmp", target = last.a }
		elseif last and terminals[last.op] then
			block.term = { t = "stop" }
		elseif block.id == (starts[#starts - 1] or 1) then
			block.term = { t = "stop" }
		else
			block.term = { t = "jmp", target = nextBlockId(block.last) }
		end

		-- Any tuple or table left in a register that is read later needs a name.
		for reg, value in pairs(env) do
			if reg ~= "__block" and value and (value.k == "tuple" or value.k == "varargs") then
				if liveOut[block.id] and liveOut[block.id][reg] then
					block.stmts[#block.stmts + 1] = Ir.assign({ Ir.var(registerName(reg)) },
						{ value.k == "tuple" and tupleStatement(value, env) or Ir.raw("{ ... }") })
				end
			end
		end
	end

	-- Structure.
	local structured = Control.structure(blocks, blocks[1] and blocks[1].id or 1)

	-- Assemble the function body.
	local body = Ir.block()
	local params = {}
	local paramRegisters = {}
	for _, parameter in ipairs(proto.params or {}) do
		local reg = parameter[1]
		paramRegisters[reg] = true
		params[#params + 1] = registerName(reg)
	end
	local declarations = {}
	for _, reg in ipairs(usedRegisters) do
		if not paramRegisters[reg] then declarations[#declarations + 1] = registerNames[reg] end
	end
	if #declarations > 0 and #declarations <= MAX_REGISTER_DECLARATIONS then
		body.statements[#body.statements + 1] = Ir.locals(declarations, {})
	end
	-- Cell parameters hold their value in a one-slot table.
	for _, parameter in ipairs(proto.params or {}) do
		if parameter[2] then
			local name = registerName(parameter[1])
			body.statements[#body.statements + 1] = Ir.assign({ Ir.var(name) },
				{ Ir.table({ { value = Ir.var(name) } }) })
		end
	end
	for _, statement in ipairs(structured.code.statements) do
		body.statements[#body.statements + 1] = statement
	end

	local result = {
		body = body,
		params = params,
		vararg = proto.vararg == true,
		fallback = structured.fallback,
		registers = #declarations,
	}

	if isRoot then
		result.functionExpression = nil
	else
		result.functionExpression = Ir.func(params, body, proto.vararg == true)
	end
	return result
end

liftFunction = liftPrototype

function Lift.lift(protos, opcodes, slots, options)
	options = options or {}
	local root = protos and protos[1]
	if not root then
		return { ok = false, reason = "no root prototype" }
	end
	local context = { opcodes = opcodes, slots = slots, protos = protos }
	local ok, result = pcall(liftPrototype, root, {}, context, true)
	if not ok then
		return { ok = false, reason = tostring(result) }
	end
	return {
		ok = true,
		body = result.body,
		vararg = result.vararg,
		fallback = result.fallback,
		registers = result.registers,
	}
end

--------------------------------------------------------------------------
-- Disassembly
--------------------------------------------------------------------------

function Lift.disassemble(protos, opcodes, slots, options)
	local lines = {}
	local function describeOperand(value)
		if type(value) == "table" then
			local parts = {}
			for _, entry in ipairs(value) do parts[#parts + 1] = tostring(entry) end
			return "{" .. table.concat(parts, ",") .. "}"
		end
		return tostring(value)
	end

	local function walk(proto, indent, label)
		lines[#lines + 1] = string.format("%sproto %s (%d instructions, %d constants, maxRegister %s)",
			indent, label, #(proto.code or {}), #(proto.constants or {}),
			tostring(proto.maxRegister))
		for pc, instruction in ipairs(proto.code or {}) do
			local name = opcodes[instruction[1]] or ("?" .. tostring(instruction[1]))
			local parts = {}
			for _, key in ipairs({ "a", "b", "c", "d" }) do
				local value = instruction[slots[key]]
				if value ~= nil then parts[#parts + 1] = describeOperand(value) end
			end
			lines[#lines + 1] = string.format("%s  %4d  %-9s %s", indent, pc, name,
				table.concat(parts, ", "))
		end
		for index, child in ipairs(proto.children or {}) do
			walk(child, indent .. "  ", label .. "." .. tostring(index))
		end
	end
	walk(protos[1], "", "1")
	return table.concat(lines, "\n") .. "\n"
end

return Lift
