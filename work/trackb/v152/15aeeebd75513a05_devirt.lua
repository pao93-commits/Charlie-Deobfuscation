-- devirtualized executed prefix of 15aeeebd75513a05 (v15.2 family B program VM)
-- 138 executed steps over 116 unique pcs; modes (in order of first entry): tf=1, tf=2
-- honest stop: r58 = task.cancel -- task is nil in the CLI sandbox (anti-tamper boundary; LESSONS 24)
-- ground truth: per-step probes (pc/op/TF + register snapshots) + post-stop operand dump; jump targets resolved from the trace itself

-- DECODED PROGRAM STRING CONSTANTS (82 unique, h-column of the operand arrays):
--   pc 1     "nil"
--   pc 1     "Magnitude"
--   pc 2     "byte"
--   pc 2     "Size"
--   pc 3     "NextInteger"
--   pc 3     "Destroy"
--   pc 5     "<function>"
--   pc 5     "<table#3>"
--   pc 6     "WaitForChild"
--   pc 7     "The metatable is locked"
--   pc 8     "char"
--   pc 8     "spawn"
--   pc 9     "Folder"
--   pc 9     "suspended"
--   pc 9     "status"
--   pc 9     "<table#4>"
--   pc 10    ":[^%a%A]*?"
--   pc 11    "<table#5>"
--   pc 13    "[C]"
--   pc 14    "<table#14>"
--   pc 15    "<table#15>"
--   pc 16    "Unit"
--   pc 16    "function"
--   pc 17    "<table#16>"
--   pc 20    "<table#17>"
--   pc 21    "IsServer"
--   pc 21    "GetTangentOnCurve"
--   pc 22    "<table#18>"
--   pc 33    "<table#10>"
--   pc 34    "<table#11>"
--   pc 36    "identifyexecutor"
--   pc 37    "Value"
--   pc 37    "IsA"
--   pc 38    "<table#12>"
--   pc 39    "userdata"
--   pc 41    "IsClient"
--   pc 42    "Position"
--   pc 43    "<table#13>"
--   pc 1104  "GetPositionOnCurve"
--   pc 1105  "\n\t\t\t\t .@%?"
--   pc 1105  "Frame"
--   pc 1124  "task"
--   pc 1325  "cancel"
--   pc 2308  "<table#31>"
--   pc 2308  "nparams"
--   pc 2309  "Inverse"
--   pc 10280 "game"
--   pc 10282 "FromAxis"
--   pc 10283 "defer"
--   pc 10285 "<table#26>"
--   pc 10286 ">f"
--   pc 10286 "slnaf"
--   pc 10286 "Path2D"
--   pc 10287 "<table#27>"
--   pc 10288 "<table#28>"
--   pc 10289 "utf8"
--   pc 10290 "<table#29>"
--   pc 10292 "delay"
--   pc 10292 "<table#30>"
--   pc 10308 "<table#6>"
--   pc 10309 "Scale"
--   pc 10309 "create"
--   pc 10310 "typeof"
--   pc 10310 "fromEulerAnglesXYZ"
--   pc 10313 "<table#7>"
--   pc 10314 "<table#8>"
--   pc 10316 "<table#9>"
--   pc 10317 "Shuffle"
--   pc 10319 "<table#19>"
--   pc 10321 "FromValue"
--   pc 10321 "NextUnitVector"
--   pc 10322 "<table#20>"
--   pc 10324 "Clone"
--   pc 10324 ">I4"
--   pc 10325 "<table#21>"
--   pc 10326 "<table#22>"
--   pc 10327 "IsLoaded"
--   pc 10328 "<table#23>"
--   pc 10329 "<table#24>"
--   pc 10330 "<table#25>"
--   pc 10331 "number"
--   pc 10332 "GetPositionOnCurveArcLength"

[pc=1 op=126 L1] r26 = pack(program arguments from 1 on)
    -- packed: "<table#1>"
    -- pool consts: k="nil"
    -- regs: 26: nil -> "<table#1>"
[pc=2 op=46 L1] r120, r121 = r17, r94
    -- values: r120 = nil ; r121 = nil
    -- pool consts: E="byte"
[pc=3 op=21 L1] r122 = r100   -- value: nil
    -- pool consts: k="NextInteger", b="nil", E="Z"
