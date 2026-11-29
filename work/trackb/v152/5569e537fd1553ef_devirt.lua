-- devirtualized executed prefix of 5569e537fd1553ef (v15.2 family B program VM)
-- 248 executed steps over 211 unique pcs; modes (in order of first entry): tf=221, tf=37, tf=67
-- honest stop: r58 = task.cancel -- task is nil in the CLI sandbox (anti-tamper boundary; LESSONS 24)
-- ground truth: per-step probes (pc/op/TF + register snapshots) + post-stop operand dump; jump targets resolved from the trace itself

-- DECODED PROGRAM STRING CONSTANTS (80 unique, h-column of the operand arrays):
--   pc 1     "nil"
--   pc 1     "<I4"
--   pc 2     "<function>"
--   pc 3     "FromValue"
--   pc 4     "string"
--   pc 5     "table"
--   pc 5     "NextNumber"
--   pc 6     "__index"
--   pc 6     "codes"
--   pc 9     "NextUnitVector"
--   pc 10    "Frame"
--   pc 14    "Clone"
--   pc 16    "WaitForChild"
--   pc 18    "traceback"
--   pc 18    "Shuffle"
--   pc 22    "nfcnormalize"
--   pc 22    "Scale"
--   pc 28    "len"
--   pc 246   "<table#11>"
--   pc 2642  "Name"
--   pc 2646  "IsClient"
--   pc 5994  "create"
--   pc 5995  "unpack"
--   pc 5995  "<table#5>"
--   pc 5996  "<table#6>"
--   pc 5997  "CornerWedge"
--   pc 5997  "<table#7>"
--   pc 5999  "setstack"
--   pc 6002  "GetEnumItems"
--   pc 6002  "<table#8>"
--   pc 6003  "<table#9>"
--   pc 6949  "close"
--   pc 6950  "<table#14>"
--   pc 7167  "<table#17>"
--   pc 7504  "\n\t\t\t\t .@%?"
--   pc 7506  "cancel"
--   pc 7590  "<table#19>"
--   pc 7726  "<table#15>"
--   pc 7820  "<table#13>"
--   pc 8178  "LookVector"
--   pc 8179  "<table#16>"
--   pc 8226  "<table#12>"
--   pc 8404  "<table#18>"
--   pc 8678  "Parent"
--   pc 8678  "userdata"
--   pc 8743  "spawn"
--   pc 8743  "<table#10>"
--   pc 8787  "GetTangentOnCurve"
--   pc 8788  "setmetatable"
--   pc 8789  "Destroy"
--   pc 8800  "fromMatrix"
--   pc 8827  "Offset"
--   pc 8833  "Value"
--   pc 8835  "<table#3>"
--   pc 9199  "vector"
--   pc 9201  "getmetatable"
--   pc 9204  "offset"
--   pc 9206  "GetChildren"
--   pc 9209  "suspended"
--   pc 9209  "Path2D"
--   pc 9209  "The metatable is locked"
--   pc 9212  "tostring"
--   pc 9217  "GetPositionOnCurveArcLength"
--   pc 9232  "<table#4>"
--   pc 9239  "GetTangentOnCurveArcLength"
--   pc 9239  "NextInteger"
--   pc 9242  "<f"
--   pc 9242  "char"
--   pc 9242  ">f"
--   pc 9250  "IsServer"
--   pc 9252  "ScreenGui"
--   pc 9252  "new"
--   pc 9255  "GetPositionOnCurve"
--   pc 9256  "FromName"
--   pc 9260  "info"
--   pc 9262  "GetService"
--   pc 9266  "Connect"
--   pc 9268  "Folder"
--   pc 9270  "PointToWorldSpace"
--   pc 9275  "byte"

[pc=1 op=73 L221] r2 = pack(program arguments from 1 on)
    -- packed: "<table#1>"
    -- pool consts: h="nil", U="<I4"
    -- regs: 2: nil -> "<table#1>"
[pc=2 op=26 L221] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: w="<function>"
[pc=3 op=24 L221] -- instruction decryptor: decodes this slot in place; re-executes as op 1
    -- pool consts: w="FromValue"
[pc=3 op=1 L221] r82, r83 = r4, r58
    -- values: r82 = nil ; r83 = nil
    -- pool consts: w="FromValue"
[pc=4 op=1 L221] r84, r85 = r103, r95
    -- values: r84 = nil ; r85 = nil
    -- pool consts: z="string"
[pc=5 op=1 L221] r86, r87 = r58, r96
    -- values: r86 = nil ; r87 = nil
    -- pool consts: h="FromValue", w="table", z="NextNumber"
[pc=6 op=65 L221] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: h="__index", w="codes", z="nil"
[pc=7 op=24 L221] -- instruction decryptor: decodes this slot in place; re-executes as op 1
    -- pool consts: h="Y", z="j"
[pc=7 op=1 L221] r88, r89 = r108, r10
    -- values: r88 = nil ; r89 = nil
    -- pool consts: h="Y", z="j"
