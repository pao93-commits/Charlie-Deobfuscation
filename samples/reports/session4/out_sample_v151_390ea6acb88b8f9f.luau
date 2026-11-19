-- Deobfuscated by Luraph-Deob (devirtualized)
-- source: sample_v151_390ea6acb88b8f9f
-- recovered: 10861 concrete statements over 12024 VM instructions (9 closure(s))
-- dropped closures (state not concretized): #0, #4, #11

-- notes:
--   single-letter names are the original handler locals, kept as recovered
--   14 VM register/state writes omitted (VM mechanics, not payload code)
--   9661 dead/scratch assignments omitted (overwritten before any read)
--   _ua = placeholder for call arguments the dump did not concretize
--   comments marked "symbolic" are values the dump did not concretize

-- ====== prelude: names referenced by the recovered code ======
local G = {} -- table referenced by recovered code (contents from the VM dump)
local R = {} -- table referenced by recovered code (contents from the VM dump)
local __tx1 = {} -- table referenced by recovered code (contents from the VM dump)
local E = nil -- referenced by recovered expressions; value not concretized
local k = nil -- referenced by recovered expressions; value not concretized

-- ======== VM closure #1 (18017 instruction(s)) ========
do
local C = (Y[6][Y[5]])
local Y = (d[6][d[5]])
local d = (R[114](C) - Y)
local x = (L[6][L[5]])
local W = (d - d % 4)
local L = (W - 1)
local a = nil
-- loop: 399 repeated pass(es), re-rolled
for _i = 0, 398 do
L = (L + 0)
Y = (k >= L)
d = (k <= L)
L = (k <= L)
__tx1[2] = ((_i * 4))
x = 1
a = bit32.band;
(L[6][L[5]])[1] = (G[a]);
(L[6][L[5]])[bit32.band] = (G[x])
Y = 2
d = bit32.band;
(L[6][L[5]])[2] = (G[d]);
(L[6][L[5]])[bit32.band] = (G[Y])
L = 3
Y = bit32.band;
(L[6][L[5]])[3] = (G[Y]);
(L[6][L[5]])[bit32.band] = (G[E])
Y = bit32.band;
(L[6][L[5]])[4] = (G[Y]);
(L[6][L[5]])[bit32.band] = (G[E])
buffer.writeu32(_ua)
end
L = (L + 0)
Y = (k >= L)
d = (k <= L)
L = (k <= L)
__tx1[2] = 1596
x = 1
a = bit32.band;
(L[6][L[5]])[1] = (G[a]);
(L[6][L[5]])[bit32.band] = (G[x])
Y = 2
d = bit32.band;
(L[6][L[5]])[2] = (G[d]);
(L[6][L[5]])[bit32.band] = (G[Y])
L = 3
Y = bit32.band;
(L[6][L[5]])[3] = (G[Y]);
(L[6][L[5]])[bit32.band] = (G[E])
end

-- ======== VM closure #2 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #3 (10 instruction(s)) ========
do
local O = 43
local j = (O[4])
local Bq = (1 + Y)
end

-- ======== VM closure #5 (14 instruction(s)) ========
do
local F = (Y[6][Y[5]][nil]);
(d[6][d[5]])(_ua);
(L[6])[L[5]] = 411495206;
(O[6][O[5]])(_ua)
end

-- ======== VM closure #6 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #7 (37 instruction(s)) ========
do
(Y[6])[Y[5]] = ((1 * Y[6][Y[5]] + 188588804) % 268435456)
end

-- ======== VM closure #8 (9 instruction(s)) ========
do
(Y[6])[Y[5]] = ((148063 * Y[6][Y[5]] + 78317839) % 268435456);
(Y[6])[Y[5]] = ((589451 * Y[6][Y[5]] + 220616553) % 268435456)
end

-- ======== VM closure #9 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #10 (1 instruction(s)) ========
do
O(_ua)
end

