-- devirtualized executed prefix of aba1f1ef5b0cf302 (v15.2 family B program VM)
-- 201 executed steps over 170 unique pcs; modes (in order of first entry): tf=234, tf=140, tf=16
-- honest stop: r58 = task.cancel -- task is nil in the CLI sandbox (anti-tamper boundary; LESSONS 24)
-- ground truth: per-step probes (pc/op/TF + register snapshots) + post-stop operand dump; jump targets resolved from the trace itself

-- DECODED PROGRAM STRING CONSTANTS (73 unique, h-column of the operand arrays):
--   pc 5     "Scale"
--   pc 5     "<table#3>"
--   pc 6     "create"
--   pc 7     "number"
--   pc 8     "NextNumber"
--   pc 9     "fill"
--   pc 11    "Instance"
--   pc 15    "nparams"
--   pc 16    "Axis"
--   pc 20    "Connect"
--   pc 20    "Enum"
--   pc 23    "IsA"
--   pc 27    "suspended"
--   pc 27    "<table#4>"
--   pc 28    "GetEnumItems"
--   pc 29    "byte"
--   pc 35    "readu8"
--   pc 3266  "Folder"
--   pc 3415  "Ceil"
--   pc 5455  "readf32"
--   pc 8982  "GetChildren"
--   pc 8986  "defer"
--   pc 8986  "error"
--   pc 8990  "Disconnect"
--   pc 8991  "HttpService"
--   pc 8996  "Frame"
--   pc 8998  "The metatable is locked"
--   pc 9020  "Shuffle"
--   pc 9022  "IsClient"
--   pc 9026  "Path2D"
--   pc 9035  "char"
--   pc 9035  "Connected"
--   pc 9036  "Max"
--   pc 9039  "cancel"
--   pc 9041  "Name"
--   pc 9042  "Luraph"
--   pc 9052  "nil"
--   pc 9053  "tostring"
--   pc 9053  "GetPositionOnCurveArcLength"
--   pc 9054  "utf8"
--   pc 9055  ">I4"
--   pc 9055  "pack"
--   pc 9056  "GetService"
--   pc 9056  "FromName"
--   pc 9057  ">f"
--   pc 9057  "<table#2>"
--   pc 9057  "IsServer"
--   pc 9058  "GetAsync"
--   pc 9059  "EnumType"
--   pc 9059  "<function>"
--   pc 9060  "NormalId"
--   pc 9061  "table"
--   pc 9061  "<f"
--   pc 9062  "Wait"
--   pc 9064  "delay"
--   pc 9066  "vector"
--   pc 9067  "Clone"
--   pc 9067  "DescendantAdded"
--   pc 9069  "GetPositionOnCurve"
--   pc 9069  "userdata"
--   pc 9079  "ScreenGui"
--   pc 9084  "GetTangentOnCurve"
--   pc 9084  "FuzzyEq"
--   pc 9086  "Parent"
--   pc 9086  "NextInteger"
--   pc 9086  "WaitForChild"
--   pc 9089  "FromValue"
--   pc 9090  "__index"
--   pc 9091  "FromNormalId"
--   pc 9095  "spawn"
--   pc 9097  "<I4"
--   pc 9100  "Cylinder"
--   pc 9103  "Position"

[pc=9052 op=1 L234] r1 = pack(program arguments from 1 on)
    -- packed: "<table#1>"
    -- pool consts: u="nil"
    -- regs: 1: nil -> "<table#1>"
[pc=9053 op=36 L234] r82, r83 = r101, r32
    -- values: r82 = nil ; r83 = nil
    -- pool consts: u="tostring", t="X", i="GetPositionOnCurveArcLength"
[pc=9054 op=76 L234] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: t="X", i="utf8"
[pc=9054 op=36 L234] r84, r85 = r49, r32
    -- values: r84 = nil ; r85 = nil
    -- pool consts: t="X", i="utf8"
[pc=9055 op=36 L234] r86, r87 = r124, r67
    -- values: r86 = nil ; r87 = nil
    -- pool consts: u=">I4", t="pack"
[pc=9056 op=67 L234] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: u="GetService", t="FromName", i="nil"
[pc=9057 op=9 L234] r88 = r12   -- value: nil
    -- pool consts: u=">f", t="<table#2>", E="IsServer"
[pc=9058 op=9 L234] r53 = r19   -- value: nil
    -- pool consts: u="GetAsync", E="IsServer", i="nil"
