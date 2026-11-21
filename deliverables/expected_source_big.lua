-- clean3.lua: stress sample #3 for the Prometheus deobfuscator.
-- Larger-than-50-line program exercising recursion, closures, upvalues,
-- varargs, multiple returns, hand-written sort, string ops, loops and
-- branches. Output is fully deterministic.

local function fib(n)
    if n < 2 then return n end
    return fib(n - 1) + fib(n - 2)
end

local function gcd(a, b)
    while b ~= 0 do
        local t = b
        b = a % b
        a = t
    end
    return a
end

local function lcm(a, b)
    return (a * b) / gcd(a, b)
end

local function bounds(...)
    local lo, hi
    local first = true
    for _, v in ipairs({ ... }) do
        if first then
            lo, hi = v, v
            first = false
        else
            if v < lo then lo = v end
            if v > hi then hi = v end
        end
    end
    return lo, hi
end

local calls = 0
local function makeCounter(tag)
    local n = 0
    return function(step)
        n = n + step
        calls = calls + 1
        return tag .. ":" .. n
    end
end

local ca = makeCounter("alpha")
local cb = makeCounter("beta")

local function sortInPlace(t)
    for i = 2, #t do
        local v = t[i]
        local j = i - 1
        while j >= 1 and t[j] > v do
            t[j + 1] = t[j]
            j = j - 1
        end
        t[j + 1] = v
    end
    return t
end

local function joinWith(sep, ...)
    return table.concat({ ... }, sep)
end

local nums = {}
for i = 1, 10 do
    nums[i] = (i * 37) % 41 + fib(i % 7)
    ca(i)
end

sortInPlace(nums)

local acc = 0
local idx = 1
while idx <= #nums do
    acc = acc + nums[idx] * idx
    if acc > 900 then
        break
    end
    idx = idx + 1
end

local clamp = 0
repeat
    clamp = clamp + 7
until clamp >= 30

local grid = {}
for r = 1, 4 do
    local row = ""
    for c = 1, r do
        row = row .. "*"
    end
    grid[r] = row
end

local secret = "prometheus"
local masked = ""
for k = 1, #secret do
    local ch = secret:sub(k, k)
    if k % 2 == 0 then
        masked = masked .. string.upper(ch)
    else
        masked = masked .. ch
    end
end

print(joinWith("|", "A", fib(12), fib(15), gcd(48, 36), lcm(6, 8)))
print("B " .. table.concat(nums, ","))
print("C " .. acc .. " " .. idx .. " " .. clamp)
print("D " .. ca(0) .. " " .. cb(5) .. " " .. cb(2) .. " " .. calls)
print("E", bounds(4, -2, 9, 7))
print("F " .. table.concat(grid, "/"))
print("G " .. masked)
if acc > 900 then
    print("H branch-high", #masked)
elseif #nums == 10 then
    print("H branch-mid")
else
    print("H branch-low")
end