[pc=8 op=56 L221] r90 = r115   -- value: nil
    -- pool consts: w="nil"
[pc=9 op=77 L221] r127 = 10   -- imm
    -- pool consts: z="nil", U="NextUnitVector"
    -- regs: 127: nil -> 10
[pc=10 op=59 L221] pc = 27 + 1   -- jump -> 28
    -- pool consts: h="nil", w="nil", z="Frame"
[pc=28 op=7 L221] pc = r127 (= 10) + 1   -- computed jump -> 11
    -- pool consts: h="nil", z="nil", U="len"
[pc=11 op=65 L221] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: h="__index", w="codes", z="nil"
[pc=12 op=56 L221] r59 = r4   -- value: nil
    -- pool consts: w="nil"
[pc=13 op=26 L221] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: w="nil"
[pc=14 op=56 L221] r91 = r61   -- value: nil
    -- pool consts: h="Clone", w="nil"
[pc=15 op=26 L221] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: w="nil"
[pc=16 op=56 L221] r60 = r109   -- value: nil
    -- pool consts: w="nil", z="WaitForChild"
[pc=17 op=65 L221] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: h="__index", w="codes", z="nil"
[pc=18 op=24 L221] -- instruction decryptor: decodes this slot in place; re-executes as op 1
    -- pool consts: h="traceback", w="Shuffle"
[pc=18 op=1 L221] r92, r93 = r94, r79
    -- values: r92 = nil ; r93 = nil
    -- pool consts: h="traceback", w="Shuffle"
[pc=19 op=26 L221] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: w="nil"
[pc=20 op=1 L221] r94, r95 = r41, r23
    -- values: r94 = nil ; r95 = nil
    -- pool consts: h="a", z="traceback"
[pc=21 op=26 L221] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: w="nil"
[pc=22 op=56 L221] r71 = r78   -- value: nil
    -- pool consts: h="nfcnormalize", w="nil", z="Scale"
[pc=23 op=26 L221] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: w="nil"
[pc=24 op=26 L221] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: w="nil"
[pc=25 op=65 L221] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: h="__index", w="codes", z="nil"
[pc=26 op=77 L221] r127 = 9247   -- imm
    -- pool consts: h="nil", z="nil", U="NextUnitVector"
    -- regs: 127: 10 -> 9247
[pc=27 op=59 L221] pc = 27 + 1   -- jump -> 28
    -- pool consts: h="nil", w="nil", z="Frame"
[pc=28 op=7 L221] pc = r127 (= 9247) + 1   -- computed jump -> 9248
    -- pool consts: h="nil", z="nil", U="len"
[pc=9248 op=1 L221] r96, r97 = r12, r54
    -- values: r96 = nil ; r97 = nil
    -- pool consts: z="table"
[pc=9249 op=65 L221] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: h="__index", w="codes", z="nil"
[pc=9250 op=1 L221] r98, r99 = r28, r116
    -- values: r98 = nil ; r99 = nil
    -- pool consts: h="IsServer"
[pc=9251 op=65 L221] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: h="__index", w="codes", z="nil"
[pc=9252 op=24 L221] -- instruction decryptor: decodes this slot in place; re-executes as op 56
    -- pool consts: h="ScreenGui", w="nil", z="new"
[pc=9252 op=56 L221] r69 = r40   -- value: nil
    -- pool consts: h="ScreenGui", w="nil", z="new"
[pc=9253 op=56 L221] r100 = r31   -- value: nil
    -- pool consts: w="nil"
[pc=9254 op=26 L221] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: w="nil"
[pc=9255 op=56 L221] r46 = r42   -- value: nil
    -- pool consts: h="nil", w="nil", z="GetPositionOnCurve"
[pc=9256 op=56 L221] r101 = r49   -- value: nil
    -- pool consts: h="FromName", w="nil", z="Z"
[pc=9257 op=56 L221] r77 = r75   -- value: nil
    -- pool consts: h="NextUnitVector", w="nil"
[pc=9258 op=24 L221] -- instruction decryptor: decodes this slot in place; re-executes as op 56
    -- pool consts: w="nil"
[pc=9258 op=56 L221] r102 = r112   -- value: nil
    -- pool consts: w="nil"
[pc=9259 op=56 L221] r63 = r76   -- value: nil
    -- pool consts: w="nil"
[pc=9260 op=1 L221] r103, r104 = r75, r36
    -- values: r103 = nil ; r104 = nil
    -- pool consts: w="info"
[pc=9261 op=26 L221] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: w="nil"
[pc=9262 op=56 L221] r47 = r22   -- value: nil
    -- pool consts: h="GetService", w="nil"
[pc=9263 op=77 L221] r127 = 9236   -- imm
    -- pool consts: h="nil", z="nil", U="NextUnitVector"
    -- regs: 127: 9247 -> 9236
[pc=9264 op=59 L221] pc = 27 + 1   -- jump -> 28
    -- pool consts: h="nil", w="nil", z="Frame"
