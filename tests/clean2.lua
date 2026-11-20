-- complex test program: exercises closures, upvalues, varargs, loops,
-- string ops, tables, recursion, multiple functions -- good devirt stress
local function fib(n)
  if n < 2 then return n end
  return fib(n-1) + fib(n-2)
end

local counter = 0
local function makeAcc(start)
  local acc = start
  return function(delta)
    acc = acc + delta
    counter = counter + 1
    return acc
  end
end

local acc1 = makeAcc(100)
local acc2 = makeAcc(0)

local words = {"alpha", "beta", "gamma", "delta"}
local joined = ""
for i, w in ipairs(words) do
  joined = joined .. w .. (i < #words and "-" or "")
end

local function sum(...)
  local s = 0
  for _, v in ipairs({...}) do s = s + v end
  return s
end

local t = {}
for i = 1, 8 do
  t[i] = fib(i) * 3 + sum(i, i*2)
  acc1(i)
  acc2(fib(i))
end

local function rev(s)
  local r = ""
  for i = #s, 1, -1 do r = r .. s:sub(i, i) end
  return r
end

print(joined)
print(acc1(0), acc2(0), counter)
print(t[1], t[5], t[8])
print(rev("devirtualize"), sum(1, 2, 3, 4, 5))
if t[8] > 200 then
  print("large", #joined)
else
  print("compact")
end
