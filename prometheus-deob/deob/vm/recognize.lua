-- recognize.lua
--
-- Recovers the register VM's instruction set from a generated interpreter.
--
-- Prometheus randomises two things per build: the numeric opcode IDs and the
-- permutation of operand slots 2..5. Everything else in the interpreter is
-- produced from fixed templates. So the tool:
--
--   1. finds the dispatch table (many `if <opcode> == <number> then ... end`
--      leaves testing the same variable),
--   2. matches every leaf body against the canonical handler bodies with
--      alpha-equivalence (only identifiers differ, and the VM's own names are
--      mangled or rewritten into Cff registers),
--   3. reads the operand slots from `a, b, c, d = I[..], I[..], I[..], I[..]`.
--
-- The result is a complete opcode -> semantics map for that sample, whatever
-- preset, seed or layout produced it.

local Recognize = {}

-- Any numeric literal in a template that must match *some* number rather than an
-- exact value. Used for the per-emission prototype field keys and the counted
-- value-list key.
local WILDCARD_NUMBER = -987654321

local templatesSource = {
	LOAD = "R[a] = K[b]",
	NIL = "R[a] = nil",
	MOVE = "R[a] = R[b]",
	CLEAR = "R[a] = nil",
	CELL = "x = R[b]\nR[a] = { x }",
	GETCELL = "R[a] = R[b][1]",
	SETCELL = "R[a][1] = R[b]",
	GETUP = "R[a] = U[b][1]",
	SETUP = "U[a][1] = R[b]",
	GLOBAL = "R[a] = Env[K[b]]",
	SETGLOBAL = "Env[K[a]] = R[b]",
	GETTABLE = "R[a] = R[b][R[c]]",
	SETTABLE = "R[a][R[b]] = R[c]",
	TABLE = "R[a] = {}",
	EXPAND = [==[
x = R[c]
for y = 1, x[-987654321] do
	R[a][b + y - 1] = x[y]
end
]==],
	ARGS = [==[
x = { [-987654321] = 0 }
for _, y in nativeIpairs(b) do
	x[-987654321] = x[-987654321] + 1
	x[x[-987654321]] = R[y]
end
if c ~= 0 then
	y = R[c]
	for d = 1, y[-987654321] do
		x[-987654321] = x[-987654321] + 1
		x[x[-987654321]] = y[d]
	end
end
R[a] = x
]==],
	TAKE = "R[a] = R[b][c]",
	VARARG = "R[a] = V",
	RETURN = [==[
x = R[a]
return nativeUnpack(x, 1, x[-987654321])
]==],
	CLOSURE = [==[
x = P[-987654321][b]
y = {}
for d = 1, #x[-987654321] do
	local capture = x[-987654321][d]
	if capture[1] == 0 then
		y[d] = R[capture[2]]
	else
		y[d] = U[capture[2]]
	end
end
R[a] = make(x, y, Env)
]==],
	JMP = "pc = a",
	JFALSE = [==[
x = R[a]
R[a] = nil
if not x then pc = b end
]==],
	JTRUE = [==[
x = R[a]
R[a] = nil
if x then pc = b end
]==],
	ADD = "R[a] = R[b] + R[c]",
	SUB = "R[a] = R[b] - R[c]",
	MUL = "R[a] = R[b] * R[c]",
	DIV = "R[a] = R[b] / R[c]",
	MOD = "R[a] = R[b] % R[c]",
	POW = "R[a] = R[b] ^ R[c]",
	CONCAT = "R[a] = R[b] .. R[c]",
	LT = "R[a] = R[b] < R[c]",
	LE = "R[a] = R[b] <= R[c]",
	GT = "R[a] = R[b] > R[c]",
	GE = "R[a] = R[b] >= R[c]",
	EQ = "R[a] = R[b] == R[c]",
	NE = "R[a] = R[b] ~= R[c]",
	NOT = "R[a] = not R[b]",
	NEG = "R[a] = -R[b]",
	LEN = "R[a] = #R[b]",
	FORPREP = [==[
x = nativeTonumber(R[a])
if x == nil then nativeError("for", 0) end
R[a] = x
x = nativeTonumber(R[b])
if x == nil then nativeError("for", 0) end
R[b] = x
x = nativeTonumber(R[c])
if x == nil then nativeError("for", 0) end
R[c] = x
]==],
	FORCHECK = [==[
if R[d] ~= R[d] then
	R[a] = false
elseif R[d] > 0 then
	R[a] = R[b] <= R[c]
else
	R[a] = R[b] >= R[c]
end
]==],
	CALL = [==[
x, y = R[b], R[c]
if nativeGetfenv and x == nativeGetfenv and (y[-987654321] == 0 or y[1] == nil or y[1] == 1) then
	if d == -1 then
		R[a] = { [-987654321] = 1, Env }
	elseif d == 1 then
		R[a] = Env
	end
elseif d == -1 then
	R[a] = pack(x(nativeUnpack(y, 1, y[-987654321])))
elseif d == 1 then
	R[a] = x(nativeUnpack(y, 1, y[-987654321]))
else
	x(nativeUnpack(y, 1, y[-987654321]))
end
]==],
	TAILCALL = [==[
x, y = R[a], R[b]
if nativeGetfenv and x == nativeGetfenv and (y[-987654321] == 0 or y[1] == nil or y[1] == 1) then
	return Env
end
return x(nativeUnpack(y, 1, y[-987654321]))
]==],
	CLEARS = [==[
for x = 1, #a do
	R[a[x]] = nil
end
]==],
	RETURN0 = "return",
	RETURN1 = "return R[a]",
	RETURN2 = "return R[a], R[b]",
	RETURN3 = "return R[a], R[b], R[c]",
}

