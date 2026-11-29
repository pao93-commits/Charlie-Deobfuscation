-- devirtualized executed prefix of af47cc614d349e10 (v15.2 family B program VM)
-- 132 executed steps over 110 unique pcs; modes (in order of first entry): tf=2, tf=3
-- honest stop: r58 = task.cancel -- task is nil in the CLI sandbox (anti-tamper boundary; LESSONS 24)
-- ground truth: per-step probes (pc/op/TF + register snapshots) + post-stop operand dump; jump targets resolved from the trace itself

-- DECODED PROGRAM STRING CONSTANTS (64 unique, h-column of the operand arrays):
--   pc 2     "NormalId"
--   pc 8     "table"
--   pc 8     "<table#10>"
--   pc 9     "NextNumber"
--   pc 11    "NextUnitVector"
--   pc 12    "NextInteger"
--   pc 13    "Scale"
--   pc 15    "<table#11>"
--   pc 20    "cancel"
--   pc 21    "<table#5>"
--   pc 22    "ScreenGui"
--   pc 25    "traceback"
--   pc 26    "<table#6>"
--   pc 30    "Enum"
--   pc 31    "Parent"
--   pc 31    "<I4"
--   pc 32    "<table#12>"
--   pc 38    "GetTangentOnCurve"
--   pc 40    "<table#7>"
--   pc 41    "<table#8>"
--   pc 42    "new"
--   pc 43    "IsA"
--   pc 45    "len"
--   pc 47    "char"
--   pc 49    "Connect"
--   pc 49    "offset"
--   pc 50    "userdata"
--   pc 51    "Value"
--   pc 56    "FuzzyEq"
--   pc 56    "spawn"
--   pc 58    "FromValue"
--   pc 59    "tostring"
--   pc 60    "<table#9>"
--   pc 66    "<table#13>"
--   pc 68    "Magnitude"
--   pc 69    "Name"
--   pc 70    "Sign"
--   pc 71    "nil"
--   pc 71    "The metatable is locked"
--   pc 71    "IsClient"
--   pc 72    "<table#2>"
--   pc 72    "defer"
--   pc 73    ">I4"
--   pc 73    "StarterPlayer"
--   pc 73    "Instance"
--   pc 73    "wait"
--   pc 74    "rshift"
--   pc 74    "Dot"
--   pc 75    "RunService"
--   pc 75    "Path2D"
--   pc 76    "FromAxis"
--   pc 77    "<table#3>"
--   pc 78    "__index"
--   pc 78    "<table#4>"
--   pc 79    "number"
--   pc 79    "EnumType"
--   pc 2276  "Random"
--   pc 2579  "GetService"
--   pc 3218  "\n\t\t\t\t .@%?"
--   pc 3219  "task"
--   pc 3219  "vector"
--   pc 4604  "nfcnormalize"
--   pc 8385  "Unit"
--   pc 9551  "utf8"

[pc=71 op=16 L2] r3 = pack(program arguments from 1 on)
    -- packed: "<table#1>"
    -- pool consts: Z="nil", v="The metatable is locked", B="IsClient"
    -- regs: 3: nil -> "<table#1>"
[pc=72 op=27 L2] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: Z="<table#2>", B="defer"
[pc=73 op=58 L2] r83, r84 = r106, r36
    -- values: r83 = nil ; r84 = nil
    -- pool consts: Z=">I4", w="StarterPlayer", v="Instance"
[pc=74 op=9 L2] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: Z="rshift", w="nil", v="Dot"
[pc=75 op=58 L2] r85, r86 = r113, r114
    -- values: r85 = nil ; r86 = nil
    -- pool consts: w="RunService", v="Path2D", B="wait"
[pc=76 op=25 L2] -- instruction decryptor: decodes this slot in place; re-executes as op 110
    -- pool consts: Z="FromAxis", B="wait"
[pc=76 op=58 L2] r87, r88 = r99, r110
    -- values: r87 = nil ; r88 = nil
    -- pool consts: Z="FromAxis", B="wait"
[pc=77 op=27 L2] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: Z="<table#3>", B="defer"
[pc=78 op=25 L2] -- instruction decryptor: decodes this slot in place; re-executes as op 38
    -- pool consts: Z="__index", w="<table#4>", B="wait"
[pc=78 op=58 L2] r89, r90 = r23, r38
    -- values: r89 = nil ; r90 = nil
    -- pool consts: Z="__index", w="<table#4>", B="wait"
