-- Deobfuscated by Luraph-Deob (devirtualized)
-- source: sample_v149_a
-- recovered: 1447 concrete statements over 4049 VM instructions (35 closure(s))
-- dropped closures (state not concretized): #1, #21, #31, #33, #35

-- notes:
--   single-letter names are the original handler locals, kept as recovered
--   1352 VM register/state writes omitted (VM mechanics, not payload code)
--   1446 dead/scratch assignments omitted (overwritten before any read)
--   _ua = placeholder for call arguments the dump did not concretize
--   comments marked "symbolic" are values the dump did not concretize

-- ======== VM closure #0 (5 instruction(s)) ========
do
-- null[46] = null -- symbolic index write
-- null[42] = <value> -- symbolic index write
-- null[43] = <function> -- symbolic index write
-- null[46] = index:d._.yield -- symbolic index write
-- null[46] = index:d._.yield -- symbolic index write
end

-- ======== VM closure #2 (3 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #3 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #4 (5 instruction(s)) ========
do
-- null[33] = null -- symbolic index write
-- null[34] = null -- symbolic index write
-- null[35] = null -- symbolic index write
-- null[32] = call:31 -- symbolic index write
-- null[26632] = binop:17 + (d.BC((d.zC((d.RC(a[2095], a[6082], a[2095])), d.O[8], a[31840])) - a[23297])) -- symbolic index write
end

-- ======== VM closure #5 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #6 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #7 (2852 instruction(s)) ========
do
local e = nil
local Q = nil
-- loop: 60 repeated pass(es), re-rolled
for _i = 0, 59 do
Q = (e[41]() ~= 0)
end
end

-- ======== VM closure #8 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #9 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #10 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #11 (2 instruction(s)) ========
do
local S = (S + 1)
end

-- ======== VM closure #12 (2 instruction(s)) ========
do
-- null[57] = -9.607957529656036e+206 -- symbolic index write
-- null[36] = 202 -- symbolic index write
end

-- ======== VM closure #13 (1 instruction(s)) ========
do
-- null[null] = 0 -- symbolic index write
end

-- ======== VM closure #14 (4 instruction(s)) ========
do
-- nilindex:58[1] = nilindex:53 -- symbolic index write
-- nilindex:58[15] = null -- symbolic index write
-- nilindex:58[5] = null -- symbolic index write
-- null[17438] = binop:-3879715982 + (d.RC((d.aC((d.RC(d.O[6])), (C[12341]))) <= C[30846] and C[2828] or d.O[3], d.O[5], C[30846])) -- symbolic index write
end

-- ======== VM closure #15 (4 instruction(s)) ========
do
-- nilindex:54[binop:a + 1] = null -- symbolic index write
-- nilindex:54[binop:d + 2] = null -- symbolic index write
-- nilindex:54[binop:G + 3] = null -- symbolic index write
-- nilindex:54[binop:G + 3] = null -- symbolic index write
end

-- ======== VM closure #16 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #17 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #18 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #19 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #20 (10 instruction(s)) ========
do
-- loop: 5 repeated pass(es), re-rolled
for _i = 0, 4 do
-- null[(49 + _i)] = null -- symbolic index write
end
-- null[49] = <function> -- symbolic index write
-- null[51] = <function> -- symbolic index write
-- null[15960] = binop:-17404 + (d.RC((d.aC((d.GC((d.HC(a[32597], (a[28651]))))), (a[5757]))), a[30828], a[17487])) -- symbolic index write
-- null[51] = <function> -- symbolic index write
-- null[15960] = binop:-17404 + (d.RC((d.aC((d.GC((d.HC(a[32597], (a[28651]))))), (a[5757]))), a[30828], a[17487])) -- symbolic index write
end

-- ======== VM closure #22 (3 instruction(s)) ========
do
-- null[10] = call:38 -- symbolic index write
-- null[10] = call:38 -- symbolic index write
-- null[10] = call:38 -- symbolic index write
end

-- ======== VM closure #23 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #24 (2 instruction(s)) ========
do
-- null[41] = nilindex:28 -- symbolic index write
return -1, 111, nil
end

-- ======== VM closure #25 (3 instruction(s)) ========
do
-- null[7] = null -- symbolic index write
-- null[7] = null -- symbolic index write
-- null[7] = null -- symbolic index write
end

-- ======== VM closure #26 (6 instruction(s)) ========
do
-- null[5] = null -- symbolic index write
-- null[3] = null -- symbolic index write
-- null[5] = null -- symbolic index write
-- null[3] = null -- symbolic index write
-- null[5] = null -- symbolic index write
-- null[3] = null -- symbolic index write
end

-- ======== VM closure #27 (2 instruction(s)) ========
do
-- null[null] = index:C[10][W] -- symbolic index write
-- null[3] = null -- symbolic index write
end

-- ======== VM closure #28 (2 instruction(s)) ========
do
-- null[45] = nilindex:44 -- symbolic index write
-- null[50] = nilindex:36 -- symbolic index write
end

-- ======== VM closure #29 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #30 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #32 (6 instruction(s)) ========
do
-- nilindex:58[27] = bit32.bnot -- symbolic index write
-- nilindex:58[28] = bit32.lshift -- symbolic index write
-- nilindex:58[29] = index:d.A.unpack -- symbolic index write
-- nilindex:58[6] = nilindex:52 -- symbolic index write
-- nilindex:58[11] = nilindex:41 -- symbolic index write
-- nilindex:58[12] = nilindex:7 -- symbolic index write
end

-- ======== VM closure #34 (5 instruction(s)) ========
do
-- null[60] = null -- symbolic index write
-- null[56] = <function> -- symbolic index write
-- null[29002] = binop:-1200718200 + (d.aC((C[31840] < C[17486] and C[9561] or C[13946]) - d.O[2] + C[26632], (C[32597]))) -- symbolic index write
-- null[57] = <function> -- symbolic index write
-- null[57] = <function> -- symbolic index write
end

-- ======== VM closure #36 (7 instruction(s)) ========
do
-- null[36] = tostring -- symbolic index write
-- loop: 5 repeated pass(es), re-rolled
for _i = 0, 4 do
-- null[(37 + _i)] = null -- symbolic index write
end
-- null[37] = global:pcall -- symbolic index write
end

-- ======== VM closure #37 (3 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #38 (10 instruction(s)) ========
do
-- loop: 7 repeated pass(es), re-rolled
for _i = 0, 6 do
-- null[(9 + _i)] = null -- symbolic index write
end
-- null[9] = nilindex:"readu8" -- symbolic index write
-- null[10] = <value> -- symbolic index write
-- null[10] = <value> -- symbolic index write
end

-- ======== VM closure #39 (0 instruction(s)) ========
-- (no statements recovered from this closure)

