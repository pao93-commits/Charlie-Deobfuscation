-- devirtualized executed prefix of f4185968c47329c4 (v15.2 family B program VM)
-- 268 executed steps over 223 unique pcs; modes (in order of first entry): tf=1, tf=2, tf=3
-- honest stop: r58 = task.cancel -- task is nil in the CLI sandbox (anti-tamper boundary; LESSONS 24)
-- ground truth: per-step probes (pc/op/TF + register snapshots) + post-stop operand dump; jump targets resolved from the trace itself

-- DECODED PROGRAM STRING CONSTANTS (89 unique, h-column of the operand arrays):
--   pc 1     "userdata"
--   pc 1     "nil"
--   pc 2     "new"
--   pc 3     "Min"
--   pc 4     "Destroying"
--   pc 4     "[C]"
--   pc 6     "char"
--   pc 6     "byte"
--   pc 10    "Folder"
--   pc 23    "FromNormalId"
--   pc 24    "GetService"
--   pc 25    "NormalId"
--   pc 26    "IsStudio"
--   pc 28    "Disconnect"
--   pc 28    "EnumType"
--   pc 29    "GetAsync"
--   pc 31    "IsA"
--   pc 33    "NextInteger"
--   pc 36    "suspended"
--   pc 37    "<I4"
--   pc 37    "cancel"
--   pc 39    "utf8"
--   pc 40    "PostAsync"
--   pc 43    "delay"
--   pc 50    "close"
--   pc 50    ">f"
--   pc 50    "table"
--   pc 55    "GetTangentOnCurveArcLength"
--   pc 56    "Random"
--   pc 57    "IsServer"
--   pc 58    "The metatable is locked"
--   pc 59    "function"
--   pc 62    "<table#6>"
--   pc 64    "Scale"
--   pc 65    "Name"
--   pc 67    "Axis"
--   pc 70    "FromName"
--   pc 70    "<table#7>"
--   pc 71    "<table#8>"
--   pc 76    "FromAxis"
--   pc 77    "<table#9>"
--   pc 80    "<table#10>"
--   pc 86    "<f"
--   pc 91    "tonumber"
--   pc 91    "<table#3>"
--   pc 93    "<table#4>"
--   pc 94    "<table#5>"
--   pc 97    "Vector2"
--   pc 97    "wrap"
--   pc 99    "NextUnitVector"
--   pc 99    "SetControlPoints"
--   pc 102   "Instance"
--   pc 103   "GetChildren"
--   pc 104   "FromValue"
--   pc 543   "<table#14>"
--   pc 546   "Connected"
--   pc 548   "<table#15>"
--   pc 680   "pcall"
--   pc 681   "input.lua:161: attempt to get length of a thread value"
--   pc 682   "find"
--   pc 685   "<table#12>"
--   pc 1095  "\n\t\t\t\t .@%?"
--   pc 1096  "task"
--   pc 2250  "nfcnormalize"
--   pc 2910  "bnot"
--   pc 2910  "spawn"
--   pc 2912  "fromEulerAnglesXYZ"
--   pc 2912  "Enum"
--   pc 2914  "<table#13>"
--   pc 3008  "len"
--   pc 3348  "defer"
--   pc 3348  "slnaf"
--   pc 3350  "<table#11>"
--   pc 3352  "match"
--   pc 9766  "StarterPlayer"
--   pc 9768  ">I4"
--   pc 9770  "Shuffle"
--   pc 9770  "vector"
--   pc 9772  "Parent"
--   pc 9774  "Clone"
--   pc 9785  "GetTangentOnCurve"
--   pc 9787  "FuzzyEq"
--   pc 9787  "__index"
--   pc 9787  "Destroy"
--   pc 9789  "create"
--   pc 9791  "Unit"
--   pc 9791  "string"
--   pc 9792  "wait"
--   pc 9792  "IsClient"

[pc=1 op=72 L1] r1 = pack(program arguments from 1 on)
    -- packed: "<table#1>"
    -- pool consts: R="userdata", K="nil", u="userdata"
    -- regs: 1: nil -> "<table#1>"
[pc=2 op=12 L1] r97, r98 = r101, r29
    -- values: r97 = nil ; r98 = nil
    -- pool consts: K="new"
