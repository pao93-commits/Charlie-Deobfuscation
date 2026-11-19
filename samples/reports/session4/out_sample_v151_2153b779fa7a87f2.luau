-- Deobfuscated by Luraph-Deob (devirtualized)
-- source: sample_v151_2153b779fa7a87f2
-- recovered: 4814 concrete statements over 6001 VM instructions (4 closure(s))

-- notes:
--   single-letter names are the original handler locals, kept as recovered
--   0 VM register/state writes omitted (VM mechanics, not payload code)
--   4000 dead/scratch assignments omitted (overwritten before any read)
--   _ua = placeholder for call arguments the dump did not concretize
--   comments marked "symbolic" are values the dump did not concretize

-- ====== prelude: names referenced by the recovered code ======
local A = {} -- table referenced by recovered code (contents from the VM dump)
local J = {} -- table referenced by recovered code (contents from the VM dump)
local S = {} -- table referenced by recovered code (contents from the VM dump)
local U = {} -- table referenced by recovered code (contents from the VM dump)
local _ = {} -- table referenced by recovered code (contents from the VM dump)
local __tx1 = {} -- table referenced by recovered code (contents from the VM dump)
local c = {} -- table referenced by recovered code (contents from the VM dump)
local h = {} -- table referenced by recovered code (contents from the VM dump)
local k = {} -- table referenced by recovered code (contents from the VM dump)
local o = {} -- table referenced by recovered code (contents from the VM dump)
local F = nil -- referenced by recovered expressions; value not concretized
local N = nil -- referenced by recovered expressions; value not concretized

-- ======== VM closure #0 (8399 instruction(s)) ========
do
local b = (N + 0)
local j = 0
local Q = (j >= b)
local O = (j <= b)
b = (j <= b)
__tx1[5] = 0
Q = __tx1(_ua)
O = buffer.fromstring(_ua)
b = (Q + O * 4294967296)
-- loop: 399 repeated pass(es), re-rolled
for _i = 0, 398 do
-- set __tx1[<key>] = <symbolic> -- unresolved
buffer.writeu32(_ua)
b = (N + 0)
j = (5 + (_i * 5))
Q = (j >= b)
O = (j <= b)
b = (j <= b)
__tx1[5] = (5 + (_i * 5))
Q = ((F - N) / 256)(_ua)
O = (F % 256)(_ua)
b = (Q + O * 4294967296)
end
-- set __tx1[<key>] = <symbolic> -- unresolved
end

-- ======== VM closure #1 (0 instruction(s)) ========
-- (no statements recovered from this closure)

-- ======== VM closure #2 (17 instruction(s)) ========
do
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
table.move(_ua)
S[0] = 1024
A[0] = 1024
U[0] = 1024
table.move(_ua)
-- builtin:buffer.create[<?>] = binop:o + (c - c % 1) -- symbolic index write
end

-- ======== VM closure #3 (0 instruction(s)) ========
-- (no statements recovered from this closure)

