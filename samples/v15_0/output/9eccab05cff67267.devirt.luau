-- 9eccab05cff67267 -- inner VM program, lifted per-proto from the nested
-- machine's proto dump (work/v150/9ecc_pids/inner_machine_protos.json).
--
-- The sample is a nested Luraph v15 protection: outer machine -> VM chunk
-- (152,453B, committed as *_chunk_152453_881197099.luau) -> this program.
-- The chunk's closure maker produced 24 protos (21 pids + 3 VM object
-- tables t8/t26/t170, one shared closure maker at chunk offset 0,105347).
--
-- 20 of 21 pids lift cleanly (below, in pid order). The root bootstrap
-- (pid 1) stores the machine table itself into a register at table 206:34
-- and its full unstructure walk does not terminate in the reference
-- lifter, so its recovered form is documented by the per-instruction dump
-- in work/v150/runs and by the dynamic trace instead.
--
-- Dynamic behavior (trace, run 2 of the outer pipeline): folder "384083980"
-- create/WaitForChild/Destroy, ChildRemoved + DescendantAdded handler
-- connect/disconnect pairs on HttpService and RunService, metatable-lock
-- and Changed probes, then print("in precheck ~ 25ms was here").

-- ==================== inner VM proto pid 1 ====================
do
error("devirt: storing a non-empty VM table into a register (at 206:34)")
-- lift stats {'functions': 1, 'errors': 1, 'fallbacks': 0}, 0 constant requests
end

-- ==================== inner VM proto pid 2 ====================
do
-- lift stats {'functions': 1, 'errors': 0, 'fallbacks': 0}, 0 constant requests
end

-- ==================== inner VM proto pid 3 ====================
do
local r2 = 1
while true do
	if r2 <= 5 then
		if r2 <= 2 then
			if r2 <= 0 then
				upv6()
				r2 = not upv7(upv1) and 10 or 9
			elseif r2 <= 1 then
				r2 = r20 == 19998 and 2 or 6
			else
				upv1()
				upv2 = (589117 * upv2 + 2378429) % 268435456
				upv2 = (66839 * upv2 + 229786151) % 268435456
				r20 = (130719 * upv2 + 122802009) % 268435456
				r2 = 5
			end
			continue
		end
		if r2 <= 3 then
			return
		end
		if r2 <= 4 then
			upv2 = (688203 * upv2 + 118931769) % 268435456
			return
		end
		upv2 = r20
		upv2 = (419619 * upv2 + 117343389) % 268435456
		upv2 = (872715 * upv2 + 13360195) % 268435456
		upv2 = (822349 * upv2 + 113397669) % 268435456
		return
	else
		if r2 <= 8 then
			if r2 <= 6 then
				upv3(r20 + 1)
				r2 = r20 == 19997 and 7 or 8
			elseif r2 <= 7 then
				r2 = not upv4(upv1, upv5) and 4 or 0
			else
				upv2 = (192259 * upv2 + 31651419) % 268435456
				upv2 = (419795 * upv2 + 252357405) % 268435456
				r2 = 3
			end
			continue
		end
		if r2 <= 9 then
			r2 = upv4(upv8, upv9) and 11 or 8
			continue
		end
		if r2 <= 10 then
			break
		end
		upv2 = (595565 * upv2 + 57319161) % 268435456
		upv2 = (571301 * upv2 + 114623903) % 268435456
		r2 = 8
	end
end
upv2 = (427083 * upv2 + 79984983) % 268435456
-- lift stats {'functions': 1, 'errors': 0, 'fallbacks': 0}, 0 constant requests
end

-- ==================== inner VM proto pid 4 ====================
do
local r2 = 0
local r4 = nil
local r6 = nil
while true do
	if r2 <= 0 then
		upv1 = (26081 * upv1 + 223621093) % 268435456
		upv1 = (682873 * upv1 + 209091935) % 268435456
		r4 = 298313 * upv1
		r2 = 2
		r6 = 226538949
		continue
	end
	if not (r2 <= 1) then
		upv1 = (r4 + r6) % 268435456
		upv1 = (561993 * upv1 + 31883483) % 268435456
		upv1 = (677843 * upv1 + 124093755) % 268435456
		r2 = 1
		continue
	end
	break
end
-- lift stats {'functions': 1, 'errors': 0, 'fallbacks': 0}, 0 constant requests
end

