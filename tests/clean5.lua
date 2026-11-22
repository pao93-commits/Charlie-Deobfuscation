-- clean5.lua: extended stress sample (~250 lines) for the Prometheus
-- deobfuscator. Deterministic output; exercises closures, upvalue counters,
-- varargs, nested loops, string patterns, table sort/recursion, multiple
-- returns, string library use, numeric formatting and branches.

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

local function minmax(...)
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

local function makeCounter(tag)
    local total = 0
    return function(step)
        total = total + step
        return tag .. ":" .. total
    end
end

local function insertionSort(t)
    for i = 2, #t do
        local key = t[i]
        local j = i - 1
        while j >= 1 and t[j] > key do
            t[j + 1] = t[j]
            j = j - 1
        end
        t[j + 1] = key
    end
    return t
end

local function join(sep, ...)
    return table.concat({ ... }, sep)
end

local function sumTable(t)
    local acc = 0
    for i = 1, #t do
        acc = acc + t[i]
    end
    return acc
end

local function reverseWords(s)
    local parts = {}
    for w in string.gmatch(s, "%a+") do
        parts[#parts + 1] = w
    end
    local out = {}
    for i = #parts, 1, -1 do
        out[#out + 1] = parts[i]
    end
    return table.concat(out, "-")
end

local function countVowels(s)
    local n = 0
    for i = 1, #s do
        local c = string.sub(s, i, i)
        if c == "a" or c == "e" or c == "i" or c == "o" or c == "u" then
            n = n + 1
        end
    end
    return n
end

local function clampChain(t)
    local acc = 0
    local idx = 1
    while idx <= #t do
        acc = acc + t[idx] * idx
        if acc > 400 then
            break
        end
        idx = idx + 1
    end
    return acc, idx
end

local function starRows(n)
    local rows = {}
    for i = 1, n do
        local s = ""
        for _ = 1, i do
            s = s .. "*"
        end
        rows[i] = s
    end
    return rows
end

local function altCase(s)
    local out = ""
    for i = 1, #s do
        local c = string.sub(s, i, i)
        if i % 2 == 0 then
            out = out .. string.upper(c)
        else
            out = out .. c
        end
    end
    return out
end

local function makeAccumulator()
    local items = {}
    return function(x)
        items[#items + 1] = x
        return #items, table.concat(items, "|")
    end
end

local function deepSum(t, depth)
    depth = depth or 0
    local total = 0
    for _, v in ipairs(t) do
        if type(v) == "table" then
            total = total + deepSum(v, depth + 1)
        else
            total = total + v
        end
    end
    return total
end

local function zipMerge(a, b)
    local out = {}
    local i, j = 1, 1
    while i <= #a and j <= #b do
        if a[i] <= b[j] then
            out[#out + 1] = a[i]
            i = i + 1
        else
            out[#out + 1] = b[j]
            j = j + 1
        end
    end
    while i <= #a do
        out[#out + 1] = a[i]
        i = i + 1
    end
    while j <= #b do
        out[#out + 1] = b[j]
        j = j + 1
    end
    return out
end

local function gradeBuckets(scores)
    local low, mid, high = 0, 0, 0
    for _, s in ipairs(scores) do
        if s < 40 then
            low = low + 1
        elseif s < 70 then
            mid = mid + 1
        else
            high = high + 1
        end
    end
    return low, mid, high
end

local calls = 0
local function tracedDouble(x)
    calls = calls + 1
    return x * 2
end

local function repeatUntil7()
    local n = 0
    local flag
    repeat
        n = n + 7
        flag = n >= 30
    until flag
    return n
end

local alpha = makeCounter("alpha")
local beta = makeCounter("beta")

-- build numeric table
local nums = {}
for i = 1, 12 do
    nums[i] = (i * 37) % 41 + fib(i % 7)
    alpha(i)
end

insertionSort(nums)
print("A " .. join(",", unpack(nums)))
print("B fib(10)=" .. fib(10) .. " gcd(84,132)=" .. gcd(84, 132)
    .. " lcm(6,8)=" .. lcm(6, 8))

local sum, idx = clampChain(nums)
print("C sum=" .. sum .. " idx=" .. idx)

print("D " .. alpha(0) .. " " .. beta(5) .. " " .. beta(2) .. " calls=" .. calls)

print("E", minmax(4, -2, 9, 7, 0))
print("F", minmax(100, 3))

local rows = starRows(4)
print("G " .. join("/", unpack(rows)))

local fancy = altCase("prometheus")
print("H " .. fancy .. " len=" .. #fancy .. " vowels=" .. countVowels("prometheus"))

local sentence = "the quick brown fox jumps"
print("I " .. reverseWords(sentence))

local acc = makeAccumulator()
local n1, s1 = acc("x")
local n2, s2 = acc("y")
local n3, s3 = acc("z")
print("J " .. n1 .. "," .. n2 .. "," .. n3 .. " " .. s3)

local nested = { 1, { 2, 3 }, { 4, { 5, 6 } }, 7 }
print("K deep=" .. deepSum(nested))

local merged = zipMerge({ 1, 3, 5, 9 }, { 2, 4, 6, 8 })
print("L " .. join(",", unpack(merged)))

local scores = { 12, 95, 45, 67, 88, 30, 71 }
local lo, mid, high = gradeBuckets(scores)
print("M " .. lo .. "," .. mid .. "," .. high)

local n7 = repeatUntil7()
print("N " .. n7)

print("O calls=" .. calls .. " traced=" .. tracedDouble(21))

local str = "deobfuscation"
local rev = ""
for i = #str, 1, -1 do
    rev = rev .. string.sub(str, i, i)
end
print("P " .. rev .. " uppercase=" .. string.upper(str) .. " len=" .. #str)

local sumsq = 0
for i = 1, 10 do
    sumsq = sumsq + i * i
end
print("Q " .. sumsq)

local fmt = {}
for i = 1, 5 do
    fmt[i] = string.rep("-", i) .. string.rep("+", 6 - i)
end
print("R " .. join("|", unpack(fmt)))

local t2 = {}
for i = 1, 8 do
    t2[i] = fib(i) * 2
end
insertionSort(t2)
print("S " .. join(" ", unpack(t2)))
print("T total=" .. sumTable(t2) .. " calls=" .. calls)

if sum > 400 then
    print("U branch-high " .. #rows)
elseif #nums == 12 then
    print("U branch-mid")
else
    print("U branch-low")
end
