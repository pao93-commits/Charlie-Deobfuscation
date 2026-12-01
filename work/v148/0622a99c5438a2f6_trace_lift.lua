-- devirtualized executed program (v14.8 attachment round)
-- source: 0622a99c5438a2f6.lua (entry :A, single interpreter loop k=r[E])
-- trace: 389 executed steps, 28 distinct ops
-- evidence: work/v149/runs/0622a99c5438a2f6_probe1.txt (probe runner, bounded, honest task.cancel stop)
-- semantics: work/v148/0622a99c5438a2f6_arms.txt (byte-exact op arms)
-- note: 'rN' = VM register N; M[] = the machine table; env reads E[K] shown with observed values

step    1 pc=    1 op= 78 jump                 | pc = 96  (jump; slot value 95)
step    2 pc=   96 op=128 nop                  | NOP (empty arm)
step    3 pc=   97 op= 90 vararg_in            | r[2..2+13-1] = varargs (13 args)
step    4 pc=   98 op=147 newtable             | r14 = {}
step    5 pc=   99 op= 78 jump                 | pc = 118  (jump; slot value 117)
step    6 pc=  118 op= 93 settable_cc          | r14[75] = "rawset"
step    7 pc=  119 op= 93 settable_cc          | r14[150] = "StarterPlayer"
step    8 pc=  120 op= 93 settable_cc          | r14[22] = "create"
step    9 pc=  121 op= 33 getimport            | r15 = env["Enum"]   (import/global read)
step   10 pc=  122 op= 78 jump                 | pc = 280  (jump; slot value 279)
step   11 pc=  280 op= 39 settable_reg         | r14[134] = r15
step   12 pc=  281 op= 93 settable_cc          | r14[64] = "currentline"
step   13 pc=  282 op= 93 settable_cc          | r14[92] = "defer"
step   14 pc=  283 op= 93 settable_cc          | r14[171] = "\000\000\000\000\000\000\000"
step   15 pc=  284 op= 33 getimport            | r15 = env["utf8"]   (import/global read)
step   16 pc=  285 op= 78 jump                 | pc = 2  (jump; slot value 1)
step   17 pc=    2 op=118 gettable_c           | r15 = r15["nfdnormalize"]
step   18 pc=    3 op= 39 settable_reg         | r14[112] = r15
step   19 pc=    4 op= 93 settable_cc          | r14[87] = "setfenv"
step   20 pc=    5 op= 93 settable_cc          | r14[138] = "OuterBox"
step   21 pc=    6 op= 93 settable_cc          | r14[140] = "IsA"
step   22 pc=    7 op= 93 settable_cc          | r14[118] = "WaitForChild"
step   23 pc=    8 op= 93 settable_cc          | r14[156] = "Shuffle"
step   24 pc=    9 op= 33 getimport            | r15 = env["next"]   (import/global read)
step   25 pc=   10 op= 39 settable_reg         | r14[32] = r15
step   26 pc=   11 op= 93 settable_cc          | r14[163] = "getupvalues"
step   27 pc=   12 op= 78 jump                 | pc = 250  (jump; slot value 249)
step   28 pc=  250 op= 93 settable_cc          | r14[106] = "Parent"
step   29 pc=  251 op= 93 settable_cc          | r14[141] = "Value"
step   30 pc=  252 op= 93 settable_cc          | r14[55] = "wrap"
step   31 pc=  253 op= 93 settable_cc          | r14[41] = "wait"
step   32 pc=  254 op= 93 settable_cc          | r14[105] = "Size"
step   33 pc=  255 op= 78 jump                 | pc = 167  (jump; slot value 166)
step   34 pc=  167 op= 93 settable_cc          | r14[18] = "concat"
step   35 pc=  168 op= 93 settable_cc          | r14[145] = "Enum"
step   36 pc=  169 op= 93 settable_cc          | r14[90] = "running"
step   37 pc=  170 op= 78 jump                 | pc = 138  (jump; slot value 137)
step   38 pc=  138 op= 93 settable_cc          | r14[31] = "yield"
step   39 pc=  139 op= 93 settable_cc          | r14[119] = "Name"
step   40 pc=  140 op= 33 getimport            | r15 = env["tonumber"]   (import/global read)
step   41 pc=  141 op= 39 settable_reg         | r14[5] = r15
step   42 pc=  142 op= 78 jump                 | pc = 104  (jump; slot value 103)
step   43 pc=  104 op= 93 settable_cc          | r14[115] = "쉡뵌Ó쪭꼁퓜찾툔"
step   44 pc=  105 op= 93 settable_cc          | r14[113] = "먅Ü볋첀헰픙쩞"
step   45 pc=  106 op= 33 getimport            | r15 = env["setmetatable"]   (import/global read)
step   46 pc=  107 op= 39 settable_reg         | r14[51] = r15
step   47 pc=  108 op= 33 getimport            | r15 = env["workspace"]   (import/global read)
step   48 pc=  109 op= 39 settable_reg         | r14[98] = r15
step   49 pc=  110 op= 93 settable_cc          | r14[17] = "isyieldable"
step   50 pc=  111 op= 78 jump                 | pc = 211  (jump; slot value 210)
step   51 pc=  211 op= 93 settable_cc          | r14[108] = "Scale"
step   52 pc=  212 op= 93 settable_cc          | r14[154] = "NextUnitVector"
step   53 pc=  213 op= 93 settable_cc          | r14[50] = "writeu32"
step   54 pc=  214 op= 93 settable_cc          | r14[46] = "readu32"
step   55 pc=  215 op= 78 jump                 | pc = 81  (jump; slot value 80)
step   56 pc=   81 op= 93 settable_cc          | r14[52] = "tostring"
step   57 pc=   82 op=186 scratch_i2           | i = r (fragment)
step   58 pc=   83 op=119 scratch_c            | c = K (scratch)
step   59 pc=   84 op=192 scratch_env          | U = env; D = w (import fetch fragment)
step   60 pc=   85 op=127 scratch_store        | U = U[D]; i[c] = U (store fragment)
step   61 pc=   86 op= 39 settable_reg         | r14[73] = r15
step   62 pc=   87 op= 93 settable_cc          | r14[69] = "[C]"
step   63 pc=   88 op= 93 settable_cc          | r14[57] = "setmetatable"
step   64 pc=   89 op= 78 jump                 | pc = 227  (jump; slot value 226)
step   65 pc=  227 op= 93 settable_cc          | r14[11] = true
step   66 pc=  228 op= 93 settable_cc          | r14[29] = "close"
step   67 pc=  229 op= 93 settable_cc          | r14[116] = "DataModel"
step   68 pc=  230 op= 93 settable_cc          | r14[132] = "PostAsync"
step   69 pc=  231 op= 93 settable_cc          | r14[86] = "getfenv"
step   70 pc=  232 op= 78 jump                 | pc = 42  (jump; slot value 41)
step   71 pc=   42 op= 33 getimport            | r15 = env["type"]   (import/global read)
step   72 pc=   43 op= 39 settable_reg         | r14[42] = r15
step   73 pc=   44 op= 33 getimport            | r15 = env["Vector2"]   (import/global read)
step   74 pc=   45 op= 39 settable_reg         | r14[44] = r15
step   75 pc=   46 op= 78 jump                 | pc = 70  (jump; slot value 69)
step   76 pc=   70 op= 93 settable_cc          | r14[136] = "InnerBox"
step   77 pc=   71 op= 93 settable_cc          | r14[162] = ":(%d+)[:\r\]"
step   78 pc=   72 op= 73 import_closure       | import-cell -> closure materialize into r15 (env facade)
step   79 pc=   73 op= 39 settable_reg         | r14[0] = r15
step   80 pc=   74 op= 78 jump                 | pc = 327  (jump; slot value 326)
step   81 pc=  327 op= 93 settable_cc          | r14[103] = "Frame"
step   82 pc=  328 op= 93 settable_cc          | r14[14] = "match"
step   83 pc=  329 op= 93 settable_cc          | r14[60] = "=[C]"
step   84 pc=  330 op= 78 jump                 | pc = 276  (jump; slot value 275)
step   85 pc=  276 op= 93 settable_cc          | r14[58] = "linedefined"
step   86 pc=  277 op= 33 getimport            | r15 = env["string"]   (import/global read)
step   87 pc=  278 op= 39 settable_reg         | r14[183] = r15
step   88 pc=  279 op= 78 jump                 | pc = 128  (jump; slot value 127)
step   89 pc=  128 op= 39 settable_reg         | r14[1] = r0
step   90 pc=  129 op= 93 settable_cc          | r14[72] = "getmetatable"
step   91 pc=  130 op= 93 settable_cc          | r14[65] = "what"
step   92 pc=  131 op= 93 settable_cc          | r14[47] = "writeu8"
step   93 pc=  132 op= 93 settable_cc          | r14[13] = "gmatch"
step   94 pc=  133 op= 33 getimport            | r15 = env["utf8"]   (import/global read)
step   95 pc=  134 op=118 gettable_c           | r15 = r15["nfcnormalize"]
step   96 pc=  135 op= 39 settable_reg         | r14[114] = r15
step   97 pc=  136 op= 93 settable_cc          | r14[178] = " --[[%s]] return setfenv(function(...) return %s(...) end, setmetatable({ [\"%s\"] = ... }, { __index = getfenv((...)) })) "
step   98 pc=  137 op= 78 jump                 | pc = 25  (jump; slot value 24)
step   99 pc=   25 op= 93 settable_cc          | r14[107] = "Path2D"
step  100 pc=   26 op= 93 settable_cc          | r14[135] = "EnumType"
step  101 pc=   27 op= 33 getimport            | r15 = env["islclosure"]   (import/global read)
step  102 pc=   28 op= 39 settable_reg         | r14[38] = r15
step  103 pc=   29 op= 93 settable_cc          | r14[160] = "setconstant"
step  104 pc=   30 op= 93 settable_cc          | r14[121] = "userdata"
step  105 pc=   31 op= 93 settable_cc          | r14[19] = "spawn"
step  106 pc=   32 op= 93 settable_cc          | r14[129] = "The metatable is locked"
step  107 pc=   33 op= 93 settable_cc          | r14[70] = "isvararg"
step  108 pc=   34 op= 93 settable_cc          | r14[24] = "status"
step  109 pc=   35 op= 78 jump                 | pc = 65  (jump; slot value 64)
step  110 pc=   65 op= 93 settable_cc          | r14[82] = "pcall"
step  111 pc=   66 op= 93 settable_cc          | r14[148] = "IsServer"
step  112 pc=   67 op= 33 getimport            | r15 = env["xpcall"]   (import/global read)
step  113 pc=   68 op= 39 settable_reg         | r14[36] = r15
step  114 pc=   69 op= 78 jump                 | pc = 75  (jump; slot value 74)
step  115 pc=   75 op= 93 settable_cc          | r14[59] = "source"
step  116 pc=   76 op= 93 settable_cc          | r14[81] = "error"
step  117 pc=   77 op= 93 settable_cc          | r14[104] = "Position"
step  118 pc=   78 op= 93 settable_cc          | r14[139] = "EnumItem"
step  119 pc=   79 op= 33 getimport            | r15 = env["game"]   (import/global read)
step  120 pc=   80 op= 78 jump                 | pc = 112  (jump; slot value 111)
step  121 pc=  112 op= 39 settable_reg         | r14[93] = r15
step  122 pc=  113 op= 33 getimport            | r15 = env["rawset"]   (import/global read)
step  123 pc=  114 op= 39 settable_reg         | r14[71] = r15
step  124 pc=  115 op= 33 getimport            | r15 = env["UDim2"]   (import/global read)
step  125 pc=  116 op=118 gettable_c           | r15 = r15["new"]
step  126 pc=  117 op= 78 jump                 | pc = 294  (jump; slot value 293)
step  127 pc=  294 op= 39 settable_reg         | r14[91] = r15
step  128 pc=  295 op= 93 settable_cc          | r14[95] = "copy"
step  129 pc=  296 op= 93 settable_cc          | r14[159] = "getconstant"
step  130 pc=  297 op= 93 settable_cc          | r14[48] = "writeu16"
step  131 pc=  298 op= 33 getimport            | r15 = env["identifyexecutor"]   (import/global read)
step  132 pc=  299 op= 39 settable_reg         | r14[100] = r15
step  133 pc=  300 op= 33 getimport            | r15 = env["UDim"]   (import/global read)
step  134 pc=  301 op=118 gettable_c           | r15 = r15["new"]
step  135 pc=  302 op= 78 jump                 | pc = 240  (jump; slot value 239)
step  136 pc=  240 op= 39 settable_reg         | r14[97] = r15
step  137 pc=  241 op= 93 settable_cc          | r14[131] = "GetAsync"
step  138 pc=  242 op= 93 settable_cc          | r14[27] = "resume"
step  139 pc=  243 op= 93 settable_cc          | r14[83] = "abs"
step  140 pc=  244 op= 93 settable_cc          | r14[84] = "next"
step  141 pc=  245 op= 93 settable_cc          | r14[80] = "type"
step  142 pc=  246 op= 93 settable_cc          | r14[130] = "HttpService"
step  143 pc=  247 op= 33 getimport            | r15 = env["loadstring"]   (import/global read)
step  144 pc=  248 op= 39 settable_reg         | r14[15] = r15
step  145 pc=  249 op= 78 jump                 | pc = 90  (jump; slot value 89)
step  146 pc=   90 op= 93 settable_cc          | r14[127] = "Connected"
step  147 pc=   91 op=134 scratch_i            | i = r; c = B (fragment)
step  148 pc=   92 op= 70 scratch_chain        | i = i[c]; c = C; U = X (gettable fragment)
step  149 pc=   93 op=151 store_scratch        | i[c] = U
step  150 pc=   94 op= 93 settable_cc          | r14[165] = "function"
step  151 pc=   95 op= 78 jump                 | pc = 157  (jump; slot value 156)
step  152 pc=  157 op= 93 settable_cc          | r14[147] = "IsClient"
step  153 pc=  158 op= 93 settable_cc          | r14[126] = "AttributeChanged"
step  154 pc=  159 op= 33 getimport            | r15 = env["rawget"]   (import/global read)
step  155 pc=  160 op= 39 settable_reg         | r14[35] = r15
step  156 pc=  161 op= 78 jump                 | pc = 207  (jump; slot value 206)
step  157 pc=  207 op= 93 settable_cc          | r14[102] = "ScreenGui"
step  158 pc=  208 op= 33 getimport            | r15 = env["pcall"]   (import/global read)
step  159 pc=  209 op= 39 settable_reg         | r14[16] = r15
step  160 pc=  210 op= 78 jump                 | pc = 171  (jump; slot value 170)
step  161 pc=  171 op= 33 getimport            | r15 = env["error"]   (import/global read)
step  162 pc=  172 op=186 scratch_i2           | i = r (fragment)
step  163 pc=  173 op=137 scratch_ix           | c = d; i = i[c]; c = X (gettable fragment)
step  164 pc=  174 op=167 gettable_start       | U = r; D = B; U = U[D] (fragment)
step  165 pc=  175 op=151 store_scratch        | i[c] = U
step  166 pc=  176 op= 33 getimport            | r15 = env["bit32"]   (import/global read)
step  167 pc=  177 op= 39 settable_reg         | r14[172] = r15
step  168 pc=  178 op= 78 jump                 | pc = 216  (jump; slot value 215)
step  169 pc=  216 op= 93 settable_cc          | r14[164] = "getupvalue"
step  170 pc=  217 op= 93 settable_cc          | r14[78] = "assert"
step  171 pc=  218 op= 93 settable_cc          | r14[120] = "Workspace"
step  172 pc=  219 op= 78 jump                 | pc = 100  (jump; slot value 99)
step  173 pc=  100 op= 93 settable_cc          | r14[144] = "FromName"
step  174 pc=  101 op= 93 settable_cc          | r14[137] = "HumanoidCollisionType"
step  175 pc=  102 op= 33 getimport            | r15 = env["bit32"]   (import/global read)
step  176 pc=  103 op= 78 jump                 | pc = 303  (jump; slot value 302)
step  177 pc=  303 op=118 gettable_c           | r15 = r15["countlz"]
step  178 pc=  304 op= 39 settable_reg         | r14[181] = r15
step  179 pc=  305 op= 33 getimport            | r15 = env["Instance"]   (import/global read)
step  180 pc=  306 op= 78 jump                 | pc = 318  (jump; slot value 317)
step  181 pc=  318 op= 39 settable_reg         | r14[43] = r15
step  182 pc=  319 op= 93 settable_cc          | r14[94] = "info"
step  183 pc=  320 op= 93 settable_cc          | r14[61] = "nparams"
step  184 pc=  321 op= 78 jump                 | pc = 149  (jump; slot value 148)
step  185 pc=  149 op= 93 settable_cc          | r14[158] = "getconstants"
step  186 pc=  150 op= 93 settable_cc          | r14[56] = "table"
step  187 pc=  151 op= 93 settable_cc          | r14[30] = "delay"
step  188 pc=  152 op= 93 settable_cc          | r14[39] = "The debug library is required on Luau platforms. Please open a support ticket."
step  189 pc=  153 op= 33 getimport            | r15 = env["unpack"]   (import/global read)
step  190 pc=  154 op= 39 settable_reg         | r14[54] = r15
step  191 pc=  155 op= 93 settable_cc          | r14[53] = "insert"
step  192 pc=  156 op= 78 jump                 | pc = 256  (jump; slot value 255)
step  193 pc=  256 op= 93 settable_cc          | r14[157] = "Clone"
step  194 pc=  257 op= 93 settable_cc          | r14[68] = "short_src"
step  195 pc=  258 op= 93 settable_cc          | r14[174] = "setupvalue"
step  196 pc=  259 op= 78 jump                 | pc = 272  (jump; slot value 271)
step  197 pc=  272 op= 93 settable_cc          | r14[9] = "format"
step  198 pc=  273 op= 33 getimport            | r15 = env["task"]   (import/global read)
step  199 pc=  274 op= 29 ne_jump              | if r15 ~= 4 then pc = 275 end  (eq-fallthrough)
step  200 pc=  275 op= 78 jump                 | pc = 123  (jump; slot value 122)
step  201 pc=  123 op= 33 getimport            | r15 = env["bit32"]   (import/global read)
step  202 pc=  124 op=118 gettable_c           | r15 = r15["lrotate"]
step  203 pc=  125 op= 39 settable_reg         | r14[182] = r15
step  204 pc=  126 op= 93 settable_cc          | r14[45] = "readu8"
step  205 pc=  127 op= 78 jump                 | pc = 163  (jump; slot value 162)
step  206 pc=  163 op= 93 settable_cc          | r14[170] = ">i8"
step  207 pc=  164 op= 93 settable_cc          | r14[76] = "select"
step  208 pc=  165 op= 93 settable_cc          | r14[66] = "C"
step  209 pc=  166 op= 78 jump                 | pc = 201  (jump; slot value 200)
step  210 pc=  201 op= 93 settable_cc          | r14[122] = "string"
step  211 pc=  202 op= 33 getimport            | r15 = env["bit32"]   (import/global read)
step  212 pc=  203 op=118 gettable_c           | r15 = r15["band"]
step  213 pc=  204 op= 39 settable_reg         | r14[185] = r15
step  214 pc=  205 op= 33 getimport            | r15 = env["bit32"]   (import/global read)
step  215 pc=  206 op= 78 jump                 | pc = 13  (jump; slot value 12)
step  216 pc=   13 op=118 gettable_c           | r15 = r15["band"]
step  217 pc=   14 op= 39 settable_reg         | r14[173] = r15
step  218 pc=   15 op= 93 settable_cc          | r14[128] = "Disconnect"
step  219 pc=   16 op= 78 jump                 | pc = 36  (jump; slot value 35)
step  220 pc=   36 op= 93 settable_cc          | r14[153] = "NextInteger"
step  221 pc=   37 op=134 scratch_i            | i = r; c = B (fragment)
step  222 pc=   38 op= 70 scratch_chain        | i = i[c]; c = C; U = X (gettable fragment)
step  223 pc=   39 op=151 store_scratch        | i[c] = U
step  224 pc=   40 op= 93 settable_cc          | r14[149] = "IsStudio"
step  225 pc=   41 op= 78 jump                 | pc = 307  (jump; slot value 306)
step  226 pc=  307 op= 93 settable_cc          | r14[180] = "Luraph"
step  227 pc=  308 op= 33 getimport            | r15 = env["tostring"]   (import/global read)
step  228 pc=  309 op= 39 settable_reg         | r14[2] = r15
step  229 pc=  310 op= 78 jump                 | pc = 322  (jump; slot value 321)
step  230 pc=  322 op= 33 getimport            | r15 = env["utf8"]   (import/global read)
step  231 pc=  323 op= 39 settable_reg         | r14[111] = r15
step  232 pc=  324 op= 93 settable_cc          | r14[23] = "gsub"
step  233 pc=  325 op= 93 settable_cc          | r14[124] = "ClassName"
step  234 pc=  326 op= 78 jump                 | pc = 267  (jump; slot value 266)
step  235 pc=  267 op= 93 settable_cc          | r14[179] = "xLlQiMVa"
step  236 pc=  268 op= 33 getimport            | r15 = env["table"]   (import/global read)
step  237 pc=  269 op= 39 settable_reg         | r14[12] = r15
step  238 pc=  270 op= 33 getimport            | r15 = env["typeof"]   (import/global read)
step  239 pc=  271 op= 78 jump                 | pc = 143  (jump; slot value 142)
step  240 pc=  143 op= 39 settable_reg         | r14[28] = r15
step  241 pc=  144 op=134 scratch_i            | i = r; c = B (fragment)
step  242 pc=  145 op= 70 scratch_chain        | i = i[c]; c = C; U = X (gettable fragment)
step  243 pc=  146 op=151 store_scratch        | i[c] = U
step  244 pc=  147 op= 33 getimport            | r15 = env["Path2DControlPoint"]   (import/global read)
step  245 pc=  148 op= 78 jump                 | pc = 17  (jump; slot value 16)
step  246 pc=   17 op= 39 settable_reg         | r14[99] = r15
step  247 pc=   18 op=134 scratch_i            | i = r; c = B (fragment)
step  248 pc=   19 op= 70 scratch_chain        | i = i[c]; c = C; U = X (gettable fragment)
step  249 pc=   20 op=151 store_scratch        | i[c] = U
step  250 pc=   21 op= 93 settable_cc          | r14[67] = "lastlinedefined"
step  251 pc=   22 op= 93 settable_cc          | r14[110] = "Y"
step  252 pc=   23 op= 93 settable_cc          | r14[109] = "X"
step  253 pc=   24 op= 78 jump                 | pc = 196  (jump; slot value 195)
step  254 pc=  196 op= 33 getimport            | r15 = env["bit32"]   (import/global read)
step  255 pc=  197 op=118 gettable_c           | r15 = r15["bnot"]
step  256 pc=  198 op= 39 settable_reg         | r14[184] = r15
step  257 pc=  199 op= 93 settable_cc          | r14[62] = "namewhat"
step  258 pc=  200 op= 78 jump                 | pc = 286  (jump; slot value 285)
step  259 pc=  286 op= 33 getimport            | r15 = env["iscclosure"]   (import/global read)
step  260 pc=  287 op=186 scratch_i2           | i = r (fragment)
step  261 pc=  288 op=137 scratch_ix           | c = d; i = i[c]; c = X (gettable fragment)
step  262 pc=  289 op=167 gettable_start       | U = r; D = B; U = U[D] (fragment)
step  263 pc=  290 op=151 store_scratch        | i[c] = U
step  264 pc=  291 op= 93 settable_cc          | r14[142] = "number"
step  265 pc=  292 op= 33 getimport            | r15 = env["CFrame"]   (import/global read)
step  266 pc=  293 op= 78 jump                 | pc = 220  (jump; slot value 219)
step  267 pc=  220 op= 39 settable_reg         | r14[89] = r15
step  268 pc=  221 op= 93 settable_cc          | r14[125] = "Connect"
step  269 pc=  222 op= 33 getimport            | r15 = env["Vector3"]   (import/global read)
step  270 pc=  223 op= 39 settable_reg         | r14[6] = r15
step  271 pc=  224 op= 93 settable_cc          | r14[37] = "pack"
step  272 pc=  225 op= 33 getimport            | r15 = env["getfenv"]   (import/global read)
step  273 pc=  226 op= 78 jump                 | pc = 185  (jump; slot value 184)
step  274 pc=  185 op= 39 settable_reg         | r14[7] = r15
step  275 pc=  186 op= 93 settable_cc          | r14[79] = "new"
step  276 pc=  187 op= 33 getimport            | r15 = env["math"]   (import/global read)
step  277 pc=  188 op= 78 jump                 | pc = 262  (jump; slot value 261)
step  278 pc=  262 op= 39 settable_reg         | r14[49] = r15
step  279 pc=  263 op= 33 getimport            | r15 = env["bit32"]   (import/global read)
step  280 pc=  264 op=118 gettable_c           | r15 = r15["lshift"]
step  281 pc=  265 op= 78 jump                 | pc = 179  (jump; slot value 178)
step  282 pc=  179 op= 39 settable_reg         | r14[169] = r15
step  283 pc=  180 op= 93 settable_cc          | r14[88] = "find"
step  284 pc=  181 op= 93 settable_cc          | r14[155] = "NextNumber"
step  285 pc=  182 op= 93 settable_cc          | r14[146] = "RunService"
step  286 pc=  183 op= 33 getimport            | r15 = env["Random"]   (import/global read)
step  287 pc=  184 op= 78 jump                 | pc = 233  (jump; slot value 232)
step  288 pc=  233 op= 39 settable_reg         | r14[96] = r15
step  289 pc=  234 op= 93 settable_cc          | r14[176] = "__index"
step  290 pc=  235 op= 33 getimport            | r15 = env["getmetatable"]   (import/global read)
step  291 pc=  236 op= 39 settable_reg         | r14[3] = r15
step  292 pc=  237 op= 93 settable_cc          | r14[20] = "byte"
step  293 pc=  238 op= 93 settable_cc          | r14[10] = nil
step  294 pc=  239 op= 78 jump                 | pc = 189  (jump; slot value 188)
step  295 pc=  189 op= 93 settable_cc          | r14[152] = "Random"
step  296 pc=  190 op= 93 settable_cc          | r14[77] = "rawget"
step  297 pc=  191 op= 93 settable_cc          | r14[133] = "RequestAsync"
step  298 pc=  192 op= 93 settable_cc          | r14[123] = "Instance"
step  299 pc=  193 op= 93 settable_cc          | r14[63] = ""
step  300 pc=  194 op= 93 settable_cc          | r14[85] = "typeof"
step  301 pc=  195 op= 78 jump                 | pc = 47  (jump; slot value 46)
step  302 pc=   47 op= 93 settable_cc          | r14[74] = "tonumber"
step  303 pc=   48 op=134 scratch_i            | i = r; c = B (fragment)
step  304 pc=   49 op= 70 scratch_chain        | i = i[c]; c = C; U = X (gettable fragment)
step  305 pc=   50 op=151 store_scratch        | i[c] = U
step  306 pc=   51 op= 93 settable_cc          | r14[166] = "sl"
step  307 pc=   52 op= 33 getimport            | r15 = env["buffer"]   (import/global read)
step  308 pc=   53 op= 39 settable_reg         | r14[21] = r15
step  309 pc=   54 op= 33 getimport            | r15 = env["bit32"]   (import/global read)
step  310 pc=   55 op=118 gettable_c           | r15 = r15["countrz"]
step  311 pc=   56 op= 39 settable_reg         | r14[167] = r15
step  312 pc=   57 op= 93 settable_cc          | r14[25] = "rep"
step  313 pc=   58 op= 93 settable_cc          | r14[143] = "FromValue"
step  314 pc=   59 op= 93 settable_cc          | r14[40] = "traceback"
step  315 pc=   60 op= 93 settable_cc          | r14[161] = "setstack"
step  316 pc=   61 op= 33 getimport            | r15 = env["bit32"]   (import/global read)
step  317 pc=   62 op=118 gettable_c           | r15 = r15["bxor"]
step  318 pc=   63 op= 39 settable_reg         | r14[168] = r15
step  319 pc=   64 op= 78 jump                 | pc = 311  (jump; slot value 310)
step  320 pc=  311 op= 33 getimport            | r15 = env["assert"]   (import/global read)
step  321 pc=  312 op=186 scratch_i2           | i = r (fragment)
step  322 pc=  313 op=137 scratch_ix           | c = d; i = i[c]; c = X (gettable fragment)
step  323 pc=  314 op=167 gettable_start       | U = r; D = B; U = U[D] (fragment)
step  324 pc=  315 op=151 store_scratch        | i[c] = U
step  325 pc=  316 op= 93 settable_cc          | r14[117] = "Folder"
step  326 pc=  317 op= 78 jump                 | pc = 260  (jump; slot value 259)
step  327 pc=  260 op= 77 self_prep            | i = 14; c = r14; r[i+1] = c; r[i] = c[0]  (self-prep)
step  328 pc=  261 op= 26 return_              | close upvalues; RETURN true, i+1, 2
step  329 pc=    1 op= 78 jump                 | pc = 1854  (jump; slot value 95)
step  330 pc= 1854 op=168 eq_jump_rr           | if rnil == rnil then pc = 1855 end  (eq-jump)
step  331 pc= 1855 op=118 gettable_c           | rnil = rnil[nil]
step  332 pc= 1856 op=118 gettable_c           | rnil = rnil[nil]
step  333 pc= 1857 op=118 gettable_c           | rnil = rnil[nil]
step  334 pc= 1858 op= 78 jump                 | pc = 1613  (jump; slot value ?  (target from trace))
step  335 pc= 1613 op= 96 loadk                | rnil = nil
step  336 pc= 1614 op= 78 jump                 | pc = 1755  (jump; slot value ?  (target from trace))
step  337 pc= 1755 op=110 ge_jump_inv          | if nil >= rnil then pc = 2234 end  (ge-jump, const lhs)
step  338 pc= 2234 op= 21 ge_jump              | if rnil >= nil then pc = 2235 end  (ge-jump)
step  339 pc= 2235 op= 78 jump                 | pc = 3196  (jump; slot value ?  (target from trace))
step  340 pc= 3196 op=118 gettable_c           | rnil = rnil[nil]
step  341 pc= 3197 op= 96 loadk                | rnil = nil
step  342 pc= 3198 op= 78 jump                 | pc = 1755  (jump; slot value ?  (target from trace))
step  343 pc= 1755 op=110 ge_jump_inv          | if nil >= rnil then pc = 1756 end  (ge-jump, const lhs)
step  344 pc= 1756 op= 78 jump                 | pc = 2789  (jump; slot value ?  (target from trace))
step  345 pc= 2789 op= 33 getimport            | rnil = env[nil]   (import/global read)
step  346 pc= 2790 op=118 gettable_c           | rnil = rnil[nil]
step  347 pc= 2791 op= 78 jump                 | pc = 4628  (jump; slot value ?  (target from trace))
step  348 pc= 4628 op= 38 loadnil              | r[nil..nil] = nil
step  349 pc= 4629 op=118 gettable_c           | rnil = rnil[nil]
step  350 pc= 4630 op= 96 loadk                | rnil = nil
step  351 pc= 4631 op= 78 jump                 | pc = 1944  (jump; slot value ?  (target from trace))
step  352 pc= 1944 op= 29 ne_jump              | if rnil ~= nil then pc = 1945 end  (eq-fallthrough)
step  353 pc= 1945 op= 78 jump                 | pc = 5187  (jump; slot value ?  (target from trace))
step  354 pc= 5187 op= 96 loadk                | rnil = nil
step  355 pc= 5188 op= 96 loadk                | rnil = nil
step  356 pc= 5189 op= 78 jump                 | pc = 1944  (jump; slot value ?  (target from trace))
step  357 pc= 1944 op= 29 ne_jump              | if rnil ~= nil then pc = 639 end  (eq-fallthrough)
step  358 pc=  639 op= 29 ne_jump              | if rnil ~= nil then pc = 640 end  (eq-fallthrough)
step  359 pc=  640 op= 78 jump                 | pc = 1877  (jump; slot value ?  (target from trace))
step  360 pc= 1877 op=118 gettable_c           | rnil = rnil[nil]
step  361 pc= 1878 op=118 gettable_c           | rnil = rnil[nil]
step  362 pc= 1879 op=118 gettable_c           | rnil = rnil[nil]
step  363 pc= 1880 op= 78 jump                 | pc = 3823  (jump; slot value ?  (target from trace))
step  364 pc= 3823 op= 51 setnil               | rnil = nil
step  365 pc= 3824 op=118 gettable_c           | rnil = rnil[nil]
step  366 pc= 3825 op=118 gettable_c           | rnil = rnil[nil]
step  367 pc= 3826 op=118 gettable_c           | rnil = rnil[nil]
step  368 pc= 3827 op= 78 jump                 | pc = 4030  (jump; slot value ?  (target from trace))
step  369 pc= 4030 op= 96 loadk                | rnil = nil
step  370 pc= 4031 op= 78 jump                 | pc = 274  (jump; slot value ?  (target from trace))
step  371 pc=  274 op= 29 ne_jump              | if r15 ~= 4 then pc = 4973 end  (eq-fallthrough)
step  372 pc= 4973 op= 29 ne_jump              | if rnil ~= nil then pc = 1024 end  (eq-fallthrough)
step  373 pc= 1024 op= 29 ne_jump              | if rnil ~= nil then pc = 1025 end  (eq-fallthrough)
step  374 pc= 1025 op= 78 jump                 | pc = 3833  (jump; slot value ?  (target from trace))
step  375 pc= 3833 op=118 gettable_c           | rnil = rnil[nil]
step  376 pc= 3834 op= 96 loadk                | rnil = nil
step  377 pc= 3835 op= 96 loadk                | rnil = nil
step  378 pc= 3836 op= 78 jump                 | pc = 274  (jump; slot value ?  (target from trace))
step  379 pc=  274 op= 29 ne_jump              | if r15 ~= 4 then pc = 275 end  (eq-fallthrough)
step  380 pc=  275 op= 78 jump                 | pc = 1552  (jump; slot value 122)
step  381 pc= 1552 op=118 gettable_c           | rnil = rnil[nil]
step  382 pc= 1553 op= 96 loadk                | rnil = nil
step  383 pc= 1554 op= 78 jump                 | pc = 274  (jump; slot value ?  (target from trace))
step  384 pc=  274 op= 29 ne_jump              | if r15 ~= 4 then pc = 4973 end  (eq-fallthrough)
step  385 pc= 4973 op= 29 ne_jump              | if rnil ~= nil then pc = 4974 end  (eq-fallthrough)
step  386 pc= 4974 op= 78 jump                 | pc = 5224  (jump; slot value ?  (target from trace))
step  387 pc= 5224 op= 78 jump                 | pc = 679  (jump; slot value ?  (target from trace))
step  388 pc=  679 op=118 gettable_c           | rnil = rnil[nil]
step  389 pc=  680 op=174 gettable_rr          | rnil = rnil[rnil]