[pc=79 op=80 L2] r60 = 17   -- imm
    -- pool consts: Z="number", w="nil", v="EnumType"
    -- regs: 60: nil -> 17
[pc=80 op=68 L2] pc = 1 + 1   -- jump -> 2
    -- pool consts: Z="The metatable is locked", w="nil", v="nil"
[pc=2 op=82 L2] pc = r60 (= 17) + 1   -- computed jump -> 18
    -- pool consts: Z="nil", w="number", v="nil"
[pc=18 op=9 L2] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: Z="rshift", w="nil", v="Dot"
[pc=19 op=45 L2] r91 = r18   -- value: nil
    -- pool consts: Z="nil", v="nil"
[pc=20 op=45 L2] r61 = r103   -- value: nil
    -- pool consts: Z="cancel", v="nil"
[pc=21 op=27 L2] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: Z="<table#5>", B="defer"
[pc=22 op=45 L2] r92 = r127   -- value: nil
    -- pool consts: w="ScreenGui", v="nil"
[pc=23 op=45 L2] r75 = r56   -- value: nil
    -- pool consts: v="nil"
[pc=24 op=25 L2] -- instruction decryptor: decodes this slot in place; re-executes as op 123
    -- pool consts: w="RunService", B="wait"
[pc=24 op=58 L2] r93, r94 = r113, r123
    -- values: r93 = nil ; r94 = nil
    -- pool consts: w="RunService", B="wait"
[pc=25 op=25 L2] -- instruction decryptor: decodes this slot in place; re-executes as op 56
    -- pool consts: w="StarterPlayer", v="traceback", B="wait"
[pc=25 op=58 L2] r95, r96 = r106, r56
    -- values: r95 = nil ; r96 = nil
    -- pool consts: w="StarterPlayer", v="traceback", B="wait"
[pc=26 op=27 L2] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: Z="<table#6>", B="defer"
[pc=27 op=9 L2] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: Z="rshift", w="nil", v="Dot"
[pc=28 op=80 L2] r60 = 37   -- imm
    -- pool consts: Z="number", w="nil", v="n"
    -- regs: 60: 17 -> 37
[pc=29 op=68 L2] pc = 1 + 1   -- jump -> 2
    -- pool consts: Z="The metatable is locked", w="nil", v="nil"
[pc=2 op=82 L2] pc = r60 (= 37) + 1   -- computed jump -> 38
    -- pool consts: Z="nil", w="number", v="nil"
[pc=38 op=25 L2] -- instruction decryptor: decodes this slot in place; re-executes as op 68
    -- pool consts: w="Q", v="GetTangentOnCurve", B="wait"
[pc=38 op=58 L2] r97, r98 = r69, r68
    -- values: r97 = nil ; r98 = nil
    -- pool consts: w="Q", v="GetTangentOnCurve", B="wait"
[pc=39 op=9 L2] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: Z="rshift", w="nil", v="Dot"
[pc=40 op=58 L2] r99, r100 = r14, r33
    -- values: r99 = nil ; r100 = nil
    -- pool consts: w="<table#7>", B="wait"
[pc=41 op=27 L2] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: Z="<table#8>", B="defer"
[pc=42 op=25 L2] -- instruction decryptor: decodes this slot in place; re-executes as op 17
    -- pool consts: Z="EnumType", w="new", v="nil"
[pc=42 op=45 L2] r76 = r17   -- value: nil
    -- pool consts: Z="EnumType", w="new", v="nil"
[pc=43 op=45 L2] r101 = r119   -- value: nil
    -- pool consts: Z="IsA", v="nil"
[pc=44 op=45 L2] r38 = r112   -- value: nil
    -- pool consts: w="__index", v="nil"
[pc=45 op=45 L2] r102 = r80   -- value: nil
    -- pool consts: w="len", v="nil"
[pc=46 op=9 L2] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: Z="rshift", w="nil", v="Dot"
[pc=47 op=80 L2] r60 = 48   -- imm
    -- pool consts: Z="number", w="nil", v="char"
    -- regs: 60: 37 -> 48
[pc=48 op=68 L2] pc = 1 + 1   -- jump -> 2
    -- pool consts: Z="The metatable is locked", w="nil", v="nil"
[pc=2 op=82 L2] pc = r60 (= 48) + 1   -- computed jump -> 49
    -- pool consts: Z="nil", w="number", v="nil"
[pc=49 op=45 L2] r28 = r62   -- value: nil
    -- pool consts: Z="Connect", w="offset", v="nil"
[pc=50 op=45 L2] r103 = r7   -- value: nil
    -- pool consts: Z="userdata", w="cancel", v="nil"