[pc=28 op=7 L221] pc = r127 (= 9236) + 1   -- computed jump -> 9237
    -- pool consts: h="nil", z="nil", U="len"
[pc=9237 op=24 L221] -- instruction decryptor: decodes this slot in place; re-executes as op 56
    -- pool consts: w="nil", z="Y"
[pc=9237 op=56 L221] r105 = r108   -- value: nil
    -- pool consts: w="nil", z="Y"
[pc=9238 op=56 L221] r68 = r5   -- value: nil
    -- pool consts: w="nil"
[pc=9239 op=1 L221] r106, r107 = r125, r45
    -- values: r106 = nil ; r107 = nil
    -- pool consts: w="GetTangentOnCurveArcLength", z="NextInteger"
[pc=9240 op=1 L221] r108, r109 = r15, r111
    -- values: r108 = nil ; r109 = nil
    -- pool consts: w="__index", z="Y"
[pc=9241 op=26 L221] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: w="nil"
[pc=9242 op=24 L221] -- instruction decryptor: decodes this slot in place; re-executes as op 1
    -- pool consts: h="<f", w="char", z=">f"
[pc=9242 op=1 L221] r110, r111 = r72, r13
    -- values: r110 = nil ; r111 = nil
    -- pool consts: h="<f", w="char", z=">f"
[pc=9243 op=56 L221] r112 = r7   -- value: nil
    -- pool consts: w="nil", z="len"
[pc=9244 op=65 L221] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: h="__index", w="codes", z="nil"
[pc=9245 op=56 L221] r81 = r41   -- value: nil
    -- pool consts: h="X", w="nil", z="a"
[pc=9246 op=77 L221] r127 = 9207   -- imm
    -- pool consts: h="nil", z="nil", U="NextUnitVector"
    -- regs: 127: 9236 -> 9207
[pc=9247 op=59 L221] pc = 27 + 1   -- jump -> 28
    -- pool consts: h="nil", w="nil", z="Frame"
[pc=28 op=7 L221] pc = r127 (= 9207) + 1   -- computed jump -> 9208
    -- pool consts: h="nil", z="nil", U="len"
[pc=9208 op=1 L221] r113, r114 = r28, r75
    -- values: r113 = nil ; r114 = nil
    -- pool consts: h="IsServer", z="C"
[pc=9209 op=1 L221] r52, r53 = r122, r24
    -- values: r52 = nil ; r53 = nil
    -- pool consts: h="suspended", w="Path2D", z="The metatable is locked"
[pc=9210 op=24 L221] -- instruction decryptor: decodes this slot in place; re-executes as op 1
    -- pool consts: h="IsServer", w="nil"
[pc=9210 op=1 L221] r115, r116 = r28, r67
    -- values: r115 = nil ; r116 = nil
    -- pool consts: h="IsServer", w="nil"
[pc=9211 op=26 L221] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: w="nil"
[pc=9212 op=1 L221] r117, r118 = r10, r14
    -- values: r117 = nil ; r118 = nil
    -- pool consts: z="tostring"
[pc=9213 op=27 L221] r45 = pack(r46 .. r45)  -- n=0
    -- packed: "<table#2>"
    -- pool consts: h="GetTangentOnCurveArcLength", w="GetTangentOnCurveArcLength", z="nil"
    -- regs: 45: nil -> "<table#2>"
[pc=9214 op=77 L221] r67 = 146   -- imm
    -- pool consts: w="nil", z="nil", U="NextUnitVector"
    -- regs: 67: nil -> 146
[pc=9215 op=24 L221] -- instruction decryptor: decodes this slot in place; re-executes as op 56
    -- pool consts: w="nil", z="GetPositionOnCurve"
[pc=9215 op=56 L221] r14 = r42   -- value: nil
    -- pool consts: w="nil", z="GetPositionOnCurve"
[pc=9216 op=65 L221] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: h="__index", w="codes", z="nil"
[pc=9217 op=56 L221] r3 = r79   -- value: nil
    -- pool consts: h="GetPositionOnCurveArcLength", w="nil", z="Shuffle"
[pc=9218 op=26 L221] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: w="nil"
[pc=9219 op=77 L221] r127 = 9195   -- imm
    -- pool consts: h="nil", z="nil", U="NextUnitVector"
    -- regs: 127: 9207 -> 9195
[pc=9220 op=59 L221] pc = 27 + 1   -- jump -> 28
    -- pool consts: h="nil", w="nil", z="Frame"
[pc=28 op=7 L221] pc = r127 (= 9195) + 1   -- computed jump -> 9196
    -- pool consts: h="nil", z="nil", U="len"
[pc=9196 op=56 L221] r1 = r13   -- value: nil
    -- pool consts: w="nil", z="char"
[pc=9197 op=26 L221] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: w="nil"
[pc=9198 op=26 L221] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: w="nil"
[pc=9199 op=24 L221] -- instruction decryptor: decodes this slot in place; re-executes as op 1
    -- pool consts: h="vector", w="Scale"
