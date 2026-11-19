-- Deobfuscated by Luraph-Deob (devirtualized)
-- source: sample_v152_1
-- recovered: 7616 concrete statements over 6045 VM instructions (16 closure(s))
-- dropped closures (state not concretized): #6, #16

-- notes:
--   single-letter names are the original handler locals, kept as recovered
--   0 VM register/state writes omitted (VM mechanics, not payload code)
--   8017 dead/scratch assignments omitted (overwritten before any read)
--   _ua = placeholder for call arguments the dump did not concretize
--   comments marked "symbolic" are values the dump did not concretize

-- ====== prelude: names referenced by the recovered code ======
local L = {} -- table referenced by recovered code (contents from the VM dump)
local T = {} -- table referenced by recovered code (contents from the VM dump)
local __tx1 = {} -- table referenced by recovered code (contents from the VM dump)
local l = {} -- table referenced by recovered code (contents from the VM dump)
local q = {} -- table referenced by recovered code (contents from the VM dump)
local w = {} -- table referenced by recovered code (contents from the VM dump)
local Q = nil -- referenced by recovered expressions; value not concretized
local _ = nil -- referenced by recovered expressions; value not concretized
local t = nil -- referenced by recovered expressions; value not concretized

-- ======== VM closure #0 (540 instruction(s)) ========
do
-- v = 2 -- nil-index
local G = (I[1][U])
local d = (w[-1][_])
-- J = -2 -- nil-index
local p = (1 + _)
local h = nil
local E = nil
-- loop: 63 repeated pass(es), re-rolled
for _i = 0, 62 do
h = buffer.readu8
E = (h % 128 * 16384)
end
-- true[147] = null -- symbolic index write
end

-- ======== VM closure #1 (2 instruction(s)) ========
do
-- null[null] = null -- symbolic index write
-- null[null] = null -- symbolic index write
end

-- ======== VM closure #2 (2 instruction(s)) ========
do
-- <value>[false] = binop:I[6][I[5]] - I[6][I[5]] % 2 + 1 -- symbolic index write
-- <value>[false] = binop:(358029 * U[6][U[5]] + 212871157) % 268435456 -- symbolic index write
end

-- ======== VM closure #3 (3 instruction(s)) ========
do
-- <value>[false] = true -- symbolic index write
-- <value>[false] = binop:U[6][U[5]] - U[6][U[5]] % 2 + 1 -- symbolic index write
-- <value>[false] = binop:(526359 * l[6][l[5]] + 60951425) % 268435456 -- symbolic index write
end

-- ======== VM closure #4 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #5 (2 instruction(s)) ========
do
p(_ua)
p(_ua)
end

-- ======== VM closure #7 (15610 instruction(s)) ========
do
local G = (l[6][l[5]])
local U = (T[66](t) - G)
-- l = null -- nil-index
local J = (U - U % 4)
local z = (J - 1)
local f = nil
local d = nil
local d = nil
-- loop: 399 repeated pass(es), re-rolled
for _i = 0, 398 do
J = (z + 0)
f = ((_i * 4))
d = (f >= J)
G = (f <= J)
J = (f <= J)
__tx1[4] = ((_i * 4))
d = bit32.band
J = bit32.band
q[bit32.band] = (q[J])
q[bit32.band] = (q[d])
G = bit32.band
q[bit32.band] = (q[G])
q[bit32.band] = (q[t])
U = bit32.band
q[Q] = (q[U])
q[bit32.band] = (q[Q])
G = bit32.band
q[Q] = (q[G])
q[bit32.band] = (q[Q])
buffer.writeu32(_ua)
end
J = (z + 0)
f = 1596
d = (f >= J)
G = (f <= J)
J = (f <= J)
__tx1[4] = 1596
d = bit32.band
J = bit32.band
q[bit32.band] = (q[J])
q[bit32.band] = (q[d])
G = bit32.band
q[bit32.band] = (q[G])
q[bit32.band] = (q[t])
U = bit32.band
q[Q] = (q[U])
q[bit32.band] = (q[Q])
end

-- ======== VM closure #8 (1 instruction(s)) ========
do
(I[6][I[5]])(_ua)
end

-- ======== VM closure #9 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #10 (2 instruction(s)) ========
do
buffer.writeu8(_ua)
buffer.writeu8(_ua)
end

-- ======== VM closure #11 (3 instruction(s)) ========
do
local s = (h[x]);
(L[I[x]])(_ua)
local x = (x + 1)
end

-- ======== VM closure #12 (1 instruction(s)) ========
do
(I[6][I[5]])(_ua)
end

-- ======== VM closure #13 (12 instruction(s)) ========
do
-- loop: 2 repeated pass(es), re-rolled
for _i = 0, 1 do
-- <value>[false] = binop:((467541 + (_i * 503520)) * I[6][I[5]] + (34044023 + (_i * 16261550))) % 268435456 -- symbolic index write
-- <value>[false] = binop:((707569 + (_i * -323042)) * I[6][I[5]] + (83743219 + (_i * 40778920))) % 268435456 -- symbolic index write
end
-- <value>[false] = binop:(606153 * I[6][I[5]] + 147030371) % 268435456 -- symbolic index write
-- <value>[false] = binop:(1 * U[6][U[5]] + 134334992) % 268435456 -- symbolic index write
-- <value>[false] = binop:(704131 * I[6][I[5]] + 170750311) % 268435456 -- symbolic index write
-- <value>[false] = binop:(432027 * I[6][I[5]] + 215253265) % 268435456 -- symbolic index write
-- loop: 2 repeated pass(es), re-rolled
for _i = 0, 1 do
-- <value>[false] = binop:((1003417 + (_i * -436390)) * I[6][I[5]] + (118295399 + (_i * -70951816))) % 268435456 -- symbolic index write
-- <value>[false] = binop:((652817 + (_i * 329432)) * I[6][I[5]] + (241737287 + (_i * -81267182))) % 268435456 -- symbolic index write
end
end

-- ======== VM closure #14 (5 instruction(s)) ========
do
-- <value>[false] = true -- symbolic index write
local I = (U[6][U[5]][nil]);
(l[6][l[5]])(_ua);
-- null[null] = 309743623 -- symbolic index write
(w[6][w[5]])(_ua)
end

-- ======== VM closure #15 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #17 (3 instruction(s)) ========
do
-- <value>[false] = true -- symbolic index write
-- <value>[false] = binop:U[6][U[5]] - U[6][U[5]] % 2 + 1 -- symbolic index write
-- <value>[false] = binop:(318693 * l[6][l[5]] + 118452139) % 268435456 -- symbolic index write
end

