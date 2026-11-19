-- astutil.lua
--
-- Generic helpers over Prometheus's symbol-bound AST: a replacement-aware
-- walker, constant folding, node constructors and small predicates.
--
-- Everything here keeps binding identities intact: duplicate declarations or
-- references to symbols that are not declared earlier in the walk would trip
-- Prometheus's own binding analysis, which runs again whenever the tool
-- unparses a rewritten tree.

local Ast = nil
local K = nil

local Astutil = {}

local CHILD_FIELDS = {
	"body", "statements", "lhs", "rhs", "args", "expressions", "entries",
	"key", "value", "base", "index", "condition", "true_value", "false_value",
	"elseifs", "elsebody", "initialValue", "finalValue", "incrementBy",
	"target", "symbols",
}

function Astutil.bind(api)
	Ast, K = api.Ast, api.AstKind
	Astutil.Ast, Astutil.K = Ast, K
	return Astutil
end

local function isNode(value)
	return type(value) == "table" and value.kind ~= nil and value.kind ~= "LocalSymbol"
end

Astutil.isNode = isNode

local function walkTable(node, visit, postOrder)
	if type(node) ~= "table" then return node end
	local astNode = isNode(node)
	if not postOrder and astNode then
		local replacement = visit(node)
		if replacement ~= nil and replacement ~= node then node = replacement end
		astNode = isNode(node)
	end
	for _, field in ipairs(CHILD_FIELDS) do
		local child = node[field]
		if type(child) == "table" then
			node[field] = walkTable(child, visit, postOrder)
		end
	end
	for i = 1, #node do
		local child = node[i]
		if type(child) == "table" then
			node[i] = walkTable(child, visit, postOrder)
		end
	end
	if postOrder and astNode then
		local replacement = visit(node)
		if replacement ~= nil then node = replacement end
	end
	return node
end

-- Pre-order walk with replacement. `visit(node)` may return a new node to
-- replace the current one; the walker then descends into the replacement.
-- Non-node tables (elseif records) are descended into so their blocks are
-- reached as well.
function Astutil.walk(root, visit)
	return walkTable(root, visit, false)
end

-- Post-order walk: children are visited before their parent.
function Astutil.walkPost(root, visit)
	return walkTable(root, visit, true)
end