[pc=9199 op=1 L221] r4, r5 = r9, r78
    -- values: r4 = nil ; r5 = nil
    -- pool consts: h="vector", w="Scale"
[pc=9200 op=65 L221] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: h="__index", w="codes", z="nil"
[pc=9201 op=1 L221] r6, r7 = r30, r22
    -- values: r6 = nil ; r7 = nil
    -- pool consts: h="getmetatable"
[pc=9202 op=1 L221] r8, r9 = r76, r119
    -- values: r8 = nil ; r9 = nil
[pc=9203 op=26 L221] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: w="nil"
[pc=9204 op=24 L221] -- instruction decryptor: decodes this slot in place; re-executes as op 1
    -- pool consts: h="offset", w="suspended"
[pc=9204 op=1 L221] r10, r11 = r64, r122
    -- values: r10 = nil ; r11 = nil
    -- pool consts: h="offset", w="suspended"
[pc=9205 op=26 L221] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: w="nil"
[pc=9206 op=30 L221] TF = 37 ; pc = 9264 + 1   -- MODE SWITCH -> loop L2
    -- pool consts: h="GetChildren", w="nil", z="nil"
[pc=9265 op=0 L37] r12, r13 = r30, r55
    -- values: r12 = nil ; r13 = nil
    -- pool consts: h="getmetatable", U="nil"
[pc=9266 op=65 L37] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: h="<I4", z="Connect", U="Z"
[pc=9267 op=29 L37] -- instruction decryptor: decodes this slot in place; re-executes as op 0
    -- pool consts: w="Path2D", U="nil"
[pc=9267 op=0 L37] r15, r16 = r55, r24
    -- values: r15 = nil ; r16 = nil
    -- pool consts: w="Path2D", U="nil"
[pc=9268 op=0 L37] r17, r18 = r121, r80
    -- values: r17 = nil ; r18 = nil
    -- pool consts: h="nil", w="Folder", U="nil"
[pc=9269 op=65 L37] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: h="<I4", z="Connect", U="Z"
[pc=9270 op=36 L37] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: h="Path2D", w="PointToWorldSpace", U="Z"
[pc=9271 op=29 L37] -- instruction decryptor: decodes this slot in place; re-executes as op 0
    -- pool consts: w="a", U="nil"
[pc=9271 op=0 L37] r19, r20 = r124, r41
    -- values: r19 = nil ; r20 = nil
    -- pool consts: w="a", U="nil"
[pc=9272 op=36 L37] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: h="Path2D", w="PointToWorldSpace", U="Z"
[pc=9273 op=36 L37] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: h="Path2D", w="PointToWorldSpace", U="Z"
[pc=9274 op=36 L37] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: h="Path2D", w="PointToWorldSpace", U="Z"
[pc=9275 op=0 L37] r21, r22 = r58, r76
    -- values: r21 = nil ; r22 = nil
    -- pool consts: h="FromValue", z="byte", U="nil"
[pc=9276 op=15 L37] -- batch operand decryptor: decodes 9167 slots from pc 229385477 on; this slot becomes a no-op
    -- pool consts: h="nil", w="nil", z="IsServer"
[pc=9277 op=36 L37] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: h="Path2D", w="PointToWorldSpace", U="Z"
[pc=9278 op=3 L37] r127 = 8785   -- imm
    -- pool consts: w="nil", z="nil", U="GetPositionOnCurveArcLength"
    -- regs: 127: 9195 -> 8785
[pc=9279 op=59 L37] pc = 9206 + 1   -- jump -> 9207
    -- pool consts: h="nil", w="nil", z="nil"
[pc=9207 op=4 L37] pc = r127 (= 8785) + 1   -- computed jump -> 8786
    -- pool consts: w="nil", z="nil"
[pc=8786 op=45 L37] r23 = r119   -- value: nil
    -- pool consts: z="nil", U="GetTangentOnCurveArcLength"
[pc=8787 op=0 L37] r25, r26 = r25, r30
    -- values: r25 = nil ; r26 = nil
    -- pool consts: h="GetTangentOnCurve", w="getmetatable", z="GetTangentOnCurve"
[pc=8788 op=45 L37] r43 = r61   -- value: nil
    -- pool consts: w="setmetatable", z="nil", U="GetTangentOnCurveArcLength"
[pc=8789 op=45 L37] r58 = r44   -- value: nil
    -- pool consts: h="Destroy", w="FromValue", z="nil"
[pc=8790 op=45 L37] r57 = r75   -- value: nil
    -- pool consts: z="nil", U="GetTangentOnCurveArcLength"
[pc=8791 op=45 L37] r44 = r61   -- value: nil
    -- pool consts: w="Destroy", z="nil", U="GetTangentOnCurveArcLength"
