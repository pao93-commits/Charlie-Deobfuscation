-- devirtualized executed program (v14.9 attachment round)
-- source: bfa33b1cc040408c.lua (entry :b, single interpreter loop C=(A[Q]))
-- trace: 586 executed steps, 31 distinct ops
-- evidence: work/v149/runs/bfa33b1cc040408c_probe1.txt (probe runner, bounded, honest task.cancel stop)
-- semantics: work/v149/bfa33b1cc040408c_arms.txt (byte-exact op arms)
-- note: 'rN' = VM register N; M[] = the machine table; env reads E[K] shown with observed values

step    1 pc=    1 op=138 jump                 | pc = 67  (jump)
step    2 pc=   68 op=138 jump                 | pc = 92  (jump)
step    3 pc=   93 op= 57 varargprep           | H,u <- table.pack(...) (varargs prep)
step    4 pc=   94 op=153 newtable             | r2 = {}
step    5 pc=   95 op=134 le_jump_inv2         | if r0 <= "utf8" then pc = 3 end
step    6 pc=   96 op=138 jump                 | pc = 3  (jump)
step    7 pc=   97 op=112 settable_reg         | r2[21] = r3
step    8 pc=   98 op=150 settable_const       | r2[27] = "writeu32"   (machine-table store)
step    9 pc=   99 op=150 settable_const       | r2[114] = "status"   (machine-table store)
step   10 pc=  100 op=150 settable_const       | r2[173] = "currentline"   (machine-table store)
step   11 pc=  101 op= 30 getimport            | r3 = env["game"]   (import/global read)
step   12 pc=  102 op=138 jump                 | pc = 318  (jump)
step   13 pc=  319 op=112 settable_reg         | r2[130] = r3
step   14 pc=  320 op= 30 getimport            | r3 = env["string"]   (import/global read)
step   15 pc=  321 op=164 gettable_const2      | r3 = r3["gmatch"]
step   16 pc=  322 op=112 settable_reg         | r2[143] = r3
step   17 pc=  323 op=150 settable_const       | r2[148] = "GetChildren"   (machine-table store)
step   18 pc=  324 op=150 settable_const       | r2[28] = "what"   (machine-table store)
step   19 pc=  325 op=138 jump                 | pc = 212  (jump)
step   20 pc=  213 op= 30 getimport            | r3 = env["tonumber"]   (import/global read)
step   21 pc=  214 op=206 scratch_setup5       | D <- j; l <- d[pc]
step   22 pc=  215 op=141 scratch_index        | D <- D[l]
step   23 pc=  216 op= 64 scratch_get_setup    | l <- T[pc]; b <- j; V <- P[pc] (gettable setup)
step   24 pc=  217 op= 80 gettable_finish      | b <- b[V]; D[l] <- b
step   25 pc=  218 op=150 settable_const       | r2[167] = "NextUnitVector"   (machine-table store)
step   26 pc=  219 op=150 settable_const       | r2[176] = "rep"   (machine-table store)
step   27 pc=  220 op= 30 getimport            | r3 = env["Path2DControlPoint"]   (import/global read)
step   28 pc=  221 op=164 gettable_const2      | r3 = r3["new"]
step   29 pc=  222 op=112 settable_reg         | r2[81] = r3
step   30 pc=  223 op=138 jump                 | pc = 283  (jump)
step   31 pc=  284 op= 30 getimport            | r3 = env["string"]   (import/global read)
step   32 pc=  285 op=164 gettable_const2      | r3 = r3["gsub"]
step   33 pc=  286 op=112 settable_reg         | r2[87] = r3
step   34 pc=  287 op=138 jump                 | pc = 207  (jump)
step   35 pc=  208 op= 30 getimport            | r3 = env["bit32"]   (import/global read)
step   36 pc=  209 op=164 gettable_const2      | r3 = r3["bor"]
step   37 pc=  210 op=112 settable_reg         | r2[15] = r3
step   38 pc=  211 op= 30 getimport            | r3 = env["task"]   (import/global read)
step   39 pc=  212 op=138 jump                 | pc = 238  (jump)
step   40 pc=  239 op=112 settable_reg         | r2[171] = r3
step   41 pc=  240 op=150 settable_const       | r2[5] = "StarterPlayer"   (machine-table store)
step   42 pc=  241 op= 30 getimport            | r3 = env["rawget"]   (import/global read)
step   43 pc=  242 op=112 settable_reg         | r2[89] = r3
step   44 pc=  243 op=150 settable_const       | r2[82] = "Clone"   (machine-table store)
step   45 pc=  244 op=138 jump                 | pc = 252  (jump)
step   46 pc=  253 op= 30 getimport            | r3 = env["bit32"]   (import/global read)
step   47 pc=  254 op=164 gettable_const2      | r3 = r3["countlz"]
step   48 pc=  255 op=112 settable_reg         | r2[22] = r3
step   49 pc=  256 op=150 settable_const       | r2[63] = "EnumItem"   (machine-table store)
step   50 pc=  257 op=138 jump                 | pc = 269  (jump)
step   51 pc=  270 op= 30 getimport            | r3 = env["utf8"]   (import/global read)
step   52 pc=  271 op=164 gettable_const2      | r3 = r3["nfcnormalize"]
step   53 pc=  272 op=112 settable_reg         | r2[19] = r3
step   54 pc=  273 op= 30 getimport            | r3 = env["string"]   (import/global read)
step   55 pc=  274 op=164 gettable_const2      | r3 = r3["format"]
step   56 pc=  275 op=112 settable_reg         | r2[86] = r3
step   57 pc=  276 op=150 settable_const       | r2[57] = "getinfo"   (machine-table store)
step   58 pc=  277 op= 30 getimport            | r3 = env["table"]   (import/global read)
step   59 pc=  278 op=112 settable_reg         | r2[54] = r3
step   60 pc=  279 op=138 jump                 | pc = 27  (jump)
step   61 pc=   28 op=150 settable_const       | r2[61] = "Path2D"   (machine-table store)
step   62 pc=   29 op=150 settable_const       | r2[159] = "Connected"   (machine-table store)
step   63 pc=   30 op=150 settable_const       | r2[55] = "Name"   (machine-table store)
step   64 pc=   31 op=150 settable_const       | r2[104] = "RequestAsync"   (machine-table store)
step   65 pc=   32 op=150 settable_const       | r2[129] = "DataModel"   (machine-table store)
step   66 pc=   33 op=150 settable_const       | r2[156] = "HumanoidCollisionType"   (machine-table store)
step   67 pc=   34 op=138 jump                 | pc = 262  (jump)
step   68 pc=  263 op=150 settable_const       | r2[29] = "yield"   (machine-table store)
step   69 pc=  264 op=126 scratch_get_setup3   | D <- j; l <- t[pc]; D <- D[l]
step   70 pc=  265 op= 23 scratch_l_K          | l <- K[pc] (operand scratch)
step   71 pc=  266 op=  6 scratch_b_R          | scratch.b = "X"
step   72 pc=  267 op= 26 store_scratch        | D[l] = scratch.b   (store; b was nil)
step   73 pc=  268 op= 30 getimport            | r3 = env["type"]   (import/global read)
step   74 pc=  269 op=138 jump                 | pc = 34  (jump)
step   75 pc=   35 op=112 settable_reg         | r2[14] = r3
step   76 pc=   36 op=150 settable_const       | r2[131] = "IsClient"   (machine-table store)
step   77 pc=   37 op=150 settable_const       | r2[172] = ":(%d+)[:\r\]"   (machine-table store)
step   78 pc=   38 op=138 jump                 | pc = 120  (jump)
step   79 pc=  121 op=150 settable_const       | r2[139] = "rawget"   (machine-table store)
step   80 pc=  122 op= 30 getimport            | r3 = env["UDim2"]   (import/global read)
step   81 pc=  123 op=164 gettable_const2      | r3 = r3["new"]
step   82 pc=  124 op=112 settable_reg         | r2[157] = r3
step   83 pc=  125 op= 30 getimport            | r3 = env["loadstring"]   (import/global read)
step   84 pc=  126 op=138 jump                 | pc = 102  (jump)
step   85 pc=  103 op=112 settable_reg         | r2[68] = r3
step   86 pc=  104 op= 30 getimport            | r3 = env["workspace"]   (import/global read)
step   87 pc=  105 op=112 settable_reg         | r2[166] = r3
step   88 pc=  106 op=150 settable_const       | r2[1] = "writeu8"   (machine-table store)
step   89 pc=  107 op=150 settable_const       | r2[117] = "gmatch"   (machine-table store)
step   90 pc=  108 op=150 settable_const       | r2[146] = "create"   (machine-table store)
step   91 pc=  109 op=138 jump                 | pc = 152  (jump)
step   92 pc=  153 op=150 settable_const       | r2[88] = "ClassName"   (machine-table store)
step   93 pc=  154 op=150 settable_const       | r2[25] = "Your Lua environment does not support load or loadstring, therefore you are unable to use Luraph's 'LPH_NO_UPVALUES' macro."   (machine-table store)
step   94 pc=  155 op=150 settable_const       | r2[151] = "insert"   (machine-table store)
step   95 pc=  156 op=150 settable_const       | r2[106] = "Folder"   (machine-table store)
step   96 pc=  157 op=164 gettable_const2      | r1103 = r549[nil]
step   97 pc=  158 op=202 loadk                | r2 = 80
step   98 pc=  159 op=138 jump                 | pc = 992  (jump)
step   99 pc=  160 op= 30 getimport            | r3 = env["Enum"]   (import/global read)
step  100 pc=  161 op=112 settable_reg         | r2[120] = r3
step  101 pc=  162 op=138 jump                 | pc = 17  (jump)
step  102 pc=   18 op=150 settable_const       | r2[102] = "The metatable is locked"   (machine-table store)
step  103 pc=   19 op= 30 getimport            | r3 = env["CFrame"]   (import/global read)
step  104 pc=   20 op=112 settable_reg         | r2[112] = r3
step  105 pc=   21 op=150 settable_const       | r2[111] = "IsServer"   (machine-table store)
step  106 pc=   22 op=150 settable_const       | r2[76] = "gsub"   (machine-table store)
step  107 pc=   23 op=138 jump                 | pc = 177  (jump)
step  108 pc=  178 op=150 settable_const       | r2[94] = "Luraph"   (machine-table store)
step  109 pc=  179 op=150 settable_const       | r2[59] = "Shuffle"   (machine-table store)
step  110 pc=  180 op=150 settable_const       | r2[119] = "KCkQQZ"   (machine-table store)
step  111 pc=  181 op=150 settable_const       | r2[160] = "type"   (machine-table store)
step  112 pc=  182 op= 30 getimport            | r3 = env["string"]   (import/global read)
step  113 pc=  183 op=164 gettable_const2      | r3 = r3["sub"]
step  114 pc=  184 op=112 settable_reg         | r2[20] = r3
step  115 pc=  185 op=150 settable_const       | r2[92] = "abs"   (machine-table store)
step  116 pc=  186 op=138 jump                 | pc = 145  (jump)
step  117 pc=  146 op=150 settable_const       | r2[116] = "Instance"   (machine-table store)
step  118 pc=  147 op=112 settable_reg         | r2[152] = r0
step  119 pc=  148 op=150 settable_const       | r2[145] = "sub"   (machine-table store)
step  120 pc=  149 op=150 settable_const       | r2[115] = "next"   (machine-table store)
step  121 pc=  150 op= 30 getimport            | r3 = env["debug"]   (import/global read)
step  122 pc=  151 op=112 settable_reg         | r2[96] = r3
step  123 pc=  152 op=138 jump                 | pc = 310  (jump)
step  124 pc=  311 op= 30 getimport            | r3 = env["string"]   (import/global read)
step  125 pc=  312 op=112 settable_reg         | r2[97] = r3
step  126 pc=  313 op=150 settable_const       | r2[75] = "wait"   (machine-table store)
step  127 pc=  314 op=138 jump                 | pc = 186  (jump)
step  128 pc=  187 op=150 settable_const       | r2[138] = "Enum"   (machine-table store)
step  129 pc=  188 op=150 settable_const       | r2[110] = "format"   (machine-table store)
step  130 pc=  189 op=150 settable_const       | r2[121] = "Enums"   (machine-table store)
step  131 pc=  190 op= 91 le_jump_inv          | if r223 >= nil then pc = 0 end
step  132 pc=  224 op=150 settable_const       | r2[100] = "븀훴ȇ븋뮢꼜"   (machine-table store)
step  133 pc=  225 op=126 scratch_get_setup3   | D <- j; l <- t[pc]; D <- D[l]
step  134 pc=  226 op= 23 scratch_l_K          | l <- K[pc] (operand scratch)
step  135 pc=  227 op=  6 scratch_b_R          | scratch.b = "tostring"
step  136 pc=  228 op= 26 store_scratch        | D[l] = scratch.b   (store; b was nil)
step  137 pc=  229 op= 30 getimport            | r3 = env["string"]   (import/global read)
step  138 pc=  230 op=164 gettable_const2      | r3 = r3["match"]
step  139 pc=  231 op=112 settable_reg         | r2[133] = r3
step  140 pc=  232 op=150 settable_const       | r2[32] = "isyieldable"   (machine-table store)
step  141 pc=  233 op=150 settable_const       | r2[140] = "RunService"   (machine-table store)
step  142 pc=  234 op=138 jump                 | pc = 141  (jump)
step  143 pc=  142 op=150 settable_const       | r2[165] = " --[[%s]] return setfenv(function(...) return %s(...) end, setmetatable({ [\"%s\"] = ... }, { __index = getfenv((...)) })) "   (machine-table store)
step  144 pc=  143 op= 30 getimport            | r3 = env["bit32"]   (import/global read)
step  145 pc=  144 op=164 gettable_const2      | r3 = r3["band"]
step  146 pc=  145 op=138 jump                 | pc = 72  (jump)
step  147 pc=   73 op=112 settable_reg         | r2[35] = r3
step  148 pc=   74 op=126 scratch_get_setup3   | D <- j; l <- t[pc]; D <- D[l]
step  149 pc=   75 op= 23 scratch_l_K          | l <- K[pc] (operand scratch)
step  150 pc=   76 op=  6 scratch_b_R          | scratch.b = "error"
step  151 pc=   77 op= 26 store_scratch        | D[l] = scratch.b   (store; b was nil)
step  152 pc=   78 op= 85 ne_jump              | if r332 ~= "WaitForChild" then pc = 2 end
step  153 pc=   79 op=138 jump                 | pc = 311  (jump)
step  154 pc=   80 op=150 settable_const       | r2[142] = "Frame"   (machine-table store)
step  155 pc=   81 op=150 settable_const       | r2[13] = "readu8"   (machine-table store)
step  156 pc=   82 op= 30 getimport            | r3 = env["coroutine"]   (import/global read)
step  157 pc=   83 op=112 settable_reg         | r2[11] = r3
step  158 pc=   84 op= 30 getimport            | r3 = env["math"]   (import/global read)
step  159 pc=   85 op=112 settable_reg         | r2[17] = r3
step  160 pc=   86 op=138 jump                 | pc = 109  (jump)
step  161 pc=  110 op= 30 getimport            | r3 = env["buffer"]   (import/global read)
step  162 pc=  111 op=206 scratch_setup5       | D <- j; l <- d[pc]
step  163 pc=  112 op=141 scratch_index        | D <- D[l]
step  164 pc=  113 op= 64 scratch_get_setup    | l <- T[pc]; b <- j; V <- P[pc] (gettable setup)
step  165 pc=  114 op= 80 gettable_finish      | b <- b[V]; D[l] <- b
step  166 pc=  115 op=150 settable_const       | r2[124] = "Disconnect"   (machine-table store)
step  167 pc=  116 op=150 settable_const       | r2[163] = "slnaf"   (machine-table store)
step  168 pc=  117 op=150 settable_const       | r2[24] = "rawset"   (machine-table store)
step  169 pc=  118 op=150 settable_const       | r2[85] = "FromValue"   (machine-table store)
step  170 pc=  119 op=150 settable_const       | r2[42] = "getfenv"   (machine-table store)
step  171 pc=  120 op=138 jump                 | pc = 194  (jump)
step  172 pc=  195 op= 30 getimport            | r3 = env["select"]   (import/global read)
step  173 pc=  196 op=206 scratch_setup5       | D <- j; l <- d[pc]
step  174 pc=  197 op=141 scratch_index        | D <- D[l]
step  175 pc=  198 op= 64 scratch_get_setup    | l <- T[pc]; b <- j; V <- P[pc] (gettable setup)
step  176 pc=  199 op= 80 gettable_finish      | b <- b[V]; D[l] <- b
step  177 pc=  200 op= 30 getimport            | r3 = env["string"]   (import/global read)
step  178 pc=  201 op=138 jump                 | pc = 162  (jump)
step  179 pc=  163 op=164 gettable_const2      | r3 = r3["rep"]
step  180 pc=  164 op=112 settable_reg         | r2[149] = r3
step  181 pc=  165 op=150 settable_const       | r2[154] = "getmetatable"   (machine-table store)
step  182 pc=  166 op=150 settable_const       | r2[91] = "find"   (machine-table store)
step  183 pc=  167 op=150 settable_const       | r2[49] = "Y"   (machine-table store)
step  184 pc=  168 op=150 settable_const       | r2[65] = "new"   (machine-table store)
step  185 pc=  169 op=150 settable_const       | r2[6] = "C"   (machine-table store)
step  186 pc=  170 op=138 jump                 | pc = 287  (jump)
step  187 pc=  288 op=150 settable_const       | r2[3] = "table"   (machine-table store)
step  188 pc=  289 op=184 scratch_setup4       | D <- j; l <- t[pc]
step  189 pc=  290 op= 62 getenv_K             | b <- E[K] (env read to scratch)
step  190 pc=  291 op= 26 store_scratch        | D[l] = scratch.b   (store; b was nil)
step  191 pc=  292 op=164 gettable_const2      | r3 = r3["rshift"]
step  192 pc=  293 op=112 settable_reg         | r2[26] = r3
step  193 pc=  294 op=150 settable_const       | r2[50] = "IsStudio"   (machine-table store)
step  194 pc=  295 op= 30 getimport            | r3 = env["rawset"]   (import/global read)
step  195 pc=  296 op=138 jump                 | pc = 302  (jump)
step  196 pc=  303 op=112 settable_reg         | r2[58] = r3
step  197 pc=  304 op=150 settable_const       | r2[141] = "Connect"   (machine-table store)
step  198 pc=  305 op=150 settable_const       | r2[108] = "Scale"   (machine-table store)
step  199 pc=  306 op=150 settable_const       | r2[162] = "Changed"   (machine-table store)
step  200 pc=  307 op=150 settable_const       | r2[125] = "NextInteger"   (machine-table store)
step  201 pc=  308 op= 30 getimport            | r3 = env["assert"]   (import/global read)
step  202 pc=  309 op=112 settable_reg         | r2[127] = r3
step  203 pc=  310 op=138 jump                 | pc = 279  (jump)
step  204 pc=  280 op=150 settable_const       | r2[48] = "close"   (machine-table store)
step  205 pc=  281 op=150 settable_const       | r2[56] = "delay"   (machine-table store)
step  206 pc=  282 op= 30 getimport            | r3 = env["string"]   (import/global read)
step  207 pc=  283 op=138 jump                 | pc = 38  (jump)
step  208 pc=   39 op=164 gettable_const2      | r3 = r3["find"]
step  209 pc=   40 op=112 settable_reg         | r2[168] = r3
step  210 pc=   41 op= 30 getimport            | r3 = env["Random"]   (import/global read)
step  211 pc=   42 op=138 jump                 | pc = 257  (jump)
step  212 pc=  258 op=112 settable_reg         | r2[90] = r3
step  213 pc=  259 op= 30 getimport            | r3 = env["setmetatable"]   (import/global read)
step  214 pc=  260 op=112 settable_reg         | r2[177] = r3
step  215 pc=  261 op=150 settable_const       | r2[83] = "number"   (machine-table store)
step  216 pc=  262 op=138 jump                 | pc = 296  (jump)
step  217 pc=  297 op=150 settable_const       | r2[53] = "info"   (machine-table store)
step  218 pc=  298 op=150 settable_const       | r2[40] = "match"   (machine-table store)
step  219 pc=  299 op= 30 getimport            | r3 = env["iscclosure"]   (import/global read)
step  220 pc=  300 op=112 settable_reg         | r2[170] = r3
step  221 pc=  301 op=150 settable_const       | r2[34] = "wrap"   (machine-table store)
step  222 pc=  302 op=138 jump                 | pc = 329  (jump)
step  223 pc=  330 op=150 settable_const       | r2[137] = "Position"   (machine-table store)
step  224 pc=  331 op= 30 getimport            | r3 = env["pcall"]   (import/global read)
step  225 pc=  332 op=112 settable_reg         | r2[23] = r3
step  226 pc=  333 op= 30 getimport            | r3 = env["utf8"]   (import/global read)
step  227 pc=  334 op=112 settable_reg         | r2[70] = r3
step  228 pc=  335 op=150 settable_const       | r2[30] = "string"   (machine-table store)
step  229 pc=  336 op=138 jump                 | pc = 23  (jump)
step  230 pc=   24 op= 30 getimport            | r3 = env["string"]   (import/global read)
step  231 pc=   25 op=164 gettable_const2      | r3 = r3["byte"]
step  232 pc=   26 op=112 settable_reg         | r2[123] = r3
step  233 pc=   27 op=138 jump                 | pc = 42  (jump)
step  234 pc=   43 op=150 settable_const       | r2[107] = "InnerBox"   (machine-table store)
step  235 pc=   44 op=150 settable_const       | r2[84] = "pack"   (machine-table store)
step  236 pc=   45 op=150 settable_const       | r2[8] = "namewhat"   (machine-table store)
step  237 pc=   46 op=138 jump                 | pc = 63  (jump)
step  238 pc=   64 op=150 settable_const       | r2[33] = "Value"   (machine-table store)
step  239 pc=   65 op= 30 getimport            | r3 = env["typeof"]   (import/global read)
step  240 pc=   66 op=112 settable_reg         | r2[2] = r3
step  241 pc=   67 op=138 jump                 | pc = 248  (jump)
step  242 pc=  249 op=150 settable_const       | r2[136] = "NextNumber"   (machine-table store)
step  243 pc=  250 op=150 settable_const       | r2[74] = "삖톋늶쵴쮞끰젎"   (machine-table store)
step  244 pc=  251 op=150 settable_const       | r2[4] = nil   (machine-table store)
step  245 pc=  252 op=138 jump                 | pc = 201  (jump)
step  246 pc=  202 op=150 settable_const       | r2[64] = "cancel"   (machine-table store)
step  247 pc=  203 op=150 settable_const       | r2[135] = true   (machine-table store)
step  248 pc=  204 op=150 settable_const       | r2[105] = "resume"   (machine-table store)
step  249 pc=  205 op=150 settable_const       | r2[158] = "readu32"   (machine-table store)
step  250 pc=  206 op=150 settable_const       | r2[38] = "select"   (machine-table store)
step  251 pc=  207 op=138 jump                 | pc = 46  (jump)
step  252 pc=   47 op=150 settable_const       | r2[174] = "GetAsync"   (machine-table store)
step  253 pc=   48 op=150 settable_const       | r2[103] = "ScreenGui"   (machine-table store)
step  254 pc=   49 op= 30 getimport            | r3 = env["table"]   (import/global read)
step  255 pc=   50 op=164 gettable_const2      | r3 = r3["insert"]
step  256 pc=   51 op=138 jump                 | pc = 1  (jump)
step  257 pc=    2 op=112 settable_reg         | r2[98] = r3
step  258 pc=    3 op=126 scratch_get_setup3   | D <- j; l <- t[pc]; D <- D[l]
step  259 pc=    4 op=131 getglobal_slot       | r[d] <- M[37][P] (machine-slot global read)
step  260 pc=    5 op=202 loadk                | r63 = nil
step  261 pc=    6 op=138 jump                 | pc = 42  (jump)
step  262 pc=    7 op=150 settable_const       | r2[52] = "tonumber"   (machine-table store)
step  263 pc=    8 op= 30 getimport            | r3 = env["getmetatable"]   (import/global read)
step  264 pc=    9 op=112 settable_reg         | r2[118] = r3
step  265 pc=   10 op=150 settable_const       | r2[67] = "copy"   (machine-table store)
step  266 pc=   11 op=138 jump                 | pc = 190  (jump)
step  267 pc=  191 op=138 jump                 | pc = 649  (jump)
step  268 pc=  192 op= 30 getimport            | r3 = env["tostring"]   (import/global read)
step  269 pc=  193 op=112 settable_reg         | r2[99] = r3
step  270 pc=  194 op=138 jump                 | pc = 86  (jump)
step  271 pc=   87 op=150 settable_const       | r2[36] = "nparams"   (machine-table store)
step  272 pc=   88 op=150 settable_const       | r2[77] = "assert"   (machine-table store)
step  273 pc=   89 op=150 settable_const       | r2[18] = "Parent"   (machine-table store)
step  274 pc=   90 op=150 settable_const       | r2[44] = ""   (machine-table store)
step  275 pc=   91 op= 30 getimport            | r3 = env["islclosure"]   (import/global read)
step  276 pc=   92 op=138 jump                 | pc = 137  (jump)
step  277 pc=  138 op=202 loadk                | r97 = nil
step  278 pc=  139 op=138 jump                 | pc = 241  (jump)
step  279 pc=  140 op=150 settable_const       | r2[62] = "userdata"   (machine-table store)
step  280 pc=  141 op=138 jump                 | pc = 126  (jump)
step  281 pc=  127 op=150 settable_const       | r2[31] = "concat"   (machine-table store)
step  282 pc=  128 op=126 scratch_get_setup3   | D <- j; l <- t[pc]; D <- D[l]
step  283 pc=  129 op= 23 scratch_l_K          | l <- K[pc] (operand scratch)
step  284 pc=  130 op=  6 scratch_b_R          | scratch.b = "lastlinedefined"
step  285 pc=  131 op= 26 store_scratch        | D[l] = scratch.b   (store; b was nil)
step  286 pc=  132 op= 30 getimport            | r3 = env["xpcall"]   (import/global read)
step  287 pc=  133 op=112 settable_reg         | r2[69] = r3
step  288 pc=  134 op=150 settable_const       | r2[78] = "=[C]"   (machine-table store)
step  289 pc=  135 op= 30 getimport            | r3 = env["Vector3"]   (import/global read)
step  290 pc=  136 op=112 settable_reg         | r2[93] = r3
step  291 pc=  137 op=138 jump                 | pc = 170  (jump)
step  292 pc=  171 op=150 settable_const       | r2[10] = "isvararg"   (machine-table store)
step  293 pc=  172 op=150 settable_const       | r2[155] = "Workspace"   (machine-table store)
step  294 pc=  173 op=150 settable_const       | r2[72] = "Size"   (machine-table store)
step  295 pc=  174 op=150 settable_const       | r2[66] = "linedefined"   (machine-table store)
step  296 pc=  175 op= 30 getimport            | r3 = env["UDim"]   (import/global read)
step  297 pc=  176 op=138 jump                 | pc = 51  (jump)
step  298 pc=   52 op=164 gettable_const2      | r3 = r3["new"]
step  299 pc=   53 op=112 settable_reg         | r2[43] = r3
step  300 pc=   54 op=150 settable_const       | r2[134] = "IsA"   (machine-table store)
step  301 pc=   55 op=150 settable_const       | r2[122] = "char"   (machine-table store)
step  302 pc=   56 op=150 settable_const       | r2[16] = "__index"   (machine-table store)
step  303 pc=   57 op= 63 setnil               | r1095 = nil
step  304 pc=   58 op=164 gettable_const2      | r0 = r68[nil]
step  305 pc=   69 op=150 settable_const       | r2[95] = "xpcall"   (machine-table store)
step  306 pc=   70 op= 30 getimport            | r3 = env["error"]   (import/global read)
step  307 pc=   71 op=112 settable_reg         | r2[153] = r3
step  308 pc=   72 op=138 jump                 | pc = 314  (jump)
step  309 pc=  315 op= 30 getimport            | r3 = env["Instance"]   (import/global read)
step  310 pc=  316 op=112 settable_reg         | r2[46] = r3
step  311 pc=  317 op=205 import_materialize   | r3 = import-cell unpack(table(10)@-1)  (env facade)
step  312 pc=  318 op=138 jump                 | pc = 325  (jump)
step  313 pc=  326 op=112 settable_reg         | r2[0] = r3
step  314 pc=  327 op= 30 getimport            | r3 = env["next"]   (import/global read)
step  315 pc=  328 op=112 settable_reg         | r2[71] = r3
step  316 pc=  329 op=138 jump                 | pc = 244  (jump)
step  317 pc=  245 op=150 settable_const       | r2[47] = "byte"   (machine-table store)
step  318 pc=  246 op=150 settable_const       | r2[37] = "setmetatable"   (machine-table store)
step  319 pc=  247 op= 30 getimport            | r3 = env["bit32"]   (import/global read)
step  320 pc=  248 op=138 jump                 | pc = 11  (jump)
step  321 pc=   12 op=164 gettable_const2      | r3 = r3["countrz"]
step  322 pc=   13 op=112 settable_reg         | r2[113] = r3
step  323 pc=   14 op=150 settable_const       | r2[41] = "PostAsync"   (machine-table store)
step  324 pc=   15 op=150 settable_const       | r2[39] = "source"   (machine-table store)
step  325 pc=   16 op=150 settable_const       | r2[128] = "[C]"   (machine-table store)
step  326 pc=   17 op=138 jump                 | pc = 59  (jump)
step  327 pc=   60 op=202 loadk                | r2 = 164
step  328 pc=   61 op=138 jump                 | pc = 284  (jump)
step  329 pc=   62 op=150 settable_const       | r2[79] = "spawn"   (machine-table store)
step  330 pc=   63 op=138 jump                 | pc = 234  (jump)
step  331 pc=  235 op= 21 self_prep            | r2 = r2[0]; r3 = r2  (self prep)
step  332 pc=  236 op=187 call1                | r2 = r2(r3 )  (call)
step  333 pc=    1 op=138 jump                 | pc = 67  (jump)
step  334 pc= 4857 op=174 varargprep2          | r[1..nil] = varargs
step  335 pc= 4858 op=164 gettable_const2      | rnil = rnil[nil]
step  336 pc= 4859 op=164 gettable_const2      | rnil = rnil[nil]
step  337 pc= 4860 op=164 gettable_const2      | rnil = rnil[nil]
step  338 pc= 4861 op=202 loadk                | rnil = nil
step  339 pc= 4862 op=138 jump                 | pc = nil  (jump)
step  340 pc= 1590 op= 85 ne_jump              | if rnil ~= nil then pc = nil end
step  341 pc= 1106 op= 85 ne_jump              | if rnil ~= nil then pc = nil end
step  342 pc= 1107 op=138 jump                 | pc = nil  (jump)
step  343 pc= 4416 op=164 gettable_const2      | rnil = rnil[nil]
step  344 pc= 4417 op=164 gettable_const2      | rnil = rnil[nil]
step  345 pc= 4418 op=202 loadk                | rnil = nil
step  346 pc= 4419 op=138 jump                 | pc = nil  (jump)
step  347 pc= 2483 op=138 jump                 | pc = nil  (jump)
step  348 pc= 1590 op= 85 ne_jump              | if rnil ~= nil then pc = nil end
step  349 pc= 1591 op=138 jump                 | pc = nil  (jump)
step  350 pc= 4544 op=202 loadk                | rnil = nil
step  351 pc= 4545 op=138 jump                 | pc = nil  (jump)
step  352 pc=   57 op= 63 setnil               | r1095 = nil
step  353 pc=   58 op=164 gettable_const2      | r0 = r68[nil]
step  354 pc=   59 op=164 gettable_const2      | r101 = r363[nil]
step  355 pc=   60 op=202 loadk                | r2 = 164
step  356 pc=   61 op=138 jump                 | pc = 284  (jump)
step  357 pc= 2473 op= 85 ne_jump              | if rnil ~= nil then pc = nil end
step  358 pc= 1714 op= 85 ne_jump              | if rnil ~= nil then pc = nil end
step  359 pc= 4964 op= 85 ne_jump              | if rnil ~= nil then pc = nil end
step  360 pc= 4965 op=138 jump                 | pc = nil  (jump)
step  361 pc= 4324 op=164 gettable_const2      | rnil = rnil[nil]
step  362 pc= 4325 op=202 loadk                | rnil = nil
step  363 pc= 4326 op=138 jump                 | pc = nil  (jump)
step  364 pc= 2473 op= 85 ne_jump              | if rnil ~= nil then pc = nil end
step  365 pc= 2474 op=138 jump                 | pc = nil  (jump)
step  366 pc= 3400 op=164 gettable_const2      | rnil = rnil[nil]
step  367 pc= 3401 op= 71 gettable_reg         | rnil = rnil[rnil]
step  368 pc= 3402 op=202 loadk                | rnil = nil
step  369 pc= 3403 op=138 jump                 | pc = nil  (jump)
step  370 pc= 2473 op= 85 ne_jump              | if rnil ~= nil then pc = nil end
step  371 pc= 1714 op= 85 ne_jump              | if rnil ~= nil then pc = nil end
step  372 pc= 1715 op=138 jump                 | pc = nil  (jump)
step  373 pc= 2329 op=164 gettable_const2      | rnil = rnil[nil]
step  374 pc= 2330 op=138 jump                 | pc = nil  (jump)
step  375 pc= 4845 op=164 gettable_const2      | rnil = rnil[nil]
step  376 pc= 4846 op=202 loadk                | rnil = nil
step  377 pc= 4847 op=164 gettable_const2      | rnil = rnil[nil]
step  378 pc= 4848 op=138 jump                 | pc = nil  (jump)
step  379 pc= 2207 op=164 gettable_const2      | rnil = rnil[nil]
step  380 pc= 2208 op=164 gettable_const2      | rnil = rnil[nil]
step  381 pc= 2209 op=164 gettable_const2      | rnil = rnil[nil]
step  382 pc= 2210 op=164 gettable_const2      | rnil = rnil[nil]
step  383 pc= 2211 op=138 jump                 | pc = nil  (jump)
step  384 pc=  138 op=202 loadk                | r97 = nil
step  385 pc=  139 op=138 jump                 | pc = 241  (jump)
step  386 pc= 1942 op=134 le_jump_inv2         | if rnil <= nil then pc = nil end
step  387 pc= 1943 op=138 jump                 | pc = nil  (jump)
step  388 pc=  540 op=134 le_jump_inv2         | if rnil <= nil then pc = nil end
step  389 pc=  541 op=138 jump                 | pc = nil  (jump)
step  390 pc=  157 op=164 gettable_const2      | r1103 = r549[nil]
step  391 pc=  158 op=202 loadk                | r2 = 80
step  392 pc=  159 op=138 jump                 | pc = 992  (jump)
step  393 pc= 1942 op=134 le_jump_inv2         | if rnil <= nil then pc = nil end
step  394 pc= 1943 op=138 jump                 | pc = nil  (jump)
step  395 pc=  540 op=134 le_jump_inv2         | if rnil <= nil then pc = nil end
step  396 pc= 1708 op=164 gettable_const2      | rnil = rnil[nil]
step  397 pc= 1709 op= 71 gettable_reg         | rnil = rnil[rnil]
step  398 pc= 1710 op=202 loadk                | rnil = nil
step  399 pc= 1711 op=138 jump                 | pc = nil  (jump)
step  400 pc= 1942 op=134 le_jump_inv2         | if rnil <= nil then pc = nil end
step  401 pc= 5070 op=164 gettable_const2      | rnil = rnil[nil]
step  402 pc= 5071 op=164 gettable_const2      | rnil = rnil[nil]
step  403 pc= 5072 op= 71 gettable_reg         | rnil = rnil[rnil]
step  404 pc= 5073 op=164 gettable_const2      | rnil = rnil[nil]
step  405 pc= 5074 op=164 gettable_const2      | rnil = rnil[nil]
step  406 pc= 5075 op=138 jump                 | pc = nil  (jump)
step  407 pc= 1765 op=202 loadk                | rnil = nil
step  408 pc= 1766 op=138 jump                 | pc = nil  (jump)
step  409 pc=  987 op= 91 le_jump_inv          | if rnil >= nil then pc = nil end
step  410 pc=  988 op=138 jump                 | pc = nil  (jump)
step  411 pc= 2811 op=164 gettable_const2      | rnil = rnil[nil]
step  412 pc= 2812 op= 71 gettable_reg         | rnil = rnil[rnil]
step  413 pc= 2813 op=202 loadk                | rnil = nil
step  414 pc= 2814 op=138 jump                 | pc = nil  (jump)
step  415 pc=  987 op= 91 le_jump_inv          | if rnil >= nil then pc = nil end
step  416 pc= 1925 op=134 le_jump_inv2         | if rnil <= nil then pc = nil end
step  417 pc= 1926 op=138 jump                 | pc = nil  (jump)
step  418 pc= 4450 op=138 jump                 | pc = nil  (jump)
step  419 pc= 2230 op=164 gettable_const2      | rnil = rnil[nil]
step  420 pc= 2231 op=164 gettable_const2      | rnil = rnil[nil]
step  421 pc= 2232 op=164 gettable_const2      | rnil = rnil[nil]
step  422 pc= 2233 op=138 jump                 | pc = nil  (jump)
step  423 pc= 2385 op=164 gettable_const2      | rnil = rnil[nil]
step  424 pc= 2386 op= 71 gettable_reg         | rnil = rnil[rnil]
step  425 pc= 2387 op=164 gettable_const2      | rnil = rnil[nil]
step  426 pc= 2388 op=164 gettable_const2      | rnil = rnil[nil]
step  427 pc= 2389 op=164 gettable_const2      | rnil = rnil[nil]
step  428 pc= 2390 op=138 jump                 | pc = nil  (jump)
step  429 pc= 1733 op=164 gettable_const2      | rnil = rnil[nil]
step  430 pc= 1734 op=164 gettable_const2      | rnil = rnil[nil]
step  431 pc= 1735 op=164 gettable_const2      | rnil = rnil[nil]
step  432 pc= 1736 op=138 jump                 | pc = nil  (jump)
step  433 pc= 4509 op=202 loadk                | rnil = nil
step  434 pc= 4510 op=138 jump                 | pc = nil  (jump)
step  435 pc= 3124 op= 85 ne_jump              | if rnil ~= nil then pc = nil end
step  436 pc= 2135 op= 85 ne_jump              | if rnil ~= nil then pc = nil end
step  437 pc= 2754 op= 85 ne_jump              | if rnil ~= nil then pc = nil end
step  438 pc=   78 op= 85 ne_jump              | if r332 ~= "WaitForChild" then pc = 2 end
step  439 pc=   79 op=138 jump                 | pc = 311  (jump)
step  440 pc= 4876 op=164 gettable_const2      | rnil = rnil[nil]
step  441 pc= 4877 op=202 loadk                | rnil = nil
step  442 pc= 4878 op=138 jump                 | pc = nil  (jump)
step  443 pc= 3124 op= 85 ne_jump              | if rnil ~= nil then pc = nil end
step  444 pc= 2135 op= 85 ne_jump              | if rnil ~= nil then pc = nil end
step  445 pc= 2754 op= 85 ne_jump              | if rnil ~= nil then pc = nil end
step  446 pc= 2755 op=138 jump                 | pc = nil  (jump)
step  447 pc= 2910 op=164 gettable_const2      | rnil = rnil[nil]
step  448 pc= 2911 op=202 loadk                | rnil = nil
step  449 pc= 2912 op=138 jump                 | pc = nil  (jump)
step  450 pc= 3124 op= 85 ne_jump              | if rnil ~= nil then pc = nil end
step  451 pc= 2135 op= 85 ne_jump              | if rnil ~= nil then pc = nil end
step  452 pc= 2754 op= 85 ne_jump              | if rnil ~= nil then pc = nil end
step  453 pc=   78 op= 85 ne_jump              | if r332 ~= "WaitForChild" then pc = 2 end
step  454 pc= 2493 op= 85 ne_jump              | if rnil ~= nil then pc = nil end
step  455 pc= 2494 op=138 jump                 | pc = nil  (jump)
step  456 pc= 5100 op=206 scratch_setup5       | D <- j; l <- d[pc]
step  457 pc= 5101 op= 75 scratch_get_setup2   | b <- j; V <- P[pc] (gettable setup)
step  458 pc= 5102 op= 96 gettable_const       | V <- T[pc]; b <- b[V]; D[l] <- b
step  459 pc= 5103 op=202 loadk                | rnil = nil
step  460 pc= 5104 op=138 jump                 | pc = nil  (jump)
step  461 pc= 3124 op= 85 ne_jump              | if rnil ~= nil then pc = nil end
step  462 pc= 2135 op= 85 ne_jump              | if rnil ~= nil then pc = nil end
step  463 pc= 2136 op=138 jump                 | pc = nil  (jump)
step  464 pc=    4 op=131 getglobal_slot       | r[d] <- M[37][P] (machine-slot global read)
step  465 pc=    5 op=202 loadk                | r63 = nil
step  466 pc=    6 op=138 jump                 | pc = 42  (jump)
step  467 pc= 3124 op= 85 ne_jump              | if rnil ~= nil then pc = nil end
step  468 pc= 3125 op=138 jump                 | pc = nil  (jump)
step  469 pc= 3888 op= 30 getimport            | rnil = env[nil]   (import/global read)
step  470 pc= 3889 op=138 jump                 | pc = nil  (jump)
step  471 pc=  561 op=164 gettable_const2      | rnil = rnil[nil]
step  472 pc=  562 op=164 gettable_const2      | rnil = rnil[nil]
step  473 pc=  563 op=164 gettable_const2      | rnil = rnil[nil]
step  474 pc=  564 op=164 gettable_const2      | rnil = rnil[nil]
step  475 pc=  565 op=202 loadk                | rnil = nil
step  476 pc=  566 op=138 jump                 | pc = nil  (jump)
step  477 pc= 1401 op=156 le_jump              | if rnil > nil then pc = nil end
step  478 pc= 2949 op= 85 ne_jump              | if rnil ~= nil then pc = nil end
step  479 pc= 2950 op=138 jump                 | pc = nil  (jump)
step  480 pc= 2034 op=164 gettable_const2      | rnil = rnil[nil]
step  481 pc= 2035 op=202 loadk                | rnil = nil
step  482 pc= 2036 op=138 jump                 | pc = nil  (jump)
step  483 pc= 1401 op=156 le_jump              | if rnil > nil then pc = nil end
step  484 pc= 2949 op= 85 ne_jump              | if rnil ~= nil then pc = nil end
step  485 pc= 3587 op=164 gettable_const2      | rnil = rnil[nil]
step  486 pc= 3588 op=202 loadk                | rnil = nil
step  487 pc= 3589 op=138 jump                 | pc = nil  (jump)
step  488 pc= 1401 op=156 le_jump              | if rnil > nil then pc = nil end
step  489 pc= 1402 op=138 jump                 | pc = nil  (jump)
step  490 pc= 3651 op=164 gettable_const2      | rnil = rnil[nil]
step  491 pc= 3652 op=138 jump                 | pc = nil  (jump)
step  492 pc= 1456 op=131 getglobal_slot       | r[d] <- M[37][P] (machine-slot global read)
step  493 pc= 1457 op=164 gettable_const2      | rnil = rnil[nil]
step  494 pc= 1458 op=164 gettable_const2      | rnil = rnil[nil]
step  495 pc= 1459 op=138 jump                 | pc = nil  (jump)
step  496 pc= 1464 op=164 gettable_const2      | rnil = rnil[nil]
step  497 pc= 1465 op=164 gettable_const2      | rnil = rnil[nil]
step  498 pc= 1466 op= 63 setnil               | rnil = nil
step  499 pc= 1467 op=164 gettable_const2      | rnil = rnil[nil]
step  500 pc= 1468 op=138 jump                 | pc = nil  (jump)
step  501 pc= 1222 op=164 gettable_const2      | rnil = rnil[nil]
step  502 pc= 1223 op=164 gettable_const2      | rnil = rnil[nil]
step  503 pc= 1224 op=202 loadk                | rnil = nil
step  504 pc= 1225 op=138 jump                 | pc = nil  (jump)
step  505 pc= 4879 op=134 le_jump_inv2         | if rnil <= nil then pc = nil end
step  506 pc=  809 op=134 le_jump_inv2         | if rnil <= nil then pc = nil end
step  507 pc=  810 op=138 jump                 | pc = nil  (jump)
step  508 pc= 1588 op= 91 le_jump_inv          | if rnil >= nil then pc = nil end
step  509 pc= 1637 op=134 le_jump_inv2         | if rnil <= nil then pc = nil end
step  510 pc= 1638 op=138 jump                 | pc = nil  (jump)
step  511 pc= 3160 op= 91 le_jump_inv          | if rnil >= nil then pc = nil end
step  512 pc= 3161 op=138 jump                 | pc = nil  (jump)
step  513 pc= 4096 op=164 gettable_const2      | rnil = rnil[nil]
step  514 pc= 4097 op=202 loadk                | rnil = nil
step  515 pc= 4098 op=138 jump                 | pc = nil  (jump)
step  516 pc= 4879 op=134 le_jump_inv2         | if rnil <= nil then pc = nil end
step  517 pc=  809 op=134 le_jump_inv2         | if rnil <= nil then pc = nil end
step  518 pc=  810 op=138 jump                 | pc = nil  (jump)
step  519 pc= 1588 op= 91 le_jump_inv          | if rnil >= nil then pc = nil end
step  520 pc= 1637 op=134 le_jump_inv2         | if rnil <= nil then pc = nil end
step  521 pc=  190 op= 91 le_jump_inv          | if r223 >= nil then pc = 0 end
step  522 pc=  191 op=138 jump                 | pc = 649  (jump)
step  523 pc=  726 op=134 le_jump_inv2         | if rnil <= nil then pc = nil end
step  524 pc=  727 op=138 jump                 | pc = nil  (jump)
step  525 pc= 1424 op=164 gettable_const2      | rnil = rnil[nil]
step  526 pc= 1425 op=202 loadk                | rnil = nil
step  527 pc= 1426 op=138 jump                 | pc = nil  (jump)
step  528 pc= 4879 op=134 le_jump_inv2         | if rnil <= nil then pc = nil end
step  529 pc=  809 op=134 le_jump_inv2         | if rnil <= nil then pc = nil end
step  530 pc=  810 op=138 jump                 | pc = nil  (jump)
step  531 pc= 1588 op= 91 le_jump_inv          | if rnil >= nil then pc = nil end
step  532 pc= 1589 op=138 jump                 | pc = nil  (jump)
step  533 pc= 3696 op=138 jump                 | pc = nil  (jump)
step  534 pc= 2648 op=164 gettable_const2      | rnil = rnil[nil]
step  535 pc= 2649 op= 71 gettable_reg         | rnil = rnil[rnil]
step  536 pc= 2650 op=202 loadk                | rnil = nil
step  537 pc= 2651 op=138 jump                 | pc = nil  (jump)
step  538 pc= 3510 op=138 jump                 | pc = nil  (jump)
step  539 pc= 4879 op=134 le_jump_inv2         | if rnil <= nil then pc = nil end
step  540 pc=  809 op=134 le_jump_inv2         | if rnil <= nil then pc = nil end
step  541 pc=  810 op=138 jump                 | pc = nil  (jump)
step  542 pc= 1588 op= 91 le_jump_inv          | if rnil >= nil then pc = nil end
step  543 pc= 1637 op=134 le_jump_inv2         | if rnil <= nil then pc = nil end
step  544 pc=  190 op= 91 le_jump_inv          | if r223 >= nil then pc = 0 end
step  545 pc=   95 op=134 le_jump_inv2         | if r0 <= "utf8" then pc = 3 end
step  546 pc=   96 op=138 jump                 | pc = 3  (jump)
step  547 pc= 4668 op= 91 le_jump_inv          | if rnil >= nil then pc = nil end
step  548 pc= 1133 op= 91 le_jump_inv          | if rnil >= nil then pc = nil end
step  549 pc= 3568 op=134 le_jump_inv2         | if rnil <= nil then pc = nil end
step  550 pc= 3569 op=138 jump                 | pc = nil  (jump)
step  551 pc= 2177 op= 91 le_jump_inv          | if rnil >= nil then pc = nil end
step  552 pc= 2178 op=138 jump                 | pc = nil  (jump)
step  553 pc= 3624 op=164 gettable_const2      | rnil = rnil[nil]
step  554 pc= 3625 op=202 loadk                | rnil = nil
step  555 pc= 3626 op=138 jump                 | pc = nil  (jump)
step  556 pc= 4879 op=134 le_jump_inv2         | if rnil <= nil then pc = nil end
step  557 pc=  809 op=134 le_jump_inv2         | if rnil <= nil then pc = nil end
step  558 pc= 1637 op=134 le_jump_inv2         | if rnil <= nil then pc = nil end
step  559 pc=  190 op= 91 le_jump_inv          | if r223 >= nil then pc = 0 end
step  560 pc=  191 op=138 jump                 | pc = 649  (jump)
step  561 pc=  726 op=134 le_jump_inv2         | if rnil <= nil then pc = nil end
step  562 pc=   95 op=134 le_jump_inv2         | if r0 <= "utf8" then pc = 3 end
step  563 pc= 1133 op= 91 le_jump_inv          | if rnil >= nil then pc = nil end
step  564 pc= 1134 op=138 jump                 | pc = nil  (jump)
step  565 pc= 3492 op=164 gettable_const2      | rnil = rnil[nil]
step  566 pc= 3493 op=202 loadk                | rnil = nil
step  567 pc= 3494 op=138 jump                 | pc = nil  (jump)
step  568 pc= 4879 op=134 le_jump_inv2         | if rnil <= nil then pc = nil end
step  569 pc=  809 op=134 le_jump_inv2         | if rnil <= nil then pc = nil end
step  570 pc=  810 op=138 jump                 | pc = nil  (jump)
step  571 pc= 1588 op= 91 le_jump_inv          | if rnil >= nil then pc = nil end
step  572 pc= 1637 op=134 le_jump_inv2         | if rnil <= nil then pc = nil end
step  573 pc=  190 op= 91 le_jump_inv          | if r223 >= nil then pc = 0 end
step  574 pc=  191 op=138 jump                 | pc = 649  (jump)
step  575 pc=  726 op=134 le_jump_inv2         | if rnil <= nil then pc = nil end
step  576 pc=   95 op=134 le_jump_inv2         | if r0 <= "utf8" then pc = 3 end
step  577 pc=   96 op=138 jump                 | pc = 3  (jump)
step  578 pc= 4668 op= 91 le_jump_inv          | if rnil >= nil then pc = nil end
step  579 pc= 4669 op=138 jump                 | pc = nil  (jump)
step  580 pc= 4657 op=164 gettable_const2      | rnil = rnil[nil]
step  581 pc= 4658 op=202 loadk                | rnil = nil
step  582 pc= 4659 op=138 jump                 | pc = nil  (jump)
step  583 pc= 4879 op=134 le_jump_inv2         | if rnil <= nil then pc = nil end
step  584 pc= 4880 op=138 jump                 | pc = nil  (jump)
step  585 pc=  765 op=164 gettable_const2      | rnil = rnil[nil]
step  586 pc=  766 op= 71 gettable_reg         | rnil = rnil[rnil]

