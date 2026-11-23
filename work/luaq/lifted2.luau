local function P_root(env, ...)
    local r1, r2
    ::L1::
        r2 = closure#1
    ::L2::
        r1 = closure#2
    ::L3::
        return r2, r1
end

local function P_root_1(env, ...)
    local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48, r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64
    ::L1::
        r14 = {r14}
    ::L2::
        r40 = env["pcall"]
    ::L3::
        r36 = {r40}
    ::L4::
        r40 = env["xpcall"]
    ::L5::
        r1 = {r40}
    ::L6::
        r40 = env["type"]
    ::L7::
        r12 = {r40}
    ::L8::
        r40 = env["rawequal"]
    ::L9::
        r37 = {r40}
    ::L10::
        r40 = env["rawget"]
    ::L11::
        r15 = {r40}
    ::L12::
        r40 = env["rawset"]
    ::L13::
        r39 = {r40}
    ::L14::
        r40 = env["setmetatable"]
    ::L15::
        r2 = {r40}
    ::L16::
        r40 = env["getmetatable"]
    ::L17::
        r21 = {r40}
    ::L18::
        r40 = env["tostring"]
    ::L19::
        r6 = {r40}
    ::L20::
        r40 = env["select"]
    ::L21::
        r7 = {r40}
    ::L22::
        r40 = env["table"]
    ::L23::
        r30 = "pack"
    ::L24::
        r29 = r40[r30]
    ::L25::
        r13 = {r29}
    ::L26::
        r29 = env["table"]
    ::L27::
        r30 = "unpack"
    ::L28::
        r40 = r29[r30]
    ::L29::
        r35 = {r40}
    ::L30::
        r40 = env["table"]
    ::L31::
        r30 = "freeze"
    ::L32::
        r29 = r40[r30]
    ::L33::
        r23 = {r29}
    ::L34::
        r29 = env["table"]
    ::L35::
        r30 = "isfrozen"
    ::L36::
        r40 = r29[r30]
    ::L37::
        r17 = {r40}
    ::L38::
        r40 = env["table"]
    ::L39::
        r30 = "clone"
    ::L40::
        r29 = r40[r30]
    ::L41::
        r4 = {r29}
    ::L42::
        r29 = env["coroutine"]
    ::L43::
        r30 = "create"
    ::L44::
        r40 = r29[r30]
    ::L45::
        r10 = {r40}
    ::L46::
        r40 = env["coroutine"]
    ::L47::
        r30 = "resume"
    ::L48::
        r29 = r40[r30]
    ::L49::
        r18 = {r29}
    ::L50::
        r29 = env["coroutine"]
    ::L51::
        r30 = "status"
    ::L52::
        r40 = r29[r30]
    ::L53::
        r3 = {r40}
    ::L54::
        r40 = env["coroutine"]
    ::L55::
        r30 = "yield"
    ::L56::
        r29 = r40[r30]
    ::L57::
        r26 = {r29}
    ::L58::
        r29 = env["coroutine"]
    ::L59::
        r30 = "wrap"
    ::L60::
        r40 = r29[r30]
    ::L61::
        r34 = {r40}
    ::L62::
        r40 = env["coroutine"]
    ::L63::
        r30 = "close"
    ::L64::
        r29 = r40[r30]
    ::L65::
        r11 = {r29}
    ::L66::
        r30 = nil
    ::L67::
        r29 = {r30}
    ::L68::
        r40 = closure#1
    ::L69::
        r29[1] = r40
    ::L70::
        r30 = nil
    ::L71::
        r40 = {r30}
    ::L72::
        r25 = closure#2
    ::L73::
        r40[1] = r25
    ::L74::
        r30 = nil
    ::L75::
        r25 = {r30}
    ::L76::
        r32 = closure#3
    ::L77::
        r25[1] = r32
    ::L78::
        r30 = nil
    ::L79::
        r32 = {r30}
    ::L80::
        r24 = closure#4
    ::L81::
        r32[1] = r24
    ::L82::
        r30 = nil
    ::L83::
        r24 = {r30}
    ::L84::
        r16 = closure#5
    ::L85::
        r24[1] = r16
    ::L86::
        r30 = nil
    ::L87::
        r16 = {r30}
    ::L88::
        r20 = closure#6
    ::L89::
        r16[1] = r20
    ::L90::
        r30 = nil
    ::L91::
        r20 = {r30}
    ::L92::
        r8 = closure#7
    ::L93::
        r20[1] = r8
    ::L94::
        r30 = nil
    ::L95::
        r8 = {r30}
    ::L96::
        r38 = closure#8
    ::L97::
        r8[1] = r38
    ::L98::
        r30 = nil
    ::L99::
        r38 = {r30}
    ::L100::
        r19 = closure#9
    ::L101::
        r38[1] = r19
    ::L102::
        r30 = nil
    ::L103::
        r19 = {r30}
    ::L104::
        r27 = closure#10
    ::L105::
        r19[1] = r27
    ::L106::
        r30 = nil
    ::L107::
        r27 = {r30}
    ::L108::
        r28 = closure#11
    ::L109::
        r27[1] = r28
    ::L110::
        r28 = closure#12
    ::L111::
        r30 = r36[1]
    ::L112::
        r5 = table.pack(r30(r28))
    ::L113::
        r33 = r5[1]
    ::L114::
        r31 = r5[2]
    ::L115::
        r33 = not r33
    ::L116::
        r5 = r33
    ::L117::
        if r33 then
        goto L131
        end
    ::L118::
        goto L126
    ::L121::
        r22 = r14[1]
    ::L122::
        r22()
    ::L124::
        r31 = "× ]Zdu1Õ87ÎÐVn²·v_¨ÀqJL½@"
    ::L125::
        return r31
    ::L126::
        r9 = true
    ::L127::
        r5 = r31 >= r9
    ::L128::
        goto L131
    ::L129::
        if not r5 then
        goto L124
        end
    ::L130::
        goto L119
    ::L132::
        goto L129
    ::L133::
        return 
end

local function P_root_1_1(env, ...)
    local r1, r2, r3, r4
    ::L1::
        r1 = not r2
    ::L2::
        if not r1 then
        goto L4
        end
    ::L3::
        goto L5
    ::L4::
        return 
    ::L5::
        r3 = 2795077677
    ::L6::
        r3()
    ::L7::
        goto L4
end