local function callTemplate(arity, tail)
	local args = {}
	for i = 1, arity do
		args[i] = (tail and "R[b[" or "R[c[") .. i .. "]]"
	end
	local invocation = "x(" .. table.concat(args, ", ") .. ")"
	local intercept
	if arity == 0 then
		intercept = "nativeGetfenv and x == nativeGetfenv"
	else
		local first = tail and "R[b[1]]" or "R[c[1]]"
		intercept = "nativeGetfenv and x == nativeGetfenv and (" .. first .. " == nil or "
			.. first .. " == 1)"
	end
	if tail then
		return "x = R[a]\nif " .. intercept .. " then\n\treturn Env\nend\nreturn " .. invocation
	end
	return "x = R[b]\nif " .. intercept .. " then\n"
		.. "\tif d == -1 then\n\t\tR[a] = { [-987654321] = 1, Env }\n"
		.. "\telseif d == 1 then\n\t\tR[a] = Env\n\tend\n"
		.. "elseif d == -1 then\n\tR[a] = pack(" .. invocation .. ")\n"
		.. "elseif d == 1 then\n\tR[a] = " .. invocation .. "\n"
		.. "else\n\t" .. invocation .. "\nend"
end

for arity = 0, 3 do
	templatesSource["CALL" .. arity] = callTemplate(arity, false)
	templatesSource["TAILCALL" .. arity] = callTemplate(arity, true)
end

--------------------------------------------------------------------------
-- Template compilation
--------------------------------------------------------------------------

local compiledTemplates = nil

local function compileTemplates(Bootstrap)
	if compiledTemplates then return compiledTemplates end
	local Astutil = require("deob.astutil")
	local out = {}
	for name, body in pairs(templatesSource) do
		local source = "local function __template(...)\n" .. body .. "\nend\n"
		local ok, ast = pcall(Bootstrap.parse, source, "template:" .. name)
		if ok and ast then
			local statement = ast.body.statements[1]
			if statement and statement.kind == "LocalFunctionDeclaration" then
				out[name] = {
					name = name,
					statements = statement.body.statements,
				}
			end
		end
	end
	compiledTemplates = out
	return out
end

--------------------------------------------------------------------------
-- Structural matching
--------------------------------------------------------------------------

local function newState()
	return { forward = {}, backward = {} }
end

local function bindName(state, sampleName, templateName)
	local existing = state.forward[sampleName]
	if existing ~= nil then return existing == templateName end
	local reverse = state.backward[templateName]
	if reverse ~= nil then return reverse == sampleName end
	state.forward[sampleName] = templateName
	state.backward[templateName] = sampleName
	return true
end

local unifyExpression

local function unifyList(sampleList, templateList, state)
	if #sampleList ~= #templateList then return false end
	for index = 1, #templateList do
		if not unifyExpression(sampleList[index], templateList[index], state) then
			return false
		end
	end
	return true
end

