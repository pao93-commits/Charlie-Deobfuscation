-- devirtualized executed prefix of ec572d807889632c (v15.2 family B program VM)
-- 238 executed steps over 203 unique pcs; modes (in order of first entry): tf=217, tf=10, tf=206
-- honest stop: r58 = task.cancel -- task is nil in the CLI sandbox (anti-tamper boundary; LESSONS 24)
-- ground truth: per-step probes (pc/op/TF + register snapshots) + post-stop operand dump; jump targets resolved from the trace itself

-- DECODED PROGRAM STRING CONSTANTS (96 unique, h-column of the operand arrays):
--   pc 3     "Abs"
--   pc 4     "Lerp"
--   pc 5     "FuzzyEq"
--   pc 7     "IsServer"
--   pc 7     "Floor"
--   pc 8     "Name"
--   pc 8     "GetPositionOnCurve"
--   pc 9     "string"
--   pc 10    "new"
--   pc 10    "GetPositionOnCurveArcLength"
--   pc 12    "<table#6>"
--   pc 13    "create"
--   pc 22    "<table#22>"
--   pc 23    "<table#23>"
--   pc 23    "<table#24>"
--   pc 24    "PostAsync"
--   pc 25    "spawn"
--   pc 29    "<table#25>"
--   pc 672   "<table#26>"
--   pc 672   "Path2D"
--   pc 673   "<table#27>"
--   pc 4220  "currentline"
--   pc 4221  "RequestAsync"
--   pc 4221  "GetLength"
--   pc 4228  "len"
--   pc 5462  "short_src"
--   pc 5464  "Parent"
--   pc 5465  "vector"
--   pc 7784  "Offset"
--   pc 8090  "match"
--   pc 8154  "Cross"
--   pc 8170  "\n\t\t\t\t .@%?"
--   pc 8172  "cancel"
--   pc 8172  ">I4"
--   pc 8953  "writei32"
--   pc 8954  "<table#16>"
--   pc 8955  "Position"
--   pc 8957  "NextNumber"
--   pc 8958  "EnumType"
--   pc 8958  "number"
--   pc 8959  "<table#17>"
--   pc 8960  "<table#18>"
--   pc 8960  "Folder"
--   pc 8966  "IsClient"
--   pc 8968  "<table#21>"
--   pc 8977  "offset"
--   pc 8978  "NormalId"
--   pc 8980  "FromValue"
--   pc 8982  "<table#19>"
--   pc 8982  "Axis"
--   pc 8984  "<f"
--   pc 8985  "<table#20>"
--   pc 8988  "Value"
--   pc 8989  "nfdnormalize"
--   pc 8989  "Unit"
--   pc 8991  "__index"
--   pc 8994  "nfcnormalize"
--   pc 8995  "HttpService"
--   pc 8999  "byte"
--   pc 9002  "FromAxis"
--   pc 9003  "<table#8>"
--   pc 9005  "<table#9>"
--   pc 9006  "<table#10>"
--   pc 9007  "IsA"
--   pc 9008  "<table#11>"
--   pc 9012  "GetService"
--   pc 9013  "<table#7>"
--   pc 9014  "char"
--   pc 9016  "<I4"
--   pc 9017  "Magnitude"
--   pc 9017  "GetTangentOnCurveArcLength"
--   pc 9018  "FromName"
--   pc 9018  "GetAsync"
--   pc 9024  "userdata"
--   pc 9026  "<table#12>"
--   pc 9026  "GetTangentOnCurve"
--   pc 9029  "Frame"
--   pc 9030  "Shuffle"
--   pc 9031  "Angle"
--   pc 9032  "<table#13>"
--   pc 9033  "<table#14>"
--   pc 9035  "<table#15>"
--   pc 9037  "yield"
--   pc 9043  "<table#3>"
--   pc 9043  "nil"
--   pc 9043  "Connect"
--   pc 9044  "GetChildren"
--   pc 9045  "Dot"
--   pc 9045  "unpack"
--   pc 9046  "<table#4>"
--   pc 9046  "info"
--   pc 9048  "NextInteger"
--   pc 9048  "Clone"
--   pc 9049  "<table#5>"
--   pc 9051  "Min"
--   pc 9060  "The metatable is locked"

[pc=9043 op=5 L217] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: Z="<table#3>", w="nil", O="Connect"
[pc=9043 op=47 L217] r5 = pack(program arguments from 1 on)
    -- packed: "<table#1>"
    -- pool consts: Z="<table#3>", w="nil", O="Connect"
    -- regs: 5: nil -> "<table#1>"
[pc=9044 op=17 L217] r82, r83 = r70, r86
    -- values: r82 = nil ; r83 = nil
    -- pool consts: w="GetChildren"