[pc=9059 op=5 L234] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: t="EnumType", i="<function>"
[pc=9060 op=9 L234] r89 = r43   -- value: nil
    -- pool consts: u="NormalId", E="IsServer", i="nil"
[pc=9061 op=54 L234] r47 = 9083   -- imm
    -- pool consts: u="table", t="nil", E="<f"
    -- regs: 47: nil -> 9083
[pc=9062 op=61 L234] pc = 9078 + 1   -- jump -> 9079
    -- pool consts: u="nil", t="nil", E="Wait"
[pc=9079 op=69 L234] pc = r47 (= 9083) + 1   -- computed jump -> 9084
    -- pool consts: u="nil", t="table", E="ScreenGui"
[pc=9084 op=76 L234] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: u="GetTangentOnCurve", t="FuzzyEq", E="IsServer"
[pc=9084 op=9 L234] r72 = r55   -- value: nil
    -- pool consts: u="GetTangentOnCurve", t="FuzzyEq", E="IsServer"
[pc=9085 op=5 L234] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: t="EnumType", i="<function>"
[pc=9086 op=36 L234] r90, r91 = r59, r4
    -- values: r90 = nil ; r91 = nil
    -- pool consts: u="Parent", t="NextInteger", i="WaitForChild"
[pc=9087 op=36 L234] r92, r93 = r6, r99
    -- values: r92 = nil ; r93 = nil
[pc=9088 op=67 L234] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: u="GetService", t="FromName", i="nil"
[pc=9089 op=76 L234] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: u="FromValue"
[pc=9089 op=36 L234] r95, r96 = r7, r98
    -- values: r95 = nil ; r96 = nil
    -- pool consts: u="FromValue"
[pc=9090 op=36 L234] r97, r98 = r37, r124
    -- values: r97 = nil ; r98 = nil
    -- pool consts: u="__index", t=">I4"
[pc=9091 op=9 L234] r99 = r45   -- value: nil
    -- pool consts: u="FromNormalId", E="IsServer", i="nil"
[pc=9092 op=54 L234] r47 = 9093   -- imm
    -- pool consts: u="table", t="nil", E="<f"
    -- regs: 47: 9083 -> 9093
[pc=9093 op=61 L234] pc = 9078 + 1   -- jump -> 9079
    -- pool consts: u="nil", t="nil", E="Wait"
[pc=9079 op=69 L234] pc = r47 (= 9093) + 1   -- computed jump -> 9094
    -- pool consts: u="nil", t="table", E="ScreenGui"
[pc=9094 op=5 L234] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: t="EnumType", i="<function>"
[pc=9095 op=9 L234] r78 = r6   -- value: nil
    -- pool consts: t="spawn", E="IsServer", i="nil"
[pc=9096 op=76 L234] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: u="FromNormalId", E="IsServer", i="nil"
[pc=9096 op=9 L234] r100 = r45   -- value: nil
    -- pool consts: u="FromNormalId", E="IsServer", i="nil"
[pc=9097 op=9 L234] r39 = r117   -- value: nil
    -- pool consts: u="<I4", E="IsServer", i="nil"
[pc=9098 op=67 L234] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: u="GetService", t="FromName", i="nil"
[pc=9099 op=67 L234] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: u="GetService", t="FromName", i="nil"
[pc=9100 op=9 L234] r101 = r121   -- value: nil
    -- pool consts: u="Cylinder", t="tostring", E="IsServer"
[pc=9101 op=67 L234] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: u="GetService", t="FromName", i="nil"
[pc=9102 op=76 L234] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: E="IsServer", i="nil"
[pc=9102 op=9 L234] r80 = r77   -- value: nil
    -- pool consts: E="IsServer", i="nil"
[pc=9103 op=9 L234] r102 = r52   -- value: nil
    -- pool consts: u="Position", E="IsServer", i="nil"
[pc=9104 op=54 L234] r47 = 9062   -- imm
    -- pool consts: u="table", t="nil", E="<f"
    -- regs: 47: 9093 -> 9062
[pc=9105 op=61 L234] pc = 9078 + 1   -- jump -> 9079
    -- pool consts: u="nil", t="nil", E="Wait"
[pc=9079 op=69 L234] pc = r47 (= 9062) + 1   -- computed jump -> 9063
    -- pool consts: u="nil", t="table", E="ScreenGui"
