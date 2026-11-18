-- Devirtualized by Luraph-Deob (readable pass)
-- virtual instructions walked: 6032 | concrete statements: 11993 | unresolved regions: 4
-- dropped as symbolic noise: closures #4(4384/64)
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
-- [instr 1]
local S = true
S = false
S = true
-- ? S = (t[5][t[4]])
local _ = nil
-- ? t = (X[5][X[4]])
-- ? X = (A[15](S) - t)
local B = nil
local e = nil
-- ? _ = (s[5][s[4]])
-- ? B = (buffer.create)
-- ? e = (X - X % 4)
-- ? s = (e - 1)
-- [pattern: 5 instrs 2..6] x399 repeats:
-- [instr 2]
local A = -4
local t = 4
-- ? X = (s + 0)
local s = 0
-- ? A = (s >= X)
-- ? t = (s <= X)
-- ? X = (s <= X)
__tx1[1] = 0
-- [instr 3]
-- ? C = (bit32.band)
-- ? s[5][s[4]][1] = Y[C] (symbolic index)
-- ? s[5][s[4]][bit32.band] = Y[I] (symbolic index)
-- [instr 4]
-- ? X = (bit32.band)
-- ? s[5][s[4]][2] = Y[X] (symbolic index)
-- ? s[5][s[4]][bit32.band] = Y[t] (symbolic index)
-- [instr 5]
-- ? t = (bit32.band)
-- ? s[5][s[4]][3] = Y[t] (symbolic index)
-- ? s[5][s[4]][bit32.band] = Y[q] (symbolic index)
-- [instr 6]
-- ? S = (bit32.band)
-- ? s[5][s[4]][4] = Y[S] (symbolic index)
-- ? s[5][s[4]][bit32.band] = Y[q] (symbolic index)
-- ? I = (bit32.bor)
S = true
-- ? buffer.writeu32(<args?>)
--   varying across repeats: value: -4,0,4,8,...,1588 (step 4, 399 values) | value: 0,4,8,12,...,1592 (step 4, 399 values) | value: 0,4,8,12,...,1592 (step 4, 399 values)

-- ==================================================================
-- VM closure #1 -- 3 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? false[<key?>] = H[5][H[4]] - H[5][H[4]] % 2 + 1 (symbolic index)
-- ? t[5][t[4]] = (137453 * t[5][t[4]] + 1000 (symbolic index)
-- ? t[5][t[4]] = (877885 * t[5][t[4]] + 1190 (symbolic index)

-- ==================================================================
-- VM closure #2 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 2]
-- ? s(...)

-- ==================================================================
-- VM closure #3 -- 1999 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? X = (H + 1)
-- [instr 3]
-- ? X = (buffer.create)
-- ? I = (S - 1)
-- [instr 4]
local C = 0
-- ? I = (C <= I)
__tx1[2] = 0
-- ? I = (I + 0)
-- [pattern: 2 instrs 5..6] x998 repeats:
-- [instr 5]
-- ? I = (t[5][t[4]][r])
-- ? buffer.writeu32(<args?>)
local I = nil
-- [instr 6]
C = 4
-- ? I = (I + 0)
-- ? I = (C <= I)
__tx1[2] = 4
--   varying across repeats: value: 4,8,12,16,...,3992 (step 4, 998 values) | value: 4,8,12,16,...,3992 (step 4, 998 values)

-- ==================================================================
-- VM closure #5 -- 3 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
local k = nil
local c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (r[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c >= 2)
-- ? k = (c CompareNe 3)
-- ? table.move[s[_]] = C[D[_]] + t[_] (symbolic index)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
-- ? c = (s[_])
-- ? k = (c < 8)
-- ? k = (c < 4)
-- ? k = (c < 2)
-- ? k = (c == 1)
-- ? _ = (_ Add 1)
t = true
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
t = false
t = true
-- ? t = <?>
-- ? _ = (_ Add 1)
k = nil
c = false
c = true
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)
-- [pattern: 1 instrs 2..2] x2 repeats:
-- [instr 2]
-- ? table.move[null] = s[_] (symbolic index)
-- ? _ = (_ Add 1)

-- ==================================================================
-- VM closure #6 -- 0 virtual instruction(s) walked
-- ==================================================================
--   (no statements recovered from this closure)

-- ==================================================================
-- VM closure #7 -- 2 virtual instruction(s) walked
-- ==================================================================

-- ==================================================================
-- VM closure #8 -- 4 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
local D = 119
-- ? W = (D[6])
-- ? z = (buffer.readu8)
-- ? Xp = (X + 1)

-- ==================================================================
-- VM closure #9 -- 5 virtual instruction(s) walked
-- ==================================================================
-- [pattern: 1 instrs 1..1] x2 repeats:
-- [instr 1]
-- ? false[<key?>] = (782961 * H[5][H[4]] + 85380447) % 26843545 (symbolic index)
-- ? false[<key?>] = (781679 * H[5][H[4]] + 261459521) % 2684354 (symbolic index)
-- ? false[<key?>] = (402433 * H[5][H[4]] + 201353629) % 2684354 (symbolic index)
-- [instr 3]
-- ? false[<key?>] = (701285 * H[5][H[4]] + 240267563) % 2684354 (symbolic index)
-- ? false[<key?>] = (111383 * H[5][H[4]] + 240344929) % 2684354 (symbolic index)
-- ? t[5][t[4]] = (1 * t[5][t[4]] + 234779836 (symbolic index)

-- ==================================================================
-- VM closure #10 -- 3 virtual instruction(s) walked
-- ==================================================================
-- [pattern: 1 instrs 2..2] x3 repeats:
-- [instr 2]
-- ? null[null] = -2165404791 (symbolic index)

-- ==================================================================
-- VM closure #11 -- 3 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? false[<key?>] = true (symbolic index)
-- ? H = (t[5][t[4]][nil])
-- ? X[5][X[4]](...)
local H = 396631380
t = nil
-- ? s[5][s[4]] = 396631380 (symbolic index)
-- ? P[5][P[4]](...)

-- unresolved shapes (top):
--   x1397  buffer.writeu#(<args?>)
--   x999  I = (I + #)
--   x999  I = (C <= I)
--   x998  I = (t[#][t[#]][r])
--   x400  X = (s + #)
--   x400  A = (s >= X)
--   x400  t = (s <= X)
--   x400  X = (s <= X)