[pc=9045 op=5 L217] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: Z="Dot", w="unpack"
[pc=9045 op=17 L217] r84, r85 = r52, r71
    -- values: r84 = nil ; r85 = nil
    -- pool consts: Z="Dot", w="unpack"
[pc=9046 op=43 L217] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: T="<table#4>", O="info"
[pc=9047 op=17 L217] r86, r87 = r112, r89
    -- values: r86 = nil ; r87 = nil
[pc=9048 op=17 L217] r88, r89 = r65, r116
    -- values: r88 = nil ; r89 = nil
    -- pool consts: w="NextInteger", T="Clone"
[pc=9049 op=43 L217] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: T="<table#5>", O="info"
[pc=9050 op=30 L217] r174 = r85[140]   -- value: nil
    -- pool consts: O="info"
[pc=9051 op=61 L217] r56 = 0   -- imm
    -- pool consts: Z="Min", w="nil", T="nil"
    -- regs: 56: nil -> 0
[pc=9052 op=64 L217] pc = 9059 + 1   -- jump -> 9060
    -- pool consts: Z="nil", w="nil", T="nil"
[pc=9060 op=51 L217] pc = r56 (= 0) + 1   -- computed jump -> 1
    -- pool consts: Z="nil", w="Min", T="nil"
[pc=1 op=30 L217] r174 = r85[140]   -- value: nil
    -- pool consts: O="info"
[pc=2 op=30 L217] r174 = r85[140]   -- value: nil
    -- pool consts: O="info"
[pc=3 op=70 L217] r73 = r7   -- value: nil
    -- pool consts: Z="nil", T="Abs", O="GetChildren"
[pc=4 op=70 L217] r90 = r19   -- value: nil
    -- pool consts: Z="nil", w="Lerp", O="GetChildren"
[pc=5 op=5 L217] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: Z="nil", w="FuzzyEq", O="GetChildren"
[pc=5 op=70 L217] r77 = r123   -- value: nil
    -- pool consts: Z="nil", w="FuzzyEq", O="GetChildren"
[pc=6 op=30 L217] r174 = r85[140]   -- value: nil
    -- pool consts: O="info"
[pc=7 op=17 L217] r91, r92 = r18, r14
    -- values: r91 = nil ; r92 = nil
    -- pool consts: Z="IsServer", w="Floor"
[pc=8 op=17 L217] r93, r94 = r31, r27
    -- values: r93 = nil ; r94 = nil
    -- pool consts: w="Name", T="GetPositionOnCurve"
[pc=9 op=17 L217] r95, r96 = r3, r120
    -- values: r95 = nil ; r96 = nil
    -- pool consts: T="string"
[pc=10 op=17 L217] r97, r98 = r103, r126
    -- values: r97 = nil ; r98 = nil
    -- pool consts: Z="new", w="GetPositionOnCurveArcLength"
[pc=11 op=70 L217] r65 = r48   -- value: nil
    -- pool consts: Z="nil", w="NextInteger", O="GetChildren"
[pc=12 op=43 L217] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: T="<table#6>", O="info"
[pc=13 op=12 L217] -- batch operand decryptor: decodes 9021 slots from pc 15 on; this slot becomes a no-op
    -- pool consts: Z="create", w="nil", T="nil"
[pc=14 op=61 L217] r56 = 9011   -- imm
    -- pool consts: Z="Min", w="nil", T="nil"
    -- regs: 56: 0 -> 9011
[pc=15 op=64 L217] pc = 9059 + 1   -- jump -> 9060
    -- pool consts: Z="nil", w="nil", T="nil"
[pc=9060 op=51 L217] pc = r56 (= 9011) + 1   -- computed jump -> 9012
    -- pool consts: Z="nil", w="Min", T="nil"
[pc=9012 op=5 L217] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: Z="nil", w="GetService", O="GetChildren"
[pc=9012 op=70 L217] r100 = r64   -- value: nil
    -- pool consts: Z="nil", w="GetService", O="GetChildren"
[pc=9013 op=43 L217] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: T="<table#7>", O="info"
[pc=9014 op=5 L217] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: Z="nil", w="char", T="Floor"
[pc=9014 op=70 L217] r46 = r18   -- value: nil
    -- pool consts: Z="nil", w="char", T="Floor"
[pc=9015 op=70 L217] r101 = r9   -- value: nil
    -- pool consts: Z="nil", w="nil", O="GetChildren"
[pc=9016 op=70 L217] r47 = r105   -- value: nil
    -- pool consts: Z="nil", w="Connect", T="<I4"
[pc=9017 op=70 L217] r102 = r115   -- value: nil
    -- pool consts: Z="nil", w="Magnitude", T="GetTangentOnCurveArcLength"
[pc=9018 op=70 L217] r78 = r20   -- value: nil
    -- pool consts: Z="nil", w="FromName", T="GetAsync"