-- Depth-first collection of every node satisfying `predicate`.
function Astutil.collect(root, predicate, out)
	out = out or {}
	Astutil.walk(root, function(node)
		if predicate(node) then out[#out + 1] = node end
		return nil
	end)
	return out
end

-- Find the innermost block chain for every node, keyed by node identity.
function Astutil.blockContexts(root)
	local contexts = setmetatable({}, { __mode = "k" })
	local stack = {}

	local function record(node)
		local snapshot = {}
		for i = 1, #stack do snapshot[i] = stack[i] end
		contexts[node] = snapshot
	end

	local function descend(node)
		if not isNode(node) then return end
		record(node)
		if node.kind == K.Block then
			stack[#stack + 1] = node
			for _, statement in ipairs(node.statements) do descend(statement) end
			stack[#stack] = nil
			return
		end
		for _, field in ipairs(CHILD_FIELDS) do
			local child = node[field]
			if type(child) == "table" then descend(child) end
		end
		for i = 1, #node do
			local child = node[i]
			if type(child) == "table" then descend(child) end
		end
	end

	descend(root)
	return contexts
end

--------------------------------------------------------------------------
-- Constant helpers
--------------------------------------------------------------------------

-- Evaluate a side-effect free constant expression. Returns ok, value.
function Astutil.constValue(node)
	if type(node) ~= "table" then return false end
	local kind = node.kind
	if kind == K.NumberExpression or kind == K.StringExpression then
		return true, node.value
	elseif kind == K.BooleanExpression then
		return true, node.value
	elseif kind == K.NilExpression then
		return true, nil
	end
	return false
end

function Astutil.numberValue(node)
	local ok, value = Astutil.constValue(node)
	if ok and type(value) == "number" then return true, value end
	return false
end

-- Fold arithmetic/concatenation over literals so later stages see plain
-- numbers regardless of NumbersToExpressions.
--
-- Keyed by kind *name* on purpose: AstKind values are the kind names, and this
-- table is built when the module loads, before `bind` provides the Ast table.
local binaryOps = {
	["AddExpression"] = function(a, b) return a + b end,
	["SubExpression"] = function(a, b) return a - b end,
	["MulExpression"] = function(a, b) return a * b end,
	["DivExpression"] = function(a, b) return a / b end,
	["ModExpression"] = function(a, b) return a % b end,
	["PowExpression"] = function(a, b) return a ^ b end,
	["StrCatExpression"] = function(a, b)
		if type(a) == "string" and type(b) == "string" then return a .. b end
		return nil
	end,
	["EqualsExpression"] = function(a, b) return a == b end,
	["NotEqualsExpression"] = function(a, b) return a ~= b end,
	["LessThanExpression"] = function(a, b) return a < b end,
	["GreaterThanExpression"] = function(a, b) return a > b end,
	["LessThanOrEqualsExpression"] = function(a, b) return a <= b end,
	["GreaterThanOrEqualsExpression"] = function(a, b) return a >= b end,
}

function Astutil.constantNode(value)
	if type(value) == "number" then return Ast.NumberExpression(value) end
	if type(value) == "string" then return Ast.StringExpression(value) end
	if type(value) == "boolean" then return Ast.BooleanExpression(value) end
	return Ast.NilExpression()
end

-- Returns ok, value for a node that is fully constant after folding.
function Astutil.foldNode(node)
	local ok, value = Astutil.constValue(node)
	if ok then return true, value end
	if type(node) ~= "table" then return false end
	local kind = node.kind
	if binaryOps[kind] then
		local okLeft, left = Astutil.foldNode(node.lhs)
		if not okLeft then return false end
		local okRight, right = Astutil.foldNode(node.rhs)
		if not okRight then return false end
		local okOp, result = pcall(binaryOps[kind], left, right)
		if okOp and result ~= nil then return true, result end
		return false
	end
	if kind == K.NotExpression then
		local okValue, value2 = Astutil.foldNode(node.rhs)
		if not okValue then return false end
		return true, not value2
	end
	if kind == K.NegateExpression then
		local okValue, value2 = Astutil.foldNode(node.rhs)
		if okValue and type(value2) == "number" then return true, -value2 end
		return false
	end
	if kind == K.LenExpression then
		local okValue, value2 = Astutil.foldNode(node.rhs)
		if okValue and type(value2) == "string" then return true, #value2 end
		return false
	end
	return false
end

-- Replace every constant-foldable expression subtree with a literal.
function Astutil.foldConstants(root)
	return Astutil.walkPost(root, function(node)
		if not isNode(node) then return nil end
		local kind = node.kind
		if kind == K.NumberExpression or kind == K.StringExpression
			or kind == K.BooleanExpression or kind == K.NilExpression then
			return nil
		end
		if binaryOps[kind] or kind == K.NotExpression or kind == K.NegateExpression
			or kind == K.LenExpression then
			local ok, value = Astutil.foldNode(node)
			if ok then return Astutil.constantNode(value) end
		end
		return nil
	end)
end

--------------------------------------------------------------------------
-- Node constructors
--------------------------------------------------------------------------

function Astutil.num(value) return Ast.NumberExpression(value) end
function Astutil.str(value) return Ast.StringExpression(value) end
function Astutil.bool(value) return Ast.BooleanExpression(value) end
function Astutil.nilValue() return Ast.NilExpression() end
function Astutil.global(name) return Ast.GlobalVariableExpression(name) end
function Astutil.var(symbol) return Ast.VariableExpression(symbol) end
function Astutil.index(base, key) return Ast.IndexExpression(base, key) end
function Astutil.call(base, args) return Ast.FunctionCallExpression(base, args or {}) end
function Astutil.callStatement(base, args) return Ast.FunctionCallStatement(base, args or {}) end

function Astutil.symbol(name)
	return Ast.LocalSymbol(name)
end

function Astutil.assign(lhs, rhs)
	return Ast.AssignmentStatement(lhs, rhs)
end

--------------------------------------------------------------------------
-- Predicates and accessors
--------------------------------------------------------------------------

function Astutil.isVariable(node)
	return isNode(node) and (node.kind == K.VariableExpression or node.kind == K.AssignmentVariable)
end

function Astutil.isGlobal(node)
	return isNode(node) and (node.kind == K.GlobalVariableExpression
		or node.kind == K.AssignmentGlobalVariable)
end

function Astutil.isNumber(node)
	local ok = Astutil.numberValue(node)
	return ok
end

function Astutil.symbolName(node)
	if not isNode(node) then return nil end
	if node.symbol then return node.symbol.name end
	return node.name
end

function Astutil.isEmptyBlock(block)
	return type(block) == "table" and block.statements and #block.statements == 0
end

-- Produce a readable, unique-ish local name for generated code.
function Astutil.freshName(prefix, counter)
	counter.n = (counter.n or 0) + 1
	return (prefix or "v") .. counter.n
end

return Astutil