[pc=9063 op=5 L234] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: t="EnumType", i="<function>"
[pc=9064 op=9 L234] r79 = r120   -- value: nil
    -- pool consts: u="EnumType", t="delay", E="IsServer"
[pc=9065 op=36 L234] r103, r104 = r121, r37
    -- values: r103 = nil ; r104 = nil
    -- pool consts: u="Cylinder", t="__index", i="GetService"
[pc=9066 op=9 L234] r48 = r106   -- value: nil
    -- pool consts: u="vector", t="nil", E="IsServer"
[pc=9067 op=76 L234] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: u="Clone", t="DescendantAdded", E="IsServer"
[pc=9067 op=9 L234] r105 = r28   -- value: nil
    -- pool consts: u="Clone", t="DescendantAdded", E="IsServer"
[pc=9068 op=67 L234] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: u="GetService", t="FromName", i="nil"
[pc=9069 op=76 L234] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: u="GetPositionOnCurve", t="userdata", E="IsServer"
[pc=9069 op=9 L234] r75 = r116   -- value: nil
    -- pool consts: u="GetPositionOnCurve", t="userdata", E="IsServer"
[pc=9070 op=5 L234] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: t="EnumType", i="<function>"
[pc=9071 op=36 L234] r106, r107 = r22, r24
    -- values: r106 = nil ; r107 = nil
    -- pool consts: i="vector"
[pc=9072 op=67 L234] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: u="GetService", t="FromName", i="nil"
[pc=9073 op=28 L234] -- batch operand decryptor: decodes 9038 slots from pc 4 on; this slot becomes a no-op
    -- pool consts: u="nil", t="NextInteger", i="nil"
[pc=9074 op=5 L234] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: t="EnumType", i="<function>"
[pc=9075 op=54 L234] r47 = 9030   -- imm
    -- pool consts: u="table", t="nil", E="<f"
    -- regs: 47: 9062 -> 9030
[pc=9076 op=61 L234] pc = 9078 + 1   -- jump -> 9079
    -- pool consts: u="nil", t="nil", E="Wait"
[pc=9079 op=69 L234] pc = r47 (= 9030) + 1   -- computed jump -> 9031
    -- pool consts: u="nil", t="table", E="ScreenGui"
[pc=9031 op=36 L234] r108, r109 = r24, r42
    -- values: r108 = nil ; r109 = nil
[pc=9032 op=36 L234] r110, r111 = r3, r15
    -- values: r110 = nil ; r111 = nil
    -- pool consts: i="n"
[pc=9033 op=76 L234] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: t="NormalId", E="IsServer", i="nil"
[pc=9033 op=9 L234] r43 = r20   -- value: nil
    -- pool consts: t="NormalId", E="IsServer", i="nil"
[pc=9034 op=5 L234] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: t="EnumType", i="<function>"
[pc=9035 op=36 L234] r112, r113 = r57, r31
    -- values: r112 = nil ; r113 = nil
    -- pool consts: u="char", t="S", i="Connected"
[pc=9036 op=9 L234] r37 = r10   -- value: nil
    -- pool consts: u="Max", t="__index", E="IsServer"
[pc=9037 op=5 L234] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: t="EnumType", i="<function>"
[pc=9038 op=9 L234] r35 = r65   -- value: nil
    -- pool consts: t="nil", E="IsServer", i="nil"
[pc=9039 op=76 L234] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: t="cancel"
[pc=9039 op=36 L234] r114, r115 = r77, r126
    -- values: r114 = nil ; r115 = nil
    -- pool consts: t="cancel"
[pc=9040 op=67 L234] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: u="GetService", t="FromName", i="nil"
[pc=9041 op=36 L234] r116, r117 = r65, r68
    -- values: r116 = nil ; r117 = nil
    -- pool consts: t="Name", i="GetPositionOnCurve"
[pc=9042 op=7 L234] TF = 140 ; pc = 4 + 1   -- MODE SWITCH -> loop 140
    -- pool consts: u="NextInteger", t="nil", E="FromValue"
[pc=5 op=25 L140] r46 = 176   -- imm
    -- pool consts: u="Scale", t="<table#3>", E="nil"
    -- regs: 46: nil -> 176
[pc=6 op=45 L140] r23 = r70   -- value: nil
    -- pool consts: t="create", E="nil", i="FromNormalId"