[pc=9019 op=17 L217] r103, r104 = r63, r33
    -- values: r103 = nil ; r104 = nil
    -- pool consts: Z="GetPositionOnCurveArcLength", w="X"
[pc=9020 op=61 L217] r56 = 8997   -- imm
    -- pool consts: Z="Min", w="nil", T="nil"
    -- regs: 56: 9011 -> 8997
[pc=9021 op=64 L217] pc = 9059 + 1   -- jump -> 9060
    -- pool consts: Z="nil", w="nil", T="nil"
[pc=9060 op=51 L217] pc = r56 (= 8997) + 1   -- computed jump -> 8998
    -- pool consts: Z="nil", w="Min", T="nil"
[pc=8998 op=30 L217] r174 = r85[140]   -- value: nil
    -- pool consts: O="info"
[pc=8999 op=70 L217] r61 = r75   -- value: nil
    -- pool consts: Z="nil", T="byte", O="GetChildren"
[pc=9000 op=70 L217] r105 = r32   -- value: nil
    -- pool consts: Z="nil", w="<I4", O="GetChildren"
[pc=9001 op=30 L217] r174 = r85[140]   -- value: nil
    -- pool consts: O="info"
[pc=9002 op=70 L217] r68 = r76   -- value: nil
    -- pool consts: Z="nil", w="nil", T="FromAxis"
[pc=9003 op=43 L217] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: T="<table#8>", O="info"
[pc=9004 op=5 L217] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: T="Abs"
[pc=9004 op=17 L217] r106, r107 = r112, r7
    -- values: r106 = nil ; r107 = nil
    -- pool consts: T="Abs"
[pc=9005 op=43 L217] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: T="<table#9>", O="info"
[pc=9006 op=43 L217] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: T="<table#10>", O="info"
[pc=9007 op=5 L217] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: Z="IsA", w="Floor", T="o"
[pc=9007 op=17 L217] r108, r109 = r18, r4
    -- values: r108 = nil ; r109 = nil
    -- pool consts: Z="IsA", w="Floor", T="o"
[pc=9008 op=43 L217] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: T="<table#11>", O="info"
[pc=9009 op=30 L217] r174 = r85[140]   -- value: nil
    -- pool consts: O="info"
[pc=9010 op=61 L217] r56 = 8987   -- imm
    -- pool consts: Z="Min", w="nil", T="nil"
    -- regs: 56: 8997 -> 8987
[pc=9011 op=64 L217] pc = 9059 + 1   -- jump -> 9060
    -- pool consts: Z="nil", w="nil", T="nil"
[pc=9060 op=51 L217] pc = r56 (= 8987) + 1   -- computed jump -> 8988
    -- pool consts: Z="nil", w="Min", T="nil"
[pc=8988 op=17 L217] r110, r111 = r27, r16
    -- values: r110 = nil ; r111 = nil
    -- pool consts: w="GetPositionOnCurve", T="Value"
[pc=8989 op=70 L217] r69 = r2   -- value: nil
    -- pool consts: Z="nil", w="nfdnormalize", T="Unit"
[pc=8990 op=5 L217] -- instruction decryptor: decodes this slot in place; re-executes as op ?
[pc=8990 op=17 L217] r112, r113 = r32, r34
    -- values: r112 = nil ; r113 = nil
[pc=8991 op=17 L217] r70, r71 = r29, r20
    -- values: r70 = nil ; r71 = nil
    -- pool consts: Z="GetChildren", w="__index", T="GetAsync"
[pc=8992 op=5 L217] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: w="Y"
[pc=8992 op=17 L217] r114, r115 = r121, r35
    -- values: r114 = nil ; r115 = nil
    -- pool consts: w="Y"
[pc=8993 op=30 L217] r174 = r85[140]   -- value: nil
    -- pool consts: O="info"
[pc=8994 op=17 L217] r116, r117 = r21, r74
    -- values: r116 = nil ; r117 = nil
    -- pool consts: Z="Clone", w="nfcnormalize"
[pc=8995 op=46 L217] r60 = pack(r61 .. r60)  -- n=0
    -- packed: "<table#2>"
    -- pool consts: Z="HttpService", T="HttpService", O="char"
    -- regs: 60: nil -> "<table#2>"
[pc=8996 op=61 L217] r56 = 9021   -- imm
    -- pool consts: Z="Min", w="nil", T="nil"
    -- regs: 56: 8987 -> 9021
[pc=8997 op=64 L217] pc = 9059 + 1   -- jump -> 9060
    -- pool consts: Z="nil", w="nil", T="nil"
[pc=9060 op=51 L217] pc = r56 (= 9021) + 1   -- computed jump -> 9022
    -- pool consts: Z="nil", w="Min", T="nil"
[pc=9022 op=61 L217] r64 = 169   -- imm
    -- pool consts: T="nil"
    -- regs: 64: nil -> 169
