-- clean4.lua: longer stress sample #4 for the Prometheus deobfuscator.
-- ~200 lines exercising recursion, closures, upvalues, varargs, multiple
-- returns, string ops, nested loops, matrix math and branches.
-- Output is fully deterministic.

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

local function sum(t)
    local acc = 0
    for i = 1, #t do
        acc = acc + t[i]
    end
    return acc
end

local function reverse(t)
    local out = {}
    for i = #t, 1, -1 do
        out[#out + 1] = t[i]
    end
    return out
end

local function matMul(a, b, n)
    local c = {}
    for i = 1, n do
        c[i] = {}
        for j = 1, n do
            local acc = 0
            for k = 1, n do
                acc = acc + a[i][k] * b[k][j]
            end
            c[i][j] = acc
        end
    end
    return c
end

local function matStr(m, n)
    local rows = {}
    for i = 1, n do
        local parts = {}
        for j = 1, n do
            parts[j] = tostring(m[i][j])
        end
        rows[i] = table.concat(parts, ",")
    end
    return table.concat(rows, ";")
end

local function charMix(s)
    local out = ""
    for k = 1, #s do
        local ch = s:sub(k, k)
        if k % 3 == 0 then
            out = out .. string.upper(ch)
        elseif k % 2 == 0 then
            out = out .. string.reverse(ch)
        else
            out = out .. ch
        end
    end
    return out
end

local function countVowels(s)
    local n = 0
    for k = 1, #s do
        local ch = s:sub(k, k)
        if ch == "a" or ch == "e" or ch == "i" or ch == "o" or ch == "u" then
            n = n + 1
        end
    end
    return n
end

local function collatz(n)
    local steps = 0
    while n ~= 1 do
        if n % 2 == 0 then
            n = n / 2
        else
            n = 3 * n + 1
        end
        steps = steps + 1
    end
    return steps
end

local function digits(n)
    local out = {}
    if n == 0 then return { 0 } end
    while n > 0 do
        out[#out + 1] = n % 10
        n = math.floor(n / 10)
    end
    return reverse(out)
end

local nums = {}
for i = 1, 12 do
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

local ma = { { 1, 2 }, { 3, 4 } }
local mb = { { 5, 6 }, { 7, 8 } }
local mc = matMul(ma, mb, 2)

local tri = 0
for i = 1, 20 do
    for j = 1, i do
        tri = tri + j
    end
end

local steps7 = collatz(7)
local digits9 = digits(907)

print("A|" .. joinWith("|", "A", fib(12), fib(15), gcd(48, 36), lcm(6, 8)))
print("B " .. table.concat(nums, ","))
print("C " .. acc .. " " .. idx .. " " .. clamp)
print("D " .. ca(0) .. " " .. cb(5) .. " " .. cb(2) .. " " .. calls)
print("E", bounds(4, -2, 9, 7))
print("F " .. table.concat(grid, "/"))
print("G " .. masked)
print("H sum=" .. sum(nums) .. " rev=" .. table.concat(reverse(nums), "."))
print("I " .. matStr(mc, 2))
print("J tri=" .. tri)
print("K mix=" .. charMix("prometheus") .. " vowels=" .. countVowels("prometheus"))
print("L steps7=" .. steps7 .. " d907=" .. table.concat(digits9, ""))
if acc > 900 then
    print("M branch-high", #masked, #nums)
elseif sum(nums) > 200 then
    print("M branch-mid")
else
    print("M branch-low")
end