[pc=7 op=56 L140] r2, r3 = r17, r29
    -- values: r2 = nil ; r3 = nil
    -- pool consts: t="nil", E="number"
[pc=8 op=56 L140] r4, r5 = r66, r20
    -- values: r4 = nil ; r5 = nil
    -- pool consts: u="NextInteger", E="NextNumber"
[pc=9 op=26 L140] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: u="fill", t="nil", E="EnumType"
[pc=10 op=65 L140] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: E=">I4"
[pc=10 op=56 L140] r6, r7 = r124, r15
    -- values: r6 = nil ; r7 = nil
    -- pool consts: E=">I4"
[pc=11 op=65 L140] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: u="Instance"
[pc=11 op=56 L140] r8, r9 = r63, r51
    -- values: r8 = nil ; r9 = nil
    -- pool consts: u="Instance"
[pc=12 op=43 L140] -- batch operand decryptor: decodes 9016 slots from pc 14 on; this slot becomes a no-op
    -- pool consts: u="nil", E="nil", i="Scale"
[pc=13 op=25 L140] r47 = 9020   -- imm
    -- pool consts: u="table", t="nil", E="nil"
    -- regs: 47: 9030 -> 9020
[pc=14 op=20 L140] pc = 0 + 1   -- jump -> 1
    -- pool consts: u="nil", t="nil", E="nil"
[pc=1 op=61 L140] pc = r47 (= 9020) + 1   -- computed jump -> 9021
    -- pool consts: u="table", t="nil", E="nil"
[pc=9021 op=56 L140] r10, r11 = r121, r18
    -- values: r10 = nil ; r11 = nil
    -- pool consts: u="Max", t="FromName", E="Cylinder"
[pc=9022 op=56 L140] r13, r14 = r122, r18
    -- values: r13 = nil ; r14 = nil
    -- pool consts: u="IsClient", t="FromName", E="nil"
[pc=9023 op=56 L140] r15, r16 = r19, r124
    -- values: r15 = nil ; r16 = nil
    -- pool consts: t=">I4", E="GetAsync"
[pc=9024 op=65 L140] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: u="number"
[pc=9024 op=56 L140] r17, r18 = r24, r41
    -- values: r17 = nil ; r18 = nil
    -- pool consts: u="number"
[pc=9025 op=56 L140] r19, r20 = r42, r77
    -- values: r19 = nil ; r20 = nil
    -- pool consts: u="GetAsync"
[pc=9026 op=56 L140] r21, r22 = r127, r55
    -- values: r21 = nil ; r22 = nil
    -- pool consts: t="GetTangentOnCurve", E="Path2D"
[pc=9027 op=65 L140] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: E="nil"
[pc=9027 op=56 L140] r24, r25 = r29, r51
    -- values: r24 = nil ; r25 = nil
    -- pool consts: E="nil"
[pc=9028 op=43 L140] -- batch operand decryptor: decodes 9006 slots from pc 14 on; this slot becomes a no-op
    -- pool consts: u="nil", E="nil", i="Scale"
[pc=9029 op=25 L140] r47 = 14   -- imm
    -- pool consts: u="table", E="nil"
    -- regs: 47: 9020 -> 14
[pc=9030 op=20 L140] pc = 0 + 1   -- jump -> 1
    -- pool consts: u="nil", t="nil", E="nil"
[pc=1 op=61 L140] pc = r47 (= 14) + 1   -- computed jump -> 15
    -- pool consts: u="table", t="nil", E="nil"
[pc=15 op=10 L140] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: t="nparams", i="Scale"
[pc=16 op=56 L140] r26, r27 = r118, r118
    -- values: r26 = nil ; r27 = nil
    -- pool consts: u="Axis"
[pc=17 op=26 L140] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: u="fill", t="nil", E="EnumType"
[pc=18 op=45 L140] r45 = r118   -- value: nil
    -- pool consts: t="FromNormalId", E="nil", i="FromNormalId"
[pc=19 op=26 L140] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: u="fill", t="nil", E="EnumType"
[pc=20 op=65 L140] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: u="Connect", t="Enum", E="nil"
[pc=20 op=45 L140] r38 = r33   -- value: nil
    -- pool consts: u="Connect", t="Enum", E="nil"
[pc=21 op=45 L140] r12 = r51   -- value: nil
    -- pool consts: t=">f", E="nil", i="FromNormalId"
