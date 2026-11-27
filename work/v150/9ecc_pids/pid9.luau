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
-- stats {'functions': 1, 'errors': 0, 'fallbacks': 0}, 0 constant requests
