-- devirtualized executed prefix of 3708a45d8b57c469 (v15.2 family B program VM)
-- 241 executed steps over 207 unique pcs; modes (in order of first entry): tf=1, tf=2, tf=3
-- honest stop: r58 = task.cancel -- task is nil in the CLI sandbox (anti-tamper boundary; LESSONS 24)
-- ground truth: per-step probes (pc/op/TF + register snapshots) + post-stop operand dump; jump targets resolved from the trace itself

-- DECODED PROGRAM STRING CONSTANTS (89 unique, h-column of the operand arrays):
--   pc 2     "char"
--   pc 2     "nil"
--   pc 2     ">I4"
--   pc 2     "NextInteger"
--   pc 3     "NextUnitVector"
--   pc 3     "nfdnormalize"
--   pc 3     "offset"
--   pc 5     "NextNumber"
--   pc 6     "create"
--   pc 7     "gmatch"
--   pc 7     "Dot"
--   pc 8     "GetTangentOnCurveArcLength"
--   pc 8     "Ceil"
--   pc 10    "Frame"
--   pc 10    "[C]"
--   pc 10    "Name"
--   pc 11    "Enum"
--   pc 13    "Min"
--   pc 91    "<table#3>"
--   pc 94    "<function>"
--   pc 1018  "GetLength"
--   pc 1022  "Width"
--   pc 1022  "table"
--   pc 1023  "<table#7>"
--   pc 1024  "pcall"
--   pc 1028  "Sign"
--   pc 1158  "wait"
--   pc 1163  "Shuffle"
--   pc 1164  "find"
--   pc 1167  "isyieldable"
--   pc 1168  "identifyexecutor"
--   pc 2093  "<table#8>"
--   pc 2133  "\n\t\t\t\t .@%?"
--   pc 2134  "task"
--   pc 2135  "cancel"
--   pc 3170  "<table#9>"
--   pc 6926  "Axis"
--   pc 6928  "GetPositionOnCurve"
--   pc 6934  "IsClient"
--   pc 6934  "Lerp"
--   pc 6936  "type"
--   pc 9126  "codepoint"
--   pc 9126  "SetControlPoints"
--   pc 9127  "running"
--   pc 9128  "FromName"
--   pc 9129  "<table#4>"
--   pc 9132  "<table#5>"
--   pc 9469  "UpdateControlPoint"
--   pc 9473  "Back"
--   pc 9475  "Max"
--   pc 9476  "function"
--   pc 9476  "PointToWorldSpace"
--   pc 9477  "<table#6>"
--   pc 9477  "concat"
--   pc 9938  "Clone"
--   pc 9939  "GetPositionOnCurveArcLength"
--   pc 9943  "Size"
--   pc 9943  "Players"
--   pc 9944  "Random"
--   pc 10001 "IsStudio"
--   pc 10001 "Position"
--   pc 10006 "Parent"
--   pc 10345 "len"
--   pc 10345 "EnumType"
--   pc 10347 "string"
--   pc 10348 "Scale"
--   pc 10348 "Unit"
--   pc 10348 "GetService"
--   pc 10350 "GetChildren"
--   pc 10350 "IsA"
--   pc 10350 "<f"
--   pc 10351 "RunService"
--   pc 10351 "Destroy"
--   pc 10353 "slnaf"
--   pc 10370 "byte"
--   pc 10374 "FromValue"
--   pc 10375 "vector"
--   pc 10377 "Abs"
--   pc 10378 "IsServer"
--   pc 10381 "game"
--   pc 10388 "new"
--   pc 10390 "The metatable is locked"
--   pc 10394 "__index"
--   pc 10399 "Path2D"
--   pc 10399 ">f"
--   pc 10401 "ScreenGui"
--   pc 10402 "WaitForChild"
--   pc 10404 "userdata"
--   pc 10404 "linedefined"

[pc=2 op=22 L1] r16 = pack(program arguments from 1 on)
    -- packed: "<table#1>"
    -- pool consts: Z="char", S="nil", F=">I4"
    -- regs: 16: nil -> "<table#1>"
[pc=3 op=55 L1] r97, r98 = r123, r29
    -- values: r97 = nil ; r98 = nil
    -- pool consts: Z="NextUnitVector", S="nfdnormalize", F="offset"
[pc=4 op=55 L1] r99, r100 = r58, r29
    -- values: r99 = nil ; r100 = nil
    -- pool consts: Z="NextUnitVector"
[pc=5 op=32 L1] r101 = r96   -- value: nil
    -- pool consts: Z="nil", u="NextNumber"