[pc=9023 op=30 L217] r174 = r85[140]   -- value: nil
    -- pool consts: O="info"
[pc=9024 op=70 L217] r24 = r9   -- value: nil
    -- pool consts: Z="nil", w="userdata", O="GetChildren"
[pc=9025 op=30 L217] r174 = r85[140]   -- value: nil
    -- pool consts: O="info"
[pc=9026 op=5 L217] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: Z="<table#12>", w="FromAxis", T="GetTangentOnCurve"
[pc=9026 op=17 L217] r1, r2 = r76, r22
    -- values: r1 = nil ; r2 = nil
    -- pool consts: Z="<table#12>", w="FromAxis", T="GetTangentOnCurve"
[pc=9027 op=30 L217] r174 = r85[140]   -- value: nil
    -- pool consts: O="info"
[pc=9028 op=17 L217] r3, r4 = r72, r52
    -- values: r3 = nil ; r4 = nil
    -- pool consts: w="Z", T="unpack"
[pc=9029 op=17 L217] r6, r7 = r14, r62
    -- values: r6 = nil ; r7 = nil
    -- pool consts: T="Frame"
[pc=9030 op=17 L217] r8, r9 = r74, r63
    -- values: r8 = nil ; r9 = nil
    -- pool consts: Z="Shuffle", T="X"
[pc=9031 op=17 L217] r10, r11 = r62, r26
    -- values: r10 = nil ; r11 = nil
    -- pool consts: Z="Angle", w="Frame", T="nil"
[pc=9032 op=43 L217] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: T="<table#13>", O="info"
[pc=9033 op=43 L217] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: T="<table#14>", O="info"
[pc=9034 op=2 L217] -- batch operand decryptor: decodes 8972 slots from pc 15 on; this slot becomes a no-op
    -- pool consts: Z="create", w="nil", T="nil"
[pc=9035 op=43 L217] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: T="<table#15>", O="info"
[pc=9036 op=33 L217] TF = 10 ; pc = 8952 + 1   -- MODE SWITCH -> loop 10
    -- pool consts: Z="nil", w="nil", T="Angle"
[pc=8953 op=76 L10] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: w="n", T="writei32"
[pc=8954 op=51 L10] r12, r13 = r45, r54
    -- values: r12 = nil ; r13 = nil
    -- pool consts: Z="The metatable is locked", w="c", T="<table#16>"
[pc=8955 op=29 L10] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: Z="The metatable is locked", w="Position", T="GetPositionOnCurve"
[pc=8955 op=51 L10] r14, r15 = r27, r124
    -- values: r14 = nil ; r15 = nil
    -- pool consts: Z="The metatable is locked", w="Position", T="GetPositionOnCurve"
[pc=8956 op=51 L10] r16, r17 = r121, r20
    -- values: r16 = nil ; r17 = nil
    -- pool consts: Z="The metatable is locked", w="GetAsync", T="Y"
[pc=8957 op=5 L10] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: T="NextNumber"
[pc=8958 op=51 L10] r18, r19 = r125, r49
    -- values: r18 = nil ; r19 = nil
    -- pool consts: Z="The metatable is locked", w="EnumType", T="number"
[pc=8959 op=51 L10] r20, r21 = r26, r45
    -- values: r20 = nil ; r21 = nil
    -- pool consts: Z="The metatable is locked", w="<table#17>", T="nil"
[pc=8960 op=51 L10] r22, r23 = r25, r67
    -- values: r22 = nil ; r23 = nil
    -- pool consts: Z="The metatable is locked", w="<table#18>", T="Folder"
[pc=8961 op=51 L10] r25, r26 = r126, r75
    -- values: r25 = nil ; r26 = nil
    -- pool consts: Z="The metatable is locked", w="byte", O="Folder"
[pc=8962 op=5 L10] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: T="NextNumber"
[pc=8963 op=23 L10] r56 = 8976   -- imm
    -- pool consts: w="nil", T="nil", O="Min"
    -- regs: 56: 9021 -> 8976
[pc=8964 op=12 L10] pc = 9061 + 1   -- jump -> 9062
    -- pool consts: w="nil", T="nil", O="nil"
[pc=9062 op=62 L10] pc = r56 (= 8976) + 1   -- computed jump -> 8977
    -- pool consts: Z="Frame", w="nil", T="Min"
[pc=8977 op=29 L10] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: w="offset", T="nil", O="GetPositionOnCurve"
[pc=8977 op=48 L10] r27 = r36   -- value: nil
    -- pool consts: w="offset", T="nil", O="GetPositionOnCurve"
[pc=8978 op=51 L10] r52, r53 = r32, r58
    -- values: r52 = nil ; r53 = nil
    -- pool consts: Z="The metatable is locked", w="NormalId", O="unpack"
