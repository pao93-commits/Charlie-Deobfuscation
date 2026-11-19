-- Deobfuscated by Luraph-Deob (devirtualized)
-- source: sample_v148_a
-- recovered: 418 concrete statements over 2077 VM instructions (32 closure(s))
-- dropped closures (state not concretized): #7, #9, #14

-- notes:
--   single-letter names are the original handler locals, kept as recovered
--   3 VM register/state writes omitted (VM mechanics, not payload code)
--   16 dead/scratch assignments omitted (overwritten before any read)
--   _ua = placeholder for call arguments the dump did not concretize
--   comments marked "symbolic" are values the dump did not concretize

-- ====== prelude: names referenced by the recovered code ======
local U = {} -- table referenced by recovered code (contents from the VM dump)
local W = {} -- table referenced by recovered code (contents from the VM dump)
local i = {} -- table referenced by recovered code (contents from the VM dump)
local x = {} -- table referenced by recovered code (contents from the VM dump)

-- ======== VM closure #0 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #1 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #2 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #3 (5 instruction(s)) ========
do
-- null[3] = null -- symbolic index write
-- null[4] = null -- symbolic index write
-- null[5] = null -- symbolic index write
-- null[669] = 75 -- symbolic index write
-- null[2742] = 8 -- symbolic index write
end

-- ======== VM closure #4 (3 instruction(s)) ========
do
-- index:i[15][U][binop:b + 1] = null -- symbolic index write
-- index:i[15][U][binop:i + 2] = null -- symbolic index write
-- index:i[15][U][binop:i + 2] = null -- symbolic index write
end

-- ======== VM closure #5 (2 instruction(s)) ========
do
-- null[40] = string.match -- symbolic index write
-- null[6923] = binop:125 + (t.kK(x[13797] - t.K[1] - t.K[2] + x[31977])) -- symbolic index write
end

-- ======== VM closure #6 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #8 (4 instruction(s)) ========
do
-- null[54] = null -- symbolic index write
-- null[55] = null -- symbolic index write
-- null[56] = null -- symbolic index write
-- null[51] = <value> -- symbolic index write
end

-- ======== VM closure #10 (2 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #11 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #12 (3 instruction(s)) ========
do
-- null[47] = nilindex:57 -- symbolic index write
-- null[47] = nilindex:57 -- symbolic index write
-- null[47] = nilindex:57 -- symbolic index write
end

-- ======== VM closure #13 (1 instruction(s)) ========
do
-- null[48] = <function> -- symbolic index write
end

-- ======== VM closure #15 (5 instruction(s)) ========
do
-- null[34] = type -- symbolic index write
-- null[35] = global:error -- symbolic index write
-- null[36] = null -- symbolic index write
-- null[37] = null -- symbolic index write
-- null[36] = __tx1 -- symbolic index write
end

-- ======== VM closure #16 (3 instruction(s)) ========
do
-- null[57] = __tx1 -- symbolic index write
-- null[57] = __tx1 -- symbolic index write
-- null[57] = __tx1 -- symbolic index write
end