[pc=51 op=45 L2] r36 = r47   -- value: nil
    -- pool consts: Z="Value", w=">I4", v="nil"
[pc=52 op=58 L2] r104, r105 = r78, r58
    -- values: r104 = nil ; r105 = nil
    -- pool consts: Z="wait", v="C", B="wait"
[pc=53 op=45 L2] r45 = r17   -- value: nil
    -- pool consts: Z="EnumType", v="nil"
[pc=54 op=9 L2] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: Z="rshift", w="nil", v="Dot"
[pc=55 op=45 L2] r106 = r58   -- value: nil
    -- pool consts: Z="wait", w="StarterPlayer", v="nil"
[pc=56 op=45 L2] r46 = r122   -- value: nil
    -- pool consts: Z="FuzzyEq", w="spawn", v="nil"
[pc=57 op=9 L2] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: Z="rshift", w="nil", v="Dot"
[pc=58 op=45 L2] r81 = r29   -- value: nil
    -- pool consts: Z="nil", w="FromValue", v="nil"
[pc=59 op=25 L2] -- instruction decryptor: decodes this slot in place; re-executes as op 56
    -- pool consts: w="nil", v="tostring", B="wait"
[pc=59 op=58 L2] r107, r108 = r29, r56
    -- values: r107 = nil ; r108 = nil
    -- pool consts: w="nil", v="tostring", B="wait"
[pc=60 op=27 L2] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: Z="<table#9>", B="defer"
[pc=61 op=80 L2] r60 = 7   -- imm
    -- pool consts: Z="number", w="nil", v="userdata"
    -- regs: 60: 48 -> 7
[pc=62 op=68 L2] pc = 1 + 1   -- jump -> 2
    -- pool consts: Z="The metatable is locked", w="nil", v="nil"
[pc=2 op=82 L2] pc = r60 (= 7) + 1   -- computed jump -> 8
    -- pool consts: Z="nil", w="number", v="nil"
[pc=8 op=58 L2] r109, r110 = r14, r74
    -- values: r109 = nil ; r110 = nil
    -- pool consts: Z="table", w="<table#10>", B="wait"
[pc=9 op=58 L2] r111, r112 = r53, r17
    -- values: r111 = nil ; r112 = nil
    -- pool consts: Z="EnumType", w="NextNumber", B="wait"
[pc=10 op=9 L2] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: Z="rshift", w="nil", v="Dot"
[pc=11 op=45 L2] r113 = r63   -- value: nil
    -- pool consts: Z="NextUnitVector", w="RunService", v="nil"
[pc=12 op=25 L2] -- instruction decryptor: decodes this slot in place; re-executes as op 121
    -- pool consts: Z="NextInteger", w="NormalId", v="nil"
[pc=12 op=45 L2] r82 = r121   -- value: nil
    -- pool consts: Z="NextInteger", w="NormalId", v="nil"
[pc=13 op=58 L2] r114, r115 = r18, r8
    -- values: r114 = nil ; r115 = nil
    -- pool consts: Z="Scale", w="nil", B="wait"
[pc=14 op=45 L2] r79 = r118   -- value: nil
    -- pool consts: v="nil"
[pc=15 op=27 L2] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: Z="<table#11>", B="defer"
[pc=16 op=80 L2] r60 = 29   -- imm
    -- pool consts: Z="number", w="nil", v="nil"
    -- regs: 60: 7 -> 29
[pc=17 op=68 L2] pc = 1 + 1   -- jump -> 2
    -- pool consts: Z="The metatable is locked", w="nil", v="nil"
[pc=2 op=82 L2] pc = r60 (= 29) + 1   -- computed jump -> 30
    -- pool consts: Z="nil", w="number", v="nil"
[pc=30 op=45 L2] r77 = r35   -- value: nil
    -- pool consts: Z="Enum", v="nil"
[pc=31 op=25 L2] -- instruction decryptor: decodes this slot in place; re-executes as op 47
    -- pool consts: Z="Value", w="Parent", v="<I4"
[pc=31 op=58 L2] r117, r118 = r54, r47
    -- values: r117 = nil ; r118 = nil
    -- pool consts: Z="Value", w="Parent", v="<I4"
[pc=32 op=27 L2] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: Z="<table#12>", B="defer"
[pc=33 op=58 L2] r119, r120 = r30, r2
    -- values: r119 = nil ; r120 = nil
    -- pool consts: v="IsA", B="wait"
