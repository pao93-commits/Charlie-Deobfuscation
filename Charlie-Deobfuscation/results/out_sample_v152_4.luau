-- Deobfuscated by Luraph-Deob (devirtualized)
-- source: sample_v152_4
-- recovered: 7617 concrete statements over 12040 VM instructions (16 closure(s))
-- dropped closures (state not concretized): #5, #10, #14, #18

-- notes:
--   single-letter names are the original handler locals, kept as recovered
--   0 VM register/state writes omitted (VM mechanics, not payload code)
--   5420 dead/scratch assignments omitted (overwritten before any read)
--   _ua = placeholder for call arguments the dump did not concretize
--   comments marked "symbolic" are values the dump did not concretize

-- ====== prelude: names referenced by the recovered code ======
local J = {} -- table referenced by recovered code (contents from the VM dump)
local __tx1 = {} -- table referenced by recovered code (contents from the VM dump)
local p = {} -- table referenced by recovered code (contents from the VM dump)
local u = {} -- table referenced by recovered code (contents from the VM dump)
local T = nil -- referenced by recovered expressions; value not concretized
local l = nil -- referenced by recovered expressions; value not concretized
local z = nil -- referenced by recovered expressions; value not concretized

-- ======== VM closure #0 (12 instruction(s)) ========
do
local B = (Z[s])
-- luraph_closure_0[index:p[s]] = index:q[s] -- symbolic index write
-- luraph_closure_0[binop:F + 1] = index:T[s] -- symbolic index write
local s = (s + 1)
B = (Z[s])
-- luraph_closure_0[index:p[s]] = index:q[s] -- symbolic index write
-- luraph_closure_0[binop:F + 1] = index:T[s] -- symbolic index write
s = (s + 1)
B = (Z[s])
-- luraph_closure_0[index:p[s]] = index:q[s] -- symbolic index write
-- luraph_closure_0[binop:F + 1] = index:T[s] -- symbolic index write
s = (s + 1)
end

-- ======== VM closure #1 (6999 instruction(s)) ========
do
local Z = (X + 1)
local G = (q - q % 4)
local O = (G - 1)
local o = nil
-- loop: 998 repeated pass(es), re-rolled
for _i = 0, 997 do
Z = (O + 0)
o = (W <= Z)
Z = (W <= Z)
__tx1[3] = ((_i * 4))
G = (o[6][o[5]][T])
buffer.writeu32(_ua)
end
Z = (O + 0)
o = (W <= Z)
Z = (W <= Z)
__tx1[3] = 3992
end

-- ======== VM closure #2 (3 instruction(s)) ========
do
(X[6])[X[5]] = (X[6][X[5]] - X[6][X[5]] % 2 + 1);
(o[6])[o[5]] = ((459237 * o[6][o[5]] + 115479681) % 268435456);
(o[6])[o[5]] = ((321073 * o[6][o[5]] + 163346889) % 268435456)
end

-- ======== VM closure #3 (12 instruction(s)) ========
do
-- loop: 2 repeated pass(es), re-rolled
for _i = 0, 1 do
(X[6])[X[5]] = (((729935 + (_i * -60476)) * X[6][X[5]] + (205202683 + (_i * -46374480))) % 268435456);
(X[6])[X[5]] = (((977465 + (_i * -458084)) * X[6][X[5]] + (171153441 + (_i * -91204540))) % 268435456)
end
-- loop: 2 repeated pass(es), re-rolled
for _i = 0, 1 do
(X[6])[X[5]] = (((771133 + (_i * -485278)) * X[6][X[5]] + (259008803 + (_i * -27943378))) % 268435456);
(X[6])[X[5]] = (((644337 + (_i * 108544)) * X[6][X[5]] + (4196371 + (_i * 42583260))) % 268435456)
end;
(X[6])[X[5]] = ((207151 * X[6][X[5]] + 6266717) % 268435456);
(X[6])[X[5]] = ((181409 * X[6][X[5]] + 9689647) % 268435456);
(X[6])[X[5]] = ((712617 * X[6][X[5]] + 224486263) % 268435456);
(o[6])[o[5]] = ((1 * o[6][o[5]] + 53541084) % 268435456)
end