[pc=22 op=26 L140] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: u="fill", t="nil", E="EnumType"
[pc=23 op=65 L140] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: u="IsA", E="nil", i="FromNormalId"
[pc=23 op=45 L140] r50 = r60   -- value: nil
    -- pool consts: u="IsA", E="nil", i="FromNormalId"
[pc=24 op=45 L140] r44 = r55   -- value: nil
    -- pool consts: u="GetTangentOnCurve", E="nil", i="FromNormalId"
[pc=25 op=25 L140] r47 = 8989   -- imm
    -- pool consts: u="table", t="nil", E="nil"
    -- regs: 47: 14 -> 8989
[pc=26 op=20 L140] pc = 0 + 1   -- jump -> 1
    -- pool consts: u="nil", t="nil", E="nil"
[pc=1 op=61 L140] pc = r47 (= 8989) + 1   -- computed jump -> 8990
    -- pool consts: u="table", t="nil", E="nil"
[pc=8990 op=45 L140] r73 = r124   -- value: nil
    -- pool consts: u=">I4", t="Disconnect", E="nil"
[pc=8991 op=65 L140] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: u="HttpService", E="nil", i="FromNormalId"
[pc=8991 op=45 L140] r36 = r40   -- value: nil
    -- pool consts: u="HttpService", E="nil", i="FromNormalId"
[pc=8992 op=56 L140] r118, r119 = r60, r121
    -- values: r118 = nil ; r119 = nil
    -- pool consts: t="Cylinder", E="IsA"
[pc=8993 op=56 L140] r54, r55 = r28, r123
    -- values: r54 = nil ; r55 = nil
    -- pool consts: u="<f", E="Clone"
[pc=8994 op=56 L140] r56, r57 = r125, r122
    -- values: r56 = nil ; r57 = nil
    -- pool consts: t="nil"
[pc=8995 op=26 L140] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: u="fill", t="nil", E="EnumType"
[pc=8996 op=65 L140] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: t="Frame", E="nil", i="FromNormalId"
[pc=8996 op=45 L140] r58 = r76   -- value: nil
    -- pool consts: t="Frame", E="nil", i="FromNormalId"
[pc=8997 op=56 L140] r41, r42 = r29, r61
    -- values: r41 = nil ; r42 = nil
    -- pool consts: t="Wait", E="nil"
[pc=8998 op=45 L140] r40 = r81   -- value: nil
    -- pool consts: u="The metatable is locked", t="HttpService", E="nil"
[pc=8999 op=56 L140] r51, r52 = r28, r76
    -- values: r51 = nil ; r52 = nil
    -- pool consts: E="Clone"
[pc=9000 op=10 L140] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: t="nparams", i="Scale"
[pc=9001 op=56 L140] r120, r121 = r62, r59
    -- values: r120 = nil ; r121 = nil
    -- pool consts: u="EnumType", t="Parent"
[pc=9002 op=56 L140] r122, r123 = r32, r126
    -- values: r122 = nil ; r123 = nil
    -- pool consts: u="nil", t="cancel", E="X"
[pc=9003 op=56 L140] r124, r125 = r68, r127
    -- values: r124 = nil ; r125 = nil
    -- pool consts: u=">I4", t="Path2D", E="Name"
[pc=9004 op=26 L140] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: u="fill", t="nil", E="EnumType"
[pc=9005 op=56 L140] r126, r127 = r62, r77
    -- values: r126 = nil ; r127 = nil
    -- pool consts: u="cancel"
[pc=9006 op=25 L140] r47 = 9007   -- imm
    -- pool consts: u="table", t="nil", E="nil"
    -- regs: 47: 8989 -> 9007
[pc=9007 op=20 L140] pc = 0 + 1   -- jump -> 1
    -- pool consts: u="nil", t="nil", E="nil"
[pc=1 op=61 L140] pc = r47 (= 9007) + 1   -- computed jump -> 9008
    -- pool consts: u="table", t="nil", E="nil"
[pc=9008 op=10 L140] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: t="nparams", i="Scale"
[pc=9009 op=10 L140] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: t="nparams", i="Scale"
[pc=9010 op=65 L140] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: u="Y", t="IsA"
[pc=9010 op=56 L140] r128, r129 = r76, r60
    -- values: r128 = nil ; r129 = nil
    -- pool consts: u="Y", t="IsA"
[pc=9011 op=56 L140] r131, r132 = r67, r30
    -- values: r131 = nil ; r132 = nil
    -- pool consts: E="pack"
