-- Devirtualized by Luraph-Deob (readable pass)
-- virtual instructions walked: 6073 | concrete statements: 10010 | unresolved regions: 2036
-- dropped as symbolic noise: closures #3(131/0), #25(1999/0)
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

-- ==================================================================
-- VM closure #1 -- 0 virtual instruction(s) walked
-- ==================================================================
--   (no statements recovered from this closure)

-- ==================================================================
-- VM closure #2 -- 3 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? null[6] = null (symbolic index)
-- ? null[7] = null (symbolic index)
-- ? null[8] = null (symbolic index)
-- ? null[6] = string.sub (symbolic index)
-- ? null[7] = H.Y.wrap (symbolic index)
-- [pattern: 1 instrs 2..2] x2 repeats:
-- [instr 2]
-- ? null[7] = H.Y.wrap (symbolic index)
-- ? null[6] = string.sub (symbolic index)

-- ==================================================================
-- VM closure #4 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? null[16] = coroutine.yield (symbolic index)
-- ? null[17] = null (symbolic index)
-- ? null[18] = null (symbolic index)
-- ? null[19] = null (symbolic index)
-- ? null[20] = null (symbolic index)
-- ? null[17] = nilindex:\ (symbolic index)

-- ==================================================================
-- VM closure #5 -- 0 virtual instruction(s) walked
-- ==================================================================
--   (no statements recovered from this closure)

-- ==================================================================
-- VM closure #6 -- 0 virtual instruction(s) walked
-- ==================================================================
--   (no statements recovered from this closure)

-- ==================================================================
-- VM closure #7 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? null[34] = null (symbolic index)
-- ? null[32] = <function> (symbolic index)
-- ? null[33] = 32 (symbolic index)

-- ==================================================================
-- VM closure #8 -- 0 virtual instruction(s) walked
-- ==================================================================
--   (no statements recovered from this closure)

-- ==================================================================
-- VM closure #9 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? null[24] = null (symbolic index)
-- ? null[21] = string.byte (symbolic index)

-- ==================================================================
-- VM closure #10 -- 0 virtual instruction(s) walked
-- ==================================================================
--   (no statements recovered from this closure)

-- ==================================================================
-- VM closure #11 -- 1 virtual instruction(s) walked
-- ==================================================================

-- ==================================================================
-- VM closure #12 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? N = (0)
-- ? __t2[39] = <?>

-- ==================================================================
-- VM closure #13 -- 3 virtual instruction(s) walked
-- ==================================================================
-- [pattern: 1 instrs 1..1] x3 repeats:
-- [instr 1]
-- ? d = ((q - V) / 8)

-- ==================================================================
-- VM closure #14 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? null[48] = null (symbolic index)

-- ==================================================================
-- VM closure #15 -- 2 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? H = (0)

-- ==================================================================
-- VM closure #16 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? __t2[39] = <?>

-- ==================================================================
-- VM closure #17 -- 1999 virtual instruction(s) walked
-- ==================================================================
-- [pattern: 1 instrs 2..2] x1999 repeats:
-- [instr 2]
__tx1[39] = 4
--   varying across repeats: value: 4,8,12,16,...,7996 (step 4, 1999 values)

-- ==================================================================
-- VM closure #18 -- 3 virtual instruction(s) walked
-- ==================================================================
-- [pattern: 1 instrs 1..1] x3 repeats:
-- [instr 1]
-- ? null[55] = <function> (symbolic index)

-- ==================================================================
-- VM closure #19 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? upval:n[L[V]] = vmcall:0 (symbolic index)
-- ? V = (V Add 1)

-- ==================================================================
-- VM closure #20 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? null[37] = null (symbolic index)
-- ? null[38] = null (symbolic index)
-- ? null[39] = null (symbolic index)
-- ? null[36] = null (symbolic index)

-- ==================================================================
-- VM closure #21 -- 2 virtual instruction(s) walked
-- ==================================================================
-- [instr 2]
-- ? null[54] = null (symbolic index)
-- ? null[2] = 0 (symbolic index)
-- [instr 3]
-- ? null[2] = 0 (symbolic index)
-- ? null[54] = null (symbolic index)

-- ==================================================================
-- VM closure #22 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? null[1] = null (symbolic index)
-- ? null[2] = null (symbolic index)
-- ? null[3] = null (symbolic index)
-- ? null[4] = null (symbolic index)
-- ? null[1] = 4294967296 (symbolic index)
g[21134] = 12
g[26411] = 77

-- ==================================================================
-- VM closure #23 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? null[41] = <function> (symbolic index)
-- ? null[19034] = -1544153643 + (H.Tu(((H.Ef(H.Z[2])) < H.Z[2] and K[11315 (symbolic index)

-- ==================================================================
-- VM closure #24 -- 2 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? g = (K[20])
-- [instr 2]
-- ? 3[39] = H[39] + 4 (symbolic index)

-- ==================================================================
-- VM closure #26 -- 3 virtual instruction(s) walked
-- ==================================================================
-- [pattern: 1 instrs 1..1] x3 repeats:
-- [instr 1]
-- ? null[46] = 228 (symbolic index)

-- ==================================================================
-- VM closure #27 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? null[1] = null (symbolic index)

-- ==================================================================
-- VM closure #28 -- 3 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? null[52] = null (symbolic index)
-- ? null[53] = null (symbolic index)
-- ? null[52] = <function> (symbolic index)
-- ? null[9774] = -53580 + (H.Tu(g[3983] - g[25182] - g[11315] + g[5788],  (symbolic index)
-- [pattern: 1 instrs 2..2] x2 repeats:
-- [instr 2]
-- ? null[9774] = -53580 + (H.Tu(g[3983] - g[25182] - g[11315] + g[5788],  (symbolic index)
-- ? null[52] = <function> (symbolic index)

-- ==================================================================
-- VM closure #29 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? null[11] = null (symbolic index)
-- ? null[12] = null (symbolic index)
-- ? null[13] = null (symbolic index)
-- ? null[14] = null (symbolic index)
-- ? null[10] = nilindex:\ (symbolic index)
-- ? null[21145] = -6233117955 + ((H.Tu((H.Ku(g[12528])) + H.Z[6], H.Z[5] (symbolic index)
-- ? null[14242] = 7 + ((H.Ff(H.Z[6] + H.Z[1] + g[14485], (K))) == g[14485 (symbolic index)

-- ==================================================================
-- VM closure #30 -- 3 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? null[25] = nilindex:\ (symbolic index)
-- ? null[26] = null (symbolic index)
-- ? null[26] = nilindex:\ (symbolic index)
-- [pattern: 1 instrs 2..2] x2 repeats:
-- [instr 2]
-- ? null[26] = nilindex:\ (symbolic index)

-- ==================================================================
-- VM closure #31 -- 3 virtual instruction(s) walked
-- ==================================================================
-- [pattern: 1 instrs 1..1] x3 repeats:
-- [instr 1]
-- ? null[1] = null (symbolic index)

-- ==================================================================
-- VM closure #32 -- 0 virtual instruction(s) walked
-- ==================================================================
--   (no statements recovered from this closure)

-- ==================================================================
-- VM closure #33 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? null[109] = K[36][m] (symbolic index)

-- unresolved shapes (top):
--   x3  d = ((q - V) / #)
--   x2  __t#[#] = <?>
--   x1  N = (#)
--   x1  H = (#)
--   x1  V = (V Add #)
--   x1  g = (K[#])