-- ==================== inner VM proto pid 5 ====================
do
local r2 = 0
while r2 <= 0 do
	upv1 = (463545 * upv1 + 240105855) % 268435456
	upv1 = (934249 * upv1 + 259360465) % 268435456
	r2 = 1
end
-- lift stats {'functions': 1, 'errors': 0, 'fallbacks': 0}, 0 constant requests
end

-- ==================== inner VM proto pid 6 ====================
do
local r1 = 6
local r3 = nil
while true do
	if not (r1 <= 2) then
		if r1 <= 4 then
			if r1 <= 3 then
				upv2()
				upv3 = (1015393 * upv3 + 60238601) % 268435456
				upv3 = (929955 * upv3 + 92758009) % 268435456
				upv3 = (229845 * upv3 + 161513501) % 268435456
				r3 = 902251 * upv3
				r1 = 1
			else
				upv3 = (100535 * upv3 + 40799149) % 268435456
				upv3 = (984263 * upv3 + 103450543) % 268435456
				upv5()
				r1 = 0
			end
		elseif r1 <= 5 then
			r1 = upv1 == 2498 and 2 or 4
		else
			upv1 += 1
			r1 = upv1 == 2499 and 3 or 5
		end
		continue
	end
	if r1 <= 0 then
		return
	end
	if r1 <= 1 then
		break
	end
	upv4()
	r1 = 4
end
upv3 = (r3 + 74106533) % 268435456
upv3 = (25553 * upv3 + 184620735) % 268435456
upv3 = (771933 * upv3 + 134984835) % 268435456
upv3 = (567633 * upv3 + 133361829) % 268435456
-- lift stats {'functions': 1, 'errors': 0, 'fallbacks': 0}, 0 constant requests
end

-- ==================== inner VM proto pid 7 ====================
do
local r9 = 4
local r6 = nil
while true do
	if r9 <= 1 then
		if r9 <= 0 then
			local r2 = r23 % 256
			r23 = (r23 - r2) / 256
			upv1 += 1
			upv2[upv1] = r2
			r9 = 2
		else
			r6 = r6[4]
			r9 = 3
		end
		continue
	end
	if r9 <= 2 then
		local r3 = r6[3]
		local r4 = r6[2]
		local r2_1 = r6[1] + r3
		local r3_1 = r3 <= 0
		local r5 = not r3_1
		local r7 = r2_1 >= r4
		local r4_1 = r2_1 <= r4
		r3_1 = r3_1 and r7
		r3_1 = r3_1 or r5 and r4_1
		r6[1] = r2_1
		if r3_1 then
			r9 = 0
			r24 = r2_1
		else
			r9 = 1
		end
		continue
	end
	if not (r9 <= 3) then
		r9 = 2
		r6 = { 0, r24 + 0, 1, r6, nil }
		continue
	end
	break
end
-- lift stats {'functions': 1, 'errors': 0, 'fallbacks': 0}, 0 constant requests
end

-- ==================== inner VM proto pid 8 ====================
do
local r2 = 0
while r2 <= 0 do
	coroutine.yield(upv1)
	coroutine.yield(upv2)
	r2 = 1
end
-- lift stats {'functions': 1, 'errors': 0, 'fallbacks': 0}, 0 constant requests
end

-- ==================== inner VM proto pid 9 ====================
do
local r1 = 7
local r2 = nil
while true do
	if r1 <= 4 then
		if r1 <= 1 then
			if r1 <= 0 then
				return r25
			end
			return false
		end
		if r1 <= 2 then
			r25 = r26 == nil
			r1 = 5
		elseif r1 <= 3 then
			local r3_1 = not upv2[not r26]
			if r3_1 then
				r1 = 2
			else
				r1 = 5
				r25 = r3_1
			end
		else
			upv1[r25] = true
			local r4 = upv1[r26]
			upv1[r25] = nil
			r1 = 0
			r25 = r4
		end
	else
		if r1 <= 6 then
			if r1 <= 5 then
				r1 = r25 and 8 or 1
			else
				r2 = r25 == nil
				r1 = 9
			end
			continue
		end
		if r1 <= 7 then
			local r3 = not upv2[not r25]
			if r3 then
				r1 = 6
			else
				r1 = 9
				r2 = r3
			end
			continue
		end
		if r1 <= 8 then
			break
		end
		r1 = r2 and 3 or 4
	end
