-- ir.lua
--
-- A small statement/expression IR plus a Lua 5.1 printer. Both the control
-- flow flattener and the register VM lifter emit into this IR, one structurer
-- recovers loops and branches, and one printer renders readable source.

local Ir = {}

--------------------------------------------------------------------------
-- Expression constructors
--------------------------------------------------------------------------

function Ir.num(value) return { k = "num", v = value } end
function Ir.str(value) return { k = "str", v = value } end
function Ir.bool(value) return { k = "bool", v = value } end
function Ir.nilValue() return { k = "nil" } end
function Ir.var(name) return { k = "var", name = name } end
function Ir.global(name) return { k = "global", name = name } end
function Ir.index(base, key) return { k = "index", base = base, key = key } end

function Ir.call(base, args)
	return { k = "call", base = base, args = args or {} }
end

function Ir.method(base, name, args)
	return { k = "method", base = base, name = name, args = args or {} }
end

function Ir.bin(op, lhs, rhs) return { k = "bin", op = op, lhs = lhs, rhs = rhs } end
function Ir.un(op, rhs) return { k = "un", op = op, rhs = rhs } end
function Ir.table(items) return { k = "table", items = items or {} } end
function Ir.vararg() return { k = "vararg" } end

function Ir.func(params, body, isVararg)
	return { k = "func", params = params or {}, body = body, vararg = isVararg }
end

function Ir.raw(text) return { k = "raw", text = text } end

--------------------------------------------------------------------------
-- Statement constructors
--------------------------------------------------------------------------

function Ir.assign(targets, values)
	return { k = "assign", targets = targets, values = values or {} }
end

function Ir.locals(names, values)
	return { k = "locals", names = names, values = values or {} }
end

function Ir.doBlock(body) return { k = "do", body = body } end

function Ir.ifThen(cond, body, elseBlock)
	return { k = "if", clauses = { { cond = cond, body = body } }, elseBlock = elseBlock }
end

function Ir.ifElse(cond, thenBody, elseBody)
	return { k = "if", clauses = { { cond = cond, body = thenBody } }, elseBlock = elseBody }
end

function Ir.whileDo(cond, body) return { k = "while", cond = cond, body = body } end
function Ir.repeatUntil(cond, body) return { k = "repeat", cond = cond, body = body } end

function Ir.forNum(name, from, to, step, body)
	return { k = "fornum", name = name, from = from, to = to, step = step, body = body }
end

function Ir.forIn(names, values, body)
	return { k = "forin", names = names, values = values, body = body }
end

function Ir.returnStmt(values) return { k = "return", values = values or {} } end
function Ir.breakStmt() return { k = "break" } end
function Ir.callStmt(expr) return { k = "callstmt", expr = expr } end
function Ir.comment(text) return { k = "comment", text = text } end

--------------------------------------------------------------------------
-- Helpers
--------------------------------------------------------------------------

function Ir.isPureLiteral(expr)
	if type(expr) ~= "table" then return false end
	local k = expr.k
	return k == "num" or k == "str" or k == "bool" or k == "nil"
end

-- `not x` with any redundant double negation removed.
function Ir.negate(expr)
	if type(expr) == "table" and expr.k == "un" and expr.op == "not" then
		return expr.rhs
	end
	return Ir.un("not", expr)
end

function Ir.truth(expr)
	if type(expr) == "table" and expr.k == "bool" then return expr.v end
	return nil
end

function Ir.isEmpty(block)
	return type(block) ~= "table" or block.statements == nil or #block.statements == 0
end

function Ir.block(statements)
	return { statements = statements or {} }
end

