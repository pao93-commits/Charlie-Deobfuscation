local r2 = 0
while r2 <= 0 do
	coroutine.yield(upv1)
	coroutine.yield(upv2)
	r2 = 1
end
-- stats {'functions': 1, 'errors': 0, 'fallbacks': 0}, 0 constant requests