end
return true
-- lift stats {'functions': 1, 'errors': 0, 'fallbacks': 0}, 0 constant requests
end

-- ==================== inner VM proto pid 10 ====================
do
local r1 = 1
while not (r1 <= 0) do
	upv1 += 1
	upv2[upv1] = r23 % 256
	r1 = 0
end
-- lift stats {'functions': 1, 'errors': 0, 'fallbacks': 0}, 0 constant requests
end

-- ==================== inner VM proto pid 11 ====================
do
local r2 = 1
while not (r2 <= 0) do
	upv1 = coroutine.running()
	r2 = 0
end
-- lift stats {'functions': 1, 'errors': 0, 'fallbacks': 0}, 0 constant requests
end

-- ==================== inner VM proto pid 12 ====================
do
local r4 = 0
while r4 <= 0 do
	coroutine.yield()
	r4 = 1
end
-- lift stats {'functions': 1, 'errors': 0, 'fallbacks': 0}, 0 constant requests
end

-- ==================== inner VM proto pid 13 ====================
do
-- lift stats {'functions': 1, 'errors': 0, 'fallbacks': 0}, 0 constant requests
end

-- ==================== inner VM proto pid 14 ====================
do
local r2 = 1
while not (r2 <= 0) do
	for r33 in next, r30, nil do
		r31[upv1(r33)] = nil
	end
	for r33_1 in next, r31, nil do
		upv2()
	end
	r2 = 0
end
-- lift stats {'functions': 1, 'errors': 0, 'fallbacks': 0}, 0 constant requests
end

