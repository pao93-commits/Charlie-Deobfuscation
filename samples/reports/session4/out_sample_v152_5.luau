-- Deobfuscated by Luraph-Deob (devirtualized)
-- source: sample_v152_5
-- recovered: 7028 concrete statements over 6047 VM instructions (15 closure(s))
-- dropped closures (state not concretized): #5, #6, #12

-- notes:
--   single-letter names are the original handler locals, kept as recovered
--   0 VM register/state writes omitted (VM mechanics, not payload code)
--   7030 dead/scratch assignments omitted (overwritten before any read)
--   _ua = placeholder for call arguments the dump did not concretize
--   comments marked "symbolic" are values the dump did not concretize

-- ====== prelude: names referenced by the recovered code ======
local C = {} -- table referenced by recovered code (contents from the VM dump)
local __tx1 = {} -- table referenced by recovered code (contents from the VM dump)
local v = {} -- table referenced by recovered code (contents from the VM dump)
local J = nil -- referenced by recovered expressions; value not concretized
local x = nil -- referenced by recovered expressions; value not concretized

-- ======== VM closure #0 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #1 (3 instruction(s)) ========
do
-- <value>[false] = binop:w[5][w[4]] - w[5][w[4]] % 2 + 1 -- symbolic index write
-- <value>[false] = binop:(478507 * U[5][U[4]] + 69245415) % 268435456 -- symbolic index write
-- <value>[false] = binop:(472875 * U[5][U[4]] + 86267941) % 268435456 -- symbolic index write
end

-- ======== VM closure #2 (1 instruction(s)) ========
do
(w[5][w[4]])(_ua)
end

-- ======== VM closure #3 (3 instruction(s)) ========
do
-- <value>[false] = true -- symbolic index write
-- <value>[false] = binop:U[5][U[4]] - U[5][U[4]] % 2 + 1 -- symbolic index write
-- <value>[false] = binop:(898865 * q[5][q[4]] + 222544323) % 268435456 -- symbolic index write
end

-- ======== VM closure #4 (1 instruction(s)) ========
do
(w[5][w[4]])(_ua)
end

-- ======== VM closure #7 (15611 instruction(s)) ========
do
local d = (U[5][U[4]])
local Y = (q[5][q[4]])
local U = (m[85](d) - Y)
-- q = null -- nil-index
local e = (U - U % 4)
local B = (e - 1)
local q = nil
local m = nil
local q = nil
local q = nil
local q = nil
-- loop: 399 repeated pass(es), re-rolled
for _i = 0, 398 do
q = (B + 0)
B = ((_i * 4))
U = (B >= q)
m = (B <= q)
q = (B <= q)
__tx1[2] = ((_i * 4))
q = bit32.band
B = bit32.band
C[bit32.band] = (C[B])
C[bit32.band] = (C[q])
U = bit32.band
q = bit32.band
C[bit32.band] = (C[q])
C[bit32.band] = (C[U])
B = bit32.band
U = bit32.band
C[J] = (C[U])
C[bit32.band] = (C[J])
U = bit32.band
C[J] = (C[U])
C[bit32.band] = (C[J])
buffer.writeu32(_ua)
end
q = (B + 0)
B = 1596
U = (B >= q)
m = (B <= q)
q = (B <= q)
__tx1[2] = 1596
q = bit32.band
B = bit32.band
C[bit32.band] = (C[B])
C[bit32.band] = (C[q])
U = bit32.band
q = bit32.band
C[bit32.band] = (C[q])
C[bit32.band] = (C[U])
U = bit32.band
C[J] = (C[U])
C[bit32.band] = (C[J])
end

-- ======== VM closure #8 (12 instruction(s)) ========
do
-- loop: 2 repeated pass(es), re-rolled
for _i = 0, 1 do
-- <value>[false] = binop:((26359 + (_i * 344004)) * w[5][w[4]] + (261228751 + (_i * -46946020))) % 268435456 -- symbolic index write
-- <value>[false] = binop:((889675 + (_i * -809192)) * w[5][w[4]] + (88318995 + (_i * -17490122))) % 268435456 -- symbolic index write
end
-- loop: 2 repeated pass(es), re-rolled
for _i = 0, 1 do
-- <value>[false] = binop:((908589 + (_i * -561668)) * w[5][w[4]] + (10470563 + (_i * 115616548))) % 268435456 -- symbolic index write
-- <value>[false] = binop:((172587 + (_i * 377918)) * w[5][w[4]] + (69729423 + (_i * 193419898))) % 268435456 -- symbolic index write
end
-- <value>[false] = binop:(1 * U[5][U[4]] + 254323632) % 268435456 -- symbolic index write
-- <value>[false] = binop:(556899 * w[5][w[4]] + 168301009) % 268435456 -- symbolic index write
-- <value>[false] = binop:(800579 * w[5][w[4]] + 57030475) % 268435456 -- symbolic index write
-- <value>[false] = binop:(369287 * w[5][w[4]] + 55143175) % 268435456 -- symbolic index write
end

-- ======== VM closure #9 (4 instruction(s)) ========
do
-- <value>[false] = true -- symbolic index write
-- <value>[false] = binop:U[5][U[4]] - U[5][U[4]] % 2 + 1 -- symbolic index write
-- <value>[false] = binop:(735339 * q[5][q[4]] + 177950899) % 268435456 -- symbolic index write
-- <value>[false] = binop:(554307 * q[5][q[4]] + 213856537) % 268435456 -- symbolic index write
end

-- ======== VM closure #10 (5 instruction(s)) ========
do
-- <value>[false] = true -- symbolic index write
local w = (U[5][U[4]][nil]);
(q[5][q[4]])(_ua);
-- null[null] = 473940046 -- symbolic index write
(v[5][v[4]])(_ua)
end

-- ======== VM closure #11 (226 instruction(s)) ========
do
-- y = 1 -- nil-index
local d = (w[2][U])
local Y = (v[-2][x])
-- n = -1 -- nil-index
local Z = (1 + v)
-- true[49] = null -- symbolic index write
end

-- ======== VM closure #13 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #14 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #15 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #16 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #17 (0 instruction(s)) ========
-- (no statements recovered from this closure)