[pc=6 op=54 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: Z="nil", S="create", u="NextNumber"
[pc=6 op=32 L1] r96 = r66   -- value: nil
    -- pool consts: Z="nil", S="create", u="NextNumber"
[pc=7 op=21 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: Z="NextUnitVector", S="gmatch", F="Dot"
[pc=8 op=54 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: Z="GetTangentOnCurveArcLength", S="Ceil"
[pc=8 op=55 L1] r102, r103 = r15, r65
    -- values: r102 = nil ; r103 = nil
    -- pool consts: Z="GetTangentOnCurveArcLength", S="Ceil"
[pc=9 op=9 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: Z="nil", u="nil"
[pc=10 op=55 L1] r104, r105 = r108, r63
    -- values: r104 = nil ; r105 = nil
    -- pool consts: Z="Frame", S="[C]", F="Name"
[pc=11 op=32 L1] r106 = r69   -- value: nil
    -- pool consts: Z="nil", F="Enum", u="NextNumber"
[pc=12 op=21 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: Z="NextUnitVector", S="gmatch", F="Dot"
[pc=13 op=32 L1] r108 = r33   -- value: nil
    -- pool consts: Z="nil", S="Min", F="Name"
[pc=14 op=21 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: Z="NextUnitVector", S="gmatch", F="Dot"
[pc=15 op=31 L1] r107 = 10344   -- imm
    -- pool consts: Z="nil", F="nil"
    -- regs: 107: nil -> 10344
[pc=16 op=71 L1] pc = 10368 + 1   -- jump -> 10369
    -- pool consts: Z="nil", S="nil", F="nil"
[pc=10369 op=44 L1] pc = r107 (= 10344) + 1   -- computed jump -> 10345
    -- pool consts: Z="nil", F="nil"
[pc=10345 op=32 L1] r82 = r38   -- value: nil
    -- pool consts: Z="nil", S="len", F="EnumType"
[pc=10346 op=32 L1] r109 = r120   -- value: nil
    -- pool consts: Z="nil", u="NextNumber"
[pc=10347 op=32 L1] r85 = r54   -- value: nil
    -- pool consts: Z="nil", S="string", u="NextNumber"
[pc=10348 op=55 L1] r111, r112 = r47, r50
    -- values: r111 = nil ; r112 = nil
    -- pool consts: Z="Scale", S="Unit", F="GetService"
[pc=10349 op=55 L1] r113, r114 = r63, r88
    -- values: r113 = nil ; r114 = nil
    -- pool consts: F="Frame"
[pc=10350 op=55 L1] r115, r116 = r27, r117
    -- values: r115 = nil ; r116 = nil
    -- pool consts: Z="GetChildren", S="IsA", F="<f"
[pc=10351 op=55 L1] r117, r118 = r87, r39
    -- values: r117 = nil ; r118 = nil
    -- pool consts: Z="RunService", S="GetChildren", F="Destroy"
[pc=10352 op=32 L1] r76 = r31   -- value: nil
    -- pool consts: Z="nil", F="nil", u="NextNumber"
[pc=10353 op=54 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: Z="nil", S="slnaf", u="NextNumber"
[pc=10353 op=32 L1] r119 = r28   -- value: nil
    -- pool consts: Z="nil", S="slnaf", u="NextNumber"
[pc=10354 op=9 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: Z="nil", u="nil"
[pc=10355 op=32 L1] r88 = r11   -- value: nil
    -- pool consts: Z="nil", S="nil", u="NextNumber"
[pc=10356 op=54 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: Z="nil", u="NextNumber"
[pc=10356 op=32 L1] r120 = r4   -- value: nil
    -- pool consts: Z="nil", u="NextNumber"
[pc=10357 op=31 L1] r107 = 10387   -- imm
    -- pool consts: Z="nil", F="nil"
    -- regs: 107: 10344 -> 10387
[pc=10358 op=71 L1] pc = 10368 + 1   -- jump -> 10369
    -- pool consts: Z="nil", S="nil", F="nil"
[pc=10369 op=44 L1] pc = r107 (= 10387) + 1   -- computed jump -> 10388
    -- pool consts: Z="nil", F="nil"
[pc=10388 op=32 L1] r9 = r34   -- value: nil
    -- pool consts: Z="nil", S="new", u="NextNumber"
[pc=10389 op=54 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: Z="nil", u="NextNumber"
[pc=10389 op=32 L1] r89 = r30   -- value: nil
    -- pool consts: Z="nil", u="NextNumber"
[pc=10390 op=54 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: S="The metatable is locked", F="nil"
[pc=10390 op=55 L1] r92, r93 = r11, r91
    -- values: r92 = nil ; r93 = nil
    -- pool consts: S="The metatable is locked", F="nil"
[pc=10391 op=32 L1] r94 = r78   -- value: nil
    -- pool consts: Z="nil", u="NextNumber"
[pc=10392 op=21 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: Z="NextUnitVector", S="gmatch", F="Dot"
[pc=10393 op=21 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: Z="NextUnitVector", S="gmatch", F="Dot"
[pc=10394 op=32 L1] r73 = r61   -- value: nil
    -- pool consts: Z="nil", F="__index", u="NextNumber"
[pc=10395 op=21 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: Z="NextUnitVector", S="gmatch", F="Dot"
[pc=10396 op=31 L1] r107 = 10369   -- imm
    -- pool consts: Z="nil", F="nil"
    -- regs: 107: 10387 -> 10369
[pc=10397 op=71 L1] pc = 10368 + 1   -- jump -> 10369
    -- pool consts: Z="nil", S="nil", F="nil"
[pc=10369 op=44 L1] pc = r107 (= 10369) + 1   -- computed jump -> 10370
    -- pool consts: Z="nil", F="nil"
[pc=10370 op=55 L1] r77, r78 = r46, r33
    -- values: r77 = nil ; r78 = nil
    -- pool consts: Z="Min", S="X", F="byte"
[pc=10371 op=32 L1] r66 = r44   -- value: nil
    -- pool consts: Z="nil", F="create", u="NextNumber"
[pc=10372 op=21 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: Z="NextUnitVector", S="gmatch", F="Dot"
[pc=10373 op=9 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: Z="nil", u="nil"
[pc=10374 op=54 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: Z="nil", S="nil", F="FromValue"
[pc=10374 op=32 L1] r121 = r11   -- value: nil
    -- pool consts: Z="nil", S="nil", F="FromValue"
[pc=10375 op=32 L1] r65 = r40   -- value: nil
    -- pool consts: Z="nil", S="vector", F="GetTangentOnCurveArcLength"
[pc=10376 op=9 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: Z="nil", u="nil"
[pc=10377 op=55 L1] r122, r123 = r22, r18
    -- values: r122 = nil ; r123 = nil
    -- pool consts: Z="Abs", S="nil", F="NextInteger"
[pc=10378 op=54 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: Z="IsServer"
[pc=10378 op=55 L1] r124, r125 = r58, r14
    -- values: r124 = nil ; r125 = nil
    -- pool consts: Z="IsServer"
[pc=10379 op=21 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: Z="NextUnitVector", S="gmatch", F="Dot"
[pc=10380 op=32 L1] r126 = r95   -- value: nil
    -- pool consts: Z="nil", S="v", u="NextNumber"
[pc=10381 op=32 L1] r67 = r36   -- value: nil
    -- pool consts: Z="nil", S="game", u="NextNumber"
[pc=10382 op=31 L1] r107 = 10397   -- imm
    -- pool consts: Z="nil", F="nil"
    -- regs: 107: 10369 -> 10397
[pc=10383 op=71 L1] pc = 10368 + 1   -- jump -> 10369
    -- pool consts: Z="nil", S="nil", F="nil"
[pc=10369 op=44 L1] pc = r107 (= 10397) + 1   -- computed jump -> 10398
    -- pool consts: Z="nil", F="nil"
[pc=10398 op=9 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: Z="nil", u="nil"
[pc=10399 op=55 L1] r127, r128 = r81, r39
    -- values: r127 = nil ; r128 = nil
    -- pool consts: Z="RunService", S="Path2D", F=">f"
[pc=10400 op=54 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: Z="nil"
[pc=10400 op=55 L1] r80, r81 = r91, r45
    -- values: r80 = nil ; r81 = nil
    -- pool consts: Z="nil"
[pc=10401 op=55 L1] r129, r130 = r1, r83
    -- values: r129 = nil ; r130 = nil
    -- pool consts: Z="ScreenGui", S="nil", F=">I4"
[pc=10402 op=55 L1] r131, r132 = r61, r46
    -- values: r131 = nil ; r132 = nil
    -- pool consts: Z="byte", S="WaitForChild"
[pc=10403 op=54 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: Z="Destroy", F="Destroy", u="__index"
[pc=10403 op=73 L1] r87 = pack(r88 .. r87)  -- n=0
    -- packed: "<table#2>"
    -- pool consts: Z="Destroy", F="Destroy", u="__index"
    -- regs: 87: nil -> "<table#2>"
[pc=10404 op=31 L1] r70 = 179   -- imm
    -- pool consts: Z="nil", S="userdata", F="linedefined"
    -- regs: 70: nil -> 179
[pc=10405 op=53 L1] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: Z="nil", S="nil", F="char"
[pc=10406 op=31 L1] r107 = 6925   -- imm
    -- pool consts: Z="nil", F="nil"
    -- regs: 107: 10397 -> 6925
[pc=10407 op=71 L1] pc = 10368 + 1   -- jump -> 10369
    -- pool consts: Z="nil", S="nil", F="nil"
[pc=10369 op=44 L1] pc = r107 (= 6925) + 1   -- computed jump -> 6926
    -- pool consts: Z="nil", F="nil"
[pc=6926 op=32 L1] r30 = r43   -- value: nil
    -- pool consts: Z="nil", S="Axis", u="NextNumber"
[pc=6927 op=54 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: Z="f", S=">I4"
[pc=6927 op=55 L1] r1, r2 = r23, r71
    -- values: r1 = nil ; r2 = nil
    -- pool consts: Z="f", S=">I4"
[pc=6928 op=55 L1] r3, r4 = r39, r22
    -- values: r3 = nil ; r4 = nil
    -- pool consts: Z="NextInteger", S="GetPositionOnCurve", F="RunService"
[pc=6929 op=21 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: Z="NextUnitVector", S="gmatch", F="Dot"
[pc=6930 op=55 L1] r5, r6 = r8, r47
    -- values: r5 = nil ; r6 = nil
    -- pool consts: Z="GetService"
[pc=6931 op=9 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: Z="nil", u="nil"
[pc=6932 op=21 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: Z="NextUnitVector", S="gmatch", F="Dot"
[pc=6933 op=21 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: Z="NextUnitVector", S="gmatch", F="Dot"
[pc=6934 op=32 L1] r7 = r53   -- value: nil
    -- pool consts: Z="nil", S="IsClient", F="Lerp"
[pc=6935 op=9 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: Z="nil", u="nil"
[pc=6936 op=54 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: Z="nil", F="nil", u="type"
[pc=6936 op=49 L1] TF = 205 ; pc = 9937 + 1   -- MODE SWITCH -> loop 205
    -- pool consts: Z="nil", F="nil", u="type"
[pc=9938 op=84 L2] r10, r11 = r57, r50
    -- values: r10 = nil ; r11 = nil
    -- pool consts: Z="Scale", F="Dot", u="Clone"
[pc=9939 op=27 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: S="GetPositionOnCurveArcLength", F="Axis"
[pc=9940 op=75 L2] r12 = r17   -- value: nil
    -- pool consts: F="nil", u="nil"
[pc=9941 op=84 L2] r17, r18 = r54, r27
    -- values: r17 = nil ; r18 = nil
    -- pool consts: Z="<f", u="string"
[pc=9942 op=90 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: S="GetPositionOnCurveArcLength", u="nil"
[pc=9943 op=78 L2] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: Z="Size", F="Players"
[pc=9943 op=84 L2] r19, r20 = r55, r41
    -- values: r19 = nil ; r20 = nil
    -- pool consts: Z="Size", F="Players"
[pc=9944 op=84 L2] r21, r22 = r46, r60
    -- values: r21 = nil ; r22 = nil
    -- pool consts: Z="Random", F="Z", u="byte"
[pc=9945 op=78 L2] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: Z="Clone"
[pc=9945 op=84 L2] r23, r24 = r90, r57
    -- values: r23 = nil ; r24 = nil
    -- pool consts: Z="Clone"
[pc=9946 op=27 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: S="GetPositionOnCurveArcLength", F="Axis"
[pc=9947 op=16 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: Z="nil", S="char", F="nil"
    -- regs: 107: 6925 -> 10000
[pc=9948 op=34 L2] pc = 0 + 1   -- jump -> 1
    -- pool consts: Z="nil", S="new", F="nil"
[pc=1 op=45 L2] pc = r107 (= 10000) + 1   -- computed jump -> 10001
    -- pool consts: Z="nil", S="nil", u="nil"
[pc=10001 op=84 L2] r25, r26 = r68, r31
    -- values: r25 = nil ; r26 = nil
    -- pool consts: F="IsStudio", u="Position"
[pc=10002 op=78 L2] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: Z="f", F="<f", u="NextNumber"
[pc=10002 op=84 L2] r27, r28 = r32, r71
    -- values: r27 = nil ; r28 = nil
    -- pool consts: Z="f", F="<f", u="NextNumber"
[pc=10003 op=75 L2] r29 = r53   -- value: nil
    -- pool consts: Z="IsClient", F="nil", u="NextUnitVector"
[pc=10004 op=84 L2] r31, r32 = r54, r34
    -- values: r31 = nil ; r32 = nil
    -- pool consts: Z="new", u="string"
[pc=10005 op=75 L2] r33 = r61   -- value: nil
    -- pool consts: F="nil", u="Min"
[pc=10006 op=78 L2] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: Z="Parent", F="nil"
[pc=10006 op=75 L2] r15 = r42   -- value: nil
    -- pool consts: Z="Parent", F="nil"
[pc=10007 op=27 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: S="GetPositionOnCurveArcLength", F="Axis"
[pc=10008 op=75 L2] r71 = r40   -- value: nil
    -- pool consts: Z="vector", F="nil", u="f"
[pc=10009 op=27 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: S="GetPositionOnCurveArcLength", F="Axis"
[pc=10010 op=75 L2] r8 = r50   -- value: nil
    -- pool consts: Z="Scale", F="nil"
[pc=10011 op=16 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: Z="nil", S="char", F="nil"
    -- regs: 107: 10000 -> 1027
[pc=10012 op=34 L2] pc = 0 + 1   -- jump -> 1
    -- pool consts: Z="nil", S="new", F="nil"
[pc=1 op=45 L2] pc = r107 (= 1027) + 1   -- computed jump -> 1028
    -- pool consts: Z="nil", S="nil", u="nil"
[pc=1028 op=75 L2] r86 = r47   -- value: nil
    -- pool consts: Z="GetService", F="nil", u="Sign"
[pc=1029 op=75 L2] r75 = r39   -- value: nil
    -- pool consts: Z="RunService", F="nil"
[pc=1030 op=27 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: S="GetPositionOnCurveArcLength", F="Axis"
[pc=1031 op=84 L2] r13, r14 = r84, r43
    -- values: r13 = nil ; r14 = nil
    -- pool consts: Z="Axis"
[pc=1032 op=27 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: S="GetPositionOnCurveArcLength", F="Axis"
[pc=1033 op=75 L2] r133 = r59   -- value: nil
    -- pool consts: F="nil"
[pc=1034 op=75 L2] r83 = r68   -- value: nil
    -- pool consts: Z="Position", F="nil", u="ScreenGui"
[pc=1035 op=78 L2] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: Z="RunService", F="nil", u="Random"
[pc=1035 op=75 L2] r60 = r39   -- value: nil
    -- pool consts: Z="RunService", F="nil", u="Random"
[pc=1036 op=27 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: S="GetPositionOnCurveArcLength", F="Axis"
[pc=1037 op=75 L2] r68 = r41   -- value: nil
    -- pool consts: Z="Size", F="nil", u="Position"
[pc=1038 op=78 L2] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: F="nil"
[pc=1038 op=75 L2] r84 = r59   -- value: nil
    -- pool consts: F="nil"
[pc=1039 op=16 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: Z="nil", S="char", F="EnumType"
    -- regs: 107: 1027 -> 82
[pc=1040 op=34 L2] pc = 0 + 1   -- jump -> 1
    -- pool consts: Z="nil", S="new", F="nil"
[pc=1 op=45 L2] pc = r107 (= 82) + 1   -- computed jump -> 83
    -- pool consts: Z="nil", S="nil", u="nil"
[pc=83 op=75 L2] r79 = r57   -- value: nil
    -- pool consts: Z="Clone", F="nil"
[pc=84 op=90 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: S="GetPositionOnCurveArcLength", u="nil"
[pc=85 op=90 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: S="GetPositionOnCurveArcLength", u="nil"
[pc=86 op=27 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: S="GetPositionOnCurveArcLength", F="Axis"
[pc=87 op=75 L2] r69 = r40   -- value: nil
    -- pool consts: Z="vector", F="nil"
[pc=88 op=90 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: S="GetPositionOnCurveArcLength", u="nil"
[pc=89 op=75 L2] r134 = r61   -- value: nil
    -- pool consts: F="nil", u="nil"
[pc=90 op=90 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: S="GetPositionOnCurveArcLength", u="nil"
[pc=91 op=84 L2] r63, r64 = r45, r35
    -- values: r63 = nil ; r64 = nil
    -- pool consts: Z="<table#3>", F="Frame", u="nil"
[pc=92 op=27 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: S="GetPositionOnCurveArcLength", F="Axis"
[pc=93 op=75 L2] r61 = r39   -- value: nil
    -- pool consts: Z="RunService", F="nil"
[pc=94 op=78 L2] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: Z="new", F="<function>"
[pc=94 op=84 L2] r135, r136 = r90, r34
    -- values: r135 = nil ; r136 = nil
    -- pool consts: Z="new", F="<function>"
[pc=95 op=90 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: S="GetPositionOnCurveArcLength", u="nil"
[pc=96 op=84 L2] r137, r138 = r90, r50
    -- values: r137 = nil ; r138 = nil
    -- pool consts: Z="Scale"
[pc=97 op=16 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: Z="nil", S="char", F="nil"
    -- regs: 107: 82 -> 9123
[pc=98 op=34 L2] pc = 0 + 1   -- jump -> 1
    -- pool consts: Z="nil", S="new", F="nil"
[pc=1 op=45 L2] pc = r107 (= 9123) + 1   -- computed jump -> 9124
    -- pool consts: Z="nil", S="nil", u="nil"
[pc=9124 op=84 L2] r139, r140 = r49, r39
    -- values: r139 = nil ; r140 = nil
    -- pool consts: Z="RunService", F="nil", u="type"
[pc=9125 op=90 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: S="GetPositionOnCurveArcLength", u="nil"
[pc=9126 op=84 L2] r141, r142 = r56, r46
    -- values: r141 = nil ; r142 = nil
    -- pool consts: Z="byte", F="codepoint", u="SetControlPoints"
[pc=9127 op=78 L2] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: Z="nil", F="running"
[pc=9127 op=84 L2] r143, r144 = r58, r45
    -- values: r143 = nil ; r144 = nil
    -- pool consts: Z="nil", F="running"
[pc=9128 op=84 L2] r145, r146 = r48, r58
    -- values: r145 = nil ; r146 = nil
    -- pool consts: u="FromName"
[pc=9129 op=84 L2] r147, r148 = r38, r35
    -- values: r147 = nil ; r148 = nil
    -- pool consts: Z="<table#4>", u="len"
[pc=9130 op=27 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: S="GetPositionOnCurveArcLength", F="Axis"
[pc=9131 op=84 L2] r149, r150 = r39, r34
    -- values: r149 = nil ; r150 = nil
    -- pool consts: Z="new", u="RunService"
[pc=9132 op=78 L2] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: Z="nil", S="nil", F="<table#5>"
[pc=9132 op=11 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: Z="nil", S="nil", F="<table#5>"
[pc=9469 op=71 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: S="NextNumber", F="UpdateControlPoint"
[pc=9470 op=123 L3] r151, r152 = r47, r53
    -- values: r151 = nil ; r152 = nil
    -- pool consts: Z="offset", S="nil", F="IsClient"
[pc=9471 op=71 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: S="NextNumber", F="UpdateControlPoint"
[pc=9472 op=123 L3] r153, r154 = r40, r55
    -- values: r153 = nil ; r154 = nil
    -- pool consts: Z="offset", u="vector"
[pc=9473 op=123 L3] r155, r156 = r90, r45
    -- values: r155 = nil ; r156 = nil
    -- pool consts: Z="offset", S="Back", F="nil"
[pc=9474 op=71 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: S="NextNumber", F="UpdateControlPoint"
[pc=9475 op=123 L3] r157, r158 = r42, r62
    -- values: r157 = nil ; r158 = nil
    -- pool consts: Z="offset", S="nil", F="Max"
[pc=9476 op=37 L3] r160 = r74   -- value: nil
    -- pool consts: Z="function", S="nil", u="PointToWorldSpace"
[pc=9477 op=37 L3] r162 = r35   -- value: nil
    -- pool consts: Z="function", S="nil", F="<table#6>"
[pc=9478 op=71 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: S="NextNumber", F="UpdateControlPoint"
[pc=9479 op=37 L3] r62 = r59   -- value: nil
    -- pool consts: Z="function", S="nil", u="Max"
[pc=9480 op=123 L3] r90, r91 = r48, r48
    -- values: r90 = nil ; r91 = nil
    -- pool consts: Z="offset", F="FromName", u="FromName"
[pc=9481 op=71 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: S="NextNumber", F="UpdateControlPoint"
[pc=9482 op=37 L3] r74 = r34   -- value: nil
    -- pool consts: Z="function", S="nil", F="new"
[pc=9483 op=123 L3] r163, r164 = r57, r56
    -- values: r163 = nil ; r164 = nil
    -- pool consts: Z="offset", S="<function>", F="SetControlPoints"
[pc=9484 op=71 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: S="NextNumber", F="UpdateControlPoint"
[pc=9485 op=71 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: S="NextNumber", F="UpdateControlPoint"
[pc=9486 op=71 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: S="NextNumber", F="UpdateControlPoint"
[pc=9487 op=71 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: S="NextNumber", F="UpdateControlPoint"
[pc=9488 op=142 L3] r107 = 1017   -- imm
    -- pool consts: S="nil", F="nil"
    -- regs: 107: 9123 -> 1017
[pc=9489 op=56 L3] pc = 10407 + 1   -- jump -> 10408
    -- pool consts: Z="SetControlPoints", S="nil", F="nil"
[pc=10408 op=104 L3] pc = r107 (= 1017) + 1   -- computed jump -> 1018
    -- pool consts: Z="[C]", F="nil", u="nil"
[pc=1018 op=123 L3] r165, r166 = r40, r2
    -- values: r165 = nil ; r166 = nil
    -- pool consts: Z="offset", S="nil", F="GetLength"
[pc=1019 op=71 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: S="NextNumber", F="UpdateControlPoint"
[pc=1020 op=123 L3] r167, r168 = r3, r4
    -- values: r167 = nil ; r168 = nil
    -- pool consts: Z="offset", u="GetPositionOnCurve"
[pc=1021 op=71 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: S="NextNumber", F="UpdateControlPoint"
[pc=1022 op=123 L3] r169, r170 = r5, r6
    -- values: r169 = nil ; r170 = nil
    -- pool consts: Z="offset", S="Width", F="table"
[pc=1023 op=123 L3] r171, r172 = r7, r10
    -- values: r171 = nil ; r172 = nil
    -- pool consts: Z="offset", S="<table#7>", F="Dot"
[pc=1024 op=123 L3] r173, r174 = r11, r12
    -- values: r173 = nil ; r174 = nil
    -- pool consts: Z="offset", S="pcall", F="nil"
[pc=1025 op=71 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: S="NextNumber", F="UpdateControlPoint"
[pc=1026 op=142 L3] r107 = 1157   -- imm
    -- pool consts: S="nil", F="nil"
    -- regs: 107: 1017 -> 1157
[pc=1027 op=56 L3] pc = 10407 + 1   -- jump -> 10408
    -- pool consts: Z="SetControlPoints", S="nil", F="nil"
[pc=10408 op=104 L3] pc = r107 (= 1157) + 1   -- computed jump -> 1158
    -- pool consts: Z="[C]", F="nil", u="nil"
[pc=1158 op=123 L3] r175, r176 = r17, r18
    -- values: r175 = nil ; r176 = nil
    -- pool consts: Z="offset", S="wait", F="Abs"
[pc=1159 op=9 L3] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: Z="offset", u="Players"
[pc=1159 op=123 L3] r177, r178 = r19, r20
    -- values: r177 = nil ; r178 = nil
    -- pool consts: Z="offset", u="Players"
[pc=1160 op=123 L3] r179, r180 = r21, r22
    -- values: r179 = nil ; r180 = nil
    -- pool consts: Z="offset", S="linedefined", F="NextInteger"
[pc=1161 op=123 L3] r181, r182 = r23, r24
    -- values: r181 = nil ; r182 = nil
    -- pool consts: Z="offset", F="nil"
[pc=1162 op=37 L3] r183 = r25   -- value: nil
    -- pool consts: Z="function", S="nil", F="IsStudio"
[pc=1163 op=37 L3] r95 = r26   -- value: nil
    -- pool consts: Z="function", S="nil", F="Shuffle"
[pc=1164 op=123 L3] r184, r185 = r27, r28
    -- values: r184 = nil ; r185 = nil
    -- pool consts: Z="offset", S="find", F="slnaf"
[pc=1165 op=123 L3] r186, r187 = r29, r31
    -- values: r186 = nil ; r187 = nil
    -- pool consts: Z="offset", S="nil", u="NextUnitVector"
[pc=1166 op=71 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: S="NextNumber", F="UpdateControlPoint"
[pc=1167 op=123 L3] r188, r189 = r32, r33
    -- values: r188 = nil ; r189 = nil
    -- pool consts: Z="offset", S="isyieldable", F="Min"
[pc=1168 op=146 L3] if r70 (= 179) <= 149 then continue else pc = 9039 + 1   -- jumped to 9040
    -- pool consts: Z="identifyexecutor", F="userdata", u="nil"
[pc=9040 op=71 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: S="NextNumber", F="UpdateControlPoint"
[pc=9041 op=71 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: S="NextNumber", F="UpdateControlPoint"
[pc=9042 op=12 L3] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: S="nil", F="nil", u="nil"
[pc=9043 op=146 L3] if r70 (= 179) <= 224 then continue else pc = 3102 + 1   -- fell through
    -- pool consts: Z="identifyexecutor", F="userdata", u="nil"
[pc=9044 op=56 L3] pc = 7635 + 1   -- jump -> 7636
    -- pool consts: Z="SetControlPoints", S="nil", F="nil"
[pc=7636 op=142 L3] r107 = 2620   -- imm
    -- pool consts: S="nil", F="nil"
    -- regs: 107: 1157 -> 2620
[pc=7637 op=56 L3] pc = 10407 + 1   -- jump -> 10408
    -- pool consts: Z="SetControlPoints", S="nil", F="nil"
[pc=10408 op=104 L3] pc = r107 (= 2620) + 1   -- computed jump -> 2621
    -- pool consts: Z="[C]", F="nil", u="nil"
[pc=2621 op=146 L3] if r70 (= 179) <= 186 then continue else pc = 2146 + 1   -- fell through
    -- pool consts: Z="identifyexecutor", S="nil", F="userdata"
[pc=2622 op=56 L3] pc = 3721 + 1   -- jump -> 3722
    -- pool consts: Z="SetControlPoints", S="nil", F="nil"
[pc=3722 op=142 L3] r107 = 4028   -- imm
    -- pool consts: S="nil", F="nil"
    -- regs: 107: 2620 -> 4028
[pc=3723 op=56 L3] pc = 10407 + 1   -- jump -> 10408
    -- pool consts: Z="SetControlPoints", S="nil", F="nil"
[pc=10408 op=104 L3] pc = r107 (= 4028) + 1   -- computed jump -> 4029
    -- pool consts: Z="[C]", F="nil", u="nil"
[pc=4029 op=71 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: S="NextNumber", F="UpdateControlPoint"
[pc=4030 op=146 L3] if r70 (= 179) <= 167 then continue else pc = 2092 + 1   -- jumped to 2093
    -- pool consts: Z="identifyexecutor", F="userdata", u="nil"
[pc=2093 op=146 L3] if r70 (= 179) <= 176 then continue else pc = 3706 + 1   -- jumped to 3707
    -- pool consts: Z="identifyexecutor", S="<table#8>", F="userdata"
[pc=3707 op=146 L3] if r70 (= 179) <= 181 then continue else pc = 3717 + 1   -- fell through
    -- pool consts: Z="identifyexecutor", F="userdata", u="nil"
[pc=3708 op=56 L3] pc = 1627 + 1   -- jump -> 1628
    -- pool consts: Z="SetControlPoints", S="nil", F="nil"
[pc=1628 op=142 L3] r107 = 3169   -- imm
    -- pool consts: S="nil", F="nil"
    -- regs: 107: 4028 -> 3169
[pc=1629 op=56 L3] pc = 10407 + 1   -- jump -> 10408
    -- pool consts: Z="SetControlPoints", S="nil", F="nil"
[pc=10408 op=104 L3] pc = r107 (= 3169) + 1   -- computed jump -> 3170
    -- pool consts: Z="[C]", F="nil", u="nil"
[pc=3170 op=146 L3] if r70 (= 179) <= 178 then continue else pc = 2142 + 1   -- jumped to 2143
    -- pool consts: Z="identifyexecutor", S="<table#9>", F="userdata"
[pc=2143 op=146 L3] if r70 (= 179) <= 179 then continue else pc = 3731 + 1   -- fell through
    -- pool consts: Z="identifyexecutor", S="linedefined", F="userdata"
[pc=2144 op=56 L3] pc = 2171 + 1   -- jump -> 2172
    -- pool consts: Z="SetControlPoints", S="nil", F="nil"
[pc=2172 op=142 L3] r107 = 2131   -- imm
    -- pool consts: S="nil", F="nil"
    -- regs: 107: 3169 -> 2131
[pc=2173 op=56 L3] pc = 10407 + 1   -- jump -> 10408
    -- pool consts: Z="SetControlPoints", S="nil", F="nil"
[pc=10408 op=104 L3] pc = r107 (= 2131) + 1   -- computed jump -> 2132
    -- pool consts: Z="[C]", F="nil", u="nil"
[pc=2132 op=150 L3] r1 = bxor(nil, nil)
    -- pool consts: F=">I4"
    -- regs: 1: nil -> 243065913
[pc=2133 op=53 L3] machine["T"] = "\n\t\t\t\t .@%?"
    -- pool consts: Z="IsClient", S="\n\t\t\t\t .@%?", F="nil"
[pc=2134 op=131 L3] r15 = None[r["task"]]   -- cross-group array load
    -- pool consts: Z="WaitForChild", S="nil", F="task"
[pc=2135 op=135 L3] r71 = r15.cancel   -- value: nil
    -- pool consts: Z="nil", S="cancel", F="f"
