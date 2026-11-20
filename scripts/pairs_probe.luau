--!nocheck
print("A_START")
local function keys(t)
	local a = {}
	for k in pairs(t) do a[#a + 1] = tostring(k) end
	return table.concat(a, "|")
end
print("PAIRS_BIT32=" .. keys(bit32))
print("PAIRS_STRING=" .. keys(string))
print("PAIRS_BUFFER=" .. keys(buffer))
print("PAIRS_MATH=" .. keys(math))
print("PAIRS_TASK=" .. keys(task))
print("PAIRS_COROUTINE=" .. keys(coroutine))
print("PAIRS_UTF8=" .. keys(utf8))
print("PAIRS_OS=" .. keys(os))
print("PAIRS_TABLE=" .. keys(table))
print("PAIRS_VECTOR=" .. keys(vector))
print("A_END")