local binaryKinds = {
	AddExpression = true, SubExpression = true, MulExpression = true, DivExpression = true,
	ModExpression = true, PowExpression = true, StrCatExpression = true,
	AndExpression = true, OrExpression = true,
	LessThanExpression = true, GreaterThanExpression = true,
	LessThanOrEqualsExpression = true, GreaterThanOrEqualsExpression = true,
	EqualsExpression = true, NotEqualsExpression = true,
}

local unaryKinds = {
	NotExpression = true, NegateExpression = true, LenExpression = true,
}

unifyExpression = function(sample, template, state)
	if type(sample) ~= "table" or type(template) ~= "table" then return false end
	local templateKind = template.kind

	-- String literals may have been encrypted into a decoder call that the
	-- string pass could not resolve; accept anything in their place.
	if templateKind == "StringExpression" then return true end
	if templateKind == "NumberExpression" then
		if sample.kind ~= "NumberExpression" then return false end
		if template.value == WILDCARD_NUMBER then
			return type(sample.value) == "number"
		end
		return sample.value == template.value
	end
	if templateKind == "BooleanExpression" then
		return sample.kind == "BooleanExpression" and sample.value == template.value
	end
	if templateKind == "NilExpression" then
		return sample.kind == "NilExpression"
	end
	if templateKind == "VarargExpression" then
		return sample.kind == "VarargExpression"
	end
	if templateKind == "VariableExpression" then
		if sample.kind ~= "VariableExpression" then return false end
		local sampleName = sample.symbol and sample.symbol.name or sample.name
		if type(sampleName) ~= "string" then return false end
		return bindName(state, sampleName, template.symbol.name)
	end
	if templateKind == "GlobalVariableExpression" then
		return sample.kind == "GlobalVariableExpression" and sample.name == template.name
	end
	if binaryKinds[templateKind] then
		if sample.kind ~= templateKind then return false end
		return unifyExpression(sample.lhs, template.lhs, state)
			and unifyExpression(sample.rhs, template.rhs, state)
	end
	if unaryKinds[templateKind] then
		if sample.kind ~= templateKind then return false end
		return unifyExpression(sample.rhs, template.rhs, state)
	end
	if templateKind == "IndexExpression" then
		if sample.kind ~= "IndexExpression" then return false end
		return unifyExpression(sample.base, template.base, state)
			and unifyExpression(sample.index, template.index, state)
	end
	if templateKind == "FunctionCallExpression" then
		if sample.kind ~= "FunctionCallExpression" then return false end
		return unifyExpression(sample.base, template.base, state)
			and unifyList(sample.args, template.args, state)
	end
	if templateKind == "PassSelfFunctionCallExpression" then
		if sample.kind ~= "PassSelfFunctionCallExpression" then return false end
		return sample.passSelfFunctionName == template.passSelfFunctionName
			and unifyExpression(sample.base, template.base, state)
			and unifyList(sample.args, template.args, state)
	end
	if templateKind == "TableConstructorExpression" then
		if sample.kind ~= "TableConstructorExpression" then return false end
		return unifyList(sample.entries, template.entries, state)
	end
	if templateKind == "TableEntry" then
		if sample.kind ~= "TableEntry" then return false end
		return unifyExpression(sample.value, template.value, state)
	end
	if templateKind == "KeyedTableEntry" then
		if sample.kind ~= "KeyedTableEntry" then return false end
		return unifyExpression(sample.key, template.key, state)
			and unifyExpression(sample.value, template.value, state)
	end
	-- Unknown template expression: require a matching kind so nothing slips by.
	return sample.kind == templateKind
end

local unifyStatement

local function unifyBlock(sample, template, state)
	if type(sample) ~= "table" or type(template) ~= "table" then return false end
	local sampleStatements = sample.statements or {}
	if #sampleStatements ~= #template.statements then return false end
	for index = 1, #template.statements do
		if not unifyStatement(sampleStatements[index], template.statements[index], state) then
			return false
		end
	end
	return true
end