[pc=8792 op=36 L37] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: h="Path2D", w="PointToWorldSpace", U="Z"
[pc=8793 op=45 L37] r50 = r31   -- value: nil
    -- pool consts: z="nil", U="GetTangentOnCurveArcLength"
[pc=8794 op=45 L37] r75 = r30   -- value: nil
    -- pool consts: h="getmetatable", z="nil", U="GetTangentOnCurveArcLength"
[pc=8795 op=29 L37] -- instruction decryptor: decodes this slot in place; re-executes as op 45
    -- pool consts: h="Folder", w="Z", z="nil"
[pc=8795 op=45 L37] r49 = r80   -- value: nil
    -- pool consts: h="Folder", w="Z", z="nil"
[pc=8796 op=36 L37] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: h="Path2D", w="PointToWorldSpace", U="Z"
[pc=8797 op=45 L37] r66 = r78   -- value: nil
    -- pool consts: h="Scale", z="nil", U="GetTangentOnCurveArcLength"
[pc=8798 op=36 L37] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: h="Path2D", w="PointToWorldSpace", U="Z"
[pc=8799 op=29 L37] -- instruction decryptor: decodes this slot in place; re-executes as op 45
    -- pool consts: z="nil", U="GetTangentOnCurveArcLength"
[pc=8799 op=45 L37] r65 = r31   -- value: nil
    -- pool consts: z="nil", U="GetTangentOnCurveArcLength"
[pc=8800 op=3 L37] r127 = 466   -- imm
    -- pool consts: w="fromMatrix", z="nil", U="GetPositionOnCurveArcLength"
    -- regs: 127: 8785 -> 466
[pc=8801 op=59 L37] pc = 9206 + 1   -- jump -> 9207
    -- pool consts: h="nil", w="nil", z="nil"
[pc=9207 op=4 L37] pc = r127 (= 466) + 1   -- computed jump -> 467
    -- pool consts: w="nil", z="nil"
[pc=467 op=65 L37] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: h="<I4", z="Connect", U="Z"
[pc=468 op=29 L37] -- instruction decryptor: decodes this slot in place; re-executes as op 45
    -- pool consts: h="info", z="nil", U="GetTangentOnCurveArcLength"
[pc=468 op=45 L37] r76 = r36   -- value: nil
    -- pool consts: h="info", z="nil", U="GetTangentOnCurveArcLength"
[pc=469 op=65 L37] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: h="<I4", z="Connect", U="Z"
[pc=470 op=45 L37] r61 = r55   -- value: nil
    -- pool consts: z="nil", U="GetTangentOnCurveArcLength"
[pc=471 op=45 L37] r78 = r64   -- value: nil
    -- pool consts: h="offset", w="Scale", z="nil"
[pc=472 op=65 L37] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: h="<I4", z="Connect", U="Z"
[pc=473 op=29 L37] -- instruction decryptor: decodes this slot in place; re-executes as op 45
    -- pool consts: z="nil", U="GetTangentOnCurveArcLength"
[pc=473 op=45 L37] r62 = r54   -- value: nil
    -- pool consts: z="nil", U="GetTangentOnCurveArcLength"
[pc=474 op=45 L37] r80 = r120   -- value: nil
    -- pool consts: w="Folder", z="nil", U="GetTangentOnCurveArcLength"
[pc=475 op=36 L37] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: h="Path2D", w="PointToWorldSpace", U="Z"
[pc=476 op=45 L37] r24 = r40   -- value: nil
    -- pool consts: h="new", w="Path2D", z="nil"
[pc=477 op=36 L37] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: h="Path2D", w="PointToWorldSpace", U="Z"
[pc=478 op=3 L37] r127 = 2621   -- imm
    -- pool consts: w="nil", z="nil", U="GetPositionOnCurveArcLength"
    -- regs: 127: 466 -> 2621
[pc=479 op=59 L37] pc = 9206 + 1   -- jump -> 9207
    -- pool consts: h="nil", w="nil", z="nil"
[pc=9207 op=4 L37] pc = r127 (= 2621) + 1   -- computed jump -> 2622
    -- pool consts: w="nil", z="nil"
[pc=2622 op=65 L37] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: h="<I4", z="Connect", U="Z"
[pc=2623 op=0 L37] r55, r56 = r119, r54
    -- values: r55 = nil ; r56 = nil
    -- pool consts: U="nil"
[pc=2624 op=36 L37] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: h="Path2D", w="PointToWorldSpace", U="Z"
[pc=2625 op=45 L37] r54 = r79   -- value: nil
    -- pool consts: h="Shuffle", z="nil", U="GetTangentOnCurveArcLength"
[pc=2626 op=65 L37] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: h="<I4", z="Connect", U="Z"
[pc=2627 op=45 L37] r79 = r41   -- value: nil
    -- pool consts: h="a", w="Shuffle", z="nil"
[pc=2628 op=29 L37] -- instruction decryptor: decodes this slot in place; re-executes as op 0
    -- pool consts: h="offset", w="GetChildren", U="nil"
