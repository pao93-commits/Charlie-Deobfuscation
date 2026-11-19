-- Deobfuscated by Luraph-Deob (devirtualized)
-- source: sample_v152_2
-- recovered: 7685 concrete statements over 4053 VM instructions (17 closure(s))
-- dropped closures (state not concretized): #1

-- notes:
--   single-letter names are the original handler locals, kept as recovered
--   23 VM register/state writes omitted (VM mechanics, not payload code)
--   7954 dead/scratch assignments omitted (overwritten before any read)
--   _ua = placeholder for call arguments the dump did not concretize
--   comments marked "symbolic" are values the dump did not concretize

-- ====== prelude: names referenced by the recovered code ======
local E = {} -- table referenced by recovered code (contents from the VM dump)
local R = {} -- table referenced by recovered code (contents from the VM dump)
local __tx1 = {} -- table referenced by recovered code (contents from the VM dump)
local d = {} -- table referenced by recovered code (contents from the VM dump)
local h = {} -- table referenced by recovered code (contents from the VM dump)
local j = {} -- table referenced by recovered code (contents from the VM dump)
local s = {} -- table referenced by recovered code (contents from the VM dump)
local M = nil -- referenced by recovered expressions; value not concretized
local Y = nil -- referenced by recovered expressions; value not concretized
local p = nil -- referenced by recovered expressions; value not concretized

-- ======== VM closure #0 (6 instruction(s)) ========
do
local jI = (E[U])
R[e[U]] = p
jI = (E[U])
R[e[U]] = p
jI = (E[U])
R[e[U]] = p
end

-- ======== VM closure #2 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #3 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #4 (1 instruction(s)) ========
do
(o[4][o[6]])(_ua)
end

-- ======== VM closure #5 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #6 (3 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #7 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #8 (2 instruction(s)) ========
do
-- upval:M[null] = binop:Y + (U + O + f) + T -- symbolic index write
-- upval:M[null] = binop:Y + (U + O + f) + T -- symbolic index write
end

-- ======== VM closure #9 (4 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #10 (4 instruction(s)) ========
do
local o = (w[4][w[6]][nil]);
-- null[null] = 246960459 -- symbolic index write
(h[4][h[6]])(_ua)
end

-- ======== VM closure #11 (388 instruction(s)) ========
do
local b = (T[L])
T[4] = 5
local L = 5
-- loop: 63 repeated pass(es), re-rolled
for _i = 0, 62 do
b = (T[L])
T[(5 + _i)] = 5
L = (6 + _i)
end
-- loop: 64 repeated pass(es), re-rolled
for _i = 0, 63 do
(d[o[L]])(_ua)
L = (69 + _i)
end
b = (T[L])
T[132] = 5
end

-- ======== VM closure #12 (16010 instruction(s)) ========
do
local v = true
local w = (j[114](L) - v)
-- E = null -- nil-index
local C = (w - w % 4)
local Z = (C - 1)
local D = nil
local F = nil
local F = nil
local F = nil
-- loop: 399 repeated pass(es), re-rolled
for _i = 0, 398 do
C = (Z + 0)
D = ((_i * 4))
v = (D >= C)
F = (D <= C)
C = (D <= C)
__tx1[5] = ((_i * 4))
F = bit32.band
C = bit32.band
s[bit32.band] = (s[C])
s[bit32.band] = (s[F])
v = bit32.band
F = bit32.band
s[bit32.band] = (s[F])
s[bit32.band] = (s[v])
w = bit32.band
s[M] = (s[w])
s[bit32.band] = (s[M])
v = bit32.band
s[M] = (s[v])
s[bit32.band] = (s[M])
buffer.writeu32(_ua)
end
C = (Z + 0)
D = 1596
v = (D >= C)
F = (D <= C)
C = (D <= C)
__tx1[5] = 1596
F = bit32.band
C = bit32.band
s[bit32.band] = (s[C])
s[bit32.band] = (s[F])
v = bit32.band
F = bit32.band
s[bit32.band] = (s[F])
s[bit32.band] = (s[v])
w = bit32.band
s[M] = (s[w])
s[bit32.band] = (s[M])
end

-- ======== VM closure #13 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #14 (4 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #15 (856 instruction(s)) ========
do
local U = nil
-- W = 2 -- nil-index
local v = (o[1][w])
local F = (h[-2][Y])
-- C = -1 -- nil-index
local e = 0
local f = (h[6])
local O = buffer.readu8
local T = (1 + U)
local n = nil
-- loop: 63 repeated pass(es), re-rolled
for _i = 0, 62 do
-- e = 5 -- nil-index
-- f = 3 -- nil-index
-- O = 2 -- nil-index
T = (e + f)
n = (f <= 0)
f = (T >= O)
e = (T <= O)
O = (T >= O)
-- null[5] = binop:e + f -- symbolic index write
end
-- true[139] = null -- symbolic index write
end

-- ======== VM closure #16 (2 instruction(s)) ========
do
-- null[5] = binop:e + f -- symbolic index write
-- null[5] = binop:e + f -- symbolic index write
end

-- ======== VM closure #17 (11 instruction(s)) ========
-- (no statements recovered from this closure)