[pc=4 op=114 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: b="nil"
[pc=4 op=21 L1] r115 = r7   -- value: nil
    -- pool consts: b="nil"
[pc=5 op=13 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: b="<function>"
[pc=6 op=21 L1] r123 = r36   -- value: nil
    -- pool consts: k="nil", b="nil", E="WaitForChild"
[pc=7 op=46 L1] r125, r126 = r44, r92
    -- values: r125 = nil ; r126 = nil
    -- pool consts: k="The metatable is locked", E="b"
[pc=8 op=46 L1] r127, r128 = r17, r16
    -- values: r127 = nil ; r128 = nil
    -- pool consts: k="char", b="spawn", E="byte"
[pc=9 op=106 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: k="Folder", b="suspended", E="status"
[pc=10 op=114 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: b="nil", E=":[^%a%A]*?"
[pc=10 op=21 L1] r129 = r93   -- value: nil
    -- pool consts: b="nil", E=":[^%a%A]*?"
[pc=11 op=13 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: b="nil"
[pc=12 op=122 L1] r124 = 10305   -- imm
    -- pool consts: k="nil", E="nil"
    -- regs: 124: nil -> 10305
[pc=13 op=9 L1] pc = r67 (= nil) + 1   -- computed jump -> 68
    -- pool consts: k="nil", b="nil", E="[C]"
[pc=68 op=51 L1] pc = r124 (= 10305) + 1   -- computed jump -> 10306
    -- pool consts: k="nil", b="nil"
[pc=10306 op=21 L1] r111 = r21   -- value: nil
    -- pool consts: k="Destroy", b="nil"
[pc=10307 op=21 L1] r130 = r27   -- value: nil
    -- pool consts: k="suspended", b="nil", E="status"
[pc=10308 op=106 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: k="Folder", b="suspended", E="status"
[pc=10309 op=114 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: k="Scale", b="nil", E="create"
[pc=10309 op=21 L1] r117 = r83   -- value: nil
    -- pool consts: k="Scale", b="nil", E="create"
[pc=10310 op=21 L1] r131 = r34   -- value: nil
    -- pool consts: k="typeof", b="nil", E="fromEulerAnglesXYZ"
[pc=10311 op=21 L1] r96 = r9   -- value: nil
    -- pool consts: b="nil", E="t"
[pc=10312 op=46 L1] r132, r133 = r98, r28
    -- values: r132 = nil ; r133 = nil
    -- pool consts: b="nil"
[pc=10313 op=13 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: b="nil"
[pc=10314 op=21 L1] r101 = r95   -- value: nil
    -- pool consts: k="<table#8>", b="nil"
[pc=10315 op=114 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: b="nil", E="e"
[pc=10315 op=21 L1] r134 = r1   -- value: nil
    -- pool consts: b="nil", E="e"
[pc=10316 op=106 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: k="Folder", b="suspended", E="status"
[pc=10317 op=122 L1] r124 = 32   -- imm
    -- pool consts: k="Shuffle", E="nil"
    -- regs: 124: 10305 -> 32
[pc=10318 op=9 L1] pc = r67 (= nil) + 1   -- computed jump -> 68
    -- pool consts: k="nil", b="nil", E="[C]"
[pc=68 op=51 L1] pc = r124 (= 32) + 1   -- computed jump -> 33
    -- pool consts: k="nil", b="nil"
[pc=33 op=106 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: k="Folder", b="suspended", E="status"
[pc=34 op=13 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: b="nil"
[pc=35 op=21 L1] r92 = r108   -- value: nil
    -- pool consts: k="f", b="nil", E="The metatable is locked"
[pc=36 op=21 L1] r135 = r113   -- value: nil
    -- pool consts: b="nil", E="identifyexecutor"
[pc=37 op=114 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: k="Value", b="nil", E="IsA"
[pc=37 op=21 L1] r8 = r10   -- value: nil
    -- pool consts: k="Value", b="nil", E="IsA"
[pc=38 op=13 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: b="nil"
[pc=39 op=21 L1] r90 = r46   -- value: nil
    -- pool consts: k="Size", b="nil", E="userdata"
[pc=40 op=46 L1] r106, r107 = r50, r45
    -- values: r106 = nil ; r107 = nil
[pc=41 op=46 L1] r108, r109 = r70, r78
    -- values: r108 = nil ; r109 = nil
    -- pool consts: k="IsClient", b="f"
[pc=42 op=21 L1] r25 = r6   -- value: nil
    -- pool consts: b="nil", E="Position"
[pc=43 op=13 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: b="nil"
[pc=44 op=114 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: b="nil"
[pc=44 op=21 L1] r113 = r43   -- value: nil
    -- pool consts: b="nil"
[pc=45 op=122 L1] r124 = 13   -- imm
    -- pool consts: E="nil"
    -- regs: 124: 32 -> 13
[pc=46 op=9 L1] pc = r67 (= nil) + 1   -- computed jump -> 68
    -- pool consts: k="nil", b="nil", E="[C]"
[pc=68 op=51 L1] pc = r124 (= 13) + 1   -- computed jump -> 14
    -- pool consts: k="nil", b="nil"
[pc=14 op=13 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: b="nil"
[pc=15 op=106 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: k="Folder", b="suspended", E="status"
[pc=16 op=21 L1] r19 = r64   -- value: nil
    -- pool consts: k="Unit", b="nil", E="function"
[pc=17 op=13 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: b="nil"
[pc=18 op=114 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: k="nil", b="nil", E="<function>"
[pc=18 op=21 L1] r136 = r53   -- value: nil
    -- pool consts: k="nil", b="nil", E="<function>"
[pc=19 op=21 L1] r18 = r45   -- value: nil
    -- pool consts: b="nil"
[pc=20 op=106 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: k="Folder", b="suspended", E="status"
[pc=21 op=114 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: k="IsServer", E="GetTangentOnCurve"
[pc=21 op=46 L1] r137, r138 = r5, r55
    -- values: r137 = nil ; r138 = nil
    -- pool consts: k="IsServer", E="GetTangentOnCurve"
[pc=22 op=46 L1] r139, r140 = r110, r39
    -- values: r139 = nil ; r140 = nil
    -- pool consts: E="<table#18>"
[pc=23 op=122 L1] r124 = 10318   -- imm
    -- pool consts: k="nil", E="nil"
    -- regs: 124: 13 -> 10318
[pc=24 op=9 L1] pc = r67 (= nil) + 1   -- computed jump -> 68
    -- pool consts: k="nil", b="nil", E="[C]"
[pc=68 op=51 L1] pc = r124 (= 10318) + 1   -- computed jump -> 10319
    -- pool consts: k="nil", b="nil"
[pc=10319 op=106 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: k="Folder", b="suspended", E="status"
[pc=10320 op=21 L1] r141 = r22   -- value: nil
    -- pool consts: b="nil"
[pc=10321 op=21 L1] r112 = r47   -- value: nil
    -- pool consts: k="FromValue", b="nil", E="NextUnitVector"
[pc=10322 op=106 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: k="Folder", b="suspended", E="status"
[pc=10323 op=114 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: k="nil", b="nil"
[pc=10323 op=46 L1] r142, r143 = r84, r53
    -- values: r142 = nil ; r143 = nil
    -- pool consts: k="nil", b="nil"
[pc=10324 op=114 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: k="Clone", E=">I4"
[pc=10324 op=46 L1] r94, r95 = r77, r88
    -- values: r94 = nil ; r95 = nil
    -- pool consts: k="Clone", E=">I4"
[pc=10325 op=13 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: b="nil"
[pc=10326 op=13 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: b="nil"
[pc=10327 op=46 L1] r145, r146 = r80, r114
    -- values: r145 = nil ; r146 = nil
    -- pool consts: b="IsLoaded"
[pc=10328 op=106 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: k="Folder", b="suspended", E="status"
[pc=10329 op=13 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: b="nil"
[pc=10330 op=106 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: k="Folder", b="suspended", E="status"
[pc=10331 op=46 L1] r147, r148 = r53, r35
    -- values: r147 = nil ; r148 = nil
    -- pool consts: k="number", b="<function>", E="nil"
[pc=10332 op=57 L1] r97 = pack(r97 .. r97)  -- n=1
    -- packed: "<table#2>"
    -- regs: 97: nil -> "<table#2>"
[pc=10333 op=122 L1] r124 = 10278   -- imm
    -- pool consts: k="nil", E="nil"
    -- regs: 124: 10318 -> 10278
[pc=10334 op=9 L1] pc = r67 (= nil) + 1   -- computed jump -> 68
    -- pool consts: k="nil", b="nil", E="[C]"
[pc=68 op=51 L1] pc = r124 (= 10278) + 1   -- computed jump -> 10279
    -- pool consts: k="nil", b="nil"
[pc=10279 op=122 L1] r10 = 22   -- imm
    -- pool consts: b="Value", E="nil"
    -- regs: 10: nil -> 22
[pc=10280 op=21 L1] r57 = r74   -- value: nil
    -- pool consts: k="game", b="nil", E="GetPositionOnCurveArcLength"
[pc=10281 op=46 L1] r1, r2 = r44, r36
    -- values: r1 = nil ; r2 = nil
    -- pool consts: k="nil", E="b"
[pc=10282 op=46 L1] r4, r5 = r76, r85
    -- values: r4 = nil ; r5 = nil
    -- pool consts: k="Y", E="FromAxis"
[pc=10283 op=46 L1] r6, r7 = r56, r23
    -- values: r6 = nil ; r7 = nil
    -- pool consts: k="nil", E="defer"
[pc=10284 op=46 L1] r13, r14 = r67, r23
    -- values: r13 = nil ; r14 = nil
    -- pool consts: k="nil", E="[C]"
[pc=10285 op=106 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: k="Folder", b="suspended", E="status"
[pc=10286 op=46 L1] r15, r16 = r62, r49
    -- values: r15 = nil ; r16 = nil
    -- pool consts: k=">f", b="slnaf", E="Path2D"
[pc=10287 op=13 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: b="nil"
[pc=10288 op=106 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: k="Folder", b="suspended", E="status"
[pc=10289 op=114 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: k="utf8", E="FromAxis"
[pc=10289 op=46 L1] r20, r21 = r76, r48
    -- values: r20 = nil ; r21 = nil
    -- pool consts: k="utf8", E="FromAxis"
[pc=10290 op=13 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: b="nil"
[pc=10291 op=46 L1] r22, r23 = r27, r37
    -- values: r22 = nil ; r23 = nil
    -- pool consts: E="suspended"
[pc=10292 op=114 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: k="delay", b="<table#30>", E="nil"
[pc=10292 op=104 L1] TF = 54 ; pc = 24 + 1   -- MODE SWITCH -> loop 54
    -- pool consts: k="delay", b="<table#30>", E="nil"
    -- regs: 124: 10278 -> 3024
[pc=2047 op=81 L2] if r10 (= 22) <= 35 then continue else pc = 2426 + 1   -- fell through
    -- pool consts: k="Value", b="nil", E="number"
[pc=2048 op=99 L2] pc = r2957 (= nil) + 1   -- computed jump -> 2958
    -- pool consts: k="nil", b="nil", E="nil"
[pc=2958 op=25 L2] r124 = r499   -- value: 499
    -- pool consts: k="nil", b="#"
    -- regs: 124: 3024 -> 499
[pc=2959 op=99 L2] pc = r10292 (= nil) + 1   -- computed jump -> 10293
    -- pool consts: k="nil", b="nil", E="nil"
[pc=10293 op=19 L2] pc = r124 (= 499) + 1   -- computed jump -> 500
    -- pool consts: b="nil", E="nil"
[pc=500 op=81 L2] if r10 (= 22) <= 17 then continue else pc = 2307 + 1   -- jumped to 2308
    -- pool consts: k="Value", b="nil", E="byte"
[pc=2308 op=18 L2] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: k="<table#31>", b="nil", E="nparams"
[pc=2309 op=18 L2] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: k="nil", b="nil", E="Inverse"
[pc=2310 op=81 L2] if r10 (= 22) <= 26 then continue else pc = 679 + 1   -- fell through
    -- pool consts: k="Value", b="nil"
[pc=2311 op=99 L2] pc = r2003 (= nil) + 1   -- computed jump -> 2004
    -- pool consts: k="nil", b="nil", E="nil"
[pc=2004 op=25 L2] r124 = r1350   -- value: 1350
    -- pool consts: k="nil", b="nil"
    -- regs: 124: 499 -> 1350
[pc=2005 op=99 L2] pc = r10292 (= nil) + 1   -- computed jump -> 10293
    -- pool consts: k="nil", b="nil", E="nil"
[pc=10293 op=19 L2] pc = r124 (= 1350) + 1   -- computed jump -> 1351
    -- pool consts: b="nil", E="nil"
[pc=1351 op=81 L2] if r10 (= 22) <= 21 then continue else pc = 1302 + 1   -- jumped to 1303
    -- pool consts: k="Value", b="nil", E="Destroy"
[pc=1303 op=81 L2] if r10 (= 22) <= 23 then continue else pc = 1489 + 1   -- fell through
    -- pool consts: k="Value", b="nil", E="nil"
[pc=1304 op=99 L2] pc = r1158 (= nil) + 1   -- computed jump -> 1159
    -- pool consts: k="nil", b="nil", E="nil"
[pc=1159 op=25 L2] r124 = r1174   -- value: 1174
    -- pool consts: k="nil", b="nil"
    -- regs: 124: 1350 -> 1174
[pc=1160 op=99 L2] pc = r10292 (= nil) + 1   -- computed jump -> 10293
    -- pool consts: k="nil", b="nil", E="nil"
[pc=10293 op=19 L2] pc = r124 (= 1174) + 1   -- computed jump -> 1175
    -- pool consts: b="nil", E="nil"
[pc=1175 op=81 L2] if r10 (= 22) <= 22 then continue else pc = 1308 + 1   -- fell through
    -- pool consts: k="Value", b="nil"
[pc=1176 op=99 L2] pc = r1304 (= nil) + 1   -- computed jump -> 1305
    -- pool consts: k="nil", b="nil", E="nil"
[pc=1305 op=25 L2] r124 = r1103   -- value: 1103
    -- pool consts: k="nil", b="nil"
    -- regs: 124: 1174 -> 1103
[pc=1306 op=99 L2] pc = r10292 (= nil) + 1   -- computed jump -> 10293
    -- pool consts: k="nil", b="nil", E="nil"
[pc=10293 op=19 L2] pc = r124 (= 1103) + 1   -- computed jump -> 1104
    -- pool consts: b="nil", E="nil"
[pc=1104 op=66 L2] r1 = bxor(nil, nil)
    -- regs: 1: nil -> 435813885
[pc=1105 op=63 L2] machine["F"] = "\n\t\t\t\t .@%?"
    -- pool consts: k="F", b="\n\t\t\t\t .@%?", E="nil"
[pc=1106 op=144 L2] machine[r4] = <pool proxy>   -- machine store
    -- pool consts: b="nil", E="nil"
    -- regs: 4: nil -> 3821303889
[pc=1107 op=25 L2] r124 = r1119   -- value: 1119
    -- pool consts: k="nil", b="nil"
    -- regs: 124: 1103 -> 1119
[pc=1108 op=99 L2] pc = r10292 (= nil) + 1   -- computed jump -> 10293
    -- pool consts: k="nil", b="nil", E="nil"
[pc=10293 op=19 L2] pc = r124 (= 1119) + 1   -- computed jump -> 1120
    -- pool consts: b="nil", E="nil"
[pc=1120 op=17 L2] r5 = cached.rJ   -- restore cached value
    -- pool consts: k="nil", b="nil", E="GetTangentOnCurve"
    -- regs: 5: nil -> 3729687591
[pc=1121 op=26 L2] r4 = r5 - r4
    -- pool consts: k="GetTangentOnCurve"
    -- regs: 4: 3821303889 -> -91616298
[pc=1122 op=153 L2] r4 = normalize(r4)   -- float->int
    -- pool consts: b="nil"
    -- regs: 4: -91616298 -> 4203350998
[pc=1123 op=90 L2] cached.rJ = r4   -- register cache load
    -- pool consts: k="nil", E="nil"
[pc=1124 op=98 L2] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: k="task", E="nil"
[pc=1124 op=5 L2] r9 = None[r["task"]]   -- cross-group array load
    -- pool consts: k="task", E="nil"
[pc=1125 op=25 L2] r124 = r1324   -- value: 1324
    -- pool consts: k="nil", b="nil"
    -- regs: 124: 1119 -> 1324
[pc=1126 op=99 L2] pc = r10292 (= nil) + 1   -- computed jump -> 10293
    -- pool consts: k="nil", b="nil", E="nil"
[pc=10293 op=19 L2] pc = r124 (= 1324) + 1   -- computed jump -> 1325
    -- pool consts: b="nil", E="nil"
[pc=1325 op=117 L2] r12 = r9.cancel   -- value: nil
    -- pool consts: E="cancel"
