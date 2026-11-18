-- Devirtualized by Luraph-Deob (readable pass)
-- virtual instructions walked: 4053 | concrete statements: 7685 | unresolved regions: 1009
-- dropped as symbolic noise: closures #1(3998/2)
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
-- ? jI = (E[U])
-- ? set index e[U] (symbolic)
-- [pattern: 1 instrs 2..2] x2 repeats:
-- [instr 2]
-- ? set index e[U] (symbolic)
-- ? jI = (E[U])

-- ==================================================================
-- VM closure #2 -- 0 virtual instruction(s) walked
-- ==================================================================
--   (no statements recovered from this closure)

-- ==================================================================
-- VM closure #3 -- 0 virtual instruction(s) walked
-- ==================================================================
--   (no statements recovered from this closure)

-- ==================================================================
-- VM closure #4 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? o[4][o[6]](...)

-- ==================================================================
-- VM closure #5 -- 0 virtual instruction(s) walked
-- ==================================================================
--   (no statements recovered from this closure)

-- ==================================================================
-- VM closure #6 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? __t10[<?>] = 1
-- ? __t10[<?>] = 229639740
-- ? __t10[<?>] = 244116395

-- ==================================================================
-- VM closure #7 -- 0 virtual instruction(s) walked
-- ==================================================================
--   (no statements recovered from this closure)

-- ==================================================================
-- VM closure #8 -- 2 virtual instruction(s) walked
-- ==================================================================
-- [pattern: 1 instrs 2..2] x2 repeats:
-- [instr 2]
-- ? set index null (symbolic)

-- ==================================================================
-- VM closure #9 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? __t10[<?>] = true
-- ? __t10[<?>] = 1
-- ? __t10[<?>] = 189005960
-- ? __t10[<?>] = 29027767

-- ==================================================================
-- VM closure #10 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? __t10[<?>] = true
-- ? o = (w[4][w[6]][nil])
-- ? set index null (symbolic)
-- ? h[4][h[6]](...)

