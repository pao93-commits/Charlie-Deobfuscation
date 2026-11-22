-- vmdec.lua: decompile Prometheus VM prototypes back into readable Lua AST.
-- Input: proto table graph (dynamically captured), opcode semantics map,
-- operand slot mapping. Output: AST block for the main chunk.

local Ast = require("prometheus.ast")
local Parser = require("prometheus.parser")
local Enums = require("prometheus.enums")
local Source = require("prometheus.source")
local Kind = Ast.AstKind

local VM = {}

-- ================================================================ skeletonizer

-- Canonical structural signature of an AST fragment. Variable names become
-- pN by first appearance; constants (numbers/strings/booleans) become K.
local function newSkel()
        return { names = {}, next = 0 }
end

local function skelVar(st, name)
        local p = st.names[name]
        if not p then
                st.next = st.next + 1
                p = "p" .. st.next
                st.names[name] = p
        end
        return p
end

local function skelConst(v)
        if type(v) == "number" then
                return "K"
        end
        if type(v) == "boolean" then
                return "B"
        end
        return "K"
end

local opNameForKind = {
        [Kind.AddExpression] = "+", [Kind.SubExpression] = "-",
        [Kind.MulExpression] = "*", [Kind.DivExpression] = "/",
        [Kind.ModExpression] = "%", [Kind.PowExpression] = "^",
        [Kind.StrCatExpression] = "..",
        [Kind.LessThanExpression] = "<", [Kind.LessThanOrEqualsExpression] = "<=",
        [Kind.GreaterThanExpression] = ">", [Kind.GreaterThanOrEqualsExpression] = ">=",
        [Kind.EqualsExpression] = "==", [Kind.NotEqualsExpression] = "~=",
        [Kind.AndExpression] = "and", [Kind.OrExpression] = "or",
}

