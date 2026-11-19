-- astir.lua
--
-- Converts Prometheus AST nodes into the IR used by the emitter. This is the
-- plain, structural half of the tool: everything that is not interpreted by the
-- register VM still has to reach the output.

local Ir = require("deob.ir")

local Astir = {}
Astir.__index = Astir

function Astir.new(api, options)
	return setmetatable({
		Ast = api.Ast,
		K = api.AstKind,
		options = options or {},
	}, Astir)
end

local binaryNames = {
	AddExpression = "+", SubExpression = "-", MulExpression = "*", DivExpression = "/",
	ModExpression = "%", PowExpression = "^", StrCatExpression = "..",
	LessThanExpression = "<", GreaterThanExpression = ">",
	LessThanOrEqualsExpression = "<=", GreaterThanOrEqualsExpression = ">=",
	EqualsExpression = "==", NotEqualsExpression = "~=",
	AndExpression = "and", OrExpression = "or",
}

local unaryNames = {
	NotExpression = "not", NegateExpression = "-", LenExpression = "#",
}

local compoundNames = {
	CompoundAddStatement = "+", CompoundSubStatement = "-", CompoundMulStatement = "*",
	CompoundDivStatement = "/", CompoundModStatement = "%", CompoundPowStatement = "^",
	CompoundConcatStatement = "..",
}

