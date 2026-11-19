-- sandbox.lua
--
-- Executes a (rewritten) Prometheus chunk inside a restricted environment and
-- captures the runtime values of its locals.
--
-- This is the key trick of the whole tool: instead of re-implementing every
-- decoder Prometheus can generate, the deobfuscator runs the chunk's *startup*
-- code in a sandbox (no io, no os, no load, no debug, stubbed globals) and
-- keeps whatever values the locals hold. String tables, decrypted strings,
-- reconstructed VM prototypes and the interpreter closure all become real Lua
-- values that later passes can inspect directly.
--
-- Instrumentation is lexical: a `__deob_capture__(id, "name", value, ...)` call
-- is appended after every statement of every block (before `return`, which must
-- stay last), where `id` identifies the block. A variable is resolved to a
-- captured value through its binding symbol, which the parser already attached
-- to every reference.

local Sandbox = {}

local DEFAULT_STEPS = 20000000
local DEFAULT_SECONDS = 12

--------------------------------------------------------------------------
-- Restricted environment
--------------------------------------------------------------------------

local stubMetatables = setmetatable({}, { __mode = "k" })

-- A permissive placeholder for anything the chunk expects from its host
-- (game, workspace, Instance, task, ...). It is callable, indexable and
-- coercible, but does nothing.
local function makeStub(label)
	local stub = {}
	stubMetatables[stub] = label
	local metatable = {
		__tostring = function() return label end,
		__concat = function() return "" end,
		__index = function(_, key) return makeStub(label .. "." .. tostring(key)) end,
		__newindex = function() end,
		__call = function() return makeStub(label .. "()") end,
		__eq = function(a, b) return rawequal(a, b) end,
		__lt = function() return false end,
		__le = function() return false end,
		__add = function() return 0 end,
		__sub = function() return 0 end,
		__mul = function() return 0 end,
		__div = function() return 0 end,
		__mod = function() return 0 end,
		__pow = function() return 0 end,
		__unm = function() return 0 end,
		__len = function() return 0 end,
	}
	return setmetatable(stub, metatable)
end

function Sandbox.isStub(value)
	if type(value) ~= "table" then return false end
	return stubMetatables[value] ~= nil
end

local function noop() end

local function buildEnvironment(captureName, capture)
	local environment = {}
	local safe = {
		assert = assert, error = error, ipairs = ipairs, next = next, pairs = pairs,
		pcall = pcall, xpcall = xpcall, rawequal = rawequal, rawget = rawget,
		rawset = rawset, select = select, tonumber = tonumber, tostring = tostring,
		type = type, unpack = unpack or table.unpack,
		setmetatable = setmetatable, getmetatable = getmetatable,
		collectgarbage = function() return 0 end,
		newproxy = newproxy,
		gcinfo = function() return 0 end,
		getfenv = getfenv, setfenv = setfenv,
		math = math, string = string, table = table, coroutine = coroutine,
		bit32 = bit32,
	}
	for name, value in pairs(safe) do environment[name] = value end
	environment._G = environment
	environment.print = noop
	environment.warn = noop
	environment.writefile = noop
	environment["_VERSION"] = _VERSION
	environment.os = {
		time = function() return 0 end,
		clock = function() return 0 end,
		date = function() return "" end,
		difftime = function() return 0 end,
		getenv = function() return nil end,
	}
	environment.string = setmetatable({}, { __index = string })
	environment.string.dump = function() return "" end
	environment.loadstring = nil
	environment.load = nil
	environment.dofile = nil
	environment.loadfile = nil
	environment.require = function(name) return makeStub("require:" .. tostring(name)) end
	environment.debug = nil
	environment[captureName] = capture
	setmetatable(environment, {
		__index = function(_, key) return makeStub(tostring(key)) end,
	})
	return environment
end

--------------------------------------------------------------------------
-- Instrumentation
--------------------------------------------------------------------------

