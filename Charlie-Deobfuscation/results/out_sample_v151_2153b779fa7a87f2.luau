-- Devirtualized by Luraph-Deob (readable pass)
-- virtual instructions walked: 6001 | concrete statements: 4814 | unresolved regions: 2
--
-- legend:
--   __tN   table captured from the VM dump (register file / state cells)
--   __txN  table created at runtime during lifting
--   -- ?   unresolved expression (operands stayed symbolic in the dump)
--   identical consecutive VM instructions are collapsed with a
--   varying-values summary (loop bodies the walk unrolled)


-- ==================================================================
-- VM closure #0 -- 2000 virtual instruction(s) walked
-- ==================================================================
-- [instr 2]
local Q = -5
local O = 5
-- ? b = (N + 0)
local j = 0
-- ? Q = (j >= b)
-- ? O = (j <= b)
-- ? b = (j <= b)
__tx1[5] = 0
-- [instr 3]
-- ? Q = (__tx1)
-- ? O = (buffer.fromstring)
-- ? b = (Q + O * 4294967296)
-- [pattern: 4 instrs 5..8] x399 repeats:
-- [instr 5]
-- ? set __tx1[<key?>] = <?>
-- [instr 6]
-- ? buffer.writeu32(<args?>)
-- [instr 7]
Q = 0
O = 5
-- ? b = (N + 0)
j = 5
-- ? Q = (j >= b)
-- ? O = (j <= b)
-- ? b = (j <= b)
__tx1[5] = 5
-- [instr 8]
-- ? Q = ((F - N) / 256)
-- ? O = (F % 256)
-- ? b = (Q + O * 4294967296)
--   varying across repeats: value: 0,5,10,15,...,1990 (step 5, 399 values) | value: 5,10,15,20,...,1995 (step 5, 399 values) | value: 5,10,15,20,...,1995 (step 5, 399 values)

-- ==================================================================
-- VM closure #1 -- 0 virtual instruction(s) walked
-- ==================================================================
--   (no statements recovered from this closure)

-- ==================================================================
-- VM closure #2 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
_[0] = 1024
o[0] = 1024
c[0] = 1024
h[0] = 1024
Q[0] = 1024
O[0] = 1024
b[0] = 1024
J[0] = 1024
k[0] = 1024
S[0] = 1024
A[0] = 1024
-- ? table.move(<args?>)
S[0] = 1024
A[0] = 1024
U[0] = 1024
-- ? table.move(<args?>)
-- ? buffer.create[[object Object]] = o + (c - c % 1) (symbolic index)

-- ==================================================================
-- VM closure #3 -- 0 virtual instruction(s) walked
-- ==================================================================
--   (no statements recovered from this closure)

-- unresolved shapes (top):
--   x400  b = (N + #)
--   x400  Q = (j >= b)
--   x400  O = (j <= b)
--   x400  b = (j <= b)
--   x400  b = (Q + O * #)
--   x400  set __tx#[<key?>] = <?>
--   x399  buffer.writeu#(<args?>)
--   x399  Q = ((F - N) / #)
