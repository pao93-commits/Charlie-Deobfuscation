-- Deobfuscated by Luraph-Deob (devirtualized)
-- source: sample_v152_3
-- recovered: 6017 concrete statements over 6000 VM instructions (3 closure(s))

-- notes:
--   single-letter names are the original handler locals, kept as recovered
--   0 VM register/state writes omitted (VM mechanics, not payload code)
--   6003 dead/scratch assignments omitted (overwritten before any read)
--   _ua = placeholder for call arguments the dump did not concretize
--   comments marked "symbolic" are values the dump did not concretize

-- ====== prelude: names referenced by the recovered code ======
local G = {} -- table referenced by recovered code (contents from the VM dump)
local H = {} -- table referenced by recovered code (contents from the VM dump)
local I = {} -- table referenced by recovered code (contents from the VM dump)
local J = {} -- table referenced by recovered code (contents from the VM dump)
local K = {} -- table referenced by recovered code (contents from the VM dump)
local S = {} -- table referenced by recovered code (contents from the VM dump)
local _ = {} -- table referenced by recovered code (contents from the VM dump)
local d = {} -- table referenced by recovered code (contents from the VM dump)
local q = {} -- table referenced by recovered code (contents from the VM dump)
local r = {} -- table referenced by recovered code (contents from the VM dump)
local s = {} -- table referenced by recovered code (contents from the VM dump)
local W = nil -- referenced by recovered expressions; value not concretized

-- ======== VM closure #0 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #1 (17 instruction(s)) ========
do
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
table.move(_ua)
d[0] = 1024
r[0] = 1024
_[0] = 1024
table.move(_ua)
-- builtin:buffer.create[<?>] = binop:U + G -- symbolic index write
end

-- ======== VM closure #2 (8003 instruction(s)) ========
do
local N = (#W - 1)
-- loop: 1999 repeated pass(es), re-rolled
for _i = 0, 1998 do
W(_ua)
end
end