[pc=3 op=5 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: K="nil", u="Min"
[pc=4 op=52 L1] r52 = r99   -- value: nil
    -- pool consts: R="Destroying", K="[C]", u="nil"
[pc=5 op=66 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: u="nil", c="[C]"
[pc=5 op=52 L1] r49 = r92   -- value: nil
    -- pool consts: u="nil", c="[C]"
[pc=6 op=66 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: R="char", K="byte"
[pc=6 op=12 L1] r100, r101 = r8, r32
    -- values: r100 = nil ; r101 = nil
    -- pool consts: R="char", K="byte"
[pc=7 op=67 L1] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: R="nil", u="nil"
[pc=8 op=5 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: K="nil", u="Min"
[pc=9 op=0 L1] r66 = r9783   -- value: 9783
    -- pool consts: R="nil", u="nil", c="nil"
    -- regs: 66: nil -> 9783
[pc=10 op=68 L1] pc = 10 + 1   -- jump -> 11
    -- pool consts: K="nil", u="nil", c="Folder"
[pc=11 op=37 L1] pc = r66 (= 9783) + 1   -- computed jump -> 9784
    -- pool consts: R="nil", u="nil"
[pc=9784 op=5 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: K="nil", u="Min"
[pc=9785 op=12 L1] r102, r103 = r49, r20
    -- values: r102 = nil ; r103 = nil
    -- pool consts: R="GetTangentOnCurve"
[pc=9786 op=5 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: K="nil", u="Min"
[pc=9787 op=12 L1] r104, r105 = r27, r25
    -- values: r104 = nil ; r105 = nil
    -- pool consts: R="FuzzyEq", K="__index", u="Destroy"
[pc=9788 op=52 L1] r28 = r85   -- value: nil
    -- pool consts: R="X", u="nil", c="[C]"
[pc=9789 op=52 L1] r61 = r106   -- value: nil
    -- pool consts: R="create", u="nil", c="[C]"
[pc=9790 op=66 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: u="nil", c="[C]"
[pc=9790 op=52 L1] r65 = r87   -- value: nil
    -- pool consts: u="nil", c="[C]"
[pc=9791 op=12 L1] r107, r108 = r55, r15
    -- values: r107 = nil ; r108 = nil
    -- pool consts: R="Unit", K="string"
[pc=9792 op=66 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: R="wait", K="IsClient", u="nil"
[pc=9792 op=52 L1] r71 = r109   -- value: nil
    -- pool consts: R="wait", K="IsClient", u="nil"
[pc=9793 op=0 L1] r66 = r22   -- value: 22
    -- pool consts: u="nil", c="nil"
    -- regs: 66: 9783 -> 22
[pc=9794 op=68 L1] pc = 10 + 1   -- jump -> 11
    -- pool consts: K="nil", u="nil", c="Folder"
[pc=11 op=37 L1] pc = r66 (= 22) + 1   -- computed jump -> 23
    -- pool consts: R="nil", u="nil"
[pc=23 op=12 L1] r111, r112 = r84, r8
    -- values: r111 = nil ; r112 = nil
    -- pool consts: K="FromNormalId", u="byte"
[pc=24 op=52 L1] r62 = r65   -- value: nil
    -- pool consts: K="GetService", u="nil", c="[C]"
[pc=25 op=52 L1] r29 = r113   -- value: nil
    -- pool consts: R="NormalId", u="nil", c="[C]"
[pc=26 op=66 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: R="IsStudio", u="nil", c="[C]"
[pc=26 op=52 L1] r122 = r115   -- value: nil
    -- pool consts: R="IsStudio", u="nil", c="[C]"
[pc=27 op=5 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: K="nil", u="Min"
[pc=28 op=52 L1] r16 = r67   -- value: nil
    -- pool consts: R="Disconnect", K="EnumType", u="nil"
[pc=29 op=66 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: R="nil", K="GetAsync"
[pc=29 op=12 L1] r116, r117 = r14, r40
    -- values: r116 = nil ; r117 = nil
    -- pool consts: R="nil", K="GetAsync"
[pc=30 op=52 L1] r71 = r84   -- value: nil
    -- pool consts: R="FromNormalId", K="IsClient", u="nil"
[pc=31 op=52 L1] r10 = r118   -- value: nil
    -- pool consts: R="IsA", u="nil", c="[C]"
[pc=32 op=52 L1] r25 = r58   -- value: nil
    -- pool consts: R="nil", K="Destroy", u="nil"
[pc=33 op=67 L1] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: R="nil", K="NextInteger", u="nil"
[pc=34 op=0 L1] r66 = r35   -- value: 35
    -- pool consts: R="NextInteger", u="nil", c="nil"
    -- regs: 66: 22 -> 35
[pc=35 op=68 L1] pc = 10 + 1   -- jump -> 11
    -- pool consts: K="nil", u="nil", c="Folder"
[pc=11 op=37 L1] pc = r66 (= 35) + 1   -- computed jump -> 36
    -- pool consts: R="nil", u="nil"
[pc=36 op=66 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: R="suspended", u="nil", c="[C]"
[pc=36 op=52 L1] r11 = r76   -- value: nil
    -- pool consts: R="suspended", u="nil", c="[C]"
[pc=37 op=52 L1] r70 = r94   -- value: nil
    -- pool consts: R="<I4", K="cancel", u="nil"
[pc=38 op=52 L1] r72 = r93   -- value: nil
    -- pool consts: R="Y", u="nil", c="[C]"
[pc=39 op=66 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: K="utf8"
[pc=39 op=12 L1] r95, r96 = r39, r30
    -- values: r95 = nil ; r96 = nil
    -- pool consts: K="utf8"
[pc=40 op=52 L1] r45 = r53   -- value: nil
    -- pool consts: K="PostAsync", u="nil", c="[C]"
[pc=41 op=52 L1] r32 = r55   -- value: nil
    -- pool consts: R="string", u="nil", c="[C]"
[pc=42 op=52 L1] r13 = r54   -- value: nil
    -- pool consts: u="nil", c="[C]"
[pc=43 op=52 L1] r121 = r119   -- value: nil
    -- pool consts: R="delay", u="nil", c="[C]"
[pc=44 op=21 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: K="Disconnect", u="PostAsync"
[pc=45 op=52 L1] r12 = r52   -- value: nil
    -- pool consts: R="[C]", u="nil", c="[C]"
[pc=46 op=5 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: K="nil", u="Min"
[pc=47 op=0 L1] r66 = r9765   -- value: 9765
    -- pool consts: R="nil", u="nil", c="nil"
    -- regs: 66: 35 -> 9765
[pc=48 op=68 L1] pc = 10 + 1   -- jump -> 11
    -- pool consts: K="nil", u="nil", c="Folder"
[pc=11 op=37 L1] pc = r66 (= 9765) + 1   -- computed jump -> 9766
    -- pool consts: R="nil", u="nil"
[pc=9766 op=66 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: R="StarterPlayer", u="Folder"
[pc=9766 op=12 L1] r120, r121 = r32, r68
    -- values: r120 = nil ; r121 = nil
    -- pool consts: R="StarterPlayer", u="Folder"
[pc=9767 op=5 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: K="nil", u="Min"
[pc=9768 op=12 L1] r122, r123 = r40, r83
    -- values: r122 = nil ; r123 = nil
    -- pool consts: u=">I4"
[pc=9769 op=5 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: K="nil", u="Min"
[pc=9770 op=12 L1] r124, r125 = r49, r4
    -- values: r124 = nil ; r125 = nil
    -- pool consts: R="Shuffle", u="vector"
[pc=9771 op=21 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: K="Disconnect", u="PostAsync"
[pc=9772 op=52 L1] r50 = r126   -- value: nil
    -- pool consts: R="Parent", u="nil", c="[C]"
[pc=9773 op=66 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: R="IsClient", u="nil", c="[C]"
[pc=9773 op=52 L1] r13 = r71   -- value: nil
    -- pool consts: R="IsClient", u="nil", c="[C]"
[pc=9774 op=12 L1] r127, r128 = r33, r6
    -- values: r127 = nil ; r128 = nil
    -- pool consts: K="Clone"
[pc=9775 op=5 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: K="nil", u="Min"
[pc=9776 op=5 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: K="nil", u="Min"
[pc=9777 op=21 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: K="Disconnect", u="PostAsync"
[pc=9778 op=21 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: K="Disconnect", u="PostAsync"
[pc=9779 op=52 L1] r70 = r83   -- value: nil
    -- pool consts: R=">I4", K="cancel", u="nil"
[pc=9780 op=55 L1] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: R="nil", u="nil"
[pc=9781 op=21 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: K="Disconnect", u="PostAsync"
[pc=9782 op=0 L1] r66 = r48   -- value: 48
    -- pool consts: u="nil", c="nil"
    -- regs: 66: 9765 -> 48
[pc=9783 op=68 L1] pc = 10 + 1   -- jump -> 11
    -- pool consts: K="nil", u="nil", c="Folder"
[pc=11 op=37 L1] pc = r66 (= 48) + 1   -- computed jump -> 49
    -- pool consts: R="nil", u="nil"
[pc=49 op=52 L1] r27 = r82   -- value: nil
    -- pool consts: K="__index", u="nil", c="[C]"
[pc=50 op=66 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: R="close", K=">f", u="table"
[pc=50 op=12 L1] r129, r130 = r90, r23
    -- values: r129 = nil ; r130 = nil
    -- pool consts: R="close", K=">f", u="table"
[pc=51 op=12 L1] r131, r132 = r74, r62
    -- values: r131 = nil ; r132 = nil
    -- pool consts: R="nil", u="GetService"
[pc=52 op=50 L1] r57 = pack(r58 .. r57)  -- n=0
    -- packed: "<table#2>"
    -- pool consts: K="nil"
    -- regs: 57: nil -> "<table#2>"
[pc=53 op=66 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: u="nil", c="nil"
[pc=53 op=0 L1] r61 = r2   -- value: 2
    -- pool consts: u="nil", c="nil"
    -- regs: 61: nil -> 2
[pc=54 op=52 L1] r35 = r26   -- value: nil
    -- pool consts: K="NextInteger", u="nil", c="[C]"
[pc=55 op=12 L1] r2, r3 = r31, r4
    -- values: r2 = nil ; r3 = nil
    -- pool consts: K="GetTangentOnCurveArcLength", u="vector"
[pc=56 op=12 L1] r4, r5 = r89, r68
    -- values: r4 = nil ; r5 = nil
    -- pool consts: R="vector", K="Random", u="Folder"
[pc=57 op=12 L1] r6, r7 = r18, r22
    -- values: r6 = nil ; r7 = nil
    -- pool consts: K="IsServer"
[pc=58 op=80 L1] TF = 211 ; pc = 96 + 1   -- MODE SWITCH -> loop 211
    -- pool consts: R="nil", K="The metatable is locked", c="J"
[pc=97 op=80 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: R="Vector2", u="table", c="wrap"
[pc=98 op=80 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: R="Vector2", u="table", c="wrap"
[pc=99 op=9 L2] r8, r9 = r63, r72
    -- values: r8 = nil ; r9 = nil
    -- pool consts: K="NextUnitVector", u="SetControlPoints", c="byte"
[pc=100 op=80 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: R="Vector2", u="table", c="wrap"
[pc=101 op=9 L2] r10, r11 = r36, r60
    -- values: r10 = nil ; r11 = nil
    -- pool consts: R="f", K="NextUnitVector"
[pc=102 op=9 L2] r12, r13 = r51, r24
    -- values: r12 = nil ; r13 = nil
    -- pool consts: K="NextUnitVector", u="Instance"
[pc=103 op=33 L2] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: R="GetChildren", K="NextUnitVector", c="GetAsync"
[pc=103 op=9 L2] r14, r15 = r38, r73
    -- values: r14 = nil ; r15 = nil
    -- pool consts: R="GetChildren", K="NextUnitVector", c="GetAsync"
[pc=104 op=9 L2] r17, r18 = r90, r91
    -- values: r17 = nil ; r18 = nil
    -- pool consts: K="NextUnitVector", u=">f", c="FromValue"
[pc=105 op=33 L2] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: R="Z", K="NextUnitVector", u=">f"
[pc=105 op=9 L2] r19, r20 = r90, r64
    -- values: r19 = nil ; r20 = nil
    -- pool consts: R="Z", K="NextUnitVector", u=">f"
[pc=106 op=52 L2] r66 = 85   -- imm
    -- pool consts: R="nil", K="[C]", c="X"
    -- regs: 66: 48 -> 85
[pc=107 op=49 L2] pc = 15 + 1   -- jump -> 16
    -- pool consts: R="nil", u="nil"
[pc=16 op=35 L2] pc = r66 (= 85) + 1   -- computed jump -> 86
    -- pool consts: K="NextInteger", u="nil", c="nil"
[pc=86 op=9 L2] r21, r22 = r36, r27
    -- values: r21 = nil ; r22 = nil
    -- pool consts: R="__index", K="NextUnitVector", c="<f"
[pc=87 op=80 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: R="Vector2", u="table", c="wrap"
[pc=88 op=9 L2] r23, r24 = r56, r49
    -- values: r23 = nil ; r24 = nil
    -- pool consts: K="NextUnitVector", c="table"
[pc=89 op=13 L2] r25 = r59   -- value: nil
    -- pool consts: R="Destroy", u="nil"
[pc=90 op=33 L2] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: R="PostAsync", K="NextUnitVector", c="__index"
[pc=90 op=9 L2] r27, r28 = r32, r45
    -- values: r27 = nil ; r28 = nil
    -- pool consts: R="PostAsync", K="NextUnitVector", c="__index"
[pc=91 op=4 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: R="[C]", u="tonumber", c="<table#3>"
[pc=92 op=33 L2] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: u="nil", c=">f"
[pc=92 op=13 L2] r29 = r90   -- value: nil
    -- pool consts: u="nil", c=">f"
[pc=93 op=4 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: R="[C]", u="tonumber", c="<table#4>"
[pc=94 op=4 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: R="[C]", u="tonumber", c="<table#5>"
[pc=95 op=52 L2] r66 = 58   -- imm
    -- pool consts: R="nil", K="[C]", c="nil"
    -- regs: 66: 85 -> 58
[pc=96 op=49 L2] pc = 15 + 1   -- jump -> 16
    -- pool consts: R="nil", u="nil"
[pc=16 op=35 L2] pc = r66 (= 58) + 1   -- computed jump -> 59
    -- pool consts: K="NextInteger", u="nil", c="nil"
[pc=59 op=9 L2] r59, r60 = r78, r49
    -- values: r59 = nil ; r60 = nil
    -- pool consts: K="NextUnitVector", u="function"
[pc=60 op=33 L2] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: R="EnumType", u="nil", c="Folder"
[pc=60 op=13 L2] r16 = r68   -- value: nil
    -- pool consts: R="EnumType", u="nil", c="Folder"
[pc=61 op=13 L2] r77 = r33   -- value: nil
    -- pool consts: u="nil", c="Clone"
[pc=62 op=4 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: R="[C]", u="tonumber", c="<table#6>"
[pc=63 op=13 L2] r63 = r56   -- value: nil
    -- pool consts: R="SetControlPoints", u="nil"
[pc=64 op=13 L2] r133 = r34   -- value: nil
    -- pool consts: u="nil", c="Scale"
[pc=65 op=13 L2] r74 = r69   -- value: nil
    -- pool consts: u="nil", c="Name"
[pc=66 op=13 L2] r78 = r69   -- value: nil
    -- pool consts: R="function", u="nil", c="Name"
[pc=67 op=13 L2] r86 = r33   -- value: nil
    -- pool consts: R="Axis", u="nil", c="Clone"
[pc=68 op=80 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: R="Vector2", u="table", c="wrap"
[pc=69 op=13 L2] r62 = r72   -- value: nil
    -- pool consts: R="GetService", u="nil"
[pc=70 op=13 L2] r81 = r44   -- value: nil
    -- pool consts: R="FromName", u="nil", c="<table#7>"
[pc=71 op=4 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: R="[C]", u="tonumber", c="<table#8>"
[pc=72 op=13 L2] r56 = r91   -- value: nil
    -- pool consts: u="nil"
[pc=73 op=52 L2] r66 = 74   -- imm
    -- pool consts: R="nil", K="[C]"
    -- regs: 66: 58 -> 74
[pc=74 op=49 L2] pc = 15 + 1   -- jump -> 16
    -- pool consts: R="nil", u="nil"
[pc=16 op=35 L2] pc = r66 (= 74) + 1   -- computed jump -> 75
    -- pool consts: K="NextInteger", u="nil", c="nil"
[pc=75 op=13 L2] r80 = r36   -- value: nil
    -- pool consts: R="J", u="nil"
[pc=76 op=13 L2] r75 = r33   -- value: nil
    -- pool consts: R="FromAxis", u="nil", c="Clone"
[pc=77 op=4 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: R="[C]", u="tonumber", c="<table#9>"
[pc=78 op=33 L2] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: R="GetChildren", u="nil"
[pc=78 op=13 L2] r73 = r32   -- value: nil
    -- pool consts: R="GetChildren", u="nil"
[pc=79 op=13 L2] r70 = r32   -- value: nil
    -- pool consts: R="cancel", u="nil"
[pc=80 op=4 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: R="[C]", u="tonumber", c="<table#10>"
[pc=81 op=33 L2] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: R=">f", K="NextUnitVector", c="Folder"
[pc=81 op=9 L2] r68, r69 = r36, r90
    -- values: r68 = nil ; r69 = nil
    -- pool consts: R=">f", K="NextUnitVector", c="Folder"
[pc=82 op=60 L2] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: R="Unit", u="nil", c="nil"
[pc=83 op=80 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: R="Vector2", u="table", c="wrap"
[pc=84 op=52 L2] r66 = 3343   -- imm
    -- pool consts: R="nil", K="[C]", c="nil"
    -- regs: 66: 74 -> 3343
[pc=85 op=49 L2] pc = 15 + 1   -- jump -> 16
    -- pool consts: R="nil", u="nil"
[pc=16 op=35 L2] pc = r66 (= 3343) + 1   -- computed jump -> 3344
    -- pool consts: K="NextInteger", u="nil", c="nil"
[pc=3344 op=80 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: R="Vector2", u="table", c="wrap"
[pc=3345 op=13 L2] r91 = r37   -- value: nil
    -- pool consts: u="nil"
[pc=3346 op=9 L2] r89, r90 = r50, r39
    -- values: r89 = nil ; r90 = nil
    -- pool consts: R="utf8", K="NextUnitVector", c="Random"
[pc=3347 op=80 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: R="Vector2", u="table", c="wrap"
[pc=3348 op=33 L2] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: K="NextUnitVector", u="defer", c="slnaf"
[pc=3348 op=9 L2] r134, r135 = r46, r32
    -- values: r134 = nil ; r135 = nil
    -- pool consts: K="NextUnitVector", u="defer", c="slnaf"
[pc=3349 op=9 L2] r137, r138 = r48, r42
    -- values: r137 = nil ; r138 = nil
    -- pool consts: K="NextUnitVector"
[pc=3350 op=33 L2] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: R="<table#11>", K="NextUnitVector", u="utf8"
[pc=3350 op=9 L2] r139, r140 = r39, r44
    -- values: r139 = nil ; r140 = nil
    -- pool consts: R="<table#11>", K="NextUnitVector", u="utf8"
[pc=3351 op=9 L2] r141, r142 = r30, r45
    -- values: r141 = nil ; r142 = nil
    -- pool consts: R="PostAsync", K="NextUnitVector", c="nil"
[pc=3352 op=52 L2] r66 = 678   -- imm
    -- pool consts: R="nil", K="[C]", c="match"
    -- regs: 66: 3343 -> 678
[pc=3353 op=49 L2] pc = 15 + 1   -- jump -> 16
    -- pool consts: R="nil", u="nil"
[pc=16 op=35 L2] pc = r66 (= 678) + 1   -- computed jump -> 679
    -- pool consts: K="NextInteger", u="nil", c="nil"
[pc=679 op=9 L2] r143, r144 = r37, r51
    -- values: r143 = nil ; r144 = nil
    -- pool consts: R="Instance", K="NextUnitVector", c="nil"
[pc=680 op=9 L2] r145, r146 = r46, r37
    -- values: r145 = nil ; r146 = nil
    -- pool consts: K="NextUnitVector", u="defer", c="pcall"
[pc=681 op=33 L2] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: R="NextInteger", K="NextUnitVector", c="input.lua:161: attempt to get length of a thread value"
[pc=681 op=9 L2] r147, r148 = r42, r35
    -- values: r147 = nil ; r148 = nil
    -- pool consts: R="NextInteger", K="NextUnitVector", c="input.lua:161: attempt to get length of a thread value"
[pc=682 op=9 L2] r149, r150 = r64, r37
    -- values: r149 = nil ; r150 = nil
    -- pool consts: K="NextUnitVector", u="Z", c="find"
[pc=683 op=80 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: R="Vector2", u="table", c="wrap"
[pc=684 op=80 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: R="Vector2", u="table", c="wrap"
[pc=685 op=4 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: R="[C]", u="tonumber", c="<table#12>"
[pc=686 op=9 L2] r151, r152 = r34, r45
    -- values: r151 = nil ; r152 = nil
    -- pool consts: R="PostAsync", K="NextUnitVector", u="Scale"
[pc=687 op=39 L2] TF = 67 ; pc = 2905 + 1   -- MODE SWITCH -> loop L3
    -- pool consts: R="nil", K="utf8", u="nil"
[pc=2906 op=60 L3] r153, r154 = r32, r45
    -- values: r153 = nil ; r154 = nil
    -- pool consts: R="PostAsync", c="f"
[pc=2907 op=113 L3] r72 = r48   -- value: nil
    -- pool consts: K="nil", c="NormalId"
[pc=2908 op=113 L3] r64 = r35   -- value: nil
    -- pool consts: R="Z", K="nil", u="NextInteger"
[pc=2909 op=144 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: K="nil"
[pc=2910 op=60 L3] r155, r156 = r43, r48
    -- values: r155 = nil ; r156 = nil
    -- pool consts: K="bnot", u="spawn", c="f"
[pc=2911 op=60 L3] r157, r158 = r49, r4
    -- values: r157 = nil ; r158 = nil
    -- pool consts: R="vector", K="nil", c="f"
[pc=2912 op=60 L3] r159, r160 = r5, r6
    -- values: r159 = nil ; r160 = nil
    -- pool consts: K="fromEulerAnglesXYZ", u="Enum", c="f"
[pc=2913 op=144 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: K="nil"
[pc=2914 op=60 L3] r161, r162 = r7, r8
    -- values: r161 = nil ; r162 = nil
    -- pool consts: R="byte", K="<table#13>", c="f"
[pc=2915 op=50 L3] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: u="NextUnitVector", c="f"
[pc=2915 op=60 L3] r163, r164 = r9, r10
    -- values: r163 = nil ; r164 = nil
    -- pool consts: u="NextUnitVector", c="f"
[pc=2916 op=144 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: K="nil"
[pc=2917 op=68 L3] r66 = 537   -- imm
    -- pool consts: K="nil", u="nil", c="Folder"
    -- regs: 66: 678 -> 537
[pc=2918 op=43 L3] pc = 16 + 1   -- jump -> 17
    -- pool consts: R="nil", K="nil", u="EnumType"
[pc=17 op=57 L3] pc = r66 (= 537) + 1   -- computed jump -> 538
    -- pool consts: R="nil", u="nil"
[pc=538 op=144 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: K="nil"
[pc=539 op=50 L3] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: c="f"
[pc=539 op=60 L3] r165, r166 = r11, r12
    -- values: r165 = nil ; r166 = nil
    -- pool consts: c="f"
[pc=540 op=144 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: K="nil"
[pc=541 op=60 L3] r167, r168 = r13, r14
    -- values: r167 = nil ; r168 = nil
    -- pool consts: R="GetAsync", K="nil", c="f"
[pc=542 op=60 L3] r169, r170 = r15, r17
    -- values: r169 = nil ; r170 = nil
    -- pool consts: R="FromValue", c="f"
[pc=543 op=60 L3] r171, r172 = r18, r19
    -- values: r171 = nil ; r172 = nil
    -- pool consts: K="<table#14>", u="IsServer", c="f"
[pc=544 op=60 L3] r173, r174 = r20, r21
    -- values: r173 = nil ; r174 = nil
    -- pool consts: R="<f", c="f"
[pc=545 op=144 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: K="nil"
[pc=546 op=113 L3] r88 = r22   -- value: nil
    -- pool consts: R="Connected", K="nil", c="NormalId"
[pc=547 op=144 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: K="nil"
[pc=548 op=60 L3] r175, r176 = r23, r24
    -- values: r175 = nil ; r176 = nil
    -- pool consts: K="<table#15>", u="table", c="f"
[pc=549 op=68 L3] r66 = 2385   -- imm
    -- pool consts: K="nil", u="nil", c="Folder"
    -- regs: 66: 537 -> 2385
[pc=550 op=43 L3] pc = 16 + 1   -- jump -> 17
    -- pool consts: R="nil", K="nil", u="EnumType"
[pc=17 op=57 L3] pc = r66 (= 2385) + 1   -- computed jump -> 2386
    -- pool consts: R="nil", u="nil"
[pc=2386 op=50 L3] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: R="__index", K="a", u="Destroy"
[pc=2386 op=60 L3] r177, r178 = r25, r27
    -- values: r177 = nil ; r178 = nil
    -- pool consts: R="__index", K="a", u="Destroy"
[pc=2387 op=144 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: K="nil"
[pc=2388 op=60 L3] r179, r180 = r28, r29
    -- values: r179 = nil ; r180 = nil
    -- pool consts: c="f"
[pc=2389 op=144 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: K="nil"
[pc=2390 op=144 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: K="nil"
[pc=2391 op=91 L3] if r61 (= 2) <= 137 then continue else pc = 4017 + 1   -- fell through
    -- pool consts: u="nil"
[pc=2392 op=43 L3] pc = 3025 + 1   -- jump -> 3026
    -- pool consts: R="nil", K="nil", u="nil"
[pc=3026 op=68 L3] r66 = 2279   -- imm
    -- pool consts: K="nil", u="nil", c="Folder"
    -- regs: 66: 2385 -> 2279
[pc=3027 op=43 L3] pc = 16 + 1   -- jump -> 17
    -- pool consts: R="nil", K="nil", u="EnumType"
[pc=17 op=57 L3] pc = r66 (= 2279) + 1   -- computed jump -> 2280
    -- pool consts: R="nil", u="nil"
[pc=2280 op=23 L3] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: K="nil", u="nil"
[pc=2281 op=50 L3] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: K="Folder", u="nil"
[pc=2281 op=91 L3] if r61 (= 2) <= 68 then continue else pc = 1598 + 1   -- fell through
    -- pool consts: K="Folder", u="nil"
[pc=2282 op=43 L3] pc = 5744 + 1   -- jump -> 5745
    -- pool consts: R="nil", K="nil", u="nil"
[pc=5745 op=68 L3] r66 = 8858   -- imm
    -- pool consts: K="nil", u="nil", c="Folder"
    -- regs: 66: 2279 -> 8858
[pc=5746 op=43 L3] pc = 16 + 1   -- jump -> 17
    -- pool consts: R="nil", K="nil", u="EnumType"
[pc=17 op=57 L3] pc = r66 (= 8858) + 1   -- computed jump -> 8859
    -- pool consts: R="nil", u="nil"
[pc=8859 op=68 L3] r66 = 3027   -- imm
    -- pool consts: K="nil", u="nil", c="Folder"
    -- regs: 66: 8858 -> 3027
[pc=8860 op=50 L3] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: R="nil", K="nil", u="EnumType"
[pc=8860 op=43 L3] pc = 16 + 1   -- jump -> 17
    -- pool consts: R="nil", K="nil", u="EnumType"
[pc=17 op=57 L3] pc = r66 (= 3027) + 1   -- computed jump -> 3028
    -- pool consts: R="nil", u="nil"
[pc=3028 op=144 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: K="nil"
[pc=3029 op=91 L3] if r61 (= 2) <= 33 then continue else pc = 1065 + 1   -- fell through
    -- pool consts: K="Clone", u="nil"
[pc=3030 op=43 L3] pc = 9763 + 1   -- jump -> 9764
    -- pool consts: R="nil", K="nil", u="nil"
[pc=9764 op=68 L3] r66 = 7337   -- imm
    -- pool consts: K="nil", u="nil", c="Folder"
    -- regs: 66: 3027 -> 7337
[pc=9765 op=43 L3] pc = 16 + 1   -- jump -> 17
    -- pool consts: R="nil", K="nil", u="EnumType"
[pc=17 op=57 L3] pc = r66 (= 7337) + 1   -- computed jump -> 7338
    -- pool consts: R="nil", u="nil"
[pc=7338 op=91 L3] if r61 (= 2) <= 16 then continue else pc = 5533 + 1   -- fell through
    -- pool consts: K="EnumType", u="nil"
[pc=7339 op=43 L3] pc = 2311 + 1   -- jump -> 2312
    -- pool consts: R="nil", K="nil", u="nil"
[pc=2312 op=68 L3] r66 = 6994   -- imm
    -- pool consts: K="nil", u="nil", c="Folder"
    -- regs: 66: 7337 -> 6994
[pc=2313 op=43 L3] pc = 16 + 1   -- jump -> 17
    -- pool consts: R="nil", K="nil", u="EnumType"
[pc=17 op=57 L3] pc = r66 (= 6994) + 1   -- computed jump -> 6995
    -- pool consts: R="nil", u="nil"
[pc=6995 op=144 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: K="nil"
[pc=6996 op=144 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: K="nil"
[pc=6997 op=91 L3] if r61 (= 2) <= 7 then continue else pc = 4005 + 1   -- fell through
    -- pool consts: u="nil"
[pc=6998 op=43 L3] pc = 2247 + 1   -- jump -> 2248
    -- pool consts: R="nil", K="nil", u="nil"
[pc=2248 op=68 L3] r66 = 2249   -- imm
    -- pool consts: K="nil", u="nil", c="Folder"
    -- regs: 66: 6994 -> 2249
[pc=2249 op=43 L3] pc = 16 + 1   -- jump -> 17
    -- pool consts: R="nil", K="nil", u="EnumType"
[pc=17 op=57 L3] pc = r66 (= 2249) + 1   -- computed jump -> 2250
    -- pool consts: R="nil", u="nil"
[pc=2250 op=91 L3] if r61 (= 2) <= 3 then continue else pc = 2282 + 1   -- fell through
    -- pool consts: K="nfcnormalize", u="nil"
[pc=2251 op=43 L3] pc = 3124 + 1   -- jump -> 3125
    -- pool consts: R="nil", K="nil", u="nil"
[pc=3125 op=68 L3] r66 = 870   -- imm
    -- pool consts: K="nil", u="nil", c="Folder"
    -- regs: 66: 2249 -> 870
[pc=3126 op=43 L3] pc = 16 + 1   -- jump -> 17
    -- pool consts: R="nil", K="nil", u="EnumType"
[pc=17 op=57 L3] pc = r66 (= 870) + 1   -- computed jump -> 871
    -- pool consts: R="nil", u="nil"
[pc=871 op=144 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: K="nil"
[pc=872 op=144 L3] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: K="nil"
[pc=873 op=91 L3] if r61 (= 2) <= 1 then continue else pc = 3006 + 1   -- jumped to 3007
    -- pool consts: K="userdata", u="nil"
[pc=3007 op=27 L3] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: R="EnumType", K="nil", u="nil"
[pc=3008 op=27 L3] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: R="len", K="nil", u="nil"
[pc=3009 op=91 L3] if r61 (= 2) <= 2 then continue else pc = 9036 + 1   -- fell through
    -- pool consts: u="nil"
[pc=3010 op=43 L3] pc = 1780 + 1   -- jump -> 1781
    -- pool consts: R="nil", K="nil", u="nil"
[pc=1781 op=68 L3] r66 = 1093   -- imm
    -- pool consts: K="nil", u="nil", c="Folder"
    -- regs: 66: 870 -> 1093
[pc=1782 op=43 L3] pc = 16 + 1   -- jump -> 17
    -- pool consts: R="nil", K="nil", u="EnumType"
[pc=17 op=57 L3] pc = r66 (= 1093) + 1   -- computed jump -> 1094
    -- pool consts: R="nil", u="nil"
[pc=1094 op=72 L3] r2 = bxor(nil, nil)
    -- regs: 2: nil -> 228174871
[pc=1095 op=145 L3] machine["G"] = "\n\t\t\t\t .@%?"
    -- pool consts: R="nil", K="\n\t\t\t\t .@%?", u="G"
[pc=1096 op=87 L3] r59 = machine["task"]   -- value: nil
    -- pool consts: R="nil", K="task"
[pc=1097 op=27 L3] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: R="NextInteger", K="nil", u="nil"
[pc=1098 op=68 L3] r66 = 1099   -- imm
    -- pool consts: K="nil", u="nil", c="Folder"
    -- regs: 66: 1093 -> 1099
[pc=1099 op=43 L3] pc = 16 + 1   -- jump -> 17
    -- pool consts: R="nil", K="nil", u="EnumType"
[pc=17 op=57 L3] pc = r66 (= 1099) + 1   -- computed jump -> 1100
    -- pool consts: R="nil", u="nil"
[pc=1100 op=134 L3] r60 = r59.cancel   -- value: nil
    -- pool consts: R="f", K="cancel", c="slnaf"
