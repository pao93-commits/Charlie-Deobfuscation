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
-- stats {'functions': 1, 'errors': 0, 'fallbacks': 0}, 0 constant requests