-- ==================================================================
-- VM closure #11 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? b = (T[L])
-- ? set index 4 (symbolic)
local L = 5
-- ? b = (T[L])
-- ? set index 5 (symbolic)
L = 6
-- ? b = (T[L])
-- ? set index 6 (symbolic)
L = 7
-- ? b = (T[L])
-- ? set index 7 (symbolic)
L = 8
-- ? b = (T[L])
-- ? set index 8 (symbolic)
L = 9
-- ? b = (T[L])
-- ? set index 9 (symbolic)
L = 10
-- ? b = (T[L])
-- ? set index 10 (symbolic)
L = 11
-- ? b = (T[L])
-- ? set index 11 (symbolic)
L = 12
-- ? b = (T[L])
-- ? set index 12 (symbolic)
L = 13
-- ? b = (T[L])
-- ? set index 13 (symbolic)
L = 14
-- ? b = (T[L])
-- ? set index 14 (symbolic)
L = 15
-- ? b = (T[L])
-- ? set index 15 (symbolic)
L = 16
-- ? b = (T[L])
-- ? set index 16 (symbolic)
L = 17
-- ? b = (T[L])
-- ? set index 17 (symbolic)
L = 18
-- ? b = (T[L])
-- ? set index 18 (symbolic)
L = 19
-- ? b = (T[L])
-- ? set index 19 (symbolic)
L = 20
-- ? b = (T[L])
-- ? set index 20 (symbolic)
L = 21
-- ? b = (T[L])
-- ? set index 21 (symbolic)
L = 22
-- ? b = (T[L])
-- ? set index 22 (symbolic)
L = 23
-- ? b = (T[L])
-- ? set index 23 (symbolic)
L = 24
-- ? b = (T[L])
-- ? set index 24 (symbolic)
L = 25
-- ? b = (T[L])
-- ? set index 25 (symbolic)
L = 26
-- ? b = (T[L])
-- ? set index 26 (symbolic)
L = 27
-- ? b = (T[L])
-- ? set index 27 (symbolic)
L = 28
-- ? b = (T[L])
-- ? set index 28 (symbolic)
L = 29
-- ? b = (T[L])
-- ? set index 29 (symbolic)
L = 30
-- ? b = (T[L])
-- ? set index 30 (symbolic)
L = 31
-- ? b = (T[L])
-- ? set index 31 (symbolic)
L = 32
-- ? b = (T[L])
-- ? set index 32 (symbolic)
L = 33
-- ? b = (T[L])
-- ? set index 33 (symbolic)
L = 34
-- ? b = (T[L])
-- ? set index 34 (symbolic)
L = 35
-- ? b = (T[L])
-- ? set index 35 (symbolic)
L = 36
-- ? b = (T[L])
-- ? set index 36 (symbolic)
L = 37
-- ? b = (T[L])
-- ? set index 37 (symbolic)
L = 38
-- ? b = (T[L])
-- ? set index 38 (symbolic)
L = 39
-- ? b = (T[L])
-- ? set index 39 (symbolic)
L = 40
-- ? b = (T[L])
-- ? set index 40 (symbolic)
L = 41
-- ? b = (T[L])
-- ? set index 41 (symbolic)
L = 42
-- ? b = (T[L])
-- ? set index 42 (symbolic)
L = 43
-- ? b = (T[L])
-- ? set index 43 (symbolic)
L = 44
-- ? b = (T[L])
-- ? set index 44 (symbolic)
L = 45
-- ? b = (T[L])
-- ? set index 45 (symbolic)
L = 46
-- ? b = (T[L])
-- ? set index 46 (symbolic)
L = 47
-- ? b = (T[L])
-- ? set index 47 (symbolic)
L = 48
-- ? b = (T[L])
-- ? set index 48 (symbolic)
L = 49
-- ? b = (T[L])
-- ? set index 49 (symbolic)
L = 50
-- ? b = (T[L])
-- ? set index 50 (symbolic)
L = 51
-- ? b = (T[L])
-- ? set index 51 (symbolic)
L = 52
-- ? b = (T[L])
-- ? set index 52 (symbolic)
L = 53
-- ? b = (T[L])
-- ? set index 53 (symbolic)
L = 54
-- ? b = (T[L])
-- ? set index 54 (symbolic)
L = 55
-- ? b = (T[L])
-- ? set index 55 (symbolic)
L = 56
-- ? b = (T[L])
-- ? set index 56 (symbolic)
L = 57
-- ? b = (T[L])
-- ? set index 57 (symbolic)
L = 58
-- ? b = (T[L])
-- ? set index 58 (symbolic)
L = 59
-- ? b = (T[L])
-- ? set index 59 (symbolic)
L = 60
-- ? b = (T[L])
-- ? set index 60 (symbolic)
L = 61
-- ? b = (T[L])
-- ? set index 61 (symbolic)
L = 62
-- ? b = (T[L])
-- ? set index 62 (symbolic)
L = 63
-- ? b = (T[L])
-- ? set index 63 (symbolic)
L = 64
-- ? b = (T[L])
-- ? set index 64 (symbolic)
L = 65
-- ? b = (T[L])
-- ? set index 65 (symbolic)
L = 66
-- ? b = (T[L])
-- ? set index 66 (symbolic)
L = 67
-- ? b = (T[L])
-- ? set index 67 (symbolic)
L = 68
-- ? d[o[L]](...)
L = 69
-- ? d[o[L]](...)
L = 70
-- ? d[o[L]](...)
L = 71
-- ? d[o[L]](...)
L = 72
-- ? d[o[L]](...)
L = 73
-- ? d[o[L]](...)
L = 74
-- ? d[o[L]](...)
L = 75
-- ? d[o[L]](...)
L = 76
-- ? d[o[L]](...)
L = 77
-- ? d[o[L]](...)
L = 78
-- ? d[o[L]](...)
L = 79
-- ? d[o[L]](...)
L = 80
-- ? d[o[L]](...)
L = 81
-- ? d[o[L]](...)
L = 82
-- ? d[o[L]](...)
L = 83
-- ? d[o[L]](...)
L = 84
-- ? d[o[L]](...)
L = 85
-- ? d[o[L]](...)
L = 86
-- ? d[o[L]](...)
L = 87
-- ? d[o[L]](...)
L = 88
-- ? d[o[L]](...)
L = 89
-- ? d[o[L]](...)
L = 90
-- ? d[o[L]](...)
L = 91
-- ? d[o[L]](...)
L = 92
-- ? d[o[L]](...)
L = 93
-- ? d[o[L]](...)
L = 94
-- ? d[o[L]](...)
L = 95
-- ? d[o[L]](...)
L = 96
-- ? d[o[L]](...)
L = 97
-- ? d[o[L]](...)
L = 98
-- ? d[o[L]](...)
L = 99
-- ? d[o[L]](...)
L = 100
-- ? d[o[L]](...)
L = 101
-- ? d[o[L]](...)
L = 102
-- ? d[o[L]](...)
L = 103
-- ? d[o[L]](...)
L = 104
-- ? d[o[L]](...)
L = 105
-- ? d[o[L]](...)
L = 106
-- ? d[o[L]](...)
L = 107
-- ? d[o[L]](...)
L = 108
-- ? d[o[L]](...)
L = 109
-- ? d[o[L]](...)
L = 110
-- ? d[o[L]](...)
L = 111
-- ? d[o[L]](...)
L = 112
-- ? d[o[L]](...)
L = 113
-- ? d[o[L]](...)
L = 114
-- ? d[o[L]](...)
L = 115
-- ? d[o[L]](...)
L = 116
-- ? d[o[L]](...)
L = 117
-- ? d[o[L]](...)
L = 118
-- ? d[o[L]](...)
L = 119
-- ? d[o[L]](...)
L = 120
-- ? d[o[L]](...)
L = 121
-- ? d[o[L]](...)
L = 122
-- ? d[o[L]](...)
L = 123
-- ? d[o[L]](...)
L = 124
-- ? d[o[L]](...)
L = 125
-- ? d[o[L]](...)
L = 126
-- ? d[o[L]](...)
L = 127
-- ? d[o[L]](...)
L = 128
-- ? d[o[L]](...)
L = 129
-- ? d[o[L]](...)
L = 130
-- ? d[o[L]](...)
L = 131
-- ? d[o[L]](...)
L = 132
-- ? b = (T[L])
-- ? set index 132 (symbolic)
L = 133

