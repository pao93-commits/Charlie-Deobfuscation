-- cff.lua
--
-- Removes Prometheus's control flow flattening (`Cff`).
--
-- Cff replaces a function body with
--
--   local pos, r1, ... 
--   while pos do
--     if pos < 5.5 then <lowest block> else ... end
--   end
--
-- where every block ends with `pos = <block id>` and blocks are emitted in
-- ascending id order. Two things make recovery possible without executing:
--
--   * an in-order walk of the dispatch tree yields the blocks in ascending id
--     order,
--   * every dispatch threshold is the midpoint of two adjacent block ids, so
--     `id[i] + id[i+1]` is known for every pair. A single unknown offset
--     remains, and the ids referenced by `pos = <id>` pin it down.
--
-- Once ids are known the flattened form is an ordinary CFG, and control.lua
-- rebuilds the `if`/`while`/`break` structure.

local Ir = require("deob.ir")
local Astir = require("deob.astir")
local Control = require("deob.control")

local Cff = {}

--------------------------------------------------------------------------
-- Dispatch tree walking
--------------------------------------------------------------------------

local function isVariable(node)
	return type(node) == "table"
		and (node.kind == "VariableExpression" or node.kind == "AssignmentVariable")
end

local function isNumber(node)
	return type(node) == "table" and node.kind == "NumberExpression"
		and type(node.value) == "number"
end

local function sameVariable(a, b)
	if not isVariable(a) or not isVariable(b) then return false end
	if a.symbol and b.symbol then return a.symbol == b.symbol end
	return a.name == b.name
end

-- Returns bound, "lt" when the *body* is the lower half, "gt" when it is the
-- upper half, or nil when the condition is not a dispatch threshold.
local function parseThreshold(condition, posVariable)
	local op = condition.kind
	local lhs, rhs = condition.lhs, condition.rhs
	if sameVariable(lhs, posVariable) and isNumber(rhs) then
		if op == "LessThanExpression" then return rhs.value, "lt" end
		if op == "GreaterThanExpression" then return rhs.value, "gt" end
		if op == "LessThanOrEqualsExpression" then return rhs.value, "lt" end
		if op == "GreaterThanOrEqualsExpression" then return rhs.value, "gt" end
	end
	if sameVariable(rhs, posVariable) and isNumber(lhs) then
		if op == "GreaterThanExpression" then return lhs.value, "lt" end
		if op == "LessThanExpression" then return lhs.value, "gt" end
		if op == "GreaterThanOrEqualsExpression" then return lhs.value, "lt" end
		if op == "LessThanOrEqualsExpression" then return lhs.value, "gt" end
	end
	return nil
end

local function isDispatchBlock(block, posVariable)
	if type(block) ~= "table" or block.kind ~= "Block" then return false end
	if #block.statements ~= 1 then return false end
	local statement = block.statements[1]
	if statement.kind ~= "IfStatement" then return false end
	if #(statement.elseifs or {}) > 0 then return true end
	if statement.elsebody == nil then return false end
	return parseThreshold(statement.condition, posVariable) ~= nil
end