[pc=34 op=25 L2] -- instruction decryptor: decodes this slot in place; re-executes as op 58
    -- pool consts: Z="wait", w="nil"
[pc=34 op=80 L2] r58 = 34   -- imm
    -- pool consts: Z="wait", w="nil"
    -- regs: 58: nil -> 34
[pc=35 op=45 L2] r21 = r19   -- value: nil
    -- pool consts: v="nil"
[pc=36 op=80 L2] r60 = 62   -- imm
    -- pool consts: Z="number", w="nil", v="Connect"
    -- regs: 60: 29 -> 62
[pc=37 op=68 L2] pc = 1 + 1   -- jump -> 2
    -- pool consts: Z="The metatable is locked", w="nil", v="nil"
[pc=2 op=82 L2] pc = r60 (= 62) + 1   -- computed jump -> 63
    -- pool consts: Z="nil", w="number", v="nil"
[pc=63 op=45 L2] r2 = r123   -- value: nil
    -- pool consts: v="nil"
[pc=64 op=45 L2] r1 = r33   -- value: nil
    -- pool consts: w="The metatable is locked", v="nil"
[pc=65 op=9 L2] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: Z="rshift", w="nil", v="Dot"
[pc=66 op=27 L2] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: Z="<table#13>", B="defer"
[pc=67 op=25 L2] -- instruction decryptor: decodes this slot in place; re-executes as op 43
    -- pool consts: v="Y", B="wait"
[pc=67 op=58 L2] r4, r5 = r5, r43
    -- values: r4 = nil ; r5 = nil
    -- pool consts: v="Y", B="wait"
[pc=68 op=58 L2] r6, r7 = r68, r72
    -- values: r6 = nil ; r7 = nil
    -- pool consts: v="Magnitude", B="wait"
[pc=69 op=58 L2] r8, r9 = r29, r42
    -- values: r8 = nil ; r9 = nil
    -- pool consts: Z="Name", w="nil", v="Scale"
[pc=70 op=65 L2] TF = 195 ; pc = 9551 + 1   -- MODE SWITCH -> loop 195
    -- pool consts: w="nil", v="nil", B="Sign"
    -- regs: 60: 62 -> 9488
[pc=9493 op=104 L3] if r58 (= 34) <= 33 then continue else pc = 4602 + 1   -- jumped to 4603
    -- pool consts: Z="wait", v="C", B="nil"
[pc=4603 op=54 L3] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: w="Z"
[pc=4604 op=104 L3] if r58 (= 34) <= 50 then continue else pc = 2342 + 1   -- fell through
    -- pool consts: Z="wait", w="nfcnormalize", v="C"
[pc=4605 op=112 L3] pc = 6004 + 1   -- jump -> 6005
    -- pool consts: Z="nil", w="nil", B="nil"
[pc=6005 op=33 L3] r60 = 8384   -- imm
    -- pool consts: Z="nil", w="nil", B="number"
    -- regs: 60: 9488 -> 8384
[pc=6006 op=112 L3] pc = 9550 + 1   -- jump -> 9551
    -- pool consts: Z="nil", w="nil", B="nil"
[pc=9551 op=26 L3] pc = r60 (= 8384) + 1   -- computed jump -> 8385
    -- pool consts: Z="number", w="nil", v="utf8"
[pc=8385 op=104 L3] if r58 (= 34) <= 41 then continue else pc = 6875 + 1   -- fell through
    -- pool consts: Z="wait", w="Unit", v="C"
[pc=8386 op=112 L3] pc = 3390 + 1   -- jump -> 3391
    -- pool consts: Z="nil", w="nil", B="nil"
[pc=3391 op=33 L3] r60 = 6638   -- imm
    -- pool consts: Z="nil", w="nil", B="number"
    -- regs: 60: 8384 -> 6638
[pc=3392 op=112 L3] pc = 9550 + 1   -- jump -> 9551
    -- pool consts: Z="nil", w="nil", B="nil"
[pc=9551 op=26 L3] pc = r60 (= 6638) + 1   -- computed jump -> 6639
    -- pool consts: Z="number", w="nil", v="utf8"
[pc=6639 op=104 L3] if r58 (= 34) <= 37 then continue else pc = 2967 + 1   -- fell through
    -- pool consts: Z="wait", w="n", v="C"
[pc=6640 op=112 L3] pc = 4643 + 1   -- jump -> 4644
    -- pool consts: Z="nil", w="nil", B="nil"
[pc=4644 op=33 L3] r60 = 6867   -- imm
    -- pool consts: Z="nil", w="nil", B="number"
    -- regs: 60: 6638 -> 6867