local function skelExpr(st, node)
        if not node then return "?" end
        local k = node.kind
        if k == Kind.NumberExpression or k == Kind.StringExpression or k == Kind.BooleanExpression then
                return skelConst(node.value)
        elseif k == Kind.NilExpression then
                return "nil"
        elseif k == Kind.VarargExpression then
                return "..."
        elseif k == Kind.VariableExpression or k == Kind.AssignmentVariable then
                local nm = node.getName and node:getName() or (node.symbol and node.symbol.name)
                return skelVar(st, nm or "?var")
        elseif k == Kind.GlobalVariableExpression or k == Kind.AssignmentGlobalVariable then
                return skelVar(st, node.name or "?g")
        elseif k == Kind.IndexExpression or k == Kind.AssignmentIndexing then
                return "IDX(" .. skelExpr(st, node.base) .. "," .. skelExpr(st, node.index) .. ")"
        elseif k == Kind.FunctionCallExpression then
                local parts = {}
                for _, a in ipairs(node.args or {}) do parts[#parts + 1] = skelExpr(st, a) end
                return "CALL(" .. skelExpr(st, node.base) .. ";" .. table.concat(parts, ",") .. ")"
        elseif k == Kind.PassSelfFunctionCallExpression then
                return "PSC(" .. skelExpr(st, node.base) .. ")"
        elseif opNameForKind[k] then
                if k == Kind.AndExpression or k == Kind.OrExpression
                        or k == Kind.NotExpression or k == Kind.NegateExpression or k == Kind.LenExpression then
                        return "(" .. opNameForKind[k] .. " " .. skelExpr(st, node.rhs) .. ")"
                end
                return "(" .. skelExpr(st, node.lhs) .. " " .. opNameForKind[k] .. " " .. skelExpr(st, node.rhs) .. ")"
        elseif k == Kind.TableConstructorExpression then
                local parts = {}
                for _, e in ipairs(node.entries or {}) do
                        if e.kind == Kind.TableEntry then
                                parts[#parts + 1] = skelExpr(st, e.value)
                        else
                                parts[#parts + 1] = skelExpr(st, e.key) .. "=" .. skelExpr(st, e.value)
                        end
                end
                return "{" .. table.concat(parts, ",") .. "}"
        elseif k == Kind.FunctionLiteralExpression then
                return "FUNC(" .. tostring(#node.args or 0) .. ")"
        elseif k == Kind.IfElseExpression then
                return "IFX(" .. skelExpr(st, node.condition) .. ";" .. skelExpr(st, node.true_value)
                        .. ";" .. skelExpr(st, node.false_value) .. ")"
        end
        return "?:" .. tostring(k)
end

local function skelStat(st, node)
        local k = node.kind
        if k == Kind.AssignmentStatement then
                local lhs, rhs = {}, {}
                for _, t in ipairs(node.lhs or {}) do lhs[#lhs + 1] = skelExpr(st, t) end
                for _, v in ipairs(node.rhs or {}) do rhs[#rhs + 1] = skelExpr(st, v) end
                return "SET(" .. table.concat(lhs, ",") .. ";" .. table.concat(rhs, ",") .. ")"
        elseif k == Kind.LocalVariableDeclaration then
                local names, vals = {}, {}
                for _, s in ipairs(node.symbols or {}) do names[#names + 1] = skelVar(st, s.name or "?sym") end
                for _, v in ipairs(node.expressions or {}) do vals[#vals + 1] = skelExpr(st, v) end
                return "LOC(" .. table.concat(names, ",") .. ";" .. table.concat(vals, ",") .. ")"
        elseif k == Kind.ReturnStatement then
                local parts = {}
                for _, v in ipairs(node.args or {}) do parts[#parts + 1] = skelExpr(st, v) end
                return "RET(" .. table.concat(parts, ",") .. ")"
        elseif k == Kind.IfStatement then
                local out = { "IF(", skelExpr(st, node.condition), "){" }
                for _, s in ipairs(node.body and node.body.statements or {}) do out[#out + 1] = skelStat(st, s) .. ";" end
                out[#out + 1] = "}"
                for _, ei in ipairs(node.elseifs or {}) do
                        out[#out + 1] = "EI(" .. skelExpr(st, ei.condition) .. "){"
                        for _, s in ipairs(ei.body and ei.body.statements or {}) do out[#out + 1] = skelStat(st, s) .. ";" end
                        out[#out + 1] = "}"
                end
                if node.elsebody then
                        out[#out + 1] = "E{"
                        for _, s in ipairs(node.elsebody.statements or {}) do out[#out + 1] = skelStat(st, s) .. ";" end
                        out[#out + 1] = "}"
                end
                return table.concat(out)
        elseif k == Kind.WhileStatement then
                local out = { "WH(", skelExpr(st, node.condition), "){" }
                for _, s in ipairs(node.body and node.body.statements or {}) do out[#out + 1] = skelStat(st, s) .. ";" end
                out[#out + 1] = "}"
                return table.concat(out)
        elseif k == Kind.DoStatement then
                local out = { "DO{" }
                for _, s in ipairs(node.body and node.body.statements or {}) do out[#out + 1] = skelStat(st, s) .. ";" end
                out[#out + 1] = "}"
                return table.concat(out)
        elseif k == Kind.ForStatement then
                return "FORN(" .. skelExpr(st, node.initialValue) .. "," .. skelExpr(st, node.finalValue)
                        .. "," .. skelExpr(st, node.incrementBy) .. ")"
        elseif k == Kind.ForInStatement then
                return "FORI(" .. tostring(#node.symbols or 0) .. ")"
        elseif k == Kind.FunctionCallStatement then
                return "CS(" .. skelExpr(st, node) .. ")"
        elseif k == Kind.RepeatStatement then
                local out = { "RP(" .. skelExpr(st, node.condition) .. "){" }
                for _, s in ipairs(node.body and node.body.statements or {}) do out[#out + 1] = skelStat(st, s) .. ";" end
                out[#out + 1] = "}"
                return table.concat(out)
        elseif k == Kind.LocalFunctionDeclaration then
                return "LFUNC(" .. skelVar(st, node.symbol and node.symbol.name or "?") .. "," .. tostring(#node.args or 0) .. ")"
        elseif k == Kind.FunctionDeclaration then
                return "GFUNC(" .. tostring(#node.indices or 0) .. "," .. tostring(#node.args or 0) .. ")"
        elseif k == Kind.BreakStatement then
                return "BRK"
        elseif k == Kind.ContinueStatement then
                return "CNT"
        end
        return "S?:" .. tostring(k)
end

local function skeletonizeFragment(source)
        local ast = Parser:new({ LuaVersion = Enums.LuaVersion.Lua51 }):parse(
                source, Source.internal("skeleton", source))
        local st = newSkel()
        local out = {}
        for _, s in ipairs(ast.body.statements) do
                out[#out + 1] = skelStat(st, s)
        end
        return table.concat(out, ";")
end

VM.skeletonizeFragment = skeletonizeFragment

-- ================================================================ template loading

local function extractBodiesTable(path)
        local f = io.open(path, "r")
        if not f then error("missing file: " .. path) end
        local text = f:read("*a")
        f:close()
        local start = text:find("local bodies = {", 1, true)
        if not start then error("bodies table not found in " .. path) end
        -- find the end: the line "}" that terminates the table (first line that is exactly "}")
        local i = text:find("\n}", start + 16, true)
        if not i then error("bodies end not found") end
        local chunk = "local bodies = {" .. text:sub(start + 16, i + 1)
        local fn, err = loadstring(chunk .. "\nreturn bodies", "bodies")
        if not fn then error("failed to load bodies: " .. tostring(err)) end
        return fn()
end

-- Load all semantic opcode bodies by loading the dispatch module itself
-- (the module merges the generated CALL/TAILCALL/RETURN variants).
local function loadDispatchBodies(promSrc)
	local path = promSrc .. "/prometheus/vm/runtime_dispatch.lua"
	local f = io.open(path, "r")
	if not f then error("missing file: " .. path) end
	local text = f:read("*a")
	f:close()
	local mod = text:gsub("return M", "return bodies")
	local fn, err = loadstring(mod, "runtime_dispatch_extract")
	if not fn then error("failed to load dispatch module: " .. tostring(err)) end
	local ok, bodies = pcall(fn)
	if not ok or type(bodies) ~= "table" then
		error("failed to run dispatch module: " .. tostring(bodies))
	end
	return bodies
end

function VM.loadTemplates(promSrc)
	local bodies = loadDispatchBodies(promSrc)
	local templates = {}
	for name, body in pairs(bodies) do
		local src = body
			:gsub("__COUNT_KEY__", "1234567")
			:gsub("__FIELD_(%w+)__", "777000")
		templates[name] = skeletonizeFragment(src)
	end
	return templates
end

-- ================================================================ runtime AST analysis

local function isNumber(node)
        return node and node.kind == Kind.NumberExpression
end

-- Find the VM interpreter loop inside a function literal body.
-- Returns: fetch slots {a,b,c,d slot indices}, dispatch leaves {id -> body ast},
--          the loop body if-statement root.
local function analyzeRuntime(runtimeAst)
        local found = nil


	local scanStatement, scanExpression
        local function scanBlock(block)
                if not block or not block.statements then return end
                for _, stat in ipairs(block.statements) do
                        scanStatement(stat)
                end
        end

        local function scanStatements(list)
                if not list then return end
                for _, s in ipairs(list) do scanStatement(s) end
        end

        local function matchFetch(stat)
                -- a, b, c, d = I[n1], I[n2], I[n3], I[n4]
                if stat.kind ~= Kind.AssignmentStatement then return nil end
                if #stat.lhs ~= 4 or #stat.rhs ~= 4 then return nil end
                local bases = {}
                local slots = {}
                for i = 1, 4 do
                        local target = stat.lhs[i]
                        local value = stat.rhs[i]
                        if target.kind ~= Kind.AssignmentVariable then return nil end
                        if value.kind ~= Kind.IndexExpression then return nil end
                        if not isNumber(value.index) then return nil end
                        local baseName = value.base.getName and value.base:getName() or value.base.name
                        if not baseName then return nil end
                        bases[i] = baseName
                        slots[i] = value.index.value
                end
                -- all same base, slots distinct and within 2..5
                if bases[1] ~= bases[2] or bases[2] ~= bases[3] or bases[3] ~= bases[4] then return nil end
                local seen = {}
                for _, s in ipairs(slots) do
                        if s < 2 or s > 5 or seen[s] then return nil end
                        seen[s] = true
                end
                return slots
        end

        scanStatement = function(stat)
                if found then return end
                local k = stat.kind
                if k == Kind.WhileStatement then
                        -- check body statements for the fetch pattern
                        if stat.body then
                                for _, inner in ipairs(stat.body.statements or {}) do
                                        local slots = matchFetch(inner)
                                        if slots then
                                                found = { loop = stat, slots = slots }
                                                return
                                        end
                                end
                        end
                elseif k == Kind.LocalVariableDeclaration then
                        for _, v in ipairs(stat.expressions or {}) do scanExpression(v) end
                elseif k == Kind.AssignmentStatement then
                        for _, v in ipairs(stat.rhs or {}) do scanExpression(v) end
                elseif k == Kind.ReturnStatement then
                        for _, v in ipairs(stat.args or {}) do scanExpression(v) end
                elseif k == Kind.DoStatement then
                        scanBlock(stat.body)
                elseif k == Kind.IfStatement then
                        scanExpression(stat.condition)
                        scanBlock(stat.body)
                        for _, ei in ipairs(stat.elseifs or {}) do scanBlock(ei.body) end
                        if stat.elsebody then scanBlock(stat.elsebody) end
                elseif k == Kind.FunctionCallStatement then
                        scanExpression(stat)
                elseif k == Kind.LocalFunctionDeclaration or k == Kind.FunctionDeclaration then
                        scanBlock(stat.body)
                end
        end

        scanExpression = function(node)
                if found then return end
                if not node then return end
                if node.kind == Kind.FunctionLiteralExpression then
                        scanBlock(node.body)
                elseif node.kind == Kind.FunctionCallExpression then
                        scanExpression(node.base)
                        for _, a in ipairs(node.args or {}) do scanExpression(a) end
                elseif node.kind == Kind.TableConstructorExpression then
                        for _, e in ipairs(node.entries or {}) do
                                if e.kind == Kind.TableEntry then scanExpression(e.value) else
                                        scanExpression(e.key)
                                        scanExpression(e.value)
                                end
                        end
                elseif node.kind == Kind.IndexExpression then
                        scanExpression(node.base)
                        scanExpression(node.index)
                elseif opNameForKind[node.kind] == "and" or opNameForKind[node.kind] == "or" then
                        -- handled below via generic
                        scanExpression(node.lhs)
                        scanExpression(node.rhs)
                elseif opNameForKind[node.kind] then
                        scanExpression(node.lhs)
                        scanExpression(node.rhs)
                end
        end

        -- walk whole runtime AST
        local visitast = require("prometheus.visitast")
        local rootWrapper = Ast.TopNode(Ast.Block({ Ast.ReturnStatement({ runtimeAst }) }))
        visitast(rootWrapper, function(node)
                if node.kind == Kind.FunctionLiteralExpression then
                        if node.body then
                                for _, inner in ipairs(node.body.statements or {}) do
                                        -- the interpreter loop lives directly or inside nested blocks
                                        scanStatement(inner)
                                end
                        end
                end
        end, nil, nil)
        if not found then return nil end

        -- extract dispatch leaves: walk the if-tree; leaves are `if opcode == N then <body> else <err> end`
        local leaves = {}
        local function collectLeaves(stat)
                if not stat or stat.kind ~= Kind.IfStatement then
                        return false
                end
                local cond = stat.condition
                if cond.kind == Kind.EqualsExpression then
                        -- leaf
                        local lhs, rhs = cond.lhs, cond.rhs
                        local id
                        if isNumber(lhs) and rhs.kind ~= Kind.NumberExpression then id = lhs.value
                        elseif isNumber(rhs) and lhs.kind ~= Kind.NumberExpression then id = rhs.value end
                        if id then
                                leaves[id] = stat.body
                                return true
                        end
                        return false
                elseif cond.kind == Kind.LessThanOrEqualsExpression or cond.kind == Kind.LessThanExpression
                        or cond.kind == Kind.GreaterThanExpression or cond.kind == Kind.GreaterThanOrEqualsExpression then
                        local okBody = collectLeaves(stat.body and stat.body.statements[1])
                        local okElse = false
                        if stat.elsebody then
                                okElse = collectLeaves(stat.elsebody.statements[1])
                        end
                        return okBody and okElse
                end
                return false
        end

        -- find the dispatch if-statement in loop body: after the fetch (and opcode assign)
        local loopBody = found.loop.body.statements
        local dispatchRoot = nil
        for _, inner in ipairs(loopBody) do
                if inner.kind == Kind.IfStatement then
                        dispatchRoot = inner
                        break
                end
        end
        if not dispatchRoot then return nil end
        if not collectLeaves(dispatchRoot) then return nil end
        found.leaves = leaves
        return found
end

VM.analyzeRuntime = analyzeRuntime

-- Build semantic opcode map: random id -> semantic name, by matching skeletons.
-- Identical skeletons (e.g. NIL/CLEAR) form groups; each group must match exactly one leaf.
function VM.buildOpcodeMap(leaves, templates)
	-- group templates by skeleton
	local groups = {}
	local groupOf = {}
	for name, skel in pairs(templates) do
		if not groups[skel] then groups[skel] = {} end
		table.insert(groups[skel], name)
		groupOf[name] = skel
	end
	-- NOTE: pairs() order varies per process, so when several templates share
	-- one skeleton the chosen semantic (sem[1]) varies too. The dispatcher
	-- decompile retries on failure (see regen2.sh) until a consistent
	-- semantic assignment is found; sorting the groups is NOT correct here
	-- because the positional opcode order, not the name order, decides the
	-- true semantics.
	local map = {}
	local matchedGroups = {}
	for id, body in pairs(leaves) do
		local un = require("prometheus.unparser"):new({ LuaVersion = Enums.LuaVersion.Lua51 })
		local srcTable = {}
		for _, s in ipairs(body.statements or {}) do
			srcTable[#srcTable + 1] = un:unparseStatement(s, 0)
		end
		local src = table.concat(srcTable, "\n")
		local skel = skeletonizeFragment(src)
		local group = groups[skel]
		if not group then
			error("no template matches dispatch leaf id " .. tostring(id) .. " skeleton: " .. skel)
		end
		-- identical bodies (e.g. NIL/CLEAR) may appear on several leaves; that is fine
		matchedGroups[skel] = (matchedGroups[skel] or 0) + 1
		map[id] = group
	end
	-- verify completeness: every group matched by at least one leaf
	for skel, _ in pairs(groups) do
		if not matchedGroups[skel] then
			error("template group not matched by any leaf: " .. skel)
		end
	end
	return map
end

return VM