[pc=8979 op=48 L10] r51 = r62   -- value: nil
    -- pool consts: w="Frame", T="nil", O="The metatable is locked"
[pc=8980 op=29 L10] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: w="FromValue", T="nil", O="NormalId"
[pc=8980 op=48 L10] r58 = r79   -- value: nil
    -- pool consts: w="FromValue", T="nil", O="NormalId"
[pc=8981 op=48 L10] r48 = r122   -- value: nil
    -- pool consts: w="n", T="nil"
[pc=8982 op=48 L10] r119 = r67   -- value: nil
    -- pool consts: w="<table#19>", T="nil", O="Axis"
[pc=8983 op=76 L10] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: w="n", T="writei32"
[pc=8984 op=48 L10] r57 = r34   -- value: nil
    -- pool consts: T="nil", O="<f"
[pc=8985 op=51 L10] r54, r55 = r67, r121
    -- values: r54 = nil ; r55 = nil
    -- pool consts: Z="The metatable is locked", w="Y", T="<table#20>"
[pc=8986 op=23 L10] r56 = 8964   -- imm
    -- pool consts: w="nil", T="nil", O="Min"
    -- regs: 56: 8976 -> 8964
[pc=8987 op=12 L10] pc = 9061 + 1   -- jump -> 9062
    -- pool consts: w="nil", T="nil", O="nil"
[pc=9062 op=62 L10] pc = r56 (= 8964) + 1   -- computed jump -> 8965
    -- pool consts: Z="Frame", w="nil", T="Min"
[pc=8965 op=5 L10] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: T="NextNumber"
[pc=8966 op=29 L10] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: w="IsClient", T="nil"
[pc=8966 op=48 L10] r74 = r59   -- value: nil
    -- pool consts: w="IsClient", T="nil"
[pc=8967 op=76 L10] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: w="n", T="writei32"
[pc=8968 op=48 L10] r67 = r122   -- value: nil
    -- pool consts: w="n", T="nil", O="<table#21>"
[pc=8969 op=5 L10] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: T="NextNumber"
[pc=8970 op=48 L10] r75 = r120   -- value: nil
    -- pool consts: w="string", T="nil", O="byte"
[pc=8971 op=48 L10] r72 = r124   -- value: nil
    -- pool consts: w="Position", T="nil", O="Z"
[pc=8972 op=48 L10] r49 = r44   -- value: nil
    -- pool consts: w="NextNumber", T="nil", O="EnumType"
[pc=8973 op=48 L10] r59 = r31   -- value: nil
    -- pool consts: w="Name", T="nil", O="IsClient"
[pc=8974 op=29 L10] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: w="Name", T="nil", O="FromAxis"
[pc=8974 op=48 L10] r76 = r31   -- value: nil
    -- pool consts: w="Name", T="nil", O="FromAxis"
[pc=8975 op=23 L10] r56 = 15   -- imm
    -- pool consts: w="nil", T="create", O="Min"
    -- regs: 56: 8964 -> 15
[pc=8976 op=12 L10] pc = 9061 + 1   -- jump -> 9062
    -- pool consts: w="nil", T="nil", O="nil"
[pc=9062 op=62 L10] pc = r56 (= 15) + 1   -- computed jump -> 16
    -- pool consts: Z="Frame", w="nil", T="Min"
[pc=16 op=29 L10] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: T="nil", O="X"
[pc=16 op=48 L10] r63 = r127   -- value: nil
    -- pool consts: T="nil", O="X"
[pc=17 op=48 L10] r62 = r120   -- value: nil
    -- pool consts: w="string", T="nil", O="Frame"
[pc=18 op=48 L10] r79 = r29   -- value: nil
    -- pool consts: w="__index", T="nil", O="FromValue"
[pc=19 op=48 L10] r81 = r36   -- value: nil
    -- pool consts: w="offset", T="nil"
[pc=20 op=51 L10] r120, r121 = r33, r124
    -- values: r120 = nil ; r121 = nil
    -- pool consts: Z="The metatable is locked", w="Position", O="string"
[pc=21 op=76 L10] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: w="n", T="writei32"
[pc=22 op=51 L10] r122, r123 = r126, r45
    -- values: r122 = nil ; r123 = nil
    -- pool consts: Z="The metatable is locked", w="<table#22>", O="n"
[pc=23 op=29 L10] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: Z="The metatable is locked", w="<table#23>", T="<table#24>"
[pc=23 op=51 L10] r124, r125 = r45, r45
    -- values: r124 = nil ; r125 = nil
    -- pool consts: Z="The metatable is locked", w="<table#23>", T="<table#24>"
[pc=24 op=51 L10] r126, r127 = r43, r34
    -- values: r126 = nil ; r127 = nil
    -- pool consts: Z="The metatable is locked", T="PostAsync"