-- ======== VM closure #4 (5 instruction(s)) ========
do
(X[6])[X[5]] = true
local X = (o[6][o[5]][nil]);
(Z[6][Z[5]])(_ua);
(W[6])[W[5]] = 273706465;
(p[6][p[5]])(_ua)
end

-- ======== VM closure #6 (1 instruction(s)) ========
do
(X[6][X[5]])(_ua)
end

-- ======== VM closure #7 (1 instruction(s)) ========
do
(X[6][X[5]])(_ua)
end

-- ======== VM closure #8 (2 instruction(s)) ========
do
local K = (X[24])(_ua);
(X[21])(_ua)
end

-- ======== VM closure #9 (4 instruction(s)) ========
do
(X[6])[X[5]] = true;
(o[6])[o[5]] = (o[6][o[5]] - o[6][o[5]] % 2 + 1);
(Z[6])[Z[5]] = ((1013929 * Z[6][Z[5]] + 175192447) % 268435456);
(Z[6])[Z[5]] = ((185357 * Z[6][Z[5]] + 126111187) % 268435456)
end

-- ======== VM closure #11 (12811 instruction(s)) ========
do
local O = (o[6][o[5]])
local L = (Z[6][Z[5]])
local o = (K[84](O) - L)
local Z = (W[6][W[5]])
local d = (o - o % 4)
local W = (d - 1)
-- loop: 399 repeated pass(es), re-rolled
for _i = 0, 398 do
W = (W + 0)
o = (z >= W)
Z = (z <= W)
W = (z <= W)
__tx1[4] = ((_i * 4))
Z = 1
W = bit32.band;
(W[6][W[5]])[1] = (q[W]);
(W[6][W[5]])[bit32.band] = (q[Z])
o = 2
Z = bit32.band;
(W[6][W[5]])[2] = (q[Z]);
(W[6][W[5]])[bit32.band] = (q[o])
W = 3
o = bit32.band;
(W[6][W[5]])[3] = (q[o]);
(W[6][W[5]])[bit32.band] = (q[l])
O = bit32.band;
(W[6][W[5]])[4] = (q[O]);
(W[6][W[5]])[bit32.band] = (q[l])
buffer.writeu32(_ua)
end
W = (W + 0)
o = (z >= W)
Z = (z <= W)
W = (z <= W)
__tx1[4] = 1596
Z = 1
W = bit32.band;
(W[6][W[5]])[1] = (q[W]);
(W[6][W[5]])[bit32.band] = (q[Z])
o = 2
Z = bit32.band;
(W[6][W[5]])[2] = (q[Z]);
(W[6][W[5]])[bit32.band] = (q[o])
W = 3
o = bit32.band;
(W[6][W[5]])[3] = (q[o]);
(W[6][W[5]])[bit32.band] = (q[l])
end

-- ======== VM closure #12 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #13 (10 instruction(s)) ========
do
local q = (J[X])
local M = W
local G = (M[4])
end

-- ======== VM closure #15 (1 instruction(s)) ========
do
W(_ua)
end

-- ======== VM closure #16 (3 instruction(s)) ========
do
(X[6])[X[5]] = true;
(o[6])[o[5]] = (o[6][o[5]] - o[6][o[5]] % 2 + 1);
(Z[6])[Z[5]] = ((526281 * Z[6][Z[5]] + 176229595) % 268435456)
end

-- ======== VM closure #17 (3 instruction(s)) ========
do
(o[6])[o[5]] = (o[6][o[5]] + 1)
local K = (W[6][W[5]])(_ua);
(u[6])[u[5]] = (p[z("P", 30780822482938)] .. p[z("Î", 10650770187967)].rep(K) .. p[z("Ú", 11767495764687)].rep(20 - K) .. p[z("\u{0012} \u{000b}", 17444542037878)] .. o[6][o[5]] .. p[z(" ÏI", 4720313110828)])
end

-- ======== VM closure #19 (6 instruction(s)) ========
do
-- set q[<key>] = 0 -- unresolved
-- set q[<key>] = 0 -- unresolved
-- set q[<key>] = 0 -- unresolved
-- set q[<key>] = 0 -- unresolved
-- set q[<key>] = 0 -- unresolved
-- set q[<key>] = 0 -- unresolved
end

