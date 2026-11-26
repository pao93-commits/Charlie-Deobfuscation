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
-- stats {'functions': 1, 'errors': 0, 'fallbacks': 0}, 0 constant requests