[pc=25 op=51 L10] r128, r129 = r34, r40
    -- values: r128 = nil ; r129 = nil
    -- pool consts: Z="The metatable is locked", w="info", O="spawn"
[pc=26 op=76 L10] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: w="n", T="writei32"
[pc=27 op=76 L10] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: w="n", T="writei32"
[pc=28 op=0 L10] -- batch operand decryptor: decodes 8922 slots from pc 30 on; this slot becomes a no-op
    -- pool consts: w="nil", T="nil", O="nil"
[pc=29 op=23 L10] r56 = 665   -- imm
    -- pool consts: w="nil", T="<table#25>", O="Min"
    -- regs: 56: 15 -> 665
[pc=30 op=12 L10] pc = 9061 + 1   -- jump -> 9062
    -- pool consts: w="nil", T="nil", O="nil"
[pc=9062 op=62 L10] pc = r56 (= 665) + 1   -- computed jump -> 666
    -- pool consts: Z="Frame", w="nil", T="Min"
[pc=666 op=29 L10] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: Z="The metatable is locked"
[pc=666 op=51 L10] r130, r131 = r35, r33
    -- values: r130 = nil ; r131 = nil
    -- pool consts: Z="The metatable is locked"
[pc=667 op=5 L10] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: T="NextNumber"
[pc=668 op=76 L10] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: w="n", T="writei32"
[pc=669 op=51 L10] r132, r133 = r35, r36
    -- values: r132 = nil ; r133 = nil
    -- pool consts: Z="The metatable is locked", w="offset", O="nil"
[pc=670 op=29 L10] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: Z="The metatable is locked", w="nil"
[pc=670 op=51 L10] r134, r135 = r35, r30
    -- values: r134 = nil ; r135 = nil
    -- pool consts: Z="The metatable is locked", w="nil"
[pc=671 op=5 L10] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: T="NextNumber"
[pc=672 op=51 L10] r136, r137 = r28, r45
    -- values: r136 = nil ; r137 = nil
    -- pool consts: Z="The metatable is locked", w="<table#26>", T="Path2D"
[pc=673 op=51 L10] r138, r139 = r44, r44
    -- values: r138 = nil ; r139 = nil
    -- pool consts: Z="The metatable is locked", w="NextNumber", T="NextNumber"
[pc=674 op=51 L10] r140, r141 = r40, r37
    -- values: r140 = nil ; r141 = nil
    -- pool consts: Z="The metatable is locked", T="info"
[pc=675 op=76 L10] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: w="n", T="writei32"
[pc=676 op=23 L10] r56 = 4218   -- imm
    -- pool consts: w="nil", T="nil", O="Min"
    -- regs: 56: 665 -> 4218
[pc=677 op=12 L10] pc = 9061 + 1   -- jump -> 9062
    -- pool consts: w="nil", T="nil", O="nil"
[pc=9062 op=62 L10] pc = r56 (= 4218) + 1   -- computed jump -> 4219
    -- pool consts: Z="Frame", w="nil", T="Min"
[pc=4219 op=5 L10] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: T="NextNumber"
[pc=4220 op=51 L10] r142, r143 = r30, r40
    -- values: r142 = nil ; r143 = nil
    -- pool consts: Z="The metatable is locked", w="info", T="nil"
[pc=4221 op=51 L10] r144, r145 = r32, r39
    -- values: r144 = nil ; r145 = nil
    -- pool consts: Z="The metatable is locked", w="RequestAsync", O="GetLength"
[pc=4222 op=5 L10] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: T="NextNumber"
[pc=4223 op=29 L10] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: Z="The metatable is locked", T="info"
[pc=4223 op=51 L10] r146, r147 = r40, r32
    -- values: r146 = nil ; r147 = nil
    -- pool consts: Z="The metatable is locked", T="info"
[pc=4224 op=51 L10] r148, r149 = r35, r34
    -- values: r148 = nil ; r149 = nil
    -- pool consts: Z="The metatable is locked"
[pc=4225 op=51 L10] r150, r151 = r37, r3
    -- values: r150 = nil ; r151 = nil
    -- pool consts: Z="The metatable is locked"
[pc=4226 op=29 L10] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: Z="The metatable is locked", T="o"
[pc=4226 op=51 L10] r152, r153 = r4, r6
    -- values: r152 = nil ; r153 = nil
    -- pool consts: Z="The metatable is locked", T="o"
[pc=4227 op=76 L10] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: w="n", T="writei32"
[pc=4228 op=80 L10] -- batch operand decryptor: decodes 0 slots from pc 5461 on; this slot becomes a no-op
    -- pool consts: Z="len", w="nil", O="nil"
[pc=5462 op=33 L206] r154, r155 = r7, r8
    -- values: r154 = nil ; r155 = nil
    -- pool consts: Z="Abs", T="Shuffle", O="short_src"