local function blockInstrumenter(api, Astutil, captureName)
	local K = api.AstKind
	local Ast = api.Ast
	local blocks = {}
	local nextId = 0

	local function newCall(id, names)
		local args = { Ast.NumberExpression(id) }
		for _, entry in ipairs(names) do
			args[#args + 1] = Ast.StringExpression(entry.name)
			args[#args + 1] = Ast.VariableExpression(entry.symbol)
		end
		return Ast.FunctionCallStatement(Ast.GlobalVariableExpression(captureName), args)
	end

	local instrumentBlock, scanExpression

	-- Walk expressions looking for function literals, whose bodies are blocks
	-- of their own and need instrumentation too.
	function scanExpression(node, visible)
		Astutil.walk(node, function(child)
			if child.kind == K.FunctionLiteralExpression then
				local inner = {}
				for _, name in ipairs(visible) do inner[#inner + 1] = name end
				for _, arg in ipairs(child.args or {}) do
					if arg.kind ~= K.VarargExpression and arg.symbol then
						inner[#inner + 1] = { symbol = arg.symbol, name = arg.symbol.name or "?" }
					end
				end
				instrumentBlock(child.body, inner)
				return nil
			end
			return nil
		end)
	end

	local function scanStatement(statement, visible)
		local kind = statement.kind
		if kind == K.DoStatement or kind == K.WhileStatement or kind == K.RepeatStatement then
			if statement.condition then scanExpression(statement.condition, visible) end
			instrumentBlock(statement.body, visible)
		elseif kind == K.IfStatement then
			scanExpression(statement.condition, visible)
			instrumentBlock(statement.body, visible)
			for _, branch in ipairs(statement.elseifs or {}) do
				scanExpression(branch.condition, visible)
				instrumentBlock(branch.body, visible)
			end
			if statement.elsebody then instrumentBlock(statement.elsebody, visible) end
		elseif kind == K.ForStatement then
			scanExpression(statement.initialValue, visible)
			scanExpression(statement.finalValue, visible)
			scanExpression(statement.incrementBy, visible)
			local inner = {}
			for _, name in ipairs(visible) do inner[#inner + 1] = name end
			if statement.symbol then
				inner[#inner + 1] = { symbol = statement.symbol, name = statement.symbol.name or "?" }
			end
			instrumentBlock(statement.body, inner)
		elseif kind == K.ForInStatement then
			for _, expression in ipairs(statement.expressions or {}) do
				scanExpression(expression, visible)
			end
			local inner = {}
			for _, name in ipairs(visible) do inner[#inner + 1] = name end
			for _, symbol in ipairs(statement.symbols or {}) do
				inner[#inner + 1] = { symbol = symbol, name = symbol.name or "?" }
			end
			instrumentBlock(statement.body, inner)
		elseif kind == K.LocalFunctionDeclaration then
			local inner = {}
			for _, name in ipairs(visible) do inner[#inner + 1] = name end
			for _, arg in ipairs(statement.args or {}) do
				if arg.kind ~= K.VarargExpression and arg.symbol then
					inner[#inner + 1] = { symbol = arg.symbol, name = arg.symbol.name or "?" }
				end
			end
			instrumentBlock(statement.body, inner)
		elseif kind == K.FunctionDeclaration then
			local inner = {}
			for _, name in ipairs(visible) do inner[#inner + 1] = name end
			for _, arg in ipairs(statement.args or {}) do
				if arg.kind ~= K.VarargExpression and arg.symbol then
					inner[#inner + 1] = { symbol = arg.symbol, name = arg.symbol.name or "?" }
				end
			end
			instrumentBlock(statement.body, inner)
		else
			-- Any other statement may still carry a function literal inside an
			-- expression (assignments, calls, returns, ...).
			for _, field in ipairs({"lhs", "rhs", "args", "base", "expressions"}) do
				local value = statement[field]
				if type(value) == "table" then
					if value.kind then
						scanExpression(value, visible)
					else
						for _, item in ipairs(value) do
							if type(item) == "table" then scanExpression(item, visible) end
						end
					end
				end
			end
			if statement.expression then scanExpression(statement.expression, visible) end
		end
	end

	function instrumentBlock(block, inherited)
		if type(block) ~= "table" or block.kind ~= K.Block then return end
		nextId = nextId + 1
		local id = nextId
		local record = {}
		blocks[id] = record

		local visible = {}
		local index = {}
		local function push(entry, name)
			if not entry.symbol or index[name] then return end
			index[name] = true
			visible[#visible + 1] = { symbol = entry.symbol, name = name }
		end
		for _, entry in ipairs(inherited or {}) do push(entry, entry.name) end

		local out = {}
		for _, statement in ipairs(block.statements) do
			scanStatement(statement, visible)
			out[#out + 1] = statement
			if statement.kind == K.LocalVariableDeclaration then
				for _, symbol in ipairs(statement.symbols or {}) do
					push({ symbol = symbol }, symbol.name or "?")
				end
			elseif statement.kind == K.LocalFunctionDeclaration then
				push({ symbol = statement.symbol }, statement.symbol.name or "?")
			end
		end

		-- One capture per block, at its exit. That is enough to read what the
		-- block produced, and it keeps the interpreter's own loop cheap: a
		-- capture after every statement would run hundreds of times per VM
		-- instruction once the program starts.
		if #visible > 0 then
			for _, entry in ipairs(visible) do record[entry.name] = entry.symbol end
			local call = newCall(id, visible)
			local last = out[#out]
			if last and (last.kind == K.ReturnStatement or last.kind == K.BreakStatement) then
				table.insert(out, #out, call)
			else
				out[#out + 1] = call
			end
		end
		block.statements = out
	end

	return instrumentBlock, blocks
end

--------------------------------------------------------------------------
-- Execution
--------------------------------------------------------------------------

local function compile(source, environment)
	if type(loadstring) == "function" and type(setfenv) == "function" then
		local chunk, err = loadstring(source, "@prometheus-deob-sandbox")
		if not chunk then return nil, err end
		setfenv(chunk, environment)
		return chunk
	end
	if type(load) == "function" then
		return load(source, "@prometheus-deob-sandbox", "t", environment)
	end
	return nil, "no loadstring/load available"
end

-- Run `ast` in the sandbox and return the captured locals.
--   options.steps   instruction budget (default 60M)
--   options.seconds wall clock budget (default 20s)
--   options.onSource callback(source) to keep the instrumented chunk
function Sandbox.run(api, Astutil, ast, options)
	options = options or {}
	local captureName = "__deob_capture__"
	local instrumentBlock, blocks = blockInstrumenter(api, Astutil, captureName)

	local body = ast.body
	instrumentBlock(body, {})

	local source = api.unparse(ast, true)
	if options.onSource then options.onSource(source) end

	local captures = {}
	local captureCounts = {}

	-- Blocks inside the interpreter's dispatch run once per virtual instruction.
	-- The first few visits already carry the values worth keeping, so later ones
	-- cost a table lookup and nothing else.
	local MAX_CAPTURES_PER_BLOCK = 6

	local function capture(id, ...)
		local count = captureCounts[id] or 0
		if count >= MAX_CAPTURES_PER_BLOCK then return end
		captureCounts[id] = count + 1
		local bucket = captures[id]
		if not bucket then bucket = {}; captures[id] = bucket end
		local total = select("#", ...)
		local i = 1
		while i <= total do
			bucket[select(i, ...)] = select(i + 1, ...)
			i = i + 2
		end
	end

	local environment = buildEnvironment(captureName, capture)
	local chunk, err = compile(source, environment)
	if not chunk then
		return { ok = false, error = tostring(err), values = {}, captures = {}, blocks = blocks }
	end

	local budget = options.steps or DEFAULT_STEPS
	local seconds = options.seconds or DEFAULT_SECONDS
	local spent, deadline = 0, os.clock() + seconds
	local function hook()
		spent = spent + 100000
		if spent > budget or os.clock() > deadline then
			error("deob: execution budget exceeded", 0)
		end
	end

	local ok, failure
	if debug and debug.sethook then
		debug.sethook(hook, "", 100000)
		ok, failure = pcall(chunk)
		debug.sethook()
	else
		ok, failure = pcall(chunk)
	end

	-- Bind captured values to the binding symbols the parser created, so later
	-- stages never have to guess what a variable name refers to.
	local values = setmetatable({}, { __mode = "k" })
	local resolved = 0
	for id, record in pairs(blocks) do
		local bucket = captures[id]
		if bucket then
			for name, symbol in pairs(record) do
				local value = bucket[name]
				if value ~= nil then
					values[symbol] = value
					resolved = resolved + 1
				end
			end
		end
	end

	return {
		ok = ok,
		error = ok and nil or tostring(failure),
		values = values,
		captures = captures,
		blocks = blocks,
		steps = spent,
		resolved = resolved,
		source = source,
	}
end

return Sandbox
