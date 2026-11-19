-- evaluate.lua
--
-- Evaluates AST expressions against the *real* values recovered by the
-- sandbox. Because those values are ordinary Lua objects (tables, closures,
-- proxies), a small evaluator is enough to resolve every decoder Prometheus
-- can generate: constant-array wrappers, EncryptStrings proxies, split-string
-- concatenations, index arithmetic and so on.
--
-- Calls into host stubs are refused, so the evaluator can never wander off into
-- a global the chunk expected from its environment.

local Evaluate = {}
Evaluate.__index = Evaluate

local binary = {
	AddExpression = function(a, b) return a + b end,
	SubExpression = function(a, b) return a - b end,
	MulExpression = function(a, b) return a * b end,
	DivExpression = function(a, b) return a / b end,
	ModExpression = function(a, b) return a % b end,
	PowExpression = function(a, b) return a ^ b end,
	StrCatExpression = function(a, b)
		if (type(a) == "string" or type(a) == "number") and (type(b) == "string" or type(b) == "number") then
			return a .. b
		end
		return nil
	end,
	LessThanExpression = function(a, b) return a < b end,
	GreaterThanExpression = function(a, b) return a > b end,
	LessThanOrEqualsExpression = function(a, b) return a <= b end,
	GreaterThanOrEqualsExpression = function(a, b) return a >= b end,
	EqualsExpression = function(a, b) return a == b end,
	NotEqualsExpression = function(a, b) return a ~= b end,
}

-- options.values       symbol -> runtime value (from the sandbox)
-- options.isStub       predicate marking sandbox placeholder values
-- options.maxDepth     recursion guard
function Evaluate.new(options)
	options = options or {}
	return setmetatable({
		values = options.values or {},
		isStub = options.isStub or function() return false end,
		maxDepth = options.maxDepth or 32,
	}, Evaluate)
end

function Evaluate:lookup(symbol)
	if not symbol then return false end
	local value = self.values[symbol]
	if value == nil then return false end
	return true, value
end

local function callable(value, evaluator)
	if type(value) ~= "function" then return false end
	if evaluator.isStub(value) then return false end
	return true
end

-- Returns ok, value, referencedCapturedValue
function Evaluate:evaluate(node, depth)
	depth = depth or 1
	if depth > self.maxDepth then return false end
	if type(node) ~= "table" then return false end
	local kind = node.kind

	if kind == "NumberExpression" or kind == "StringExpression" or kind == "BooleanExpression" then
		return true, node.value, false
	elseif kind == "NilExpression" then
		return true, nil, false
	elseif kind == "VariableExpression" then
		local ok, value = self:lookup(node.symbol)
		if ok then return true, value, true end
		return false
	elseif kind == "GlobalVariableExpression" then
		return false
	elseif kind == "IndexExpression" then
		local okBase, base, refBase = self:evaluate(node.base, depth + 1)
		if not okBase then return false end
		if self.isStub(base) then return false end
		local okKey, key, refKey = self:evaluate(node.index, depth + 1)
		if not okKey then return false end
		if self.isStub(key) then return false end
		if type(base) ~= "table" and type(base) ~= "string" then
			if type(base) ~= "userdata" then return false end
		end
		local ok, value = pcall(function() return base[key] end)
		if not ok then return false end
		return true, value, refBase or refKey
	elseif kind == "PassSelfFunctionCallExpression" then
		local okObject, object, refObject = self:evaluate(node.base, depth + 1)
		if not okObject or self.isStub(object) then return false end
		local method = object[node.passSelfFunctionName]
		if not callable(method, self) then return false end
		local args, referenced = { object }, refObject
		for _, argument in ipairs(node.args or {}) do
			local okArg, value, ref = self:evaluate(argument, depth + 1)
			if not okArg then return false end
			if self.isStub(value) then return false end
			args[#args + 1] = value
			referenced = referenced or ref
		end
		local ok, result = pcall(method, unpack(args))
		if not ok then return false end
		return true, result, referenced
	elseif kind == "FunctionCallExpression" then
		local okBase, base, refBase = self:evaluate(node.base, depth + 1)
		if not okBase then return false end
		if not callable(base, self) then return false end
		local args, referenced = {}, refBase
		for _, argument in ipairs(node.args or {}) do
			local okArg, value, ref = self:evaluate(argument, depth + 1)
			if not okArg then return false end
			if self.isStub(value) then return false end
			args[#args + 1] = value
			referenced = referenced or ref
		end
		local ok, result = pcall(base, unpack(args))
		if not ok then return false end
		return true, result, referenced
	elseif kind == "OrExpression" then
		local okLeft, left, refLeft = self:evaluate(node.lhs, depth + 1)
		if not okLeft then return false end
		if left then return true, left, refLeft end
		local okRight, right, refRight = self:evaluate(node.rhs, depth + 1)
		if not okRight then return false end
		return true, right, refLeft or refRight
	elseif kind == "AndExpression" then
		local okLeft, left, refLeft = self:evaluate(node.lhs, depth + 1)
		if not okLeft then return false end
		if not left then return true, left, refLeft end
		local okRight, right, refRight = self:evaluate(node.rhs, depth + 1)
		if not okRight then return false end
		return true, right, refLeft or refRight
	elseif kind == "NotExpression" then
		local ok, value = self:evaluate(node.rhs, depth + 1)
		if not ok then return false end
		return true, not value, false
	elseif kind == "NegateExpression" then
		local ok, value = self:evaluate(node.rhs, depth + 1)
		if not ok or type(value) ~= "number" then return false end
		return true, -value, false
	elseif kind == "LenExpression" then
		local ok, value = self:evaluate(node.rhs, depth + 1)
		if not ok then return false end
		if self.isStub(value) then return false end
		local okLen, length = pcall(function() return #value end)
		if not okLen then return false end
		return true, length, false
	elseif binary[kind] then
		local okLeft, left, refLeft = self:evaluate(node.lhs, depth + 1)
		if not okLeft then return false end
		local okRight, right, refRight = self:evaluate(node.rhs, depth + 1)
		if not okRight then return false end
		if self.isStub(left) or self.isStub(right) then return false end
		local ok, result = pcall(binary[kind], left, right)
		if not ok then return false end
		return true, result, refLeft or refRight
	end

	return false
end

-- Evaluate with an instruction budget so a pathological decoder cannot hang
-- the tool. The hook is installed on the host thread and removed afterwards.
function Evaluate:guarded(node, budget)
	if debug and debug.sethook then
		local steps = 0
		local limit = budget or 40000000
		local function hook()
			steps = steps + 100000
			if steps > limit then error("deob: evaluation budget exceeded", 0) end
		end
		debug.sethook(hook, "", 100000)
		local ok, value, referenced = self:evaluate(node)
		debug.sethook()
		return ok, value, referenced
	end
	return self:evaluate(node)
end

return Evaluate