[pc=5463 op=33 L206] r?, r?+1 = r?, r?
    -- values: r? = nil ; r?+1 = nil
[pc=5464 op=33 L206] r158, r159 = r11, r12
    -- values: r158 = nil ; r159 = nil
    -- pool consts: Z="Parent"
[pc=5465 op=33 L206] r160, r161 = r13, r14
    -- values: r160 = nil ; r161 = nil
    -- pool consts: Z="vector", O="Offset"
[pc=5466 op=63 L206] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: Z="<table#13>", w="Abs", O="len"
[pc=5467 op=33 L206] r162, r163 = r15, r16
    -- values: r162 = nil ; r163 = nil
    -- pool consts: Z="create", T="Value"
[pc=5468 op=63 L206] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: Z="<table#12>", w="Abs", O="len"
[pc=5469 op=33 L206] r164, r165 = r17, r18
    -- values: r164 = nil ; r165 = nil
    -- pool consts: T="Floor", O="<table#11>"
[pc=5470 op=46 L206] r167 = r19   -- value: nil
    -- pool consts: w="char", O="nil"
[pc=5471 op=63 L206] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: Z="<table#10>", w="Abs", O="len"
[pc=5472 op=166 L206] r56 = 3145   -- imm
    -- pool consts: Z="Min", T="nil", O="nil"
    -- regs: 56: 4218 -> 3145
[pc=5473 op=153 L206] pc = 9036 + 1   -- jump -> 9037
    -- pool consts: Z="nil", T="nil", O="nil"
[pc=9037 op=135 L206] pc = r56 (= 3145) + 1   -- computed jump -> 3146
    -- pool consts: Z="nil", w="yield", T="Min"
[pc=3146 op=63 L206] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: Z="<table#9>", w="Abs", O="len"
[pc=3147 op=102 L206] -- instruction decryptor: decodes this slot in place; re-executes as op ?
    -- pool consts: Z="GetAsync", w="char", O="nil"
[pc=3147 op=46 L206] r66 = r20   -- value: nil
    -- pool consts: Z="GetAsync", w="char", O="nil"
[pc=3148 op=63 L206] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: Z="<table#8>", w="Abs", O="len"
[pc=3149 op=33 L206] r168, r169 = r21, r22
    -- values: r168 = nil ; r169 = nil
    -- pool consts: Z="nfcnormalize", T="GetTangentOnCurve"
[pc=3150 op=33 L206] r170, r171 = r23, r25
    -- values: r170 = nil ; r171 = nil
    -- pool consts: T="Folder", O="match"
[pc=3151 op=63 L206] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: Z="<table#7>", w="Abs", O="len"
[pc=3152 op=63 L206] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: Z="<table#6>", w="Abs", O="len"
[pc=3153 op=33 L206] r172, r173 = r26, r27
    -- values: r172 = nil ; r173 = nil
    -- pool consts: Z="nil", T="GetPositionOnCurve"
[pc=3154 op=42 L206] if r64 (= 169) <= 128 then continue else pc = 3105 + 1   -- jumped to 3106
    -- pool consts: Z="nil", w="Cross", T="spawn"
[pc=3106 op=77 L206] -- batch operand decryptor: decodes 2383 slots from pc 258920084 on; this slot becomes a no-op
    -- pool consts: Z="nil", w="Abs", T="nil"
[pc=3107 op=63 L206] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: Z="<table#5>", w="Abs", O="len"
[pc=3108 op=77 L206] -- batch operand decryptor: decodes 2128 slots from pc 402467821 on; this slot becomes a no-op
    -- pool consts: Z="nil", w="Abs", T="nil"
[pc=3109 op=42 L206] if r64 (= 169) <= 193 then continue else pc = 1388 + 1   -- fell through
    -- pool consts: Z="nil", w="Cross"
[pc=3110 op=153 L206] pc = 4286 + 1   -- jump -> 4287
    -- pool consts: Z="nil", T="nil", O="nil"
[pc=4287 op=166 L206] r56 = 7783   -- imm
    -- pool consts: Z="Min", T="nil", O="nil"
    -- regs: 56: 3145 -> 7783
[pc=4288 op=153 L206] pc = 9036 + 1   -- jump -> 9037
    -- pool consts: Z="nil", T="nil", O="nil"
[pc=9037 op=135 L206] pc = r56 (= 7783) + 1   -- computed jump -> 7784
    -- pool consts: Z="nil", w="yield", T="Min"
[pc=7784 op=42 L206] if r64 (= 169) <= 160 then continue else pc = 7901 + 1   -- jumped to 7902
    -- pool consts: Z="nil", w="Cross", T="Offset"
[pc=7902 op=42 L206] if r64 (= 169) <= 176 then continue else pc = 7834 + 1   -- fell through
    -- pool consts: Z="nil", w="Cross"