[pc=4645 op=112 L3] pc = 9550 + 1   -- jump -> 9551
    -- pool consts: Z="nil", w="nil", B="nil"
[pc=9551 op=26 L3] pc = r60 (= 6867) + 1   -- computed jump -> 6868
    -- pool consts: Z="number", w="nil", v="utf8"
[pc=6868 op=104 L3] if r58 (= 34) <= 35 then continue else pc = 6891 + 1   -- fell through
    -- pool consts: Z="wait", w="Enum", v="C"
[pc=6869 op=112 L3] pc = 3396 + 1   -- jump -> 3397
    -- pool consts: Z="nil", w="nil", B="nil"
[pc=3397 op=33 L3] r60 = 3398   -- imm
    -- pool consts: Z="nil", w="nil", B="number"
    -- regs: 60: 6867 -> 3398
[pc=3398 op=112 L3] pc = 9550 + 1   -- jump -> 9551
    -- pool consts: Z="nil", w="nil", B="nil"
[pc=9551 op=26 L3] pc = r60 (= 3398) + 1   -- computed jump -> 3399
    -- pool consts: Z="number", w="nil", v="utf8"
[pc=3399 op=104 L3] if r58 (= 34) <= 34 then continue else pc = 7027 + 1   -- fell through
    -- pool consts: Z="wait", v="C", B="nil"
[pc=3400 op=112 L3] pc = 3043 + 1   -- jump -> 3044
    -- pool consts: Z="nil", w="nil", B="nil"
[pc=3044 op=33 L3] r60 = 2275   -- imm
    -- pool consts: Z="nil", w="nil", B="number"
    -- regs: 60: 3398 -> 2275
[pc=3045 op=112 L3] pc = 9550 + 1   -- jump -> 9551
    -- pool consts: Z="nil", w="nil", B="nil"
[pc=9551 op=26 L3] pc = r60 (= 2275) + 1   -- computed jump -> 2276
    -- pool consts: Z="number", w="nil", v="utf8"
[pc=2276 op=20 L3] r4 = "Y"   -- imm
    -- pool consts: Z="nil", w="Y", v="Random"
    -- regs: 4: nil -> 3530854243
[pc=2277 op=122 L3] r4 = (r4 == 341538628) = false
    -- pool consts: Z="Y", w="nil", v="FuzzyEq"
    -- regs: 4: 3530854243 -> false
[pc=2278 op=127 L3] if r4 then pc = nil + 1 else pc = nil + 1
    -- pool consts: Z="nil", w="nil", B="Y"
[pc=3406 op=91 L3] machine[0] = 0
    -- pool consts: Z="nil", w="nil", B="nil"
[pc=3407 op=33 L3] r60 = 2577   -- imm
    -- pool consts: Z="nil", w="nil", B="number"
    -- regs: 60: 2275 -> 2577
[pc=3408 op=112 L3] pc = 9550 + 1   -- jump -> 9551
    -- pool consts: Z="nil", w="nil", B="nil"
[pc=9551 op=26 L3] pc = r60 (= 2577) + 1   -- computed jump -> 2578
    -- pool consts: Z="number", w="nil", v="utf8"
[pc=2578 op=89 L3] r2 = bxor(nil, nil)
    -- regs: 2: nil -> 3764568
[pc=2579 op=66 L3] r2 = r2 + 409030728   -- value: 412795296
    -- pool consts: w="nil", v="GetService"
    -- regs: 2: 3764568 -> 412795296
[pc=2580 op=33 L3] r60 = 3217   -- imm
    -- pool consts: Z="nil", w="nil", B="number"
    -- regs: 60: 2577 -> 3217
[pc=2581 op=112 L3] pc = 9550 + 1   -- jump -> 9551
    -- pool consts: Z="nil", w="nil", B="nil"
[pc=9551 op=26 L3] pc = r60 (= 3217) + 1   -- computed jump -> 3218
    -- pool consts: Z="number", w="nil", v="utf8"
[pc=3218 op=103 L3] machine["E"] = "\n\t\t\t\t .@%?"
    -- pool consts: Z="E", w="\n\t\t\t\t .@%?", v="cancel"
[pc=3219 op=11 L3] r40 = machine["task"]   -- value: nil
    -- pool consts: Z="task", w="vector", B="nil"
[pc=3220 op=19 L3] r41 = r40.cancel   -- value: nil
    -- pool consts: Z="vector", w="cancel", B="Unit"
