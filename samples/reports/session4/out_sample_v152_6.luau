-- Deobfuscated by Luraph-Deob (devirtualized)
-- source: sample_v152_6
-- recovered: 7458 concrete statements over 4050 VM instructions (16 closure(s))
-- dropped closures (state not concretized): #7, #15

-- notes:
--   single-letter names are the original handler locals, kept as recovered
--   0 VM register/state writes omitted (VM mechanics, not payload code)
--   7668 dead/scratch assignments omitted (overwritten before any read)
--   _ua = placeholder for call arguments the dump did not concretize
--   comments marked "symbolic" are values the dump did not concretize

-- ====== prelude: names referenced by the recovered code ======
local K = {} -- table referenced by recovered code (contents from the VM dump)
local P = {} -- table referenced by recovered code (contents from the VM dump)
local W = {} -- table referenced by recovered code (contents from the VM dump)
local Y = {} -- table referenced by recovered code (contents from the VM dump)
local __tx1 = {} -- table referenced by recovered code (contents from the VM dump)
local a = {} -- table referenced by recovered code (contents from the VM dump)
local k = {} -- table referenced by recovered code (contents from the VM dump)
local l = {} -- table referenced by recovered code (contents from the VM dump)
local G = nil -- referenced by recovered expressions; value not concretized
local g = nil -- referenced by recovered expressions; value not concretized
local r = nil -- referenced by recovered expressions; value not concretized

-- ======== VM closure #0 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #1 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #2 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #3 (2179 instruction(s)) ========
do
local iI = (a[L])
-- 146[index:l[L]] = index:u[L] -- symbolic index write
local L = 414
-- loop: 63 repeated pass(es), re-rolled
for _i = 0, 62 do
iI = (a[L])
-- 146[index:l[L]] = index:u[L] -- symbolic index write
L = (415 + _i)
end
local BI = nil
local cI = nil
local EI = nil
local YI = nil
local MI = nil
local lI = nil
local PI = nil
local bI = nil
local VI = nil
local EI = nil
local cI = nil
local bI = nil
-- loop: 64 repeated pass(es), re-rolled
for _i = 0, 63 do
iI = (l[L])
BI = (P[L])
cI = (k[a[L]])
EI = (Y[L])
YI = G(_ua)
MI = G(_ua)
lI = G(_ua)
PI = r(_ua)
bI = G(_ua)
VI = r(_ua)
EI = G(_ua)
cI = (EI % 4294967296)
bI = (cI - cI % 1)
-- 146[index:P[L]] = binop:cI - cI % 1 -- symbolic index write
L = (478 + _i)
end
-- loop: 64 repeated pass(es), re-rolled
for _i = 0, 63 do
iI = (l[L]);
(K[5])[K[4]] = (k[Y[L]])
L = (542 + _i)
end
local E = nil
local v = nil
-- loop: 64 repeated pass(es), re-rolled
for _i = 0, 63 do
E = (P[L])
v = (199)(_ua)
-- 146[index:l[L]] = null -- symbolic index write
-- 146[binop:K + 1] = null -- symbolic index write
L = (a[L])
L = (L + 1)
end
iI = (a[L])
-- 146[index:l[L]] = index:u[L] -- symbolic index write
L = (L + 1)
end

-- ======== VM closure #4 (5 instruction(s)) ========
do
-- <value>[false] = true -- symbolic index write
local i = (B[5][B[4]][nil]);
(c[5][c[4]])(_ua);
-- null[null] = 435311191 -- symbolic index write
(Y[5][Y[4]])(_ua)
end

-- ======== VM closure #5 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #6 (417 instruction(s)) ========
do
-- v = 1 -- nil-index
local y = (i[2][B])
local J = (Y[-1][a])
-- h = -2 -- nil-index
local M = (E[5])
local s = (Y + 1)
-- true[146] = null -- symbolic index write
end