-- register snapshots (probe __REG)
-- [early step 1] 
-- [early step 2] 
-- [early step 3] 
-- [early step 4] 
-- [early step 5] r2=tbl(0)@-1
-- [early step 6] r2=tbl(0)@-1 r3=tbl(6)@-1
-- [early step 7] r2=tbl(0)@-1
-- [early step 8] r2=tbl(0)@-1
-- [early step 9] r2=tbl(1)@-1
-- [early step 10] r2=tbl(2)@-1
-- [early step 11] r2=tbl(3)@-1
-- [early step 12] r2=tbl(3)@-1
-- [early step 13] r2=tbl(3)@-1
-- [early step 14] r2=tbl(3)@-1
-- [early step 15] r2=tbl(3)@-1 r3=tbl(17)@-1
-- [early step 16] r2=tbl(3)@-1 r3=fn
-- [early step 17] r2=tbl(4)@-1 r3=fn
-- [early step 18] r2=tbl(5)@-1 r3=fn
-- [early step 19] r2=tbl(6)@-1 r3=fn
-- [early step 20] r2=tbl(6)@-1 r3=fn
-- [early step 21] r2=tbl(6)@-1 r3=fn
-- [early step 22] r2=tbl(6)@-1 r3=fn
-- [early step 23] r2=tbl(6)@-1 r3=fn
-- [early step 24] r2=tbl(6)@-1 r3=fn
-- [early step 25] r2=tbl(7)@-1 r3=fn
-- [early step 26] r2=tbl(8)@-1 r3=fn
-- [early step 27] r2=tbl(9)@-1 r3=fn
-- [early step 28] r2=tbl(9)@-1 r3=tbl(0)@-1
-- [early step 29] r2=tbl(9)@-1 r3=fn
-- [early step 30] r2=tbl(10)@-1 r3=fn
-- [early step 31] r2=tbl(10)@-1 r3=fn
-- [early step 32] r2=tbl(10)@-1 r3=tbl(17)@-1
-- [early step 33] r2=tbl(10)@-1 r3=fn
-- [early step 34] r2=tbl(11)@-1 r3=fn
-- [early step 35] r2=tbl(11)@-1 r3=fn
-- [early step 36] r2=tbl(11)@-1 r3=tbl(15)@-1
-- [early step 37] r2=tbl(11)@-1 r3=fn
-- [early step 38] r2=tbl(12)@-1 r3=fn
-- [early step 39] r2=tbl(12)@-1
-- [early step 40] r2=tbl(12)@-1
-- [early step 41] r2=tbl(12)@-1
-- [early step 42] r2=tbl(13)@-1
-- [early step 43] r2=tbl(13)@-1 r3=fn
-- [early step 44] r2=tbl(14)@-1 r3=fn
-- [early step 45] r2=tbl(15)@-1 r3=fn
-- [early step 46] r2=tbl(15)@-1 r3=fn
-- [early step 47] r2=tbl(15)@-1 r3=tbl(15)@-1
-- [early step 48] r2=tbl(15)@-1 r3=fn
-- [early step 49] r2=tbl(16)@-1 r3=fn
-- [early step 50] r2=tbl(17)@-1 r3=fn
-- [early step 51] r2=tbl(17)@-1 r3=fn
-- [early step 52] r2=tbl(17)@-1 r3=tbl(6)@-1
-- [early step 53] r2=tbl(17)@-1
-- [early step 54] r2=tbl(17)@-1
-- [early step 55] r2=tbl(17)@-1 r3=tbl(17)@-1
-- [early step 56] r2=tbl(17)@-1 r3=fn
-- [early step 57] r2=tbl(18)@-1 r3=fn
-- [early step 58] r2=tbl(19)@-1 r3=fn
-- [early step 59] r2=tbl(19)@-1 r3=tbl(17)@-1
-- [early step 60] r2=tbl(20)@-1 r3=tbl(17)@-1
-- [early step 61] r2=tbl(20)@-1 r3=tbl(17)@-1
-- [early step 62] r2=tbl(21)@-1 r3=tbl(17)@-1
-- [early step 63] r2=tbl(22)@-1 r3=tbl(17)@-1
-- [early step 64] r2=tbl(23)@-1 r3=tbl(17)@-1
-- [early step 65] r2=tbl(24)@-1 r3=tbl(17)@-1
-- [early step 66] r2=tbl(25)@-1 r3=tbl(17)@-1
-- [early step 67] r2=tbl(26)@-1 r3=tbl(17)@-1
-- [early step 68] r2=tbl(26)@-1 r3=tbl(17)@-1
-- [early step 69] r2=tbl(27)@-1 r3=tbl(17)@-1
-- [early step 70] r2=tbl(27)@-1 r3=tbl(17)@-1
-- [early step 71] r2=tbl(27)@-1 r3=tbl(17)@-1
-- [early step 72] r2=tbl(27)@-1 r3=tbl(17)@-1
-- [early step 73] r2=tbl(28)@-1 r3=tbl(17)@-1
-- [early step 74] r2=tbl(28)@-1 r3=fn
-- [early step 75] r2=tbl(28)@-1 r3=fn
-- [early step 76] r2=tbl(29)@-1 r3=fn
-- [early step 77] r2=tbl(30)@-1 r3=fn
-- [early step 78] r2=tbl(31)@-1 r3=fn
-- [early step 79] r2=tbl(31)@-1 r3=fn
-- [early step 80] r2=tbl(32)@-1 r3=fn
-- [early step 81] r2=tbl(32)@-1 r3=tbl(0)@-1
-- [early step 82] r2=tbl(32)@-1 r3=fn
-- [early step 83] r2=tbl(33)@-1 r3=fn
-- [early step 84] r2=tbl(33)@-1 r3=fn
-- [early step 85] r2=tbl(33)@-1 r3=fn
-- [early step 86] r2=tbl(34)@-1 r3=fn
-- [early step 87] r2=tbl(34)@-1
-- [early step 88] r2=tbl(34)@-1
-- [early step 89] r2=tbl(35)@-1
-- [early step 90] r2=tbl(36)@-1
-- [early step 91] r2=tbl(37)@-1
-- [early step 92] r2=tbl(37)@-1
-- [early step 93] r2=tbl(38)@-1
-- [early step 94] r2=tbl(39)@-1
-- [early step 95] r2=tbl(40)@-1
-- [early step 96] r2=tbl(41)@-1
-- [early step 97] r2=tbl(42)@-1
-- [early step 98] r2=tbl(43)@-1
-- [early step 99] r2=tbl(44)@-1
-- [early step 100] r2=tbl(44)@-1
-- [early step 101] r2=tbl(44)@-1
-- [early step 102] r2=tbl(44)@-1
-- [early step 103] r2=tbl(45)@-1
-- [early step 104] r2=tbl(45)@-1 r3=tbl(0)@-1
-- [early step 105] r2=tbl(46)@-1 r3=tbl(0)@-1
-- [early step 106] r2=tbl(47)@-1 r3=tbl(0)@-1
-- [early step 107] r2=tbl(48)@-1 r3=tbl(0)@-1
-- [early step 108] r2=tbl(48)@-1 r3=tbl(0)@-1
-- [early step 109] r2=tbl(49)@-1 r3=tbl(0)@-1
-- [early step 110] r2=tbl(50)@-1 r3=tbl(0)@-1
-- [early step 111] r2=tbl(51)@-1 r3=tbl(0)@-1
-- [early step 112] r2=tbl(52)@-1 r3=tbl(0)@-1
-- [early step 113] r2=tbl(52)@-1 r3=tbl(17)@-1
-- [early step 114] r2=tbl(52)@-1 r3=fn
-- [early step 115] r2=tbl(53)@-1 r3=fn
-- [early step 116] r2=tbl(54)@-1 r3=fn
-- [early step 117] r2=tbl(54)@-1 r3=fn
-- [early step 118] r2=tbl(55)@-1 r3=fn
-- [early step 119] r2=tbl(55)@-1 r3=fn
-- [early step 120] r2=tbl(56)@-1 r3=fn
-- [late step 541] pc810 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=62 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r41="unpack"
-- [late step 542] pc1588 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=62 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r41="unpack"
-- [late step 543] pc1637 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=62 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r41="unpack"
-- [late step 544] pc190 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=62 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r41="unpack"
-- [late step 545] pc95 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=62 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r41="unpack"
-- [late step 546] pc96 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=62 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r41="unpack"
-- [late step 547] pc4668 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=62 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r41="unpack"
-- [late step 548] pc1133 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=62 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r41="unpack"
-- [late step 549] pc3568 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=62 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r41="unpack"
-- [late step 550] pc3569 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=62 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r41="unpack"
-- [late step 551] pc2177 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=62 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r41="unpack"
-- [late step 552] pc2178 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=62 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r41="unpack"
-- [late step 553] pc3624 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=62 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r41="unpack"
-- [late step 554] pc3625 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=62 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r37=fn r41="unpack"
-- [late step 555] pc3626 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=5 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r37=fn r41="unpack"
-- [late step 556] pc4879 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=5 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r37=fn r41="unpack"
-- [late step 557] pc809 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=5 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r37=fn r41="unpack"
-- [late step 558] pc1637 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=5 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r37=fn r41="unpack"
-- [late step 559] pc190 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=5 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r37=fn r41="unpack"
-- [late step 560] pc191 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=5 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r37=fn r41="unpack"
-- [late step 561] pc726 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=5 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r37=fn r41="unpack"
-- [late step 562] pc95 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=5 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r37=fn r41="unpack"
-- [late step 563] pc1133 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=5 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r37=fn r41="unpack"
-- [late step 564] pc1134 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=5 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r37=fn r41="unpack"
-- [late step 565] pc3492 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=5 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r37=fn r41="unpack"
-- [late step 566] pc3493 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=5 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r37=fn r38=fn r41="unpack"
-- [late step 567] pc3494 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=32 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r37=fn r38=fn r41="unpack"
-- [late step 568] pc4879 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=32 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r37=fn r38=fn r41="unpack"
-- [late step 569] pc809 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=32 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r37=fn r38=fn r41="unpack"
-- [late step 570] pc810 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=32 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r37=fn r38=fn r41="unpack"
-- [late step 571] pc1588 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=32 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r37=fn r38=fn r41="unpack"
-- [late step 572] pc1637 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=32 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r37=fn r38=fn r41="unpack"
-- [late step 573] pc190 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=32 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r37=fn r38=fn r41="unpack"
-- [late step 574] pc191 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=32 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r37=fn r38=fn r41="unpack"
-- [late step 575] pc726 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=32 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r37=fn r38=fn r41="unpack"
-- [late step 576] pc95 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=32 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r37=fn r38=fn r41="unpack"
-- [late step 577] pc96 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=32 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r37=fn r38=fn r41="unpack"
-- [late step 578] pc4668 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=32 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r37=fn r38=fn r41="unpack"
-- [late step 579] pc4669 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=32 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r37=fn r38=fn r41="unpack"
-- [late step 580] pc4657 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=32 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r37=fn r38=fn r41="unpack"
-- [late step 581] pc4658 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=32 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r37=fn r38=fn r39=fn r41="unpack"
-- [late step 582] pc4659 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=82 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r37=fn r38=fn r39=fn r41="unpack"
-- [late step 583] pc4879 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=82 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r37=fn r38=fn r39=fn r41="unpack"
-- [late step 584] pc4880 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=82 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r37=fn r38=fn r39=fn r41="unpack"
-- [late step 585] pc765 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=82 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r37=fn r38=fn r39=fn r41="unpack"
-- [late step 586] pc766 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=82 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r37=fn r38=fn r39=fn r41="cancel"
-- [late step 527] pc1426 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=27 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn
-- [late step 528] pc4879 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=27 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn
-- [late step 529] pc809 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=27 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn
-- [late step 530] pc810 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=27 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn
-- [late step 531] pc1588 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=27 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn
-- [late step 532] pc1589 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=27 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn
-- [late step 533] pc3696 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=27 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn
-- [late step 534] pc2648 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=27 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn
-- [late step 535] pc2649 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=27 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r41="unpack"
-- [late step 536] pc2650 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=27 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r41="unpack"
-- [late step 537] pc2651 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=62 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r41="unpack"
-- [late step 538] pc3510 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=62 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r41="unpack"
-- [late step 539] pc4879 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=62 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r41="unpack"
-- [late step 540] pc809 r1=tbl(65)@-1 r2=tbl(9)@-1 r4=0 r5=62 r7=fn r9=fn r10=27438919 r12=fn r13=fn r14=fn r15=fn r16=fn r17=fn r18=tbl(26)@-1 r19=tbl(17)@-1 r20=tbl(44)@-1 r21=fn r22=fn r23=fn r24=fn r25=fn r26=fn r30=fn r31=fn r32=fn r33=tbl(17)@-1 r34=fn r35=fn r36=fn r41="unpack"
