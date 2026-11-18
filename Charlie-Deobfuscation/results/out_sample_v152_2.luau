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
-- ? R[e[U]] = upval:p (symbolic index)
-- [pattern: 1 instrs 2..2] x2 repeats:
-- [instr 2]
-- ? R[e[U]] = upval:p (symbolic index)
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
-- ? upval:M[null] = Y + (U + O + f) + T (symbolic index)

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
-- ? null[null] = 246960459 (symbolic index)
-- ? h[4][h[6]](...)

-- ==================================================================
-- VM closure #11 -- 1 virtual instruction(s) walked
-- ==================================================================
-- [instr 1]
-- ? b = (T[L])
-- ? upval:T[4] = 5 (symbolic index)
local L = 5
-- ? b = (T[L])
-- ? upval:T[5] = 5 (symbolic index)
L = 6
-- ? b = (T[L])
-- ? upval:T[6] = 5 (symbolic index)
L = 7
-- ? b = (T[L])
-- ? upval:T[7] = 5 (symbolic index)
L = 8
-- ? b = (T[L])
-- ? upval:T[8] = 5 (symbolic index)
L = 9
-- ? b = (T[L])
-- ? upval:T[9] = 5 (symbolic index)
L = 10
-- ? b = (T[L])
-- ? upval:T[10] = 5 (symbolic index)
L = 11
-- ? b = (T[L])
-- ? upval:T[11] = 5 (symbolic index)
L = 12
-- ? b = (T[L])
-- ? upval:T[12] = 5 (symbolic index)
L = 13
-- ? b = (T[L])
-- ? upval:T[13] = 5 (symbolic index)
L = 14
-- ? b = (T[L])
-- ? upval:T[14] = 5 (symbolic index)
L = 15
-- ? b = (T[L])
-- ? upval:T[15] = 5 (symbolic index)
L = 16
-- ? b = (T[L])
-- ? upval:T[16] = 5 (symbolic index)
L = 17
-- ? b = (T[L])
-- ? upval:T[17] = 5 (symbolic index)
L = 18
-- ? b = (T[L])
-- ? upval:T[18] = 5 (symbolic index)
L = 19
-- ? b = (T[L])
-- ? upval:T[19] = 5 (symbolic index)
L = 20
-- ? b = (T[L])
-- ? upval:T[20] = 5 (symbolic index)
L = 21
-- ? b = (T[L])
-- ? upval:T[21] = 5 (symbolic index)
L = 22
-- ? b = (T[L])
-- ? upval:T[22] = 5 (symbolic index)
L = 23
-- ? b = (T[L])
-- ? upval:T[23] = 5 (symbolic index)
L = 24
-- ? b = (T[L])
-- ? upval:T[24] = 5 (symbolic index)
L = 25
-- ? b = (T[L])
-- ? upval:T[25] = 5 (symbolic index)
L = 26
-- ? b = (T[L])
-- ? upval:T[26] = 5 (symbolic index)
L = 27
-- ? b = (T[L])
-- ? upval:T[27] = 5 (symbolic index)
L = 28
-- ? b = (T[L])
-- ? upval:T[28] = 5 (symbolic index)
L = 29
-- ? b = (T[L])
-- ? upval:T[29] = 5 (symbolic index)
L = 30
-- ? b = (T[L])
-- ? upval:T[30] = 5 (symbolic index)
L = 31
-- ? b = (T[L])
-- ? upval:T[31] = 5 (symbolic index)
L = 32
-- ? b = (T[L])
-- ? upval:T[32] = 5 (symbolic index)
L = 33
-- ? b = (T[L])
-- ? upval:T[33] = 5 (symbolic index)
L = 34
-- ? b = (T[L])
-- ? upval:T[34] = 5 (symbolic index)
L = 35
-- ? b = (T[L])
-- ? upval:T[35] = 5 (symbolic index)
L = 36
-- ? b = (T[L])
-- ? upval:T[36] = 5 (symbolic index)
L = 37
-- ? b = (T[L])
-- ? upval:T[37] = 5 (symbolic index)
L = 38
-- ? b = (T[L])
-- ? upval:T[38] = 5 (symbolic index)
L = 39
-- ? b = (T[L])
-- ? upval:T[39] = 5 (symbolic index)
L = 40
-- ? b = (T[L])
-- ? upval:T[40] = 5 (symbolic index)
L = 41
-- ? b = (T[L])
-- ? upval:T[41] = 5 (symbolic index)
L = 42
-- ? b = (T[L])
-- ? upval:T[42] = 5 (symbolic index)
L = 43
-- ? b = (T[L])
-- ? upval:T[43] = 5 (symbolic index)
L = 44
-- ? b = (T[L])
-- ? upval:T[44] = 5 (symbolic index)
L = 45
-- ? b = (T[L])
-- ? upval:T[45] = 5 (symbolic index)
L = 46
-- ? b = (T[L])
-- ? upval:T[46] = 5 (symbolic index)
L = 47
-- ? b = (T[L])
-- ? upval:T[47] = 5 (symbolic index)
L = 48
-- ? b = (T[L])
-- ? upval:T[48] = 5 (symbolic index)
L = 49
-- ? b = (T[L])
-- ? upval:T[49] = 5 (symbolic index)
L = 50
-- ? b = (T[L])
-- ? upval:T[50] = 5 (symbolic index)
L = 51
-- ? b = (T[L])
-- ? upval:T[51] = 5 (symbolic index)
L = 52
-- ? b = (T[L])
-- ? upval:T[52] = 5 (symbolic index)
L = 53
-- ? b = (T[L])
-- ? upval:T[53] = 5 (symbolic index)
L = 54
-- ? b = (T[L])
-- ? upval:T[54] = 5 (symbolic index)
L = 55
-- ? b = (T[L])
-- ? upval:T[55] = 5 (symbolic index)
L = 56
-- ? b = (T[L])
-- ? upval:T[56] = 5 (symbolic index)
L = 57
-- ? b = (T[L])
-- ? upval:T[57] = 5 (symbolic index)
L = 58
-- ? b = (T[L])
-- ? upval:T[58] = 5 (symbolic index)
L = 59
-- ? b = (T[L])
-- ? upval:T[59] = 5 (symbolic index)
L = 60
-- ? b = (T[L])
-- ? upval:T[60] = 5 (symbolic index)
L = 61
-- ? b = (T[L])
-- ? upval:T[61] = 5 (symbolic index)
L = 62
-- ? b = (T[L])
-- ? upval:T[62] = 5 (symbolic index)
L = 63
-- ? b = (T[L])
-- ? upval:T[63] = 5 (symbolic index)
L = 64
-- ? b = (T[L])
-- ? upval:T[64] = 5 (symbolic index)
L = 65
-- ? b = (T[L])
-- ? upval:T[65] = 5 (symbolic index)
L = 66
-- ? b = (T[L])
-- ? upval:T[66] = 5 (symbolic index)
L = 67
-- ? b = (T[L])
-- ? upval:T[67] = 5 (symbolic index)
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
-- ? upval:T[132] = 5 (symbolic index)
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
-- ? upval:s[bit32.band] = s[C] (symbolic index)
-- ? upval:s[bit32.band] = s[F] (symbolic index)
-- [instr 4]
-- ? v = (bit32.band)
-- ? F = (bit32.band)
-- ? upval:s[bit32.band] = s[F] (symbolic index)
-- ? upval:s[bit32.band] = s[v] (symbolic index)
C = nil
-- ? C = (bit32.band)
-- [instr 5]
-- ? w = (bit32.band)
-- ? upval:s[upval:M] = s[w] (symbolic index)
-- ? upval:s[bit32.band] = s[M] (symbolic index)
E = nil
-- ? E = (bit32.band)
-- [instr 6]
-- ? v = (bit32.band)
-- ? upval:s[upval:M] = s[v] (symbolic index)
-- ? upval:s[bit32.band] = s[M] (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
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
-- ? null[5] = e + f (symbolic index)
v = nil
C = nil
-- ? true[139] = null (symbolic index)

-- ==================================================================
-- VM closure #16 -- 2 virtual instruction(s) walked
-- ==================================================================
-- [pattern: 1 instrs 2..2] x2 repeats:
-- [instr 2]
-- ? null[5] = e + f (symbolic index)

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
--   x800  F = (bit#.band)
--   x800  C = (bit#.band)
--   x799  v = (bit#.band)
--   x400  C = (Z + #)
--   x400  v = (D >= C)
--   x400  F = (D <= C)
--   x400  C = (D <= C)
--   x400  w = (bit#.band)
