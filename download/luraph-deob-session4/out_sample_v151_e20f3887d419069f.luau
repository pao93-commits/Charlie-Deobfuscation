-- Devirtualized by Luraph-Deob (readable pass)
-- virtual instructions walked: 10022 | concrete statements: 14648 | unresolved regions: 2002
-- dropped as symbolic noise: closures #0(4448/0), #11(24/0)
--
-- legend:
--   __tN   table captured from the VM dump (register file / state cells)
--   __txN  table created at runtime during lifting
--   -- ?   unresolved expression (operands stayed symbolic in the dump)
--   identical consecutive VM instructions are collapsed with a
--   varying-values summary (loop bodies the walk unrolled)


-- ==================================================================
-- VM closure #1 -- 0 virtual instruction(s) walked
-- ==================================================================
--   (no statements recovered from this closure)

-- ==================================================================
-- VM closure #2 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? n = (null)
-- ? H = (l[n])
local h = 61
-- ? i = (h[7])
-- ? A = (0)
-- ? g = (H + 1)

-- ==================================================================
-- VM closure #3 -- 2000 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
local i = false
i = true
-- ? i = (o[5][o[4]])
local t = nil
-- ? o = (V[5][V[4]])
-- ? V = (m[34](i) - o)
local r = nil
local q = nil
-- ? t = (P[5][P[4]])
-- ? r = (buffer.create)
-- ? q = (V - V % 4)
-- ? P = (q - 1)
-- [pattern: 5 instrs 2..6] x399 repeats:
-- [instr 2]
local o = -4
local V = 4
-- ? P = (P + 0)
-- ? V = (_ >= P)
-- ? o = (_ <= P)
-- ? P = (_ <= P)
__tx1[5] = 0
-- [instr 3]
-- ? P = (bit32.band)
-- ? P[5][P[4]][1] = n[P] (symbolic index)
-- ? P[5][P[4]][bit32.band] = n[V] (symbolic index)
-- [instr 4]
-- ? t = (bit32.band)
-- ? P[5][P[4]][2] = n[t] (symbolic index)
-- ? P[5][P[4]][bit32.band] = n[i] (symbolic index)
-- [instr 5]
-- ? i = (bit32.band)
-- ? P[5][P[4]][3] = n[i] (symbolic index)
-- ? P[5][P[4]][bit32.band] = n[e] (symbolic index)
i = true
-- [instr 6]
-- ? o = (bit32.band)
-- ? P[5][P[4]][4] = n[o] (symbolic index)
-- ? P[5][P[4]][bit32.band] = n[e] (symbolic index)
-- ? V = (bit32.bor)
-- ? buffer.writeu32(<args?>)
--   varying across repeats: value: -4,0,4,8,...,1588 (step 4, 399 values) | value: 0,4,8,12,...,1592 (step 4, 399 values)

-- ==================================================================
-- VM closure #4 -- 3 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? F[5][F[4]] = true (symbolic index)
-- ? F = (o[5][o[4]][nil])
-- ? V[5][V[4]](...)
local F = 285447426
o = nil
-- ? P[5][P[4]] = 285447426 (symbolic index)
-- ? a[5][a[4]](...)

-- ==================================================================
-- VM closure #5 -- 3 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? F[5][F[4]] = F[5][F[4]] - F[5][F[4]] % 2 (symbolic index)
-- ? o[5][o[4]] = (866285 * o[5][o[4]] + 2453 (symbolic index)

-- ==================================================================
-- VM closure #6 -- 0 virtual instruction(s) walked
-- ==================================================================
--   (no statements recovered from this closure)

-- ==================================================================
-- VM closure #7 -- 0 virtual instruction(s) walked
-- ==================================================================
--   (no statements recovered from this closure)

-- ==================================================================
-- VM closure #8 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 2]
-- ? a(...)

-- ==================================================================
-- VM closure #9 -- 5 virtual instruction(s) walked
-- ==================================================================
-- [pattern: 1 instrs 1..1] x2 repeats:
-- [instr 1]
-- ? F[5][F[4]] = (877059 * F[5][F[4]] + 2133 (symbolic index)
-- ? F[5][F[4]] = (436899 * F[5][F[4]] + 8088 (symbolic index)
-- ? F[5][F[4]] = (192849 * F[5][F[4]] + 1859 (symbolic index)
-- [instr 3]
-- ? o[5][o[4]] = (1 * o[5][o[4]] + 34698874 (symbolic index)
-- ? F[5][F[4]] = (971689 * F[5][F[4]] + 2662 (symbolic index)
-- ? F[5][F[4]] = (807787 * F[5][F[4]] + 1764 (symbolic index)

-- ==================================================================
-- VM closure #10 -- 1999 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? V = (F + 1)
-- [instr 3]
-- ? V = (buffer.create)
-- ? A = (n - n % 4)
-- ? g = (A - 1)
-- [instr 4]
-- ? V = (g + 0)
-- ? o = (P >= V)
-- ? V = (P <= V)
__tx1[4] = 0
o = 4
-- [pattern: 2 instrs 5..6] x998 repeats:
-- [instr 5]
-- ? A = (o[5][o[4]][f])
-- ? buffer.writeu32(<args?>)
local A = nil
-- [instr 6]
-- ? V = (g + 0)
-- ? o = (P >= V)
o = 4
-- ? V = (P <= V)
__tx1[4] = 4
--   varying across repeats: value: 4,8,12,16,...,3992 (step 4, 998 values)

-- unresolved shapes (top):
--   x1397  buffer.writeu#(<args?>)
--   x999  V = (g + #)
--   x999  o = (P >= V)
--   x999  V = (P <= V)
--   x998  A = (o[#][o[#]][f])
--   x400  P = (P + #)
--   x400  V = (_ >= P)
--   x400  o = (_ <= P)