[pc=9012 op=56 L140] r133, r134 = r68, r70
    -- values: r133 = nil ; r134 = nil
    -- pool consts: E="Name"
[pc=9013 op=56 L140] r135, r136 = r61, r60
    -- values: r135 = nil ; r136 = nil
    -- pool consts: t="IsA", E="Wait"
[pc=9014 op=10 L140] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: t="nparams", i="Scale"
[pc=9015 op=10 L140] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: t="nparams", i="Scale"
[pc=9016 op=65 L140] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: t="ScreenGui"
[pc=9016 op=56 L140] r137, r138 = r63, r69
    -- values: r137 = nil ; r138 = nil
    -- pool consts: t="ScreenGui"
[pc=9017 op=26 L140] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: u="fill", t="nil", E="EnumType"
[pc=9018 op=56 L140] r139, r140 = r66, r59
    -- values: r139 = nil ; r140 = nil
    -- pool consts: t="Parent", E="NextNumber"
[pc=9019 op=26 L140] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: u="fill", t="nil", E="EnumType"
[pc=9020 op=71 L140] TF = 16 ; pc = 26 + 1   -- MODE SWITCH -> loop 16
    -- pool consts: t="Axis", E="nil", i="Shuffle"
[pc=27 op=120 L16] r141, r142 = r59, r64
    -- values: r141 = nil ; r142 = nil
    -- pool consts: u="suspended", t="Parent", E="<table#4>"
[pc=28 op=19 L16] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: u="Enum", E="GetEnumItems", i="Connect"
[pc=29 op=47 L16] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: u="byte", t="Name", i="EnumType"
[pc=29 op=120 L16] r143, r144 = r68, r34
    -- values: r143 = nil ; r144 = nil
    -- pool consts: u="byte", t="Name", i="EnumType"
[pc=30 op=125 L16] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: u="NextNumber", t="EnumType", E="ScreenGui"
[pc=31 op=9 L16] r49 = r59   -- value: nil
    -- pool consts: u="nil", t="Parent", i="IsServer"
[pc=32 op=120 L16] r76, r77 = r29, r30
    -- values: r76 = nil ; r77 = nil
    -- pool consts: t="nil", i="EnumType"
[pc=33 op=120 L16] r145, r146 = r59, r65
    -- values: r145 = nil ; r146 = nil
    -- pool consts: t="Parent", E="nil", i="EnumType"
[pc=34 op=9 L16] r74 = r61   -- value: nil
    -- pool consts: u="nil", t="Wait", i="IsServer"
[pc=35 op=120 L16] r147, r148 = r71, r63
    -- values: r147 = nil ; r148 = nil
    -- pool consts: t="Shuffle", E="readu8", i="EnumType"
[pc=36 op=125 L16] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: u="NextNumber", t="EnumType", E="ScreenGui"
[pc=37 op=135 L16] -- batch operand decryptor: decodes 8949 slots from pc 40 on; this slot becomes a no-op
    -- pool consts: u="nil", t="nil", E="HttpService"
[pc=38 op=125 L16] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: u="NextNumber", t="EnumType", E="ScreenGui"
[pc=39 op=131 L16] r47 = 8977   -- imm
    -- pool consts: u="nil", t="table", E="nil"
    -- regs: 47: 9007 -> 8977
[pc=40 op=81 L16] pc = 9077 + 1   -- jump -> 9078
    -- pool consts: u="nil", t="nil", E="nil"
[pc=9078 op=73 L16] pc = r47 (= 8977) + 1   -- computed jump -> 8978
    -- pool consts: u="table", t="nil", E="nil"
[pc=8978 op=125 L16] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: u="NextNumber", t="EnumType", E="ScreenGui"
[pc=8979 op=19 L16] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: u="Enum", E="GetEnumItems", i="Connect"
[pc=8980 op=47 L16] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: t="ScreenGui", i="EnumType"
[pc=8980 op=120 L16] r149, r150 = r69, r3
    -- values: r149 = nil ; r150 = nil
    -- pool consts: t="ScreenGui", i="EnumType"
[pc=8981 op=19 L16] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: u="Enum", E="GetEnumItems", i="Connect"
[pc=8982 op=120 L16] r151, r152 = r4, r5
    -- values: r151 = nil ; r152 = nil
    -- pool consts: u="GetChildren", t="NextInteger", i="EnumType"