-- ==================== inner VM proto pid 15 ====================
do
local r9 = 7
local r7 = nil
local r24 = nil
local r10 = nil
while true do
	if not (r9 <= 3) then
		if r9 <= 5 then
			if r9 <= 4 then
				r26 = bit32.bxor(r26, 1568391648)
				r9 = 2
			else
				r7 = r7[5]
				r9 = 4
			end
		elseif r9 <= 6 then
			r26 = r26 * 16777619 % 4294967296
			r9 = 3
		else
			r24 = { string.byte(r26, 1, -1) }
			r9 = 3
			r26 = 2166136261
			r7 = { nil, 0, 1, #r24 + 0, r7 }
		end
		continue
	end
	if r9 <= 1 then
		if r9 <= 0 then
			r26 = bit32.bxor(r26, r24[r10])
			r9 = r26 < 134217728 and 6 or 1
		else
			local r2 = r26 % 65536
			r26 = (((r26 - r2) / 65536 * 403 + r2 * 256) * 65536 + r2 * 403) % 4294967296
			r9 = 3
		end
		continue
	end
	if not (r9 <= 2) then
		local r4 = r7[3]
		local r5 = r7[4]
		local r3 = r7[2] + r4
		local r4_1 = r4 <= 0
		local r6 = not r4_1
		local r11 = r3 >= r5
		local r5_1 = r3 <= r5
		r11 = r4_1 and r11
		r11 = r11 or r6 and r5_1
		r7[2] = r3
		if r11 then
			r9 = 0
			r10 = r3
		else
			r9 = 5
		end
		continue
	end
	break
end
return r26
-- lift stats {'functions': 1, 'errors': 0, 'fallbacks': 0}, 0 constant requests
end

-- ==================== inner VM proto pid 16 ====================
do
local r2 = 7
local r5 = nil
local r6 = nil
while true do
	if not (r2 <= 15) then
		if r2 <= 23 then
			if r2 <= 19 then
				if r2 <= 17 then
					if r2 <= 16 then
						local r22_2 = getmetatable(r18)
						r2 = not upv4("The metatable is locked", r22_2) and 15 or 6
					else
						r2 = not upv4(#r5, #r6) and 18 or 27
					end
				elseif r2 <= 18 then
					upv3()
					r2 = 27
				else
					local r7 = false
					r19 = r18.DescendantAdded:Connect(function()
						local s2 = 1
						while not (s2 <= 0) do
							r7 = true
							s2 = 0
						end
					end)
					r2 = upv5[not r7] and 20 or 11
				end
			elseif r2 <= 21 then
				if r2 <= 20 then
					upv3()
					r2 = 11
				else
					upv3()
					r2 = 10
				end
			elseif r2 <= 22 then
				r19 = r18.Changed
				r5 = r18.Changed
				r2 = upv4(r19, r5) and 23 or 25
			else
				upv3()
				r2 = 25
			end
		elseif r2 <= 27 then
			if r2 <= 25 then
				if r2 <= 24 then
					upv3()
					r2 = 30
				else
					r2 = not upv5[not (r19 == r5)] and 21 or 10
				end
			elseif r2 <= 26 then
				upv3()
				r2 = 22
			else
				r2 = not upv4(tostring(r18), r5) and 0 or 4
			end
		elseif r2 <= 29 then
			if r2 <= 28 then
				upv3()
				r2 = 2
			else
				r2 = not upv4(r5, r6) and 24 or 30
			end
		elseif r2 <= 30 then
			r5 = r18.Name
			r6 = r18.Name
			local r22_3 = type(r5)
			r2 = not upv4("string", r22_3) and 13 or 31
		else
			r2 = not upv4(r5, r6) and 3 or 17
		end
		continue
	end
	if not (r2 <= 7) then
		if r2 <= 11 then
			if r2 <= 9 then
				if r2 <= 8 then
					upv3()
					r2 = 19
				else
					upv3()
					r2 = 1
				end
			elseif r2 <= 10 then
				local r21 = r19.Connect
				local r22_1 = r19.Connect
				upv1(r21, "Connect")
				upv1(r22_1, "Connect")
				r2 = upv4(r21, r22_1) and 8 or 19
			else
				r2 = not upv5[not r19.Connected] and 14 or 12
			end
		elseif r2 <= 13 then
			if r2 <= 12 then
				local r9_1 = r19.Disconnect
				upv1(r9_1, "Disconnect")
				upv2(r9_1, nil)
				r9_1(r19)
				r2 = upv5[not r19.Connected] and 5 or 16
			else
				upv3()
				r2 = 31
			end
		elseif r2 <= 14 then
			upv3()
			r2 = 12
		else
			upv3()
			r2 = 6
		end
		continue
	end
	if r2 <= 3 then
		if r2 <= 1 then
			if r2 <= 0 then
				upv3()
				r2 = 4
			else
				local r22 = typeof(r18)
				r2 = not upv4("Instance", r22) and 28 or 2
			end
		elseif r2 <= 2 then
			local r8 = r18.Parent
			local r9 = r18.Parent
			if upv5[not r8] then
				r2 = 29
				r5 = r8
				r6 = r9
			else
				r2 = 30
			end
		else
			upv3()
			r2 = 17
		end
		continue
	end
	if r2 <= 5 then
		if r2 <= 4 then
			r2 = not upv4(r19, r18.ClassName) and 26 or 22
		else
			upv3()
			r2 = 16
		end
		continue
	end
	if not (r2 <= 6) then
		local r22_4 = type(r18)
		r2 = not upv4("userdata", r22_4) and 9 or 1
		continue
	end
	break
end
-- lift stats {'functions': 2, 'errors': 0, 'fallbacks': 0}, 0 constant requests
end

-- ==================== inner VM proto pid 17 ====================
do
local r2 = 1
while not (r2 <= 0) do
	upv1.Parent = upv2
	r2 = 0
end
-- lift stats {'functions': 1, 'errors': 0, 'fallbacks': 0}, 0 constant requests
end

-- ==================== inner VM proto pid 18 ====================
do
local r15 = nil
local r16 = 11
local r28 = nil
local r29 = nil
local r7 = nil
local r9 = nil
local r25 = nil
local r2 = nil
while true do
	if not (r16 <= 14) then
		if r16 <= 22 then
			if r16 <= 18 then
				if r16 <= 16 then
					if r16 <= 15 then
						upv1()
						r16 = 12
					else
						upv1()
						r16 = 1
					end
				elseif r16 <= 17 then
					upv1()
					r16 = 5
				else
					upv1()
					r16 = 3
				end
			elseif r16 <= 20 then
				if r16 <= 19 then
					upv1()
					r16 = 21
				else
					upv1()
					r16 = 27
				end
			elseif r16 <= 21 then
				r16 = not r15 and 23 or 0
			else
				upv1()
				r16 = 6
			end
		elseif r16 <= 26 then
			if r16 <= 24 then
				if r16 <= 23 then
					upv1()
					r16 = 0
				else
					r16 = not r31 and 17 or 5
				end
			elseif r16 <= 25 then
				r16 = not upv2(r9, r25) and 18 or 3
			else
				local r10 = string.sub(r31, r7 + 1, r9 - 1)
				r7 = string.char(string.byte(r31, r7 + 1, r9 - 1))
				string.gsub(r31, ":(%d+)[:\r\n]", function(arg1)
					r15 = arg1
				end)
				r16 = not r28 and 30
				if r16 then
					r31 = r10
				else
					r16 = 4
					r31 = r10
				end
			end
		elseif r16 <= 28 then
			if r16 <= 27 then
				r16 = not upv2(r7, r15) and 7 or 25
			else
				upv1()
				r16 = 24
			end
		elseif r16 <= 29 then
			r16 = not upv2(r28, r31) and 14 or 8
		else
			upv1()
			r16 = 4
		end
		continue
	end
	if r16 <= 6 then
		if r16 <= 2 then
			if r16 <= 0 then
				local r5_1 = r7 + 0
				r25 = r29 + 0
				r2 = r31 + 0
				r16 = not upv2(r28, r29) and 22
				if r16 then
					r28 = r5_1
				else
					r16 = 6
					r28 = r5_1
				end
			elseif r16 <= 1 then
				r16 = not upv2(r2, r28) and 10 or 29
			else
				upv1()
				r16 = 9
			end
		elseif r16 <= 4 then
			if r16 <= 3 then
				r16 = not upv2(r25, r2) and 16 or 1
			else
				r16 = not r29 and 28 or 24
			end
		elseif r16 <= 5 then
			r9 = r28 + 0
			r16 = not r7 and 19 or 21
		else
			r16 = not upv2(r29, r31) and 2 or 9
		end
		continue
	end
	if not (r16 <= 10) then
		if r16 <= 12 then
			if r16 <= 11 then
				r28 = string.match(r31, ":(%d+)[:\r\n]")
				r15 = nil
				r29 = string.gmatch(r31, ":(%d+)[:\r\n]")()
				r7, r9 = string.find(r31, ":(%d+)[:\r\n]")
				r16 = not r7 and 15 or 12
			else
				r16 = not r9 and 13 or 26
			end
		elseif r16 <= 13 then
			upv1()
			r16 = 26
		else
			upv1()
			r16 = 8
		end
		continue
	end
	if not (r16 <= 8) then
		if r16 <= 9 then
			local r8 = r15 + 0
			r16 = not upv2(r31, r7) and 20
			if r16 then
				r31 = r8
			else
				r16 = 27
				r31 = r8
			end
		else
			upv1()
			r16 = 29
		end
		continue
	end
	if r16 <= 7 then
		upv1()
		r16 = 25
		continue
	end
	break
end
return r9
-- lift stats {'functions': 2, 'errors': 0, 'fallbacks': 0}, 0 constant requests
end

-- ==================== inner VM proto pid 19 ====================
do
upv1 = arg1
-- lift stats {'functions': 1, 'errors': 0, 'fallbacks': 0}, 0 constant requests
end

-- ==================== inner VM proto pid 20 ====================
do
local r2 = 6
while true do
	if not (r2 <= 3) then
		if r2 <= 5 then
			if r2 <= 4 then
				upv1()
				r2 = 2
			else
				pcall(setmetatable, r27, nil)
				r2 = 0
			end
		elseif r2 <= 6 then
			r2 = not upv2[not r27] and 1 or 3
		else
			upv1()
			r2 = 5
		end
		continue
	end
	if not (r2 <= 1) then
		if r2 <= 2 then
			local r26 = getmetatable(r27)
			r2 = not upv3(nil, r26) and 7 or 5
		else
			local r26_1 = type(r27)
			r2 = not upv3("table", r26_1) and 4 or 2
		end
		continue
	end
	if not (r2 <= 0) then
		upv1()
		r2 = 3
		continue
	end
	break
end
-- lift stats {'functions': 1, 'errors': 0, 'fallbacks': 0}, 0 constant requests
end

-- ==================== inner VM proto pid 21 ====================
do
local r2 = 1
while not (r2 <= 0) do
	upv1 = true
	r2 = 0
end
-- lift stats {'functions': 1, 'errors': 0, 'fallbacks': 0}, 0 constant requests
end