[pc=7903 op=153 L206] pc = 6929 + 1   -- jump -> 6930
    -- pool consts: Z="nil", T="nil", O="nil"
[pc=6930 op=166 L206] r56 = 7848   -- imm
    -- pool consts: Z="Min", T="nil", O="nil"
    -- regs: 56: 7783 -> 7848
[pc=6931 op=153 L206] pc = 9036 + 1   -- jump -> 9037
    -- pool consts: Z="nil", T="nil", O="nil"
[pc=9037 op=135 L206] pc = r56 (= 7848) + 1   -- computed jump -> 7849
    -- pool consts: Z="nil", w="yield", T="Min"
[pc=7849 op=77 L206] -- batch operand decryptor: decodes 252 slots from pc 214440374 on; this slot becomes a no-op
    -- pool consts: Z="nil", w="Abs", T="nil"
[pc=7850 op=77 L206] -- batch operand decryptor: decodes 214 slots from pc 107561374 on; this slot becomes a no-op
    -- pool consts: Z="nil", w="Abs", T="nil"
[pc=7851 op=42 L206] if r64 (= 169) <= 168 then continue else pc = 8183 + 1   -- jumped to 8184
    -- pool consts: Z="nil", w="Cross"
[pc=8184 op=77 L206] -- batch operand decryptor: decodes 86 slots from pc 279953117 on; this slot becomes a no-op
    -- pool consts: Z="nil", w="Abs", T="nil"
[pc=8185 op=77 L206] -- batch operand decryptor: decodes 122 slots from pc 242994215 on; this slot becomes a no-op
    -- pool consts: Z="nil", w="Abs", T="nil"
[pc=8186 op=42 L206] if r64 (= 169) <= 172 then continue else pc = 8000 + 1   -- fell through
    -- pool consts: Z="nil", w="Cross"
[pc=8187 op=153 L206] pc = 8181 + 1   -- jump -> 8182
    -- pool consts: Z="nil", T="nil", O="nil"
[pc=8182 op=166 L206] r56 = 8089   -- imm
    -- pool consts: Z="Min", T="nil", O="nil"
    -- regs: 56: 7848 -> 8089
[pc=8183 op=153 L206] pc = 9036 + 1   -- jump -> 9037
    -- pool consts: Z="nil", T="nil", O="nil"
[pc=9037 op=135 L206] pc = r56 (= 8089) + 1   -- computed jump -> 8090
    -- pool consts: Z="nil", w="yield", T="Min"
[pc=8090 op=42 L206] if r64 (= 169) <= 170 then continue else pc = 8087 + 1   -- fell through
    -- pool consts: Z="nil", w="Cross", T="match"
[pc=8091 op=153 L206] pc = 8085 + 1   -- jump -> 8086
    -- pool consts: Z="nil", T="nil", O="nil"
[pc=8086 op=166 L206] r56 = 8153   -- imm
    -- pool consts: Z="Min", T="nil", O="nil"
    -- regs: 56: 8089 -> 8153
[pc=8087 op=153 L206] pc = 9036 + 1   -- jump -> 9037
    -- pool consts: Z="nil", T="nil", O="nil"
[pc=9037 op=135 L206] pc = r56 (= 8153) + 1   -- computed jump -> 8154
    -- pool consts: Z="nil", w="yield", T="Min"
[pc=8154 op=42 L206] if r64 (= 169) <= 169 then continue else pc = 8069 + 1   -- fell through
    -- pool consts: Z="nil", w="Cross"
[pc=8155 op=153 L206] pc = 8091 + 1   -- jump -> 8092
    -- pool consts: Z="nil", T="nil", O="nil"
[pc=8092 op=166 L206] r56 = 8168   -- imm
    -- pool consts: Z="Min", T="nil", O="nil"
    -- regs: 56: 8153 -> 8168
[pc=8093 op=153 L206] pc = 9036 + 1   -- jump -> 9037
    -- pool consts: Z="nil", T="nil", O="nil"
[pc=9037 op=135 L206] pc = r56 (= 8168) + 1   -- computed jump -> 8169
    -- pool consts: Z="nil", w="yield", T="Min"
[pc=8169 op=136 L206] r1 = bxor(nil, nil)
    -- pool consts: Z="<table#3>"
    -- regs: 1: nil -> 384878490
[pc=8170 op=57 L206] machine["z"] = "\n\t\t\t\t .@%?"
    -- pool consts: Z="nil", w="<f", T="\n\t\t\t\t .@%?"
[pc=8171 op=129 L206] r52 = task   -- Roblox task library
    -- pool consts: Z="nil", T="nil", O="unpack"
[pc=8172 op=75 L206] r53 = r52.cancel   -- value: nil
    -- pool consts: Z="cancel", w="byte", T=">I4"