[pc=8983 op=120 L16] r153, r154 = r6, r7
    -- values: r153 = nil ; r154 = nil
    -- pool consts: u="FromValue", i="EnumType"
[pc=8984 op=19 L16] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: u="Enum", E="GetEnumItems", i="Connect"
[pc=8985 op=120 L16] r155, r156 = r8, r9
    -- values: r155 = nil ; r156 = nil
    -- pool consts: u="IsServer", t="Instance", E="<function>"
[pc=8986 op=120 L16] r157, r158 = r10, r11
    -- values: r157 = nil ; r158 = nil
    -- pool consts: u="defer", t="Max", E="error"
[pc=8987 op=135 L16] -- batch operand decryptor: decodes 8937 slots from pc 40 on; this slot becomes a no-op
    -- pool consts: u="nil", t="nil", E="HttpService"
[pc=8988 op=131 L16] r47 = 5451   -- imm
    -- pool consts: u="nil", t="table", E="nil"
    -- regs: 47: 8977 -> 5451
[pc=8989 op=81 L16] pc = 9077 + 1   -- jump -> 9078
    -- pool consts: u="nil", t="nil", E="nil"
[pc=9078 op=73 L16] pc = r47 (= 5451) + 1   -- computed jump -> 5452
    -- pool consts: u="table", t="nil", E="nil"
[pc=5452 op=19 L16] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: u="Enum", E="GetEnumItems", i="Connect"
[pc=5453 op=120 L16] r159, r160 = r13, r14
    -- values: r159 = nil ; r160 = nil
    -- pool consts: t="IsClient", i="EnumType"
[pc=5454 op=125 L16] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: u="NextNumber", t="EnumType", E="ScreenGui"
[pc=5455 op=120 L16] r161, r162 = r15, r16
    -- values: r161 = nil ; r162 = nil
    -- pool consts: E="readf32", i="EnumType"
[pc=5456 op=120 L16] r163, r164 = r17, r18
    -- values: r163 = nil ; r164 = nil
    -- pool consts: u="FromName", t="number", i="EnumType"
[pc=5457 op=19 L16] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: u="Enum", E="GetEnumItems", i="Connect"
[pc=5458 op=9 L16] r? = r?   -- value: nil
[pc=5459 op=9 L16] r167 = r20   -- value: nil
    -- pool consts: u="nil", i="IsServer"
[pc=5460 op=125 L16] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: u="NextNumber", t="EnumType", E="ScreenGui"
[pc=5461 op=47 L16] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: u="nil", E="The metatable is locked", i="IsServer"
[pc=5461 op=9 L16] r81 = r21   -- value: nil
    -- pool consts: u="nil", E="The metatable is locked", i="IsServer"
[pc=5462 op=19 L16] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: u="Enum", E="GetEnumItems", i="Connect"
[pc=5463 op=131 L16] r47 = 3262   -- imm
    -- pool consts: u="nil", t="table", E="nil"
    -- regs: 47: 5451 -> 3262
[pc=5464 op=81 L16] pc = 9077 + 1   -- jump -> 9078
    -- pool consts: u="nil", t="nil", E="nil"
[pc=9078 op=73 L16] pc = r47 (= 3262) + 1   -- computed jump -> 3263
    -- pool consts: u="table", t="nil", E="nil"
[pc=3263 op=125 L16] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: u="NextNumber", t="EnumType", E="ScreenGui"
[pc=3264 op=120 L16] r168, r169 = r22, r24
    -- values: r168 = nil ; r169 = nil
    -- pool consts: E="<table#2>", i="EnumType"
[pc=3265 op=9 L16] r170 = r25   -- value: nil
    -- pool consts: u="nil", i="IsServer"
[pc=3266 op=120 L16] r172, r173 = r26, r27
    -- values: r172 = nil ; r173 = nil
    -- pool consts: u="Folder", t="Axis", i="EnumType"
[pc=3267 op=20 L16] if r46 (= 176) <= 135 then continue else pc = 3414 + 1   -- jumped to 3415
    -- pool consts: u="nil", E="Scale"
[pc=3415 op=47 L16] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: u="nil", t="Ceil", E="nil"
[pc=3415 op=56 L16] TF = 191 ; pc = 3197 + 1   -- MODE SWITCH -> loop 191
    -- pool consts: u="nil", t="Ceil", E="nil"
