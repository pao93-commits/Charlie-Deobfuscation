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
-- stats {'functions': 2, 'errors': 0, 'fallbacks': 0}, 0 constant requests
