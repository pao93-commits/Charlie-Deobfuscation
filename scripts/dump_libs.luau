--!nocheck
-- dump_libs.luau -- list actual members of each library in bin/luau
local function members(t)
  local names = {}
  for k in t do names[#names+1] = tostring(k) end
  table.sort(names)
  return table.concat(names, ",")
end
print("math = " .. members(math))
print("debug = " .. members(debug))
print("utf8 = " .. members(utf8))
print("coroutine = " .. members(coroutine))
print("string = " .. members(string))
print("table = " .. members(table))
print("buffer = " .. members(buffer))
print("bit32 = " .. members(bit32))
print("vector = " .. members(vector))
print("os = " .. members(os))
