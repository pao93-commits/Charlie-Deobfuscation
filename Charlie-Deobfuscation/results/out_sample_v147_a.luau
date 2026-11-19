-- Deobfuscated by Luraph-Deob (devirtualized)
-- source: sample_v147_a
-- recovered: 10010 concrete statements over 6073 VM instructions (32 closure(s))
-- dropped closures (state not concretized): #3, #25

-- notes:
--   single-letter names are the original handler locals, kept as recovered
--   2 VM register/state writes omitted (VM mechanics, not payload code)
--   8011 dead/scratch assignments omitted (overwritten before any read)
--   _ua = placeholder for call arguments the dump did not concretize
--   comments marked "symbolic" are values the dump did not concretize

-- ====== prelude: names referenced by the recovered code ======
local K = {} -- table referenced by recovered code (contents from the VM dump)
local L = {} -- table referenced by recovered code (contents from the VM dump)
local __tx1 = {} -- table referenced by recovered code (contents from the VM dump)
local n = {} -- table referenced by recovered code (contents from the VM dump)
local luraph_closure_0 = nil -- VM closure reference (body not recovered)
local q = nil -- referenced by recovered expressions; value not concretized

-- ======== VM closure #0 (7998 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #1 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #2 (9 instruction(s)) ========
do
-- null[6] = null -- symbolic index write
-- null[7] = null -- symbolic index write
-- null[8] = null -- symbolic index write
-- null[6] = string.sub -- symbolic index write
-- null[7] = index:H.Y.wrap -- symbolic index write
-- null[6] = string.sub -- symbolic index write
-- null[7] = index:H.Y.wrap -- symbolic index write
-- null[6] = string.sub -- symbolic index write
-- null[7] = index:H.Y.wrap -- symbolic index write
end

-- ======== VM closure #4 (6 instruction(s)) ========
do
-- null[16] = coroutine.yield -- symbolic index write
-- loop: 4 repeated pass(es), re-rolled
for _i = 0, 3 do
-- null[(17 + _i)] = null -- symbolic index write
end
-- null[17] = nilindex:"readi16" -- symbolic index write
end

-- ======== VM closure #5 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #6 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #7 (3 instruction(s)) ========
do
-- null[34] = null -- symbolic index write
-- null[32] = <function> -- symbolic index write
-- null[33] = call:32 -- symbolic index write
end

-- ======== VM closure #8 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #9 (2 instruction(s)) ========
do
-- null[24] = null -- symbolic index write
-- null[21] = string.byte -- symbolic index write
end

-- ======== VM closure #10 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #11 (1 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #12 (3 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #13 (6 instruction(s)) ========
do
local d = ((q - V) / 8)
d = ((q - V) / 8)
d = ((q - V) / 8)
end

-- ======== VM closure #14 (1 instruction(s)) ========
do
-- null[48] = null -- symbolic index write
end

-- ======== VM closure #15 (3 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #16 (2 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #17 (1999 instruction(s)) ========
do
-- loop: 1999 repeated pass(es), re-rolled
for _i = 0, 1998 do
__tx1[39] = (4 + (_i * 4))
end
end

-- ======== VM closure #18 (3 instruction(s)) ========
do
-- null[55] = <function> -- symbolic index write
-- null[55] = <function> -- symbolic index write
-- null[55] = <function> -- symbolic index write
end

-- ======== VM closure #19 (3 instruction(s)) ========
do
n[L[V]] = luraph_closure_0
local V = (V + 1)
end

-- ======== VM closure #20 (4 instruction(s)) ========
do
-- loop: 2 repeated pass(es), re-rolled
for _i = 0, 1 do
-- null[(37 + (_i * 2))] = null -- symbolic index write
-- null[(38 + (_i * -2))] = null -- symbolic index write
end
end

-- ======== VM closure #21 (4 instruction(s)) ========
do
-- null[54] = null -- symbolic index write
-- null[2] = 0 -- symbolic index write
-- null[54] = null -- symbolic index write
-- null[2] = 0 -- symbolic index write
end

-- ======== VM closure #22 (7 instruction(s)) ========
do
-- loop: 4 repeated pass(es), re-rolled
for _i = 0, 3 do
-- null[(1 + _i)] = null -- symbolic index write
end
-- null[1] = 4294967296 -- symbolic index write
g[21134] = 12
g[26411] = 77
end

-- ======== VM closure #23 (2 instruction(s)) ========
do
-- null[41] = <function> -- symbolic index write
-- null[19034] = binop:-1544153643 + (H.Tu(((H.Ef(H.Z[2])) < H.Z[2] and K[11315] or K[4667]) - H.Z[3], K[1377], K[10356])) -- symbolic index write
end

-- ======== VM closure #24 (4 instruction(s)) ========
do
local g = (K[20])(_ua)
-- 3[39] = binop:H[39] + 4 -- symbolic index write
end

-- ======== VM closure #26 (3 instruction(s)) ========
do
-- null[46] = 228 -- symbolic index write
-- null[46] = 228 -- symbolic index write
-- null[46] = 228 -- symbolic index write
end

-- ======== VM closure #27 (1 instruction(s)) ========
do
-- null[1] = null -- symbolic index write
end

-- ======== VM closure #28 (8 instruction(s)) ========
do
-- null[52] = null -- symbolic index write
-- null[53] = null -- symbolic index write
-- null[52] = <function> -- symbolic index write
-- null[9774] = binop:-53580 + (H.Tu(g[3983] - g[25182] - g[11315] + g[5788], H.Z[1], g[10973])) -- symbolic index write
-- null[52] = <function> -- symbolic index write
-- null[9774] = binop:-53580 + (H.Tu(g[3983] - g[25182] - g[11315] + g[5788], H.Z[1], g[10973])) -- symbolic index write
-- null[52] = <function> -- symbolic index write
-- null[9774] = binop:-53580 + (H.Tu(g[3983] - g[25182] - g[11315] + g[5788], H.Z[1], g[10973])) -- symbolic index write
end

-- ======== VM closure #29 (7 instruction(s)) ========
do
-- loop: 4 repeated pass(es), re-rolled
for _i = 0, 3 do
-- null[(11 + _i)] = null -- symbolic index write
end
-- null[10] = nilindex:"create" -- symbolic index write
-- null[21145] = binop:-6233117955 + ((H.Tu((H.Ku(g[12528])) + H.Z[6], H.Z[5])) + H.Z[3]) -- symbolic index write
-- null[14242] = binop:7 + ((H.Ff(H.Z[6] + H.Z[1] + g[14485], (K))) == g[14485] and g[12528] or g[26411]) -- symbolic index write
end

-- ======== VM closure #30 (5 instruction(s)) ========
do
-- null[25] = nilindex:"writeu32" -- symbolic index write
-- null[26] = null -- symbolic index write
-- null[26] = nilindex:"copy" -- symbolic index write
-- null[26] = nilindex:"copy" -- symbolic index write
-- null[26] = nilindex:"copy" -- symbolic index write
end

-- ======== VM closure #31 (3 instruction(s)) ========
do
-- null[1] = null -- symbolic index write
-- null[2] = null -- symbolic index write
-- null[2] = null -- symbolic index write
end

-- ======== VM closure #32 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #33 (1 instruction(s)) ========
do
-- null[109] = index:K[36][m] -- symbolic index write
end