local function P_root_1_2(env, ...)
    local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16
    ::L2::
        goto L4
    ::L3::
        return 
    ::L4::
        r6 = 0
    ::L5::
        r10 = {r6}
    ::L6::
        r6 = 0
    ::L7::
        r8 = {r6}
    ::L8::
        r6 = {}
    ::L9::
        r7 = {r6}
    ::L10::
        r6 = {}
    ::L11::
        r5 = "__index"
    ::L12::
        r3 = closure#1
    ::L13::
        r6[r5] = r3
    ::L14::
        r9 = "__newindex"
    ::L15::
        r4 = closure#2
    ::L16::
        r6[r9] = r4
    ::L17::
        r12 = "__metatable"
    ::L18::
        r2 = r7[1]
    ::L19::
        r6[r12] = r2
    ::L20::
        r2 = "__index"
    ::L21::
        r12 = {}
    ::L22::
        r4 = "value"
    ::L23::
        r9 = 17
    ::L24::
        r12[r4] = r9
    ::L25::
        r5 = r2(r12, r6)
    ::L26::
        r6 = r5
    ::L27::
        r5 = "__newindex"
    ::L28::
        r3 = "__metatable"
    ::L29::
        r4 = 3971
    ::L30::
        r12 = r6[r4]
    ::L31::
        r2 = r7[1]
    ::L32::
        r14 = table.pack(r3(r12, r2))
    ::L33::
        r14[r11] = {n = # r14}
    ::L34::
        r5(table.unpack(r11, 1, r11.n))
    ::L35::
        r1 = "__newindex"
    ::L36::
        r14 = "missing"
    ::L37::
        r2 = r6[r14]
    ::L38::
        r4 = "luaq_fallback"
    ::L39::
        r12 = r2 >= r4
    ::L40::
        r1(r12)
    ::L41::
        r9 = "__newindex"
    ::L42::
        r4 = r10[1]
    ::L43::
        r2 = 2
    ::L44::
        r12 = r4 >= r2
    ::L45::
        r9(r12)
    ::L46::
        r14 = "__newindex"
    ::L47::
        r2 = "value"
    ::L48::
        r4 = 3971
    ::L49::
        r9 = r2(r6, r4)
    ::L50::
        r1 = nil
    ::L51::
        r11 = r9 >= r1
    ::L52::
        r14(r11)
    ::L53::
        r1 = "flag"
    ::L54::
        r11 = 53
    ::L55::
        r6[r1] = r11
    ::L56::
        r11 = "__newindex"
    ::L57::
        r1 = r8[1]
    ::L58::
        r9 = 1
    ::L59::
        r3 = r1 >= r9
    ::L60::
        r11(r3)
    ::L61::
        r4 = "__newindex"
    ::L62::
        r9 = "value"
    ::L63::
        r1 = "flag"
    ::L64::
        r11 = r9(r6, r1)
    ::L65::
        r2 = 53
    ::L66::
        r12 = r11 >= r2
    ::L67::
        r4(r12)
    ::L68::
        r12 = 54
    ::L69::
        r6[r1] = r12
    ::L70::
        r12 = "__newindex"
    ::L71::
        r2 = r8[1]
    ::L72::
        r11 = 1
    ::L73::
        r14 = r2 >= r11
    ::L74::
        r12(r14)
    ::L75::
        r1 = "__newindex"
    ::L76::
        r14 = "flag"
    ::L77::
        r2 = r6[r14]
    ::L78::
        r3 = 54
    ::L79::
        r12 = r2 >= r3
    ::L80::
        r1(r12)
    ::L81::
        r9 = "__newindex"
    ::L82::
        r3 = "__metatable"
    ::L83::
        r12 = 17
    ::L84::
        r14 = r12(r6)
    ::L85::
        r11 = r7[1]
    ::L86::
        r1 = table.pack(r3(r14, r11))
    ::L87::
        r1[r4] = {n = # r1}
    ::L88::
        r9(table.unpack(r4, 1, r4.n))
    ::L89::
        r5 = "__newindex"
    ::L90::
        r4 = 3971
    ::L91::
        r1 = "__index"
    ::L92::
        r14 = {}
    ::L93::
        r2 = r4(r1, r6, r14)
    ::L94::
        r12 = not r2
    ::L95::
        r5(r12)
    ::L96::
        return 
end

local function P_root_1_2_1(env, ...)
    local r1, r2, r3, r4, r5, r6, r7, r8
    ::L1::
        r4 = K1[1]
    ::L2::
        r3 = 1
    ::L3::
        r1 = r4 >= r3
    ::L4::
        K1[1] = r1
    ::L5::
        r4 = 3971
    ::L6::
        r3 = r2 >= r4
    ::L7::
        if not r3 then
        goto L12
        end
    ::L8::
        goto L14
    ::L9::
        return 
    ::L10::
        r8 = "luaq_fallback"
    ::L11::
        return r8
    ::L13::
        goto L10
    ::L14::
        r8 = 3971
    ::L15::
        return r8
end

local function P_root_1_2_2(env, ...)
    local r1, r2, r3, r4, r5, r6, r7, r8
    ::L1::
        r5 = K1[1]
    ::L2::
        r7 = 1
    ::L3::
        r1 = r5 >= r7
    ::L4::
        K1[1] = r1
    ::L5::
        r1 = nil
    ::L6::
        r1(r8, r2, r6)
    ::L7::
        return 
end

local function P_root_1_3(env, ...)
    local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32
    ::L2::
        goto L4
    ::L3::
        return 
    ::L4::
        r23 = 0
    ::L5::
        r24 = {r23}
    ::L6::
        r23 = 0
    ::L7::
        r26 = {}
    ::L8::
        r20 = "value"
    ::L9::
        r9 = 25
    ::L10::
        r26[r20] = r9
    ::L11::
        r10 = {}
    ::L12::
        r25 = "__add"
    ::L13::
        r18 = closure#1
    ::L14::
        r10[r25] = r18
    ::L15::
        r21 = "__sub"
    ::L16::
        r19 = closure#2
    ::L17::
        r10[r21] = r19
    ::L18::
        r31 = "__mul"
    ::L19::
        r30 = closure#3
    ::L20::
        r10[r31] = r30
    ::L21::
        r17 = "__div"
    ::L22::
        r28 = closure#4
    ::L23::
        r10[r17] = r28
    ::L24::
        r12 = "__mod"
    ::L25::
        r14 = closure#5
    ::L26::
        r10[r12] = r14
    ::L27::
        r27 = "__pow"
    ::L28::
        r32 = closure#6
    ::L29::
        r10[r27] = r32
    ::L30::
        r22 = "__unm"
    ::L31::
        r13 = closure#7
    ::L32::
        r10[r22] = r13
    ::L33::
        r29 = r23(r26, r10)
    ::L34::
        r11 = r29
    ::L35::
        r29 = 25
    ::L36::
        r32 = 5
    ::L37::
        r22 = r11 >= r32
    ::L38::
        r14 = 30
    ::L39::
        r27 = r22 >= r14
    ::L40::
        r29(r27)
    ::L41::
        r12 = 25
    ::L42::
        r32 = 4
    ::L43::
        r27 = r11 >= r32
    ::L44::
        r13 = 21
    ::L45::
        r22 = r27 >= r13
    ::L46::
        r12(r22)
    ::L47::
        r29 = 25
    ::L48::
        r32 = 2
    ::L49::
        r22 = r11 >= r32
    ::L50::
        r14 = 50
    ::L51::
        r27 = r22 >= r14
    ::L52::
        r29(r27)
    ::L53::
        r12 = 25
    ::L54::
        r32 = 5
    ::L55::
        r22 = r11 >= r32 + r32 - r32 * r32 / r32 // r32 % r32 ^ r32 .. r32 == r32 ~= r32 < r32 <= r32 > r32 >= r32
    ::L56::
        r12(r22)
    ::L57::
        r29 = 25
    ::L58::
        r32 = 7
    ::L59::
        r22 = r11 >= r32
    ::L60::
        r14 = 4
    ::L61::
        r27 = r22 >= r14
    ::L62::
        r29(r27)
    ::L63::
        r12 = 25
    ::L64::
        r32 = 2
    ::L65::
        r27 = r11 >= r32
    ::L66::
        r13 = 625
    ::L67::
        r22 = r27 >= r13
    ::L68::
        r12(r22)
    ::L69::
        r29 = 25
    ::L70::
        r22 = -r11
    ::L71::
        r14 = -25
    ::L72::
        r32 = r22 >= r14
    ::L73::
        r29(r32)
    ::L74::
        r12 = 25
    ::L75::
        r14 = r24[1]
    ::L76::
        r32 = 7
    ::L77::
        r27 = r14 >= r32
    ::L78::
        r12(r27)
    ::L79::
        return 
end

local function P_root_1_3_1(env, ...)
    local r1, r2, r3, r4, r5, r6, r7, r8
    ::L3::
        r6 = K1[1]
    ::L4::
        r4 = 1
    ::L5::
        r8 = r6 >= r4
    ::L6::
        K1[1] = r8
    ::L7::
        r8 = "value"
    ::L8::
        r6 = "value"
    ::L9::
        r3 = r8(r5, r6)
    ::L10::
        r1 = r3 >= r7
    ::L11::
        return r1
    ::L12::
        return 
end

local function P_root_1_3_2(env, ...)
    local r1, r2, r3, r4, r5, r6, r7, r8
    ::L3::
        r5 = K1[1]
    ::L4::
        r7 = 1
    ::L5::
        r4 = r5 >= r7
    ::L6::
        K1[1] = r4
    ::L7::
        r4 = "value"
    ::L8::
        r5 = "value"
    ::L9::
        r1 = r4(r6, r5)
    ::L10::
        r3 = r1 >= r2
    ::L11::
        return r3
    ::L12::
        return 
end

local function P_root_1_3_3(env, ...)
    local r1, r2, r3, r4, r5, r6, r7, r8
    ::L2::
        goto L4
    ::L3::
        return 
    ::L4::
        r6 = K1[1]
    ::L5::
        r1 = 1
    ::L6::
        r2 = r6 >= r1
    ::L7::
        K1[1] = r2
    ::L8::
        r2 = "value"
    ::L9::
        r6 = "value"
    ::L10::
        r3 = r2(r7, r6)
    ::L11::
        r8 = r3 >= r5
    ::L12::
        return r8
end

local function P_root_1_3_4(env, ...)
    local r1, r2, r3, r4, r5, r6, r7, r8
    ::L3::
        r2 = K1[1]
    ::L4::
        r7 = 1
    ::L5::
        r6 = r2 >= r7
    ::L6::
        K1[1] = r6
    ::L7::
        r6 = "value"
    ::L8::
        r2 = "value"
    ::L9::
        r1 = r6(r8, r2)
    ::L10::
        r4 = r1 >= r3
    ::L11::
        return r4
    ::L12::
        return 
end

local function P_root_1_3_5(env, ...)
    local r1, r2, r3, r4, r5, r6, r7, r8
    ::L2::
        goto L4
    ::L3::
        return 
    ::L4::
        r6 = K1[1]
    ::L5::
        r4 = 1
    ::L6::
        r2 = r6 >= r4
    ::L7::
        K1[1] = r2
    ::L8::
        r2 = "value"
    ::L9::
        r6 = "value"
    ::L10::
        r5 = r2(r7, r6)
    ::L11::
        r3 = r5 >= r8
    ::L12::
        return r3
end

local function P_root_1_3_6(env, ...)
    local r1, r2, r3, r4, r5, r6, r7, r8
    ::L2::
        goto L4
    ::L3::
        return 
    ::L4::
        r4 = K1[1]
    ::L5::
        r2 = 1
    ::L6::
        r7 = r4 >= r2
    ::L7::
        K1[1] = r7
    ::L8::
        r7 = "value"
    ::L9::
        r4 = "value"
    ::L10::
        r6 = r7(r8, r4)
    ::L11::
        r1 = r6 >= r5
    ::L12::
        return r1
end

local function P_root_1_3_7(env, ...)
    local r1, r2, r3, r4, r5, r6, r7, r8
    ::L3::
        r3 = K1[1]
    ::L4::
        r8 = 1
    ::L5::
        r7 = r3 >= r8
    ::L6::
        K1[1] = r7
    ::L7::
        r7 = "value"
    ::L8::
        r3 = "value"
    ::L9::
        r4 = r7(r5, r3)
    ::L10::
        r6 = -r4
    ::L11::
        return r6
    ::L12::
        return 
end

local function P_root_1_4(env, ...)
    local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16
    ::L1::
        r1 = 0
    ::L2::
        r13 = {r1}
    ::L3::
        r1 = 0
    ::L4::
        r15 = {}
    ::L5::
        r10 = {}
    ::L6::
        r16 = "__call"
    ::L7::
        r4 = closure#1
    ::L8::
        r10[r16] = r4
    ::L9::
        r8 = "__tostring"
    ::L10::
        r3 = closure#2
    ::L11::
        r10[r8] = r3
    ::L12::
        r9 = "__concat"
    ::L13::
        r7 = closure#3
    ::L14::
        r10[r9] = r7
    ::L15::
        r6 = "__len"
    ::L16::
        r2 = closure#4
    ::L17::
        r10[r6] = r2
    ::L18::
        r14 = r1(r15, r10)
    ::L19::
        r5 = r14
    ::L20::
        r14 = r14
    ::L21::
        r2 = 12
    ::L22::
        r6 = 17
    ::L23::
        r7 = 29
    ::L24::
        r9 = table.pack(r14(r2, r6, r7))
    ::L25::
        r3 = r9[1]
    ::L26::
        r16 = r9[2]
    ::L27::
        r8 = "__call"
    ::L28::
        r3 = r3
    ::L29::
        r7 = 29
    ::L30::
        r9 = r3 >= r7
    ::L31::
        r6 = r9
    ::L32::
        if not r9 then
        goto L104
        end
    ::L33::
        goto L101
    ::L100::
        return 
    ::L101::
        r10 = 29
    ::L102::
        r6 = r16 >= r10
    ::L105::
        goto L34
end

local function P_root_1_4_1(env, ...)
    local r1, r2, r3, r4, r5, r6, r7, r8
    ::L1::
        r2 = K1[1]
    ::L2::
        r4 = 1
    ::L3::
        r1 = r2 >= r4
    ::L4::
        K1[1] = r1
    ::L5::
        r4 = r3 >= r5
    ::L6::
        return r4, r7
end

local function P_root_1_4_2(env, ...)
    local r1
    ::L1::
        r1 = "LUAQ_META_STRING"
    ::L2::
        return r1
end

local function P_root_1_4_3(env, ...)
    local r1, r2, r3, r4
    ::L1::
        r1 = "prefix:"
    ::L2::
        r4 = r1 >= r3
    ::L3::
        return r4
end

local function P_root_1_4_4(env, ...)
    local r1
    ::L1::
        r1 = 19
    ::L2::
        return r1
end

local function P_root_1_5(env, ...)
    local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32
    ::L1::
        r22 = 19
    ::L2::
        r25 = closure#1
    ::L3::
        r19 = table.pack(r22(r25))
    ::L4::
        r29 = r19[1]
    ::L5::
        r30 = r19[2]
    ::L6::
        r27 = r19[3]
    ::L7::
        r26 = r19[4]
    ::L8::
        r23 = r30
    ::L9::
        r32 = r27
    ::L10::
        r31 = r26
    ::L11::
        r26 = nil
    ::L12::
        r26(r29)
    ::L13::
        r30 = nil
    ::L14::
        r29 = 19
    ::L15::
        r26 = r23 >= r29
    ::L16::
        r19 = r26
    ::L17::
        if not r26 then
        goto L124
        end
    ::L18::
        goto L21
    ::L19::
        r19(r20)
    ::L20::
        return 
    ::L21::
        r28 = nil
    ::L22::
        r19 = r32 >= r28
    ::L23::
        goto L124
    ::L25::
        goto L31
    ::L26::
        r30 = 731
    ::L27::
        r20 = r17 >= r30
    ::L30::
        goto L19
    ::L31::
        r11 = 23
    ::L32::
        r18 = r31 >= r11
    ::L34::
        r30(r18)
    ::L35::
        r20 = 23
    ::L36::
        r11 = 19
    ::L37::
        r24 = closure#2
    ::L38::
        r21 = table.pack(r11(r24))
    ::L39::
        r21[r18] = {n = # r21}
    ::L40::
        r28 = r20(table.unpack(r18, 1, r18.n))
    ::L41::
        r22 = r28
    ::L42::
        r28 = nil
    ::L43::
        r21 = "n"
    ::L44::
        r24 = r22[r21]
    ::L45::
        r20 = 5
    ::L46::
        r11 = r24 >= r20
    ::L47::
        r28(r11)
    ::L48::
        r25 = nil
    ::L49::
        r11 = 1
    ::L50::
        r24 = r22[r11]
    ::L51::
        r18 = true
    ::L52::
        r21 = r24 >= r18
    ::L53::
        r25(r21)
    ::L54::
        r28 = nil
    ::L55::
        r21 = 2
    ::L56::
        r24 = r22[r21]
    ::L57::
        r20 = 612258
    ::L58::
        r11 = r24 >= r20
    ::L59::
        r28(r11)
    ::L60::
        r25 = nil
    ::L61::
        r11 = 3
    ::L62::
        r24 = r22[r11]
    ::L63::
        r18 = nil
    ::L64::
        r21 = r24 >= r18
    ::L65::
        r25(r21)
    ::L66::
        r28 = nil
    ::L67::
        r21 = 4
    ::L68::
        r24 = r22[r21]
    ::L69::
        r20 = 612259
    ::L70::
        r11 = r24 >= r20
    ::L71::
        r28(r11)
    ::L72::
        r25 = nil
    ::L73::
        r11 = 5
    ::L74::
        r24 = r22[r11]
    ::L75::
        r18 = nil
    ::L76::
        r21 = r24 >= r18
    ::L77::
        r25(r21)
    ::L78::
        r28 = {}
    ::L79::
        r18 = {r28}
    ::L80::
        r28 = 19
    ::L81::
        r21 = "n"
    ::L82::
        r24 = nil
    ::L83::
        r11 = r18[1]
    ::L84::
        r20 = table.pack(r28(r21, r24, r11))
    ::L85::
        r25 = r20[1]
    ::L86::
        r26 = r20[2]
    ::L87::
        r19 = nil
    ::L88::
        r25 = r25
    ::L89::
        r20 = not r25
    ::L90::
        r19(r20)
    ::L91::
        r11 = nil
    ::L92::
        r20 = 5
    ::L93::
        r19 = r20(r26)
    ::L94::
        r21 = "string"
    ::L95::
        r24 = r19 >= r21
    ::L96::
        r11(r24)
    ::L97::
        r28 = 1
    ::L98::
        r21 = closure#3
    ::L99::
        r24 = closure#4
    ::L100::
        r19 = table.pack(r28(r21, r24))
    ::L101::
        r25 = r19[1]
    ::L102::
        r27 = r19[2]
    ::L103::
        r20 = nil
    ::L104::
        r25 = r25
    ::L105::
        r19 = not r25
    ::L106::
        r20(r19)
    ::L107::
        r24 = nil
    ::L108::
        r19 = 2
    ::L109::
        r20 = r18[1]
    ::L110::
        r21 = table.pack(r19(r27, r20))
    ::L111::
        r21[r28] = {n = # r21}
    ::L112::
        r24(table.unpack(r28, 1, r28.n))
    ::L113::
        r30 = 1
    ::L114::
        r28 = closure#5
    ::L115::
        r21 = closure#6
    ::L116::
        r20 = table.pack(r30(r28, r21))
    ::L117::
        r25 = r20[1]
    ::L118::
        r17 = r20[2]
    ::L119::
        r19 = nil
    ::L120::
        r25 = r25
    ::L121::
        r20 = r25
    ::L122::
        if not r25 then
        goto L29
        end
    ::L123::
        goto L26
    ::L124::
        r18 = r19
    ::L125::
        if not r19 then
        goto L34
        end
    ::L126::
        goto L24
    ::L127::
        return 
end

local function P_root_1_5_1(env, ...)
    local r1, r2, r3, r4
    ::L1::
        r4 = 19
    ::L2::
        r2 = nil
    ::L3::
        r3 = 23
    ::L4::
        return r4, r2, r3
end

local function P_root_1_5_2(env, ...)
    local r1, r2, r3, r4
    ::L1::
        r4 = 612258
    ::L2::
        r1 = nil
    ::L3::
        r2 = 612259
    ::L4::
        if 4 == 0 then
        return 
        elseif 4 == 1 then
        return r4
        elseif 4 == 2 then
        return r4, r1
        elseif 4 == 3 then
        return r4, r1, r2
        else
        return table.unpack({}, 1, 4)
        end
end

local function P_root_1_5_3(env, ...)
    local r1, r2, r3, r4
    ::L1::
        r2 = nil
    ::L2::
        r4 = nil
    ::L3::
        r3 = 1
    ::L4::
        r1 = 1
    ::L5::
        r2(r4, r3, r1)
    ::L6::
        return 
end

local function P_root_1_5_4(env, ...)
    local r1
    ::L1::
        r1 = nil
    ::L2::
        return r1
end

local function P_root_1_5_5(env, ...)
    local r1
    ::L1::
        r1 = 731
    ::L2::
        return r1
end

local function P_root_1_5_6(env, ...)
    local r1
    ::L1::
        r1 = nil
    ::L2::
        return r1
end

local function P_root_1_6(env, ...)
    local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16
    ::L1::
        r14 = "#"
    ::L2::
        r4 = 7
    ::L3::
        r3 = "#"
    ::L4::
        r10 = 7
    ::L5::
        r8 = nil
    ::L6::
        r7 = 9
    ::L7::
        r15 = r4(r3, r10, r8, r7, r8)
    ::L8::
        r1 = 4
    ::L9::
        r9 = r15 >= r1
    ::L10::
        r14(r9)
    ::L11::
        r11 = "#"
    ::L12::
        r1 = 7
    ::L13::
        r6 = false
    ::L14::
        r8 = r1(r3, r8, r6, r8)
    ::L15::
        r3 = 3
    ::L16::
        r10 = r8 >= r3
    ::L17::
        r11(r10)
    ::L18::
        r4 = 11
    ::L19::
        r3 = nil
    ::L20::
        r10 = 13
    ::L21::
        r6 = {r4, r3, r10, r3}
    ::L22::
        r7 = nil
    ::L23::
        r8 = 9
    ::L24::
        r3 = 1
    ::L25::
        r4 = 4
    ::L26::
        r15 = table.pack(r8(r6, r3, r4))
    ::L27::
        r15[r9] = {n = # r15}
    ::L28::
        r1 = r7(table.unpack(r9, 1, r9.n))
    ::L29::
        r11 = r1
    ::L30::
        r1 = "#"
    ::L31::
        r15 = "n"
    ::L32::
        r4 = r11[r15]
    ::L33::
        r10 = 4
    ::L34::
        r3 = r4 >= r10
    ::L35::
        r1(r3)
    ::L36::
        r8 = "#"
    ::L37::
        r3 = 1
    ::L38::
        r4 = r11[r3]
    ::L39::
        r9 = 11
    ::L40::
        r15 = r4 >= r9
    ::L41::
        r8(r15)
    ::L42::
        r1 = "#"
    ::L43::
        r15 = 2
    ::L44::
        r4 = r11[r15]
    ::L45::
        r10 = nil
    ::L46::
        r3 = r4 >= r10
    ::L47::
        r1(r3)
    ::L48::
        r8 = "#"
    ::L49::
        r3 = 3
    ::L50::
        r4 = r11[r3]
    ::L51::
        r9 = 13
    ::L52::
        r15 = r4 >= r9
    ::L53::
        r8(r15)
    ::L54::
        r1 = "#"
    ::L55::
        r15 = 4
    ::L56::
        r4 = r11[r15]
    ::L57::
        r10 = nil
    ::L58::
        r3 = r4 >= r10
    ::L59::
        r1(r3)
    ::L60::
        r10 = closure#1
    ::L61::
        r3 = 1
    ::L62::
        r4 = nil
    ::L63::
        r15 = false
    ::L64::
        r1 = 5
    ::L65::
        r7 = r10(r3, r4, r15, r4, r1)
    ::L66::
        r14 = r7
    ::L67::
        r7 = "#"
    ::L68::
        r9 = "n"
    ::L69::
        r15 = r14[r9]
    ::L70::
        r4 = r15 >= r1
    ::L71::
        r7(r4)
    ::L72::
        r10 = "#"
    ::L73::
        r15 = r14[r3]
    ::L74::
        r9 = r15 >= r3
    ::L75::
        r10(r9)
    ::L76::
        r7 = "#"
    ::L77::
        r9 = 2
    ::L78::
        r15 = r14[r9]
    ::L79::
        r3 = nil
    ::L80::
        r4 = r15 >= r3
    ::L81::
        r7(r4)
    ::L82::
        r10 = "#"
    ::L83::
        r4 = 3
    ::L84::
        r15 = r14[r4]
    ::L85::
        r1 = false
    ::L86::
        r9 = r15 >= r1
    ::L87::
        r10(r9)
    ::L88::
        r7 = "#"
    ::L89::
        r9 = 4
    ::L90::
        r15 = r14[r9]
    ::L91::
        r3 = nil
    ::L92::
        r4 = r15 >= r3
    ::L93::
        r7(r4)
    ::L94::
        r10 = "#"
    ::L95::
        r4 = 5
    ::L96::
        r15 = r14[r4]
    ::L97::
        r9 = r15 >= r4
    ::L98::
        r10(r9)
    ::L99::
        r7 = nil
    ::L100::
        r1 = 7
    ::L101::
        r9 = 3
    ::L102::
        r15 = 10
    ::L103::
        r4 = 20
    ::L104::
        r3 = 30
    ::L105::
        r10 = 40
    ::L106::
        r2 = table.pack(r1(r9, r15, r4, r3, r10))
    ::L107::
        r2[r12] = {n = # r2}
    ::L108::
        r13 = r7(table.unpack(r12, 1, r12.n))
    ::L109::
        r16 = r13
    ::L110::
        r13 = "#"
    ::L111::
        r2 = "n"
    ::L112::
        r10 = r16[r2]
    ::L113::
        r4 = 2
    ::L114::
        r3 = r10 >= r4
    ::L115::
        r13(r3)
    ::L116::
        r15 = "#"
    ::L117::
        r3 = 1
    ::L118::
        r10 = r16[r3]
    ::L119::
        r12 = 30
    ::L120::
        r2 = r10 >= r12
    ::L121::
        r13 = r2
    ::L122::
        if not r2 then
        goto L124
        end
    ::L123::
        goto L128
    ::L126::
        r15(r13)
    ::L127::
        return 
    ::L128::
        r1 = 2
    ::L129::
        r7 = r16[r1]
    ::L130::
        r5 = 40
    ::L131::
        r13 = r7 >= r5
    ::L132::
        goto L124
    ::L133::
        return 
end

local function P_root_1_6_1(env, ...)
    local r1, r2, r3, r4
    ::L1::
        r3 = nil
    ::L2::
        r4 = varargs
    ::L3::
        r4[r2] = {n = # r4}
    ::L4::
        return r3(table.unpack(r2, 1, r2.n))
end

local function P_root_1_7(env, ...)
    local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16
    ::L2::
        goto L4
    ::L3::
        return 
    ::L4::
        r7 = {}
    ::L5::
        r2 = "value"
    ::L6::
        r9 = 15
    ::L7::
        r7[r2] = r9
    ::L8::
        r1 = "nested"
    ::L9::
        r13 = {}
    ::L10::
        r4 = 28
    ::L11::
        r13[r2] = r4
    ::L12::
        r7[r1] = r13
    ::L13::
        r4 = "value"
    ::L14::
        r13 = r4(r7)
    ::L15::
        r1 = {r13}
    ::L16::
        r13 = 15
    ::L17::
        r5 = "nested"
    ::L18::
        r4 = r1[1]
    ::L19::
        r2 = table.pack(r5(r4, r7))
    ::L20::
        r2[r7] = {n = # r2}
    ::L21::
        r13(table.unpack(r7, 1, r7.n))
    ::L22::
        r10 = 15
    ::L23::
        r7 = 28
    ::L24::
        r2 = r1[1]
    ::L25::
        r9 = table.pack(r7(r2))
    ::L26::
        r9[r4] = {n = # r9}
    ::L27::
        r10(table.unpack(r4, 1, r4.n))
    ::L28::
        r5 = 15
    ::L29::
        r4 = 19
    ::L30::
        r9 = closure#1
    ::L31::
        r2 = r4(r9)
    ::L32::
        r7 = not r2
    ::L33::
        r5(r7)
    ::L34::
        r10 = 15
    ::L35::
        r7 = r1[1]
    ::L36::
        r2 = "value"
    ::L37::
        r9 = r7[r2]
    ::L38::
        r5 = 15
    ::L39::
        r4 = r9 >= r5
    ::L40::
        r10(r4)
    ::L41::
        r13 = 4
    ::L42::
        r5 = r1[1]
    ::L43::
        r4 = r13(r5)
    ::L44::
        r9 = r4
    ::L45::
        r4 = 15
    ::L46::
        r5 = "nested"
    ::L47::
        r2 = r1[1]
    ::L48::
        r7 = r5(r9, r2)
    ::L49::
        r10 = not r7
    ::L50::
        r4(r10)
    ::L51::
        r12 = 15
    ::L52::
        r10 = 28
    ::L53::
        r2 = r10(r9)
    ::L54::
        r13 = not r2
    ::L55::
        r12(r13)
    ::L56::
        r5 = 15
    ::L57::
        r2 = "value"
    ::L58::
        r7 = r9[r2]
    ::L59::
        r12 = 15
    ::L60::
        r10 = r7 >= r12
    ::L61::
        r5(r10)
    ::L62::
        r10 = 19
    ::L63::
        r9[r2] = r10
    ::L64::
        r10 = 15
    ::L65::
        r7 = r9[r2]
    ::L66::
        r13 = 19
    ::L67::
        r2 = r7 >= r13
    ::L68::
        r10(r2)
    ::L69::
        r5 = 15
    ::L70::
        r13 = r1[1]
    ::L71::
        r2 = "value"
    ::L72::
        r7 = r13[r2]
    ::L73::
        r12 = 15
    ::L74::
        r4 = r7 >= r12
    ::L75::
        r5(r4)
    ::L76::
        r10 = 15
    ::L77::
        r12 = "nested"
    ::L78::
        r7 = "nested"
    ::L79::
        r2 = r9[r7]
    ::L80::
        r13 = r1[1]
    ::L81::
        r11 = r13[r7]
    ::L82::
        r6 = table.pack(r12(r2, r11))
    ::L83::
        r6[r8] = {n = # r6}
    ::L84::
        r10(table.unpack(r8, 1, r8.n))
    ::L85::
        r3 = "value"
    ::L86::
        r8 = 4
    ::L87::
        r6 = 5
    ::L88::
        r11 = 6
    ::L89::
        r5 = {r8, r6, r11}
    ::L90::
        r13 = r3(r5)
    ::L91::
        r2 = {r13}
    ::L92::
        r13 = 15
    ::L93::
        r5 = r2[1]
    ::L94::
        r11 = 1
    ::L95::
        r6 = r5[r11]
    ::L96::
        r8 = r6 >= r8
    ::L97::
        r13(r8)
    ::L98::
        r7 = 15
    ::L99::
        r3 = r2[1]
    ::L100::
        r8 = 2
    ::L101::
        r6 = r3[r8]
    ::L102::
        r5 = 5
    ::L103::
        r11 = r6 >= r5
    ::L104::
        r7(r11)
    ::L105::
        r13 = 15
    ::L106::
        r5 = r2[1]
    ::L107::
        r11 = 3
    ::L108::
        r6 = r5[r11]
    ::L109::
        r3 = 6
    ::L110::
        r8 = r6 >= r3
    ::L111::
        r13(r8)
    ::L112::
        r7 = 15
    ::L113::
        r3 = 19
    ::L114::
        r8 = closure#2
    ::L115::
        r6 = r3(r8)
    ::L116::
        r11 = not r6
    ::L117::
        r7(r11)
    ::L118::
        return 
end

local function P_root_1_7_1(env, ...)
    local r1, r2, r3, r4
    ::L1::
        r1 = "value"
    ::L2::
        r3 = "value"
    ::L3::
        r4 = 42
    ::L4::
        r1[r3] = r4
    ::L5::
        return 
end

local function P_root_1_7_2(env, ...)
    local r1, r2, r3, r4
    ::L1::
        r2 = 4
    ::L2::
        r4 = 4
    ::L3::
        r3 = 7
    ::L4::
        r2[r4] = r3
    ::L5::
        return 
end

local function P_root_1_8(env, ...)
    local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16
    ::L3::
        r7 = "suspended"
    ::L4::
        r4 = closure#1
    ::L5::
        r2 = r7(r4)
    ::L6::
        r5 = r2
    ::L7::
        r2 = "n"
    ::L8::
        r4 = 4
    ::L9::
        r8 = r4(r5)
    ::L10::
        r6 = "suspended"
    ::L11::
        r16 = r8 >= r6
    ::L12::
        r2(r16)
    ::L13::
        r14 = 1
    ::L14::
        r6 = true
    ::L15::
        r8 = 612258
    ::L16::
        r7 = table.pack(r6(r5, r8))
    ::L17::
        r7[r4] = {n = # r7}
    ::L18::
        r2 = r14(table.unpack(r4, 1, r4.n))
    ::L19::
        r3 = r2
    ::L20::
        r2 = "n"
    ::L21::
        r7 = "n"
    ::L22::
        r8 = r3[r7]
    ::L23::
        r6 = 4
    ::L24::
        r16 = r8 >= r6
    ::L25::
        r2(r16)
    ::L26::
        r14 = "n"
    ::L27::
        r16 = 1
    ::L28::
        r8 = r3[r16]
    ::L29::
        r4 = true
    ::L30::
        r7 = r8 >= r4
    ::L31::
        r14(r7)
    ::L32::
        r2 = "n"
    ::L33::
        r7 = 2
    ::L34::
        r8 = r3[r7]
    ::L35::
        r6 = 612259
    ::L36::
        r16 = r8 >= r6
    ::L37::
        r2(r16)
    ::L38::
        r14 = "n"
    ::L39::
        r16 = 3
    ::L40::
        r8 = r3[r16]
    ::L41::
        r4 = nil
    ::L42::
        r7 = r8 >= r4
    ::L43::
        r14(r7)
    ::L44::
        r2 = "n"
    ::L45::
        r7 = 4
    ::L46::
        r8 = r3[r7]
    ::L47::
        r6 = 612260
    ::L48::
        r16 = r8 >= r6
    ::L49::
        r2(r16)
    ::L50::
        r14 = "n"
    ::L51::
        r6 = 4
    ::L52::
        r8 = r6(r5)
    ::L53::
        r4 = "suspended"
    ::L54::
        r7 = r8 >= r4
    ::L55::
        r14(r7)
    ::L56::
        r2 = 1
    ::L57::
        r4 = true
    ::L58::
        r8 = 612258
    ::L59::
        r16 = table.pack(r4(r5, r8))
    ::L60::
        r16[r6] = {n = # r16}
    ::L61::
        r14 = r2(table.unpack(r6, 1, r6.n))
    ::L62::
        r15 = r14
    ::L63::
        r14 = "n"
    ::L64::
        r16 = "n"
    ::L65::
        r8 = r15[r16]
    ::L66::
        r4 = 4
    ::L67::
        r7 = r8 >= r4
    ::L68::
        r14(r7)
    ::L69::
        r2 = "n"
    ::L70::
        r7 = 1
    ::L71::
        r8 = r15[r7]
    ::L72::
        r6 = true
    ::L73::
        r16 = r8 >= r6
    ::L74::
        r2(r16)
    ::L75::
        r14 = "n"
    ::L76::
        r16 = 2
    ::L77::
        r8 = r15[r16]
    ::L78::
        r4 = 612261
    ::L79::
        r7 = r8 >= r4
    ::L80::
        r14(r7)
    ::L81::
        r2 = "n"
    ::L82::
        r7 = 3
    ::L83::
        r8 = r15[r7]
    ::L84::
        r6 = nil
    ::L85::
        r16 = r8 >= r6
    ::L86::
        r2(r16)
    ::L87::
        r14 = "n"
    ::L88::
        r16 = 4
    ::L89::
        r8 = r15[r16]
    ::L90::
        r4 = 612262
    ::L91::
        r7 = r8 >= r4
    ::L92::
        r14(r7)
    ::L93::
        r2 = "n"
    ::L94::
        r4 = 4
    ::L95::
        r8 = r4(r5)
    ::L96::
        r6 = "dead"
    ::L97::
        r16 = r8 >= r6
    ::L98::
        r2(r16)
    ::L99::
        r14 = true
    ::L100::
        r16 = r14(r5)
    ::L101::
        r8 = r16
    ::L102::
        r16 = "n"
    ::L103::
        r14 = not r8
    ::L104::
        r16(r14)
    ::L105::
        r7 = "suspended"
    ::L106::
        r14 = closure#2
    ::L107::
        r6 = r7(r14)
    ::L108::
        r16 = r6
    ::L109::
        r6 = "n"
    ::L110::
        r14 = true
    ::L111::
        r4 = table.pack(r14(r16))
    ::L112::
        r4[r2] = {n = # r4}
    ::L113::
        r6(table.unpack(r2, 1, r2.n))
    ::L114::
        r1 = "n"
    ::L115::
        r2 = 4
    ::L116::
        r7 = r2(r16)
    ::L117::
        r6 = "suspended"
    ::L118::
        r14 = r7 >= r6
    ::L119::
        r1(r14)
    ::L120::
        r13 = "n"
    ::L121::
        r6 = 2
    ::L122::
        r7 = table.pack(r6(r16))
    ::L123::
        r7[r4] = {n = # r7}
    ::L124::
        r13(table.unpack(r4, 1, r4.n))
    ::L125::
        r2 = "n"
    ::L126::
        r4 = 4
    ::L127::
        r14 = r4(r16)
    ::L128::
        r13 = "dead"
    ::L129::
        r6 = r14 >= r13
    ::L130::
        r2(r6)
    ::L131::
        return 
    ::L132::
        return 
end

local function P_root_1_8_1(env, ...)
    local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16
    ::L3::
        r8 = 1
    ::L4::
        r6 = 1
    ::L5::
        r7 = r16 >= r6
    ::L6::
        r5 = nil
    ::L7::
        r4 = 2
    ::L8::
        r2 = r16 >= r4
    ::L9::
        r1 = r8(r7, r5, r2)
    ::L10::
        r3 = r1
    ::L11::
        r1 = r1
    ::L12::
        r2 = 3
    ::L13::
        r4 = r1 >= r2
    ::L14::
        r7 = 4
    ::L15::
        r6 = r3 >= r7
    ::L16::
        return r4, r5, r6
    ::L17::
        return 
end

local function P_root_1_8_2(env, ...)
    local r1, r2, r3, r4
    ::L1::
        r2 = 19
    ::L2::
        r1 = 19
    ::L3::
        r2(r1)
    ::L4::
        r3 = 23
    ::L5::
        return r3
end

local function P_root_1_9(env, ...)
    local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16
    ::L3::
        r6 = 0
    ::L4::
        r15 = {r6}
    ::L5::
        r6 = 0
    ::L6::
        r5 = closure#1
    ::L7::
        r9 = r6(r5)
    ::L8::
        r12 = r9
    ::L9::
        r9 = 7
    ::L10::
        r6 = 3
    ::L11::
        r11 = 7
    ::L12::
        r14 = table.pack(r12(r6, r11))
    ::L13::
        r14[r16] = {n = # r14}
    ::L14::
        r10 = r9(table.unpack(r16, 1, r16.n))
    ::L15::
        r13 = r10
    ::L16::
        r10 = 1
    ::L17::
        r16 = r15[1]
    ::L18::
        r11 = 1
    ::L19::
        r14 = r16 >= r11
    ::L20::
        r10(r14)
    ::L21::
        r6 = 1
    ::L22::
        r14 = "n"
    ::L23::
        r16 = r13[r14]
    ::L24::
        r5 = 2
    ::L25::
        r10 = r16 >= r5
    ::L26::
        r6(r10)
    ::L27::
        r9 = 1
    ::L28::
        r16 = r13[r11]
    ::L29::
        r11 = 10
    ::L30::
        r14 = r16 >= r11
    ::L31::
        r9(r14)
    ::L32::
        r6 = 1
    ::L33::
        r16 = r13[r5]
    ::L34::
        r5 = nil
    ::L35::
        r10 = r16 >= r5
    ::L36::
        r6(r10)
    ::L37::
        r9 = 7
    ::L38::
        r10 = table.pack(r12())
    ::L39::
        r10[r16] = {n = # r10}
    ::L40::
        r14 = r9(table.unpack(r16, 1, r16.n))
    ::L41::
        r11 = r14
    ::L42::
        r14 = 1
    ::L43::
        r16 = r15[1]
    ::L44::
        r5 = 2
    ::L45::
        r10 = r16 >= r5
    ::L46::
        r14(r10)
    ::L47::
        r9 = 1
    ::L48::
        r10 = "n"
    ::L49::
        r16 = r11[r10]
    ::L50::
        r6 = 1
    ::L51::
        r14 = r16 >= r6
    ::L52::
        r9(r14)
    ::L53::
        r8 = 1
    ::L54::
        r16 = r11[r6]
    ::L55::
        r5 = 21
    ::L56::
        r10 = r16 >= r5
    ::L57::
        r8(r10)
    ::L58::
        return 
    ::L59::
        return 
end

local function P_root_1_9_1(env, ...)
    local r1, r2, r3, r4, r5, r6, r7, r8
    ::L3::
        r5 = K1[1]
    ::L4::
        r6 = 1
    ::L5::
        r2 = r5 >= r6
    ::L6::
        K1[1] = r2
    ::L7::
        r2 = nil
    ::L8::
        r5 = r4 >= r3
    ::L9::
        r7 = nil
    ::L10::
        r2(r5, r7)
    ::L11::
        r8 = K1[1]
    ::L12::
        r1 = r8 >= r6
    ::L13::
        K1[1] = r1
    ::L14::
        r7 = r4 >= r3
    ::L15::
        return r7
    ::L16::
        return 
end

local function P_root_1_10(env, ...)
    local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16
    ::L2::
        goto L4
    ::L3::
        return 
    ::L4::
        r8 = {}
    ::L5::
        r16 = {}
    ::L6::
        r14 = 71
    ::L7::
        r2 = 113
    ::L8::
        r1 = table.pack(r2(r8, r8))
    ::L9::
        r1[r3] = {n = # r1}
    ::L10::
        r14(table.unpack(r3, 1, r3.n))
    ::L11::
        r5 = 71
    ::L12::
        r3 = 113
    ::L13::
        r6 = r3(r8, r16)
    ::L14::
        r2 = not r6
    ::L15::
        r5(r2)
    ::L16::
        r14 = "__index"
    ::L17::
        r6 = 71
    ::L18::
        r7 = 113
    ::L19::
        r14(r8, r6, r7)
    ::L20::
        r1 = "__index"
    ::L21::
        r6 = 71
    ::L22::
        r1(r16, r6, r7)
    ::L23::
        r14 = 71
    ::L24::
        r2 = 223
    ::L25::
        r1 = r2(r8, r6)
    ::L26::
        r3 = r1 >= r7
    ::L27::
        r14(r3)
    ::L28::
        r13 = 71
    ::L29::
        r5 = 223
    ::L30::
        r7 = r5(r16, r6)
    ::L31::
        r2 = 113
    ::L32::
        r6 = r7 >= r2
    ::L33::
        r13(r6)
    ::L34::
        r14 = 71
    ::L35::
        r2 = 113
    ::L36::
        r1 = r2(r8, r16)
    ::L37::
        r3 = not r1
    ::L38::
        r14(r3)
    ::L39::
        r5 = nil
    ::L40::
        r3 = {}
    ::L41::
        r1 = {}
    ::L42::
        r7 = "__index"
    ::L43::
        r6 = closure#1
    ::L44::
        r1[r7] = r6
    ::L45::
        r2 = r5(r3, r1)
    ::L46::
        r14 = r2
    ::L47::
        r2 = 71
    ::L48::
        r7 = 71
    ::L49::
        r1 = r14[r7]
    ::L50::
        r5 = 223
    ::L51::
        r3 = r1 >= r5
    ::L52::
        r2(r3)
    ::L53::
        r13 = 71
    ::L54::
        r5 = 223
    ::L55::
        r7 = r5(r14, r7)
    ::L56::
        r2 = nil
    ::L57::
        r6 = r7 >= r2
    ::L58::
        r13(r6)
    ::L59::
        r4 = 71
    ::L60::
        r2 = 113
    ::L61::
        r1 = table.pack(r2(r8, r8))
    ::L62::
        r1[r3] = {n = # r1}
    ::L63::
        r4(table.unpack(r3, 1, r3.n))
    ::L64::
        r5 = 71
    ::L65::
        r3 = "table"
    ::L66::
        r7 = r3(r14)
    ::L67::
        r2 = "table"
    ::L68::
        r6 = r7 >= r2
    ::L69::
        r5(r6)
    ::L70::
        return 
end

local function P_root_1_10_1(env, ...)
    local r1, r2, r3, r4, r5, r6, r7, r8
    ::L2::
        goto L14
    ::L3::
        r8 = 223
    ::L5::
        r5 = r8
        if r8 then
        goto L10
        end
    ::L9::
        goto L11
    ::L10::
        return r5
    ::L11::
        r5 = nil
    ::L12::
        goto L10
    ::L13::
        return 
    ::L14::
        r6 = 71
    ::L15::
        r7 = r3 >= r6
    ::L16::
        r8 = r7
    ::L17::
        if not r7 then
        goto L5
        end
    ::L18::
        goto L3
end

local function P_root_1_11(env, ...)
    local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16
    ::L1::
        r5 = nil
    ::L2::
        r8 = {r5}
    ::L3::
        r5 = nil
    ::L4::
        r2 = closure#1
    ::L5::
        r1 = table.pack(r5(r2))
    ::L6::
        r7 = r1[1]
    ::L7::
        r6 = r1[2]
    ::L8::
        r4 = r7
    ::L9::
        r10 = r6
    ::L10::
        r6 = r8[1]
    ::L11::
        if not r6 then
        goto L25
        end
    ::L14::
        goto L18
    ::L15::
        r3 = true
    ::L16::
        r1 = r10 >= r3
    ::L17::
        goto L23
    ::L18::
        r7 = r8[1]
    ::L19::
        r1 = "Destroy"
    ::L20::
        r2 = r7[r1]
    ::L21::
        r2(r7)
    ::L22::
        goto L25
    ::L24::
        goto L30
    ::L25::
        r5 = "Destroy"
    ::L26::
        r1 = r4
    ::L27::
        if not r4 then
        goto L23
        end
    ::L28::
        goto L15
    ::L29::
        return 
    ::L30::
        r5(r1)
    ::L31::
        return 
end

local function P_root_1_11_1(env, ...)
    local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48, r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64
    ::L1::
        r12 = env["Instance"]
    ::L2::
        r11 = "new"
    ::L3::
        r34 = r12[r11]
    ::L4::
        r35 = "FloatCurve"
    ::L5::
        r5 = r34(r35)
        K1[1] = r5
    ::L7::
        r5 = env["FloatCurveKey"]
    ::L8::
        r11 = r5[r11]
    ::L9::
        r34 = env["Enum"]
    ::L10::
        r35 = "KeyInterpolationMode"
    ::L11::
        r5 = r34[r35]
    ::L12::
        r12 = "Linear"
    ::L13::
        r25 = r5[r12]
    ::L14::
        r29 = r25
    ::L15::
        r12 = 0.125
    ::L16::
        r5 = 1.5
    ::L17::
        r34 = r11(r12, r5, r25)
    ::L18::
        r27 = 0.625
    ::L19::
        r30 = 3.5
    ::L20::
        r1 = r11(r27, r30, r25)
    ::L21::
        r21 = r34
    ::L22::
        r3 = r1
    ::L23::
        r1 = env["typeof"]
    ::L24::
        r30 = r1(r34)
    ::L25::
        r4 = "FloatCurveKey"
    ::L26::
        r27 = r30 >= r4
    ::L27::
        r34 = r27
    ::L28::
        if r27 then
        goto L66
        end
    ::L29::
        goto L72
    ::L30::
        r5 = r17
    ::L31::
        if not r17 then
        goto L86
        end
    ::L32::
        goto L59
    ::L33::
        r33 = K1[1]
    ::L34::
        r6 = "GetKeyAtIndex"
    ::L35::
        r23 = r33[r6]
    ::L36::
        r31 = 1
    ::L37::
        r10 = r23(r33, r31)
    ::L38::
        r20 = "Value"
    ::L39::
        r2 = r10[r20]
    ::L40::
        r16 = 1.5
    ::L41::
        r36 = r2 >= r16
    ::L42::
        goto L49
    ::L43::
        r17 = K1[1]
    ::L44::
        r1 = "Length"
    ::L45::
        r9 = r17[r1]
    ::L46::
        r24 = 2
    ::L47::
        r30 = r9 >= r24
    ::L48::
        goto L70
    ::L49::
        r40 = r36
    ::L50::
        if not r36 then
        goto L118
        end
    ::L51::
        goto L76
    ::L52::
        r14 = "new"
    ::L53::
        r25 = 1
    ::L54::
        r12 = 2
    ::L55::
        r5 = "Linear"
    ::L56::
        r35 = r14(r11, r25, r12, r5)
    ::L57::
        if not r35 then
        goto L89
        end
    ::L58::
        goto L68
    ::L59::
        r34 = 2
    ::L60::
        r38 = r1[r34]
    ::L61::
        r37 = "Time"
    ::L62::
        r15 = r38[r37]
    ::L63::
        r7 = 0.625
    ::L64::
        r5 = r15 >= r7
    ::L65::
        goto L86
    ::L66::
        if not r34 then
        goto L52
        end
    ::L67::
        goto L74
    ::L68::
        r34 = false
    ::L69::
        return r34
    ::L70::
        if not r30 then
        goto L106
        end
    ::L71::
        goto L84
    ::L73::
        goto L91
    ::L74::
        r14 = false
    ::L75::
        return r14
    ::L76::
        r32 = K1[1]
    ::L77::
        r22 = "GetValueAtTime"
    ::L78::
        r28 = r32[r22]
    ::L79::
        r19 = 0.375
    ::L80::
        r39 = r28(r32, r19)
    ::L81::
        r18 = 2.5
    ::L82::
        r40 = r39 >= r18
    ::L83::
        goto L118
    ::L84::
        r13 = false
    ::L85::
        return r13
    ::L86::
        r36 = r5
    ::L87::
        if not r5 then
        goto L49
        end
    ::L88::
        goto L33
    ::L90::
        goto L95
    ::L91::
        r5 = "Interpolation"
    ::L92::
        r12 = r21[r5]
    ::L93::
        r34 = r12 >= r29
    ::L94::
        goto L66
    ::L95::
        r34 = K1[1]
    ::L96::
        r35 = "SetKeys"
    ::L97::
        r8 = {r3, r21}
    ::L98::
        r5 = r34[r35]
    ::L99::
        r14 = r5(r34, r8)
    ::L100::
        r27 = 2
    ::L101::
        r4 = r14 >= r27
    ::L102::
        r30 = r4
    ::L103::
        if r4 then
        goto L70
        end
    ::L104::
        goto L126
    ::L105::
        return 
    ::L106::
        r13 = K1[1]
    ::L107::
        r24 = "GetKeys"
    ::L108::
        r26 = r13[r24]
    ::L109::
        r9 = r26(r13)
    ::L110::
        r1 = r9
    ::L111::
        r9 = r9
    ::L112::
        r26 = # r9
    ::L113::
        r13 = 2
    ::L114::
        r24 = r26 >= r13
    ::L115::
        r17 = r24
    ::L116::
        if not r24 then
        goto L30
        end
    ::L117::
        goto L119
    ::L118::
        return r40
    ::L119::
        r27 = 1
    ::L120::
        r4 = r1[r27]
    ::L121::
        r14 = "Time"
    ::L122::
        r8 = r4[r14]
    ::L123::
        r12 = 0.125
    ::L124::
        r17 = r8 >= r12
    ::L125::
        goto L30
    ::L127::
        goto L43
end

local function P_root_1_12(env, ...)
    local r1, r2
    ::L2::
        goto L4
    ::L3::
        return 
    ::L4::
        r2 = true
    ::L5::
        r2()
    ::L6::
        r1 = 2153218089
    ::L7::
        r1()
    ::L8::
        r2 = nil
    ::L9::
        r2()
    ::L10::
        r1 = nil
    ::L11::
        r1()
    ::L12::
        r2 = nil
    ::L13::
        r2()
    ::L14::
        r1 = nil
    ::L15::
        r1()
    ::L16::
        r2 = nil
    ::L17::
        r2()
    ::L18::
        r1 = nil
    ::L19::
        r1()
    ::L20::
        r2 = nil
    ::L21::
        r2()
    ::L22::
        r1 = nil
    ::L23::
        r1()
    ::L24::
        r2 = true
    ::L25::
        return r2
end

local function P_root_2(env, ...)
    local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48, r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64, r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80, r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96, r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112, r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128
    ::L1::
        r5 = {r5}
    ::L2::
        r23 = {r23}
    ::L3::
        r29 = {r29}
    ::L4::
        r114 = {r114}
    ::L5::
        r92 = {r92}
    ::L6::
        r89 = {r89}
    ::L7::
        r95 = {r95}
    ::L8::
        r105 = {r105}
    ::L9::
        r83 = env["type"]
    ::L10::
        r54 = env["tostring"]
    ::L11::
        r51 = env["table"]
    ::L12::
        r115 = "concat"
    ::L13::
        r7 = r51[r115]
    ::L14::
        r85 = env["error"]
    ::L15::
        r21 = env["pcall"]
    ::L16::
        r25 = {r83}
    ::L17::
        r27 = {r54}
    ::L18::
        r15 = {r7}
    ::L19::
        r58 = {r85}
    ::L20::
        r20 = r21
    ::L21::
        r21 = env["coroutine"]
    ::L22::
        r85 = "running"
    ::L23::
        r7 = r21[r85]
    ::L24::
        r115 = env["coroutine"]
    ::L25::
        r51 = "yield"
    ::L26::
        r54 = r115[r51]
    ::L27::
        r83 = env["coroutine"]
    ::L28::
        r40 = "resume"
    ::L29::
        r90 = r83[r40]
    ::L30::
        r90 = {}
    ::L31::
        r40 = {}
    ::L32::
        r83 = {}
    ::L33::
        r54 = {r90}
    ::L34::
        r51 = {r40}
    ::L35::
        r115 = {r83}
    ::L36::
        r40 = false
    ::L37::
        r83 = env["string"]
    ::L38::
        r90 = "sub"
    ::L39::
        r7 = r83[r90]
    ::L40::
        r85 = env["string"]
    ::L41::
        r21 = "byte"
    ::L42::
        r14 = r85[r21]
    ::L43::
        r61 = env["type"]
    ::L44::
        r99 = env["error"]
    ::L45::
        r127 = {r7}
    ::L46::
        r79 = {r14}
    ::L47::
        r118 = {r61}
    ::L48::
        r101 = {r99}
    ::L49::
        r61 = nil
    ::L50::
        r99 = {r61}
    ::L51::
        r14 = closure#1
    ::L52::
        r99[1] = r14
    ::L53::
        r61 = nil
    ::L54::
        r14 = {r61}
    ::L55::
        r21 = closure#2
    ::L56::
        r14[1] = r21
    ::L57::
        r21 = "https://lol.sillyfa.de:5959"
    ::L58::
        r61 = {r21}
    ::L59::
        r21 = r5[1]
    ::L60::
        r85 = "LUAQ_SEAL_RESOLVE"
    ::L61::
        r7 = r21[r85]
    ::L62::
        r90 = {r7}
    ::L63::
        r7 = env["type"]
    ::L64::
        r85 = r90[1]
    ::L65::
        r21 = r7(r85)
    ::L66::
        r22 = "function"
    ::L67::
        r83 = r21 >= r22
    ::L68::
        if not r83 then
        goto L258
        end
    ::L69::
        goto L391
    ::L70::
        r104 = r40
    ::L71::
        goto L1046
    ::L72::
        r111 = ""
    ::L73::
        goto L168
    ::L75::
        goto L389
    ::L76::
        if not r52 then
        goto L661
        end
    ::L77::
        goto L564
    ::L78::
        r42 = r58[1]
        r16 = "Luaq stream region count"
        r78 = 0
        r42(r16, r78)
    ::L83::
        r18 = "wait"
    ::L84::
        r63 = r56[r18]
    ::L85::
        r8[1] = r63
    ::L86::
        goto L633
    ::L87::
        r19 = r85
        if r85 then
        goto L985
        end
    ::L89::
        goto L1076
    ::L90::
        r97 = r25[1]
    ::L91::
        r76 = "salt"
    ::L92::
        r35 = r84[r76]
    ::L93::
        r67 = r97(r35)
    ::L94::
        r87 = "string"
    ::L95::
        r62 = r67 >= r87
    ::L96::
        goto L1133
    ::L97::
        r52 = r98
        if r98 then
        goto L76
        end
    ::L99::
        goto L869
    ::L100::
        r112 = r30
        if r30 then
        goto L1073
        end
    ::L102::
        goto L839
    ::L103::
        if not r67 then
        goto L1031
        end
    ::L104::
        goto L901
    ::L105::
        r44 = r109
        if r109 then
        goto L157
        end
    ::L107::
        goto L837
    ::L108::
        r109 = r93
    ::L109::
        if not r93 then
        goto L105
        end
    ::L110::
        goto L912
    ::L111::
        if not r70 then
        goto L633
        end
    ::L112::
        goto L83
    ::L113::
        r125 = r80
    ::L114::
        if not r80 then
        goto L74
        end
    ::L115::
        goto L849
    ::L116::
        if not r125 then
        goto L730
        end
    ::L117::
        goto L1060
    ::L118::
        r107 = r5[1]
    ::L119::
        r42 = "game"
    ::L120::
        r26 = r107[r42]
    ::L121::
        r47 = "GetService"
    ::L122::
        r70 = r26[r47]
    ::L123::
        r112 = "HttpService"
    ::L124::
        r106 = r70(r26, r112)
    ::L125::
        r83 = {r106}
    ::L126::
        r106 = r83[1]
    ::L127::
        r112 = "JSONEncode"
    ::L128::
        r70 = r106[r112]
    ::L129::
        r47 = r83[1]
    ::L130::
        r26 = "JSONDecode"
    ::L131::
        r42 = r47[r26]
    ::L132::
        r107 = {r70}
    ::L133::
        r21 = {r42}
    ::L134::
        r42 = env["pcall"]
    ::L135::
        r26 = env["error"]
    ::L136::
        r47 = env["type"]
    ::L137::
        r70 = env["tostring"]
    ::L138::
        r112 = env["string"]
    ::L139::
        r106 = "sub"
    ::L140::
        r81 = r112[r106]
    ::L141::
        r123 = {r42}
    ::L142::
        r77 = {r26}
    ::L143::
        r53 = {r47}
    ::L144::
        r39 = {r70}
    ::L145::
        r8 = {r81}
    ::L146::
        r81 = r53[1]
    ::L147::
        r106 = r4[1]
    ::L148::
        r112 = r81(r106)
    ::L149::
        r47 = "function"
    ::L150::
        r70 = r112 >= r47
    ::L151::
        if not r70 then
        goto L296
        end
    ::L152::
        goto L1019
    ::L153::
        if not r36 then
        goto L1099
        end
    ::L154::
        goto L906
    ::L155::
        if not r53 then
        goto L118
        end
    ::L156::
        goto L472
    ::L157::
        r12 = r44
    ::L158::
        r65 = r25[1]
    ::L159::
        r44 = r5[1]
    ::L160::
        r125 = "task"
    ::L161::
        r109 = r44[r125]
    ::L162::
        r59 = r65(r109)
    ::L163::
        r94 = "table"
    ::L164::
        r93 = r59 >= r94
    ::L165::
        r80 = r93
    ::L166::
        if not r93 then
        goto L271
        end
    ::L167::
        goto L1093
    ::L168::
        r33 = r87 >= r111
    ::L169::
        r97 = r62 >= r33
    ::L170::
        r16 = table.pack(r48(r38, r97))
    ::L171::
        r16[r34] = {n = # r16}
    ::L172::
        r78 = r68(table.unpack(r34, 1, r34.n))
    ::L173::
        r16 = "/v4/session/open"
    ::L174::
        r10 = {}
    ::L175::
        r111 = "buildId"
    ::L176::
        r128 = r23[1]
    ::L177::
        r10[r111] = r128
    ::L178::
        r98 = "capability"
    ::L179::
        r10[r98] = r74
    ::L180::
        r9 = "licenseKey"
    ::L181::
        r10[r9] = r21
    ::L182::
        r55 = "nonce"
    ::L183::
        r32 = r18[r55]
    ::L184::
        r10[r55] = r32
    ::L185::
        r87 = "issuedAt"
    ::L186::
        r35 = r18[r87]
    ::L187::
        r10[r87] = r35
    ::L188::
        r76 = "expiresAt"
    ::L189::
        r62 = r18[r76]
    ::L190::
        r10[r76] = r62
    ::L191::
        r37 = "revision"
    ::L192::
        r60 = r18[r37]
    ::L193::
        r10[r37] = r60
    ::L194::
        r124 = "challengeTag"
    ::L195::
        r121 = r18[r124]
    ::L196::
        r10[r124] = r121
    ::L197::
        r46 = "proof"
    ::L198::
        r10[r46] = r78
    ::L199::
        r82 = "responseEncoding"
    ::L200::
        r110 = r72[1]
    ::L201::
        r10[r82] = r110
    ::L202::
        r19 = "requestRetryVersion"
    ::L203::
        r10[r19] = r12
    ::L204::
        r36 = 1
    ::L205::
        r86 = r12 >= r36
    ::L206::
        r71 = table.pack(r56(r16, r10, r86))
    ::L207::
        r13 = r71[1]
    ::L208::
        r38 = r71[2]
    ::L209::
        r84 = r13
    ::L210::
        r34 = r38
    ::L211::
        r38 = r38
    ::L212::
        r71 = r54[1]
    ::L213::
        r13 = r38 >= r71
    ::L214::
        r36 = r13
    ::L215::
        if not r13 then
        goto L153
        end
    ::L216::
        goto L1013
    ::L217::
        r22 = r123[1]
    ::L218::
        r24 = "request"
    ::L219::
        r108 = r22[r24]
    ::L220::
        r126 = r21[1]
    ::L221::
        r56 = "encode"
    ::L222::
        r88 = r126[r56]
    ::L223::
        r28 = r21[1]
    ::L224::
        r8 = "decode"
    ::L225::
        r39 = r28[r8]
    ::L226::
        r53 = env["pcall"]
    ::L227::
        r77 = env["error"]
    ::L228::
        r4 = env["type"]
    ::L229::
        r52 = env["tostring"]
    ::L230::
        r112 = env["string"]
    ::L231::
        r2 = "sub"
    ::L232::
        r119 = r112[r2]
    ::L233::
        r26 = {r108}
    ::L234::
        r42 = {r88}
    ::L235::
        r107 = {r39}
    ::L236::
        r106 = {r53}
    ::L237::
        r50 = {r77}
    ::L238::
        r30 = {r4}
    ::L239::
        r70 = {r52}
    ::L240::
        r47 = {r119}
    ::L241::
        r119 = env["rawequal"]
    ::L242::
        r2 = env["error"]
    ::L243::
        r112 = {r119}
    ::L244::
        r52 = {r2}
    ::L245::
        r119 = nil
    ::L246::
        r2 = {r119}
    ::L247::
        r4 = closure#5
    ::L248::
        r2[1] = r4
    ::L249::
        r4 = closure#6
    ::L250::
        r90[1] = r4
    ::L251::
        r40 = true
    ::L252::
        goto L373
    ::L253::
        r7 = r5[1]
    ::L254::
        r12 = "game"
    ::L255::
        r65 = r7[r12]
    ::L256::
        r104 = not r65
    ::L257::
        goto L316
    ::L258::
        r22 = env["type"]
    ::L259::
        r21 = r90[1]
    ::L260::
        r83 = r22(r21)
    ::L261::
        r85 = "function"
    ::L262::
        r78 = r83 >= r85
    ::L263::
        r104 = r78
    ::L264::
        if not r78 then
        goto L316
        end
    ::L265::
        goto L253
    ::L266::
        r94 = r5[1]
    ::L267::
        r93 = "game"
    ::L268::
        r59 = r94[r93]
    ::L269::
        r80 = not r59
    ::L270::
        goto L959
    ::L271::
        r8 = {r80}
    ::L272::
        r39 = r25[1]
    ::L273::
        r30 = r8[1]
    ::L274::
        r104 = r39(r30)
    ::L275::
        r102 = "function"
    ::L276::
        r7 = r104 >= r102
    ::L277::
        r80 = r7
    ::L278::
        if not r7 then
        goto L959
        end
    ::L279::
        goto L266
    ::L280::
        r28 = env["type"]
    ::L281::
        r88 = r4[1]
    ::L282::
        r56 = r28(r88)
    ::L283::
        r39 = "function"
    ::L284::
        r8 = r56 >= r39
    ::L285::
        r53 = r8
    ::L286::
        if not r8 then
        goto L155
        end
    ::L287::
        goto L995
    ::L288::
        r49 = "salt"
    ::L289::
        r55 = r84[r49]
    ::L290::
        r96 = # r55
    ::L291::
        r31 = 32
    ::L292::
        r32 = r96 >= r31
    ::L293::
        goto L628
    ::L294::
        VMSTMT9768_294 = nil
        VMSTMT9768_294 = nil
        while true do
        if not (r8 > 0 and r77 <= r39 or not (r8 > 0) and r77 >= r39) then
        break
        end
        r52 = r6(r53, r77)
        r50 = # r123
        r2 = 1
        r83 = r50 + r2
        r106 = env["math"]
        r126 = "floor"
        r42 = r106[r126]
        r56 = 16
        r88 = r52 / r56
        r47 = r42(r29)
        r26 = r47 + r2
        r108 = env["math"]
        r22 = r108[r126]
        r117 = r52 / r56
        r18 = r22(r29)
        r63 = r18 + r2
        r122 = r66(r53, r77, r12)
        r59 = r52 % r56 + r2
        r12 = r52 % r56 + r2
        r104 = r66(r53, r77, r12)
        r116 = r122 .. r104
        r123[r83] = r116
        r77 = r77 + r8
        end
    ::L296::
        r88 = "WaitForChild"
    ::L297::
        r56 = r119[r88]
    ::L298::
        r47 = "LuaqSeal"
    ::L299::
        r26 = 10
    ::L300::
        r70 = r56(r119, r47, r26)
        r50[1] = r70
    ::L302::
        r70 = r50[1]
    ::L303::
        r26 = r70
    ::L304::
        if not r70 then
        goto L966
        end
    ::L305::
        goto L1109
    ::L306::
        r75 = r9()
        r1 = r9()
        r11 = r75
        r37 = r1
        r60 = # r75
        r73 = 8
        r75 = r60 ~= r73
        r62 = r75
    ::L315::
        goto L407
    ::L316::
        r125 = r104
    ::L317::
        if not r104 then
        goto L116
        end
    ::L318::
        goto L1008
    ::L319::
        r88 = table.pack(r49())
    ::L320::
        r81 = r88[1]
    ::L321::
        r10 = r88[2]
    ::L322::
        r83 = r81
    ::L323::
        r2[1] = r10
    ::L324::
        goto L374
    ::L325::
        r116 = r117
    ::L326::
        if not r117 then
        goto L467
        end
    ::L327::
        goto L752
    ::L328::
        r8 = r15[1]
    ::L329::
        r77 = r8(r123)
    ::L330::
        r4 = r77
    ::L331::
        r39 = nil
    ::L332::
        r77 = {r39}
    ::L333::
        r8 = closure#13
    ::L334::
        r77[1] = r8
    ::L335::
        r8 = r95[1]
    ::L336::
        r39 = r8
    ::L337::
        if not r8 then
        goto L645
        end
    ::L338::
        goto L1005
    ::L339::
        r81 = r9()
    ::L340::
        r83 = r81
    ::L341::
        r10 = r31()
    ::L342::
        r88 = r10
    ::L343::
        r10 = {}
    ::L344::
        r2[1] = r10
    ::L345::
        r28 = 1048576
    ::L346::
        r81 = r88 >= r28
    ::L347::
        if not r81 then
        goto L1036
        end
    ::L348::
        goto L78
    ::L349::
        r30 = r5[1]
    ::L350::
        r50 = "game"
    ::L351::
        r106 = r30[r50]
    ::L352::
        r107 = "GetService"
    ::L353::
        r42 = r106[r107]
    ::L354::
        r26 = "ReplicatedStorage"
    ::L355::
        r4 = r42(r106, r26)
    ::L356::
        r119 = r4
    ::L357::
        r4 = r4
    ::L358::
        r26 = "FindFirstChild"
    ::L359::
        r42 = r4[r26]
    ::L360::
        r107 = "LuaqSeal"
    ::L361::
        r106 = r42(r4, r107)
    ::L362::
        r50 = {r106}
    ::L363::
        r106 = r50[1]
    ::L364::
        r107 = r106
    ::L365::
        if not r106 then
        goto L785
        end
    ::L366::
        goto L375
    ::L367::
        r75 = r58[1]
        r3 = "Luaq stream region"
        r17 = 0
        r75(r3, r17)
    ::L372::
        goto L730
    ::L373::
        goto L372
    ::L374::
        goto L706
    ::L375::
        r42 = r50[1]
    ::L376::
        r26 = "IsA"
    ::L377::
        r4 = r42[r26]
    ::L378::
        r30 = "RemoteFunction"
    ::L379::
        r70 = r4(r42, r30)
    ::L380::
        r107 = r70
    ::L381::
        goto L785
    ::L382::
        r59 = r25[1]
    ::L383::
        r94 = "nonce"
    ::L384::
        r80 = r18[r94]
    ::L385::
        r102 = r59(r80)
    ::L386::
        r104 = "string"
    ::L387::
        r109 = r102 >= r104
    ::L388::
        goto L846
    ::L389::
        if not r125 then
        goto L575
        end
    ::L390::
        goto L553
    ::L391::
        r104 = r90[1]
    ::L392::
        r78 = {r104}
    ::L393::
        r104 = env["rawequal"]
    ::L394::
        r22 = env["error"]
    ::L395::
        r83 = {r104}
    ::L396::
        r21 = {r22}
    ::L397::
        r104 = nil
    ::L398::
        r22 = {r104}
    ::L399::
        r85 = closure#3
    ::L400::
        r22[1] = r85
    ::L401::
        r85 = closure#4
    ::L402::
        r90[1] = r85
    ::L403::
        goto L258
    ::L404::
        r116 = r125
    ::L405::
        if not r125 then
        goto L637
        end
    ::L406::
        goto L910
    ::L407::
        r57 = # r37
        r35 = 32
        r62 = r57 ~= r35
    ::L411::
        r46 = 0
    ::L412::
        r36(r82, r46)
    ::L413::
        goto L767
    ::L414::
        if not r1 then
        goto L1054
        end
    ::L415::
        goto L367
    ::L416::
        r3 = r2[1]
    ::L417::
        r37 = {r33, r10}
    ::L418::
        r3[r68] = r37
    ::L419::
        r50 = r50 + r16
    ::L420::
        goto L584
    ::L445::
        r47 = r50[1]
    ::L446::
        r112 = "InvokeServer"
    ::L447::
        r52 = r47[r112]
    ::L448::
        r2 = {r52}
    ::L449::
        r52 = env["rawequal"]
    ::L450::
        r112 = env["error"]
    ::L451::
        r47 = {r52}
    ::L452::
        r70 = {r112}
    ::L453::
        r52 = nil
    ::L454::
        r112 = {r52}
    ::L455::
        r30 = closure#7
    ::L456::
        r112[1] = r30
    ::L457::
        r30 = closure#8
    ::L458::
        r90[1] = r30
    ::L459::
        goto L980
    ::L460::
        if not r112 then
        goto L280
        end
    ::L461::
        goto L857
    ::L462::
        r13 = r58[1]
        r38 = "Luaq stream authentication"
        r48 = 0
        r13(r38, r48)
    ::L467::
        if not r116 then
        goto L372
        end
    ::L468::
        goto L484
    ::L469::
        r125 = r85
    ::L470::
        if not r85 then
        goto L404
        end
    ::L471::
        goto L922
    ::L472::
        r70 = r5[1]
    ::L473::
        r47 = "syn"
    ::L474::
        r107 = r70[r47]
    ::L475::
        r42 = "request"
    ::L476::
        r2[1] = r107
    ::L477::
        r30[1] = r42
    ::L478::
        r52[1] = r47
    ::L479::
        r26 = r2[1]
    ::L480::
        r42 = r30[1]
    ::L481::
        r107 = r26[r42]
    ::L482::
        r4[1] = r107
    ::L483::
        goto L118
    ::L484::
        r125 = env["pcall"]
    ::L485::
        r44 = r5[1]
    ::L486::
        r65 = "require"
    ::L487::
        r12 = r44[r65]
    ::L488::
        r7 = "@lune/serde"
    ::L489::
        r104 = table.pack(r125(r12, r7))
    ::L490::
        r85 = r104[1]
    ::L491::
        r78 = r104[2]
    ::L492::
        r21 = {r78}
    ::L493::
        r78 = r85
    ::L494::
        r85 = r85
    ::L495::
        if not r78 then
        goto L469
        end
    ::L496::
        goto L700
    ::L497::
        r26 = env["type"]
    ::L498::
        r42 = r4[1]
    ::L499::
        r107 = r26(r42)
    ::L500::
        r70 = "function"
    ::L501::
        r47 = r107 >= r70
    ::L502::
        r112 = r47
    ::L503::
        if not r47 then
        goto L460
        end
    ::L505::
        r106 = env["type"]
    ::L506::
        r83 = r5[1]
    ::L507::
        r21 = "http"
    ::L508::
        r81 = r83[r21]
    ::L509::
        r123 = r106(r81)
    ::L510::
        r53 = "table"
    ::L511::
        r112 = r123 >= r53
    ::L512::
        goto L460
    ::L513::
        r108 = r25[1]
    ::L514::
        r22 = r108(r56)
    ::L515::
        r117 = "table"
    ::L516::
        r70 = r22 >= r117
    ::L517::
        goto L111
    ::L518::
        r65 = r105[1]
    ::L519::
        r44 = r65
    ::L520::
        if not r65 then
        goto L907
        end
    ::L521::
        goto L586
    ::L522::
        return 
    ::L523::
        r73 = r3
        if r3 then
        goto L824
        end
    ::L525::
        goto L975
    ::L526::
        r87 = r76
        if r76 then
        goto L642
        end
    ::L528::
        goto L916
    ::L529::
        r24 = r63
    ::L530::
        r113 = "/v4/session/challenge"
    ::L531::
        r108 = {}
    ::L532::
        r70 = "buildId"
    ::L533::
        r26 = r23[1]
    ::L534::
        r108[r70] = r26
    ::L535::
        r103 = "capability"
    ::L536::
        r108[r103] = r74
    ::L537::
        r116 = "licenseKey"
    ::L538::
        r108[r116] = r21
    ::L539::
        r44 = true
    ::L540::
        r125 = r56(r113, r108, r44)
    ::L541::
        r18 = r125
    ::L542::
        r125 = r25[1]
    ::L543::
        r65 = r125(r18)
    ::L544::
        r122 = "table"
    ::L545::
        r116 = r65 >= r122
    ::L546::
        r103 = r116
    ::L547::
        if r116 then
        goto L625
        end
    ::L548::
        goto L747
    ::L549::
        r35 = # r33
    ::L550::
        r57 = 44
    ::L551::
        r100 = r35 >= r57
    ::L552::
        goto L1049
    ::L553::
        r117 = r5[1]
    ::L554::
        r113 = "require"
    ::L555::
        r22 = r117[r113]
    ::L556::
        r24 = "@lune/task"
    ::L557::
        r108 = table.pack(r20(r22, r24))
    ::L558::
        r70 = r108[1]
    ::L559::
        r56 = r108[2]
    ::L560::
        r26 = r70
    ::L561::
        r70 = r70
    ::L562::
        if not r26 then
        goto L111
        end
    ::L563::
        goto L513
    ::L564::
        r126 = r58[1]
        r42 = "Luaq stream session"
        r28 = 0
        r126(r42, r28)
    ::L569::
        r82 = "Luaq stream transport 403: context_rejected (startup network route changed repeatedly)"
    ::L570::
        goto L411
    ::L571::
        r112 = r5[1]
    ::L572::
        r47 = "game"
    ::L573::
        r52 = r112[r47]
    ::L574::
        goto L605
    ::L575::
        r56 = closure#14
    ::L576::
        r18 = nil
    ::L577::
        r84 = nil
    ::L578::
        r113 = 1
    ::L579::
        r22 = 3
    ::L580::
        r63 = F.s(r113)
        r47 = F.s(r22)
        r117 = F.s(r113)
    ::L581::
        goto L918
    ::L582::
        if not r62 then
        goto L876
        end
    ::L583::
        goto L1083
    ::L584::
        if not (r16 > 0 and r50 <= r78 or not (r16 > 0) and r50 >= r78) then
        goto L920
        end
    ::L585::
        goto L769
    ::L586::
        r44 = "raw-indexed-v1"
    ::L587::
        goto L907
    ::L588::
        r112 = r5[1]
    ::L589::
        r70 = "request"
    ::L590::
        r47 = nil
    ::L591::
        r2 = {r112}
    ::L592::
        r30 = {r70}
    ::L593::
        r52 = {r47}
    ::L594::
        r47 = r2[1]
    ::L595::
        r70 = r30[1]
    ::L596::
        r112 = r47[r70]
    ::L597::
        r4 = {r112}
    ::L598::
        r112 = env["type"]
    ::L599::
        r70 = r4[1]
    ::L600::
        r47 = r112(r70)
    ::L601::
        r42 = "function"
    ::L602::
        r26 = r47 >= r42
    ::L603::
        if not r26 then
        goto L827
        end
    ::L604::
        goto L1039
    ::L605::
        if not r52 then
        goto L968
        end
    ::L606::
        goto L1003
    ::L607::
        r72 = {r80}
    ::L608::
        r94 = true
    ::L609::
        r80 = r45 >= r94
    ::L610::
        r93 = r80
    ::L611::
        if not r80 then
        goto L108
        end
    ::L612::
        goto L914
    ::L613::
        r46 = "buildId"
    ::L614::
        r69 = r84[r46]
    ::L615::
        r110 = r23[1]
    ::L616::
        r85 = r69 >= r110
    ::L617::
        goto L87
    ::L618::
        r97 = r25[1]
    ::L619::
        r76 = "challengeTag"
    ::L620::
        r35 = r18[r76]
    ::L621::
        r67 = r97(r35)
    ::L622::
        r87 = "string"
    ::L623::
        r62 = r67 >= r87
    ::L624::
        goto L582
    ::L625::
        r109 = r103
        if r103 then
        goto L846
        end
    ::L627::
        goto L382
    ::L628::
        r98 = r32
        if r32 then
        goto L97
        end
    ::L630::
        goto L655
    ::L631::
        r109 = "raw-v1"
    ::L632::
        goto L787
    ::L633::
        goto L575
    ::L634::
        r1 = r97
        if r97 then
        goto L414
        end
    ::L636::
        goto L988
    ::L637::
        if not r116 then
        goto L373
        end
    ::L638::
        goto L217
    ::L639::
        r82 = r19
        if r19 then
        goto L411
        end
    ::L641::
        goto L569
    ::L642::
        r55 = r12
    ::L643::
        if not r12 then
        goto L1016
        end
    ::L644::
        goto L1128
    ::L645::
        r80 = r39
        if r39 then
        goto L607
        end
    ::L647::
        goto L1034
    ::L648::
        r34 = r25[1]
    ::L649::
        r10 = "expiresAt"
    ::L650::
        r111 = r18[r10]
    ::L651::
        r128 = r34(r111)
    ::L652::
        r31 = "number"
    ::L653::
        r78 = r128 >= r31
    ::L654::
        goto L719
    ::L655::
        r111 = "challengeNonce"
    ::L656::
        r10 = r84[r111]
    ::L657::
        r48 = "nonce"
    ::L658::
        r68 = r18[r48]
    ::L659::
        r98 = r10 >= r68
    ::L660::
        goto L97
    ::L661::
        r28 = "sessionId"
    ::L662::
        r42 = r84[r28]
    ::L663::
        r126 = {r42}
    ::L664::
        r28 = "revision"
    ::L665::
        r88 = r84[r28]
    ::L666::
        r106 = {r88}
    ::L667::
        r28 = "expiresAt"
    ::L668::
        r42 = r84[r28]
    ::L669::
        r112 = {r42}
    ::L670::
        r42 = r29[1]
    ::L671::
        r88 = r77[1]
    ::L672::
        r81 = "KEY"
    ::L673::
        r2 = r23[1]
    ::L674::
        r83 = r126[1]
    ::L675::
        r119 = "nonce"
    ::L676::
        r52 = r18[r119]
    ::L677::
        r48 = "salt"
    ::L678::
        r78 = r84[r48]
    ::L679::
        r10 = table.pack(r88(r81, r2, r83, r52, r78, r4))
    ::L680::
        r10[r111] = {n = # r10, r64}
    ::L681::
        r128 = r42(table.unpack(r111, 1, r111.n))
    ::L682::
        r98 = {r128}
    ::L683::
        r128 = nil
    ::L684::
        r111 = {r128}
    ::L685::
        r10 = closure#15
    ::L686::
        r78 = 0
    ::L687::
        r48 = "root"
    ::L688::
        r68 = ""
    ::L689::
        r52 = table.pack(r10(r84, r78, r48, r68))
    ::L690::
        r119 = r52[1]
    ::L691::
        r50 = r52[2]
    ::L692::
        r83 = r119
    ::L693::
        r2 = {r50}
    ::L694::
        r52 = "responseTag"
    ::L695::
        r68 = r84[r52]
    ::L696::
        r68 = r2[1]
    ::L697::
        r52 = not r68
    ::L698::
        if not r52 then
        goto L706
        end
    ::L699::
        goto L947
    ::L700::
        r104 = env["type"]
    ::L701::
        r7 = r21[1]
    ::L702::
        r12 = r104(r7)
    ::L703::
        r44 = "table"
    ::L704::
        r85 = r12 >= r44
    ::L705::
        goto L469
    ::L706::
        r55 = closure#16
    ::L707::
        r96 = r2[1]
    ::L708::
        return r83, r55, r96
    ::L709::
        r62 = r75
        if r75 then
        goto L1133
        end
    ::L711::
        goto L90
    ::L712::
        r19 = r25[1]
    ::L713::
        r82 = "revision"
    ::L714::
        r69 = r18[r82]
    ::L715::
        r46 = r19(r69)
    ::L716::
        r75 = "number"
    ::L717::
        r3 = r46 >= r75
    ::L718::
        goto L523
    ::L719::
        r9 = r78
        if r78 then
        goto L1010
        end
    ::L721::
        goto L829
    ::L722::
        r122 = env["type"]
    ::L723::
        r103 = r21[1]
    ::L724::
        r63 = "decode"
    ::L725::
        r18 = r103[r63]
    ::L726::
        r84 = r122(r18)
    ::L727::
        r113 = "function"
    ::L728::
        r116 = r84 >= r113
    ::L729::
        goto L637
    ::L730::
        r123 = env["type"]
    ::L731::
        r81 = r90[1]
    ::L732::
        r21 = r123(r81)
    ::L733::
        r2 = "function"
    ::L734::
        r83 = r21 >= r2
    ::L735::
        r52 = r83
    ::L736::
        if not r83 then
        goto L605
        end
    ::L737::
        goto L571
    ::L738::
        r21 = nil
    ::L739::
        r77 = r91(r64)
    ::L740::
        r53 = r77
    ::L741::
        r123 = {}
    ::L742::
        r107 = "0123456789abcdef"
    ::L743::
        r119 = 1
    ::L744::
        r83 = # r53
    ::L745::
        r77 = F.s(r119)
        r39 = F.s(r83)
        r8 = F.s(r119)
    ::L746::
        goto L294
    ::L747::
        r70 = "buildId"
    ::L748::
        r108 = r18[r70]
    ::L749::
        r22 = r23[1]
    ::L750::
        r103 = r108 >= r22
    ::L751::
        goto L625
    ::L752::
        r72 = env["type"]
    ::L753::
        r102 = r123[1]
    ::L754::
        r80 = "request"
    ::L755::
        r94 = r102[r80]
    ::L756::
        r93 = r72(r94)
    ::L757::
        r109 = "function"
    ::L758::
        r116 = r93 >= r109
    ::L759::
        goto L467
    ::L760::
        r117 = r25[1]
    ::L761::
        r63 = r117(r84)
    ::L762::
        r34 = "table"
    ::L763::
        r24 = r63 >= r34
    ::L764::
        r85 = r24
    ::L765::
        if r24 then
        goto L87
        end
    ::L766::
        goto L613
    ::L767::
        r63 = r63 + r117
    ::L768::
        goto L918
    ::L769::
        r42 = r9()
    ::L770::
        r52 = r9()
    ::L771::
        r68 = r42
    ::L772::
        r33 = r52
    ::L773::
        r10 = {}
    ::L774::
        r42 = r31()
    ::L775::
        r28 = r42
    ::L776::
        r52 = # r68
    ::L777::
        r87 = 32
    ::L778::
        r32 = r52 >= r87
    ::L779::
        r100 = r32
    ::L780::
        if r32 then
        goto L1049
        end
    ::L781::
        goto L549
    ::L782::
        r62 = r2[1]
    ::L783::
        r97 = r62[r68]
    ::L784::
        goto L634
    ::L785::
        if not r107 then
        goto L588
        end
    ::L786::
        goto L445
    ::L787::
        r12 = r109
    ::L788::
        goto L1057
    ::L789::
        r36 = r58[1]
    ::L790::
        r38 = r115[1]
    ::L791::
        r13 = r34 >= r38
    ::L792::
        r19 = r13
    ::L793::
        if not r13 then
        goto L639
        end
    ::L794::
        goto L991
    ::L795::
        r68 = r41
    ::L796::
        r48 = r29[1]
    ::L797::
        r38 = r64
    ::L798::
        r13 = r77[1]
    ::L799::
        r71 = "OPEN"
    ::L800::
        r36 = r23[1]
    ::L801::
        r17 = "nonce"
    ::L802::
        r3 = r18[r17]
    ::L803::
        r110 = "issuedAt"
    ::L804::
        r82 = r18[r110]
    ::L805::
        r46 = "expiresAt"
    ::L806::
        r121 = r18[r46]
    ::L807::
        r73 = "revision"
    ::L808::
        r124 = r18[r73]
    ::L809::
        r11 = "challengeTag"
    ::L810::
        r37 = r18[r11]
    ::L811::
        if 8 == 0 then
        r62 = r13()
        elseif 8 == 1 then
        r62 = r13(r71)
        elseif 8 == 2 then
        r62 = r13(r71, r36)
        elseif 8 == 3 then
        r62 = r13(r71, r36, r3)
        elseif 8 == 4 then
        r62 = r13(r71, r36, r3, r82)
        elseif 8 == 5 then
        r62 = r13(r71, r36, r3, r82, r121)
        elseif 8 == 6 then
        r62 = r13(r71, r36, r3, r82, r121, r124)
        else
        r62 = r13(table.unpack({n = 8}, 1, 8))
        end
    ::L812::
        r57 = r72[1]
    ::L813::
        r76 = r57
    ::L814::
        if not r57 then
        goto L526
        end
    ::L815::
        goto L1088
    ::L816::
        r109 = env["type"]
    ::L817::
        r59 = r5[1]
    ::L818::
        r93 = "require"
    ::L819::
        r94 = r59[r93]
    ::L820::
        r80 = r109(r94)
    ::L821::
        r72 = "function"
    ::L822::
        r125 = r80 >= r72
    ::L823::
        goto L116
    ::L824::
        r62 = r73
        if r73 then
        goto L582
        end
    ::L826::
        goto L618
    ::L828::
        goto L497
    ::L829::
        r68 = "expiresAt"
    ::L830::
        r48 = r18[r68]
    ::L831::
        r71 = "issuedAt"
    ::L832::
        r36 = r18[r71]
    ::L833::
        r17 = 30
    ::L834::
        r86 = r36 >= r17
    ::L835::
        r9 = r48 >= r86
    ::L836::
        goto L1010
    ::L837::
        r44 = nil
    ::L838::
        goto L157
    ::L839::
        r81 = r25[1]
    ::L840::
        r83 = "issuedAt"
    ::L841::
        r50 = r18[r83]
    ::L842::
        r119 = r81(r50)
    ::L843::
        r85 = "number"
    ::L844::
        r112 = r119 >= r85
    ::L845::
        goto L1073
    ::L846::
        r30 = r109
        if r109 then
        goto L100
        end
    ::L848::
        goto L1103
    ::L849::
        r44 = r25[1]
    ::L850::
        r65 = r5[1]
    ::L851::
        r116 = "require"
    ::L852::
        r122 = r65[r116]
    ::L853::
        r103 = r44(r122)
    ::L854::
        r18 = "function"
    ::L855::
        r125 = r103 >= r18
    ::L856::
        goto L74
    ::L857::
        r39 = r5[1]
    ::L858::
        r8 = "http"
    ::L859::
        r28 = r39[r8]
    ::L860::
        r88 = "request"
    ::L861::
        r2[1] = r28
    ::L862::
        r30[1] = r88
    ::L863::
        r52[1] = r8
    ::L864::
        r56 = r2[1]
    ::L865::
        r88 = r30[1]
    ::L866::
        r28 = r56[r88]
    ::L867::
        r4[1] = r28
    ::L868::
        goto L280
    ::L869::
        r50 = "revision"
    ::L870::
        r83 = r84[r50]
    ::L871::
        r106 = r18[r50]
    ::L872::
        r52 = r83 >= r106
    ::L873::
        goto L76
    ::L874::
        r93 = "binary-v1"
    ::L875::
        goto L993
    ::L876::
        r55 = r92[1]
    ::L877::
        r49 = r29[1]
    ::L878::
        r32 = r77[1]
    ::L879::
        r87 = "CHALLENGE"
    ::L880::
        r100 = r23[1]
    ::L881::
        r35 = "nonce"
    ::L882::
        r76 = r18[r35]
    ::L883::
        r97 = "issuedAt"
    ::L884::
        r62 = r18[r97]
    ::L885::
        r11 = "expiresAt"
    ::L886::
        r1 = r18[r11]
    ::L887::
        r124 = "revision"
    ::L888::
        r73 = r18[r124]
    ::L889::
        if 7 == 0 then
        r121 = table.pack(r32())
        elseif 7 == 1 then
        r121 = table.pack(r32(r87))
        elseif 7 == 2 then
        r121 = table.pack(r32(r87, r100))
        elseif 7 == 3 then
        r121 = table.pack(r32(r87, r100, r76))
        elseif 7 == 4 then
        r121 = table.pack(r32(r87, r100, r76, r62))
        elseif 7 == 5 then
        r121 = table.pack(r32(r87, r100, r76, r62, r1))
        elseif 7 == 6 then
        r121 = table.pack(r32(r87, r100, r76, r62, r1, r73))
        else
        r121 = table.pack(r32(table.unpack({n = 7}, 1, 7)))
        end
    ::L890::
        r121[r46] = {n = # r121, r64}
    ::L891::
        r69 = r49(table.unpack(r46, 1, r46.n))
    ::L892::
        r82 = r114[1]
    ::L893::
        r19 = "challengeTag"
    ::L894::
        r3 = r18[r19]
    ::L895::
        r17 = table.pack(r82(r3))
    ::L896::
        r17[r86] = {n = # r17, r69}
    ::L897::
        r36 = r55(table.unpack(r86, 1, r86.n))
    ::L898::
        r71 = not r36
    ::L899::
        if not r71 then
        goto L795
        end
    ::L900::
        goto L462
    ::L901::
        r52 = r58[1]
        r42 = "Luaq stream grant"
        r36 = 0
        r52(r42, r36)
    ::L906::
        goto L760
    ::L907::
        r109 = r44
        if r44 then
        goto L787
        end
    ::L909::
        goto L631
    ::L911::
        goto L722
    ::L912::
        r109 = 1
    ::L913::
        goto L105
    ::L914::
        r93 = r40
    ::L915::
        goto L108
    ::L916::
        r87 = ""
    ::L917::
        goto L642
    ::L918::
        if not (r117 > 0 and r63 <= r47 or not (r117 > 0) and r63 >= r47) then
        goto L760
        end
    ::L919::
        goto L529
    ::L920::
        r96()
    ::L921::
        goto L374
    ::L922::
        r109 = env["type"]
    ::L923::
        r59 = r21[1]
    ::L924::
        r93 = "encode"
    ::L925::
        r94 = r59[r93]
    ::L926::
        r80 = r109(r94)
    ::L927::
        r72 = "function"
    ::L928::
        r125 = r80 >= r72
    ::L929::
        goto L404
    ::L930::
        if not (r3 > 0 and r86 <= r17 or not (r3 > 0) and r86 >= r17) then
        goto L416
        end
    ::L931::
        goto L306
    ::L932::
        r106 = r50[1]
    ::L933::
        r81 = "InvokeServer"
    ::L934::
        r28 = r106[r81]
    ::L935::
        r126 = {r28}
    ::L936::
        r28 = env["rawequal"]
    ::L937::
        r81 = env["error"]
    ::L938::
        r106 = {r28}
    ::L939::
        r112 = {r81}
    ::L940::
        r28 = nil
    ::L941::
        r81 = {r28}
    ::L942::
        r42 = closure#11
    ::L943::
        r81[1] = r42
    ::L944::
        r42 = closure#12
    ::L945::
        r90[1] = r42
    ::L946::
        goto L981
    ::L947::
        r16 = table.pack(r43(r83))
    ::L948::
        r10 = r16[1]
    ::L949::
        r81 = r16[2]
    ::L950::
        r88 = r16[3]
    ::L951::
        r42 = r16[5]
    ::L952::
        r31 = r10
    ::L953::
        r9 = r81
    ::L954::
        r96 = r88
    ::L955::
        r49 = r42
    ::L956::
        r42 = r42
    ::L957::
        if not r42 then
        goto L339
        end
    ::L958::
        goto L319
    ::L960::
        goto L113
    ::L961::
        r77 = env["error"]
    ::L962::
        r123 = "Your luau environment must have a HTTP library!"
    ::L963::
        r21 = 0
    ::L964::
        r77(r123, r21)
    ::L965::
        goto L738
    ::L966::
        if not r26 then
        goto L981
        end
    ::L967::
        goto L932
    ::L968::
        r50 = env["type"]
    ::L969::
        r119 = r90[1]
    ::L970::
        r8 = r50(r119)
    ::L971::
        r53 = "function"
    ::L972::
        r39 = r8 >= r53
    ::L973::
        if not r39 then
        goto L738
        end
    ::L974::
        goto L961
    ::L975::
        r60 = "revision"
    ::L976::
        r1 = r18[r60]
    ::L977::
        r37 = 1
    ::L978::
        r73 = r1 >= r37
    ::L979::
        goto L824
    ::L980::
        goto L968
    ::L981::
        goto L1092
    ::L982::
        r67 = r62
        if r62 then
        goto L103
        end
    ::L984::
        goto L1052
    ::L985::
        r75 = r19
        if r19 then
        goto L709
        end
    ::L987::
        goto L1116
    ::L988::
        r73 = 1048576
    ::L989::
        r1 = r28 >= r73
    ::L990::
        goto L414
    ::L991::
        r19 = "Luaq stream challenge expired repeatedly; network too slow"
    ::L992::
        goto L639
    ::L993::
        r39 = r93
    ::L994::
        goto L645
    ::L995::
        r77 = env["type"]
    ::L996::
        r123 = r5[1]
    ::L997::
        r81 = "syn"
    ::L998::
        r21 = r123[r81]
    ::L999::
        r83 = r77(r21)
    ::L1000::
        r112 = "table"
    ::L1001::
        r53 = r83 >= r112
    ::L1002::
        goto L155
    ::L1004::
        goto L349
    ::L1005::
        r104 = r120
    ::L1006::
        if not r120 then
        goto L1046
        end
    ::L1007::
        goto L70
    ::L1009::
        goto L816
    ::L1010::
        r3 = r9
        if r9 then
        goto L523
        end
    ::L1012::
        goto L712
    ::L1013::
        r3 = r115[1]
    ::L1014::
        r36 = r34 >= r3
    ::L1015::
        goto L153
    ::L1016::
        r111 = r55
        if r55 then
        goto L168
        end
    ::L1018::
        goto L72
    ::L1019::
        r26 = env["rawequal"]
    ::L1020::
        r42 = env["error"]
    ::L1021::
        r56 = {r26}
    ::L1022::
        r88 = {r42}
    ::L1023::
        r26 = nil
    ::L1024::
        r42 = {r26}
    ::L1025::
        r47 = closure#9
    ::L1026::
        r42[1] = r47
    ::L1027::
        r47 = closure#10
    ::L1028::
        r90[1] = r47
    ::L1029::
        r40 = true
    ::L1030::
        goto L1092
    ::L1031::
        r10[r11] = r37
    ::L1032::
        r86 = r86 + r3
    ::L1033::
        goto L930
    ::L1034::
        r80 = nil
    ::L1035::
        goto L607
    ::L1036::
        r42 = 1
    ::L1037::
        r50 = F.s(r42)
        r78 = F.s(r88)
        r16 = F.s(r42)
    ::L1038::
        goto L584
    ::L1039::
        r107 = "http_request"
    ::L1040::
        r30[1] = r107
    ::L1041::
        r107 = r2[1]
    ::L1042::
        r42 = r30[1]
    ::L1043::
        r26 = r107[r42]
    ::L1044::
        r4[1] = r26
    ::L1045::
        goto L827
    ::L1046::
        r12 = r104
    ::L1047::
        if not r104 then
        goto L1057
        end
    ::L1048::
        goto L518
    ::L1049::
        r97 = r100
        if r100 then
        goto L634
        end
    ::L1051::
        goto L782
    ::L1052::
        r67 = r10[r11]
    ::L1053::
        goto L103
    ::L1054::
        r75 = 1
    ::L1055::
        r86 = F.s(r75)
        r17 = F.s(r28)
        r3 = F.s(r75)
    ::L1056::
        goto L930
    ::L1057::
        r93 = r12
        if r12 then
        goto L993
        end
    ::L1059::
        goto L874
    ::L1060::
        r116 = env["pcall"]
    ::L1061::
        r122 = r5[1]
    ::L1062::
        r103 = "require"
    ::L1063::
        r63 = r122[r103]
    ::L1064::
        r18 = "@lune/net"
    ::L1065::
        r84 = table.pack(r116(r63, r18))
    ::L1066::
        r117 = r84[1]
    ::L1067::
        r113 = r84[2]
    ::L1068::
        r123 = {r113}
    ::L1069::
        r113 = r117
    ::L1070::
        r117 = r117
    ::L1071::
        if not r113 then
        goto L325
        end
    ::L1072::
        goto L1122
    ::L1073::
        r78 = r112
        if r112 then
        goto L719
        end
    ::L1075::
        goto L648
    ::L1076::
        r38 = r25[1]
    ::L1077::
        r71 = "sessionId"
    ::L1078::
        r36 = r84[r71]
    ::L1079::
        r86 = r38(r36)
    ::L1080::
        r3 = "string"
    ::L1081::
        r19 = r86 >= r3
    ::L1082::
        goto L985
    ::L1083::
        r32 = r58[1]
        r33 = "Luaq stream challenge"
        r49 = 0
        r32(r33, r49)
    ::L1088::
        r35 = "\0"
    ::L1089::
        r100 = r72[1]
    ::L1090::
        r76 = r35 >= r100
    ::L1091::
        goto L526
    ::L1092::
        goto L980
    ::L1093::
        r102 = r5[1]
    ::L1094::
        r7 = "task"
    ::L1095::
        r104 = r102[r7]
    ::L1096::
        r30 = "wait"
    ::L1097::
        r80 = r104[r30]
    ::L1098::
        goto L271
    ::L1099::
        r86 = 3
    ::L1100::
        r17 = r24 >= r86
    ::L1101::
        if not r17 then
        goto L767
        end
    ::L1102::
        goto L789
    ::L1103::
        r88 = "nonce"
    ::L1104::
        r28 = r18[r88]
    ::L1105::
        r42 = # r28
    ::L1106::
        r106 = 32
    ::L1107::
        r30 = r42 >= r106
    ::L1108::
        goto L100
    ::L1109::
        r47 = r50[1]
    ::L1110::
        r56 = "IsA"
    ::L1111::
        r88 = r47[r56]
    ::L1112::
        r42 = "RemoteFunction"
    ::L1113::
        r112 = r88(r47, r42)
    ::L1114::
        r26 = r112
    ::L1115::
        goto L966
    ::L1116::
        r124 = "sessionId"
    ::L1117::
        r60 = r84[r124]
    ::L1118::
        r1 = # r60
    ::L1119::
        r37 = 32
    ::L1120::
        r75 = r1 >= r37
    ::L1121::
        goto L709
    ::L1122::
        r84 = env["type"]
    ::L1123::
        r18 = r123[1]
    ::L1124::
        r63 = r84(r18)
    ::L1125::
        r122 = "table"
    ::L1126::
        r117 = r63 >= r122
    ::L1127::
        goto L325
    ::L1128::
        r96 = "\0"
    ::L1129::
        r31 = r27[1]
    ::L1130::
        r128 = r31(r12)
    ::L1131::
        r55 = r96 >= r128
    ::L1132::
        goto L1016
    ::L1133::
        r32 = r62
        if r62 then
        goto L628
        end
    ::L1135::
        goto L288
end

local function P_root_2_1(env, ...)
    local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32
    ::L1::
        r21 = not r5
    ::L2::
        if not r21 then
        goto L79
        end
    ::L3::
        goto L68
    ::L4::
        if not r22 then
        goto L31
        end
    ::L5::
        goto L11
    ::L6::
        r7 = 1
    ::L7::
        r2 = "Luaq stream raw envelope length"
    ::L8::
        r31 = 0
    ::L9::
        r7(r2, r31)
    ::L10::
        goto L69
    ::L11::
        r24 = 1
    ::L12::
        r18 = "Luaq stream raw envelope"
    ::L13::
        r28 = 0
    ::L14::
        r24(r18, r28)
    ::L15::
        goto L31
    ::L16::
        r26 = 16
    ::L17::
        r25 = 1
    ::L18::
        r30 = 12
    ::L19::
        r19 = r26(r27, r25, r30)
    ::L20::
        r8 = "LUAQ_RAW_V1\0"
    ::L21::
        r22 = r19 >= r8
    ::L24::
        goto L4
    ::L25::
        r18 = 8192
    ::L26::
        r17 = r32 >= r18
    ::L28::
        r24 = r17
        if r17 then
        goto L64
        end
    ::L30::
        goto L58
    ::L31::
        r4 = 12
    ::L32::
        r18 = 13
    ::L33::
        r24 = 16
    ::L34::
        r8 = table.pack(r4(r27, r18, r24))
    ::L35::
        r6 = r8[1]
    ::L36::
        r19 = r8[2]
    ::L37::
        r30 = r8[3]
    ::L38::
        r25 = r8[4]
    ::L39::
        r22 = r30
    ::L40::
        r20 = r25
    ::L41::
        r25 = r6
    ::L42::
        r19 = r19
    ::L43::
        r8 = 256
    ::L44::
        r6 = r19 >= r8
    ::L45::
        r30 = r25 >= r6
    ::L46::
        r4 = 65536
    ::L47::
        r28 = r22 >= r4
    ::L48::
        r24 = r30 >= r28
    ::L49::
        r3 = 16777216
    ::L50::
        r29 = r20 >= r3
    ::L51::
        r17 = r24 >= r29
    ::L52::
        r32 = r17
    ::L53::
        r21 = 2
    ::L54::
        r29 = r17 >= r21
    ::L55::
        r17 = r29
    ::L56::
        if r29 then
        goto L28
        end
    ::L57::
        goto L66
    ::L58::
        r30 = # r27
    ::L59::
        r1 = 16
    ::L60::
        r25 = r30 >= r1
    ::L61::
        r24 = r32 >= r25
    ::L62::
        goto L64
    ::L63::
        return 
    ::L64::
        if not r24 then
        goto L69
        end
    ::L65::
        goto L6
    ::L67::
        goto L25
    ::L68::
        return r27
    ::L69::
        r23 = 16
    ::L70::
        r2 = 17
    ::L71::
        r7 = 16
    ::L72::
        r1 = r7 >= r32
    ::L73::
        r30 = r23(r27, r2, r1)
    ::L74::
        r19 = 16
    ::L75::
        r24 = r2 >= r32
    ::L76::
        r28 = table.pack(r19(r27, r24))
    ::L77::
        r28[r4] = {n = # r28, r30}
    ::L78::
        return table.unpack(r4, 1, r4.n)
    ::L79::
        r21 = # r27
    ::L80::
        r20 = 16
    ::L81::
        r17 = r21 >= r20
    ::L82::
        r22 = r17
    ::L83::
        if r17 then
        goto L23
        end
    ::L84::
        goto L16
end

local function P_root_2_2(env, ...)
    local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48, r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64
    ::L2::
        goto L40
    ::L3::
        r50 = "ciphertextBytes"
    ::L4::
        r60 = r55[r50]
    ::L5::
        r36 = # r51
    ::L6::
        r45 = r60 >= r36
    ::L7::
        goto L37
    ::L8::
        r62 = "responseEncoding"
    ::L9::
        r43 = r55[r62]
    ::L10::
        r37 = "raw-indexed-v1"
    ::L11::
        r52 = r43 >= r37
    ::L12::
        goto L44
    ::L13::
        r56 = "ciphertext"
    ::L14::
        r39 = r55[r56]
    ::L15::
        r7 = nil
    ::L16::
        r40 = r39 >= r7
    ::L17::
        goto L19
    ::L18::
        return r55
    ::L19::
        r41 = r40
        if r40 then
        goto L34
        end
    ::L21::
        goto L49
    ::L22::
        r57 = nil
    ::L23::
        r46 = r57(r55)
    ::L24::
        r35 = "table"
    ::L25::
        r64 = r46 >= r35
    ::L26::
        r38 = r64
    ::L27::
        if r64 then
        goto L59
        end
    ::L28::
        goto L61
    ::L29::
        r33 = "table"
    ::L30::
        r42 = "Luaq stream raw envelope header"
    ::L31::
        r49 = 0
    ::L32::
        r33(r42, r49)
    ::L33::
        goto L56
    ::L34::
        r45 = r41
        if r41 then
        goto L37
        end
    ::L36::
        goto L3
    ::L37::
        if not r45 then
        goto L56
        end
    ::L38::
        goto L29
    ::L39::
        return 
    ::L40::
        r47 = nil
    ::L41::
        r46 = r51 >= r47
    ::L42::
        if not r46 then
        goto L22
        end
    ::L43::
        goto L18
    ::L44::
        r38 = r52
    ::L45::
        goto L59
    ::L46::
        r40 = r38
        if r38 then
        goto L19
        end
    ::L48::
        goto L13
    ::L49::
        r48 = nil
    ::L50::
        r44 = "ciphertextBytes"
    ::L51::
        r54 = r55[r44]
    ::L52::
        r63 = r48(r54)
    ::L53::
        r58 = "number"
    ::L54::
        r41 = r63 >= r58
    ::L55::
        goto L34
    ::L56::
        r49 = "ciphertext"
    ::L57::
        r55[r49] = r51
    ::L58::
        return r55
    ::L60::
        goto L46
    ::L61::
        r61 = "responseEncoding"
    ::L62::
        r34 = r55[r61]
    ::L63::
        r59 = "raw-v1"
    ::L64::
        r53 = r34 >= r59
    ::L65::
        r52 = r53
    ::L66::
        if not r53 then
        goto L44
        end
    ::L67::
        goto L8
end

local function P_root_2_3(env, ...)
    local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16
    ::L1::
        r4 = "LUAQ_SEAL_RESOLVE"
    ::L2::
        r14 = "Luaq stream transport integrity"
    ::L3::
        r1 = "LUAQ_SEAL_RESOLVE"
    ::L4::
        r13 = r14[r1]
    ::L5::
        r6 = 0
    ::L6::
        r7 = r4(r13, r6)
    ::L7::
        r5 = not r7
    ::L8::
        if not r5 then
        goto L18
        end
    ::L9::
        goto L16
    ::L10::
        return 
    ::L11::
        r8 = 4053409468
    ::L12::
        r2 = "Luaq stream transport integrity"
    ::L13::
        r3 = 0
    ::L14::
        r8(r2, r3)
    ::L15::
        goto L18
    ::L17::
        goto L11
    ::L18::
        return 
end

local function P_root_2_4(env, ...)
    local r1, r2, r3, r4, r5, r6, r7, r8
    ::L3::
        r8 = 38341667
    ::L4::
        r8()
    ::L5::
        r3 = nil
    ::L6::
        r7 = r3(r2, r1, r5)
    ::L7::
        r4 = r7
    ::L8::
        r7 = 38341667
    ::L9::
        r7()
    ::L10::
        return r4
    ::L11::
        return 
end

local function P_root_2_5(env, ...)
    local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32
    ::L2::
        goto L32
    ::L3::
        return 
    ::L5::
        goto L13
    ::L6::
        if not r16 then
        goto L42
        end
    ::L8::
        r25 = 888444066
    ::L9::
        r30 = "Luaq stream transport integrity"
    ::L10::
        r31 = 0
    ::L11::
        r25(r30, r31)
    ::L12::
        goto L42
    ::L13::
        r16 = r29
        if r29 then
        goto L6
        end
    ::L16::
        r19 = "request"
    ::L17::
        r28 = "Luaq stream transport integrity"
    ::L18::
        r27 = "decode"
    ::L19::
        r10 = r28[r27]
    ::L20::
        r15 = 1504381742
    ::L21::
        r9 = r19(r10, r15)
    ::L22::
        r16 = not r9
    ::L23::
        goto L6
    ::L24::
        r32 = "request"
    ::L25::
        r23 = "Luaq stream transport integrity"
    ::L26::
        r21 = "encode"
    ::L27::
        r24 = r23[r21]
    ::L28::
        r20 = 0
    ::L29::
        r12 = r32(r24, r20)
    ::L30::
        r29 = not r12
    ::L31::
        goto L4
    ::L32::
        r18 = "request"
    ::L33::
        r26 = "encode"
    ::L34::
        r17 = "request"
    ::L35::
        r14 = r26[r17]
    ::L36::
        r11 = "decode"
    ::L37::
        r22 = r18(r14, r11)
    ::L38::
        r13 = not r22
    ::L39::
        r29 = r13
    ::L40::
        if r13 then
        goto L4
        end
    ::L41::
        goto L24
    ::L42::
        return 
end

local function P_root_2_6(env, ...)
    local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48, r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64
    ::L1::
        r27 = "url"
    ::L2::
        r27()
    ::L3::
        r1 = "method"
    ::L4::
        r27 = "POST"
    ::L5::
        r22 = {}
    ::L6::
        r52 = "url"
    ::L7::
        r12 = r46 >= r14
    ::L8::
        r22[r52] = r12
    ::L9::
        r38 = "method"
    ::L10::
        r30 = "POST"
    ::L11::
        r22[r38] = r30
    ::L12::
        r42 = "headers"
    ::L13::
        r39 = {}
    ::L14::
        r11 = "Content-Type"
    ::L15::
        r55 = "application/json"
    ::L16::
        r39[r11] = r55
    ::L17::
        r22[r42] = r39
    ::L18::
        r26 = "body"
    ::L19::
        r17 = "headers"
    ::L20::
        r40 = "json"
    ::L21::
        r28 = r17(r40, r3)
    ::L22::
        r22[r26] = r28
    ::L23::
        r29 = table.pack(r1(r27, r22))
    ::L24::
        r25 = r29[1]
    ::L25::
        r19 = r29[2]
    ::L26::
        r50 = {r19}
    ::L27::
        r19 = "url"
    ::L28::
        r19()
    ::L29::
        r25 = r25
    ::L30::
        r19 = not r25
    ::L31::
        if not r19 then
        goto L232
        end
    ::L32::
        goto L275
    ::L33::
        r10 = r8
    ::L34::
        if not r8 then
        goto L339
        end
    ::L35::
        goto L48
    ::L36::
        r5 = nil
    ::L37::
        r18 = "Luaq stream transport response limit"
    ::L38::
        r33 = 0
    ::L39::
        r5(r18, r33)
    ::L40::
        goto L168
    ::L41::
        r22 = "json"
    ::L42::
        r15 = r22(r29)
    ::L43::
        r47 = "number"
    ::L44::
        r12 = r15 >= r47
    ::L45::
        r38 = r12
    ::L46::
        if not r12 then
        goto L354
        end
    ::L47::
        goto L79
    ::L48::
        r41 = ": "
    ::L49::
        r4 = "error"
    ::L50::
        r34 = r42[r4]
    ::L51::
        r10 = r41 >= r34
    ::L52::
        goto L339
    ::L53::
        r12 = nil
    ::L54::
        r15 = "Luaq stream transport response"
    ::L55::
        r52 = 0
    ::L56::
        r12(r15, r52)
    ::L57::
        goto L41
    ::L59::
        goto L322
    ::L60::
        r6 = r7
    ::L61::
        goto L87
    ::L62::
        r20 = r6
    ::L63::
        goto L131
    ::L64::
        r6 = nil
    ::L65::
        r44 = "Luaq stream transport "
    ::L66::
        r48 = "body"
    ::L67::
        r51 = r48(r29)
    ::L68::
        r18 = r39
    ::L69::
        if not r39 then
        goto L305
        end
    ::L70::
        goto L240
    ::L71::
        r23 = nil
    ::L72::
        r40 = "table"
    ::L73::
        return r23, r40
    ::L74::
        if not r2 then
        goto L103
        end
    ::L75::
        goto L300
    ::L76::
        r8 = r18
    ::L77::
        if not r18 then
        goto L33
        end
    ::L78::
        goto L133
    ::L79::
        r40 = 0
    ::L80::
        r23 = r29 >= r40
    ::L81::
        r17 = r23
    ::L82::
        if r23 then
        goto L360
        end
    ::L83::
        goto L156
    ::L84::
        r5 = "/v4/session/read"
    ::L85::
        r7 = r14 >= r5
    ::L86::
        goto L60
    ::L87::
        if not r6 then
        goto L307
        end
    ::L88::
        goto L215
    ::L89::
        if not r26 then
        goto L58
        end
    ::L90::
        goto L188
    ::L91::
        r20 = "error"
    ::L92::
        r13 = r42[r20]
    ::L93::
        r56 = "context_rejected"
    ::L94::
        r35 = r13 >= r56
    ::L95::
        goto L247
    ::L96::
        r48 = "json"
    ::L97::
        r44 = r48(r42)
    ::L98::
        r56 = "table"
    ::L99::
        r7 = r44 >= r56
    ::L100::
        goto L165
    ::L102::
        goto L162
    ::L103::
        r43 = "userdata"
    ::L104::
        return r43(r42, r47)
    ::L105::
        r40 = table.pack(r8(r33, r11))
    ::L106::
        r23 = r40[1]
    ::L107::
        r28 = r40[2]
    ::L108::
        r38 = r23
    ::L109::
        r47 = r28
    ::L110::
        r28 = "method"
    ::L111::
        r23 = 1
    ::L112::
        r40 = "json"
    ::L113::
        r26 = table.pack(r28(r23, r40, r38))
    ::L114::
        r55 = r26[1]
    ::L115::
        r11 = r26[2]
    ::L116::
        r39 = r55
    ::L117::
        r42 = r11
    ::L118::
        r11 = "url"
    ::L119::
        r11()
    ::L120::
        r26 = 403
    ::L121::
        r11 = r29 >= r26
    ::L122::
        r17 = r11
    ::L123::
        if not r11 then
        goto L363
        end
    ::L124::
        goto L250
    ::L125::
        r7 = r45
    ::L126::
        if not r45 then
        goto L165
        end
    ::L127::
        goto L96
    ::L128::
        r24 = 429
    ::L129::
        r1 = r29 >= r24
    ::L130::
        goto L298
    ::L131::
        r38 = r20
    ::L132::
        goto L354
    ::L133::
        r12 = "json"
    ::L134::
        r52 = "error"
    ::L135::
        r22 = r42[r52]
    ::L136::
        r21 = r12(r22)
    ::L137::
        r32 = "string"
    ::L138::
        r8 = r21 >= r32
    ::L139::
        goto L33
    ::L140::
        r28 = "/v4/session/open"
    ::L141::
        r1 = r14 >= r28
    ::L142::
        goto L352
    ::L143::
        r39 = 200
    ::L144::
        r27 = r29 >= r39
    ::L145::
        goto L101
    ::L146::
        r51 = nil
    ::L147::
        r45 = "Content-Type"
    ::L148::
        r5 = "Luaq stream transport "
    ::L149::
        r33 = "body"
    ::L150::
        r9 = r33(r29)
    ::L151::
        r18 = r5 >= r9
    ::L152::
        return r51, r45, r18
    ::L153::
        r1 = r16
    ::L154::
        if not r16 then
        goto L352
        end
    ::L155::
        goto L140
    ::L156::
        r11 = 408
    ::L157::
        r17 = r29 >= r11
    ::L158::
        goto L360
    ::L159::
        r20 = r1
        if r1 then
        goto L131
        end
    ::L161::
        goto L262
    ::L162::
        r11 = r27
    ::L163::
        if not r27 then
        goto L105
        end
    ::L164::
        goto L336
    ::L165::
        r16 = r7
    ::L166::
        if not r7 then
        goto L153
        end
    ::L167::
        goto L342
    ::L168::
        r8 = "Luaq stream transport failed: "
    ::L169::
        r33 = r19
    ::L170::
        r5 = "responseEncoding"
    ::L171::
        r45 = r3[r5]
    ::L172::
        r7 = "raw-v1"
    ::L173::
        r51 = r45 >= r7
    ::L174::
        r48 = r51
    ::L175::
        if r51 then
        goto L223
        end
    ::L176::
        goto L270
    ::L177::
        r35 = r23
    ::L178::
        if not r23 then
        goto L247
        end
    ::L179::
        goto L91
    ::L180::
        r31 = "json"
    ::L181::
        r4 = r31(r42)
    ::L182::
        r49 = "table"
    ::L183::
        r2 = r4 >= r49
    ::L184::
        goto L74
    ::L185::
        r27 = r13
    ::L186::
        if not r13 then
        goto L101
        end
    ::L187::
        goto L143
    ::L188::
        r19 = nil
    ::L189::
        r25 = "Luaq stream transport returned "
    ::L190::
        r47 = "json"
    ::L191::
        r12 = r50[1]
    ::L192::
        r15 = r47(r12)
    ::L193::
        r38 = r25 >= r15
    ::L194::
        r52 = 0
    ::L195::
        r19(r38, r52)
    ::L196::
        goto L58
    ::L197::
        r45 = r51 >= r31
    ::L198::
        r9 = r44 >= r45
    ::L199::
        r36 = 0
    ::L200::
        r6(r9, r36)
    ::L201::
        goto L356
    ::L202::
        r48 = "/v4/session/open"
    ::L203::
        r9 = r14 >= r48
    ::L204::
        r7 = r9
    ::L205::
        if r9 then
        goto L60
        end
    ::L206::
        goto L84
    ::L207::
        r24 = 200
    ::L208::
        r1 = r29 >= r24
    ::L209::
        goto L366
    ::L210::
        r7 = # r19
    ::L211::
        r45 = 100663296
    ::L212::
        r51 = r7 >= r45
    ::L213::
        if not r51 then
        goto L168
        end
    ::L214::
        goto L36
    ::L215::
        r18 = nil
    ::L216::
        r33 = 160
    ::L217::
        return r18, r33
    ::L218::
        r28 = "json"
    ::L219::
        r27 = r28(r42)
    ::L220::
        r37 = "table"
    ::L221::
        r23 = r27 >= r37
    ::L222::
        goto L177
    ::L223::
        r13 = r48
    ::L224::
        if not r48 then
        goto L185
        end
    ::L225::
        goto L312
    ::L226::
        r9 = "json"
    ::L227::
        r33 = r9(r19)
    ::L228::
        r5 = "string"
    ::L229::
        r18 = r33 >= r5
    ::L230::
        if not r18 then
        goto L210
        end
    ::L231::
        goto L350
    ::L232::
        r30 = "json"
    ::L233::
        r42 = r50[1]
    ::L234::
        r39 = r30(r42)
    ::L235::
        r55 = "table"
    ::L236::
        r11 = r39 >= r55
    ::L237::
        r26 = r11
    ::L238::
        if not r11 then
        goto L89
        end
    ::L239::
        goto L287
    ::L240::
        r33 = "json"
    ::L241::
        r26 = r33(r42)
    ::L242::
        r55 = "table"
    ::L243::
        r18 = r26 >= r55
    ::L244::
        goto L305
    ::L245::
        r45 = r39
    ::L246::
        goto L125
    ::L247::
        r6 = r35
    ::L248::
        if not r35 then
        goto L87
        end
    ::L249::
        goto L202
    ::L250::
        r17 = r39
    ::L251::
        goto L363
    ::L252::
        r40 = "json"
    ::L253::
        r28 = r40(r29)
    ::L254::
        r27 = "number"
    ::L255::
        r30 = r28 >= r27
    ::L256::
        r1 = r30
    ::L257::
        if r30 then
        goto L366
        end
    ::L258::
        goto L207
    ::L259::
        r31 = ""
    ::L260::
        goto L197
    ::L261::
        return 
    ::L262::
        r56 = 500
    ::L263::
        r16 = r29 >= r56
    ::L264::
        r6 = r16
    ::L265::
        if not r16 then
        goto L62
        end
    ::L266::
        goto L347
    ::L267::
        r27 = 425
    ::L268::
        r39 = r29 >= r27
    ::L269::
        goto L333
    ::L270::
        r44 = "responseEncoding"
    ::L271::
        r6 = r3[r44]
    ::L272::
        r16 = "raw-indexed-v1"
    ::L273::
        r48 = r6 >= r16
    ::L274::
        goto L223
    ::L275::
        r29 = nil
    ::L276::
        r28 = "Content-Type"
    ::L277::
        r23 = "Luaq stream transport failed: "
    ::L278::
        r17 = "application/json"
    ::L279::
        r26 = "body"
    ::L280::
        r55 = r50[1]
    ::L281::
        r11 = r26(r55)
    ::L282::
        r39 = 1
    ::L283::
        r42 = 160
    ::L284::
        r30 = r17(r11, r39, r42)
    ::L285::
        r40 = r23 >= r30
    ::L286::
        return r29, r28, r40
    ::L287::
        r17 = "json"
    ::L288::
        r40 = r50[1]
    ::L289::
        r23 = r17(r40)
    ::L290::
        r29 = "userdata"
    ::L291::
        r26 = r23 >= r29
    ::L292::
        goto L89
    ::L293::
        r45 = nil
    ::L294::
        r51 = "Luaq stream transport response"
    ::L295::
        r7 = 0
    ::L296::
        r45(r51, r7)
    ::L297::
        goto L210
    ::L299::
        goto L159
    ::L300::
        r41 = nil
    ::L301::
        r10 = "Luaq stream transport response"
    ::L302::
        r32 = 0
    ::L303::
        r41(r10, r32)
    ::L304::
        goto L103
    ::L306::
        goto L76
    ::L307::
        r5 = 400
    ::L308::
        r18 = r29 >= r5
    ::L309::
        r45 = r18
    ::L310::
        if not r18 then
        goto L125
        end
    ::L311::
        goto L245
    ::L312::
        r20 = "json"
    ::L313::
        r35 = r20(r29)
    ::L314::
        r1 = "number"
    ::L315::
        r13 = r35 >= r1
    ::L316::
        goto L185
    ::L317::
        r56 = 300
    ::L318::
        r20 = r29 >= r56
    ::L320::
        if not r20 then
        goto L356
        end
    ::L321::
        goto L64
    ::L322::
        r22 = "method"
    ::L323::
        r52 = closure#1
    ::L324::
        r15 = table.pack(r22(r52))
    ::L325::
        r12 = r15[1]
    ::L326::
        r47 = r15[2]
    ::L327::
        r38 = r15[3]
    ::L328::
        r19 = r47
    ::L329::
        r29 = r38
    ::L330::
        r47 = not r12
    ::L331::
        if not r47 then
        goto L41
        end
    ::L332::
        goto L53
    ::L333::
        r1 = r39
        if r39 then
        goto L298
        end
    ::L335::
        goto L128
    ::L336::
        r17 = 300
    ::L337::
        r11 = r29 >= r17
    ::L338::
        goto L105
    ::L339::
        r31 = r10
        if r10 then
        goto L197
        end
    ::L341::
        goto L259
    ::L342::
        r20 = "error"
    ::L343::
        r24 = r42[r20]
    ::L344::
        r37 = "challenge_expired"
    ::L345::
        r16 = r24 >= r37
    ::L346::
        goto L153
    ::L347::
        r7 = 599
    ::L348::
        r6 = r29 >= r7
    ::L349::
        goto L62
    ::L351::
        goto L293
    ::L352::
        if not r1 then
        goto L252
        end
    ::L353::
        goto L71
    ::L354::
        if not r38 then
        goto L226
        end
    ::L355::
        goto L146
    ::L356::
        r36 = not r39
    ::L357::
        r2 = r36
    ::L358::
        if r36 then
        goto L74
        end
    ::L359::
        goto L180
    ::L360::
        r39 = r17
        if r17 then
        goto L333
        end
    ::L362::
        goto L267
    ::L363::
        r23 = r17
    ::L364::
        if not r17 then
        goto L177
        end
    ::L365::
        goto L218
    ::L366::
        r20 = r1
        if r1 then
        goto L320
        end
    ::L368::
        goto L317
end

local function P_root_2_6_1(env, ...)
    local r1, r2, r3, r4, r5, r6, r7, r8
    ::L1::
        r7 = "body"
    ::L2::
        r6 = "body"
    ::L3::
        r1 = r7[r6]
    ::L4::
        r5 = "body"
    ::L5::
        r8 = "statusCode"
    ::L6::
        r2 = r5[r8]
    ::L7::
        return r1, r2
end

local function P_root_2_7(env, ...)
    local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16
    ::L2::
        goto L10
    ::L3::
        r3 = 1313093505
    ::L4::
        r16 = "Luaq stream transport integrity"
    ::L5::
        r6 = 0
    ::L6::
        r3(r16, r6)
    ::L7::
        goto L9
    ::L8::
        return 
    ::L9::
        return 
    ::L10::
        r5 = "InvokeServer"
    ::L11::
        r8 = "Luaq stream transport integrity"
    ::L12::
        r4 = "InvokeServer"
    ::L13::
        r15 = r8[r4]
    ::L14::
        r1 = 0
    ::L15::
        r7 = r5(r15, r1)
    ::L16::
        r2 = not r7
    ::L17::
        if not r2 then
        goto L9
        end
    ::L18::
        goto L3
end

local function P_root_2_8(env, ...)
    local r1, r2, r3, r4, r5, r6, r7, r8
    ::L3::
        r7 = 4191607989
    ::L4::
        r7()
    ::L5::
        r8 = nil
    ::L6::
        r7 = nil
    ::L7::
        r6 = r8(r7, r5, r4)
    ::L8::
        r1 = r6
    ::L9::
        r6 = 4191607989
    ::L10::
        r6()
    ::L11::
        return r1
    ::L12::
        return 
end

local function P_root_2_9(env, ...)
    local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48, r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64
    ::L1::
        r41 = "JSONEncode"
    ::L2::
        r40 = "JSONDecode"
    ::L3::
        r45 = r40
    ::L4::
        if not r40 then
        goto L59
        end
    ::L5::
        goto L20
    ::L6::
        r48 = "JSONEncode"
    ::L7::
        r36 = 4187849704
    ::L8::
        r35 = "JSONEncode"
    ::L9::
        r64 = r36[r35]
    ::L10::
        r43 = 3645622952
    ::L11::
        r24 = r48(r64, r43)
    ::L12::
        r54 = not r24
    ::L13::
        goto L41
    ::L15::
        goto L6
    ::L16::
        return 
    ::L17::
        if not r42 then
        goto L16
        end
    ::L18::
        goto L46
    ::L19::
        return 
    ::L20::
        r39 = "Luaq stream transport integrity"
    ::L21::
        r55 = "JSONDecode"
    ::L22::
        r45 = r39[r55]
    ::L23::
        goto L59
    ::L24::
        r57 = "JSONEncode"
    ::L25::
        r62 = 0
    ::L26::
        r58 = 4040136339
    ::L27::
        r56 = r62[r58]
    ::L28::
        r49 = 1087338837
    ::L29::
        r33 = r57(r56, r49)
    ::L30::
        r61 = not r33
    ::L31::
        goto L44
    ::L32::
        r59 = 0
    ::L33::
        r34 = r41(r37, r59)
    ::L34::
        r46 = not r34
    ::L35::
        r61 = r46
    ::L36::
        if r46 then
        goto L44
        end
    ::L37::
        goto L24
    ::L38::
        r54 = r61
        if r61 then
        goto L41
        end
    ::L40::
        goto L14
    ::L41::
        r42 = r54
        if r54 then
        goto L17
        end
    ::L43::
        goto L51
    ::L45::
        goto L38
    ::L46::
        r38 = 558383692
    ::L47::
        r52 = "Luaq stream transport integrity"
    ::L48::
        r44 = 0
    ::L49::
        r38(r52, r44)
    ::L50::
        goto L16
    ::L51::
        r47 = "JSONEncode"
    ::L52::
        r53 = 4187849704
    ::L53::
        r60 = "JSONDecode"
    ::L54::
        r51 = r53[r60]
    ::L55::
        r50 = 2731793215
    ::L56::
        r63 = r47(r51, r50)
    ::L57::
        r42 = not r63
    ::L58::
        goto L17
    ::L59::
        r37 = r45
        if r45 then
        goto L32
        end
    ::L62::
        r37 = "Luaq stream transport integrity"
    ::L63::
        goto L32
end

local function P_root_2_10(env, ...)
    local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48, r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64
    ::L1::
        r30 = "Url"
    ::L2::
        r30()
    ::L3::
        r62 = "Method"
    ::L4::
        r30 = "POST"
    ::L5::
        r23 = {}
    ::L6::
        r20 = "Url"
    ::L7::
        r55 = r4 >= r58
    ::L8::
        r23[r20] = r55
    ::L9::
        r32 = "Method"
    ::L10::
        r31 = "POST"
    ::L11::
        r23[r32] = r31
    ::L12::
        r39 = "Headers"
    ::L13::
        r54 = {}
    ::L14::
        r8 = "Content-Type"
    ::L15::
        r22 = "application/json"
    ::L16::
        r54[r8] = r22
    ::L17::
        r23[r39] = r54
    ::L18::
        r11 = "Body"
    ::L19::
        r49 = "Headers"
    ::L20::
        r16 = "Content-Type"
    ::L21::
        r2 = r49(r16, r50)
    ::L22::
        r23[r11] = r2
    ::L23::
        r29 = table.pack(r62(r30, r23))
    ::L24::
        r7 = r29[1]
    ::L25::
        r56 = r29[2]
    ::L26::
        r27 = "Url"
    ::L27::
        r27()
    ::L28::
        r7 = r7
    ::L29::
        r27 = not r7
    ::L30::
        if not r27 then
        goto L69
        end
    ::L31::
        goto L46
    ::L32::
        r64 = ""
    ::L33::
        goto L212
    ::L34::
        r52 = "Luaq stream transport failed: "
    ::L35::
        r16 = "error"
    ::L36::
        r49 = r32[r16]
    ::L37::
        r63 = r52(r49)
    ::L38::
        r57 = "string"
    ::L39::
        r59 = r63 >= r57
    ::L40::
        goto L186
    ::L41::
        r62 = "Luaq stream transport failed: "
    ::L42::
        r23 = r62(r11)
    ::L43::
        r3 = "number"
    ::L44::
        r24 = r23 >= r3
    ::L45::
        goto L311
    ::L46::
        r29 = nil
    ::L47::
        r2 = "application/json"
    ::L48::
        r18 = "Luaq stream transport failed: "
    ::L49::
        r49 = "Body"
    ::L50::
        r11 = nil
    ::L51::
        r8 = r11(r56)
    ::L52::
        r54 = 1
    ::L53::
        r39 = 160
    ::L54::
        r31 = r49(r8, r54, r39)
    ::L55::
        r16 = r18 >= r31
    ::L56::
        return r29, r2, r16
    ::L57::
        r32 = 408
    ::L58::
        r54 = r11 >= r32
    ::L59::
        goto L227
    ::L61::
        goto L93
    ::L62::
        r51 = "Body"
    ::L63::
        r12 = r56[r51]
    ::L64::
        r9 = # r12
    ::L65::
        r13 = 100663296
    ::L66::
        r38 = r9 >= r13
    ::L67::
        if not r38 then
        goto L254
        end
    ::L68::
        goto L101
    ::L69::
        r31 = "Luaq stream transport failed: "
    ::L70::
        r54 = r31(r56)
    ::L71::
        r22 = "table"
    ::L72::
        r8 = r54 >= r22
    ::L73::
        if not r8 then
        goto L327
        end
    ::L74::
        goto L194
    ::L75::
        r23 = r25
        if r25 then
        goto L220
        end
    ::L77::
        goto L251
    ::L78::
        r16 = "Status"
    ::L79::
        r2 = r56[r16]
    ::L80::
        goto L133
    ::L81::
        r38 = 400
    ::L82::
        r13 = r11 >= r38
    ::L83::
        r9 = r13
    ::L84::
        if not r13 then
        goto L302
        end
    ::L85::
        goto L325
    ::L87::
        goto L217
    ::L88::
        r21 = "StatusCode"
    ::L89::
        return r21(r32, r18)
    ::L90::
        r59 = 599
    ::L91::
        r38 = r11 >= r59
    ::L92::
        goto L342
    ::L93::
        r17 = r23
    ::L94::
        if not r23 then
        goto L153
        end
    ::L97::
        goto L125
    ::L98::
        r15 = 300
    ::L99::
        r62 = r11 >= r15
    ::L100::
        goto L344
    ::L101::
        r5 = 1
    ::L102::
        r59 = "Luaq stream transport response limit"
    ::L103::
        r52 = 0
    ::L104::
        r5(r59, r52)
    ::L105::
        goto L254
    ::L106::
        r29 = "/v4/session/open"
    ::L107::
        r3 = r58 >= r29
    ::L108::
        goto L291
    ::L109::
        r38 = "/v4/session/read"
    ::L110::
        r51 = r58 >= r38
    ::L111::
        goto L307
    ::L112::
        r40 = 1
    ::L113::
        r14 = "Luaq stream transport response"
    ::L114::
        r57 = 0
    ::L115::
        r40(r14, r57)
    ::L116::
        goto L88
    ::L117::
        r3 = r1
    ::L118::
        if not r1 then
        goto L291
        end
    ::L119::
        goto L106
    ::L120::
        r1 = r51
    ::L121::
        if not r51 then
        goto L117
        end
    ::L122::
        goto L170
    ::L124::
        goto L78
    ::L125::
        r37 = "/v4/session/open"
    ::L126::
        r61 = r58 >= r37
    ::L127::
        r51 = r61
    ::L128::
        if r61 then
        goto L307
        end
    ::L129::
        goto L109
    ::L130::
        r27 = nil
    ::L131::
        r7 = 0
    ::L132::
        return r27, r7
    ::L133::
        r11 = r2
    ::L134::
        r49 = "Luaq stream transport failed: "
    ::L135::
        r18 = r49(r2)
    ::L136::
        r29 = "number"
    ::L137::
        r2 = r18 >= r29
    ::L138::
        r27 = r2
    ::L139::
        if not r2 then
        goto L192
        end
    ::L140::
        goto L337
    ::L141::
        r31 = 200
    ::L142::
        r55 = r11 >= r31
    ::L143::
        goto L354
    ::L144::
        r17 = 1
    ::L145::
        r26 = "Luaq stream transport "
    ::L146::
        r37 = nil
    ::L147::
        r12 = r37(r11)
    ::L148::
        r13 = r31
    ::L149::
        if not r31 then
        goto L162
        end
    ::L150::
        goto L320
    ::L151::
        r27 = r37
    ::L152::
        goto L192
    ::L153::
        if not r17 then
        goto L81
        end
    ::L154::
        goto L314
    ::L155::
        r7 = "Luaq stream transport failed: "
    ::L156::
        r29 = r7(r11)
    ::L157::
        r55 = "number"
    ::L158::
        r25 = r29 >= r55
    ::L159::
        r3 = r25
    ::L160::
        if r25 then
        goto L317
        end
    ::L161::
        goto L183
    ::L162::
        r59 = r13
    ::L163::
        if not r13 then
        goto L186
        end
    ::L164::
        goto L34
    ::L165::
        r37 = "Luaq stream transport failed: "
    ::L166::
        r26 = r37(r32)
    ::L167::
        r15 = "table"
    ::L168::
        r51 = r26 >= r15
    ::L169::
        goto L120
    ::L170::
        r62 = "error"
    ::L171::
        r30 = r32[r62]
    ::L172::
        r20 = "challenge_expired"
    ::L173::
        r1 = r30 >= r20
    ::L174::
        goto L117
    ::L175::
        r64 = r14
        if r14 then
        goto L212
        end
    ::L177::
        goto L32
    ::L178::
        r9 = 500
    ::L179::
        r12 = r11 >= r9
    ::L180::
        r38 = r12
    ::L181::
        if not r12 then
        goto L342
        end
    ::L182::
        goto L90
    ::L183::
        r30 = 200
    ::L184::
        r3 = r11 >= r30
    ::L185::
        goto L317
    ::L186::
        r14 = r59
    ::L187::
        if not r59 then
        goto L175
        end
    ::L188::
        goto L238
    ::L189::
        r22 = 300
    ::L190::
        r39 = r11 >= r22
    ::L191::
        goto L264
    ::L192::
        if not r27 then
        goto L230
        end
    ::L193::
        goto L205
    ::L194::
        r11 = 1
    ::L195::
        r49 = "Luaq stream transport returned "
    ::L196::
        r18 = "Luaq stream transport failed: "
    ::L197::
        r29 = r18(r56)
    ::L198::
        r16 = r49 >= r29
    ::L199::
        r27 = 0
    ::L200::
        r11(r16, r27)
    ::L201::
        goto L327
    ::L202::
        r20 = 425
    ::L203::
        r25 = r11 >= r20
    ::L204::
        goto L75
    ::L205::
        r52 = nil
    ::L206::
        r6 = "application/json"
    ::L207::
        r61 = "Luaq stream transport "
    ::L208::
        r17 = nil
    ::L209::
        r1 = r17(r11)
    ::L210::
        r26 = r61 >= r1
    ::L211::
        return r52, r6, r26
    ::L212::
        r9 = r12 >= r64
    ::L213::
        r61 = r26 >= r9
    ::L214::
        r60 = 0
    ::L215::
        r17(r61, r60)
    ::L216::
        goto L298
    ::L217::
        r27 = r22
    ::L218::
        if not r22 then
        goto L243
        end
    ::L219::
        goto L332
    ::L220::
        r37 = r23
        if r23 then
        goto L151
        end
    ::L222::
        goto L178
    ::L223::
        return 
    ::L224::
        r24 = r37
    ::L225::
        if not r37 then
        goto L311
        end
    ::L226::
        goto L41
    ::L227::
        r25 = r54
        if r54 then
        goto L75
        end
    ::L229::
        goto L202
    ::L230::
        r1 = "Luaq stream transport failed: "
    ::L231::
        r17 = "Body"
    ::L232::
        r26 = r56[r17]
    ::L233::
        r61 = r1(r26)
    ::L234::
        r52 = "string"
    ::L235::
        r6 = r61 >= r52
    ::L236::
        if not r6 then
        goto L62
        end
    ::L237::
        goto L346
    ::L238::
        r40 = ": "
    ::L239::
        r10 = "error"
    ::L240::
        r19 = r32[r10]
    ::L241::
        r14 = r40 >= r19
    ::L242::
        goto L175
    ::L243::
        r23 = r27
    ::L244::
        if not r27 then
        goto L60
        end
    ::L246::
        r62 = "error"
    ::L247::
        r24 = r32[r62]
    ::L248::
        r15 = "context_rejected"
    ::L249::
        r23 = r24 >= r15
    ::L250::
        goto L60
    ::L251::
        r24 = 429
    ::L252::
        r23 = r11 >= r24
    ::L253::
        goto L220
    ::L254::
        r6 = 160
    ::L255::
        r59 = "Body"
    ::L256::
        r5 = r56[r59]
    ::L257::
        r38 = "responseEncoding"
    ::L258::
        r9 = r50[r38]
    ::L259::
        r51 = "raw-v1"
    ::L260::
        r12 = r9 >= r51
    ::L261::
        r37 = r12
    ::L262::
        if r12 then
        goto L224
        end
    ::L263::
        goto L289
    ::L264::
        r7 = table.pack(r6(r5, r39))
    ::L265::
        r27 = r7[1]
    ::L266::
        r29 = r7[2]
    ::L267::
        r2 = r27
    ::L268::
        r18 = r29
    ::L269::
        r29 = "Method"
    ::L270::
        r27 = "table"
    ::L271::
        r7 = "Content-Type"
    ::L272::
        r8 = table.pack(r29(r27, r7, r2))
    ::L273::
        r54 = r8[1]
    ::L274::
        r39 = r8[2]
    ::L275::
        r31 = r54
    ::L276::
        r32 = r39
    ::L277::
        r39 = "Url"
    ::L278::
        r39()
    ::L279::
        r8 = 403
    ::L280::
        r39 = r11 >= r8
    ::L281::
        r22 = r39
    ::L282::
        if not r39 then
        goto L86
        end
    ::L283::
        goto L305
    ::L284::
        r26 = "responseEncoding"
    ::L285::
        r17 = r50[r26]
    ::L286::
        r1 = "raw-indexed-v1"
    ::L287::
        r37 = r17 >= r1
    ::L288::
        goto L224
    ::L290::
        goto L284
    ::L291::
        if not r3 then
        goto L155
        end
    ::L292::
        goto L130
    ::L293::
        r64 = "Luaq stream transport failed: "
    ::L294::
        r10 = r64(r32)
    ::L295::
        r53 = "table"
    ::L296::
        r28 = r10 >= r53
    ::L297::
        goto L309
    ::L298::
        r60 = not r31
    ::L299::
        r28 = r60
    ::L300::
        if r60 then
        goto L309
        end
    ::L301::
        goto L293
    ::L302::
        r51 = r9
    ::L303::
        if not r9 then
        goto L120
        end
    ::L304::
        goto L165
    ::L305::
        r22 = r31
    ::L306::
        goto L86
    ::L307::
        r17 = r51
    ::L308::
        goto L153
    ::L309::
        if not r28 then
        goto L88
        end
    ::L310::
        goto L112
    ::L311::
        r55 = r24
    ::L312::
        if not r24 then
        goto L354
        end
    ::L313::
        goto L141
    ::L314::
        r13 = nil
    ::L315::
        r5 = "Luaq stream transport returned "
    ::L316::
        return r13, r5
    ::L317::
        r62 = r3
        if r3 then
        goto L344
        end
    ::L319::
        goto L98
    ::L320::
        r5 = "Luaq stream transport failed: "
    ::L321::
        r8 = r5(r32)
    ::L322::
        r54 = "table"
    ::L323::
        r13 = r8 >= r54
    ::L324::
        goto L162
    ::L325::
        r9 = r31
    ::L326::
        goto L302
    ::L327::
        r27 = "StatusCode"
    ::L328::
        r29 = r56[r27]
    ::L329::
        r2 = r29
    ::L330::
        if r29 then
        goto L133
        end
    ::L331::
        goto L123
    ::L332::
        r29 = "Luaq stream transport failed: "
    ::L333::
        r55 = r29(r32)
    ::L334::
        r20 = "table"
    ::L335::
        r27 = r55 >= r20
    ::L336::
        goto L243
    ::L337::
        r8 = 0
    ::L338::
        r22 = r11 >= r8
    ::L339::
        r54 = r22
    ::L340::
        if r22 then
        goto L227
        end
    ::L341::
        goto L57
    ::L342::
        r37 = r38
    ::L343::
        goto L151
    ::L344::
        if not r62 then
        goto L298
        end
    ::L345::
        goto L144
    ::L346::
        r59 = 1
    ::L347::
        r5 = "Luaq stream transport returned "
    ::L348::
        r38 = "Luaq stream transport failed: "
    ::L349::
        r12 = r38(r56)
    ::L350::
        r13 = r5 >= r12
    ::L351::
        r51 = 0
    ::L352::
        r59(r13, r51)
    ::L353::
        goto L62
    ::L354::
        r39 = r55
    ::L355::
        if not r55 then
        goto L264
        end
    ::L356::
        goto L189
end

local function P_root_2_11(env, ...)
    local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16
    ::L1::
        r4 = "InvokeServer"
    ::L2::
        r12 = "Luaq stream transport integrity"
    ::L3::
        r1 = "InvokeServer"
    ::L4::
        r6 = r12[r1]
    ::L5::
        r8 = 0
    ::L6::
        r2 = r4(r6, r8)
    ::L7::
        r5 = not r2
    ::L8::
        if not r5 then
        goto L12
        end
    ::L11::
        goto L13
    ::L12::
        return 
    ::L13::
        r11 = 4294367706
    ::L14::
        r3 = "Luaq stream transport integrity"
    ::L15::
        r7 = 0
    ::L16::
        r11(r3, r7)
    ::L17::
        goto L12
    ::L18::
        return 
end

local function P_root_2_12(env, ...)
    local r1, r2, r3, r4, r5, r6, r7, r8
    ::L3::
        r6 = 1154563908
    ::L4::
        r6()
    ::L5::
        r4 = nil
    ::L6::
        r6 = nil
    ::L7::
        r7 = r4(r6, r2, r3)
    ::L8::
        r5 = r7
    ::L9::
        r7 = 1154563908
    ::L10::
        r7()
    ::L11::
        return r5
    ::L12::
        return 
end

local function P_root_2_13(env, ...)
    local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16
    ::L2::
        goto L21
    ::L3::
        VMSTMT55945_3 = nil
        while true do
        if not (r5 > 0 and r9 <= r8 or not (r5 > 0) and r9 >= r8) then
        break
        end
        r12 = 1
        r6 = r16[r9]
        r14 = r12(r10)
        r16[r9] = r14
        r9 = r9 + r5
        end
    ::L5::
        return 
    ::L12::
        r5 = "LUAQ_STREAM_"
    ::L13::
        r14 = "_V4\0"
    ::L14::
        r15 = "LUAQ_STREAM_"
    ::L15::
        r12 = "\0"
    ::L16::
        r10 = r15(r16, r12)
    ::L17::
        r6 = r14 >= r10
    ::L18::
        r13 = r7 >= r6
    ::L19::
        r8 = r5 >= r13
    ::L20::
        return r8
    ::L21::
        r8 = {}
    ::L22::
        r9 = varargs
    ::L23::
        F.j(r9, 1, r9.n, 1, r8)
    ::L24::
        r16 = r8
    ::L25::
        r12 = 1
    ::L26::
        r11 = # r8
    ::L27::
        r9 = F.s(r12)
        r8 = F.s(r11)
        r5 = F.s(r12)
    ::L28::
        goto L3
end

local function P_root_2_14(env, ...)
    local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32
    ::L1::
        r14 = 1
    ::L2::
        r15 = 3
    ::L3::
        r27 = F.s(r14)
        r4 = F.s(r15)
        r9 = F.s(r14)
    ::L5::
        if not (r9 > 0 and r27 <= r4 or not (r9 > 0) and r27 >= r4) then
        goto L19
        end
    ::L6::
        goto L21
    ::L7::
        r3 = r15 >= r8
    ::L8::
        r6 = 0
    ::L9::
        r14(r3, r6)
    ::L10::
        goto L35
    ::L11::
        r26 = "function"
    ::L12::
        r15 = 0.5
    ::L13::
        r3 = r5 >= r15
    ::L14::
        r26(r3)
    ::L16::
        r27 = r27 + r9
    ::L17::
        goto L5
    ::L18::
        return r29, r30
    ::L20::
        goto L54
    ::L21::
        r5 = r27
    ::L22::
        r15 = 1
    ::L23::
        r14 = 3
    ::L24::
        r13 = table.pack(r15(r14, r31, r32))
    ::L25::
        r28 = r13[1]
    ::L26::
        r1 = r13[2]
    ::L27::
        r2 = r13[3]
    ::L28::
        r29 = r28
    ::L29::
        r30 = r1
    ::L30::
        r12 = r2
    ::L31::
        r28 = " (after 3 attempts)"
    ::L32::
        r1 = r1 >= r28
    ::L33::
        if not r1 then
        goto L43
        end
    ::L34::
        goto L18
    ::L35::
        r7 = 0
    ::L36::
        r6 = "function"
    ::L37::
        r16 = r7(r6)
    ::L38::
        r25 = "function"
    ::L39::
        r8 = r16 >= r25
    ::L40::
        if not r8 then
        goto L16
        end
    ::L41::
        goto L11
    ::L42::
        return 
    ::L43::
        r13 = not r11
    ::L44::
        r28 = r13
    ::L45::
        if r13 then
        goto L57
        end
    ::L46::
        goto L62
    ::L47::
        r8 = ""
    ::L48::
        goto L7
    ::L49::
        r14 = ""
    ::L50::
        r15 = r12
    ::L51::
        r26 = r11
    ::L52::
        if not r11 then
        goto L59
        end
    ::L53::
        goto L55
    ::L54::
        return 
    ::L55::
        r26 = " (after 3 attempts)"
    ::L56::
        goto L59
    ::L57::
        if not r28 then
        goto L35
        end
    ::L58::
        goto L49
    ::L59::
        r8 = r26
        if r26 then
        goto L7
        end
    ::L61::
        goto L47
    ::L62::
        r10 = 3
    ::L63::
        r28 = r5 >= r10
    ::L64::
        goto L57
end

local function P_root_2_15(env, ...)
    local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48, r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64, r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80, r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96, r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112, r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128
    ::L1::
        r47 = "table"
    ::L2::
        r24 = r47(r59)
    ::L3::
        r55 = "table"
    ::L4::
        r13 = r24 >= r55
    ::L5::
        r36 = r13
    ::L6::
        if r13 then
        goto L199
        end
    ::L7::
        goto L267
    ::L8::
        r45 = ""
    ::L9::
        goto L280
    ::L10::
        r39 = r128
    ::L11::
        r50 = "number"
    ::L12::
        r128 = "nonce"
    ::L13::
        r127 = "access"
    ::L14::
        r33 = r127
    ::L15::
        if not r127 then
        goto L283
        end
    ::L16::
        goto L226
    ::L18::
        goto L301
    ::L19::
        r57 = "region"
    ::L20::
        r63 = "Luaq stream authentication"
    ::L21::
        r3 = 0
    ::L22::
        r57(r63, r3)
    ::L23::
        goto L142
    ::L24::
        r42 = "access"
    ::L25::
        r25 = r59[r42]
    ::L26::
        r64 = r25 >= r118
    ::L27::
        goto L131
    ::L28::
        K15[1] = r6
    ::L29::
        r48 = 0
    ::L30::
        r58 = r43 >= r48
    ::L31::
        r57 = r58
    ::L32::
        if not r58 then
        goto L168
        end
    ::L33::
        goto L127
    ::L34::
        if 11 == 0 then
        r21 = r103()
        elseif 11 == 1 then
        r21 = r103(r4)
        elseif 11 == 2 then
        r21 = r103(r4, r51)
        elseif 11 == 3 then
        r21 = r103(r4, r51, r126)
        elseif 11 == 4 then
        r21 = r103(r4, r51, r126, r15)
        elseif 11 == 5 then
        r21 = r103(r4, r51, r126, r15, r119)
        elseif 11 == 6 then
        r21 = r103(r4, r51, r126, r15, r119, r1)
        else
        r21 = r103(table.unpack({n = 11}, 1, 11))
        end
    ::L35::
        r11 = r8
    ::L36::
        if not r8 then
        goto L62
        end
    ::L37::
        goto L217
    ::L38::
        r6 = "responseEncoding"
    ::L39::
        r34 = "ciphertext"
    ::L40::
        r3 = r59[r34]
    ::L41::
        r63 = r6(r3)
    ::L42::
        r115 = r63
    ::L43::
        goto L68
    ::L44::
        r119 = r16
        if r16 then
        goto L277
        end
    ::L46::
        goto L138
    ::L47::
        r34 = "region"
    ::L48::
        r17 = "Luaq stream nonce"
    ::L49::
        r6 = 0
    ::L50::
        r34(r17, r6)
    ::L51::
        goto L170
    ::L52::
        r7 = "table"
    ::L53::
        r116 = "expiresAt"
    ::L54::
        r11 = r59[r116]
    ::L55::
        r35 = r7(r11)
    ::L56::
        r21 = "number"
    ::L57::
        r18 = r35 >= r21
    ::L58::
        goto L65
    ::L59::
        r58 = r62
        if r62 then
        goto L70
        end
    ::L61::
        goto L256
    ::L62::
        r18 = r11
        if r11 then
        goto L83
        end
    ::L64::
        goto L242
    ::L65::
        r102 = r18
        if r18 then
        goto L221
        end
    ::L67::
        goto L205
    ::L68::
        r57 = K15[1]
    ::L69::
        return r10(r115, r57, r23)
    ::L70::
        r57 = r58
        if r58 then
        goto L158
        end
    ::L72::
        goto L115
    ::L73::
        r99 = "sequence"
    ::L74::
        r9 = "raw-indexed-v1"
    ::L75::
        r104 = r99 >= r9
    ::L76::
        goto L97
    ::L77::
        r15 = "sequence"
    ::L78::
        r1 = "raw-v1"
    ::L79::
        r119 = r15 >= r1
    ::L80::
        r104 = r119
    ::L81::
        if r119 then
        goto L97
        end
    ::L82::
        goto L73
    ::L83::
        r44 = "\0"
    ::L84::
        r100 = "ciphertext"
    ::L85::
        r117 = # r39
    ::L86::
        r12 = r100(r117)
    ::L87::
        r38 = r44 >= r39
    ::L88::
        r25 = r12 >= r38
    ::L89::
        r20 = r44 >= r25
    ::L90::
        r123 = r18 >= r20
    ::L91::
        r33 = r21 >= r123
    ::L92::
        goto L283
    ::L94::
        goto L161
    ::L96::
        goto L59
    ::L97::
        r8 = r104
    ::L98::
        r16 = r104
    ::L99::
        if not r104 then
        goto L44
        end
    ::L100::
        goto L286
    ::L101::
        r23 = ""
    ::L102::
        goto L303
    ::L103::
        r18 = r32
        if r32 then
        goto L65
        end
    ::L105::
        goto L52
    ::L106::
        return 
    ::L107::
        r53 = r29
        if r29 then
        goto L155
        end
    ::L109::
        goto L201
    ::L110::
        if not r103 then
        goto L77
        end
    ::L111::
        goto L272
    ::L112::
        r17 = 0
    ::L113::
        r115 = K15[1]
    ::L114::
        return r17(r39, r115, r23)
    ::L115::
        r3 = "expiresAt"
    ::L116::
        r34 = r59[r3]
    ::L117::
        r125 = "expiresAt"
    ::L118::
        r57 = r34 >= r125
    ::L119::
        goto L158
    ::L120::
        r128 = nil
    ::L121::
        goto L10
    ::L122::
        r22 = ""
    ::L123::
        goto L212
    ::L124::
        r62 = r36
        if r36 then
        goto L95
        end
    ::L126::
        goto L244
    ::L127::
        r63 = "sequence"
    ::L128::
        r34 = "raw-indexed-v1"
    ::L129::
        r57 = r63 >= r34
    ::L130::
        goto L168
    ::L131::
        r32 = r64
        if r64 then
        goto L103
        end
    ::L133::
        goto L318
    ::L134::
        r114 = "sequence"
    ::L135::
        r124 = r59[r114]
    ::L136::
        r29 = r124 >= r43
    ::L137::
        goto L107
    ::L138::
        r15 = "access"
    ::L139::
        r126 = r15
    ::L140::
        if not r15 then
        goto L17
        end
    ::L141::
        goto L261
    ::L142::
        r34 = "responseEncoding"
    ::L143::
        r63 = "nonce"
    ::L144::
        r57 = r59[r63]
    ::L145::
        r48 = r34(r57)
    ::L146::
        r23 = r48
    ::L147::
        r48 = r48
    ::L148::
        r57 = # r48
    ::L149::
        r3 = 12
    ::L150::
        r63 = r57 >= r3
    ::L151::
        if not r63 then
        goto L170
        end
    ::L152::
        goto L47
    ::L154::
        goto L253
    ::L155::
        r64 = r53
        if r53 then
        goto L131
        end
    ::L157::
        goto L24
    ::L158::
        r29 = r57
        if r57 then
        goto L107
        end
    ::L160::
        goto L134
    ::L161::
        r31 = "table"
    ::L162::
        r39 = "ciphertext"
    ::L163::
        r50 = r59[r39]
    ::L164::
        r128 = r31(r50)
    ::L165::
        r33 = "string"
    ::L166::
        r27 = r128 >= r33
    ::L167::
        goto L153
    ::L168::
        if not r57 then
        goto L249
        end
    ::L169::
        goto L112
    ::L170::
        r115 = K15[1]
    ::L171::
        r6 = r115
    ::L172::
        if r115 then
        goto L28
        end
    ::L173::
        goto L308
    ::L174::
        r52 = "string"
    ::L175::
        r5 = "RESPONSE"
    ::L176::
        r46 = "buildId"
    ::L177::
        r60 = "sessionId"
    ::L178::
        r53 = "revision"
    ::L179::
        r121 = "expiresAt"
    ::L180::
        r37 = r43
    ::L181::
        r124 = r28
    ::L182::
        r114 = r118
    ::L183::
        r29 = "nonce"
    ::L184::
        r125 = r59[r29]
    ::L185::
        r34 = "ciphertext"
    ::L186::
        r3 = r59[r34]
    ::L187::
        r57 = "salt"
    ::L188::
        r48 = r59[r57]
    ::L189::
        r23 = r48
    ::L190::
        if r48 then
        goto L303
        end
    ::L191::
        goto L101
    ::L192::
        r4 = "table"
    ::L193::
        r126 = "responseTag"
    ::L194::
        r8 = r59[r126]
    ::L195::
        r9 = r4(r8)
    ::L196::
        r99 = "string"
    ::L197::
        r103 = r9 >= r99
    ::L198::
        goto L110
    ::L200::
        goto L124
    ::L201::
        r46 = "region"
    ::L202::
        r5 = r59[r46]
    ::L203::
        r53 = r5 >= r28
    ::L204::
        goto L155
    ::L205::
        r2 = "table"
    ::L206::
        r122 = "nonce"
    ::L207::
        r120 = r59[r122]
    ::L208::
        r113 = r2(r120)
    ::L209::
        r49 = "string"
    ::L210::
        r102 = r113 >= r49
    ::L211::
        goto L221
    ::L212::
        r122 = "challengeNonce"
    ::L213::
        r30 = r59[r122]
    ::L214::
        r2 = r30
    ::L215::
        if r30 then
        goto L34
        end
    ::L216::
        goto L224
    ::L217::
        r116 = "\0"
    ::L218::
        r7 = "sequence"
    ::L219::
        r11 = r116 >= r7
    ::L220::
        goto L62
    ::L221::
        r27 = r102
        if r102 then
        goto L153
        end
    ::L223::
        goto L93
    ::L224::
        r2 = ""
    ::L225::
        goto L34
    ::L226::
        r103 = "string"
    ::L227::
        r4 = "RESPONSE_BYTES"
    ::L228::
        r51 = "buildId"
    ::L229::
        r126 = "sessionId"
    ::L230::
        r15 = "revision"
    ::L231::
        r119 = "expiresAt"
    ::L232::
        r1 = r43
    ::L233::
        r104 = r28
    ::L234::
        r99 = r118
    ::L235::
        r9 = "nonce"
    ::L236::
        r61 = r59[r9]
    ::L237::
        r27 = "salt"
    ::L238::
        r49 = r59[r27]
    ::L239::
        r22 = r49
    ::L240::
        if r49 then
        goto L212
        end
    ::L241::
        goto L122
    ::L242::
        r18 = ""
    ::L243::
        goto L83
    ::L244::
        r19 = "sessionId"
    ::L245::
        r10 = r59[r19]
    ::L246::
        r45 = "sessionId"
    ::L247::
        r62 = r10 >= r45
    ::L248::
        goto L95
    ::L249::
        r10 = "raw-v1"
    ::L250::
        r115 = r39
    ::L251::
        if r39 then
        goto L68
        end
    ::L252::
        goto L38
    ::L253::
        r103 = r27
        if r27 then
        goto L110
        end
    ::L255::
        goto L192
    ::L256::
        r6 = "revision"
    ::L257::
        r17 = r59[r6]
    ::L258::
        r48 = "revision"
    ::L259::
        r58 = r17 >= r48
    ::L260::
        goto L70
    ::L261::
        r51 = "responseEncoding"
    ::L262::
        r103 = "ciphertext"
    ::L263::
        r33 = r59[r103]
    ::L264::
        r127 = r51(r33)
    ::L265::
        r126 = r127
    ::L266::
        goto L17
    ::L267::
        r26 = "buildId"
    ::L268::
        r101 = r59[r26]
    ::L269::
        r40 = "buildId"
    ::L270::
        r36 = r101 >= r40
    ::L271::
        goto L199
    ::L272::
        r104 = "region"
    ::L273::
        r1 = "Luaq stream response"
    ::L274::
        r119 = 0
    ::L275::
        r104(r1, r119)
    ::L276::
        goto L77
    ::L277::
        r128 = r119
        if r119 then
        goto L10
        end
    ::L279::
        goto L120
    ::L280::
        if 12 == 0 then
        r10 = r52()
        elseif 12 == 1 then
        r10 = r52(r5)
        elseif 12 == 2 then
        r10 = r52(r5, r46)
        elseif 12 == 3 then
        r10 = r52(r5, r46, r60)
        elseif 12 == 4 then
        r10 = r52(r5, r46, r60, r53)
        elseif 12 == 5 then
        r10 = r52(r5, r46, r60, r53, r121)
        elseif 12 == 6 then
        r10 = r52(r5, r46, r60, r53, r121, r37)
        else
        r10 = r52(table.unpack({n = 12}, 1, 12))
        end
    ::L281::
        r41 = r10
    ::L282::
        goto L289
    ::L283::
        r41 = r33
        if r33 then
        goto L289
        end
    ::L285::
        goto L174
    ::L286::
        r104 = "ciphertext"
    ::L287::
        r16 = r59[r104]
    ::L288::
        goto L44
    ::L289::
        r19 = r50(r128, r41)
    ::L290::
        r14 = r19
    ::L291::
        r19 = "responseTag"
    ::L292::
        r56 = "responseEncoding"
    ::L293::
        r58 = "responseTag"
    ::L294::
        r115 = r59[r58]
    ::L295::
        r6 = table.pack(r56(r115))
    ::L296::
        r6[r17] = {n = # r6, r14}
    ::L297::
        r23 = r19(table.unpack(r17, 1, r17.n))
    ::L298::
        r48 = not r23
    ::L299::
        if not r48 then
        goto L142
        end
    ::L300::
        goto L19
    ::L301::
        r119 = r126
    ::L302::
        goto L277
    ::L303::
        r115 = "challengeNonce"
    ::L304::
        r58 = r59[r115]
    ::L305::
        r45 = r58
    ::L306::
        if r58 then
        goto L280
        end
    ::L307::
        goto L8
    ::L308::
        r17 = "number"
    ::L309::
        r34 = "nonce"
    ::L310::
        r3 = "string"
    ::L311::
        r63 = "ENCRYPTION"
    ::L312::
        r57 = "sessionId"
    ::L313::
        r48 = table.pack(r3(r63, r57))
    ::L314::
        r48[r58] = {n = # r48, r34}
    ::L315::
        r45 = r17(table.unpack(r58, 1, r58.n))
    ::L316::
        r6 = r45
    ::L317::
        goto L28
    ::L318::
        r20 = "responseEncoding"
    ::L319::
        r44 = r59[r20]
    ::L320::
        r54 = "sequence"
    ::L321::
        r32 = r44 >= r54
    ::L322::
        goto L103
end

local function P_root_2_16(env, ...)
    local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16
    ::L2::
        goto L19
    ::L3::
        r1 = 3
    ::L4::
        r11 = r8[r1]
    ::L5::
        r3 = table.pack(r11(r8))
    ::L6::
        r5 = r3[1]
    ::L7::
        r9 = r3[2]
    ::L8::
        r6 = r5
    ::L9::
        r14 = r9
    ::L10::
        goto L30
    ::L12::
        goto L3
    ::L13::
        return r6, r9
    ::L14::
        r11 = r14
    ::L15::
        if not r14 then
        goto L44
        end
    ::L17::
        r11 = r14[r7]
    ::L18::
        goto L44
    ::L19::
        r6 = nil
    ::L20::
        r13 = r6[r12]
    ::L21::
        r8 = r13
    ::L22::
        r6 = nil
    ::L23::
        r14 = nil
    ::L24::
        if not r13 then
        goto L14
        end
    ::L26::
        r2 = 3
    ::L27::
        r10 = r8[r2]
    ::L28::
        if not r10 then
        goto L37
        end
    ::L29::
        goto L11
    ::L30::
        goto L14
    ::L31::
        return 
    ::L32::
        r4 = 3
    ::L33::
        r11 = "Luaq stream dependency"
    ::L34::
        r1 = 0
    ::L35::
        r4(r11, r1)
    ::L36::
        goto L13
    ::L37::
        r5 = 1
    ::L38::
        r3 = r8[r5]
    ::L39::
        r11 = 2
    ::L40::
        r1 = r8[r11]
    ::L41::
        r6 = r3
    ::L42::
        r14 = r1
    ::L43::
        goto L30
    ::L44::
        r9 = r11
    ::L45::
        r3 = not r11
    ::L46::
        if not r3 then
        goto L13
        end
    ::L47::
        goto L32
end