-- ======== VM closure #17 (2 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #18 (873 instruction(s)) ========
do
i[1] = string.sub
i[2] = nil
U[3] = nil
U[4] = nil
U[5] = nil
-- loop: 2 repeated pass(es), re-rolled
for _i = 0, 1 do
U[(669 + (_i * -667))] = (75 + (_i * 9007199254740917))
U[(2742 + (_i * 6306))] = (8 + (_i * 63))
end
U[3] = string.gsub
U[7754] = 53
U[20183] = 122
-- U[4] = <symbolic> -- symbolic value
U[16396] = 102
U[31739] = 29
U[31009] = 17
-- loop: 60 repeated pass(es), re-rolled
for _i = 0, 59 do
U[5] = pcall
end
U[6] = {}
-- U[7] = <symbolic> -- symbolic value
U[8] = nil
U[9] = nil
U[8] = buffer.create
U[16670] = 104
-- loop: 63 repeated pass(es), re-rolled
for _i = 0, 62 do
U[8] = buffer.create
end
-- U[10] = <symbolic> -- symbolic value
U[11] = nil
U[12] = nil
U[11] = unpack
x[13797] = 116
-- loop: 63 repeated pass(es), re-rolled
for _i = 0, 62 do
i[12] = table.create
end
i[13] = nil
i[14] = nil
i[15] = nil
-- W[16] = <symbolic> -- symbolic value
W[17] = nil
W[18] = nil
W[17] = buffer.readu16
W[18226] = 102
-- loop: 63 repeated pass(es), re-rolled
for _i = 0, 62 do
-- W[18] = <symbolic> -- symbolic value
end
W[19] = buffer.readi32
W[20] = buffer.readu32
W[21] = buffer.readf32
-- loop: 5 repeated pass(es), re-rolled
for _i = 0, 4 do
W[(22 + _i)] = nil
end
W[22] = buffer.readf64
W[31977] = 215
W[25] = buffer.writeu32
W[17542] = 116
W[23299] = 57
-- loop: 62 repeated pass(es), re-rolled
for _i = 0, 61 do
W[25] = buffer.writeu32
end
W[27] = nil
W[28] = nil
W[27] = nil
W[21037] = 111
-- loop: 63 repeated pass(es), re-rolled
for _i = 0, 62 do
W[28] = string.byte
end
W[29] = bit32.rshift
-- W[30] = <symbolic> -- symbolic value
-- W[31] = <symbolic> -- symbolic value
W[32] = nil
W[33] = nil
-- W[32] = <symbolic> -- symbolic value
W[3496] = 71
W[34] = type
-- W[35] = <symbolic> -- symbolic value
W[36] = nil
W[37] = nil
W[36] = {}
W[5351] = 45
W[37] = 140
W[3354] = 40
-- loop: 5 repeated pass(es), re-rolled
for _i = 0, 4 do
W[(38 + _i)] = nil
end
-- x[38] = <symbolic> -- symbolic value
x[31153] = 12
x[40] = string.match
-- loop: 2 repeated pass(es), re-rolled
for _i = 0, 1 do
x[(6923 + (_i * 6627))] = (125 + (_i * -69))
-- x[(41 + _i)] = <symbolic> -- symbolic value
end
-- loop: 20 repeated pass(es), re-rolled
for _i = 0, 19 do
-- x[42] = <symbolic> -- symbolic value
-- x[42] = <symbolic> -- symbolic value
-- x[42] = <symbolic> -- symbolic value
end
-- x[43] = <symbolic> -- symbolic value
-- x[44] = <symbolic> -- symbolic value
x[45] = nil
x[46] = nil
-- x[45] = <symbolic> -- symbolic value
x[30581] = -28
-- loop: 21 repeated pass(es), re-rolled
for _i = 0, 20 do
-- x[46] = <symbolic> -- symbolic value
-- x[46] = <symbolic> -- symbolic value
-- x[46] = <symbolic> -- symbolic value
end
-- x[47] = <symbolic> -- symbolic value
x[48] = nil
x[49] = nil
-- x[48] = <symbolic> -- symbolic value
x[4463] = 29
x[8784] = 76
-- loop: 63 repeated pass(es), re-rolled
for _i = 0, 62 do
-- x[49] = <symbolic> -- symbolic value
end
x[50] = bit32.bxor
-- loop: 6 repeated pass(es), re-rolled
for _i = 0, 5 do
x[(51 + _i)] = nil
end
-- x[51] = <symbolic> -- symbolic value
x[4098] = -536870955
x[57] = nil
x[57] = {}
x[12886] = 111
-- null[27] = call:12 -- symbolic index write
-- null[10] = null -- symbolic index write
-- loop: 64 repeated pass(es), re-rolled
for _i = 0, 63 do
-- null[33] = nilindex:37 -- symbolic index write
end
-- nilindex:6[6] = index:t.W.lshift -- symbolic index write
x[17853] = 183
-- loop: 63 repeated pass(es), re-rolled
for _i = 0, 62 do
-- nilindex:6[13] = index:t.W.rshift -- symbolic index write
end
-- nilindex:6[15] = bit32.bnot -- symbolic index write
-- nilindex:6[7] = bit32.bxor -- symbolic index write
-- nilindex:6[9] = bit32.rrotate -- symbolic index write
x[7927] = 36
-- loop: 63 repeated pass(es), re-rolled
for _i = 0, 62 do
-- nilindex:6[9] = bit32.rrotate -- symbolic index write
end
x[24129] = -2883464
x[28650] = 67
end

-- ======== VM closure #19 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #20 (1 instruction(s)) ========
do
-- __tx1[39] = <symbolic> -- symbolic value
end

-- ======== VM closure #21 (3 instruction(s)) ========
do
-- index:Q[3][Q[2]][null] = index:N[O[R]] -- symbolic index write
end

-- ======== VM closure #22 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #23 (5 instruction(s)) ========
do
-- index:U[15][x][1] = null -- symbolic index write
-- index:U[15][x][2] = null -- symbolic index write
(U[15][x])[3] = 9;
-- index:U[15][x][2] = null -- symbolic index write
(U[15][x])[3] = 9
end

-- ======== VM closure #24 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #25 (4 instruction(s)) ========
do
-- null[11] = null -- symbolic index write
-- null[12] = null -- symbolic index write
-- null[11] = unpack -- symbolic index write
-- null[13797] = binop:-338120421 + ((t.sK(l[669], t.K[6], t.K[1])) + l[7754] - l[16396] + t.K[5]) -- symbolic index write
end

-- ======== VM closure #26 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #27 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #28 (2 instruction(s)) ========
do
local b = (44)(_ua)
end

-- ======== VM closure #29 (3 instruction(s)) ========
do
-- null[27] = null -- symbolic index write
-- null[28] = null -- symbolic index write
-- null[27] = null -- symbolic index write
end

-- ======== VM closure #30 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #31 (2 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #32 (3 instruction(s)) ========
do
-- null[55] = 217 -- symbolic index write
-- null[9] = 177 -- symbolic index write
return -1
end

-- ======== VM closure #33 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #34 (4 instruction(s)) ========
do
-- null[25] = null -- symbolic index write
-- null[26] = null -- symbolic index write
-- null[22] = nilindex:"readf64" -- symbolic index write
-- null[31977] = binop:782078074 + (t.K[1] - l[2399] - t.K[2] - l[2399] - t.K[7]) -- symbolic index write
end

