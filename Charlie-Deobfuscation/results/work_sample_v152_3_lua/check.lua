-- Devirtualized by Luraph-Deob (readable pass)
-- virtual instructions walked: 6000 | concrete statements: 6017 | unresolved regions: 2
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
H[0] = 1024
G[0] = 1024
J[0] = 1024
K[0] = 1024
S[0] = 1024
q[0] = 1024
N[0] = 1024
s[0] = 1024
r[0] = 1024
I[0] = 1024
d[0] = 1024
-- ? table.move(<args?>)
d[0] = 1024
r[0] = 1024
_[0] = 1024
-- ? table.move(<args?>)
-- ? set index <?> (symbolic)

-- ==================================================================
-- VM closure #2 -- 2000 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? N = (#W - 1)
-- [pattern: 1 instrs 2..2] x1999 repeats:
-- [instr 2]
-- ? W(...)

-- unresolved shapes (top):
--   x1999  W(...)
--   x2  table.move(<args?>)
--   x1  set index <?> (symbolic)
--   x1  N = (#W - #)
