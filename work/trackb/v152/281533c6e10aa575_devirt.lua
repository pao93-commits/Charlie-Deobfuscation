-- devirtualized executed prefix of 281533c6e10aa575 (v15.2 family B program VM)
-- 260 executed steps over 220 unique pcs; modes (in order of first entry): tf=3, tf=4, tf=5
-- honest stop: r58 = task.cancel -- task is nil in the CLI sandbox (anti-tamper boundary; LESSONS 24)
-- ground truth: per-step probes (pc/op/TF + register snapshots) + post-stop operand dump; jump targets resolved from the trace itself

-- DECODED PROGRAM STRING CONSTANTS (91 unique, h-column of the operand arrays):
--   pc 7     "EnumType"
--   pc 9     "ScreenGui"
--   pc 9     "<f"
--   pc 12    "The metatable is locked"
--   pc 12    "Folder"
--   pc 13    "byte"
--   pc 13    "Frame"
--   pc 16    "<table#5>"
--   pc 24    "FromAxis"
--   pc 24    "Parent"
--   pc 27    "Axis"
--   pc 27    "<I4"
--   pc 27    "Ceil"
--   pc 28    "NextUnitVector"
--   pc 31    "Scale"
--   pc 31    ">f"
--   pc 34    "GetTangentOnCurveArcLength"
--   pc 34    "GetPositionOnCurveArcLength"
--   pc 36    "Clone"
--   pc 40    "<table#7>"
--   pc 41    "IsStudio"
--   pc 48    "new"
--   pc 48    "__index"
--   pc 49    "GetTangentOnCurve"
--   pc 50    "GetService"
--   pc 55    "<table#4>"
--   pc 56    "vector"
--   pc 57    "Shuffle"
--   pc 59    "SetControlPoints"
--   pc 64    "<table#3>"
--   pc 67    "Size"
--   pc 70    "utf8"
--   pc 72    "<table#6>"
--   pc 73    "scratch"
--   pc 74    "GetPositionOnCurve"
--   pc 74    "NextInteger"
--   pc 82    "nil"
--   pc 82    "<table#2>"
--   pc 82    "Dot"
--   pc 83    "fromAxisAngle"
--   pc 83    "Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿?"
--   pc 83    "FromValue"
--   pc 84    "<function>"
--   pc 85    "tostring"
--   pc 88    "userdata"
--   pc 88    "NextNumber"
--   pc 89    "FromNormalId"
--   pc 89    "IsClient"
--   pc 90    "Cross"
--   pc 90    "[C]"
--   pc 91    "IsA"
--   pc 92    "Position"
--   pc 94    "Destroy"
--   pc 96    "unpack"
--   pc 96    "Path2D"
--   pc 97    "char"
--   pc 101   "Magnitude"
--   pc 101   "string"
--   pc 103   "GetChildren"
--   pc 103   "nfcnormalize"
--   pc 110   "StarterPlayer"
--   pc 118   "<table#9>"
--   pc 118   "pack"
--   pc 122   "Min"
--   pc 122   "FromName"
--   pc 124   "IsServer"
--   pc 127   "GetLength"
--   pc 129   "Value"
--   pc 161   "<table#13>"
--   pc 163   "status"
--   pc 199   "traceback"
--   pc 200   "R15"
--   pc 202   "<table#10>"
--   pc 202   "<table#11>"
--   pc 208   "UpVector"
--   pc 2028  "PointToObjectSpace"
--   pc 2033  "Enum"
--   pc 2259  "islclosure"
--   pc 2265  "<table#12>"
--   pc 2267  "cancel"
--   pc 2268  "source"
--   pc 2269  "áá¯á¹ááªá½áá¢á«áá¨á©ááµá¯áá¡á°áá¤á°áá¢á±áá©á²"
--   pc 2271  "loadstring"
--   pc 2272  "create"
--   pc 2273  "isvararg"
--   pc 2274  "Enums"
--   pc 2275  ">I4"
--   pc 4025  "\n\t\t\t\t .@%?"
--   pc 4026  "task"
--   pc 9652  "Name"
--   pc 9926  "<table#8>"

[pc=82 op=20 L3] r3 = pack(program arguments from 1 on)
    -- packed: "<table#1>"
    -- pool consts: m="nil", q="<table#2>", n="Dot"
    -- regs: 3: nil -> "<table#1>"