-- register snapshots (probe __REG)
-- [early step 1] 
-- [early step 2] 
-- [early step 3] 
-- [early step 4] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn
-- [early step 5] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(0)@-1
-- [early step 6] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(0)@-1
-- [early step 7] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(1)@-1
-- [early step 8] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(2)@-1
-- [early step 9] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(3)@-1
-- [early step 10] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(3)@-1
-- [early step 11] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(3)@-1
-- [early step 12] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(3)@-1
-- [early step 13] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(4)@-1
-- [early step 14] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(5)@-1
-- [early step 15] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(6)@-1
-- [early step 16] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(6)@-1 r15=tbl(6)@-1
-- [early step 17] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(6)@-1 r15=tbl(6)@-1
-- [early step 18] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(6)@-1
-- [early step 19] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(6)@-1
-- [early step 20] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(7)@-1
-- [early step 21] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(8)@-1
-- [early step 22] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(9)@-1
-- [early step 23] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(10)@-1
-- [early step 24] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(11)@-1
-- [early step 25] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(11)@-1 r15=fn
-- [early step 26] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(12)@-1 r15=fn
-- [early step 27] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(13)@-1 r15=fn
-- [early step 28] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(13)@-1 r15=fn
-- [early step 29] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(14)@-1 r15=fn
-- [early step 30] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(15)@-1 r15=fn
-- [early step 31] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(16)@-1 r15=fn
-- [early step 32] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(17)@-1 r15=fn
-- [early step 33] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(18)@-1 r15=fn
-- [early step 34] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(18)@-1 r15=fn
-- [early step 35] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(19)@-1 r15=fn
-- [early step 36] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(20)@-1 r15=fn
-- [early step 37] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(21)@-1 r15=fn
-- [early step 38] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(21)@-1 r15=fn
-- [early step 39] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(22)@-1 r15=fn
-- [early step 40] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(23)@-1 r15=fn
-- [early step 41] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(23)@-1 r15=fn
-- [early step 42] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(24)@-1 r15=fn
-- [early step 43] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(24)@-1 r15=fn
-- [early step 44] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(25)@-1 r15=fn
-- [early step 45] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(26)@-1 r15=fn
-- [early step 46] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(26)@-1 r15=fn
-- [early step 47] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(27)@-1 r15=fn
-- [early step 48] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(27)@-1
-- [early step 49] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(27)@-1
-- [early step 50] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(28)@-1
-- [early step 51] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(28)@-1
-- [early step 52] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(29)@-1
-- [early step 53] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(30)@-1
-- [early step 54] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(31)@-1
-- [early step 55] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(32)@-1
-- [early step 56] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(32)@-1
-- [early step 57] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(33)@-1
-- [early step 58] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(33)@-1
-- [early step 59] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(33)@-1
-- [early step 60] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(33)@-1
-- [early step 61] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(33)@-1 r15=fn
-- [early step 62] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(34)@-1 r15=fn
-- [early step 63] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(35)@-1 r15=fn
-- [early step 64] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(36)@-1 r15=fn
-- [early step 65] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(36)@-1 r15=fn
-- [early step 66] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(37)@-1 r15=fn
-- [early step 67] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(38)@-1 r15=fn
-- [early step 68] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(39)@-1 r15=fn
-- [early step 69] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(40)@-1 r15=fn
-- [early step 70] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(41)@-1 r15=fn
-- [early step 71] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(41)@-1 r15=fn
-- [early step 72] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(41)@-1 r15=fn
-- [early step 73] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(42)@-1 r15=fn
-- [early step 74] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(42)@-1 r15=tbl(0)@-1
-- [early step 75] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(43)@-1 r15=tbl(0)@-1
-- [early step 76] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(43)@-1 r15=tbl(0)@-1
-- [early step 77] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(44)@-1 r15=tbl(0)@-1
-- [early step 78] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(45)@-1 r15=tbl(0)@-1
-- [early step 79] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(45)@-1 r15=fn
-- [early step 80] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(46)@-1 r15=fn
-- [early step 81] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(46)@-1 r15=fn
-- [early step 82] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(47)@-1 r15=fn
-- [early step 83] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(48)@-1 r15=fn
-- [early step 84] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(49)@-1 r15=fn
-- [early step 85] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(49)@-1 r15=fn
-- [early step 86] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(50)@-1 r15=fn
-- [early step 87] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(50)@-1 r15=tbl(17)@-1
-- [early step 88] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(51)@-1 r15=tbl(17)@-1
-- [early step 89] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(51)@-1 r15=tbl(17)@-1
-- [early step 90] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(51)@-1 r15=tbl(17)@-1
-- [early step 91] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(52)@-1 r15=tbl(17)@-1
-- [early step 92] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(53)@-1 r15=tbl(17)@-1
-- [early step 93] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(54)@-1 r15=tbl(17)@-1
-- [early step 94] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(55)@-1 r15=tbl(17)@-1
-- [early step 95] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(55)@-1 r15=tbl(6)@-1
-- [early step 96] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(55)@-1
-- [early step 97] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(55)@-1
-- [early step 98] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(56)@-1
-- [early step 99] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(56)@-1
-- [early step 100] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(57)@-1
-- [early step 101] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(58)@-1
-- [early step 102] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(58)@-1
-- [early step 103] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(58)@-1
-- [early step 104] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(59)@-1
-- [early step 105] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(60)@-1
-- [early step 106] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(61)@-1
-- [early step 107] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(62)@-1
-- [early step 108] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(63)@-1
-- [early step 109] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(64)@-1
-- [early step 110] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(64)@-1
-- [early step 111] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(65)@-1
-- [early step 112] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(65)@-1
-- [early step 113] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(65)@-1 r15=fn
-- [early step 114] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(65)@-1 r15=fn
-- [early step 115] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(65)@-1 r15=fn
-- [early step 116] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(65)@-1 r15=fn
-- [early step 117] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(65)@-1 r15=fn
-- [early step 118] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(65)@-1 r15=fn
-- [early step 119] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(65)@-1 r15=fn
-- [early step 120] r2=tbl(65)@-1 r3=fn r4=fn r5=fn r6=fn r7=fn r8=fn r9=fn r10=fn r11=fn r12=tbl(9)@-1 r13=fn r14=tbl(65)@-1
-- [late step 361] pc1878 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r4=fn r5=121 r6=65
-- [late step 362] pc1879 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r4=fn r5=121 r6=65 r8=fn
-- [late step 363] pc1880 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r4=fn r5=121 r6=65 r8=fn r9=tbl(0)@-1
-- [late step 364] pc3823 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r4=fn r5=121 r6=65 r8=fn r9=tbl(0)@-1
-- [late step 365] pc3824 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r4=fn r5=121 r6=65 r8=fn r9=tbl(0)@-1
-- [late step 366] pc3825 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r4=fn r5=121 r6=65 r8=fn r9=tbl(0)@-1
-- [late step 367] pc3826 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r4=fn r5=121 r6=65 r8=fn r9=tbl(0)@-1
-- [late step 368] pc3827 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r4=fn r5=121 r6=65 r8=fn r9=tbl(0)@-1
-- [late step 369] pc4030 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r4=fn r5=121 r6=65 r8=fn r9=tbl(0)@-1
-- [late step 370] pc4031 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r4=fn r5=1 r6=65 r8=fn r9=tbl(0)@-1
-- [late step 371] pc274 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r4=fn r5=1 r6=65 r8=fn r9=tbl(0)@-1
-- [late step 372] pc4973 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r4=fn r5=1 r6=65 r8=fn r9=tbl(0)@-1
-- [late step 373] pc1024 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r4=fn r5=1 r6=65 r8=fn r9=tbl(0)@-1
-- [late step 374] pc1025 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r4=fn r5=1 r6=65 r8=fn r9=tbl(0)@-1
-- [late step 375] pc3833 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r4=fn r5=1 r6=65 r8=fn r9=tbl(0)@-1
-- [late step 376] pc3834 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r4=fn r5=1 r6=65 r8=fn r9=tbl(0)@-1
-- [late step 377] pc3835 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r4=fn r5=1 r6=65 r8=fn r9=tbl(0)@-1 r11=0
-- [late step 378] pc3836 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r4=fn r5=108 r6=65 r8=fn r9=tbl(0)@-1 r11=0
-- [late step 379] pc274 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r4=fn r5=108 r6=65 r8=fn r9=tbl(0)@-1 r11=0
-- [late step 380] pc275 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r4=fn r5=108 r6=65 r8=fn r9=tbl(0)@-1 r11=0
-- [late step 381] pc1552 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r4=fn r5=108 r6=65 r8=fn r9=tbl(0)@-1 r11=0
-- [late step 382] pc1553 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r4=fn r5=108 r6=65 r8=fn r9=tbl(0)@-1 r11=0 r12=fn
-- [late step 383] pc1554 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r4=fn r5=91 r6=65 r8=fn r9=tbl(0)@-1 r11=0 r12=fn
-- [late step 384] pc274 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r4=fn r5=91 r6=65 r8=fn r9=tbl(0)@-1 r11=0 r12=fn
-- [late step 385] pc4973 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r4=fn r5=91 r6=65 r8=fn r9=tbl(0)@-1 r11=0 r12=fn
-- [late step 386] pc4974 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r4=fn r5=91 r6=65 r8=fn r9=tbl(0)@-1 r11=0 r12=fn
-- [late step 387] pc5224 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r4=fn r5=91 r6=65 r8=fn r9=tbl(0)@-1 r11=0 r12=fn
-- [late step 388] pc679 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r4=fn r5=91 r6=65 r8=fn r9=tbl(0)@-1 r11=0 r12=fn
-- [late step 389] pc680 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r4=fn r5=91 r6=65 r8=fn r9=tbl(0)@-1 r11=0 r12=fn r14="cancel"
-- [late step 330] pc1854 
-- [late step 331] pc1855 r1=tbl(65)@-1
-- [late step 332] pc1856 r1=tbl(65)@-1
-- [late step 333] pc1857 r1=tbl(65)@-1
-- [late step 334] pc1858 r1=tbl(65)@-1
-- [late step 335] pc1613 r1=tbl(65)@-1
-- [late step 336] pc1614 r1=tbl(65)@-1 r5=61
-- [late step 337] pc1755 r1=tbl(65)@-1 r5=61
-- [late step 338] pc2234 r1=tbl(65)@-1 r5=61
-- [late step 339] pc2235 r1=tbl(65)@-1 r5=61
-- [late step 340] pc3196 r1=tbl(65)@-1 r5=61
-- [late step 341] pc3197 r1=tbl(65)@-1 r2=fn r5=61
-- [late step 342] pc3198 r1=tbl(65)@-1 r2=fn r5=120
-- [late step 343] pc1755 r1=tbl(65)@-1 r2=fn r5=120
-- [late step 344] pc1756 r1=tbl(65)@-1 r2=fn r5=120
-- [late step 345] pc2789 r1=tbl(65)@-1 r2=fn r5=120
-- [late step 346] pc2790 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r5=120
-- [late step 347] pc2791 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r4=fn r5=120
-- [late step 348] pc4628 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r4=fn r5=120
-- [late step 349] pc4629 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r4=fn r5=120
-- [late step 350] pc4630 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r4=fn r5=120
-- [late step 351] pc4631 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r4=fn r5=2
-- [late step 352] pc1944 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r4=fn r5=2
-- [late step 353] pc1945 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r4=fn r5=2
-- [late step 354] pc5187 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r4=fn r5=2
-- [late step 355] pc5188 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r4=fn r5=2 r6=65
-- [late step 356] pc5189 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r4=fn r5=121 r6=65
-- [late step 357] pc1944 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r4=fn r5=121 r6=65
-- [late step 358] pc639 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r4=fn r5=121 r6=65
-- [late step 359] pc640 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r4=fn r5=121 r6=65
-- [late step 360] pc1877 r1=tbl(65)@-1 r2=fn r3=tbl(9)@-1 r4=fn r5=121 r6=65