[pc=2628 op=0 L37] r119, r120 = r64, r37
    -- values: r119 = nil ; r120 = nil
    -- pool consts: h="offset", w="GetChildren", U="nil"
[pc=2629 op=29 L37] -- instruction decryptor: decodes this slot in place; re-executes as op 0
    -- pool consts: z="nil", U="nil"
[pc=2629 op=0 L37] r121, r122 = r35, r70
    -- values: r121 = nil ; r122 = nil
    -- pool consts: z="nil", U="nil"
[pc=2630 op=65 L37] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: h="<I4", z="Connect", U="Z"
[pc=2631 op=0 L37] r123, r124 = r27, r32
    -- values: r123 = nil ; r124 = nil
    -- pool consts: h="Frame", U="nil"
[pc=2632 op=0 L37] r125, r126 = r72, r29
    -- values: r125 = nil ; r126 = nil
    -- pool consts: h="<f", U="nil"
[pc=2633 op=3 L37] r127 = 8677   -- imm
    -- pool consts: w="nil", z="nil", U="GetPositionOnCurveArcLength"
    -- regs: 127: 2621 -> 8677
[pc=2634 op=59 L37] pc = 9206 + 1   -- jump -> 9207
    -- pool consts: h="nil", w="nil", z="nil"
[pc=9207 op=4 L37] pc = r127 (= 8677) + 1   -- computed jump -> 8678
    -- pool consts: w="nil", z="nil"
[pc=8678 op=0 L37] r128, r129 = r36, r38
    -- values: r128 = nil ; r129 = nil
    -- pool consts: h="info", w="Parent", z="userdata"
[pc=8679 op=0 L37] r130, r131 = r72, r34
    -- values: r130 = nil ; r131 = nil
    -- pool consts: h="<f", U="nil"
[pc=8680 op=36 L37] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: h="Path2D", w="PointToWorldSpace", U="Z"
[pc=8681 op=0 L37] r132, r133 = r41, r64
    -- values: r132 = nil ; r133 = nil
    -- pool consts: h="a", w="offset", z="<function>"
[pc=8682 op=29 L37] -- instruction decryptor: decodes this slot in place; re-executes as op 45
    -- pool consts: h="offset", w="<f", z="nil"
[pc=8682 op=45 L37] r72 = r64   -- value: nil
    -- pool consts: h="offset", w="<f", z="nil"
[pc=8683 op=0 L37] r134, r135 = r48, r37
    -- values: r134 = nil ; r135 = nil
    -- pool consts: w="GetChildren", U="nil"
[pc=8684 op=3 L37] r127 = 2638   -- imm
    -- pool consts: w="nil", z="nil", U="GetPositionOnCurveArcLength"
    -- regs: 127: 8677 -> 2638
[pc=8685 op=59 L37] pc = 9206 + 1   -- jump -> 9207
    -- pool consts: h="nil", w="nil", z="nil"
[pc=9207 op=4 L37] pc = r127 (= 2638) + 1   -- computed jump -> 2639
    -- pool consts: w="nil", z="nil"
[pc=2639 op=65 L37] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: h="<I4", z="Connect", U="Z"
[pc=2640 op=0 L37] r136, r137 = r35, r64
    -- values: r136 = nil ; r137 = nil
    -- pool consts: w="offset", U="nil"
[pc=2641 op=29 L37] -- instruction decryptor: decodes this slot in place; re-executes as op 0
    -- pool consts: h="new", w="getmetatable", z="nil"
[pc=2641 op=0 L37] r138, r139 = r40, r30
    -- values: r138 = nil ; r139 = nil
    -- pool consts: h="new", w="getmetatable", z="nil"
[pc=2642 op=0 L37] r140, r141 = r40, r39
    -- values: r140 = nil ; r141 = nil
    -- pool consts: h="new", w="Name", z="nil"
[pc=2643 op=29 L37] -- instruction decryptor: decodes this slot in place; re-executes as op 0
    -- pool consts: h="a", w="Name", z="nil"
[pc=2643 op=0 L37] r142, r143 = r41, r39
    -- values: r142 = nil ; r143 = nil
    -- pool consts: h="a", w="Name", z="nil"
[pc=2644 op=45 L37] r48 = r31   -- value: nil
    -- pool consts: z="nil", U="GetTangentOnCurveArcLength"
[pc=2645 op=45 L37] r70 = r34   -- value: nil
    -- pool consts: z="nil", U="GetTangentOnCurveArcLength"
[pc=2646 op=45 L37] r64 = r33   -- value: nil
    -- pool consts: h="IsClient", w="offset", z="nil"
[pc=2647 op=39 L37] TF = 67 ; pc = 8821 + 1   -- MODE SWITCH -> loop L3
    -- pool consts: h="nil", w="nil", z="nil"
[pc=8822 op=77 L67] r144, r145 = r32, r36
    -- values: r144 = nil ; r145 = nil
    -- pool consts: w="info", U="NextUnitVector"
