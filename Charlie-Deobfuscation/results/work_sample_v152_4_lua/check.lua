-- Devirtualized by Luraph-Deob (readable pass)
-- virtual instructions walked: 12040 | concrete statements: 7617 | unresolved regions: 4002
-- dropped as symbolic noise: closures #5(4000/0), #10(1999/0), #14(4000/0), #18(4000/0)
--
-- legend:
--   __tN   table captured from the VM dump (register file / state cells)
--   __txN  table created at runtime during lifting
--   -- ?   unresolved expression (operands stayed symbolic in the dump)
--   identical consecutive VM instructions are collapsed with a
--   varying-values summary (loop bodies the walk unrolled)


-- ==================================================================
-- VM closure #0 -- 3 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? B = (Z[s])
-- ? set index p[s] (symbolic)
-- ? set index F + 1 (symbolic)
-- ? s = (s Add 1)
-- [pattern: 1 instrs 2..2] x2 repeats:
-- [instr 2]
-- ? set index p[s] (symbolic)
-- ? set index F + 1 (symbolic)
-- ? s = (s Add 1)
-- ? B = (Z[s])

-- ==================================================================
-- VM closure #1 -- 1999 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? Z = (X + 1)
-- [instr 3]
-- ? Z = (buffer.create)
-- ? G = (q - q % 4)
-- ? O = (G - 1)
-- [instr 4]
-- ? Z = (O + 0)
-- ? o = (W <= Z)
-- ? Z = (W <= Z)
__tx1[3] = 0
local o = 4
-- [pattern: 2 instrs 5..6] x998 repeats:
-- [instr 5]
-- ? buffer.writeu32(<args?>)
-- ? G = (o[6][o[5]][T])
-- [instr 6]
-- ? Z = (O + 0)
o = 4
-- ? o = (W <= Z)
-- ? Z = (W <= Z)
__tx1[3] = 4
--   varying across repeats: value: 4,8,12,16,...,3992 (step 4, 998 values)

-- ==================================================================
-- VM closure #2 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? set index X[5] (symbolic)
-- ? set index o[5] (symbolic)
-- ? set index o[5] (symbolic)

-- ==================================================================
-- VM closure #3 -- 3 virtual instruction(s) walked
-- ==================================================================
-- [pattern: 1 instrs 1..1] x2 repeats:
-- [instr 1]
-- ? set index X[5] (symbolic)
-- ? set index X[5] (symbolic)
-- ? set index X[5] (symbolic)
-- ? set index X[5] (symbolic)
-- [instr 3]
-- ? set index X[5] (symbolic)
-- ? set index X[5] (symbolic)
-- ? set index o[5] (symbolic)
-- ? set index X[5] (symbolic)

-- ==================================================================
-- VM closure #4 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? set index X[5] (symbolic)
-- ? X = (o[6][o[5]][nil])
-- ? Z[6][Z[5]](...)
-- ? set index W[5] (symbolic)
-- ? p[6][p[5]](...)

-- ==================================================================
-- VM closure #6 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? X[6][X[5]](...)

-- ==================================================================
-- VM closure #7 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? X[6][X[5]](...)

-- ==================================================================
-- VM closure #8 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? K = (X[24])
-- ? X[21](...)

-- ==================================================================
-- VM closure #9 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? set index X[5] (symbolic)
-- ? set index o[5] (symbolic)
-- ? set index Z[5] (symbolic)
-- ? set index Z[5] (symbolic)

-- ==================================================================
-- VM closure #11 -- 2000 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? O = (o[6][o[5]])
-- ? L = (Z[6][Z[5]])
-- ? o = (K[84](O) - L)
local Z = nil
local f = nil
local d = nil
-- ? Z = (W[6][W[5]])
-- ? f = (buffer.create)
-- ? d = (o - o % 4)
-- ? W = (d - 1)
-- [pattern: 5 instrs 2..6] x399 repeats:
-- [instr 2]
Z = 4
-- ? W = (W + 0)
-- ? o = (z >= W)
-- ? Z = (z <= W)
-- ? W = (z <= W)
__tx1[4] = 0
o = -4
-- [instr 3]
-- ? W = (bit32.band)
-- ? set index 1 (symbolic)
-- ? set index bit32.band (symbolic)
-- [instr 4]
-- ? Z = (bit32.band)
-- ? set index 2 (symbolic)
-- ? set index bit32.band (symbolic)
-- [instr 5]
-- ? set index 3 (symbolic)
-- ? set index bit32.band (symbolic)
-- ? o = (bit32.band)
-- [instr 6]
-- ? O = (bit32.band)
-- ? set index 4 (symbolic)
-- ? set index bit32.band (symbolic)
-- ? L = (bit32.bor)
-- ? buffer.writeu32(<args?>)
--   varying across repeats: value: 0,4,8,12,...,1592 (step 4, 399 values) | value: -4,0,4,8,...,1588 (step 4, 399 values)

-- ==================================================================
-- VM closure #12 -- 0 virtual instruction(s) walked
-- ==================================================================
--   (no statements recovered from this closure)

-- ==================================================================
-- VM closure #13 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? q = (J[X])
-- ? M = (W)
-- ? G = (M[4])
-- ? J = (buffer.readu8)

-- ==================================================================
-- VM closure #15 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 2]
-- ? W(...)

-- ==================================================================
-- VM closure #16 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? set index X[5] (symbolic)
-- ? set index o[5] (symbolic)
-- ? set index Z[5] (symbolic)

-- ==================================================================
-- VM closure #17 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? set index o[5] (symbolic)
-- ? K = (W[6][W[5]])
-- ? set index u[5] (symbolic)

-- ==================================================================
-- VM closure #19 -- 3 virtual instruction(s) walked
-- ==================================================================
-- [pattern: 1 instrs 2..2] x3 repeats:
-- [instr 2]
-- ? q[<key?>] = 0
-- ? q[<key?>] = 0

-- unresolved shapes (top):
--   x1599  set index # (symbolic)
--   x1599  set index bit#.band (symbolic)
--   x1397  buffer.writeu#(<args?>)
--   x999  Z = (O + #)
--   x999  o = (W <= Z)
--   x999  Z = (W <= Z)
--   x998  G = (o[#][o[#]][T])
--   x400  W = (W + #)
