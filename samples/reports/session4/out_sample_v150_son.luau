-- Deobfuscated by Luraph-Deob (devirtualized)
-- source: sample_v150_son
-- recovered: 217346 concrete statements over 2043 VM instructions (10 closure(s))
-- dropped closures (state not concretized): #0

-- notes:
--   single-letter names are the original handler locals, kept as recovered
--   8208 VM register/state writes omitted (VM mechanics, not payload code)
--   229815 dead/scratch assignments omitted (overwritten before any read)
--   _ua = placeholder for call arguments the dump did not concretize
--   comments marked "symbolic" are values the dump did not concretize

-- ====== prelude: names referenced by the recovered code ======
local L = {} -- table referenced by recovered code (contents from the VM dump)
local M = {} -- table referenced by recovered code (contents from the VM dump)
local Q = {} -- table referenced by recovered code (contents from the VM dump)
local V = {} -- table referenced by recovered code (contents from the VM dump)
local __t35 = {} -- table referenced by recovered code (contents from the VM dump)
local t = {} -- table referenced by recovered code (contents from the VM dump)
local v = {} -- table referenced by recovered code (contents from the VM dump)
local e = nil -- referenced by recovered expressions; value not concretized
local f = nil -- referenced by recovered expressions; value not concretized
local o = nil -- referenced by recovered expressions; value not concretized

-- ======== VM closure #1 (2 instruction(s)) ========
do
t[1] = nil
-- t[1] = <symbolic> -- symbolic value
end

-- ======== VM closure #2 (2 instruction(s)) ========
do
(v[1][3])[v[1][5]] = ((451499 * v[1][3][v[1][5]] + 47412041) % 268435456);
(v[1][3])[v[1][5]] = ((949691 * v[1][3][v[1][5]] + 210775083) % 268435456)
end

-- ======== VM closure #3 (4 instruction(s)) ========
do
local y = (R[1][f])
local R = (Q[6])
end

-- ======== VM closure #4 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #5 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #6 (1 instruction(s)) ========
do
o(_ua)
end

-- ======== VM closure #7 (3 instruction(s)) ========
do
-- j = 13 -- nil-index
-- j = 7 -- nil-index
-- j = 9 -- nil-index
end

-- ======== VM closure #8 (9 instruction(s)) ========
do
-- 1[index:B[j]] = index:g[c[j]] -- symbolic index write
local j = (j + 1)
-- 1[index:B[j]] = index:g[c[j]] -- symbolic index write
j = (j + 1)
-- 1[index:B[j]] = index:g[c[j]] -- symbolic index write
j = (j + 1)
end

-- ======== VM closure #9 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #10 (240107 instruction(s)) ========
do
table.move(_ua)
__t35[26] = table.pack
-- loop: 2 repeated pass(es), re-rolled
for _i = 0, 1 do
__t35[(22 + (_i * 42))] = (L[V[e]])
__t35[(23 + (_i * 42))] = (L[V[e]])
__t35[(63 + (_i * 3))] = (L[V[e]])
end
__t35[67] = (L[V[e]])
__t35[68] = (L[V[e]]);
(L[M[e]])(_ua)
local n = nil
-- loop: 79 repeated pass(es), re-rolled
for _i = 0, 78 do
n = (v % 4294967296)
end
-- loop: 1999 repeated pass(es), re-rolled
for _i = 0, 1998 do
n = (v % 4294967296)
end
end