function Astir:expression(node)
	if type(node) ~= "table" then return Ir.nilValue() end
	local kind = node.kind
	if kind == "NumberExpression" then return Ir.num(node.value) end
	if kind == "StringExpression" then return Ir.str(node.value) end
	if kind == "BooleanExpression" then return Ir.bool(node.value) end
	if kind == "NilExpression" then return Ir.nilValue() end
	if kind == "VarargExpression" then return Ir.vararg() end
	if kind == "VariableExpression" then
		return Ir.var(node.symbol and node.symbol.name or node.name or "?")
	end
	if kind == "GlobalVariableExpression" then
		return Ir.global(node.name)
	end
	if kind == "IndexExpression" then
		return Ir.index(self:expression(node.base), self:expression(node.index))
	end
	if kind == "FunctionCallExpression" then
		local args = {}
		for _, argument in ipairs(node.args or {}) do
			args[#args + 1] = self:expression(argument)
		end
		return Ir.call(self:expression(node.base), args)
	end
	if kind == "PassSelfFunctionCallExpression" then
		local args = {}
		for _, argument in ipairs(node.args or {}) do
			args[#args + 1] = self:expression(argument)
		end
		return Ir.method(self:expression(node.base), node.passSelfFunctionName, args)
	end
	if binaryNames[kind] then
		return Ir.bin(binaryNames[kind], self:expression(node.lhs), self:expression(node.rhs))
	end
	if unaryNames[kind] then
		return Ir.un(unaryNames[kind], self:expression(node.rhs))
	end
	if kind == "TableConstructorExpression" then
		local items = {}
		for _, entry in ipairs(node.entries or {}) do
			if entry.kind == "KeyedTableEntry" then
				items[#items + 1] = {
					key = self:expression(entry.key),
					value = self:expression(entry.value),
				}
			else
				items[#items + 1] = { value = self:expression(entry.value) }
			end
		end
		return Ir.table(items)
	end
	if kind == "FunctionLiteralExpression" then
		local params, isVararg = {}, false
		for _, argument in ipairs(node.args or {}) do
			if argument.kind == "VarargExpression" then
				isVararg = true
			else
				params[#params + 1] = argument.symbol and argument.symbol.name or "?"
			end
		end
		return Ir.func(params, self:block(node.body), isVararg)
	end
	if kind == "IfElseExpression" then
		local result = self:expression(node.false_value)
		local clauses = { { node.condition, node.true_value } }
		for _, branch in ipairs(node.elseifs or {}) do
			clauses[#clauses + 1] = { branch.condition, branch.value }
		end
		for index = #clauses, 1, -1 do
			local clause = clauses[index]
			result = Ir.bin("or", Ir.bin("and", self:expression(clause[1]),
				self:expression(clause[2])), result)
		end
		return result
	end
	return Ir.raw("--[[ unsupported expression: " .. tostring(kind) .. " ]]")
end

function Astir:assignmentTarget(node)
	local kind = node.kind
	if kind == "AssignmentVariable" then
		return Ir.var(node.symbol and node.symbol.name or node.name or "?")
	elseif kind == "AssignmentGlobalVariable" then
		return Ir.global(node.name)
	elseif kind == "AssignmentIndexing" then
		return Ir.index(self:expression(node.base), self:expression(node.index))
	end
	return Ir.var("?")
end

function Astir:block(node)
	local out = Ir.block()
	if type(node) ~= "table" then return out end
	for _, statement in ipairs(node.statements or {}) do
		self:statement(statement, out)
	end
	return out
end

function Astir:statements(list)
	local out = Ir.block()
	for _, statement in ipairs(list or {}) do
		self:statement(statement, out)
	end
	return out
end

function Astir:statement(node, out)
	local kind = node.kind
	if kind == "NopStatement" then
		return
	elseif kind == "LocalVariableDeclaration" then
		local names, values = {}, {}
		for _, symbol in ipairs(node.symbols or {}) do
			names[#names + 1] = symbol.name or "?"
		end
		for _, expression in ipairs(node.expressions or {}) do
			values[#values + 1] = self:expression(expression)
		end
		out.statements[#out.statements + 1] = Ir.locals(names, values)
	elseif kind == "AssignmentStatement" then
		local targets, values = {}, {}
		for _, target in ipairs(node.lhs or {}) do
			targets[#targets + 1] = self:assignmentTarget(target)
		end
		for _, expression in ipairs(node.rhs or {}) do
			values[#values + 1] = self:expression(expression)
		end
		out.statements[#out.statements + 1] = Ir.assign(targets, values)
	elseif compoundNames[kind] then
		local target = self:assignmentTarget(node.lhs)
		out.statements[#out.statements + 1] = Ir.assign({ target }, {
			Ir.bin(compoundNames[kind], target, self:expression(node.rhs)),
		})
	elseif kind == "FunctionCallStatement" then
		local functionCall = { kind = "FunctionCallExpression", base = node.base, args = node.args }
		out.statements[#out.statements + 1] = Ir.callStmt(self:expression(functionCall))
	elseif kind == "PassSelfFunctionCallStatement" then
		out.statements[#out.statements + 1] = Ir.callStmt(Ir.method(
			self:expression(node.base), node.passSelfFunctionName, self:arguments(node.args)))
	elseif kind == "ReturnStatement" then
		local values = {}
		for _, expression in ipairs(node.args or {}) do
			values[#values + 1] = self:expression(expression)
		end
		out.statements[#out.statements + 1] = Ir.returnStmt(values)
	elseif kind == "DoStatement" then
		out.statements[#out.statements + 1] = Ir.doBlock(self:block(node.body))
	elseif kind == "WhileStatement" then
		out.statements[#out.statements + 1] = Ir.whileDo(self:expression(node.condition),
			self:block(node.body))
	elseif kind == "RepeatStatement" then
		out.statements[#out.statements + 1] = Ir.repeatUntil(self:expression(node.condition),
			self:block(node.body))
	elseif kind == "IfStatement" then
		local clauses = {
			{ cond = self:expression(node.condition), body = self:block(node.body) },
		}
		for _, branch in ipairs(node.elseifs or {}) do
			clauses[#clauses + 1] = {
				cond = self:expression(branch.condition),
				body = self:block(branch.body),
			}
		end
		out.statements[#out.statements + 1] = {
			k = "if",
			clauses = clauses,
			elseBlock = node.elsebody and self:block(node.elsebody) or nil,
		}
	elseif kind == "ForStatement" then
		out.statements[#out.statements + 1] = Ir.forNum(
			node.symbol and node.symbol.name or "?",
			self:expression(node.initialValue),
			self:expression(node.finalValue),
			node.incrementBy and self:expression(node.incrementBy) or Ir.num(1),
			self:block(node.body))
	elseif kind == "ForInStatement" then
		local names, values = {}, {}
		for _, symbol in ipairs(node.symbols or {}) do
			names[#names + 1] = symbol.name or "?"
		end
		for _, expression in ipairs(node.expressions or {}) do
			values[#values + 1] = self:expression(expression)
		end
		out.statements[#out.statements + 1] = Ir.forIn(names, values, self:block(node.body))
	elseif kind == "LocalFunctionDeclaration" then
		local name = node.symbol and node.symbol.name or "?"
		local params, isVararg = {}, false
		for _, argument in ipairs(node.args or {}) do
			if argument.kind == "VarargExpression" then
				isVararg = true
			else
				params[#params + 1] = argument.symbol and argument.symbol.name or "?"
			end
		end
		out.statements[#out.statements + 1] = Ir.locals({ name }, {})
		out.statements[#out.statements + 1] = Ir.assign({ Ir.var(name) }, {
			Ir.func(params, self:block(node.body), isVararg),
		})
	elseif kind == "FunctionDeclaration" then
		local base
		if node.symbol then
			base = Ir.var(node.symbol.name or "?")
		else
			base = Ir.global(node.name)
		end
		for _, index in ipairs(node.indices or {}) do
			base = Ir.index(base, self:expression(index))
		end
		local params, isVararg = {}, false
		for _, argument in ipairs(node.args or {}) do
			if argument.kind == "VarargExpression" then
				isVararg = true
			else
				params[#params + 1] = argument.symbol and argument.symbol.name or "?"
			end
		end
		out.statements[#out.statements + 1] = Ir.assign({ base }, {
			Ir.func(params, self:block(node.body), isVararg),
		})
	elseif kind == "BreakStatement" then
		out.statements[#out.statements + 1] = Ir.breakStmt()
	elseif kind == "ContinueStatement" then
		out.statements[#out.statements + 1] = Ir.comment("continue (Luau only)")
	else
		out.statements[#out.statements + 1] = Ir.comment("unsupported statement: " .. tostring(kind))
	end
end

function Astir:arguments(list)
	local args = {}
	for _, argument in ipairs(list or {}) do
		args[#args + 1] = self:expression(argument)
	end
	return args
end

return Astir
