local function fib(n)
  if n < 2 then return n end
  return fib(n-1) + fib(n-2)
end
local secret = "hunter2_mobile_infantry"
local t = {}
for i = 1, 5 do
  t[i] = fib(i) * 10 + 42
end
print("hello", secret, t[1], t[5], fib(10))
if t[5] > 100 then print("big number", #secret) else print("small") end
