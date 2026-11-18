-- Devirtualized by Luraph-Deob (readable pass)
-- virtual instructions walked: 6047 | concrete statements: 7028 | unresolved regions: 9
-- dropped as symbolic noise: closures #5(3002/2), #6(6000/0), #12(1670/256)
--
-- legend:
--   __tN   table captured from the VM dump (register file / state cells)
--   __txN  table created at runtime during lifting
--   -- ?   unresolved expression (operands stayed symbolic in the dump)
--   identical consecutive VM instructions are collapsed with a
--   varying-values summary (loop bodies the walk unrolled)


-- ==================================================================
-- VM closure #0 -- 0 virtual instruction(s) walked
-- ==================================================================
--   (no statements recovered from this closure)

-- ==================================================================
-- VM closure #1 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? set index false (symbolic)
-- ? set index false (symbolic)
-- ? set index false (symbolic)

-- ==================================================================
-- VM closure #2 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? w[5][w[4]](...)

-- ==================================================================
-- VM closure #3 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? set index false (symbolic)
-- ? set index false (symbolic)
-- ? set index false (symbolic)

-- ==================================================================
-- VM closure #4 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? w[5][w[4]](...)

-- ==================================================================
-- VM closure #7 -- 2000 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? d = (U[5][U[4]])
-- ? Y = (q[5][q[4]])
-- ? U = (m[85](d) - Y)
local q = nil
local n = nil
local e = nil
-- ? q = (null)
-- ? n = (buffer.create)
-- ? e = (U - U % 4)
-- ? B = (e - 1)
-- [pattern: 5 instrs 2..6] x399 repeats:
-- [instr 2]
local m = -4
local U = 4
-- ? q = (B + 0)
local B = 0
-- ? U = (B >= q)
-- ? m = (B <= q)
-- ? q = (B <= q)
__tx1[2] = 0
-- [instr 3]
-- ? q = (bit32.band)
-- ? B = (bit32.band)
-- ? set index bit32.band (symbolic)
-- ? set index bit32.band (symbolic)
-- [instr 4]
-- ? U = (bit32.band)
-- ? q = (bit32.band)
-- ? set index bit32.band (symbolic)
-- ? set index bit32.band (symbolic)
B = nil
-- ? B = (bit32.band)
-- [instr 5]
-- ? U = (bit32.band)
-- ? set index J (symbolic)
-- ? set index bit32.band (symbolic)
q = nil
-- ? q = (bit32.band)
-- [instr 6]
-- ? U = (bit32.band)
-- ? set index J (symbolic)
-- ? set index bit32.band (symbolic)
-- ? q = (bit32.bor)
-- ? buffer.writeu32(<args?>)
--   varying across repeats: value: -4,0,4,8,...,1588 (step 4, 399 values) | value: 0,4,8,12,...,1592 (step 4, 399 values) | value: 0,4,8,12,...,1592 (step 4, 399 values)

-- ==================================================================
-- VM closure #8 -- 3 virtual instruction(s) walked
-- ==================================================================
-- [pattern: 1 instrs 1..1] x3 repeats:
-- [instr 1]
-- ? set index false (symbolic)
-- ? set index false (symbolic)
-- ? set index false (symbolic)
-- ? set index false (symbolic)

-- ==================================================================
-- VM closure #9 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? set index false (symbolic)
-- ? set index false (symbolic)
-- ? set index false (symbolic)
-- ? set index false (symbolic)

-- ==================================================================
-- VM closure #10 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? set index false (symbolic)
-- ? w = (U[5][U[4]][nil])
-- ? q[5][q[4]](...)
-- ? set index null (symbolic)
-- ? v[5][v[4]](...)

-- ==================================================================
-- VM closure #11 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
local V = nil
local Z = nil
-- ? y = (1)
-- ? d = (w[2][U])
-- ? Y = (v[-2][x])
-- ? n = (-1)
-- ? V = (buffer.readu8)
-- ? Z = (1 + v)
local y = nil
local Y = nil
-- ? set index 49 (symbolic)

-- ==================================================================
-- VM closure #13 -- 0 virtual instruction(s) walked
-- ==================================================================
--   (no statements recovered from this closure)

-- ==================================================================
-- VM closure #14 -- 0 virtual instruction(s) walked
-- ==================================================================
--   (no statements recovered from this closure)

-- ==================================================================
-- VM closure #15 -- 0 virtual instruction(s) walked
-- ==================================================================
--   (no statements recovered from this closure)

-- ==================================================================
-- VM closure #16 -- 0 virtual instruction(s) walked
-- ==================================================================
--   (no statements recovered from this closure)

-- ==================================================================
-- VM closure #17 -- 0 virtual instruction(s) walked
-- ==================================================================
--   (no statements recovered from this closure)

-- unresolved shapes (top):
--   x2399  set index bit#.band (symbolic)
--   x1200  q = (bit#.band)
--   x1199  U = (bit#.band)
--   x800  B = (bit#.band)
--   x799  set index J (symbolic)
--   x400  q = (B + #)
--   x400  U = (B >= q)
--   x400  m = (B <= q)
