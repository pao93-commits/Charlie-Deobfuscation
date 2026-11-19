-- sample.lua
--
-- Input program for the deobfuscation smoke test. Deliberately exercises the
-- constructs Prometheus lowers differently in every preset: recursion,
-- numeric and generic `for`, table constructors, method calls, closures over
-- upvalues, varargs, string methods and concatenation. Fully deterministic so
-- that the original and the deobfuscated program can be compared by output.

local function fib(n)
	if n < 2 then return n end
	return fib(n - 1) + fib(n - 2)
end

local names = { "alpha", "beta", "gamma", "delta" }
local totals = {}
local sum = 0

for i = 1, 8 do
	local value = fib(i)
	totals[#totals + 1] = value
	sum = sum + value
end

local function join(list, separator)
	local out = ""
	for index, item in ipairs(list) do
		if index > 1 then out = out .. separator end
		out = out .. tostring(item)
	end
	return out
end

local counter = 0
local function makeCounter(step)
	return function()
		counter = counter + step
		return counter
	end
end

local bump = makeCounter(3)
bump()
bump()

local object = { name = "widget", count = 4 }
function object:describe()
	return self.name .. ":" .. tostring(self.count)
end

local function sumAll(...)
	local total = 0
	for _, value in ipairs({ ... }) do
		total = total + value
	end
	return total
end

local message = "hello, prometheus"
local upper = message:upper()

print("fib:", join(totals, ","))
print("sum:", sum)
print("counter:", counter)
print("object:", object:describe())
print("varargs:", sumAll(1, 2, 3, 4, 5))
print("strings:", upper)
print("names:", #names, names[2])
