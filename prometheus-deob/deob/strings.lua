-- strings.lua
--
-- Replaces every expression that can be resolved through the sandboxed run
-- with its literal value. This is what removes ConstantArray wrappers,
-- EncryptStrings proxies, split strings and index arithmetic, without knowing
-- which preset produced them: the decoder itself is executed.

local Strings = {}

local CANDIDATE_KINDS = {
	IndexExpression = true,
	StrCatExpression = true,
	FunctionCallExpression = true,
	PassSelfFunctionCallExpression = true,
	OrExpression = true,
	AndExpression = true,
}

function Strings.recover(api, Astutil, ast, evaluator, options)
	options = options or {}
	local K = api.AstKind
	local replaced = 0
	local attempts = 0
	local budget = options.budget or 60000000

	local function visit(node)
		if type(node) ~= "table" or not node.kind then return nil end
		if not CANDIDATE_KINDS[node.kind] then return nil end
		attempts = attempts + 1
		local ok, value, referenced = evaluator:evaluate(node)
		if not ok or not referenced then return nil end
		local kind = type(value)
		if kind ~= "string" and kind ~= "number" then return nil end
		-- Refuse to fold a call whose result is one of the sandbox placeholders.
		if evaluator.isStub and evaluator.isStub(value) then return nil end
		replaced = replaced + 1
		return Astutil.constantNode(value)
	end

	local run = function() return Astutil.walk(ast, visit) end
	local result = ast
	if debug and debug.sethook then
		local steps = 0
		local function hook()
			steps = steps + 100000
			if steps > budget then error("deob: string recovery budget exceeded", 0) end
		end
		debug.sethook(hook, "", 100000)
		local ok, walked = pcall(run)
		debug.sethook()
		if ok and walked then result = walked end
	else
		result = run()
	end

	return result, { replaced = replaced, attempts = attempts }
end

return Strings