-- ======== VM closure #8 (4 instruction(s)) ========
do
-- <value>[false] = true -- symbolic index write
-- <value>[false] = binop:B[5][B[4]] - B[5][B[4]] % 2 + 1 -- symbolic index write
-- <value>[false] = binop:(164239 * c[5][c[4]] + 72551301) % 268435456 -- symbolic index write
-- <value>[false] = binop:(902271 * c[5][c[4]] + 123302979) % 268435456 -- symbolic index write
end

-- ======== VM closure #9 (2 instruction(s)) ========
do
-- <value>[false] = binop:i[5][i[4]] - i[5][i[4]] % 2 + 1 -- symbolic index write
-- <value>[false] = binop:(278981 * B[5][B[4]] + 267541879) % 268435456 -- symbolic index write
end

-- ======== VM closure #10 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #11 (15211 instruction(s)) ========
do
local y = (B[5][B[4]])
local J = (c[5][c[4]])
local B = (W[8](y) - J)
-- c = null -- nil-index
local j = (B - B % 4)
local E = (j - 1)
local c = nil
local h = nil
local c = nil
-- loop: 399 repeated pass(es), re-rolled
for _i = 0, 398 do
E = (E + 0)
B = (l >= E)
c = (l <= E)
E = (l <= E)
__tx1[3] = ((_i * 4))
J = bit32.band
h = bit32.band
P[bit32.band] = (P[h])
P[bit32.band] = (P[J])
B = bit32.band
c = bit32.band
P[bit32.band] = (P[c])
P[bit32.band] = (P[B])
E = bit32.band
y = bit32.band
P[g] = (P[y])
P[bit32.band] = (P[g])
B = bit32.band
P[g] = (P[B])
P[bit32.band] = (P[g])
buffer.writeu32(_ua)
end
E = (E + 0)
B = (l >= E)
c = (l <= E)
E = (l <= E)
__tx1[3] = 1596
J = bit32.band
h = bit32.band
P[bit32.band] = (P[h])
P[bit32.band] = (P[J])
B = bit32.band
c = bit32.band
P[bit32.band] = (P[c])
P[bit32.band] = (P[B])
y = bit32.band
P[g] = (P[y])
P[bit32.band] = (P[g])
end

-- ======== VM closure #12 (4 instruction(s)) ========
do
-- <value>[false] = true -- symbolic index write
-- <value>[false] = binop:B[5][B[4]] - B[5][B[4]] % 2 + 1 -- symbolic index write
-- <value>[false] = binop:(937323 * c[5][c[4]] + 195271471) % 268435456 -- symbolic index write
-- <value>[false] = binop:(947439 * c[5][c[4]] + 902761) % 268435456 -- symbolic index write
end

-- ======== VM closure #13 (1 instruction(s)) ========
do
(i[5][i[4]])(_ua)
end

-- ======== VM closure #14 (1 instruction(s)) ========
do
(i[5][i[4]])(_ua)
end

-- ======== VM closure #16 (10 instruction(s)) ========
do
-- <value>[false] = binop:(344481 * i[5][i[4]] + 9163171) % 268435456 -- symbolic index write
-- <value>[false] = binop:(1 * B[5][B[4]] + 232561312) % 268435456 -- symbolic index write
-- <value>[false] = binop:(173873 * i[5][i[4]] + 72887311) % 268435456 -- symbolic index write
-- <value>[false] = binop:(c + 239961093) % 268435456 -- symbolic index write
-- <value>[false] = binop:(244815 * i[5][i[4]] + 33984495) % 268435456 -- symbolic index write
-- <value>[false] = binop:(569767 * i[5][i[4]] + 102723689) % 268435456 -- symbolic index write
-- <value>[false] = binop:c % E -- symbolic index write
-- <value>[false] = binop:(59777 * i[5][i[4]] + 17244105) % 268435456 -- symbolic index write
-- <value>[false] = binop:(514599 * i[5][i[4]] + 225733387) % 268435456 -- symbolic index write
-- <value>[false] = binop:(326333 * i[5][i[4]] + 74514103) % 268435456 -- symbolic index write
end

-- ======== VM closure #17 (0 instruction(s)) ========
-- (no statements recovered from this closure)

