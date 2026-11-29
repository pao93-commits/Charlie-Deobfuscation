-- devirtualized executed prefix of fb22d7e487fceab2 (v15.2 family B program VM)
-- 258 executed steps over 221 unique pcs; modes (in order of first entry): tf=1, tf=2, tf=3, tf=4
-- honest stop: r58 = task.cancel -- task is nil in the CLI sandbox (anti-tamper boundary; LESSONS 24)
-- ground truth: per-step probes (pc/op/TF + register snapshots) + post-stop operand dump; jump targets resolved from the trace itself

-- DECODED PROGRAM STRING CONSTANTS (83 unique, h-column of the operand arrays):
--   pc 1     "nil"
--   pc 1     "GetLength"
--   pc 1     "The metatable is locked"
--   pc 44    "codepoint"
--   pc 45    "Parent"
--   pc 45    "rrotate"
--   pc 45    "Destroy"
--   pc 46    "IsServer"
--   pc 46    "Angle"
--   pc 49    "Magnitude"
--   pc 49    "utf8"
--   pc 49    "lastlinedefined"
--   pc 50    "new"
--   pc 56    "<table#7>"
--   pc 91    "GetAsync"
--   pc 91    "Unit"
--   pc 93    "<table#5>"
--   pc 93    "ë¢ì¶ë§¦ë½§ë¼ê°¦ë²«"
--   pc 94    "<f"
--   pc 95    "slnaf"
--   pc 95    "Frame"
--   pc 96    "Random"
--   pc 194   "Scale"
--   pc 3643  "Top"
--   pc 4048  "band"
--   pc 4573  "nfcnormalize"
--   pc 4574  "\n\t\t\t\t .@%?"
--   pc 4574  ">f"
--   pc 4575  "task"
--   pc 4576  "cancel"
--   pc 4834  "GetTangentOnCurveArcLength"
--   pc 4835  "FromName"
--   pc 4835  "number"
--   pc 4837  "offset"
--   pc 4837  "Wait"
--   pc 4838  "IsClient"
--   pc 4838  "GetPositionOnCurveArcLength"
--   pc 4839  "Sign"
--   pc 4840  "NextInteger"
--   pc 4840  "rawequal"
--   pc 4844  "<table#6>"
--   pc 4883  "<table#3>"
--   pc 5111  "<table#4>"
--   pc 6543  "GetMaxControlPoints"
--   pc 6543  "<function>"
--   pc 9825  "Enum"
--   pc 9827  "Size"
--   pc 9828  "len"
--   pc 9831  "IsA"
--   pc 9833  "<table#8>"
--   pc 9834  "char"
--   pc 9834  "userdata"
--   pc 9835  "<table#15>"
--   pc 9838  "Clone"
--   pc 9839  "ScreenGui"
--   pc 9840  "Shuffle"
--   pc 9841  "<table#14>"
--   pc 9842  "Path2D"
--   pc 9842  "writeu8"
--   pc 9848  "string"
--   pc 9852  "EnumType"
--   pc 9853  "NextUnitVector"
--   pc 9854  "Connect"
--   pc 9855  "create"
--   pc 9861  "readu8"
--   pc 9863  ">I4"
--   pc 9864  "__index"
--   pc 9866  "<table#9>"
--   pc 9869  "»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm?"
--   pc 9872  "<table#13>"
--   pc 9877  "<table#12>"
--   pc 9881  "<table#11>"
--   pc 9883  "running"
--   pc 9884  "<table#10>"
--   pc 9894  "<table#20>"
--   pc 9907  "<table#21>"
--   pc 9930  "<table#19>"
--   pc 9933  "<table#18>"
--   pc 9934  "<table#17>"
--   pc 9935  "<table#16>"
--   pc 9958  "FromAxis"
--   pc 9958  "Axis"
--   pc 9960  "nfdnormalize"

[pc=9953 op=7 L1] r22 = pack(program arguments from 1 on)
    -- packed: "<table#1>"
    -- pool consts: x="Scale", t="nil", E="nfcnormalize"
    -- regs: 22: nil -> "<table#1>"
