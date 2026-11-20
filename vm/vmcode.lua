-- vmcode.lua: classify the captured proto table graph (random field keys),
-- decode instructions into semantic form.

local VM = {}

-- Classify proto tables and field keys by value-shape voting across all protos.
function VM.classify(graph)
        local protos = {}
	local nprotos = 0
        for id, t in pairs(graph) do
                local n = 0
                local ok = true
                for k, _ in pairs(t) do
                        n = n + 1
                        if type(k) ~= "number" or k < 1024 then ok = false end
                end
                if ok and n == 7 then
                protos[id] = t
                nprotos = nprotos + 1
        end
        end
        if nprotos == 0 then error("no proto tables found in graph") end

        		-- classify field keys by structural voting across all protos
	local fields = {}
	local keyScores = {}  -- k -> {code=n, captures=n, params=n, children=n, constants=n}
	local keySeen = {}
	for _, p in pairs(protos) do
		for k, v in pairs(p) do
			keySeen[k] = true
			if type(v) == "boolean" then
				fields.vararg = fields.vararg or k
			elseif type(v) == "number" then
				fields.maxRegister = fields.maxRegister or k
			elseif type(v) == "table" then
				local nElems = #v
				if nElems > 0 then
					local sc = keyScores[k] or {}
					keyScores[k] = sc
					local okAll = true
					local kind = nil
					local isProtoArr, isLiteralArr = true, true
					local allCaptures, allParams, allInstr = true, true, true
					local anyBoolSecond = false
					for _, e in ipairs(v) do
						local te = type(e)
						if te == "table" then
							isLiteralArr = false
							local nk, allBig = 0, true
							for pk in pairs(e) do
								nk = nk + 1
								if type(pk) ~= "number" or pk < 1024 then allBig = false end
							end
							if not (nk == 7 and allBig) then isProtoArr = false end
							local f1, f2 = e[1], e[2]
							if not (type(f1) == "number" and f1 >= 0 and f1 <= 1 and type(f2) == "number") then
								allCaptures = false
							end
							if not (#e <= 2 and type(f1) == "number" and f1 >= 1
								and (f2 == nil or type(f2) == "boolean")) then
								allParams = false
							end
							if type(f2) == "boolean" then anyBoolSecond = true end
							if not (type(f1) == "number" and f1 >= 1) then
								allInstr = false
							end
						elseif te == "string" or te == "number" or te == "boolean" then
							isProtoArr = false
							allCaptures = false
							allParams = false
							allInstr = false
						else
							okAll = false
						end
					end
					if not okAll then kind = nil
					elseif isProtoArr then kind = "children"
					elseif isLiteralArr then kind = "constants"
					elseif allCaptures then kind = "captures"
					elseif allParams and anyBoolSecond then kind = "params"
					elseif allInstr then kind = "code"
					end
					if kind then sc[kind] = (sc[kind] or 0) + 1 end
				end
			end
		end
	end
	for k, sc in pairs(keyScores) do
		local best, bestN = nil, 0
		for kind, n in pairs(sc) do
			if n > bestN then best, bestN = kind, n end
		end
		if best then
			if fields[best] then
				error("two keys classify as " .. best .. ": " .. tostring(fields[best]) .. " and " .. tostring(k))
			end
			fields[best] = k
		end
	end
	-- leftovers: params/captures may be empty everywhere -> assign remaining keys
	local leftovers = {}
	for k in pairs(keySeen) do
		local used = false
		for _, fk in pairs(fields) do
			if fk == k then used = true end
		end
		if not used then leftovers[#leftovers + 1] = k end
	end
	table.sort(leftovers)
	for _, name in ipairs({ "code", "constants", "params", "vararg", "children", "captures", "maxRegister" }) do
		if not fields[name] then
			if #leftovers == 0 then
				error("field classification failed for " .. name)
			end
			fields[name] = table.remove(leftovers)
		end
	end
	return protos, fields
end

-- Decode one proto into semantic instructions.
-- slots = fetch slots {aSlot, bSlot, cSlot, dSlot}; opMap = randomId -> semantic name.
function VM.decodeProto(proto, fields, slots, opMap)
        local code = proto[fields.code]
        local ins = {}
        for i, enc in ipairs(code) do
                local id = enc[1]
                local sem = opMap[id]
                if type(sem) == "table" then sem = sem[1] end
                if not sem then
                        error("unknown opcode id " .. tostring(id) .. " at pc " .. i)
                end
                ins[i] = {
                        op = sem,
                        a = enc[slots[1]],
                        b = enc[slots[2]],
                        c = enc[slots[3]],
                        d = enc[slots[4]],
                }
        end
        return ins
end

return VM