function Ir.append(block, statement)
	block.statements[#block.statements + 1] = statement
	return statement
end

--------------------------------------------------------------------------
-- Printer
--------------------------------------------------------------------------

local precedence = {
	["or"] = 1,
	["and"] = 2,
	["<"] = 3, [">"] = 3, ["<="] = 3, [">="] = 3, ["=="] = 3, ["~="] = 3,
	[".."] = 4,
	["+"] = 5, ["-"] = 5,
	["*"] = 6, ["/"] = 6, ["%"] = 6,
	["^"] = 8,
}

local unaryPrecedence = 7

local function needsParentheses(child, required)
	if type(child) ~= "table" then return false end
	local k = child.k
	local prec
	if k == "bin" then
		prec = precedence[child.op]
	elseif k == "un" then
		prec = unaryPrecedence
	elseif k == "num" then
		prec = 10
		if child.parenthesized then return true end
		if child.v and child.v < 0 then return required > 5 end
		return false
	else
		prec = 10
	end
	if prec == nil then return false end
	-- Right-hand sides of right-associative operators keep their own level.
	return prec < required
end

local function formatNumber(value)
	if value ~= value then return "(0/0)" end
	if value == math.huge then return "math.huge" end
	if value == -math.huge then return "-math.huge" end
	if value == math.floor(value) and math.abs(value) < 1e15 then
		return string.format("%d", value)
	end
	local text = string.format("%.14g", value)
	return text
end

local escapeReplacement = {
	["\\"] = "\\\\", ["\""] = "\\\"", ["\n"] = "\\n", ["\r"] = "\\r",
	["\t"] = "\\t", ["\0"] = "\\0",
}

local function formatString(value)
	local out = value:gsub("[\\\"\n\r\t\0]", function(char)
		return escapeReplacement[char] or string.format("\\%03d", string.byte(char))
	end)
	return '"' .. out .. '"'
end

local renderExpression

local function renderExpression(expr, required)
	if type(expr) ~= "table" then return "nil" end
	local k = expr.k
	local text
	if k == "num" then
		text = formatNumber(expr.v)
	elseif k == "str" then
		text = formatString(expr.v)
	elseif k == "bool" then
		text = expr.v and "true" or "false"
	elseif k == "nil" then
		text = "nil"
	elseif k == "var" then
		text = expr.name
	elseif k == "global" then
		text = expr.name
	elseif k == "raw" then
		text = expr.text
	elseif k == "vararg" then
		text = "..."
	elseif k == "index" then
		local base = renderExpression(expr.base, 10)
		local key = expr.key
		if key.k == "str" and key.v:match("^[%a_][%w_]*$") then
			text = base .. "." .. key.v
		else
			text = base .. "[" .. renderExpression(key, 1) .. "]"
		end
	elseif k == "call" then
		local parts = {}
		for _, argument in ipairs(expr.args) do
			parts[#parts + 1] = renderExpression(argument, 1)
		end
		text = "(" .. renderExpression(expr.base, 10) .. ")(" .. table.concat(parts, ", ") .. ")"
		if expr.base.k == "var" or expr.base.k == "global" or expr.base.k == "index"
			or expr.base.k == "call" or expr.base.k == "method" then
			text = renderExpression(expr.base, 9) .. "(" .. table.concat(parts, ", ") .. ")"
		end
	elseif k == "method" then
		local parts = {}
		for _, argument in ipairs(expr.args) do
			parts[#parts + 1] = renderExpression(argument, 1)
		end
		text = renderExpression(expr.base, 9) .. ":" .. expr.name .. "(" .. table.concat(parts, ", ") .. ")"
	elseif k == "bin" then
		local level = precedence[expr.op] or 2
		local leftLevel = level + (expr.op == "^" and 1 or 0)
		local rightLevel = level + (expr.op == "^" or expr.op == ".." and 0 or 1)
		local left = renderExpression(expr.lhs, leftLevel)
		local right = renderExpression(expr.rhs, rightLevel)
		text = left .. " " .. expr.op .. " " .. right
	elseif k == "un" then
		local operand = renderExpression(expr.rhs, unaryPrecedence)
		if expr.op == "not" then
			text = "not " .. operand
		else
			text = expr.op .. operand
		end
	elseif k == "table" then
		local parts = {}
		for _, item in ipairs(expr.items) do
			if item.key then
				local key = item.key
				if key.k == "str" and key.v:match("^[%a_][%w_]*$") then
					parts[#parts + 1] = key.v .. " = " .. renderExpression(item.value, 1)
				else
					parts[#parts + 1] = "[" .. renderExpression(key, 1) .. "] = "
						.. renderExpression(item.value, 1)
				end
			else
				parts[#parts + 1] = renderExpression(item.value, 1)
			end
		end
		if #parts == 0 then
			text = "{}"
		else
			text = "{ " .. table.concat(parts, ", ") .. " }"
		end
	elseif k == "func" then
		local params = {}
		for _, name in ipairs(expr.params) do params[#params + 1] = name end
		if expr.vararg then params[#params + 1] = "..." end
		local body = expr.body and renderBlock(expr.body) or ""
		if body ~= "" then
			text = "function(" .. table.concat(params, ", ") .. ")\n"
				.. indentLines(body, "\t") .. "\nend"
		else
			text = "function(" .. table.concat(params, ", ") .. ") end"
		end
	else
		text = "nil"
	end

	if required and needsParentheses(expr, required) then
		return "(" .. text .. ")"
	end
	return text
end

Ir.renderExpression = function(expr)
	return renderExpression(expr, 0)
end

local renderBlock

local function indentLines(text, prefix)
	local out = {}
	for line in (text .. "\n"):gmatch("(.-)\n") do
		out[#out + 1] = prefix .. line
	end
	return table.concat(out, "\n")
end

local function renderStatement(statement)
	local kind = statement.k
	if kind == "comment" then
		return "-- " .. statement.text
	elseif kind == "assign" then
		local targets = {}
		for _, target in ipairs(statement.targets) do
			targets[#targets + 1] = renderExpression(target, 1)
		end
		local values = {}
		for _, value in ipairs(statement.values) do
			values[#values + 1] = renderExpression(value, 1)
		end
		return table.concat(targets, ", ") .. " = " .. table.concat(values, ", ")
	elseif kind == "locals" then
		local names = table.concat(statement.names, ", ")
		if #statement.values == 0 then return "local " .. names end
		local values = {}
		for _, value in ipairs(statement.values) do
			values[#values + 1] = renderExpression(value, 1)
		end
		return "local " .. names .. " = " .. table.concat(values, ", ")
	elseif kind == "do" then
		return "do\n" .. renderBlock(statement.body) .. "end"
	elseif kind == "if" then
		local parts = {}
		for index, clause in ipairs(statement.clauses) do
			local keyword = index == 1 and "if" or "elseif"
			parts[#parts + 1] = keyword .. " " .. renderExpression(clause.cond, 1) .. " then\n"
				.. renderBlock(clause.body)
		end
		if statement.elseBlock and not Ir.isEmpty(statement.elseBlock) then
			parts[#parts + 1] = "else\n" .. renderBlock(statement.elseBlock)
		end
		parts[#parts + 1] = "end"
		return table.concat(parts)
	elseif kind == "while" then
		return "while " .. renderExpression(statement.cond, 1) .. " do\n"
			.. renderBlock(statement.body) .. "end"
	elseif kind == "repeat" then
		return "repeat\n" .. renderBlock(statement.body) .. "until "
			.. renderExpression(statement.cond, 1)
	elseif kind == "fornum" then
		local step = statement.step and renderExpression(statement.step, 1) or "1"
		return "for " .. statement.name .. " = " .. renderExpression(statement.from, 1)
			.. ", " .. renderExpression(statement.to, 1) .. ", " .. step .. " do\n"
			.. renderBlock(statement.body) .. "end"
	elseif kind == "forin" then
		local values = {}
		for _, value in ipairs(statement.values) do
			values[#values + 1] = renderExpression(value, 1)
		end
		return "for " .. table.concat(statement.names, ", ") .. " in "
			.. table.concat(values, ", ") .. " do\n" .. renderBlock(statement.body) .. "end"
	elseif kind == "return" then
		if #statement.values == 0 then return "return" end
		local values = {}
		for _, value in ipairs(statement.values) do
			values[#values + 1] = renderExpression(value, 1)
		end
		return "return " .. table.concat(values, ", ")
	elseif kind == "break" then
		return "break"
	elseif kind == "callstmt" then
		return renderExpression(statement.expr, 1)
	elseif kind == "raw" then
		return statement.text
	end
	return "-- unsupported statement: " .. tostring(kind)
end

function renderBlock(block, depth)
	depth = depth or 0
	local prefix = string.rep("\t", depth)
	local out = {}
	for _, statement in ipairs(block.statements or {}) do
		local text = renderStatement(statement)
		if text:find("\n", 1, true) then
			-- Keep nested lines aligned with the statement that opened them.
			out[#out + 1] = prefix .. indentLines(text, prefix)
		else
			out[#out + 1] = prefix .. text
		end
	end
	return table.concat(out, "\n")
end

function Ir.render(block)
	return renderBlock(block, 0) .. "\n"
end

-- Count nodes, used for sanity reporting.
function Ir.countStatements(block)
	local total = 0
	local function descend(current)
		for _, statement in ipairs(current.statements or {}) do
			total = total + 1
			if statement.k == "do" or statement.k == "while" or statement.k == "repeat"
				or statement.k == "fornum" or statement.k == "forin" then
				descend(statement.body)
			elseif statement.k == "if" then
				for _, clause in ipairs(statement.clauses) do descend(clause.body) end
				if statement.elseBlock then descend(statement.elseBlock) end
			end
		end
	end
	descend(block)
	return total
end

return Ir