unifyStatement = function(sample, template, state)
	if type(sample) ~= "table" or type(template) ~= "table" then return false end
	local templateKind = template.kind
	if sample.kind ~= templateKind then return false end

	if templateKind == "AssignmentStatement" then
		return unifyList(sample.lhs, template.lhs, state)
			and unifyList(sample.rhs, template.rhs, state)
	elseif templateKind == "LocalVariableDeclaration" then
		if #sample.symbols ~= #template.symbols then return false end
		if #sample.expressions ~= #template.expressions then return false end
		for index = 1, #template.symbols do
			local sampleName = sample.symbols[index].name
			local templateName = template.symbols[index].name
			if not bindName(state, sampleName, templateName) then return false end
		end
		return unifyList(sample.expressions, template.expressions, state)
	elseif templateKind == "IfStatement" then
		if not unifyExpression(sample.condition, template.condition, state) then return false end
		if not unifyBlock(sample.body, template.body, state) then return false end
		if #(sample.elseifs or {}) ~= #(template.elseifs or {}) then return false end
		for index, branch in ipairs(template.elseifs or {}) do
			local sampleBranch = sample.elseifs[index]
			if not unifyExpression(sampleBranch.condition, branch.condition, state) then
				return false
			end
			if not unifyBlock(sampleBranch.body, branch.body, state) then return false end
		end
		if (sample.elsebody == nil) ~= (template.elsebody == nil) then return false end
		if template.elsebody then
			return unifyBlock(sample.elsebody, template.elsebody, state)
		end
		return true
	elseif templateKind == "WhileStatement" then
		return unifyExpression(sample.condition, template.condition, state)
			and unifyBlock(sample.body, template.body, state)
	elseif templateKind == "RepeatStatement" then
		return unifyExpression(sample.condition, template.condition, state)
			and unifyBlock(sample.body, template.body, state)
	elseif templateKind == "DoStatement" then
		return unifyBlock(sample.body, template.body, state)
	elseif templateKind == "ReturnStatement" then
		return unifyList(sample.args, template.args, state)
	elseif templateKind == "BreakStatement" or templateKind == "ContinueStatement"
		or templateKind == "NopStatement" then
		return true
	elseif templateKind == "FunctionCallStatement" then
		return unifyExpression(sample.base, template.base, state)
			and unifyList(sample.args, template.args, state)
	elseif templateKind == "PassSelfFunctionCallStatement" then
		return sample.passSelfFunctionName == template.passSelfFunctionName
			and unifyExpression(sample.base, template.base, state)
			and unifyList(sample.args, template.args, state)
	elseif templateKind == "ForStatement" then
		if not bindName(state, sample.symbol.name, template.symbol.name) then return false end
		return unifyExpression(sample.initialValue, template.initialValue, state)
			and unifyExpression(sample.finalValue, template.finalValue, state)
			and unifyList(sample.expressions or {}, template.expressions or {}, state)
			and unifyBlock(sample.body, template.body, state)
	elseif templateKind == "ForInStatement" then
		if #sample.symbols ~= #template.symbols then return false end
		for index = 1, #template.symbols do
			if not bindName(state, sample.symbols[index].name, template.symbols[index].name) then
				return false
			end
		end
		return unifyList(sample.expressions, template.expressions, state)
			and unifyBlock(sample.body, template.body, state)
	elseif templateKind == "LocalFunctionDeclaration" then
		return bindName(state, sample.symbol.name, template.symbol.name)
			and unifyBlock(sample.body, template.body, state)
	end
	return true
end

--------------------------------------------------------------------------
-- Candidate extraction
--------------------------------------------------------------------------

local function isVariableReference(node)
	return type(node) == "table"
		and (node.kind == "VariableExpression" or node.kind == "AssignmentVariable")
end

local function isNumberLiteral(node)
	return type(node) == "table" and node.kind == "NumberExpression"
		and type(node.value) == "number"
end

local function variableKey(node)
	if node.symbol then return node.symbol end
	return node.name
end

