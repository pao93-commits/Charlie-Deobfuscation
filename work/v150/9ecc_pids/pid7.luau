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
-- stats {'functions': 1, 'errors': 0, 'fallbacks': 0}, 0 constant requests
