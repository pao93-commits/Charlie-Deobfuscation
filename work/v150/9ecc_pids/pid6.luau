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
-- stats {'functions': 1, 'errors': 0, 'fallbacks': 0}, 0 constant requests