[pc=9954 op=169 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
[pc=9955 op=2 L1] r90, r91 = r5, r71
    -- values: r90 = nil ; r91 = nil
    -- pool consts: E="Z"
[pc=9956 op=169 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
[pc=9957 op=150 L1] -- instruction decryptor: decodes this slot in place; re-executes as op 2
    -- pool consts: x="__index", E="new"
[pc=9957 op=2 L1] r92, r93 = r81, r33
    -- values: r92 = nil ; r93 = nil
    -- pool consts: x="__index", E="new"
[pc=9958 op=121 L1] r0, r1 = r["FromAxis"], r[-0.125]
    -- values: r0 = nil ; r1 = nil
    -- pool consts: t="FromAxis", E="nil", u="Axis"
[pc=9959 op=2 L1] r94, r95 = r34, r16
    -- values: r94 = nil ; r95 = nil
    -- pool consts: x="Unit", t="<table#3>", E="ScreenGui"
[pc=9960 op=150 L1] -- instruction decryptor: decodes this slot in place; re-executes as op 2
    -- pool consts: t="nfdnormalize", E="nfcnormalize"
[pc=9960 op=2 L1] r96, r97 = r64, r1
    -- values: r96 = nil ; r97 = nil
    -- pool consts: t="nfdnormalize", E="nfcnormalize"
[pc=9961 op=104 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
[pc=9962 op=2 L1] r?, r?+1 = r?, r?
    -- values: r? = nil ; r?+1 = nil
[pc=9963 op=121 L1] r?, r?+1 = r?, r?
    -- values: r? = nil ; r?+1 = nil
[pc=9964 op=104 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
[pc=9965 op=104 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
[pc=9966 op=80 L1] r? = nil   -- imm
    -- regs: 67: nil -> 1
[pc=9967 op=152 L1] pc = nil + 1   -- jump -> 9941
[pc=9941 op=60 L1] pc = r? (= nil) + 1   -- computed jump -> 2
[pc=2 op=121 L1] r?, r?+1 = r?, r?
    -- values: r? = nil ; r?+1 = nil
[pc=3 op=104 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
[pc=4 op=150 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
[pc=4 op=2 L1] r?, r?+1 = r?, r?
    -- values: r? = nil ; r?+1 = nil
[pc=5 op=169 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
[pc=6 op=2 L1] r?, r?+1 = r?, r?
    -- values: r? = nil ; r?+1 = nil
[pc=7 op=150 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
[pc=7 op=121 L1] r?, r?+1 = r?, r?
    -- values: r? = nil ; r?+1 = nil
[pc=8 op=169 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
[pc=9 op=121 L1] r?, r?+1 = r?, r?
    -- values: r? = nil ; r?+1 = nil
[pc=10 op=80 L1] r? = nil   -- imm
    -- regs: 67: 1 -> 9941
[pc=11 op=152 L1] pc = nil + 1   -- jump -> 9941
[pc=9941 op=60 L1] pc = r? (= nil) + 1   -- computed jump -> 9942
[pc=9942 op=2 L1] r?, r?+1 = r?, r?
    -- values: r? = nil ; r?+1 = nil
[pc=9943 op=169 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
[pc=9944 op=150 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
[pc=9944 op=121 L1] r?, r?+1 = r?, r?
    -- values: r? = nil ; r?+1 = nil
[pc=9945 op=121 L1] r?, r?+1 = r?, r?
    -- values: r? = nil ; r?+1 = nil
[pc=9946 op=150 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
[pc=9946 op=121 L1] r?, r?+1 = r?, r?
    -- values: r? = nil ; r?+1 = nil
[pc=9947 op=104 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
[pc=9948 op=121 L1] r?, r?+1 = r?, r?
    -- values: r? = nil ; r?+1 = nil
[pc=9949 op=121 L1] r?, r?+1 = r?, r?
    -- values: r? = nil ; r?+1 = nil
[pc=9950 op=104 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
[pc=9951 op=80 L1] r? = nil   -- imm
    -- regs: 67: 9941 -> 14
[pc=9952 op=152 L1] pc = nil + 1   -- jump -> 9941
[pc=9941 op=60 L1] pc = r? (= nil) + 1   -- computed jump -> 15
[pc=15 op=121 L1] r?, r?+1 = r?, r?
    -- values: r? = nil ; r?+1 = nil
[pc=16 op=169 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
[pc=17 op=150 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
[pc=17 op=121 L1] r?, r?+1 = r?, r?
    -- values: r? = nil ; r?+1 = nil
[pc=18 op=169 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
[pc=19 op=121 L1] r?, r?+1 = r?, r?
    -- values: r? = nil ; r?+1 = nil
[pc=20 op=150 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
[pc=20 op=2 L1] r?, r?+1 = r?, r?
    -- values: r? = nil ; r?+1 = nil
[pc=21 op=2 L1] r?, r?+1 = r?, r?
    -- values: r? = nil ; r?+1 = nil
[pc=22 op=169 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
[pc=23 op=121 L1] r?, r?+1 = r?, r?
    -- values: r? = nil ; r?+1 = nil
[pc=24 op=104 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
[pc=25 op=166 L1] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
[pc=26 op=104 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
[pc=27 op=80 L1] r? = nil   -- imm
    -- regs: 67: 14 -> 9908
[pc=28 op=152 L1] pc = nil + 1   -- jump -> 9941
[pc=9941 op=60 L1] pc = r? (= nil) + 1   -- computed jump -> 9909
[pc=9909 op=169 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
[pc=9910 op=121 L1] r?, r?+1 = r?, r?
    -- values: r? = nil ; r?+1 = nil
[pc=9911 op=121 L1] r?, r?+1 = r?, r?
    -- values: r? = nil ; r?+1 = nil
[pc=9912 op=2 L1] r?, r?+1 = r?, r?
    -- values: r? = nil ; r?+1 = nil
[pc=9913 op=150 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
[pc=9913 op=2 L1] r?, r?+1 = r?, r?
    -- values: r? = nil ; r?+1 = nil
[pc=9914 op=121 L1] r?, r?+1 = r?, r?
    -- values: r? = nil ; r?+1 = nil
[pc=9915 op=121 L1] r?, r?+1 = r?, r?
    -- values: r? = nil ; r?+1 = nil
[pc=9916 op=169 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
[pc=9917 op=104 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
[pc=9918 op=2 L1] r?, r?+1 = r?, r?
    -- values: r? = nil ; r?+1 = nil
[pc=9919 op=104 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
[pc=9920 op=2 L1] r?, r?+1 = r?, r?
    -- values: r? = nil ; r?+1 = nil
[pc=9921 op=169 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
[pc=9922 op=2 L1] r?, r?+1 = r?, r?
    -- values: r? = nil ; r?+1 = nil
[pc=9923 op=104 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
[pc=9924 op=2 L1] r?, r?+1 = r?, r?
    -- values: r? = nil ; r?+1 = nil
[pc=9925 op=104 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
[pc=9926 op=80 L1] r? = nil   -- imm
    -- regs: 67: 9908 -> 9898
[pc=9927 op=152 L1] pc = nil + 1   -- jump -> 9941
[pc=9941 op=60 L1] pc = r? (= nil) + 1   -- computed jump -> 9899
[pc=9899 op=150 L1] -- instruction decryptor: decodes this slot in place; re-executes as op ?
[pc=9899 op=36 L1] TF = nil ; pc = nil + 1   -- MODE SWITCH -> loop None
    -- regs: 53: nil -> "<table#2>"
[pc=9900 op=104 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
[pc=9901 op=80 L1] r? = nil   -- imm
    -- regs: 72: nil -> 273
[pc=9902 op=121 L1] r?, r?+1 = r?, r?
    -- values: r? = nil ; r?+1 = nil
[pc=9903 op=104 L1] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
[pc=9904 op=2 L1] r1, r2 = r3, r74
    -- values: r1 = nil ; r2 = nil
    -- pool consts: x="utf8", t="nfcnormalize", E="NextUnitVector"
[pc=9905 op=150 L1] -- instruction decryptor: decodes this slot in place; re-executes as op 2
    -- pool consts: x="create", t="utf8"
[pc=9905 op=2 L1] r3, r4 = r69, r9
    -- values: r3 = nil ; r4 = nil
    -- pool consts: x="create", t="utf8"
[pc=9906 op=2 L1] r5, r6 = r46, r10
    -- values: r5 = nil ; r6 = nil
    -- pool consts: x="f", E="Shuffle"
[pc=9907 op=2 L1] r7, r8 = r36, r16
    -- values: r7 = nil ; r8 = nil
    -- pool consts: x="<table#21>", E="ScreenGui"
[pc=9908 op=29 L1] TF = 204 ; pc = 9886 + 1   -- MODE SWITCH -> loop 204
    -- pool consts: x="nil", E="nil", u="Sign"
[pc=9887 op=196 L2] r11, r12 = r41, r32
    -- values: r11 = nil ; r12 = nil
    -- pool consts: x="NextInteger", t="readu8", E="FromName"
[pc=9888 op=38 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: t=">f", E="Path2D", u="writeu8"
[pc=9889 op=59 L2] r25 = r13(table.unpack(r13, 1, r13.n))   -- call (varargs unpack)
    -- pool consts: x="nil", t="char"
[pc=9890 op=38 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: t=">f", E="Path2D", u="writeu8"
[pc=9891 op=196 L2] r23, r24 = r82, r45
    -- values: r23 = nil ; r24 = nil
    -- pool consts: x="len", t="readu8"
[pc=9892 op=15 L2] -- instruction decryptor: decodes this slot in place; re-executes as op 51
    -- pool consts: x="g", t="readu8", u="IsServer"
[pc=9892 op=196 L2] r25, r26 = r51, r76
    -- values: r25 = nil ; r26 = nil
    -- pool consts: x="g", t="readu8", u="IsServer"
[pc=9893 op=15 L2] -- instruction decryptor: decodes this slot in place; re-executes as op 40
    -- pool consts: x="create", t="readu8", E="IsClient"
[pc=9893 op=196 L2] r27, r28 = r40, r69
    -- values: r27 = nil ; r28 = nil
    -- pool consts: x="create", t="readu8", E="IsClient"
[pc=9894 op=46 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: x="<table#20>", t=">f", E="<f"
[pc=9895 op=196 L2] r29, r30 = r37, r46
    -- values: r29 = nil ; r30 = nil
    -- pool consts: x="f", t="readu8", E="Sign"
[pc=9896 op=38 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: t=">f", E="Path2D", u="writeu8"
[pc=9897 op=13 L2] r67 = 9927   -- imm
    -- pool consts: x="The metatable is locked", E="nil", u="nil"
    -- regs: 67: 9898 -> 9927
[pc=9898 op=21 L2] pc = 0 + 1   -- jump -> 1
    -- pool consts: x="nil", t="userdata", E="nil"
[pc=1 op=116 L2] pc = r67 (= 9927) + 1   -- computed jump -> 9928
    -- pool consts: x="nil", t="GetLength", E="nil"
[pc=9928 op=15 L2] -- instruction decryptor: decodes this slot in place; re-executes as op 126
    -- pool consts: x="f", t="readu8", E="NextInteger"
[pc=9928 op=196 L2] r32, r33 = r126, r46
    -- values: r32 = nil ; r33 = nil
    -- pool consts: x="f", t="readu8", E="NextInteger"
[pc=9929 op=196 L2] r34, r35 = r77, r59
    -- values: r34 = nil ; r35 = nil
    -- pool consts: x="char", t="readu8", E="Unit"
[pc=9930 op=196 L2] r36, r37 = r41, r125
    -- values: r36 = nil ; r37 = nil
    -- pool consts: t="readu8", E="<table#19>", u="Enum"
[pc=9931 op=38 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: t=">f", E="Path2D", u="writeu8"
[pc=9932 op=15 L2] -- instruction decryptor: decodes this slot in place; re-executes as op 59
    -- pool consts: x="Z", t="readu8", u="char"
[pc=9932 op=196 L2] r38, r39 = r59, r71
    -- values: r38 = nil ; r39 = nil
    -- pool consts: x="Z", t="readu8", u="char"
[pc=9933 op=46 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: x="<table#18>", t=">f", E="<f"
[pc=9934 op=46 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: x="<table#17>", t=">f", E="<f"
[pc=9935 op=46 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: x="<table#16>", t=">f", E="<f"
[pc=9936 op=59 L2] r74 = r40(table.unpack(r40, 1, r40.n))   -- call (varargs unpack)
    -- pool consts: x="nil", t="char", E="slnaf"
[pc=9937 op=38 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: t=">f", E="Path2D", u="writeu8"
[pc=9938 op=92 L2] r43 = r9843(table.unpack(r9843, 1, r9843.n))   -- call (varargs unpack)
    -- pool consts: x="nil", t=">f", E="nil"
[pc=9939 op=13 L2] r67 = 9844   -- imm
    -- pool consts: x="The metatable is locked", E="nil", u="nil"
    -- regs: 67: 9927 -> 9844
[pc=9940 op=21 L2] pc = 0 + 1   -- jump -> 1
    -- pool consts: x="nil", t="userdata", E="nil"
[pc=1 op=116 L2] pc = r67 (= 9844) + 1   -- computed jump -> 9845
    -- pool consts: x="nil", t="GetLength", E="nil"
[pc=9845 op=38 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: t=">f", E="Path2D", u="writeu8"
[pc=9846 op=59 L2] r45 = r64(table.unpack(r64, 1, r64.n))   -- call (varargs unpack)
    -- pool consts: x="nil", t="char", u="len"
[pc=9847 op=59 L2] r41 = r76(table.unpack(r76, 1, r76.n))   -- call (varargs unpack)
    -- pool consts: x="nil", t="char", E="g"
[pc=9848 op=122 L2] -- instruction decryptor: decodes this slot in place; re-executes as op 48
    -- pool consts: x="nil", t="char", u="string"
[pc=9848 op=59 L2] r48 = r65(table.unpack(r65, 1, r65.n))   -- call (varargs unpack)
    -- pool consts: x="nil", t="char", u="string"
[pc=9849 op=59 L2] r47 = r73(table.unpack(r73, 1, r73.n))   -- call (varargs unpack)
    -- pool consts: x="nil", t="char", E="Path2D"
[pc=9850 op=59 L2] r127 = r66(table.unpack(r66, 1, r66.n))   -- call (varargs unpack)
    -- pool consts: x="nil", t="char", E="nil"
[pc=9851 op=59 L2] r125 = r9(table.unpack(r9, 1, r9.n))   -- call (varargs unpack)
    -- pool consts: x="nil", t="char"
[pc=9852 op=59 L2] r15 = r58(table.unpack(r58, 1, r58.n))   -- call (varargs unpack)
    -- pool consts: x="nil", t="char", E="EnumType"
[pc=9853 op=59 L2] r123 = r74(table.unpack(r74, 1, r74.n))   -- call (varargs unpack)
    -- pool consts: x="nil", t="char", E="NextUnitVector"
[pc=9854 op=59 L2] r126 = r77(table.unpack(r77, 1, r77.n))   -- call (varargs unpack)
    -- pool consts: x="nil", t="char", E="Connect"
[pc=9855 op=59 L2] r125 = r69(table.unpack(r69, 1, r69.n))   -- call (varargs unpack)
    -- pool consts: x="nil", t="char", E="create"
[pc=9856 op=38 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: t=">f", E="Path2D", u="writeu8"
[pc=9857 op=59 L2] r123 = r54(table.unpack(r54, 1, r54.n))   -- call (varargs unpack)
    -- pool consts: x="nil", t="char", u="Clone"
[pc=9858 op=59 L2] r41 = r82(table.unpack(r82, 1, r82.n))   -- call (varargs unpack)
    -- pool consts: x="nil", t="char", u="Enum"
[pc=9859 op=13 L2] r67 = 9833   -- imm
    -- pool consts: x="The metatable is locked", E="nil", u="nil"
    -- regs: 67: 9844 -> 9833
[pc=9860 op=21 L2] pc = 0 + 1   -- jump -> 1
    -- pool consts: x="nil", t="userdata", E="nil"
[pc=1 op=116 L2] pc = r67 (= 9833) + 1   -- computed jump -> 9834
    -- pool consts: x="nil", t="GetLength", E="nil"
[pc=9834 op=59 L2] r42 = r21(table.unpack(r21, 1, r21.n))   -- call (varargs unpack)
    -- pool consts: x="nil", t="char", E="userdata"
[pc=9835 op=46 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: x="<table#15>", t=">f", E="<f"
[pc=9836 op=122 L2] -- instruction decryptor: decodes this slot in place; re-executes as op 75
    -- pool consts: x="nil", t="char", E="char"
[pc=9836 op=59 L2] r75 = r59(table.unpack(r59, 1, r59.n))   -- call (varargs unpack)
    -- pool consts: x="nil", t="char", E="char"
[pc=9837 op=59 L2] r43 = r15(table.unpack(r15, 1, r15.n))   -- call (varargs unpack)
    -- pool consts: x="nil", t="char"
[pc=9838 op=59 L2] r42 = r123(table.unpack(r123, 1, r123.n))   -- call (varargs unpack)
    -- pool consts: x="nil", t="char", E="Clone"
[pc=9839 op=122 L2] -- instruction decryptor: decodes this slot in place; re-executes as op 42
    -- pool consts: x="nil", t="char", E="ScreenGui"
[pc=9839 op=59 L2] r42 = r16(table.unpack(r16, 1, r16.n))   -- call (varargs unpack)
    -- pool consts: x="nil", t="char", E="ScreenGui"
[pc=9840 op=59 L2] r49 = r10(table.unpack(r10, 1, r10.n))   -- call (varargs unpack)
    -- pool consts: x="nil", t="char", E="Shuffle"
[pc=9841 op=46 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: x="<table#14>", t=">f", E="<f"
[pc=9842 op=38 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: t=">f", E="Path2D", u="writeu8"
[pc=9843 op=13 L2] r67 = 9869   -- imm
    -- pool consts: x="The metatable is locked", E="nil", u="nil"
    -- regs: 67: 9833 -> 9869
[pc=9844 op=21 L2] pc = 0 + 1   -- jump -> 1
    -- pool consts: x="nil", t="userdata", E="nil"
[pc=1 op=116 L2] pc = r67 (= 9869) + 1   -- computed jump -> 9870
    -- pool consts: x="nil", t="GetLength", E="nil"
[pc=9870 op=38 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: t=">f", E="Path2D", u="writeu8"
[pc=9871 op=38 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: t=">f", E="Path2D", u="writeu8"
[pc=9872 op=46 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: x="<table#13>", t=">f", E="<f"
[pc=9873 op=196 L2] r125, r126 = r51, r50
    -- values: r125 = nil ; r126 = nil
    -- pool consts: t="readu8", u="IsServer"
[pc=9874 op=196 L2] r127, r128 = r47, r14
    -- values: r127 = nil ; r128 = nil
    -- pool consts: t="readu8"
[pc=9875 op=38 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: t=">f", E="Path2D", u="writeu8"
[pc=9876 op=38 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: t=">f", E="Path2D", u="writeu8"
[pc=9877 op=196 L2] r129, r130 = r41, r60
    -- values: r129 = nil ; r130 = nil
    -- pool consts: x="IsA", t="readu8", E="<table#12>"
[pc=9878 op=196 L2] r131, r132 = r44, r71
    -- values: r131 = nil ; r132 = nil
    -- pool consts: x="Z", t="readu8", u=">I4"
[pc=9879 op=196 L2] r133, r134 = r51, r47
    -- values: r133 = nil ; r134 = nil
    -- pool consts: t="readu8", u="IsServer"
[pc=9880 op=196 L2] r135, r136 = r43, r75
    -- values: r135 = nil ; r136 = nil
    -- pool consts: x="Size", t="readu8"
[pc=9881 op=15 L2] -- instruction decryptor: decodes this slot in place; re-executes as op 45
    -- pool consts: x="Angle", t="readu8", E="<table#11>"
[pc=9881 op=196 L2] r137, r138 = r45, r42
    -- values: r137 = nil ; r138 = nil
    -- pool consts: x="Angle", t="readu8", E="<table#11>"
[pc=9882 op=15 L2] -- instruction decryptor: decodes this slot in place; re-executes as op 44
    -- pool consts: x="IsServer", t="readu8", u=">I4"
[pc=9882 op=196 L2] r139, r140 = r44, r51
    -- values: r139 = nil ; r140 = nil
    -- pool consts: x="IsServer", t="readu8", u=">I4"
[pc=9883 op=196 L2] r141, r142 = r47, r50
    -- values: r141 = nil ; r142 = nil
    -- pool consts: t="readu8", E="running"
[pc=9884 op=46 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: x="<table#10>", t=">f", E="<f"
[pc=9885 op=13 L2] r67 = 9860   -- imm
    -- pool consts: x="The metatable is locked", E="nil", u="nil"
    -- regs: 67: 9869 -> 9860
[pc=9886 op=21 L2] pc = 0 + 1   -- jump -> 1
    -- pool consts: x="nil", t="userdata", E="nil"
[pc=1 op=116 L2] pc = r67 (= 9860) + 1   -- computed jump -> 9861
    -- pool consts: x="nil", t="GetLength", E="nil"
[pc=9861 op=196 L2] r143, r144 = r41, r41
    -- values: r143 = nil ; r144 = nil
    -- pool consts: x="Enum", t="readu8", u="Enum"
[pc=9862 op=38 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: t=">f", E="Path2D", u="writeu8"
[pc=9863 op=196 L2] r145, r146 = r50, r44
    -- values: r145 = nil ; r146 = nil
    -- pool consts: x=">I4", t="readu8"
[pc=9864 op=15 L2] -- instruction decryptor: decodes this slot in place; re-executes as op 50
    -- pool consts: x="__index", t="readu8"
[pc=9864 op=196 L2] r147, r148 = r50, r81
    -- values: r147 = nil ; r148 = nil
    -- pool consts: x="__index", t="readu8"
[pc=9865 op=196 L2] r149, r150 = r45, r81
    -- values: r149 = nil ; r150 = nil
    -- pool consts: x="__index", t="readu8", u="len"
[pc=9866 op=46 L2] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: x="<table#9>", t=">f", E="<f"
[pc=9867 op=15 L2] -- instruction decryptor: decodes this slot in place; re-executes as op 60
    -- pool consts: t="readu8", u="IsA"
[pc=9867 op=196 L2] r151, r152 = r60, r47
    -- values: r151 = nil ; r152 = nil
    -- pool consts: t="readu8", u="IsA"
[pc=9868 op=167 L2] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: x="nil", t=">f", E="nil"
[pc=9869 op=187 L2] TF = 214 ; pc = 9824 + 1   -- MODE SWITCH -> loop 214
    -- pool consts: x="»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm¿»Æm?", E="nil", u="nil"
[pc=9825 op=63 L3] r153 = r41   -- value: nil
    -- pool consts: x="o", t="Enum", E="nil"
[pc=9826 op=63 L3] r14 = r41   -- value: nil
    -- pool consts: t="Enum", E="nil"
[pc=9827 op=79 L3] -- instruction decryptor: decodes this slot in place; re-executes as op 63
    -- pool consts: x="Size", E="nil"
[pc=9827 op=63 L3] r75 = r47   -- value: nil
    -- pool consts: x="Size", E="nil"
[pc=9828 op=63 L3] r154 = r45   -- value: nil
    -- pool consts: t="len", E="nil"
[pc=9829 op=63 L3] r71 = r45   -- value: nil
    -- pool consts: x="Z", t="len", E="nil"
[pc=9830 op=192 L3] -- UNTRANSCRIBED (operands E=3792457017 I=85 a=125 j=135 p=175 t=3402287818 u=-0.125 x="codepoint")
    -- pool consts: x="codepoint"
[pc=9831 op=63 L3] r60 = r45   -- value: nil
    -- pool consts: x="IsA", t="len", E="nil"
[pc=9832 op=161 L3] -- UNTRANSCRIBED (operands E=0.9335378666045923 I=161 a=0 j=43 p=67 t="nil" u="lastlinedefined" x="The metatable is locked")
    -- observed register changes: r67: 9860 -> 43
    -- pool consts: x="The metatable is locked", t="nil", u="lastlinedefined"
    -- regs: 67: 9860 -> 43
[pc=9833 op=104 L3] pc = 36 + 1   -- jump -> 37
    -- pool consts: x="nil", t="nil", E="<table#8>"
[pc=37 op=193 L3] -- UNTRANSCRIBED (operands E="The metatable is locked" I=193 a=0 j=67 p=0 t="nil" u=0.875 x="nil")
    -- pool consts: x="nil", t="nil", E="The metatable is locked"
[pc=44 op=192 L3] -- UNTRANSCRIBED (operands E=3792457017 I=85 a=125 j=135 p=175 t=3402287818 u=-0.125 x="codepoint")
    -- pool consts: x="codepoint"
[pc=45 op=113 L3] r155, r156 = r43, r52
    -- values: r155 = nil ; r156 = nil
    -- pool consts: x="Parent", E="rrotate", u="Destroy"
[pc=46 op=79 L3] -- instruction decryptor: decodes this slot in place; re-executes as op 113
    -- pool consts: x="IsServer", t="Angle", u="Destroy"
[pc=46 op=113 L3] r157, r158 = r42, r51
    -- values: r157 = nil ; r158 = nil
    -- pool consts: x="IsServer", t="Angle", u="Destroy"
[pc=47 op=113 L3] r159, r160 = r50, r52
    -- values: r159 = nil ; r160 = nil
    -- pool consts: x="Parent", u="Destroy"
[pc=48 op=192 L3] -- UNTRANSCRIBED (operands E=3792457017 I=85 a=125 j=135 p=175 t=3402287818 u=-0.125 x="codepoint")
    -- pool consts: x="codepoint"
[pc=49 op=113 L3] r161, r162 = r3, r4
    -- values: r161 = nil ; r162 = nil
    -- pool consts: x="Magnitude", t="utf8", E="lastlinedefined"
[pc=50 op=168 L3] -- UNTRANSCRIBED (operands E=2564276767 I=85 a=50 j=132 p=33 t=4183442237 u=-0.125 x="new")
    -- pool consts: x="new"
[pc=51 op=113 L3] r163, r164 = r5, r6
    -- values: r163 = nil ; r164 = nil
    -- pool consts: u="Destroy"
[pc=52 op=192 L3] -- UNTRANSCRIBED (operands E=3792457017 I=85 a=125 j=135 p=175 t=3402287818 u=-0.125 x="codepoint")
    -- pool consts: x="codepoint"
[pc=53 op=129 L3] -- stream self-decryptor: rewrites the instruction window; this slot becomes a no-op
    -- pool consts: x="nil", E="nil"
[pc=54 op=192 L3] -- UNTRANSCRIBED (operands E=3792457017 I=85 a=125 j=135 p=175 t=3402287818 u=-0.125 x="codepoint")
    -- pool consts: x="codepoint"
[pc=55 op=161 L3] -- UNTRANSCRIBED (operands E="nil" I=161 a=0 j=4833 p=67 t="nil" u="lastlinedefined" x="The metatable is locked")
    -- observed register changes: r67: 43 -> 4833
    -- pool consts: x="The metatable is locked", t="nil", E="nil"
    -- regs: 67: 43 -> 4833
[pc=56 op=104 L3] pc = 36 + 1   -- jump -> 37
    -- pool consts: x="nil", t="nil", E="<table#7>"
[pc=37 op=193 L3] -- UNTRANSCRIBED (operands E="The metatable is locked" I=193 a=0 j=67 p=0 t="nil" u=0.875 x="nil")
    -- pool consts: x="nil", t="nil", E="The metatable is locked"
[pc=4834 op=113 L3] r165, r166 = r7, r8
    -- values: r165 = nil ; r166 = nil
    -- pool consts: x="GetTangentOnCurveArcLength", u="Destroy"
[pc=4835 op=113 L3] r167, r168 = r11, r12
    -- values: r167 = nil ; r168 = nil
    -- pool consts: x=">f", t="FromName", E="number"
[pc=4836 op=113 L3] r169, r170 = r13, r23
    -- values: r169 = nil ; r170 = nil
    -- pool consts: u="Destroy"
[pc=4837 op=79 L3] -- instruction decryptor: decodes this slot in place; re-executes as op 113
    -- pool consts: t="offset", E="Wait", u="Destroy"
[pc=4837 op=113 L3] r171, r172 = r24, r25
    -- values: r171 = nil ; r172 = nil
    -- pool consts: t="offset", E="Wait", u="Destroy"
[pc=4838 op=113 L3] r173, r174 = r26, r27
    -- values: r173 = nil ; r174 = nil
    -- pool consts: x="IsClient", t="GetPositionOnCurveArcLength", u="Destroy"
[pc=4839 op=113 L3] r175, r176 = r28, r29
    -- values: r175 = nil ; r176 = nil
    -- pool consts: x="Sign", E="codepoint", u="Destroy"
[pc=4840 op=113 L3] r177, r178 = r30, r32
    -- values: r177 = nil ; r178 = nil
    -- pool consts: x="NextInteger", t="Top", E="rawequal"
[pc=4841 op=192 L3] -- UNTRANSCRIBED (operands E=3792457017 I=85 a=125 j=135 p=175 t=3402287818 u=-0.125 x="codepoint")
    -- pool consts: x="codepoint"
[pc=4842 op=63 L3] r179 = r33   -- value: nil
    -- pool consts: t="new", E="nil"
[pc=4843 op=161 L3] -- UNTRANSCRIBED (operands E=2 I=161 a=0 j=90 p=67 t="nil" u="lastlinedefined" x="The metatable is locked")
    -- observed register changes: r67: 4833 -> 90
    -- pool consts: x="The metatable is locked", t="nil", u="lastlinedefined"
    -- regs: 67: 4833 -> 90
[pc=4844 op=104 L3] pc = 36 + 1   -- jump -> 37
    -- pool consts: x="nil", t="nil", E="<table#6>"
[pc=37 op=193 L3] -- UNTRANSCRIBED (operands E="The metatable is locked" I=193 a=0 j=67 p=0 t="nil" u=0.875 x="nil")
    -- pool consts: x="nil", t="nil", E="The metatable is locked"
[pc=91 op=63 L3] r80 = r34   -- value: nil
    -- pool consts: x="GetAsync", t="Unit", E="nil"
[pc=92 op=192 L3] -- UNTRANSCRIBED (operands E=3792457017 I=85 a=125 j=135 p=175 t=3402287818 u=-0.125 x="codepoint")
    -- pool consts: x="codepoint"
[pc=93 op=113 L3] r180, r181 = r35, r36
    -- values: r180 = nil ; r181 = nil
    -- pool consts: x="<table#5>", E="ë¢ì¶ë§¦ë½§ë¼ê°¦ë²«", u="Destroy"
[pc=94 op=113 L3] r182, r183 = r37, r38
    -- values: r182 = nil ; r183 = nil
    -- pool consts: t="<f", u="Destroy"
[pc=95 op=113 L3] r184, r185 = r39, r40
    -- values: r184 = nil ; r185 = nil
    -- pool consts: x="slnaf", t="Frame", u="Destroy"
[pc=96 op=20 L3] if r72 (= 273) <= 139 then continue else pc = 5110 + 1   -- jumped to 5111
    -- pool consts: t="nil", E="nil", u="Random"
[pc=5111 op=79 L3] -- instruction decryptor: decodes this slot in place; re-executes as op 94
    -- pool consts: x="nil", t="nil", E="X"
[pc=5111 op=94 L3] TF = 112 ; pc = 6542 + 1   -- MODE SWITCH -> loop 112
    -- pool consts: x="nil", t="nil", E="X"
[pc=6543 op=22 L4] if r72 (= 273) <= 209 then continue else pc = 191 + 1   -- jumped to 192
    -- pool consts: x="GetMaxControlPoints", t="<function>", E="nil"
[pc=192 op=9 L4] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: x="rrotate", E="IsServer"
[pc=193 op=9 L4] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: x="rrotate", E="IsServer"
[pc=194 op=22 L4] if r72 (= 273) <= 244 then continue else pc = 4047 + 1   -- jumped to 4048
    -- pool consts: x="nil", t="nil", E="nil"
[pc=4048 op=22 L4] if r72 (= 273) <= 262 then continue else pc = 8754 + 1   -- jumped to 8755
    -- pool consts: x="nil", t="band", E="nil"
[pc=8755 op=22 L4] if r72 (= 273) <= 271 then continue else pc = 3640 + 1   -- jumped to 3641
    -- pool consts: x="nil", t="<function>", E="nil"
[pc=3641 op=9 L4] -- constant-pool region decryptor: decodes a varint length from the pool at the operand offset, decrypts that region (4-wide XOR + tail), then REWRITES this slot (it re-executes as the rewritten opcode)
    -- pool consts: x="rrotate", E="IsServer"
[pc=3642 op=22 L4] if r72 (= 273) <= 275 then continue else pc = 6536 + 1   -- fell through
    -- pool consts: x="nil", t="nil", E="nil"
[pc=3643 op=30 L4] pc = 4362 + 1   -- jump -> 4363
    -- pool consts: x="nil", t="nil", E="nil"
[pc=4363 op=127 L4] r67 = 4882   -- imm
    -- pool consts: x="nil", t="nil", E="The metatable is locked"
    -- regs: 67: 90 -> 4882
[pc=4364 op=30 L4] pc = 42 + 1   -- jump -> 43
    -- pool consts: x="nil", t="Angle", E="nil"
[pc=43 op=160 L4] pc = r67 (= 4882) + 1   -- computed jump -> 4883
    -- pool consts: x="The metatable is locked", t="nil", E="nil"
[pc=4883 op=22 L4] if r72 (= 273) <= 273 then continue else pc = 6615 + 1   -- fell through
    -- pool consts: x="nil", t="<table#3>", E="nil"
[pc=4884 op=30 L4] pc = 4876 + 1   -- jump -> 4877
    -- pool consts: x="nil", t="nil", E="nil"
[pc=4877 op=127 L4] r67 = 1827   -- imm
    -- pool consts: x="nil", t="nil", E="The metatable is locked"
    -- regs: 67: 4882 -> 1827
[pc=4878 op=30 L4] pc = 42 + 1   -- jump -> 43
    -- pool consts: x="nil", t="Angle", E="nil"
[pc=43 op=160 L4] pc = r67 (= 1827) + 1   -- computed jump -> 1828
    -- pool consts: x="The metatable is locked", t="nil", E="nil"
[pc=1828 op=22 L4] if r72 (= 273) <= 272 then continue else pc = 4572 + 1   -- jumped to 4573
    -- pool consts: x="nil", E="nil", u="Scale"
[pc=4573 op=184 L4] r1 = bxor(nil, nil)
    -- pool consts: E="nfcnormalize"
    -- regs: 1: nil -> 517717534
[pc=4574 op=12 L4] machine["M"] = "\n\t\t\t\t .@%?"
    -- pool consts: x="M", t="nil", E="\n\t\t\t\t .@%?"
[pc=4575 op=159 L4] r64 = None[r["task"]]   -- cross-group array load
    -- pool consts: x="task", E="nil"
[pc=4576 op=42 L4] r76 = r64.cancel   -- value: nil
    -- pool consts: x="cancel", E="g", u="Angle"