local function flattenDispatch(root, posVariable)
	local blocks, bounds = {}, {}

	local flattenNode

	local function flattenIf(node)
		local chain = #(node.elseifs or {}) > 0
		if chain then
			local parts, partBounds = { node.body }, {}
			local bound = parseThreshold(node.condition, posVariable)
			if not bound then return false end
			partBounds[#partBounds + 1] = bound
			for _, branch in ipairs(node.elseifs) do
				local branchBound = parseThreshold(branch.condition, posVariable)
				if not branchBound then return false end
				parts[#parts + 1] = branch.body
				partBounds[#partBounds + 1] = branchBound
			end
			if node.elsebody then parts[#parts + 1] = node.elsebody end
			for index = 1, #parts do
				local before = #blocks
				if not flattenNode(parts[index]) then return false end
				if #blocks ~= before + 1 then return false end
				if index < #parts then
					local value = partBounds[index]
					if not value then return false end
					bounds[#blocks] = value
				end
			end
			return true
		end

		local bound, direction = parseThreshold(node.condition, posVariable)
		if not bound then return false end
		local lower = direction == "lt" and node.body or node.elsebody
		local upper = direction == "lt" and node.elsebody or node.body
		if not lower or not upper then return false end
		if not flattenNode(lower) then return false end
		bounds[#blocks] = bound
		return flattenNode(upper)
	end

	flattenNode = function(node)
		if type(node) ~= "table" then return false end
		if node.kind == "IfStatement" then return flattenIf(node) end
		if node.kind ~= "Block" then return false end
		if isDispatchBlock(node, posVariable) then
			return flattenIf(node.statements[1])
		end
		blocks[#blocks + 1] = node
		return true
	end

	if type(root) ~= "table" or root.kind ~= "Block" then return nil end
	if #root.statements ~= 1 then return nil end
	local statement = root.statements[1]
	if statement.kind ~= "IfStatement" then return nil end
	if not flattenIf(statement) then return nil end
	if #blocks < 2 then return nil end
	for index = 1, #blocks - 1 do
		if bounds[index] == nil then return nil end
	end
	return blocks, bounds
end

--------------------------------------------------------------------------
-- Block id recovery
--------------------------------------------------------------------------

-- Every threshold is a midpoint, so id[i] + id[i+1] = 2 * threshold.
-- Writing id[i] = offset * sign[i] + base[i], only `offset` is unknown.
local function recoverIds(count, bounds, referenced)
	local sign, base = {}, {}
	sign[1], base[1] = 1, 0
	for index = 2, count do
		local sum = 2 * bounds[index - 1]
		sign[index] = -sign[index - 1]
		base[index] = sum - base[index - 1]
	end

	local function idsFor(offset)
		local ids = {}
		for index = 1, count do ids[index] = offset * sign[index] + base[index] end
		return ids
	end

	local function ascending(ids)
		for index = 2, #ids do
			if ids[index] <= ids[index - 1] then return false end
		end
		return true
	end

	local candidates = {}
	local seen = {}
	local function addCandidate(value)
		if value ~= math.floor(value) then return end
		if seen[value] then return end
		seen[value] = true
		candidates[#candidates + 1] = value
	end

	-- 1. Prefer offsets that make every `pos = <id>` land on a block.
	for _, constant in ipairs(referenced) do
		for index = 1, count do
			addCandidate((constant - base[index]) / sign[index])
		end
	end

	-- 2. Fall back to the interval where the id sequence stays ascending.
	local lower, upper = -math.huge, math.huge
	for index = 1, count - 1 do
		local delta = base[index + 1] - base[index]
		if sign[index] == 1 and sign[index + 1] == -1 then
			upper = math.min(upper, delta / 2)
		elseif sign[index] == -1 and sign[index + 1] == 1 then
			lower = math.max(lower, -delta / 2)
		end
	end
	if lower < upper and lower > -math.huge and upper < math.huge then
		addCandidate(math.floor((lower + upper) / 2))
	end

	local best, bestScore = nil, -1
	for _, offset in ipairs(candidates) do
		local ids = idsFor(offset)
		if ascending(ids) then
			local present = {}
			for _, id in ipairs(ids) do present[id] = true end
			local score = 0
			for _, constant in ipairs(referenced) do
				if present[constant] then score = score + 1 end
			end
			if score > bestScore then
				best, bestScore = ids, score
			end
		end
	end
	if not best then return nil end
	if #referenced > 0 and bestScore < #referenced then return nil end
	return best
end

--------------------------------------------------------------------------
-- Entry point
--------------------------------------------------------------------------

-- Extracts a flattened container body and returns an IR block, or nil when the
-- block does not look like Prometheus's Cff output.
function Cff.unflattenBlock(api, Astutil, container, options)
	options = options or {}
	local K = api.AstKind
	if type(container) ~= "table" then return nil end

	-- A Cff body is: `local ...`, `while <pos> do <dispatch> end`, `return ...`.
	local whileIndex, whileStatement, posVariable
	for index, statement in ipairs(container.statements or {}) do
		if statement.kind == K.WhileStatement and isVariable(statement.condition) then
			whileIndex, whileStatement, posVariable = index, statement, statement.condition
			break
		end
	end
	if not whileStatement then return nil end
	if #(whileStatement.body.statements or {}) ~= 1 then return nil end

	local blocks, bounds = flattenDispatch(whileStatement.body, posVariable)
	if not blocks then return nil end

	-- Collect the ids the blocks jump to.
	local referenced, seen = {}, {}
	for _, block in ipairs(blocks) do
		for _, statement in ipairs(block.statements) do
			if statement.kind == K.AssignmentStatement and #statement.lhs == 1
				and sameVariable(statement.lhs[1], posVariable) then
				local function collect(node)
					if isNumber(node) then
						if not seen[node.value] then
							seen[node.value] = true
							referenced[#referenced + 1] = node.value
						end
					elseif type(node) == "table" then
						collect(node.lhs)
						collect(node.rhs)
					end
				end
				collect(statement.rhs[1])
			end
		end
	end

	local ids = recoverIds(#blocks, bounds, referenced)
	if not ids then return nil end

	local indexOf = {}
	for index, id in ipairs(ids) do indexOf[id] = index end

	local astir = Astir.new(api)
	local irBlocks = {}

	local function posTarget(node)
		if isNumber(node) then return indexOf[node.value] end
		return nil
	end

	for index, block in ipairs(blocks) do
		local irBlock = { id = index, stmts = {}, term = nil }
		local terminator = nil
		local function addStatement(statement)
			local holder = Ir.block()
			astir:statement(statement, holder)
			for _, inner in ipairs(holder.statements) do
				irBlock.stmts[#irBlock.stmts + 1] = inner
			end
		end
		for _, statement in ipairs(block.statements) do
			local isPosAssignment = statement.kind == K.AssignmentStatement
				and #statement.lhs == 1 and sameVariable(statement.lhs[1], posVariable)
			if isPosAssignment then
				local value = statement.rhs[1]
				if value.kind == K.NilExpression then
					terminator = { t = "stop" }
				elseif isNumber(value) then
					local target = posTarget(value)
					if not target then return nil end
					terminator = { t = "jmp", target = target }
				elseif value.kind == K.OrExpression and value.lhs
					and value.lhs.kind == K.AndExpression then
					local condition = value.lhs.lhs
					local trueTarget = posTarget(value.lhs.rhs)
					local falseTarget = posTarget(value.rhs)
					if not trueTarget or not falseTarget then return nil end
					terminator = {
						t = "cond",
						cond = astir:expression(condition),
						trueTarget = trueTarget,
						falseTarget = falseTarget,
					}
				end
			elseif statement.kind == K.ReturnStatement then
				addStatement(statement)
				terminator = terminator or { t = "stop" }
			else
				addStatement(statement)
			end
		end
		if not terminator then
			if index < #blocks then
				terminator = { t = "jmp", target = index + 1 }
			else
				terminator = { t = "stop" }
			end
		end
		irBlock.term = terminator
		irBlocks[#irBlocks + 1] = irBlock
	end

	local structured = Control.structure(irBlocks, 1)

	-- Keep whatever surrounded the container (declarations before it).
	local out = Ir.block()
	for index = 1, whileIndex - 1 do
		-- Declarations of the flattener's own registers are dropped; everything
		-- else is lifted as-is.
		local statement = container.statements[index]
		if statement.kind ~= K.LocalVariableDeclaration then
			astir:statement(statement, out)
		end
	end
	for _, statement in ipairs(structured.code.statements) do
		out.statements[#out.statements + 1] = statement
	end
	for index = whileIndex + 1, #container.statements do
		local statement = container.statements[index]
		local skip = statement.kind == K.AssignmentStatement and #statement.lhs == 1
			and sameVariable(statement.lhs[1], posVariable)
		if not skip then astir:statement(statement, out) end
	end

	return out, { blocks = #irBlocks, fallback = structured.fallback }
end

-- Replace every flattened container found in the AST's top-level body.
function Cff.unflatten(api, Astutil, ast, options)
	local K = api.AstKind
	local result, info = Cff.unflattenBlock(api, Astutil, ast.body, options)
	return result, info
end

return Cff
