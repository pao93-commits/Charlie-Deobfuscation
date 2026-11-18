-- Devirtualized by Luraph-Deob (readable pass)
-- virtual instructions walked: 12024 | concrete statements: 10861 | unresolved regions: 3
-- dropped as symbolic noise: closures #0(6000/6), #4(4512/0), #11(10000/0)
--
-- legend:
--   __tN   table captured from the VM dump (register file / state cells)
--   __txN  table created at runtime during lifting
--   -- ?   unresolved expression (operands stayed symbolic in the dump)
--   identical consecutive VM instructions are collapsed with a
--   varying-values summary (loop bodies the walk unrolled)


-- ==================================================================
-- VM closure #1 -- 2000 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
local C = true
C = true
C = false
C = true
-- ? C = (Y[6][Y[5]])
local x = nil
-- ? Y = (d[6][d[5]])
-- ? d = (R[114](C) - Y)
x = nil
x = nil
local a = nil
local W = nil
-- ? x = (L[6][L[5]])
-- ? a = (buffer.create)
-- ? W = (d - d % 4)
-- ? L = (W - 1)
-- [pattern: 5 instrs 2..6] x399 repeats:
-- [instr 2]
local Y = -4
local d = 4
-- ? L = (L + 0)
-- ? Y = (k >= L)
-- ? d = (k <= L)
-- ? L = (k <= L)
__tx1[2] = 0
-- [instr 3]
-- ? a = (bit32.band)
-- ? set index 1 (symbolic)
-- ? set index s19993(builtin:bit32.band) (symbolic)
-- [instr 4]
-- ? d = (bit32.band)
-- ? set index 2 (symbolic)
-- ? set index s20004(builtin:bit32.band) (symbolic)
-- [instr 5]
-- ? Y = (bit32.band)
-- ? set index 3 (symbolic)
-- ? set index s20015(builtin:bit32.band) (symbolic)
-- [instr 6]
-- ? Y = (bit32.band)
-- ? set index 4 (symbolic)
-- ? set index s20026(builtin:bit32.band) (symbolic)
-- ? d = (bit32.bor)
-- ? buffer.writeu32(<args?>)
--   varying across repeats: value: -4,0,4,8,...,1588 (step 4, 399 values) | value: 0,4,8,12,...,1592 (step 4, 399 values)

-- ==================================================================
-- VM closure #2 -- 0 virtual instruction(s) walked
-- ==================================================================
--   (no statements recovered from this closure)

-- ==================================================================
-- VM closure #3 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
local O = 43
-- ? j = (O[4])
-- ? Nq = (buffer.readu8)
-- ? Bq = (1 + Y)

-- ==================================================================
-- VM closure #5 -- 4 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
__t4[<?>] = X:true
-- ? F = (Y[6][Y[5]][nil])
-- ? d[6][d[5]](...)
local F = 411495206
Y = nil
-- ? set index s98467(index:L[5]) (symbolic)
-- ? O[6][O[5]](...)

-- ==================================================================
-- VM closure #6 -- 0 virtual instruction(s) walked
-- ==================================================================
--   (no statements recovered from this closure)

-- ==================================================================
-- VM closure #7 -- 7 virtual instruction(s) walked
-- ==================================================================
-- [pattern: 1 instrs 1..1] x2 repeats:
-- [instr 1]
__t4[<?>] = X:62936724
__t4[<?>] = X:246471791
__t4[<?>] = X:66228612
-- [instr 3]
__t4[<?>] = X:235536324
__t4[<?>] = X:101228921
-- ? set index s98479(index:Y[5]) (symbolic)
-- [instr 4]
__t4[<?>] = X:240492740
__t4[<?>] = X:177079747
__t4[<?>] = X:93073134
__t4[<?>] = X:16922003

-- ==================================================================
-- VM closure #8 -- 4 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
__t4[<?>] = X:16922003
-- ? set index s98487(index:Y[5]) (symbolic)
-- ? set index s98495(index:Y[5]) (symbolic)

-- ==================================================================
-- VM closure #9 -- 0 virtual instruction(s) walked
-- ==================================================================
--   (no statements recovered from this closure)

-- ==================================================================
-- VM closure #10 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 2]
-- ? O(...)

-- unresolved shapes (top):
--   x1599  set index # (symbolic)
--   x1599  set index s#(builtin:bit#.band) (symbolic)
--   x799  Y = (bit#.band)
--   x400  L = (L + #)
--   x400  Y = (k >= L)
--   x400  d = (k <= L)
--   x400  L = (k <= L)
--   x400  a = (bit#.band)