[pc=8823 op=66 L67] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: w="IsClient"
[pc=8824 op=77 L67] r146, r147 = r40, r32
    -- values: r146 = nil ; r147 = nil
    -- pool consts: h="new", U="NextUnitVector"
[pc=8825 op=77 L67] r148, r149 = r42, r29
    -- values: r148 = nil ; r149 = nil
    -- pool consts: h="GetPositionOnCurve", U="NextUnitVector"
[pc=8826 op=77 L67] r150, r151 = r27, r4
    -- values: r150 = nil ; r151 = nil
    -- pool consts: h="Frame", U="NextUnitVector"
[pc=8827 op=77 L67] r152, r153 = r5, r6
    -- values: r152 = nil ; r153 = nil
    -- pool consts: z="Offset", U="NextUnitVector"
[pc=8828 op=66 L67] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: w="IsClient"
[pc=8829 op=66 L67] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: w="IsClient"
[pc=8830 op=77 L67] r154, r155 = r7, r8
    -- values: r154 = nil ; r155 = nil
    -- pool consts: h="len", U="NextUnitVector"
[pc=8831 op=31 L67] -- instruction decryptor: decodes this slot in place; re-executes as op 77
    -- pool consts: h="vector", U="NextUnitVector"
[pc=8831 op=77 L67] r156, r157 = r9, r10
    -- values: r156 = nil ; r157 = nil
    -- pool consts: h="vector", U="NextUnitVector"
[pc=8832 op=66 L67] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: w="IsClient"
[pc=8833 op=77 L67] r158, r159 = r11, r12
    -- values: r158 = nil ; r159 = nil
    -- pool consts: h="Value", z="nil", U="NextUnitVector"
[pc=8834 op=3 L67] r127 = 5991   -- imm
    -- pool consts: h="nil", w="nil", U="GetPositionOnCurveArcLength"
    -- regs: 127: 2638 -> 5991
[pc=8835 op=131 L67] pc = 9231 + 1   -- jump -> 9232
    -- pool consts: h="nil", w="nil", z="nil"
[pc=9232 op=133 L67] pc = r127 (= 5991) + 1   -- computed jump -> 5992
    -- pool consts: w="nil", z="nil", U="<table#4>"
[pc=5992 op=77 L67] r160, r161 = r13, r15
    -- values: r160 = nil ; r161 = nil
    -- pool consts: h="char", z="nil", U="NextUnitVector"
[pc=5993 op=66 L67] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: w="IsClient"
[pc=5994 op=77 L67] r162, r163 = r16, r17
    -- values: r162 = nil ; r163 = nil
    -- pool consts: h="create", U="NextUnitVector"
[pc=5995 op=155 L67] r164 = r18   -- value: nil
    -- pool consts: h="unpack", z="nil", U="<table#5>"
[pc=5996 op=155 L67] r73 = r19   -- value: nil
    -- pool consts: w="<I4", z="nil", U="<table#6>"
[pc=5997 op=155 L67] r166 = r20   -- value: nil
    -- pool consts: h="CornerWedge", z="nil", U="<table#7>"
[pc=5998 op=66 L67] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: w="IsClient"
[pc=5999 op=77 L67] r168, r169 = r21, r22
    -- values: r168 = nil ; r169 = nil
    -- pool consts: h="byte", z="setstack", U="NextUnitVector"
[pc=6000 op=66 L67] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: w="IsClient"
[pc=6001 op=77 L67] r170, r171 = r23, r25
    -- values: r170 = nil ; r171 = nil
    -- pool consts: w="GetTangentOnCurve", U="NextUnitVector"
[pc=6002 op=100 L67] -- instruction decryptor: decodes this slot in place; re-executes as op 155
    -- pool consts: h="Connect", w="GetEnumItems", z="nil"
[pc=6002 op=155 L67] r172 = r26   -- value: nil
    -- pool consts: h="Connect", w="GetEnumItems", z="nil"
[pc=6003 op=47 L67] if r67 (= 146) <= 133 then continue else pc = 8739 + 1   -- jumped to 8740
    -- pool consts: h="nil", w="nil", z="<table#9>"
[pc=8740 op=140 L67] -- batch operand decryptor: decodes 2158 slots from pc 70731176 on; this slot becomes a no-op
    -- pool consts: h="nil", w="nil", z="nil"
[pc=8741 op=140 L67] -- batch operand decryptor: decodes 2223 slots from pc 341572312 on; this slot becomes a no-op
    -- pool consts: h="nil", w="nil", z="nil"
[pc=8742 op=47 L67] if r67 (= 146) <= 200 then continue else pc = 5403 + 1   -- fell through
    -- pool consts: h="nil", w="nil", z="<function>"
[pc=8743 op=131 L67] pc = 244 + 1   -- jump -> 245
    -- pool consts: h="nil", w="nil", z="spawn"
[pc=245 op=3 L67] r127 = 8223   -- imm
    -- pool consts: h="nil", w="nil", U="GetPositionOnCurveArcLength"
    -- regs: 127: 5991 -> 8223
