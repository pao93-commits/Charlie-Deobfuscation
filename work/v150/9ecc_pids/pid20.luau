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
-- stats {'functions': 1, 'errors': 0, 'fallbacks': 0}, 0 constant requests