[pc=83 op=46 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: C="fromAxisAngle", q="Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿?", n="FromValue"
[pc=84 op=69 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: m="b", C="<function>", n="FromValue"
[pc=85 op=16 L3] r83, r84 = r28, r55
    -- values: r83 = nil ; r84 = nil
    -- pool consts: q="tostring"
[pc=86 op=36 L3] -- instruction decryptor: decodes this slot in place; re-executes as op ?
[pc=86 op=16 L3] r85, r86 = r100, r86
    -- values: r85 = nil ; r86 = nil
[pc=87 op=46 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: C="fromAxisAngle", q="Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿?", n="FromValue"
[pc=88 op=36 L3] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: m="userdata", C="NextNumber", q="nil"
[pc=88 op=54 L3] r87 = r52   -- value: nil
    -- pool consts: m="userdata", C="NextNumber", q="nil"
[pc=89 op=54 L3] r40 = r79   -- value: nil
    -- pool consts: m="FromNormalId", C="IsClient", q="nil"
[pc=90 op=86 L3] r113 = 47   -- imm
    -- pool consts: m="Cross", C="nil", q="[C]"
    -- regs: 113: nil -> 47
[pc=91 op=83 L3] pc = 63 + 1   -- jump -> 64
    -- pool consts: m="nil", C="IsA", q="nil"
[pc=64 op=74 L3] pc = r113 (= 47) + 1   -- computed jump -> 48
    -- pool consts: m="nil", C="[C]", q="nil"
[pc=48 op=36 L3] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: m="new", q="__index"
[pc=48 op=16 L3] r88, r89 = r12, r94
    -- values: r88 = nil ; r89 = nil
    -- pool consts: m="new", q="__index"
[pc=49 op=16 L3] r90, r91 = r68, r112
    -- values: r90 = nil ; r91 = nil
    -- pool consts: C="GetTangentOnCurve"
[pc=50 op=16 L3] r92, r93 = r36, r106
    -- values: r92 = nil ; r93 = nil
    -- pool consts: m="GetService"
[pc=51 op=69 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: m="b", C="nil", n="FromValue"
[pc=52 op=54 L3] r54 = r75   -- value: nil
    -- pool consts: C="X", q="nil", n="X"
[pc=53 op=69 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: m="b", C="nil", n="FromValue"
[pc=54 op=69 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: m="b", C="nil", n="FromValue"
[pc=55 op=36 L3] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: m="<table#4>", C="new", q="nil"
[pc=55 op=54 L3] r94 = r74   -- value: nil
    -- pool consts: m="<table#4>", C="new", q="nil"
[pc=56 op=54 L3] r70 = r100   -- value: nil
    -- pool consts: C="vector", q="nil", n="X"
[pc=57 op=16 L3] r95, r96 = r36, r68
    -- values: r95 = nil ; r96 = nil
    -- pool consts: C="Shuffle"
[pc=58 op=46 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: C="fromAxisAngle", q="Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿?", n="FromValue"
[pc=59 op=86 L3] r113 = 4   -- imm
    -- pool consts: m="SetControlPoints", C="nil", q="[C]"
    -- regs: 113: 47 -> 4
[pc=60 op=83 L3] pc = 63 + 1   -- jump -> 64
    -- pool consts: m="nil", C="IsA", q="nil"
[pc=64 op=74 L3] pc = r113 (= 4) + 1   -- computed jump -> 5
    -- pool consts: m="nil", C="[C]", q="nil"
[pc=5 op=69 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: m="b", C="nil", n="FromValue"
[pc=6 op=46 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: C="fromAxisAngle", q="Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿?", n="FromValue"
[pc=7 op=36 L3] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: m="EnumType", q="nil", n="X"
[pc=7 op=54 L3] r97 = r58   -- value: nil
    -- pool consts: m="EnumType", q="nil", n="X"
[pc=8 op=54 L3] r42 = r60   -- value: nil
    -- pool consts: C="nil", q="nil", n="X"
[pc=9 op=36 L3] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: m="ScreenGui", C="<f", q="nil"
[pc=9 op=54 L3] r98 = r57   -- value: nil
    -- pool consts: m="ScreenGui", C="<f", q="nil"
[pc=10 op=46 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: C="fromAxisAngle", q="Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿?", n="FromValue"
[pc=11 op=69 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: m="b", C="nil", n="FromValue"
[pc=12 op=54 L3] r45 = r61   -- value: nil
    -- pool consts: m="The metatable is locked", C="Folder", q="nil"
[pc=13 op=54 L3] r99 = r73   -- value: nil
    -- pool consts: m="byte", C="Frame", q="nil"
[pc=14 op=46 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: C="fromAxisAngle", q="Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿?", n="FromValue"
[pc=15 op=69 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: m="b", C="nil", n="FromValue"
[pc=16 op=54 L3] r38 = r13   -- value: nil
    -- pool consts: m="<table#5>", q="nil", n="X"
[pc=17 op=86 L3] r113 = 64   -- imm
    -- pool consts: C="nil", q="[C]"
    -- regs: 113: 4 -> 64
[pc=18 op=83 L3] pc = 63 + 1   -- jump -> 64
    -- pool consts: m="nil", C="IsA", q="nil"
[pc=64 op=74 L3] pc = r113 (= 64) + 1   -- computed jump -> 65
    -- pool consts: m="nil", C="[C]", q="nil"
[pc=65 op=46 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: C="fromAxisAngle", q="Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿?", n="FromValue"
[pc=66 op=69 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: m="b", C="nil", n="FromValue"
[pc=67 op=54 L3] r32 = r111   -- value: nil
    -- pool consts: C="Size", q="nil", n="X"
[pc=68 op=46 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: C="fromAxisAngle", q="Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿?", n="FromValue"
[pc=69 op=36 L3] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: C="byte", q="nil", n="X"
[pc=69 op=54 L3] r73 = r55   -- value: nil
    -- pool consts: C="byte", q="nil", n="X"
[pc=70 op=36 L3] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: m="utf8", C="FromValue", q="nil"
[pc=70 op=54 L3] r44 = r34   -- value: nil
    -- pool consts: m="utf8", C="FromValue", q="nil"
[pc=71 op=46 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: C="fromAxisAngle", q="Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿?", n="FromValue"
[pc=72 op=54 L3] r74 = r117   -- value: nil
    -- pool consts: m="nil", C="<table#6>", q="nil"
[pc=73 op=54 L3] r81 = r120   -- value: nil
    -- pool consts: m="scratch", q="nil", n="X"
[pc=74 op=16 L3] r79, r80 = r29, r66
    -- values: r79 = nil ; r80 = nil
    -- pool consts: m="GetPositionOnCurve", C="FromNormalId", q="NextInteger"
[pc=75 op=69 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: m="b", C="nil", n="FromValue"
[pc=76 op=86 L3] r113 = 18   -- imm
    -- pool consts: C="nil", q="[C]"
    -- regs: 113: 64 -> 18
[pc=77 op=83 L3] pc = 63 + 1   -- jump -> 64
    -- pool consts: m="nil", C="IsA", q="nil"
[pc=64 op=74 L3] pc = r113 (= 18) + 1   -- computed jump -> 19
    -- pool consts: m="nil", C="[C]", q="nil"
[pc=19 op=69 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: m="b", C="nil", n="FromValue"
[pc=20 op=54 L3] r82 = r101   -- value: nil
    -- pool consts: q="nil", n="X"
[pc=21 op=69 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: m="b", C="nil", n="FromValue"
[pc=22 op=36 L3] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: q="nil", n="X"
[pc=22 op=54 L3] r100 = r25   -- value: nil
    -- pool consts: q="nil", n="X"
[pc=23 op=69 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: m="b", C="nil", n="FromValue"
[pc=24 op=54 L3] r39 = r67   -- value: nil
    -- pool consts: m="FromAxis", C="Parent", q="nil"
[pc=25 op=16 L3] r101, r102 = r7, r63
    -- values: r101 = nil ; r102 = nil
    -- pool consts: m="IsA"
[pc=26 op=69 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: m="b", C="nil", n="FromValue"
[pc=27 op=16 L3] r103, r104 = r71, r69
    -- values: r103 = nil ; r104 = nil
    -- pool consts: m="Axis", C="<I4", q="Ceil"
[pc=28 op=54 L3] r105 = r109   -- value: nil
    -- pool consts: C="NextUnitVector", q="nil", n="X"
[pc=29 op=54 L3] r51 = r23   -- value: nil
    -- pool consts: q="nil", n="X"
[pc=30 op=69 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: m="b", C="nil", n="FromValue"
[pc=31 op=16 L3] r106, r107 = r9, r122
    -- values: r106 = nil ; r107 = nil
    -- pool consts: m="Scale", C="GetService", q=">f"
[pc=32 op=54 L3] r36 = r64   -- value: nil
    -- pool consts: q="nil", n="X"
[pc=33 op=54 L3] r34 = r6   -- value: nil
    -- pool consts: C="utf8", q="nil", n="X"
[pc=34 op=16 L3] r108, r109 = r53, r26
    -- values: r108 = nil ; r109 = nil
    -- pool consts: m="GetTangentOnCurveArcLength", C="GetPositionOnCurveArcLength"
[pc=35 op=46 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: C="fromAxisAngle", q="Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿?", n="FromValue"
[pc=36 op=16 L3] r110, r111 = r35, r59
    -- values: r110 = nil ; r111 = nil
    -- pool consts: q="Clone"
[pc=37 op=86 L3] r71 = 105   -- imm
    -- pool consts: m="NextUnitVector", C="nil", q="Ceil"
    -- regs: 71: nil -> 105
[pc=38 op=54 L3] r19 = r69   -- value: nil
    -- pool consts: m="Axis", C="Y", q="nil"
[pc=39 op=36 L3] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: C="f", q="nil", n="X"
[pc=39 op=54 L3] r2 = r59   -- value: nil
    -- pool consts: C="f", q="nil", n="X"
[pc=40 op=54 L3] r1 = r7   -- value: nil
    -- pool consts: C="<table#7>", q="nil", n="X"
[pc=41 op=67 L3] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: m="IsStudio", C="nil", q="nil"
[pc=42 op=86 L3] r113 = 91   -- imm
    -- pool consts: m="IsStudio", C="nil", q="[C]"
    -- regs: 113: 18 -> 91
[pc=43 op=83 L3] pc = 63 + 1   -- jump -> 64
    -- pool consts: m="nil", C="IsA", q="nil"
[pc=64 op=74 L3] pc = r113 (= 91) + 1   -- computed jump -> 92
    -- pool consts: m="nil", C="[C]", q="nil"
[pc=92 op=16 L3] r4, r5 = r115, r21
    -- values: r4 = nil ; r5 = nil
    -- pool consts: C="SetControlPoints", q="Position"
[pc=93 op=16 L3] r6, r7 = r8, r112
    -- values: r6 = nil ; r7 = nil
    -- pool consts: q="nil"
[pc=94 op=16 L3] r8, r9 = r126, r52
    -- values: r8 = nil ; r9 = nil
    -- pool consts: m="userdata", C="nil", q="Destroy"
[pc=95 op=46 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: C="fromAxisAngle", q="Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿?", n="FromValue"
[pc=96 op=36 L3] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: m="unpack", q="Path2D"
[pc=96 op=16 L3] r10, r11 = r49, r125
    -- values: r10 = nil ; r11 = nil
    -- pool consts: m="unpack", q="Path2D"
[pc=97 op=54 L3] r12 = r37   -- value: nil
    -- pool consts: m="char", C="__index", q="nil"
[pc=98 op=61 L3] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: C="nil", q="nil", n="FromValue"
[pc=99 op=69 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: m="b", C="nil", n="FromValue"
[pc=100 op=46 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: C="fromAxisAngle", q="Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿Õëãwy¿?", n="FromValue"
[pc=101 op=36 L3] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: m="Magnitude", C="nil", n="string"
[pc=101 op=48 L3] TF = 102 ; pc = 121 + 1   -- MODE SWITCH -> loop 102
    -- pool consts: m="Magnitude", C="nil", n="string"
[pc=122 op=68 L4] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: m="Min", C="FromName", q="nil"
[pc=122 op=0 L4] r14, r15 = r116, r119
    -- values: r14 = nil ; r15 = nil
    -- pool consts: m="Min", C="FromName", q="nil"
[pc=123 op=68 L4] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: q="nil", n="IsA"
[pc=123 op=0 L4] r16, r17 = r68, r63
    -- values: r16 = nil ; r17 = nil
    -- pool consts: q="nil", n="IsA"
[pc=124 op=31 L4] r18 = r25   -- value: nil
    -- pool consts: m="nil", q="IsServer"
[pc=125 op=0 L4] r20, r21 = r37, r57
    -- values: r20 = nil ; r21 = nil
    -- pool consts: m="char", C="Dot", q="nil"
[pc=126 op=18 L4] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: m="nil", C="Size", q="o"
[pc=127 op=0 L4] r22, r23 = r47, r69
    -- values: r22 = nil ; r23 = nil
    -- pool consts: m="Cross", C="GetLength", q="nil"
[pc=128 op=29 L4] r113 = 9918   -- imm
    -- pool consts: m="nil", C="[C]", q="NextInteger"
    -- regs: 113: 91 -> 9918
[pc=129 op=78 L4] pc = 43 + 1   -- jump -> 44
    -- pool consts: m="nil", q="Value", n="nil"
[pc=44 op=16 L4] pc = r113 (= 9918) + 1   -- computed jump -> 9919
    -- pool consts: m="nil", C="[C]", n="nil"
[pc=9919 op=18 L4] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: m="nil", C="Size", q="o"
[pc=9920 op=0 L4] r24, r25 = r35, r25
    -- values: r24 = nil ; r25 = nil
    -- pool consts: m="Clone", q="nil"
[pc=9921 op=0 L4] r26, r27 = r115, r62
    -- values: r26 = nil ; r27 = nil
    -- pool consts: m="Position", C="GetTangentOnCurveArcLength", q="nil"
[pc=9922 op=68 L4] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: C="tostring", q="nil"
[pc=9922 op=0 L4] r28, r29 = r112, r60
    -- values: r28 = nil ; r29 = nil
    -- pool consts: C="tostring", q="nil"
[pc=9923 op=31 L4] r30 = r125   -- value: nil
    -- pool consts: m="nil", C="nil", q="IsServer"
[pc=9924 op=5 L4] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: q="o", n="nil"
[pc=9925 op=0 L4] r57, r58 = r64, r121
    -- values: r57 = nil ; r58 = nil
    -- pool consts: C="ScreenGui", q="nil"
[pc=9926 op=68 L4] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: q="nil", n="<table#8>"
[pc=9926 op=0 L4] r59, r60 = r112, r118
    -- values: r59 = nil ; r60 = nil
    -- pool consts: q="nil", n="<table#8>"
[pc=9927 op=31 L4] r61 = r126   -- value: nil
    -- pool consts: m="nil", C="The metatable is locked", q="IsServer"
[pc=9928 op=18 L4] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: m="nil", C="Size", q="o"
[pc=9929 op=29 L4] r113 = 112   -- imm
    -- pool consts: C="[C]", q="NextInteger", n="nil"
    -- regs: 113: 9918 -> 112
[pc=9930 op=78 L4] pc = 43 + 1   -- jump -> 44
    -- pool consts: m="nil", q="Value", n="nil"
[pc=44 op=16 L4] pc = r113 (= 112) + 1   -- computed jump -> 113
    -- pool consts: m="nil", C="[C]", n="nil"
[pc=113 op=5 L4] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: q="o", n="nil"
[pc=114 op=18 L4] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: m="nil", C="Size", q="o"
[pc=115 op=68 L4] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: m="nil", C="userdata", q="IsServer"
[pc=115 op=31 L4] r52 = r125   -- value: nil
    -- pool consts: m="nil", C="userdata", q="IsServer"
[pc=116 op=31 L4] r37 = r63   -- value: nil
    -- pool consts: m="nil", C="char", q="IsServer"
[pc=117 op=31 L4] r50 = r63   -- value: nil
    -- pool consts: m="nil", C="nil", q="IsServer"
[pc=118 op=31 L4] r13 = r72   -- value: nil
    -- pool consts: m="nil", C="<table#9>", q="IsServer"
[pc=119 op=31 L4] r33 = r122   -- value: nil
    -- pool consts: m="nil", q="IsServer", n="Scale"
[pc=120 op=29 L4] r113 = 101   -- imm
    -- pool consts: C="[C]", q="NextInteger", n="nil"
    -- regs: 113: 112 -> 101
[pc=121 op=78 L4] pc = 43 + 1   -- jump -> 44
    -- pool consts: m="nil", q="Value", n="nil"
[pc=44 op=16 L4] pc = r113 (= 101) + 1   -- computed jump -> 102
    -- pool consts: m="nil", C="[C]", n="nil"
[pc=102 op=18 L4] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: m="nil", C="Size", q="o"
[pc=103 op=31 L4] r46 = r127   -- value: nil
    -- pool consts: m="nil", C="GetChildren", q="IsServer"
[pc=104 op=31 L4] r35 = r72   -- value: nil
    -- pool consts: m="nil", C="Clone", q="IsServer"
[pc=105 op=68 L4] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: m="nil", q="IsServer"
[pc=105 op=31 L4] r53 = r55   -- value: nil
    -- pool consts: m="nil", q="IsServer"
[pc=106 op=0 L4] r55, r56 = r75, r124
    -- values: r55 = nil ; r56 = nil
    -- pool consts: q="nil"
[pc=107 op=18 L4] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: m="nil", C="Size", q="o"
[pc=108 op=31 L4] r43 = r125   -- value: nil
    -- pool consts: m="nil", q="IsServer", n="unpack"
[pc=109 op=18 L4] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: m="nil", C="Size", q="o"
[pc=110 op=2 L4] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: m="nil", C="StarterPlayer", q="o"
[pc=111 op=29 L4] r113 = 5511   -- imm
    -- pool consts: m="nil", C="[C]", q="NextInteger"
    -- regs: 113: 101 -> 5511
[pc=112 op=78 L4] pc = 43 + 1   -- jump -> 44
    -- pool consts: m="nil", q="Value", n="nil"
[pc=44 op=16 L4] pc = r113 (= 5511) + 1   -- computed jump -> 5512
    -- pool consts: m="nil", C="[C]", n="nil"
[pc=5512 op=18 L4] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: m="nil", C="Size", q="o"
[pc=5513 op=18 L4] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: m="nil", C="Size", q="o"
[pc=5514 op=31 L4] r112 = r68   -- value: nil
    -- pool consts: m="nil", q="IsServer"
[pc=5515 op=68 L4] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: m="nil", C="o", q="IsServer"
[pc=5515 op=31 L4] r41 = r122   -- value: nil
    -- pool consts: m="nil", C="o", q="IsServer"
[pc=5516 op=31 L4] r77 = r125   -- value: nil
    -- pool consts: m="nil", q="IsServer", n="unpack"
[pc=5517 op=18 L4] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: m="nil", C="Size", q="o"
[pc=5518 op=18 L4] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: m="nil", C="Size", q="o"
[pc=5519 op=68 L4] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: m="Axis", C="string", q="nil"
[pc=5519 op=0 L4] r48, r49 = r69, r64
    -- values: r48 = nil ; r49 = nil
    -- pool consts: m="Axis", C="string", q="nil"
[pc=5520 op=31 L4] r47 = r127   -- value: nil
    -- pool consts: m="nil", C="Cross", q="IsServer"
[pc=5521 op=18 L4] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: m="nil", C="Size", q="o"
[pc=5522 op=29 L4] r113 = 198   -- imm
    -- pool consts: C="[C]", q="NextInteger", n="nil"
    -- regs: 113: 5511 -> 198
[pc=5523 op=78 L4] pc = 43 + 1   -- jump -> 44
    -- pool consts: m="nil", q="Value", n="nil"
[pc=44 op=16 L4] pc = r113 (= 198) + 1   -- computed jump -> 199
    -- pool consts: m="nil", C="[C]", n="nil"
[pc=199 op=31 L4] r72 = r65   -- value: nil
    -- pool consts: m="nil", C="pack", q="IsServer"
[pc=200 op=0 L4] r114, r115 = r78, r126
    -- values: r114 = nil ; r115 = nil
    -- pool consts: m="Value", C="R15", q="nil"
[pc=201 op=0 L4] r116, r117 = r64, r126
    -- values: r116 = nil ; r117 = nil
    -- pool consts: C="Min", q="nil", n="Destroy"
[pc=202 op=0 L4] r118, r119 = r118, r64
    -- values: r118 = nil ; r119 = nil
    -- pool consts: m="<table#10>", C="<table#11>", q="nil"
[pc=203 op=0 L4] r120, r121 = r68, r125
    -- values: r120 = nil ; r121 = nil
    -- pool consts: C="scratch", q="nil", n="unpack"
[pc=204 op=0 L4] r122, r123 = r75, r126
    -- values: r122 = nil ; r123 = nil
    -- pool consts: C="Scale", q="nil", n="Destroy"
[pc=205 op=0 L4] r124, r125 = r125, r65
    -- values: r124 = nil ; r125 = nil
    -- pool consts: m="unpack", q="nil", n="traceback"
[pc=206 op=18 L4] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: m="nil", C="Size", q="o"
[pc=207 op=0 L4] r126, r127 = r68, r64
    -- values: r126 = nil ; r127 = nil
    -- pool consts: C="Destroy", q="nil"
[pc=208 op=68 L4] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: m="UpVector", C="nil", q="tostring"
[pc=208 op=28 L4] TF = 131 ; pc = 2256 + 1   -- MODE SWITCH -> loop 131
    -- pool consts: m="UpVector", C="nil", q="tostring"
[pc=2257 op=52 L5] r128, r129 = r69, r75
    -- values: r128 = nil ; r129 = nil
    -- pool consts: m="Axis", q="userdata"
[pc=2258 op=52 L5] r130, r131 = r62, r65
    -- values: r130 = nil ; r131 = nil
    -- pool consts: q="userdata", n="traceback"
[pc=2259 op=52 L5] r132, r133 = r68, r62
    -- values: r132 = nil ; r133 = nil
    -- pool consts: C="islclosure", q="userdata"
[pc=2260 op=52 L5] r134, r135 = r64, r66
    -- values: r134 = nil ; r135 = nil
    -- pool consts: q="userdata", n="GetPositionOnCurve"
[pc=2261 op=12 L5] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: m="nil", C="byte", q="nil"
[pc=2262 op=150 L5] r136 = r62   -- value: nil
    -- pool consts: m="nil"
[pc=2263 op=52 L5] r138, r139 = r62, r78
    -- values: r138 = nil ; r139 = nil
    -- pool consts: q="userdata", n="Value"
[pc=2264 op=52 L5] r75, r76 = r78, r67
    -- values: r75 = nil ; r76 = nil
    -- pool consts: m="Value", q="userdata", n="FromAxis"
[pc=2265 op=52 L5] r140, r141 = r63, r65
    -- values: r140 = nil ; r141 = nil
    -- pool consts: m="IsA", C="<table#12>", q="userdata"
[pc=2266 op=52 L5] r142, r143 = r67, r65
    -- values: r142 = nil ; r143 = nil
    -- pool consts: m="FromAxis", q="userdata", n="traceback"
[pc=2267 op=52 L5] r144, r145 = r66, r64
    -- values: r144 = nil ; r145 = nil
    -- pool consts: m="GetPositionOnCurve", C="cancel", q="userdata"
[pc=2268 op=52 L5] r146, r147 = r66, r64
    -- values: r146 = nil ; r147 = nil
    -- pool consts: m="GetPositionOnCurve", C="source", q="userdata"
[pc=2269 op=52 L5] r148, r149 = r4, r5
    -- values: r148 = nil ; r149 = nil
    -- pool consts: m="SetControlPoints", C="áá¯á¹ááªá½áá¢á«áá¨á©ááµá¯áá¡á°áá¤á°áá¢á±áá©á²", q="userdata"
[pc=2270 op=52 L5] r150, r151 = r6, r7
    -- values: r150 = nil ; r151 = nil
    -- pool consts: q="userdata"
[pc=2271 op=74 L5] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: m="nil", C="loadstring", q="userdata"
[pc=2271 op=52 L5] r152, r153 = r8, r9
    -- values: r152 = nil ; r153 = nil
    -- pool consts: m="nil", C="loadstring", q="userdata"
[pc=2272 op=52 L5] r154, r155 = r10, r11
    -- values: r154 = nil ; r155 = nil
    -- pool consts: C="<function>", q="userdata", n="create"
[pc=2273 op=150 L5] r156 = r12   -- value: nil
    -- pool consts: m="nil", C="__index", n="isvararg"
[pc=2274 op=52 L5] r158, r159 = r14, r15
    -- values: r158 = nil ; r159 = nil
    -- pool consts: m="FromName", C="Enums", q="userdata"
[pc=2275 op=52 L5] r160, r161 = r16, r17
    -- values: r160 = nil ; r161 = nil
    -- pool consts: q="userdata", n=">I4"
[pc=2276 op=72 L5] r113 = 2026   -- imm
    -- pool consts: m="nil", C="nil", q="pack"
    -- regs: 113: 198 -> 2026
[pc=2277 op=106 L5] pc = 3 + 1   -- jump -> 4
    -- pool consts: C="nil", q="GetService", n="nil"
[pc=4 op=51 L5] pc = r113 (= 2026) + 1   -- computed jump -> 2027
    -- pool consts: m="nil", C="nil", n="[C]"
[pc=2027 op=12 L5] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: m="nil", C="byte", q="nil"
[pc=2028 op=74 L5] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: C="PointToObjectSpace", q="userdata", n="Dot"
[pc=2028 op=52 L5] r162, r163 = r18, r20
    -- values: r162 = nil ; r163 = nil
    -- pool consts: C="PointToObjectSpace", q="userdata", n="Dot"
[pc=2029 op=52 L5] r164, r165 = r21, r22
    -- values: r164 = nil ; r165 = nil
    -- pool consts: q="userdata", n="GetLength"
[pc=2030 op=52 L5] r166, r167 = r23, r24
    -- values: r166 = nil ; r167 = nil
    -- pool consts: q="userdata"
[pc=2031 op=12 L5] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: m="nil", C="byte", q="nil"
[pc=2032 op=52 L5] r168, r169 = r25, r26
    -- values: r168 = nil ; r169 = nil
    -- pool consts: q="userdata", n="GetTangentOnCurveArcLength"
[pc=2033 op=52 L5] r170, r171 = r27, r28
    -- values: r170 = nil ; r171 = nil
    -- pool consts: m="Enum", q="userdata", n="tostring"
[pc=2034 op=12 L5] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: m="nil", C="byte", q="nil"
[pc=2035 op=72 L5] r113 = 157   -- imm
    -- pool consts: m="nil", q="pack", n="[C]"
    -- regs: 113: 2026 -> 157
[pc=2036 op=106 L5] pc = 3 + 1   -- jump -> 4
    -- pool consts: C="nil", q="GetService", n="nil"
[pc=4 op=51 L5] pc = r113 (= 157) + 1   -- computed jump -> 158
    -- pool consts: m="nil", C="nil", n="[C]"
[pc=158 op=150 L5] r78 = r29   -- value: nil
    -- pool consts: m="nil", C="NextInteger", n="Value"
[pc=159 op=12 L5] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: m="nil", C="byte", q="nil"
[pc=160 op=74 L5] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: m="nil", q="userdata", n="ScreenGui"
[pc=160 op=52 L5] r172, r173 = r30, r57
    -- values: r172 = nil ; r173 = nil
    -- pool consts: m="nil", q="userdata", n="ScreenGui"
[pc=161 op=52 L5] r175, r176 = r58, r59
    -- values: r175 = nil ; r176 = nil
    -- pool consts: m="EnumType", C="<table#13>", q="userdata"
[pc=162 op=12 L5] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: m="nil", C="byte", q="nil"
[pc=163 op=52 L5] r177, r178 = r60, r61
    -- values: r177 = nil ; r178 = nil
    -- pool consts: C="status", q="userdata", n="The metatable is locked"
[pc=164 op=37 L5] if r71 (= 105) <= 139 then continue else pc = 1738 + 1   -- fell through
    -- pool consts: m="nil", q="char", n="Ceil"
[pc=165 op=106 L5] pc = 2598 + 1   -- jump -> 2599
    -- pool consts: m="nil", C="nil", q="GetService"
[pc=2599 op=72 L5] r113 = 9626   -- imm
    -- pool consts: m="nil", C="nil", q="pack"
    -- regs: 113: 157 -> 9626
[pc=2600 op=106 L5] pc = 3 + 1   -- jump -> 4
    -- pool consts: C="nil", q="GetService", n="nil"
[pc=4 op=51 L5] pc = r113 (= 9626) + 1   -- computed jump -> 9627
    -- pool consts: m="nil", C="nil", n="[C]"
[pc=9627 op=74 L5] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: m="nil", C="Axis", q="char"
[pc=9627 op=37 L5] if r71 (= 105) <= 69 then continue else pc = 9650 + 1   -- jumped to 9651
    -- pool consts: m="nil", C="Axis", q="char"
[pc=9651 op=12 L5] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: m="nil", C="byte", q="nil"
[pc=9652 op=37 L5] if r71 (= 105) <= 104 then continue else pc = 2595 + 1   -- jumped to 2596
    -- pool consts: m="nil", C="Name", q="char"
[pc=2596 op=91 L5] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: m="nil", C="nil", q="nil"
[pc=2597 op=37 L5] if r71 (= 105) <= 121 then continue else pc = 4030 + 1   -- fell through
    -- pool consts: m="nil", q="char", n="Ceil"
[pc=2598 op=106 L5] pc = 7983 + 1   -- jump -> 7984
    -- pool consts: m="nil", C="nil", q="GetService"
[pc=7984 op=72 L5] r113 = 4153   -- imm
    -- pool consts: m="nil", C="nil", q="pack"
    -- regs: 113: 9626 -> 4153
[pc=7985 op=106 L5] pc = 3 + 1   -- jump -> 4
    -- pool consts: C="nil", q="GetService", n="nil"
[pc=4 op=51 L5] pc = r113 (= 4153) + 1   -- computed jump -> 4154
    -- pool consts: m="nil", C="nil", n="[C]"
[pc=4154 op=12 L5] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: m="nil", C="byte", q="nil"
[pc=4155 op=37 L5] if r71 (= 105) <= 112 then continue else pc = 4995 + 1   -- fell through
    -- pool consts: m="nil", q="char", n="Ceil"
[pc=4156 op=106 L5] pc = 4014 + 1   -- jump -> 4015
    -- pool consts: m="nil", C="nil", q="GetService"
[pc=4015 op=72 L5] r113 = 4037   -- imm
    -- pool consts: m="nil", C="nil", q="pack"
    -- regs: 113: 4153 -> 4037
[pc=4016 op=106 L5] pc = 3 + 1   -- jump -> 4
    -- pool consts: C="nil", q="GetService", n="nil"
[pc=4 op=51 L5] pc = r113 (= 4037) + 1   -- computed jump -> 4038
    -- pool consts: m="nil", C="nil", n="[C]"
[pc=4038 op=37 L5] if r71 (= 105) <= 108 then continue else pc = 4147 + 1   -- fell through
    -- pool consts: m="nil", C="GetPositionOnCurveArcLength", q="char"
[pc=4039 op=106 L5] pc = 4549 + 1   -- jump -> 4550
    -- pool consts: m="nil", C="nil", q="GetService"
[pc=4550 op=72 L5] r113 = 5025   -- imm
    -- pool consts: m="nil", C="nil", q="pack"
    -- regs: 113: 4037 -> 5025
[pc=4551 op=106 L5] pc = 3 + 1   -- jump -> 4
    -- pool consts: C="nil", q="GetService", n="nil"
[pc=4 op=51 L5] pc = r113 (= 5025) + 1   -- computed jump -> 5026
    -- pool consts: m="nil", C="nil", n="[C]"
[pc=5026 op=37 L5] if r71 (= 105) <= 106 then continue else pc = 4018 + 1   -- fell through
    -- pool consts: m="nil", C="GetService", q="char"
[pc=5027 op=106 L5] pc = 4093 + 1   -- jump -> 4094
    -- pool consts: m="nil", C="nil", q="GetService"
[pc=4094 op=72 L5] r113 = 4039   -- imm
    -- pool consts: m="nil", C="nil", q="pack"
    -- regs: 113: 5025 -> 4039
[pc=4095 op=106 L5] pc = 3 + 1   -- jump -> 4
    -- pool consts: C="nil", q="GetService", n="nil"
[pc=4 op=51 L5] pc = r113 (= 4039) + 1   -- computed jump -> 4040
    -- pool consts: m="nil", C="nil", n="[C]"
[pc=4040 op=37 L5] if r71 (= 105) <= 105 then continue else pc = 4135 + 1   -- fell through
    -- pool consts: m="nil", C="NextUnitVector", q="char"
[pc=4041 op=106 L5] pc = 4100 + 1   -- jump -> 4101
    -- pool consts: m="nil", C="nil", q="GetService"
[pc=4101 op=72 L5] r113 = 4023   -- imm
    -- pool consts: m="nil", C="nil", q="pack"
    -- regs: 113: 4039 -> 4023
[pc=4102 op=106 L5] pc = 3 + 1   -- jump -> 4
    -- pool consts: C="nil", q="GetService", n="nil"
[pc=4 op=51 L5] pc = r113 (= 4023) + 1   -- computed jump -> 4024
    -- pool consts: m="nil", C="nil", n="[C]"
[pc=4024 op=121 L5] r2 = bxor(nil, nil)
    -- pool consts: C="f"
    -- regs: 2: nil -> 200045595
[pc=4025 op=19 L5] machine["n"] = "\n\t\t\t\t .@%?"
    -- pool consts: m="\n\t\t\t\t .@%?", C="n", q="Y"
[pc=4026 op=2 L5] r52 = None[r["task"]]   -- cross-group array load
    -- pool consts: m="task", C="userdata", q="f"
[pc=4027 op=94 L5] r37 = r52.cancel   -- value: nil
    -- pool consts: m="cancel", C="userdata", q="new"