[pc=246 op=131 L67] pc = 9231 + 1   -- jump -> 9232
    -- pool consts: h="nil", w="nil", z="nil"
[pc=9232 op=133 L67] pc = r127 (= 8223) + 1   -- computed jump -> 8224
    -- pool consts: w="nil", z="nil", U="<table#4>"
[pc=8224 op=66 L67] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: w="IsClient"
[pc=8225 op=47 L67] if r67 (= 146) <= 166 then continue else pc = 7720 + 1   -- fell through
    -- pool consts: h="nil", w="nil", U="GetService"
[pc=8226 op=131 L67] pc = 7818 + 1   -- jump -> 7819
    -- pool consts: h="nil", w="nil", z="nil"
[pc=7819 op=3 L67] r127 = 6948   -- imm
    -- pool consts: h="nil", w="nil", U="GetPositionOnCurveArcLength"
    -- regs: 127: 8223 -> 6948
[pc=7820 op=131 L67] pc = 9231 + 1   -- jump -> 9232
    -- pool consts: h="nil", w="nil", z="nil"
[pc=9232 op=133 L67] pc = r127 (= 6948) + 1   -- computed jump -> 6949
    -- pool consts: w="nil", z="nil", U="<table#4>"
[pc=6949 op=47 L67] if r67 (= 146) <= 149 then continue else pc = 7714 + 1   -- fell through
    -- pool consts: h="nil", w="nil", z="close"
[pc=6950 op=131 L67] pc = 7724 + 1   -- jump -> 7725
    -- pool consts: h="nil", w="nil", z="nil"
[pc=7725 op=3 L67] r127 = 8380   -- imm
    -- pool consts: h="nil", w="nil", U="GetPositionOnCurveArcLength"
    -- regs: 127: 6948 -> 8380
[pc=7726 op=131 L67] pc = 9231 + 1   -- jump -> 9232
    -- pool consts: h="nil", w="nil", z="nil"
[pc=9232 op=133 L67] pc = r127 (= 8380) + 1   -- computed jump -> 8381
    -- pool consts: w="nil", z="nil", U="<table#4>"
[pc=8381 op=47 L67] if r67 (= 146) <= 141 then continue else pc = 6582 + 1   -- jumped to 6583
    -- pool consts: h="nil", w="nil", z="nil"
[pc=6583 op=47 L67] if r67 (= 146) <= 145 then continue else pc = 8177 + 1   -- jumped to 8178
    -- pool consts: h="nil", w="nil", U="GetService"
[pc=8178 op=47 L67] if r67 (= 146) <= 147 then continue else pc = 8033 + 1   -- fell through
    -- pool consts: h="nil", w="nil", z="LookVector"
[pc=8179 op=131 L67] pc = 7165 + 1   -- jump -> 7166
    -- pool consts: h="nil", w="nil", z="nil"
[pc=7166 op=3 L67] r127 = 8402   -- imm
    -- pool consts: h="nil", w="nil", U="GetPositionOnCurveArcLength"
    -- regs: 127: 8380 -> 8402
[pc=7167 op=131 L67] pc = 9231 + 1   -- jump -> 9232
    -- pool consts: h="nil", w="nil", z="nil"
[pc=9232 op=133 L67] pc = r127 (= 8402) + 1   -- computed jump -> 8403
    -- pool consts: w="nil", z="nil", U="<table#4>"
[pc=8403 op=47 L67] if r67 (= 146) <= 146 then continue else pc = 8268 + 1   -- fell through
    -- pool consts: h="nil", w="nil", U="GetService"
[pc=8404 op=131 L67] pc = 7588 + 1   -- jump -> 7589
    -- pool consts: h="nil", w="nil", z="nil"
[pc=7589 op=3 L67] r127 = 7502   -- imm
    -- pool consts: h="nil", w="nil", U="GetPositionOnCurveArcLength"
    -- regs: 127: 8402 -> 7502
[pc=7590 op=131 L67] pc = 9231 + 1   -- jump -> 9232
    -- pool consts: h="nil", w="nil", z="nil"
[pc=9232 op=133 L67] pc = r127 (= 7502) + 1   -- computed jump -> 7503
    -- pool consts: w="nil", z="nil", U="<table#4>"
[pc=7503 op=40 L67] r3 = bxor(nil, nil)
    -- pool consts: h="GetPositionOnCurveArcLength", U="new"
    -- regs: 3: nil -> 343894966
[pc=7504 op=128 L67] machine["F"] = "\n\t\t\t\t .@%?"
    -- pool consts: h="nil", w="F", z="\n\t\t\t\t .@%?"
[pc=7505 op=35 L67] r43 = task   -- Roblox task library
    -- pool consts: w="setmetatable", z="nil"
[pc=7506 op=20 L67] r58 = r43.cancel   -- value: nil
    -- pool consts: h="cancel", w="setmetatable", z="FromValue"