-- ==================================================================
-- VM closure #12 -- 2000 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
local v = true
-- ? w = (j[114](L) - v)
local E = nil
local F = nil
local C = nil
-- ? E = (null)
-- ? F = (buffer.create)
-- ? C = (w - w % 4)
-- ? Z = (C - 1)
-- [pattern: 5 instrs 2..6] x399 repeats:
-- [instr 2]
v = -4
F = 4
-- ? C = (Z + 0)
local D = 0
-- ? v = (D >= C)
-- ? F = (D <= C)
-- ? C = (D <= C)
__tx1[5] = 0
-- [instr 3]
-- ? F = (bit32.band)
-- ? C = (bit32.band)
-- ? set index bit32.band (symbolic)
-- ? set index bit32.band (symbolic)
-- [instr 4]
-- ? v = (bit32.band)
-- ? F = (bit32.band)
-- ? set index bit32.band (symbolic)
-- ? set index bit32.band (symbolic)
C = nil
-- ? C = (bit32.band)
-- [instr 5]
-- ? w = (bit32.band)
-- ? set index M (symbolic)
-- ? set index bit32.band (symbolic)
E = nil
-- ? E = (bit32.band)
-- [instr 6]
-- ? v = (bit32.band)
-- ? set index M (symbolic)
-- ? set index bit32.band (symbolic)
-- ? F = (bit32.bor)
-- ? buffer.writeu32(<args?>)
--   varying across repeats: value: -4,0,4,8,...,1588 (step 4, 399 values) | value: 0,4,8,12,...,1592 (step 4, 399 values) | value: 0,4,8,12,...,1592 (step 4, 399 values)

-- ==================================================================
-- VM closure #13 -- 0 virtual instruction(s) walked
-- ==================================================================
--   (no statements recovered from this closure)

-- ==================================================================
-- VM closure #14 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? __t10[<?>] = true
-- ? __t10[<?>] = 1
-- ? __t10[<?>] = 165253274
-- ? __t10[<?>] = 240050647

-- ==================================================================
-- VM closure #15 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
local U = nil
local f = nil
local O = nil
local T = nil
local n = nil
-- ? W = (2)
-- ? v = (o[1][w])
-- ? F = (h[-2][Y])
-- ? C = (-1)
local e = 0
-- ? f = (h[6])
-- ? O = (buffer.readu8)
-- ? T = (1 + U)
local W = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? e = (5)
-- ? f = (3)
-- ? O = (2)
-- ? T = (e + f)
-- ? n = (f <= 0)
-- ? f = (T >= O)
-- ? e = (T <= O)
-- ? O = (T >= O)
-- ? set index 5 (symbolic)
v = nil
C = nil
-- ? set index 139 (symbolic)

-- ==================================================================
-- VM closure #16 -- 2 virtual instruction(s) walked
-- ==================================================================
-- [pattern: 1 instrs 2..2] x2 repeats:
-- [instr 2]
-- ? set index 5 (symbolic)

-- ==================================================================
-- VM closure #17 -- 3 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? __t10[<?>] = 77717056
-- ? __t10[<?>] = 15429905
-- ? __t10[<?>] = 124776050
-- [pattern: 1 instrs 2..2] x2 repeats:
-- [instr 2]
-- ? __t10[<?>] = 255612842
-- ? __t10[<?>] = 146720231
-- ? __t10[<?>] = 144448483
-- ? __t10[<?>] = 174037295

-- unresolved shapes (top):
--   x2399  set index bit#.band (symbolic)
--   x800  F = (bit#.band)
--   x800  C = (bit#.band)
--   x799  v = (bit#.band)
--   x799  set index M (symbolic)
--   x400  C = (Z + #)
--   x400  v = (D >= C)
--   x400  F = (D <= C)
