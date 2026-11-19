-- control.lua
--
-- Structural analysis over basic blocks of IR statements: dominators,
-- postdominators, natural loops, and recovery of `if`/`while`/`break`
-- structure. Both the control flow flattener and the register VM lifter feed
-- their basic blocks in here, so a single implementation turns a graph back
-- into readable Lua.
--
-- Anything that cannot be structured is reported and the caller falls back to a
-- faithful state machine, which is always valid Lua 5.1.

local Ir = require("deob.ir")

local Control = {}

local MAX_BLOCKS = 1500

--------------------------------------------------------------------------
-- Graph helpers
--------------------------------------------------------------------------

local function buildWorld(blocks, entry)
	local byId = {}
	local count = 0
	for _, block in ipairs(blocks) do
		byId[block.id] = block
		count = count + 1
	end

	local function successorsOf(id)
		local block = byId[id]
		if not block then return {} end
		local term = block.term
		if term.t == "cond" then
			return { term.trueTarget, term.falseTarget }
		elseif term.t == "jmp" then
			if term.target == nil then return {} end
			return { term.target }
		end
		return {}
	end

	local predecessors = {}
	for _, block in ipairs(blocks) do
		predecessors[block.id] = {}
	end
	for _, block in ipairs(blocks) do
		for _, target in ipairs(successorsOf(block.id)) do
			if byId[target] then
				predecessors[target][#predecessors[target] + 1] = block.id
			end
		end
	end

	-- Normalise implicit fallthrough into an explicit jump.
	for index, block in ipairs(blocks) do
		local nextBlock = blocks[index + 1]
		if block.term.t == "none" then
			if nextBlock then
				block.term = { t = "jmp", target = nextBlock.id }
			else
				block.term = { t = "stop" }
			end
		end
	end

	return {
		blocks = byId,
		list = blocks,
		entry = entry,
		count = count,
		successors = successorsOf,
		predecessors = function(id) return predecessors[id] or {} end,
	}
end

local function copySet(source)
	local out = {}
	for key in pairs(source) do out[key] = true end
	return out
end

local function intersectSets(a, b)
	local out = {}
	for key in pairs(a) do
		if b[key] then out[key] = true end
	end
	return out
end

local function sameSet(a, b)
	if a == nil or b == nil then return a == b end
	for key in pairs(a) do if not b[key] then return false end end
	for key in pairs(b) do if not a[key] then return false end end
	return true
end

-- Cooper/Harvey/Kennedy style iterative dominators over the reverse postorder.
local function computeDominators(world, entry, exitNode, reverse)
	local successors = world.successors
	local predecessors = world.predecessors
	if reverse then
		successors, predecessors = predecessors, successors
	end

	local function expand(id)
		local list = successors(id)
		if id == exitNode then return {} end
		return list
	end

	-- Iterative depth-first search producing a reverse postorder.
	local order, index = {}, {}
	local seen = { [entry] = true }
	local stack = { { id = entry, i = 1 } }
	local post = {}
	while #stack > 0 do
		local frame = stack[#stack]
		local list = expand(frame.id)
		if frame.i <= #list then
			local nextId = list[frame.i]
			frame.i = frame.i + 1
			if nextId ~= nil and not seen[nextId] then
				seen[nextId] = true
				stack[#stack + 1] = { id = nextId, i = 1 }
			end
		else
			post[#post + 1] = frame.id
			stack[#stack] = nil
		end
	end
	for i = #post, 1, -1 do order[#order + 1] = post[i] end
	for i, id in ipairs(order) do index[id] = i end

	local dom = {}
	dom[entry] = { [entry] = true }
	for _, id in ipairs(order) do
		if id ~= entry and dom[id] == nil then dom[id] = nil end
	end

	local changed = true
	local iterations = 0
	while changed and iterations < 200 do
		changed = false
		iterations = iterations + 1
		for _, id in ipairs(order) do
			if id ~= entry then
				local newSet = nil
				for _, parent in ipairs(predecessors(id)) do
					if index[parent] and dom[parent] then
						if not newSet then
							newSet = copySet(dom[parent])
						else
							newSet = intersectSets(newSet, dom[parent])
						end
					end
				end
				if not newSet then newSet = {} end
				newSet[id] = true
				if not sameSet(dom[id], newSet) then
					dom[id] = newSet
					changed = true
				end
			end
		end
	end
	return dom, order, index
end

--------------------------------------------------------------------------
-- Natural loops
--------------------------------------------------------------------------

local function findLoops(world, dominators)
	local loops = {}
	local bodies = {}
	for _, block in ipairs(world.list) do
		local id = block.id
		local domSet = dominators[id]
		for _, target in ipairs(world.successors(id)) do
			if target ~= id and domSet and domSet[target] and world.blocks[target] then
				-- Back edge: id -> target, and target dominates id.
				local header = target
				loops[header] = loops[header] or {
					header = header,
					latches = {},
					body = { [header] = true },
					exits = {},
				}
				local loop = loops[header]
				loop.latches[#loop.latches + 1] = id

				-- Collect the natural loop body by walking predecessors from the
				-- latch until the header is reached.
				local worklist = { id }
				loop.body[id] = true
				while #worklist > 0 do
					local current = table.remove(worklist)
					if current ~= header then
						for _, parent in ipairs(world.predecessors(current)) do
							if not loop.body[parent] then
								loop.body[parent] = true
								worklist[#worklist + 1] = parent
							end
						end
					end
				end
				bodies[header] = true
			end
		end
	end

	for _, loop in pairs(loops) do
		for member in pairs(loop.body) do
			for _, target in ipairs(world.successors(member)) do
				if not loop.body[target] then loop.exits[target] = true end
			end
		end
	end

	return loops
end

--------------------------------------------------------------------------
-- Structuring
--------------------------------------------------------------------------

local function emptyBlock()
	return { statements = {} }
end

-- Verify that `target` can be reached from `start` without leaving the region.
local function reaches(world, start, target, limit)
	if start == target then return true end
	local visited = { [start] = true }
	local queue = { start }
	local steps = 0
	while #queue > 0 do
		local current = table.remove(queue, 1)
		steps = steps + 1
		if steps > limit then return false end
		for _, next in ipairs(world.successors(current)) do
			if next == target then return true end
			if world.blocks[next] and not visited[next] then
				visited[next] = true
				queue[#queue + 1] = next
			end
		end
	end
	return false
end

local function tryStructure(world, postdominators, loops)
	local placed = {}
	local structRegion

	local function contains(set, id)
		return set ~= nil and set[id] == true
	end

	local function structureLoop(loop)
		local header = world.blocks[loop.header]
		if not header then return nil end
		local term = header.term
		if term.t ~= "cond" then return nil end

		local exitTarget, bodyTarget, exitCond
		if not contains(loop.body, term.trueTarget) then
			exitTarget, bodyTarget, exitCond = term.trueTarget, term.falseTarget, term.cond
		elseif not contains(loop.body, term.falseTarget) then
			exitTarget, bodyTarget, exitCond = term.falseTarget, term.trueTarget, Ir.negate(term.cond)
		else
			return nil
		end
		if not loop.body[bodyTarget] then return nil end

		local follow = loop.follow
		if exitTarget ~= follow and follow ~= nil then
			-- Multiple exits are not structured; the state machine handles them.
			return nil
		end

		local prelude = emptyBlock()
		for _, statement in ipairs(header.stmts) do
			prelude.statements[#prelude.statements + 1] = statement
		end

		local stopSet = { [loop.header] = true }
		local ok, body = structRegion(bodyTarget, follow, stopSet, follow)
		if not ok then return nil end

		local statements = {}
		for _, statement in ipairs(prelude.statements) do
			statements[#statements + 1] = statement
		end
		local loopBody
		if #prelude.statements == 0 then
			loopBody = body
		else
			loopBody = emptyBlock()
			for _, statement in ipairs(prelude.statements) do
				loopBody.statements[#loopBody.statements + 1] = statement
			end
			loopBody.statements[#loopBody.statements + 1] = Ir.ifThen(exitCond, {
				statements = { Ir.breakStmt() },
			})
			for _, statement in ipairs(body.statements) do
				loopBody.statements[#loopBody.statements + 1] = statement
			end
		end

		if #prelude.statements == 0 then
			return Ir.whileDo(Ir.negate(exitCond), loopBody)
		end
		return Ir.whileDo(Ir.bool(true), loopBody)
	end

	function structRegion(startId, follow, stops, breaks)
		stops = stops or {}
		local out = emptyBlock()
		local current = startId
		local guard = 0
		while current ~= nil and current ~= follow and not stops[current] do
			guard = guard + 1
			if guard > world.count * 6 + 32 then return false end
			local block = world.blocks[current]
			if not block then return false end
			if placed[current] then return false end
			placed[current] = true

			local loop = loops[current]
			if loop then
				local node = structureLoop(loop)
				if not node then return false end
				out.statements[#out.statements + 1] = node
				current = loop.follow
			else
				for _, statement in ipairs(block.stmts) do
					out.statements[#out.statements + 1] = statement
				end
				local term = block.term
				if term.t == "ret" then
					out.statements[#out.statements + 1] = Ir.returnStmt(term.values or {})
					return true, out
				elseif term.t == "stop" then
					return true, out
				elseif term.t == "jmp" then
					local target = term.target
					if target == nil or target == follow or stops[target] then
						return true, out
					end
					if placed[target] then return false end
					current = target
				elseif term.t == "cond" then
					local trueTarget, falseTarget = term.trueTarget, term.falseTarget
					if breaks ~= nil and (trueTarget == breaks or falseTarget == breaks) then
						-- One arm leaves the enclosing loop.
						local cond, nextTarget
						if falseTarget == breaks then
							cond, nextTarget = term.cond, trueTarget
						else
							cond, nextTarget = Ir.negate(term.cond), falseTarget
						end
						out.statements[#out.statements + 1] = Ir.ifThen(cond, {
							statements = { Ir.breakStmt() },
						})
						if nextTarget == nil or nextTarget == follow or nextTarget == breaks
							or stops[nextTarget] then
							return true, out
						end
						current = nextTarget
					else
						local join = postdominators[current]
						if join == 0 then join = nil end
						if join ~= nil and (not world.blocks[join] or placed[join]
							or stops[join] or join == breaks) then
							join = nil
						end
						if join == nil then join = follow end
						if join ~= nil and (not reaches(world, trueTarget, join, world.count * 4 + 16)
							or not reaches(world, falseTarget, join, world.count * 4 + 16)) then
							return false
						end
						local thenBody
						if join ~= nil and trueTarget == join then
							thenBody = emptyBlock()
						else
							local ok, body = structRegion(trueTarget, join, stops, breaks)
							if not ok then return false end
							thenBody = body
						end
						local elseBody
						if join ~= nil and falseTarget == join then
							elseBody = nil
						else
							local ok, body = structRegion(falseTarget, join, stops, breaks)
							if not ok then return false end
							elseBody = body
						end
						out.statements[#out.statements + 1] = Ir.ifElse(term.cond, thenBody, elseBody)
						if join == nil then return true, out end
						current = join
					end
				else
					return false
				end
			end
		end
		return true, out
	end

	local ok, result = structRegion(world.entry, nil, {})
	if not ok then return nil end
	return result
end

--------------------------------------------------------------------------
-- State machine fallback
--------------------------------------------------------------------------

local function stateMachine(world, options)
	local stateName = (options and options.stateName) or "__state"
	local order, index = {}, {}
	for i, block in ipairs(world.list) do
		order[i] = block.id
		index[block.id] = i
	end

	local clauses = {}
	for i, block in ipairs(world.list) do
		local body = emptyBlock()
		for _, statement in ipairs(block.stmts) do
			body.statements[#body.statements + 1] = statement
		end
		local term = block.term
		if term.t == "ret" then
			body.statements[#body.statements + 1] = Ir.returnStmt(term.values or {})
		elseif term.t == "stop" then
			body.statements[#body.statements + 1] = Ir.breakStmt()
		elseif term.t == "jmp" then
			if index[term.target] then
				body.statements[#body.statements + 1] = Ir.assign(
					{ Ir.var(stateName) }, { Ir.num(index[term.target]) })
			else
				body.statements[#body.statements + 1] = Ir.breakStmt()
			end
		elseif term.t == "cond" then
			local trueState = index[term.trueTarget]
			local falseState = index[term.falseTarget]
			local thenBody = emptyBlock()
			if trueState then
				thenBody.statements[#thenBody.statements + 1] = Ir.assign(
					{ Ir.var(stateName) }, { Ir.num(trueState) })
			else
				thenBody.statements[#thenBody.statements + 1] = Ir.breakStmt()
			end
			local elseBody = emptyBlock()
			if falseState then
				elseBody.statements[#elseBody.statements + 1] = Ir.assign(
					{ Ir.var(stateName) }, { Ir.num(falseState) })
			else
				elseBody.statements[#elseBody.statements + 1] = Ir.breakStmt()
			end
			body.statements[#body.statements + 1] = Ir.ifElse(term.cond, thenBody, elseBody)
		end
		clauses[#clauses + 1] = {
			cond = Ir.bin("==", Ir.var(stateName), Ir.num(i)),
			body = body,
		}
	end

	local loopBody = emptyBlock()
	loopBody.statements[#loopBody.statements + 1] = { k = "if", clauses = clauses, elseBlock = nil }
	loopBody.statements[#loopBody.statements + 1] = Ir.breakStmt()

	local result = emptyBlock()
	result.statements[#result.statements + 1] = Ir.locals({ stateName },
		{ Ir.num(index[world.entry] or 1) })
	result.statements[#result.statements + 1] = Ir.whileDo(Ir.bool(true), loopBody)
	return result
end

--------------------------------------------------------------------------
-- Entry point
--------------------------------------------------------------------------

-- blocks: array of { id = number, stmts = { IR statement }, term = terminator }
--   term = { t = "jmp", target = id }
--        | { t = "cond", cond = IR expression, trueTarget = id, falseTarget = id }
--        | { t = "ret", values = { IR expression } }
--        | { t = "stop" }
--        | { t = "none" }   (fall through to the next block)
function Control.structure(blocks, entry, options)
	options = options or {}
	if #blocks == 0 then return { ok = true, code = emptyBlock(), fallback = false } end

	local world = buildWorld(blocks, entry)
	if world.count > MAX_BLOCKS then
		return { ok = true, code = stateMachine(world, options), fallback = true }
	end

	local trimSet = {}
	local function blocked(id) return trimSet[id] ~= nil end

	-- Dominators from the entry block.
	local dominators = computeDominators(world, entry, nil, false)

	-- Postdominators: run the same algorithm on the reversed graph with a
	-- virtual exit node 0 that every terminating block points at.
	local exitNode = 0
	local reverseWorld = {
		blocks = world.blocks,
		list = world.list,
		count = world.count,
		successors = function(id)
			if id == exitNode then return {} end
			local list = world.predecessors(id)
			local block = world.blocks[id]
			local term = block and block.term
			if term and (term.t == "ret" or term.t == "stop") then
				local out = {}
				for _, entryId in ipairs(list) do out[#out + 1] = entryId end
				out[#out + 1] = exitNode
				return out
			end
			if #list == 0 then return { exitNode } end
			return list
		end,
		predecessors = function(id)
			if id == exitNode then
				local out = {}
				for _, block in ipairs(world.list) do
					if block.term.t == "ret" or block.term.t == "stop" then
						out[#out + 1] = block.id
					end
				end
				return out
			end
			return world.successors(id)
		end,
	}
	local postdominators = computeDominators(reverseWorld, exitNode, nil, false)

	local loops = findLoops(world, dominators)
	for _, loop in pairs(loops) do
		local header = loop.header
		loop.follow = postdominators[header]
		if loop.follow == exitNode then loop.follow = nil end
	end

	local ok, result = pcall(tryStructure, world, postdominators, loops)
	if ok and result then
		return { ok = true, code = result, fallback = false }
	end

	return { ok = true, code = stateMachine(world, options), fallback = true }
end

return Control