-- Drop statements that only assign a numeric constant: those are the control
-- flow flattener's position updates, present when the interpreter was flattened.
local function stripPositionUpdates(block)
	local kept = {}
	for _, statement in ipairs(block.statements or {}) do
		local positional = false
		if statement.kind == "AssignmentStatement" and #statement.rhs == 1
			and #statement.lhs == 1 and statement.lhs[1].kind == "AssignmentVariable"
			and isNumberLiteral(statement.rhs[1]) then
			positional = true
		end
		if not positional then kept[#kept + 1] = statement end
	end
	local copy = { kind = "Block", statements = kept }
	return copy
end

local function collectLeaves(ast, Astutil)
	local groups = {}
	local function add(key, number, body)
		local group = groups[key]
		if not group then
			group = { key = key, leaves = {} }
			groups[key] = group
		end
		if group.leaves[number] == nil then
			group.leaves[number] = body
		end
	end

	Astutil.walk(ast, function(node)
		if node.kind ~= "IfStatement" then return nil end
		if #(node.elseifs or {}) > 0 then return nil end
		local condition = node.condition
		if condition.kind ~= "EqualsExpression" then return nil end
		local variable, number
		if isVariableReference(condition.lhs) and isNumberLiteral(condition.rhs) then
			variable, number = condition.lhs, condition.rhs.value
		elseif isVariableReference(condition.rhs) and isNumberLiteral(condition.lhs) then
			variable, number = condition.rhs, condition.lhs.value
		end
		if not variable then return nil end
		add(variableKey(variable), number, node.body)
		return nil
	end)

	local best, bestCount = nil, 0
	for _, group in pairs(groups) do
		local count = 0
		for _ in pairs(group.leaves) do count = count + 1 end
		if count > bestCount then best, bestCount = group, count end
	end
	return best, bestCount
end

--------------------------------------------------------------------------
-- Operand slots
--------------------------------------------------------------------------

local function findOperandSlots(ast, Astutil)
	local best = nil
	Astutil.walk(ast, function(node)
		if node.kind ~= "AssignmentStatement" then return nil end
		if #node.lhs < 4 then return nil end
		-- Collect (target, base, index) triples whose right-hand side is T[<n>].
		local triples = {}
		for index, rhs in ipairs(node.rhs) do
			if rhs.kind == "IndexExpression" and isVariableReference(rhs.base)
				and isNumberLiteral(rhs.index) and node.lhs[index] then
				triples[#triples + 1] = {
					target = node.lhs[index],
					base = rhs.base,
					slot = rhs.index.value,
				}
			end
		end
		if #triples < 4 then return nil end
		-- Require four consecutive triples on the same base with distinct slots.
		for start = 1, #triples - 3 do
			local candidate = { triples[start], triples[start + 1], triples[start + 2], triples[start + 3] }
			local baseKey = variableKey(candidate[1].base)
			local ok = true
			local seen = {}
			for _, triple in ipairs(candidate) do
				if variableKey(triple.base) ~= baseKey then ok = false break end
				if seen[triple.slot] then ok = false break end
				seen[triple.slot] = true
				if triple.slot < 2 or triple.slot > 5 then ok = false break end
			end
			if ok and not best then
				best = {
					a = candidate[1].slot,
					b = candidate[2].slot,
					c = candidate[3].slot,
					d = candidate[4].slot,
				}
			end
		end
		return nil
	end)
	return best
end

--------------------------------------------------------------------------
-- Entry point
--------------------------------------------------------------------------

function Recognize.run(api, Astutil, ast, Bootstrap, options)
	options = options or {}
	local templates = compileTemplates(Bootstrap)
	local group, count = collectLeaves(ast, Astutil)
	local result = {
		ok = false,
		reason = nil,
		opcodes = {},
		slots = nil,
		leaves = count or 0,
		matched = 0,
		unmatched = {},
	}

	if not group or count < 8 then
		result.reason = "no VM dispatch found (each build needs at least 8 opcode leaves)"
		return result
	end

	for number, body in pairs(group.leaves) do
		local normalized = stripPositionUpdates(body)
		local matchedName = nil
		for name, template in pairs(templates) do
			local state = newState()
			if unifyBlock(normalized, { statements = template.statements }, state) then
				matchedName = name
				break
			end
		end
		if matchedName then
			result.opcodes[number] = matchedName
			result.matched = result.matched + 1
		else
			result.unmatched[#result.unmatched + 1] = number
		end
	end

	table.sort(result.unmatched)

	result.slots = findOperandSlots(ast, Astutil)
	if not result.slots then
		result.reason = "opcode dispatch found but the operand fetch statement was not"
		result.slots = { a = 2, b = 3, c = 4, d = 5 }
		result.slotsGuessed = true
	end

	result.ok = result.matched >= 8
	if not result.ok and not result.reason then
		result.reason = "no handler body matched the known instruction templates"
	end
	return result
end

Recognize.WILDCARD_NUMBER = WILDCARD_NUMBER

return Recognize
