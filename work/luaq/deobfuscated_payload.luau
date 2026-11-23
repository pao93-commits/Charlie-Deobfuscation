-- ============================================================
-- Luaq v2.8.1 payload -- FULLY DEVIRTUALIZED (offline decode)
-- 59 protos, 3932 instructions
-- boot: base93+ChaCha+LZSS replicated; groups: S/po/ChaCha chains;
-- instructions: rolling-ARX decode (validated 1226/1226 vs native)
-- ============================================================

---- proto root (pid 1, T=2, consts=0, ins=3, children=['root.1', 'root.2'])
    local function P_root(env, ...)
        local r1, r2
        ::L1::
        r2 = closure#1()
        ::L2::
        r1 = closure#2()
        ::L3::
        return K?2
    end

---- proto root.1 (pid 2, T=64, consts=31, ins=133, children=['root.1.1', 'root.1.2', 'root.1.3', 'root.1.4', 'root.1.5', 'root.1.6', 'root.1.7', 'root.1.8', 'root.1.9', 'root.1.10', 'root.1.11', 'root.1.12'])
    -- constants: k1="pcall", k2="xpcall", k3="type", k4="rawequal", k5="rawget", k6="rawset", k7="setmetatable", k8="getmetatable", k9="tostring", k10="select", k11="table", k12="pack", k13="unpack", k14="freeze", k15="isfrozen", k16="clone", k17="coroutine", k18="create", k19="resume", k20="status", k21="yield", k22="wrap", k23="close", k24=nil, k25=true, k26="× ]Zdu1Õ87ÎÐVn²·v_¨ÀqJL½@", k27=78922671, k28=2276122680, k29=566169227, k30=62467645, k31=4193412863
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
        r3 = r3(r47, r14, r40, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L69::
        r29[1] = r40
        ::L70::
        r30 = nil
        ::L71::
        r40 = {r30}
        ::L72::
        r25 = closure#2(r39, r2, r29, r37, r15, r21, r36)
        ::L73::
        r40[1] = r25
        ::L74::
        r30 = nil
        ::L75::
        r25 = {r30}
        ::L76::
        r32 = r1(r1, r47, r2)
        ::L77::
        r25[1] = r32
        ::L78::
        r30 = nil
        ::L79::
        r32 = {r30}
        ::L80::
        r24 = r2(r2, r47, r2, r47)
        ::L81::
        r32[1] = r24
        ::L82::
        r30 = nil
        ::L83::
        r24 = {r30}
        ::L84::
        r16 = closure#5(r36, r29, r13, r15, r12, r1, r39, r37)
        ::L85::
        r24[1] = r16
        ::L86::
        r30 = nil
        ::L87::
        r16 = {r30}
        ::L88::
        r20 = closure#6(r29, r7, r13, r35)
        ::L89::
        r16[1] = r20
        ::L90::
        r30 = nil
        ::L91::
        r20 = {r30}
        ::L92::
        r8 = r5(r47, r23, r47, r29, r47, r37, r47, r17, r47, r36, r47, r4, r8, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L93::
        r20[1] = r8
        ::L94::
        r30 = nil
        ::L95::
        r8 = {r30}
        ::L96::
        r38 = r6(r5, r47, r10, r47, r26, r47, r29)
        ::L97::
        r8[1] = r38
        ::L98::
        r30 = nil
        ::L99::
        r38 = {r30}
        ::L100::
        r19 = r11(r2, r47, r34, r47)
        ::L101::
        r38[1] = r19
        ::L102::
        r30 = nil
        ::L103::
        r19 = {r30}
        ::L104::
        r8 = r12(r47, r29, r47, r37, r47, r39, r47, r15, r47, r2, r47, r12, r27, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L105::
        r19[1] = r27
        ::L106::
        r30 = nil
        ::L107::
        r27 = {r30}
        ::L108::
        r28 = r9(r4, r47)
        ::L109::
        r27[1] = r28
        ::L110::
        r28 = closure#12(r40, r25, r32, r24, r16, r20, r8, r38, r19, r27)
        ::L111::
        r30 = r36[1]
        ::L112::
        r3 = r30(r28, r5, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L113::
        r33 = r5[r3]
        ::L114::
        r31 = r5[r4]
        ::L115::
        -- UNOP pc=115 sub=24
        ::L116::
        r5 = r33
        ::L117::
        if r33 then goto L? end
        ::L118::
        goto L125
        ::L119::
        -- FORCHECK pc=119: numeric-for guard check + conditional jump
        ::L120::
        -- TFORLOOP pc=120: next = I(b, r3, G) protocol; jump computed
        ::L121::
        r22 = r14[1]
        ::L122::
        ?24 = ?0()
        ::L123::
        -- TFORLOOP pc=123: next = I(b, r3, G) protocol; jump computed
        ::L124::
        r31 = "× ]Zdu1Õ87ÎÐVn²·v_¨ÀqJL½@"
        ::L125::
        return 
        ::L126::
        r9 = true
        ::L127::
        r5 = r9 ~= r31
        ::L128::
        -- TFORLOOP pc=128: next = I(b, r3, G) protocol; jump computed
        ::L129::
        if None then goto L? end
        ::L130::
        -- TFORLOOP pc=130: next = I(b, r3, G) protocol; jump computed
        ::L131::
        -- FORCHECK pc=131: numeric-for guard check + conditional jump
        ::L132::
        -- TFORLOOP pc=132: next = I(b, r3, G) protocol; jump computed
        ::L133::
        return
    end

---- proto root.1.1 (pid 3, T=4, consts=2, ins=7, children=[])
    -- constants: k1=2795077677, k2=1121404701
    local function P_root_1_1(env, ...)
        local r1, r2, r3, r4
        ::L1::
        -- UNOP pc=1 sub=24
        ::L2::
        if None then goto L? end
        ::L3::
        -- TFORLOOP pc=3: next = I(b, r1, G) protocol; jump computed
        ::L4::
        return 
        ::L5::
        r3 = <K1>[1]  -- table-constant
        ::L6::
        r0 = r3()
        ::L7::
        -- TFORLOOP pc=7: next = I(b, r1, G) protocol; jump computed
    end

---- proto root.1.2 (pid 4, T=16, consts=16, ins=96, children=['root.1.2.1', 'root.1.2.2'])
    -- constants: k1=0, k2="__index", k3="__newindex", k4="__metatable", k5="value", k6=17, k7=3971, k8="missing", k9="luaq_fallback", k10=2, k11=nil, k12="flag", k13=53, k14=1, k15=54, k16=2894433768
    local function P_root_1_2(env, ...)
        local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16
        ::L1::
        -- FORCHECK pc=1: numeric-for guard check + conditional jump
        ::L2::
        -- TFORLOOP pc=2: next = I(b, r2, G) protocol; jump computed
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
        r1 = r2(r45, r10, r45, r7, r3, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L13::
        r6[r5] = r3
        ::L14::
        r9 = "__newindex"
        ::L15::
        r4 = closure#2(r8, 0)
        ::L16::
        r6[r9] = r4
        ::L17::
        r12 = "__metatable"
        ::L18::
        r2 = r7[1]
        ::L19::
        r6[r12] = r2
        ::L20::
        r2 = <K2>[1]  -- table-constant
        ::L21::
        r12 = {}
        ::L22::
        r4 = "value"
        ::L23::
        r9 = 17
        ::L24::
        r12[r4] = r9
        ::L25::
        ?5 = ?11(K?2, K?5)
        ::L26::
        r6 = r5
        ::L27::
        r5 = <K3>[1]  -- table-constant
        ::L28::
        r3 = <K4>[1]  -- table-constant
        ::L29::
        r4 = 3971
        ::L30::
        r12 = r6[r4]
        ::L31::
        r2 = r7[1]
        ::L32::
        r3 = r14(r1, r12)
        ::L33::
        ?12 = ?0(K?12)
        ::L34::
        ?6 = ?12()
        ::L35::
        r1 = <K3>[1]  -- table-constant
        ::L36::
        r14 = "missing"
        ::L37::
        r2 = r6[r14]
        ::L38::
        r4 = "luaq_fallback"
        ::L39::
        r12 = r4 == r2
        ::L40::
        ?2 = ?11(K?2)
        ::L41::
        r9 = <K3>[1]  -- table-constant
        ::L42::
        r4 = r10[1]
        ::L43::
        r2 = 2
        ::L44::
        -- ARITH pc=44 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L45::
        ?10 = ?11(K?10)
        ::L46::
        r14 = <K3>[1]  -- table-constant
        ::L47::
        r2 = <K5>[1]  -- table-constant
        ::L48::
        r4 = 3971
        ::L49::
        r1 = r9(r6, r4, r2, ?, ?)
        ::L50::
        r1 = nil
        ::L51::
        -- ARITH pc=51 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L52::
        ?13 = ?12(K?13)
        ::L53::
        r1 = "flag"
        ::L54::
        r11 = 53
        ::L55::
        r6[r1] = r11
        ::L56::
        r11 = <K3>[1]  -- table-constant
        ::L57::
        r1 = r8[1]
        ::L58::
        r9 = 1
        ::L59::
        -- ARITH pc=59 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L60::
        ?12 = ?4(K?12)
        ::L61::
        r4 = <K3>[1]  -- table-constant
        ::L62::
        r9 = <K5>[1]  -- table-constant
        ::L63::
        r1 = "flag"
        ::L64::
        r1 = r9(r6, r1, r11, ?, ?)
        ::L65::
        r2 = 53
        ::L66::
        r12 = r2 == r11
        ::L67::
        r2 = r4(r12, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L68::
        r12 = 54
        ::L69::
        r6[r1] = r12
        ::L70::
        r12 = <K3>[1]  -- table-constant
        ::L71::
        r2 = r8[1]
        ::L72::
        r11 = 1
        ::L73::
        r14 = r11 == r2
        ::L74::
        r2 = r12(r14, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L75::
        r1 = <K3>[1]  -- table-constant
        ::L76::
        r14 = "flag"
        ::L77::
        r2 = r6[r14]
        ::L78::
        r3 = 54
        ::L79::
        -- ARITH pc=79 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L80::
        ?2 = ?11(K?2)
        ::L81::
        r9 = <K3>[1]  -- table-constant
        ::L82::
        r3 = <K4>[1]  -- table-constant
        ::L83::
        r12 = <K6>[1]  -- table-constant
        ::L84::
        ?5 = ?1(K?1)
        ::L85::
        r11 = r7[1]
        ::L86::
        r1 = r3(r1, r14)
        ::L87::
        ?2 = ?3()
        ::L88::
        ?10 = ?3()
        ::L89::
        r5 = <K3>[1]  -- table-constant
        ::L90::
        r4 = <K7>[1]  -- table-constant
        ::L91::
        r1 = <K2>[1]  -- table-constant
        ::L92::
        r14 = {}
        ::L93::
        r4 = r2(r1, r6)
        ::L94::
        -- UNOP pc=94 sub=24
        ::L95::
        r2 = r5(r12, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L96::
        return 
    end

---- proto root.1.2.1 (pid 5, T=8, consts=5, ins=15, children=[])
    -- constants: k1=1, k2=3971, k3="luaq_fallback", k4=806913087, k5=1997983163
    local function P_root_1_2_1(env, ...)
        local r1, r2, r3, r4, r5, r6, r7, r8
        ::L1::
        r4 = <K1>[1]  -- table-constant
        ::L2::
        r3 = 1
        ::L3::
        r1 = r3 + r4
        ::L4::
        -- OP26425 pc=4 end ; F=o[F]; do O[E][1]=p[F]; end ; end ;
        ::L5::
        r4 = 3971
        ::L6::
        -- ARITH pc=6 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L7::
        if None then goto L? end
        ::L8::
        -- TFORLOOP pc=8: next = I(b, r3, G) protocol; jump computed
        ::L9::
        return
        ::L10::
        r8 = "luaq_fallback"
        ::L11::
        return 
        ::L12::
        -- FORCHECK pc=12: numeric-for guard check + conditional jump
        ::L13::
        -- TFORLOOP pc=13: next = I(b, r3, G) protocol; jump computed
        ::L14::
        r8 = <K2>[1]  -- table-constant
        ::L15::
        return 
    end

---- proto root.1.2.2 (pid 6, T=8, consts=1, ins=7, children=[])
    -- constants: k1=1
    local function P_root_1_2_2(env, ...)
        local r1, r2, r3, r4, r5, r6, r7, r8
        ::L1::
        r5 = <K1>[1]  -- table-constant
        ::L2::
        r7 = 1
        ::L3::
        -- ARITH pc=3 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L4::
        -- OP51566 pc=4 end ; do O[E][1]=p[o[F]]; end ; end ;
        ::L5::
        r1 = <K2>[1]  -- table-constant
        ::L6::
        ?6 = ?1(K?5, K?6)
        ::L7::
        return 
    end

---- proto root.1.3 (pid 7, T=32, consts=20, ins=79, children=['root.1.3.1', 'root.1.3.2', 'root.1.3.3', 'root.1.3.4', 'root.1.3.5', 'root.1.3.6', 'root.1.3.7'])
    -- constants: k1=0, k2="value", k3=25, k4="__add", k5="__sub", k6="__mul", k7="__div", k8="__mod", k9="__pow", k10="__unm", k11=5, k12=30, k13=4, k14=21, k15=2, k16=50, k17=7, k18=625, k19=-25, k20=181364448
    local function P_root_1_3(env, ...)
        local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32
        ::L1::
        -- FORCHECK pc=1: numeric-for guard check + conditional jump
        ::L2::
        -- TFORLOOP pc=2: next = I(b, r25, G) protocol; jump computed
        ::L3::
        return
        ::L4::
        r23 = 0
        ::L5::
        r24 = {r23}
        ::L6::
        r23 = <K1>[1]  -- table-constant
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
        r18 = r25(r26, r45)
        ::L14::
        r10[r25] = r18
        ::L15::
        r21 = "__sub"
        ::L16::
        r19 = r26(r26, r45)
        ::L17::
        r10[r21] = r19
        ::L18::
        r31 = "__mul"
        ::L19::
        r30 = closure#3(r24, "value")
        ::L20::
        r10[r31] = r30
        ::L21::
        r17 = "__div"
        ::L22::
        r26 = r28(r45, r24, r43, r26, r28, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L23::
        r10[r17] = r28
        ::L24::
        r12 = "__mod"
        ::L25::
        r14 = closure#5(r24, "value")
        ::L26::
        r10[r12] = r14
        ::L27::
        r27 = "__pow"
        ::L28::
        r32 = closure#6(r24, "value")
        ::L29::
        r10[r27] = r32
        ::L30::
        r22 = "__unm"
        ::L31::
        r26 = r31(r45, r24, r43, r26, r13, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L32::
        r10[r22] = r13
        ::L33::
        r26 = r23(r26, r10)
        ::L34::
        r11 = r29
        ::L35::
        r29 = <K3>[1]  -- table-constant
        ::L36::
        r32 = 5
        ::L37::
        -- ARITH pc=37 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L38::
        r14 = 30
        ::L39::
        -- ARITH pc=39 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L40::
        ?5 = ?3(K?5)
        ::L41::
        r12 = <K3>[1]  -- table-constant
        ::L42::
        r32 = 4
        ::L43::
        -- ARITH pc=43 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L44::
        r13 = 21
        ::L45::
        r22 = r13 == r27
        ::L46::
        r25 = r12(r22, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L47::
        r29 = <K3>[1]  -- table-constant
        ::L48::
        r32 = 2
        ::L49::
        -- ARITH pc=49 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L50::
        r14 = 50
        ::L51::
        -- ARITH pc=51 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L52::
        r25 = r29(r27, ?, ?)
        ::L53::
        r12 = <K3>[1]  -- table-constant
        ::L54::
        r32 = 5
        ::L55::
        -- ARITH pc=55 end ; do local G,P=p[o[O]],p[o[U]]; local b=A; local V; if b
        ::L56::
        ?20 = ?14(K?20)
        ::L57::
        r29 = <K3>[1]  -- table-constant
        ::L58::
        r32 = 7
        ::L59::
        -- ARITH pc=59 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L60::
        r14 = 4
        ::L61::
        -- ARITH pc=61 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L62::
        r25 = r29(r27, ?, ?)
        ::L63::
        r12 = <K3>[1]  -- table-constant
        ::L64::
        r32 = 2
        ::L65::
        r27 = r32 ^ r11
        ::L66::
        r13 = 625
        ::L67::
        -- ARITH pc=67 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L68::
        r25 = r12(r22, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L69::
        r29 = <K3>[1]  -- table-constant
        ::L70::
        -- UNOP pc=70 sub=53
        ::L71::
        r14 = -25
        ::L72::
        -- ARITH pc=72 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L73::
        ?5 = ?8(K?5)
        ::L74::
        r12 = <K3>[1]  -- table-constant
        ::L75::
        r14 = r24[1]
        ::L76::
        r32 = 7
        ::L77::
        r27 = r32 == r14
        ::L78::
        ?20 = ?3(K?20)
        ::L79::
        return 
    end

---- proto root.1.3.1 (pid 8, T=8, consts=3, ins=12, children=[])
    -- constants: k1=1, k2="value", k3=1497400281
    local function P_root_1_3_1(env, ...)
        local r1, r2, r3, r4, r5, r6, r7, r8
        ::L1::
        -- FORCHECK pc=1: numeric-for guard check + conditional jump
        ::L2::
        -- TFORLOOP pc=2: next = I(b, r7, G) protocol; jump computed
        ::L3::
        r6 = <K1>[1]  -- table-constant
        ::L4::
        r4 = 1
        ::L5::
        -- ARITH pc=5 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L6::
        -- OP51566 pc=6 end ; do O[E][1]=p[o[F]]; end ; end ;
        ::L7::
        r8 = <K2>[1]  -- table-constant
        ::L8::
        r6 = "value"
        ::L9::
        ?4 = ?3(K?2, K?4)
        ::L10::
        r1 = r7 + r3
        ::L11::
        return 
        ::L12::
        return
    end

---- proto root.1.3.2 (pid 9, T=8, consts=3, ins=12, children=[])
    -- constants: k1=1, k2="value", k3=2420918363
    local function P_root_1_3_2(env, ...)
        local r1, r2, r3, r4, r5, r6, r7, r8
        ::L1::
        -- FORCHECK pc=1: numeric-for guard check + conditional jump
        ::L2::
        -- TFORLOOP pc=2: next = I(b, r1, G) protocol; jump computed
        ::L3::
        r5 = <K1>[1]  -- table-constant
        ::L4::
        r7 = 1
        ::L5::
        -- ARITH pc=5 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L6::
        -- OP15803 pc=6 end ; F=o[F]; do O[E][1]=p[F]; end ; end ;
        ::L7::
        r4 = <K2>[1]  -- table-constant
        ::L8::
        r5 = "value"
        ::L9::
        r2 = r1(r6, r5, r4, ?, ?, ?)
        ::L10::
        -- ARITH pc=10 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L11::
        return 
        ::L12::
        return
    end

---- proto root.1.3.3 (pid 10, T=8, consts=3, ins=12, children=[])
    -- constants: k1=1, k2="value", k3=1012276420
    local function P_root_1_3_3(env, ...)
        local r1, r2, r3, r4, r5, r6, r7, r8
        ::L1::
        -- FORCHECK pc=1: numeric-for guard check + conditional jump
        ::L2::
        -- TFORLOOP pc=2: next = I(b, r5, G) protocol; jump computed
        ::L3::
        return
        ::L4::
        r6 = <K1>[1]  -- table-constant
        ::L5::
        r1 = 1
        ::L6::
        -- ARITH pc=6 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L7::
        -- OP51566 pc=7 end ; do O[E][1]=p[o[F]]; end ; end ;
        ::L8::
        r2 = <K2>[1]  -- table-constant
        ::L9::
        r6 = "value"
        ::L10::
        r6 = r3(r7, r6, r2)
        ::L11::
        -- ARITH pc=11 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L12::
        return 
    end

---- proto root.1.3.4 (pid 11, T=8, consts=3, ins=12, children=[])
    -- constants: k1=1, k2="value", k3=1276580482
    local function P_root_1_3_4(env, ...)
        local r1, r2, r3, r4, r5, r6, r7, r8
        ::L1::
        -- FORCHECK pc=1: numeric-for guard check + conditional jump
        ::L2::
        -- TFORLOOP pc=2: next = I(b, r4, G) protocol; jump computed
        ::L3::
        r2 = <K1>[1]  -- table-constant
        ::L4::
        r7 = 1
        ::L5::
        -- ARITH pc=5 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L6::
        -- OP15803 pc=6 end ; F=o[F]; do O[E][1]=p[F]; end ; end ;
        ::L7::
        r6 = <K2>[1]  -- table-constant
        ::L8::
        r2 = "value"
        ::L9::
        r3 = r1(r8, r2, r6, ?, ?)
        ::L10::
        -- ARITH pc=10 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L11::
        return 
        ::L12::
        return
    end

---- proto root.1.3.5 (pid 12, T=8, consts=3, ins=12, children=[])
    -- constants: k1=1, k2="value", k3=1039589158
    local function P_root_1_3_5(env, ...)
        local r1, r2, r3, r4, r5, r6, r7, r8
        ::L1::
        -- FORCHECK pc=1: numeric-for guard check + conditional jump
        ::L2::
        -- TFORLOOP pc=2: next = I(b, r8, G) protocol; jump computed
        ::L3::
        return
        ::L4::
        r6 = <K1>[1]  -- table-constant
        ::L5::
        r4 = 1
        ::L6::
        r2 = r4 + r6
        ::L7::
        -- OP51566 pc=7 end ; do O[E][1]=p[o[F]]; end ; end ;
        ::L8::
        r2 = <K2>[1]  -- table-constant
        ::L9::
        r6 = "value"
        ::L10::
        ?3 = ?2(K?2, K?3)
        ::L11::
        -- ARITH pc=11 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L12::
        return 
    end

---- proto root.1.3.6 (pid 13, T=8, consts=3, ins=12, children=[])
    -- constants: k1=1, k2="value", k3=2791362414
    local function P_root_1_3_6(env, ...)
        local r1, r2, r3, r4, r5, r6, r7, r8
        ::L1::
        -- FORCHECK pc=1: numeric-for guard check + conditional jump
        ::L2::
        -- TFORLOOP pc=2: next = I(b, r6, G) protocol; jump computed
        ::L3::
        return
        ::L4::
        r4 = <K1>[1]  -- table-constant
        ::L5::
        r2 = 1
        ::L6::
        r7 = r2 + r4
        ::L7::
        -- OP15803 pc=7 end ; F=o[F]; do O[E][1]=p[F]; end ; end ;
        ::L8::
        r7 = <K2>[1]  -- table-constant
        ::L9::
        r4 = "value"
        ::L10::
        r5 = r6(r8, r4, r7)
        ::L11::
        -- ARITH pc=11 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L12::
        return 
    end

---- proto root.1.3.7 (pid 14, T=8, consts=3, ins=12, children=[])
    -- constants: k1=1, k2="value", k3=504069321
    local function P_root_1_3_7(env, ...)
        local r1, r2, r3, r4, r5, r6, r7, r8
        ::L1::
        -- FORCHECK pc=1: numeric-for guard check + conditional jump
        ::L2::
        -- TFORLOOP pc=2: next = I(b, r7, G) protocol; jump computed
        ::L3::
        r3 = <K1>[1]  -- table-constant
        ::L4::
        r8 = 1
        ::L5::
        r7 = r8 + r3
        ::L6::
        -- OP15803 pc=6 end ; F=o[F]; do O[E][1]=p[F]; end ; end ;
        ::L7::
        r7 = <K2>[1]  -- table-constant
        ::L8::
        r3 = "value"
        ::L9::
        r8 = r7(r5, r3, r4)
        ::L10::
        -- UNOP pc=10 sub=53
        ::L11::
        return 
        ::L12::
        return
    end

---- proto root.1.4 (pid 15, T=16, consts=22, ins=39, children=['root.1.4.1', 'root.1.4.2', 'root.1.4.3', 'root.1.4.4'])
    -- constants: k1=0, k2="__call", k3="__tostring", k4="__concat", k5="__len", k6=12, k7=17, k8=29, k9=1, k10="LUAQ_META_STRING", k11=nil, k12=nil, k13=nil, k14=nil, k15=nil, k16="__le", k17="value", k18=7, k19=11, k20=2526004728, k21=3769697715, k22=770981102
    local function P_root_1_4(env, ...)
        local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16
        ::L1::
        r1 = 0
        ::L2::
        r13 = {r1}
        ::L3::
        r1 = <K1>[1]  -- table-constant
        ::L4::
        r15 = {}
        ::L5::
        r10 = {}
        ::L6::
        r16 = "__call"
        ::L7::
        r6 = r6(r45, r13, r4, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L8::
        r10[r16] = r4
        ::L9::
        r8 = "__tostring"
        ::L10::
        r3 = closure#2()
        ::L11::
        r10[r8] = r3
        ::L12::
        r9 = "__concat"
        ::L13::
        r0 = r8(r7, ?, ?, ?)
        ::L14::
        r10[r9] = r7
        ::L15::
        r6 = "__len"
        ::L16::
        r2 = r7()
        ::L17::
        r10[r6] = r2
        ::L18::
        r5 = r1(r15, r10, r14, ?, ?, ?, ?, ?, ?, ?, ?, ?)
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
        r14 = r9(r8, r2, r6)
        ::L25::
        r3 = r9[r6]
        ::L26::
        r16 = r9[r5]
        ::L27::
        r8 = <K2>[1]  -- table-constant
        ::L28::
        r3 = r3
        ::L29::
        r7 = 29
        ::L30::
        r9 = r7 == r3
        ::L31::
        r6 = r9
        ::L32::
        if None then goto L? end
        ::L33::
        -- TFORLOOP pc=33: next = I(b, r6, G) protocol; jump computed
        ::L100::
        return
        ::L101::
        r10 = 29
        ::L102::
        -- ARITH pc=102 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L103::
        -- TFORLOOP pc=103: next = I(b, r6, G) protocol; jump computed
        ::L104::
        -- FORCHECK pc=104: numeric-for guard check + conditional jump
        ::L105::
        -- TFORLOOP pc=105: next = I(b, r6, G) protocol; jump computed
    end

---- proto root.1.4.1 (pid 16, T=8, consts=1, ins=6, children=[])
    -- constants: k1=1
    local function P_root_1_4_1(env, ...)
        local r1, r2, r3, r4, r5, r6, r7, r8
        ::L1::
        r2 = <K1>[1]  -- table-constant
        ::L2::
        r4 = 1
        ::L3::
        -- ARITH pc=3 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L4::
        -- OP51566 pc=4 end ; do O[E][1]=p[o[F]]; end ; end ;
        ::L5::
        r4 = r5 + r3
        ::L6::
        return K?7
    end

---- proto root.1.4.2 (pid 17, T=1, consts=1, ins=2, children=[])
    -- constants: k1="LUAQ_META_STRING"
    local function P_root_1_4_2(env, ...)
        local r1
        ::L1::
        r1 = "LUAQ_META_STRING"
        ::L2::
        return 
    end

---- proto root.1.4.3 (pid 18, T=4, consts=1, ins=3, children=[])
    -- constants: k1="prefix:"
    local function P_root_1_4_3(env, ...)
        local r1, r2, r3, r4
        ::L1::
        r1 = "prefix:"
        ::L2::
        -- ARITH pc=2 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L3::
        return 
    end

---- proto root.1.4.4 (pid 19, T=1, consts=1, ins=2, children=[])
    -- constants: k1=19
    local function P_root_1_4_4(env, ...)
        local r1
        ::L1::
        r1 = 19
        ::L2::
        return 
    end

---- proto root.1.5 (pid 20, T=32, consts=20, ins=127, children=['root.1.5.1', 'root.1.5.2', 'root.1.5.3', 'root.1.5.4', 'root.1.5.5', 'root.1.5.6'])
    -- constants: k1=19, k2=nil, k3=23, k4="n", k5=5, k6=1, k7=true, k8=2, k9=612258, k10=3, k11=4, k12=612259, k13="string", k14=731, k15=559545809, k16=2992796709, k17=2304982092, k18=3357381557, k19=2039140813, k20=1252170418
    local function P_root_1_5(env, ...)
        local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32
        ::L1::
        r22 = <K1>[1]  -- table-constant
        ::L2::
        r0 = r27(r25, ?, ?)
        ::L3::
        r22 = r19(r27)
        ::L4::
        r29 = r19[r27]
        ::L5::
        r30 = r19[r28]
        ::L6::
        r27 = r19[r25]
        ::L7::
        r26 = r19[r26]
        ::L8::
        r23 = r30
        ::L9::
        r32 = r27
        ::L10::
        r31 = r26
        ::L11::
        r26 = <K2>[1]  -- table-constant
        ::L12::
        ?4 = ?7(K?4)
        ::L13::
        r30 = <K2>[1]  -- table-constant
        ::L14::
        r29 = 19
        ::L15::
        r26 = r29 == r23
        ::L16::
        r19 = r26
        ::L17::
        if None then goto L? end
        ::L18::
        -- TFORLOOP pc=18: next = I(b, r27, G) protocol; jump computed
        ::L19::
        ?9 = ?10(K?9)
        ::L20::
        return 
        ::L21::
        r28 = nil
        ::L22::
        r19 = r28 == r32
        ::L23::
        -- TFORLOOP pc=23: next = I(b, r27, G) protocol; jump computed
        ::L24::
        -- FORCHECK pc=24: numeric-for guard check + conditional jump
        ::L25::
        -- TFORLOOP pc=25: next = I(b, r27, G) protocol; jump computed
        ::L26::
        r30 = 731
        ::L27::
        -- ARITH pc=27 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L28::
        -- TFORLOOP pc=28: next = I(b, r27, G) protocol; jump computed
        ::L29::
        -- FORCHECK pc=29: numeric-for guard check + conditional jump
        ::L30::
        -- TFORLOOP pc=30: next = I(b, r27, G) protocol; jump computed
        ::L31::
        r11 = 23
        ::L32::
        -- ARITH pc=32 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L33::
        goto L33
        ::L34::
        r27 = r30(r18, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L35::
        r20 = <K3>[1]  -- table-constant
        ::L36::
        r11 = <K1>[1]  -- table-constant
        ::L37::
        r24 = r28()
        ::L38::
        r27 = r11(r24, r21, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L39::
        ?15 = ?12()
        ::L40::
        ?2 = ?12(K?2)
        ::L41::
        r22 = r28
        ::L42::
        r28 = <K2>[1]  -- table-constant
        ::L43::
        r21 = "n"
        ::L44::
        r24 = r22[r21]
        ::L45::
        r20 = 5
        ::L46::
        -- ARITH pc=46 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L47::
        r27 = r28(r11, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L48::
        r25 = <K2>[1]  -- table-constant
        ::L49::
        r11 = 1
        ::L50::
        r24 = r22[r11]
        ::L51::
        r18 = true
        ::L52::
        r21 = r18 == r24
        ::L53::
        ?3 = ?15(K?3)
        ::L54::
        r28 = <K2>[1]  -- table-constant
        ::L55::
        r21 = 2
        ::L56::
        r24 = r22[r21]
        ::L57::
        r20 = 612258
        ::L58::
        -- ARITH pc=58 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L59::
        r27 = r28(r11, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L60::
        r25 = <K2>[1]  -- table-constant
        ::L61::
        r11 = 3
        ::L62::
        r24 = r22[r11]
        ::L63::
        r18 = nil
        ::L64::
        -- ARITH pc=64 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L65::
        ?3 = ?15(K?3)
        ::L66::
        r28 = <K2>[1]  -- table-constant
        ::L67::
        r21 = 4
        ::L68::
        r24 = r22[r21]
        ::L69::
        r20 = 612259
        ::L70::
        -- ARITH pc=70 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L71::
        r27 = r28(r11, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L72::
        r25 = <K2>[1]  -- table-constant
        ::L73::
        r11 = 5
        ::L74::
        r24 = r22[r11]
        ::L75::
        r18 = nil
        ::L76::
        -- ARITH pc=76 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L77::
        ?3 = ?15(K?3)
        ::L78::
        r28 = {}
        ::L79::
        r18 = {r28}
        ::L80::
        r28 = <K1>[1]  -- table-constant
        ::L81::
        r21 = <K4>[1]  -- table-constant
        ::L82::
        r24 = nil
        ::L83::
        r11 = r18[1]
        ::L84::
        r28 = r20(r25, r21, r24)
        ::L85::
        r25 = r20[r27]
        ::L86::
        r26 = r20[r28]
        ::L87::
        r19 = <K2>[1]  -- table-constant
        ::L88::
        r25 = r25
        ::L89::
        -- UNOP pc=89 sub=24
        ::L90::
        r27 = r19(r20, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L91::
        r11 = <K2>[1]  -- table-constant
        ::L92::
        r20 = <K5>[1]  -- table-constant
        ::L93::
        r27 = r20(r26, r19, ?, ?)
        ::L94::
        r21 = "string"
        ::L95::
        r24 = r21 == r19
        ::L96::
        r27 = r11(r24, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L97::
        r28 = <K6>[1]  -- table-constant
        ::L98::
        r21 = closure#3(true, r18)
        ::L99::
        r24 = r26(r27)
        ::L100::
        r28 = r28(r21, r24, r19, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L101::
        r25 = r19[r27]
        ::L102::
        r27 = r19[r28]
        ::L103::
        r20 = <K2>[1]  -- table-constant
        ::L104::
        r25 = r25
        ::L105::
        -- UNOP pc=105 sub=24
        ::L106::
        r27 = r20(r19, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L107::
        r24 = <K2>[1]  -- table-constant
        ::L108::
        r19 = <K8>[1]  -- table-constant
        ::L109::
        r20 = r18[1]
        ::L110::
        r21 = r19(r28, r27)
        ::L111::
        r21 = r28()
        ::L112::
        ?14 = ?2()
        ::L113::
        r30 = <K6>[1]  -- table-constant
        ::L114::
        r0 = r31(r28, ?)
        ::L115::
        r21 = r32(r27)
        ::L116::
        r30 = r20(r28, r28)
        ::L117::
        r25 = r20[r27]
        ::L118::
        r17 = r20[r28]
        ::L119::
        r19 = <K2>[1]  -- table-constant
        ::L120::
        r25 = r25
        ::L121::
        r20 = r25
        ::L122::
        if None then goto L? end
        ::L123::
        -- TFORLOOP pc=123: next = I(b, r27, G) protocol; jump computed
        ::L124::
        r18 = r19
        ::L125::
        if None then goto L? end
        ::L126::
        goto L23
        ::L127::
        return
    end

---- proto root.1.5.1 (pid 21, T=4, consts=3, ins=4, children=[])
    -- constants: k1=19, k2=nil, k3=23
    local function P_root_1_5_1(env, ...)
        local r1, r2, r3, r4
        ::L1::
        r4 = 19
        ::L2::
        r2 = nil
        ::L3::
        r3 = 23
        ::L4::
        return K?3
    end

---- proto root.1.5.2 (pid 22, T=4, consts=3, ins=4, children=[])
    -- constants: k1=612258, k2=nil, k3=612259
    local function P_root_1_5_2(env, ...)
        local r1, r2, r3, r4
        ::L1::
        r4 = 612258
        ::L2::
        r1 = nil
        ::L3::
        r2 = 612259
        ::L4::
        return K?2, K?2
    end

---- proto root.1.5.3 (pid 23, T=4, consts=2, ins=6, children=[])
    -- constants: k1=nil, k2=1
    local function P_root_1_5_3(env, ...)
        local r1, r2, r3, r4
        ::L1::
        r2 = <K1>[1]  -- table-constant
        ::L2::
        r4 = nil
        ::L3::
        r3 = <K2>[1]  -- table-constant
        ::L4::
        r1 = 1
        ::L5::
        ?3 = ?4(K?2, K?3)
        ::L6::
        return 
    end

---- proto root.1.5.4 (pid 24, T=1, consts=0, ins=2, children=[])
    local function P_root_1_5_4(env, ...)
        local r1
        ::L1::
        r1 = <K1>[1]  -- table-constant
        ::L2::
        return 
    end

---- proto root.1.5.5 (pid 25, T=1, consts=1, ins=2, children=[])
    -- constants: k1=731
    local function P_root_1_5_5(env, ...)
        local r1
        ::L1::
        r1 = 731
        ::L2::
        return 
    end

---- proto root.1.5.6 (pid 26, T=1, consts=0, ins=2, children=[])
    local function P_root_1_5_6(env, ...)
        local r1
        ::L1::
        r1 = <K1>[1]  -- table-constant
        ::L2::
        return 
    end

---- proto root.1.6 (pid 27, T=16, consts=20, ins=133, children=['root.1.6.1'])
    -- constants: k1="#", k2=7, k3=nil, k4=9, k5=4, k6=false, k7=3, k8=11, k9=13, k10=1, k11="n", k12=2, k13=5, k14=10, k15=20, k16=30, k17=40, k18=1488165990, k19=1112860122, k20=3136179806
    local function P_root_1_6(env, ...)
        local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16
        ::L1::
        r14 = <K1>[1]  -- table-constant
        ::L2::
        r4 = <K2>[1]  -- table-constant
        ::L3::
        r3 = "#"
        ::L4::
        r10 = 7
        ::L5::
        r8 = nil
        ::L6::
        r7 = 9
        ::L7::
        r10 = r4(r3, r10, r8, r7, r8, r15, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L8::
        r1 = 4
        ::L9::
        -- ARITH pc=9 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L10::
        r14 = r14(r9, ?, ?, ?, ?, ?)
        ::L11::
        r11 = <K1>[1]  -- table-constant
        ::L12::
        r1 = <K2>[1]  -- table-constant
        ::L13::
        r6 = false
        ::L14::
        ?11 = ?9(K?4, K?11, K?11)
        ::L15::
        r3 = 3
        ::L16::
        -- ARITH pc=16 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L17::
        r14 = r11(r10, ?, ?, ?, ?)
        ::L18::
        r4 = 11
        ::L19::
        r3 = nil
        ::L20::
        r10 = 13
        ::L21::
        -- OP40286 pc=21 end ; do local p=E[1]; for G=1,#p do p[G]=o[p[G]]; end ; end ; I=o[I]; do local o=E[1]; local G=#o; 
        ::L22::
        r7 = <K3>[1]  -- table-constant
        ::L23::
        r8 = <K4>[1]  -- table-constant
        ::L24::
        r3 = 1
        ::L25::
        r4 = 4
        ::L26::
        r15 = r8(r16, r6, r3)
        ::L27::
        r15 = r9()
        ::L28::
        ?12 = ?14(K?12)
        ::L29::
        r11 = r1
        ::L30::
        r1 = <K1>[1]  -- table-constant
        ::L31::
        r15 = "n"
        ::L32::
        r4 = r11[r15]
        ::L33::
        r10 = 4
        ::L34::
        r3 = r10 == r4
        ::L35::
        r14 = r1(r3, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L36::
        r8 = <K1>[1]  -- table-constant
        ::L37::
        r3 = 1
        ::L38::
        r4 = r11[r3]
        ::L39::
        r9 = 11
        ::L40::
        r15 = r9 == r4
        ::L41::
        ?11 = ?4(K?11)
        ::L42::
        r1 = <K1>[1]  -- table-constant
        ::L43::
        r15 = 2
        ::L44::
        r4 = r11[r15]
        ::L45::
        r10 = nil
        ::L46::
        r3 = r10 == r4
        ::L47::
        ?14 = ?16(K?14)
        ::L48::
        r8 = <K1>[1]  -- table-constant
        ::L49::
        r3 = 3
        ::L50::
        r4 = r11[r3]
        ::L51::
        r9 = 13
        ::L52::
        -- ARITH pc=52 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L53::
        r14 = r8(r15, ?, ?, ?)
        ::L54::
        r1 = <K1>[1]  -- table-constant
        ::L55::
        r15 = 4
        ::L56::
        r4 = r11[r15]
        ::L57::
        r10 = nil
        ::L58::
        -- ARITH pc=58 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L59::
        r14 = r1(r3, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L60::
        r10 = r14(r14)
        ::L61::
        r3 = 1
        ::L62::
        r4 = nil
        ::L63::
        r15 = false
        ::L64::
        r1 = 5
        ::L65::
        r10 = r7(r3, r4, r15, r4, r1, r10, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L66::
        r14 = r7
        ::L67::
        r7 = <K1>[1]  -- table-constant
        ::L68::
        r9 = "n"
        ::L69::
        r15 = r14[r9]
        ::L70::
        -- ARITH pc=70 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L71::
        r14 = r7(r4, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L72::
        r10 = <K1>[1]  -- table-constant
        ::L73::
        r15 = r14[r3]
        ::L74::
        r9 = r3 == r15
        ::L75::
        r14 = r10(r9, ?, ?, ?, ?, ?)
        ::L76::
        r7 = <K1>[1]  -- table-constant
        ::L77::
        r9 = 2
        ::L78::
        r15 = r14[r9]
        ::L79::
        r3 = nil
        ::L80::
        -- ARITH pc=80 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L81::
        r14 = r7(r4, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L82::
        r10 = <K1>[1]  -- table-constant
        ::L83::
        r4 = 3
        ::L84::
        r15 = r14[r4]
        ::L85::
        r1 = false
        ::L86::
        r9 = r1 == r15
        ::L87::
        ?5 = ?6(K?5)
        ::L88::
        r7 = <K1>[1]  -- table-constant
        ::L89::
        r9 = 4
        ::L90::
        r15 = r14[r9]
        ::L91::
        r3 = nil
        ::L92::
        -- ARITH pc=92 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L93::
        r14 = r7(r4, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L94::
        r10 = <K1>[1]  -- table-constant
        ::L95::
        r4 = 5
        ::L96::
        r15 = r14[r4]
        ::L97::
        -- ARITH pc=97 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L98::
        ?5 = ?6(K?5)
        ::L99::
        r7 = <K3>[1]  -- table-constant
        ::L100::
        r1 = <K2>[1]  -- table-constant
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
        r1 = r2(r10, r9, r15, r4, r3)
        ::L107::
        r2 = r12()
        ::L108::
        ?7 = ?12(K?7)
        ::L109::
        r16 = r13
        ::L110::
        r13 = <K1>[1]  -- table-constant
        ::L111::
        r2 = "n"
        ::L112::
        r10 = r16[r2]
        ::L113::
        r4 = 2
        ::L114::
        -- ARITH pc=114 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L115::
        r14 = r13(r3, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L116::
        r15 = <K1>[1]  -- table-constant
        ::L117::
        r3 = 1
        ::L118::
        r10 = r16[r3]
        ::L119::
        r12 = 30
        ::L120::
        -- ARITH pc=120 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L121::
        r13 = r2
        ::L122::
        if None then goto L? end
        ::L123::
        -- TFORLOOP pc=123: next = I(b, r14, G) protocol; jump computed
        ::L124::
        -- FORCHECK pc=124: numeric-for guard check + conditional jump
        ::L125::
        -- TFORLOOP pc=125: next = I(b, r14, G) protocol; jump computed
        ::L126::
        r14 = r15(r13, ?)
        ::L127::
        return 
        ::L128::
        r1 = 2
        ::L129::
        r7 = r16[r1]
        ::L130::
        r5 = 40
        ::L131::
        r13 = r5 == r7
        ::L132::
        -- TFORLOOP pc=132: next = I(b, r14, G) protocol; jump computed
        ::L133::
        return
    end

---- proto root.1.6.1 (pid 28, T=4, consts=0, ins=4, children=[])
    local function P_root_1_6_1(env, ...)
        local r1, r2, r3, r4
        ::L1::
        r3 = <K1>[1]  -- table-constant
        ::L2::
        r4 = SENTINEL
        ::L3::
        ?1 = ?3()
        ::L4::
        return 
    end

---- proto root.1.7 (pid 29, T=16, consts=12, ins=118, children=['root.1.7.1', 'root.1.7.2'])
    -- constants: k1="value", k2=15, k3="nested", k4=28, k5=19, k6=4, k7=5, k8=6, k9=1, k10=2, k11=3, k12=4247890130
    local function P_root_1_7(env, ...)
        local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16
        ::L1::
        -- FORCHECK pc=1: numeric-for guard check + conditional jump
        ::L2::
        -- TFORLOOP pc=2: next = I(b, r1, G) protocol; jump computed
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
        r4 = <K1>[1]  -- table-constant
        ::L14::
        r1 = r4(r7, r13, ?, ?, ?, ?, ?)
        ::L15::
        r1 = {r13}
        ::L16::
        r13 = <K2>[1]  -- table-constant
        ::L17::
        r5 = <K3>[1]  -- table-constant
        ::L18::
        r4 = r1[1]
        ::L19::
        r2 = r5(r2, r4)
        ::L20::
        ?7 = ?0(K?7)
        ::L21::
        ?13 = ?7()
        ::L22::
        r10 = <K2>[1]  -- table-constant
        ::L23::
        r7 = <K4>[1]  -- table-constant
        ::L24::
        r2 = r1[1]
        ::L25::
        r7 = r9(r1)
        ::L26::
        ?4 = ?0(K?4)
        ::L27::
        ?10 = ?4()
        ::L28::
        r5 = <K2>[1]  -- table-constant
        ::L29::
        r4 = <K5>[1]  -- table-constant
        ::L30::
        r9 = closure#1(r1)
        ::L31::
        ?9 = ?1(K?1)
        ::L32::
        -- UNOP pc=32 sub=24
        ::L33::
        r1 = r5(r7, ?, ?, ?, ?, ?, ?)
        ::L34::
        r10 = <K2>[1]  -- table-constant
        ::L35::
        r7 = r1[1]
        ::L36::
        r2 = "value"
        ::L37::
        r9 = r7[r2]
        ::L38::
        r5 = 15
        ::L39::
        -- ARITH pc=39 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L40::
        r1 = r10(r4, ?, ?, ?)
        ::L41::
        r13 = <K6>[1]  -- table-constant
        ::L42::
        r5 = r1[1]
        ::L43::
        ?5 = ?1(K?1)
        ::L44::
        r9 = r4
        ::L45::
        r4 = <K2>[1]  -- table-constant
        ::L46::
        r5 = <K3>[1]  -- table-constant
        ::L47::
        r2 = r1[1]
        ::L48::
        r2 = r7(r9, r2, r5, ?, ?, ?, ?, ?, ?)
        ::L49::
        -- UNOP pc=49 sub=24
        ::L50::
        r1 = r4(r10, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L51::
        r12 = <K2>[1]  -- table-constant
        ::L52::
        r10 = <K4>[1]  -- table-constant
        ::L53::
        r1 = r10(r9, r2, ?, ?, ?, ?, ?, ?, ?)
        ::L54::
        -- UNOP pc=54 sub=24
        ::L55::
        r1 = r12(r13, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L56::
        r5 = <K2>[1]  -- table-constant
        ::L57::
        r2 = "value"
        ::L58::
        r7 = r9[r2]
        ::L59::
        r12 = 15
        ::L60::
        r10 = r12 == r7
        ::L61::
        r1 = r5(r10, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L62::
        r10 = 19
        ::L63::
        r9[r2] = r10
        ::L64::
        r10 = <K2>[1]  -- table-constant
        ::L65::
        r7 = r9[r2]
        ::L66::
        r13 = 19
        ::L67::
        r2 = r13 == r7
        ::L68::
        ?10 = ?2(K?10)
        ::L69::
        r5 = <K2>[1]  -- table-constant
        ::L70::
        r13 = r1[1]
        ::L71::
        r2 = "value"
        ::L72::
        r7 = r13[r2]
        ::L73::
        r12 = 15
        ::L74::
        -- ARITH pc=74 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L75::
        ?5 = ?4(K?5)
        ::L76::
        r10 = <K2>[1]  -- table-constant
        ::L77::
        r12 = <K3>[1]  -- table-constant
        ::L78::
        r7 = "nested"
        ::L79::
        r2 = r9[r7]
        ::L80::
        r13 = r1[1]
        ::L81::
        r11 = r13[r7]
        ::L82::
        r6 = r12(r2, r2)
        ::L83::
        ?8 = ?0(K?8)
        ::L84::
        ?10 = ?8()
        ::L85::
        r3 = <K1>[1]  -- table-constant
        ::L86::
        r8 = 4
        ::L87::
        r6 = 5
        ::L88::
        r11 = 6
        ::L89::
        r8 = r3(r6, r11, r5, ?, ?, ?)
        ::L90::
        r1 = r3(r5, r13, ?, ?, ?)
        ::L91::
        r2 = {r13}
        ::L92::
        r13 = <K2>[1]  -- table-constant
        ::L93::
        r5 = r2[1]
        ::L94::
        r11 = 1
        ::L95::
        r6 = r5[r11]
        ::L96::
        -- ARITH pc=96 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L97::
        r1 = r13(r8, ?, ?, ?, ?, ?, ?, ?)
        ::L98::
        r7 = <K2>[1]  -- table-constant
        ::L99::
        r3 = r2[1]
        ::L100::
        r8 = 2
        ::L101::
        r6 = r3[r8]
        ::L102::
        r5 = 5
        ::L103::
        -- ARITH pc=103 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L104::
        r1 = r7(r11, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L105::
        r13 = <K2>[1]  -- table-constant
        ::L106::
        r5 = r2[1]
        ::L107::
        r11 = 3
        ::L108::
        r6 = r5[r11]
        ::L109::
        r3 = 6
        ::L110::
        -- ARITH pc=110 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L111::
        r1 = r13(r8, ?, ?, ?, ?, ?, ?, ?)
        ::L112::
        r7 = <K2>[1]  -- table-constant
        ::L113::
        r3 = <K5>[1]  -- table-constant
        ::L114::
        r8 = closure#2(r2)
        ::L115::
        r1 = r6(r8, r3, ?, ?, ?, ?, ?, ?)
        ::L116::
        -- UNOP pc=116 sub=24
        ::L117::
        r1 = r7(r11, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L118::
        return 
    end

---- proto root.1.7.1 (pid 30, T=4, consts=2, ins=5, children=[])
    -- constants: k1="value", k2=42
    local function P_root_1_7_1(env, ...)
        local r1, r2, r3, r4
        ::L1::
        r1 = <K1>[1]  -- table-constant
        ::L2::
        r3 = "value"
        ::L3::
        r4 = 42
        ::L4::
        r1[r3] = r4
        ::L5::
        return 
    end

---- proto root.1.7.2 (pid 31, T=4, consts=2, ins=5, children=[])
    -- constants: k1=4, k2=7
    local function P_root_1_7_2(env, ...)
        local r1, r2, r3, r4
        ::L1::
        r2 = <K1>[1]  -- table-constant
        ::L2::
        r4 = 4
        ::L3::
        r3 = 7
        ::L4::
        r2[r4] = r3
        ::L5::
        return 
    end

---- proto root.1.8 (pid 32, T=16, consts=15, ins=132, children=['root.1.8.1', 'root.1.8.2'])
    -- constants: k1="suspended", k2=612258, k3="n", k4=4, k5=1, k6=true, k7=2, k8=612259, k9=3, k10=nil, k11=612260, k12=612261, k13=612262, k14="dead", k15=2716676782
    local function P_root_1_8(env, ...)
        local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16
        ::L1::
        -- FORCHECK pc=1: numeric-for guard check + conditional jump
        ::L2::
        -- TFORLOOP pc=2: next = I(b, r8, G) protocol; jump computed
        ::L3::
        r7 = <K1>[1]  -- table-constant
        ::L4::
        r8 = r8(r43, r7, r4, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L5::
        r8 = r7(r4, r2, ?, ?, ?)
        ::L6::
        r5 = r2
        ::L7::
        r2 = <K3>[1]  -- table-constant
        ::L8::
        r4 = <K4>[1]  -- table-constant
        ::L9::
        ?4 = ?1(K?1)
        ::L10::
        r6 = "suspended"
        ::L11::
        -- ARITH pc=11 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L12::
        r8 = r2(r16, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L13::
        r14 = <K5>[1]  -- table-constant
        ::L14::
        r6 = <K6>[1]  -- table-constant
        ::L15::
        r8 = 612258
        ::L16::
        r7 = r6(r5, r8, r7, ?)
        ::L17::
        ?2 = ?5()
        ::L18::
        ?5 = ?11(K?5)
        ::L19::
        r3 = r2
        ::L20::
        r2 = <K3>[1]  -- table-constant
        ::L21::
        r7 = "n"
        ::L22::
        r8 = r3[r7]
        ::L23::
        r6 = 4
        ::L24::
        -- ARITH pc=24 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L25::
        r8 = r2(r16, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L26::
        r14 = <K3>[1]  -- table-constant
        ::L27::
        r16 = 1
        ::L28::
        r8 = r3[r16]
        ::L29::
        r4 = true
        ::L30::
        r7 = r4 == r8
        ::L31::
        ?11 = ?2(K?11)
        ::L32::
        r2 = <K3>[1]  -- table-constant
        ::L33::
        r7 = 2
        ::L34::
        r8 = r3[r7]
        ::L35::
        r6 = 612259
        ::L36::
        -- ARITH pc=36 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L37::
        ?7 = ?9(K?7)
        ::L38::
        r14 = <K3>[1]  -- table-constant
        ::L39::
        r16 = 3
        ::L40::
        r8 = r3[r16]
        ::L41::
        r4 = nil
        ::L42::
        r7 = r4 == r8
        ::L43::
        ?11 = ?2(K?11)
        ::L44::
        r2 = <K3>[1]  -- table-constant
        ::L45::
        r7 = 4
        ::L46::
        r8 = r3[r7]
        ::L47::
        r6 = 612260
        ::L48::
        r16 = r6 == r8
        ::L49::
        ?7 = ?9(K?7)
        ::L50::
        r14 = <K3>[1]  -- table-constant
        ::L51::
        r6 = <K4>[1]  -- table-constant
        ::L52::
        r8 = r6(r5, r8, ?, ?)
        ::L53::
        r4 = "suspended"
        ::L54::
        r7 = r4 == r8
        ::L55::
        r8 = r14(r7, ?)
        ::L56::
        r2 = <K5>[1]  -- table-constant
        ::L57::
        r4 = <K6>[1]  -- table-constant
        ::L58::
        r8 = 612258
        ::L59::
        r7 = r4(r5, r8, r16, ?)
        ::L60::
        ?3 = ?0(K?3)
        ::L61::
        ?11 = ?3(K?11)
        ::L62::
        r15 = r14
        ::L63::
        r14 = <K3>[1]  -- table-constant
        ::L64::
        r16 = "n"
        ::L65::
        r8 = r15[r16]
        ::L66::
        r4 = 4
        ::L67::
        r7 = r4 == r8
        ::L68::
        ?11 = ?2(K?11)
        ::L69::
        r2 = <K3>[1]  -- table-constant
        ::L70::
        r7 = 1
        ::L71::
        r8 = r15[r7]
        ::L72::
        r6 = true
        ::L73::
        r16 = r6 == r8
        ::L74::
        r8 = r2(r16, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L75::
        r14 = <K3>[1]  -- table-constant
        ::L76::
        r16 = 2
        ::L77::
        r8 = r15[r16]
        ::L78::
        r4 = 612261
        ::L79::
        -- ARITH pc=79 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L80::
        r8 = r14(r7, ?)
        ::L81::
        r2 = <K3>[1]  -- table-constant
        ::L82::
        r7 = 3
        ::L83::
        r8 = r15[r7]
        ::L84::
        r6 = nil
        ::L85::
        -- ARITH pc=85 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L86::
        ?7 = ?9(K?7)
        ::L87::
        r14 = <K3>[1]  -- table-constant
        ::L88::
        r16 = 4
        ::L89::
        r8 = r15[r16]
        ::L90::
        r4 = 612262
        ::L91::
        -- ARITH pc=91 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L92::
        r8 = r14(r7, ?)
        ::L93::
        r2 = <K3>[1]  -- table-constant
        ::L94::
        r4 = <K4>[1]  -- table-constant
        ::L95::
        r8 = r4(r5, r8, ?, ?)
        ::L96::
        r6 = "dead"
        ::L97::
        -- ARITH pc=97 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L98::
        r8 = r2(r16, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L99::
        r14 = <K6>[1]  -- table-constant
        ::L100::
        r8 = r14(r5, r16, ?, ?)
        ::L101::
        r8 = r16
        ::L102::
        r16 = <K3>[1]  -- table-constant
        ::L103::
        -- UNOP pc=103 sub=24
        ::L104::
        ?9 = ?11(K?9)
        ::L105::
        r7 = <K1>[1]  -- table-constant
        ::L106::
        r8 = r7(r43, r7, r14, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L107::
        ?11 = ?1(K?1)
        ::L108::
        r16 = r6
        ::L109::
        r6 = <K3>[1]  -- table-constant
        ::L110::
        r14 = <K6>[1]  -- table-constant
        ::L111::
        r14 = r4(r8)
        ::L112::
        ?5 = ?7()
        ::L113::
        ?3 = ?7()
        ::L114::
        r1 = <K3>[1]  -- table-constant
        ::L115::
        r2 = <K4>[1]  -- table-constant
        ::L116::
        r8 = r7(r16, r2, ?, ?, ?, ?, ?, ?, ?)
        ::L117::
        r6 = "suspended"
        ::L118::
        -- ARITH pc=118 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L119::
        r8 = r1(r14, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L120::
        r13 = <K3>[1]  -- table-constant
        ::L121::
        r6 = <K7>[1]  -- table-constant
        ::L122::
        r7 = r6(r8)
        ::L123::
        ?2 = ?5()
        ::L124::
        ?12 = ?5()
        ::L125::
        r2 = <K3>[1]  -- table-constant
        ::L126::
        r4 = <K4>[1]  -- table-constant
        ::L127::
        r8 = r14(r16, r4, ?, ?, ?, ?, ?, ?, ?)
        ::L128::
        r13 = "dead"
        ::L129::
        -- ARITH pc=129 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L130::
        r8 = r2(r6, ?, ?)
        ::L131::
        return 
        ::L132::
        return
    end

---- proto root.1.8.1 (pid 33, T=16, consts=6, ins=17, children=[])
    -- constants: k1=1, k2=nil, k3=2, k4=3, k5=4, k6=594915542
    local function P_root_1_8_1(env, ...)
        local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16
        ::L1::
        -- FORCHECK pc=1: numeric-for guard check + conditional jump
        ::L2::
        -- TFORLOOP pc=2: next = I(b, r8, G) protocol; jump computed
        ::L3::
        r8 = <K1>[1]  -- table-constant
        ::L4::
        r6 = 1
        ::L5::
        -- ARITH pc=5 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L6::
        r5 = nil
        ::L7::
        r4 = 2
        ::L8::
        -- ARITH pc=8 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L9::
        ?7 = ?4(K?3, K?4)
        ::L10::
        r3 = r1
        ::L11::
        r1 = r1
        ::L12::
        r2 = 3
        ::L13::
        -- ARITH pc=13 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L14::
        r7 = 4
        ::L15::
        -- ARITH pc=15 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L16::
        return K?4
        ::L17::
        return
    end

---- proto root.1.8.2 (pid 34, T=4, consts=2, ins=5, children=[])
    -- constants: k1=19, k2=23
    local function P_root_1_8_2(env, ...)
        local r1, r2, r3, r4
        ::L1::
        r2 = <K1>[1]  -- table-constant
        ::L2::
        r1 = 19
        ::L3::
        r1 = r2(r1)
        ::L4::
        r3 = 23
        ::L5::
        return 
    end

---- proto root.1.9 (pid 35, T=16, consts=10, ins=59, children=['root.1.9.1'])
    -- constants: k1=0, k2=3, k3=7, k4=1, k5="n", k6=2, k7=10, k8=nil, k9=21, k10=37575911
    local function P_root_1_9(env, ...)
        local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16
        ::L1::
        -- FORCHECK pc=1: numeric-for guard check + conditional jump
        ::L2::
        -- TFORLOOP pc=2: next = I(b, r14, G) protocol; jump computed
        ::L3::
        r6 = 0
        ::L4::
        r15 = {r6}
        ::L5::
        r6 = <K1>[1]  -- table-constant
        ::L6::
        r13 = r14(r45, r15, r43, r13, r5, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L7::
        r14 = r9(r5, r6, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L8::
        r12 = r9
        ::L9::
        r9 = <K3>[1]  -- table-constant
        ::L10::
        r6 = 3
        ::L11::
        r11 = 7
        ::L12::
        r12 = r14(r13, r6)
        ::L13::
        r14 = r16()
        ::L14::
        ?6 = ?5(K?6)
        ::L15::
        r13 = r10
        ::L16::
        r10 = <K4>[1]  -- table-constant
        ::L17::
        r16 = r15[1]
        ::L18::
        r11 = 1
        ::L19::
        r14 = r11 == r16
        ::L20::
        r14 = r10(r14)
        ::L21::
        r6 = <K4>[1]  -- table-constant
        ::L22::
        r14 = "n"
        ::L23::
        r16 = r13[r14]
        ::L24::
        r5 = 2
        ::L25::
        r10 = r5 == r16
        ::L26::
        ?9 = ?5(K?9)
        ::L27::
        r9 = <K4>[1]  -- table-constant
        ::L28::
        r16 = r13[r11]
        ::L29::
        r11 = 10
        ::L30::
        -- ARITH pc=30 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L31::
        r14 = r9(r14)
        ::L32::
        r6 = <K4>[1]  -- table-constant
        ::L33::
        r16 = r13[r5]
        ::L34::
        r5 = nil
        ::L35::
        r10 = r5 == r16
        ::L36::
        r14 = r6(r10, ?, ?, ?, ?)
        ::L37::
        r9 = <K3>[1]  -- table-constant
        ::L38::
        r0 = r12(r10, ?, ?, ?, ?)
        ::L39::
        ?5 = ?3()
        ::L40::
        ?1 = ?3(K?1)
        ::L41::
        r11 = r14
        ::L42::
        r14 = <K4>[1]  -- table-constant
        ::L43::
        r16 = r15[1]
        ::L44::
        r5 = 2
        ::L45::
        r10 = r5 == r16
        ::L46::
        r14 = r14(r10, ?, ?, ?, ?)
        ::L47::
        r9 = <K4>[1]  -- table-constant
        ::L48::
        r10 = "n"
        ::L49::
        r16 = r11[r10]
        ::L50::
        r6 = 1
        ::L51::
        r14 = r6 == r16
        ::L52::
        r14 = r9(r14)
        ::L53::
        r8 = <K4>[1]  -- table-constant
        ::L54::
        r16 = r11[r6]
        ::L55::
        r5 = 21
        ::L56::
        r10 = r5 == r16
        ::L57::
        r14 = r8(r10, ?, ?, ?, ?)
        ::L58::
        return 
        ::L59::
        return
    end

---- proto root.1.9.1 (pid 36, T=8, consts=3, ins=16, children=[])
    -- constants: k1=1, k2=nil, k3=1351360500
    local function P_root_1_9_1(env, ...)
        local r1, r2, r3, r4, r5, r6, r7, r8
        ::L1::
        -- FORCHECK pc=1: numeric-for guard check + conditional jump
        ::L2::
        -- TFORLOOP pc=2: next = I(b, r2, G) protocol; jump computed
        ::L3::
        r5 = <K1>[1]  -- table-constant
        ::L4::
        r6 = 1
        ::L5::
        -- ARITH pc=5 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L6::
        -- OP26425 pc=6 end ; F=o[F]; do O[E][1]=p[F]; end ; end ;
        ::L7::
        r2 = <K2>[1]  -- table-constant
        ::L8::
        r5 = r3 + r4
        ::L9::
        r7 = nil
        ::L10::
        r1 = r2(r5, r7, ?, ?, ?, ?)
        ::L11::
        r8 = <K1>[1]  -- table-constant
        ::L12::
        -- ARITH pc=12 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L13::
        -- OP26425 pc=13 end ; F=o[F]; do O[E][1]=p[F]; end ; end ;
        ::L14::
        r7 = r3 * r4
        ::L15::
        return 
        ::L16::
        return
    end

---- proto root.1.10 (pid 37, T=16, consts=7, ins=70, children=['root.1.10.1'])
    -- constants: k1=71, k2=113, k3="__index", k4=223, k5=nil, k6="table", k7=1344290215
    local function P_root_1_10(env, ...)
        local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16
        ::L1::
        -- FORCHECK pc=1: numeric-for guard check + conditional jump
        ::L2::
        -- TFORLOOP pc=2: next = I(b, r6, G) protocol; jump computed
        ::L3::
        return
        ::L4::
        r8 = {}
        ::L5::
        r16 = {}
        ::L6::
        r14 = <K1>[1]  -- table-constant
        ::L7::
        r2 = <K2>[1]  -- table-constant
        ::L8::
        r2 = r1(r5, r8)
        ::L9::
        ?6 = ?8()
        ::L10::
        ?8 = ?9()
        ::L11::
        r5 = <K1>[1]  -- table-constant
        ::L12::
        r3 = <K2>[1]  -- table-constant
        ::L13::
        ?11 = ?3(K?2)
        ::L14::
        -- UNOP pc=14 sub=24
        ::L15::
        r6 = r5(r2, ?, ?, ?, ?)
        ::L16::
        r14 = <K3>[1]  -- table-constant
        ::L17::
        r6 = 71
        ::L18::
        r7 = 113
        ::L19::
        r8 = r14(r8, r6, r7)
        ::L20::
        r1 = <K3>[1]  -- table-constant
        ::L21::
        r6 = 71
        ::L22::
        r8 = r1(r16, r6, r7, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L23::
        r14 = <K1>[1]  -- table-constant
        ::L24::
        r2 = <K4>[1]  -- table-constant
        ::L25::
        ?1 = ?3(K?2, K?1)
        ::L26::
        -- ARITH pc=26 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L27::
        ?9 = ?8(K?9)
        ::L28::
        r13 = <K1>[1]  -- table-constant
        ::L29::
        r5 = <K4>[1]  -- table-constant
        ::L30::
        r5 = r7(r16, r6, r5, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L31::
        r2 = 113
        ::L32::
        -- ARITH pc=32 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L33::
        r6 = r13(r6)
        ::L34::
        r14 = <K1>[1]  -- table-constant
        ::L35::
        r2 = <K2>[1]  -- table-constant
        ::L36::
        ?11 = ?3(K?2, K?11)
        ::L37::
        -- UNOP pc=37 sub=24
        ::L38::
        ?9 = ?8(K?9)
        ::L39::
        r5 = <K5>[1]  -- table-constant
        ::L40::
        r3 = {}
        ::L41::
        r1 = {}
        ::L42::
        r7 = "__index"
        ::L43::
        r6 = closure#1()
        ::L44::
        r1[r7] = r6
        ::L45::
        ?6 = ?8(K?2, K?6)
        ::L46::
        r14 = r2
        ::L47::
        r2 = <K1>[1]  -- table-constant
        ::L48::
        r7 = 71
        ::L49::
        r1 = r14[r7]
        ::L50::
        r5 = 223
        ::L51::
        r3 = r5 == r1
        ::L52::
        r6 = r2(r3, ?, ?, ?, ?, ?, ?, ?)
        ::L53::
        r13 = <K1>[1]  -- table-constant
        ::L54::
        r5 = <K4>[1]  -- table-constant
        ::L55::
        r5 = r5(r14, r7, r7, ?, ?, ?, ?, ?, ?)
        ::L56::
        r2 = nil
        ::L57::
        -- ARITH pc=57 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L58::
        r6 = r13(r6)
        ::L59::
        r4 = <K1>[1]  -- table-constant
        ::L60::
        r2 = <K2>[1]  -- table-constant
        ::L61::
        r1 = r2(r5, r8)
        ::L62::
        r1 = r3()
        ::L63::
        ?8 = ?7()
        ::L64::
        r5 = <K1>[1]  -- table-constant
        ::L65::
        r3 = <K6>[1]  -- table-constant
        ::L66::
        r6 = r3(r14, r7, ?, ?, ?, ?, ?, ?, ?)
        ::L67::
        r2 = "table"
        ::L68::
        -- ARITH pc=68 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L69::
        r6 = r5(r6)
        ::L70::
        return 
    end

---- proto root.1.10.1 (pid 38, T=8, consts=8, ins=17, children=[])
    -- constants: k1=71, k2=223, k3=nil, k4=2463629812, k5=3366963898, k6=358334705, k7=3020177500, k8=3940514600
    local function P_root_1_10_1(env, ...)
        local r1, r2, r3, r4, r5, r6, r7, r8
        ::L1::
        -- FORCHECK pc=1: numeric-for guard check + conditional jump
        ::L2::
        -- TFORLOOP pc=2: next = I(b, r8, G) protocol; jump computed
        ::L3::
        r8 = 223
        ::L4::
        -- TFORLOOP pc=4: next = I(b, r8, G) protocol; jump computed
        ::L5::
        ?1(K?1)
        ::L7::
        goto L7
        ::L8::
        -- FORCHECK pc=8: numeric-for guard check + conditional jump
        ::L9::
        -- TFORLOOP pc=9: next = I(b, r8, G) protocol; jump computed
        ::L10::
        return 
        ::L11::
        r5 = nil
        ::L12::
        -- TFORLOOP pc=12: next = I(b, r8, G) protocol; jump computed
        ::L13::
        return
        ::L14::
        r6 = 71
        ::L15::
        -- ARITH pc=15 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L16::
        r8 = r7
        ::L17::
        if None then goto L? end
        ::L18::
        -- TFORLOOP pc=18: next = I(b, r8, G) protocol; jump computed
    end

---- proto root.1.11 (pid 39, T=16, consts=8, ins=31, children=['root.1.11.1'])
    -- constants: k1=nil, k2="Destroy", k3=true, k4=2119308049, k5=1180964952, k6=2498118028, k7=1950327981, k8=2323454627
    local function P_root_1_11(env, ...)
        local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16
        ::L1::
        r5 = nil
        ::L2::
        r8 = {r5}
        ::L3::
        r5 = <K1>[1]  -- table-constant
        ::L4::
        r2 = closure#1(r8, nil)
        ::L5::
        r1 = r5(r2)
        ::L6::
        r7 = r1[r2]
        ::L7::
        r6 = r1[r1]
        ::L8::
        r4 = r7
        ::L9::
        r10 = r6
        ::L10::
        r6 = r8[1]
        ::L11::
        if None then goto L? end
        ::L12::
        -- TFORLOOP pc=12: next = I(b, r2, G) protocol; jump computed
        ::L13::
        -- FORCHECK pc=13: numeric-for guard check + conditional jump
        ::L14::
        -- TFORLOOP pc=14: next = I(b, r2, G) protocol; jump computed
        ::L15::
        r3 = true
        ::L16::
        r1 = r3 == r10
        ::L17::
        goto L22
        ::L18::
        r7 = r8[1]
        ::L19::
        r1 = "Destroy"
        ::L20::
        r2 = r7[r1]
        ::L21::
        ?1 = ?8(K?1)
        ::L22::
        -- TFORLOOP pc=22: next = I(b, r2, G) protocol; jump computed
        ::L23::
        -- FORCHECK pc=23: numeric-for guard check + conditional jump
        ::L24::
        -- TFORLOOP pc=24: next = I(b, r2, G) protocol; jump computed
        ::L25::
        r5 = <K2>[1]  -- table-constant
        ::L26::
        r1 = r4
        ::L27::
        if None then goto L? end
        ::L28::
        -- TFORLOOP pc=28: next = I(b, r2, G) protocol; jump computed
        ::L29::
        return
        ::L30::
        r2 = r5(r1, ?)
        ::L31::
        return 
    end

---- proto root.1.11.1 (pid 40, T=64, consts=34, ins=126, children=[])
    -- constants: k1="Instance", k2="new", k3="FloatCurve", k4="FloatCurveKey", k5="Enum", k6="KeyInterpolationMode", k7="Linear", k8=0.125, k9=1.5, k10=0.625, k11=3.5, k12="typeof", k13="Interpolation", k14=false, k15=1, k16=2, k17="SetKeys", k18="Length", k19="GetKeys", k20="Time", k21="GetKeyAtIndex", k22="Value", k23="GetValueAtTime", k24=0.375, k25=2.5, k26=1955257552, k27=2613162005, k28=2777735732, k29=1140476509, k30=2719276968, k31=2694802483, k32=1477265473, k33=2298605674, k34=2834185397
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
        r7 = r5(r35, r34, r5, r7, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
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
        ?31 = ?3(K?3, K?3)
        ::L18::
        r27 = 0.625
        ::L19::
        r30 = 3.5
        ::L20::
        r5 = r1(r27, r30, r25, r11, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L21::
        r21 = r34
        ::L22::
        r3 = r1
        ::L23::
        r1 = env["typeof"]
        ::L24::
        r7 = r30(r34, r1, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L25::
        r4 = "FloatCurveKey"
        ::L26::
        -- ARITH pc=26 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L27::
        r34 = r27
        ::L28::
        if r27 then goto L? end
        ::L29::
        -- TFORLOOP pc=29: next = I(b, r7, G) protocol; jump computed
        ::L30::
        r5 = r17
        ::L31::
        if None then goto L? end
        ::L32::
        -- TFORLOOP pc=32: next = I(b, r7, G) protocol; jump computed
        ::L33::
        r33 = <K1>[1]  -- table-constant
        ::L34::
        r6 = "GetKeyAtIndex"
        ::L35::
        r23 = r33[r6]
        ::L36::
        r31 = 1
        ::L37::
        ?25 = ?39(K?2, K?25)
        ::L38::
        r20 = "Value"
        ::L39::
        r2 = r10[r20]
        ::L40::
        r16 = 1.5
        ::L41::
        r36 = r16 == r2
        ::L42::
        goto L48
        ::L43::
        r17 = <K1>[1]  -- table-constant
        ::L44::
        r1 = "Length"
        ::L45::
        r9 = r17[r1]
        ::L46::
        r24 = 2
        ::L47::
        r30 = r24 ~= r9
        ::L48::
        goto L69
        ::L49::
        r40 = r36
        ::L50::
        if None then goto L? end
        ::L51::
        goto L75
        ::L52::
        r14 = <K2>[1]  -- table-constant
        ::L53::
        r25 = 1
        ::L54::
        r12 = 2
        ::L55::
        r5 = "Linear"
        ::L56::
        r6 = r14(r11, r25, r12, r5, r35, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L57::
        if None then goto L? end
        ::L58::
        -- TFORLOOP pc=58: next = I(b, r7, G) protocol; jump computed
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
        r5 = r7 == r15
        ::L65::
        goto L85
        ::L66::
        if None then goto L? end
        ::L67::
        goto L73
        ::L68::
        r34 = false
        ::L69::
        return 
        ::L70::
        if None then goto L? end
        ::L71::
        goto L83
        ::L72::
        -- FORCHECK pc=72: numeric-for guard check + conditional jump
        ::L73::
        goto L90
        ::L74::
        r14 = false
        ::L75::
        return 
        ::L76::
        r32 = <K1>[1]  -- table-constant
        ::L77::
        r22 = "GetValueAtTime"
        ::L78::
        r28 = r32[r22]
        ::L79::
        r19 = 0.375
        ::L80::
        r8 = r39(r32, r19, r28, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L81::
        r18 = 2.5
        ::L82::
        -- ARITH pc=82 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L83::
        -- TFORLOOP pc=83: next = I(b, r7, G) protocol; jump computed
        ::L84::
        r13 = false
        ::L85::
        return 
        ::L86::
        r36 = r5
        ::L87::
        if None then goto L? end
        ::L88::
        -- TFORLOOP pc=88: next = I(b, r7, G) protocol; jump computed
        ::L89::
        -- FORCHECK pc=89: numeric-for guard check + conditional jump
        ::L90::
        -- TFORLOOP pc=90: next = I(b, r7, G) protocol; jump computed
        ::L91::
        r5 = "Interpolation"
        ::L92::
        r12 = r21[r5]
        ::L93::
        -- ARITH pc=93 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L94::
        -- TFORLOOP pc=94: next = I(b, r7, G) protocol; jump computed
        ::L95::
        r34 = <K1>[1]  -- table-constant
        ::L96::
        r35 = "SetKeys"
        ::L97::
        r3 = r8(r21, r8, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L98::
        r5 = r34[r35]
        ::L99::
        ?2 = ?40(K?2, K?2)
        ::L100::
        r27 = 2
        ::L101::
        r4 = r27 ~= r14
        ::L102::
        r30 = r4
        ::L103::
        if r4 then goto L? end
        ::L104::
        goto L125
        ::L105::
        return
        ::L106::
        r13 = <K1>[1]  -- table-constant
        ::L107::
        r24 = "GetKeys"
        ::L108::
        r26 = r13[r24]
        ::L109::
        r7 = r26(r13, r9, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L110::
        r1 = r9
        ::L111::
        r9 = r9
        ::L112::
        -- UNOP pc=112 sub=26
        ::L113::
        r13 = 2
        ::L114::
        -- ARITH pc=114 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L115::
        r17 = r24
        ::L116::
        if None then goto L? end
        ::L117::
        -- TFORLOOP pc=117: next = I(b, r7, G) protocol; jump computed
        ::L118::
        return 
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
        r17 = r12 == r8
        ::L125::
        goto L29
        ::L126::
        -- FORCHECK pc=126: numeric-for guard check + conditional jump
        ::L127::
        -- TFORLOOP pc=127: next = I(b, r7, G) protocol; jump computed
    end

---- proto root.1.12 (pid 41, T=2, consts=2, ins=25, children=[])
    -- constants: k1=true, k2=2153218089
    local function P_root_1_12(env, ...)
        local r1, r2
        ::L1::
        -- FORCHECK pc=1: numeric-for guard check + conditional jump
        ::L2::
        -- TFORLOOP pc=2: next = I(b, r2, G) protocol; jump computed
        ::L3::
        return
        ::L4::
        r2 = <K1>[1]  -- table-constant
        ::L5::
        r0 = r2()
        ::L6::
        r1 = <K2>[1]  -- table-constant
        ::L7::
        r0 = r1()
        ::L8::
        r2 = <K3>[1]  -- table-constant
        ::L9::
        r0 = r2()
        ::L10::
        r1 = <K4>[1]  -- table-constant
        ::L11::
        r0 = r1()
        ::L12::
        r2 = <K5>[1]  -- table-constant
        ::L13::
        r0 = r2()
        ::L14::
        r1 = <K6>[1]  -- table-constant
        ::L15::
        r0 = r1()
        ::L16::
        r2 = <K7>[1]  -- table-constant
        ::L17::
        r0 = r2()
        ::L18::
        r1 = <K8>[1]  -- table-constant
        ::L19::
        r0 = r1()
        ::L20::
        r2 = <K9>[1]  -- table-constant
        ::L21::
        r0 = r2()
        ::L22::
        r1 = <K10>[1]  -- table-constant
        ::L23::
        r0 = r1()
        ::L24::
        r2 = true
        ::L25::
        return 
    end

---- proto root.2 (pid 42, T=128, consts=115, ins=1050, children=['root.2.1', 'root.2.2', 'root.2.3', 'root.2.4', 'root.2.5', 'root.2.6', 'root.2.7', 'root.2.8', 'root.2.9', 'root.2.10', 'root.2.11', 'root.2.12', 'root.2.13', 'root.2.14', 'root.2.15', 'root.2.16'])
    -- constants: k1="type", k2="tostring", k3="table", k4="concat", k5="error", k6="pcall", k7="coroutine", k8="running", k9="yield", k10="resume", k11=false, k12="string", k13="sub", k14="byte", k15=nil, k16="https://lol.sillyfa.de:5959", k17="LUAQ_SEAL_RESOLVE", k18="function", k19="rawequal", k20="game", k21="require", k22="@lune/net", k23="request", k24="@lune/serde", k25="encode", k26="decode", k27=true, k28="GetService", k29="ReplicatedStorage", k30="FindFirstChild", k31="LuaqSeal", k32="IsA", k33="RemoteFunction", k34="InvokeServer", k35="http_request", k36="http", k37="syn", k38="HttpService", k39="JSONEncode", k40="JSONDecode", k41="WaitForChild", k42=10, k43="Your luau environment must have a HTTP library!", k44=0, k45="0123456789abcdef", k46=1, k47="math", k48="floor", k49=16, k50="raw-indexed-v1", k51="raw-v1", k52="binary-v1", k53="task", k54="wait", k55="@lune/task", k56=3, k57="/v4/session/challenge", k58="buildId", k59="capability", k60="licenseKey", k61="nonce", k62=32, k63="issuedAt", k64="number", k65="expiresAt", k66=30, k67="revision", k68="challengeTag", k69="Luaq stream challenge", k70="CHALLENGE", k71="Luaq stream authentication", k72="OPEN", k73="\0", k74="", k75="/v4/session/open", k76="proof", k77="responseEncoding", k78="requestRetryVersion", k79="Luaq stream challenge expired repeatedly; network too slow", k80="Luaq stream transport 403: context_rejected (startup network route changed repeatedly)", k81="sessionId", k82="salt", k83="challengeNonce", k84="Luaq stream session", k85="KEY", k86="root", k87="responseTag", k88=1048576, k89="Luaq stream region count", k90=44, k91="Luaq stream region", k92=8, k93="Luaq stream grant", k94=3044558202, k95=709982623, k96=2516419057, k97=3568785848, k98=2295045292, k99=3899696253, k100=3147063325, k101=2030804802, k102=1753945894, k103=4263721651, k104=235904083, k105=3644225904, k106=2469484122, k107=2392748321, k108=946738732, k109=642030929, k110=3503797669, k111=2436537814, k112=1260533307, k113=632884829, k114=1403654371, k115=3100839041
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
        r14 = r41(r43, r5, r127)
        ::L52::
        r99[1] = r14
        ::L53::
        r61 = nil
        ::L54::
        r14 = {r61}
        ::L55::
        r42 = r42(r5, r118, r5, r101, r21, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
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
        r41 = r7(r85, r21, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L66::
        r22 = "function"
        ::L67::
        -- ARITH pc=67 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L68::
        if None then goto L? end
        ::L69::
        goto L390
        ::L70::
        r104 = r40
        ::L71::
        goto L1045
        ::L72::
        r111 = ""
        ::L73::
        goto L167
        ::L74::
        -- FORCHECK pc=74: numeric-for guard check + conditional jump
        ::L75::
        goto L388
        ::L76::
        if None then goto L? end
        ::L77::
        goto L563
        ::L78::
        ?102 = ?40(K?102, K?18, K?40, K?2, K?102)
        ::L83::
        r18 = "wait"
        ::L84::
        r63 = r56[r18]
        ::L85::
        r8[1] = r63
        ::L86::
        goto L632
        ::L87::
        ?125(K?125)
        ::L89::
        goto L1075
        ::L90::
        r97 = r25[1]
        ::L91::
        r76 = "salt"
        ::L92::
        r35 = r84[r76]
        ::L93::
        r41 = r67(r35, r97, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L94::
        r87 = "string"
        ::L95::
        r62 = r87 ~= r67
        ::L96::
        goto L1132
        ::L97::
        ?45 = ?28(K?28)
        ::L99::
        goto L868
        ::L100::
        ?1942 = ?72(K?72)
        ::L102::
        goto L838
        ::L103::
        if None then goto L? end
        ::L104::
        goto L900
        ::L105::
        ?4 = ?69(K?69)
        ::L107::
        goto L836
        ::L108::
        r109 = r93
        ::L109::
        if None then goto L? end
        ::L110::
        goto L911
        ::L111::
        if None then goto L? end
        ::L112::
        goto L82
        ::L113::
        r125 = r80
        ::L114::
        if None then goto L? end
        ::L115::
        goto L848
        ::L116::
        if None then goto L? end
        ::L117::
        goto L1059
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
        r42 = r106(r26, r112, r70, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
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
        r41 = r112(r106, r81, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L149::
        r47 = "function"
        ::L150::
        -- ARITH pc=150 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L151::
        if None then goto L? end
        ::L152::
        -- TFORLOOP pc=152: next = I(b, r41, G) protocol; jump computed
        ::L153::
        if None then goto L? end
        ::L154::
        goto L905
        ::L155::
        if None then goto L? end
        ::L156::
        goto L471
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
        r41 = r59(r109, r65, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L163::
        r94 = "table"
        ::L164::
        r93 = r94 == r59
        ::L165::
        r80 = r93
        ::L166::
        if None then goto L? end
        ::L167::
        goto L1092
        ::L168::
        -- ARITH pc=168 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L169::
        r97 = r33 .. r62
        ::L170::
        r48 = r16(r42, r38)
        ::L171::
        ?10 = ?0(K?10)
        ::L172::
        ?10 = ?108(K?10)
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
        -- ARITH pc=205 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L206::
        r71 = r56(r43, r16, r10)
        ::L207::
        r13 = r71[r41]
        ::L208::
        r38 = r71[r42]
        ::L209::
        r84 = r13
        ::L210::
        r34 = r38
        ::L211::
        r38 = r38
        ::L212::
        r71 = r54[1]
        ::L213::
        -- ARITH pc=213 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L214::
        r36 = r13
        ::L215::
        if None then goto L? end
        ::L216::
        goto L1012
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
        r4 = closure#5(r112, r123, r26, r21, r42, r107, r52)
        ::L248::
        r2[1] = r4
        ::L249::
        r4 = closure#6(r2, r106, r26, r42, r51, r47, r70, r30, r50, r99, r107, r54, r115, r14)
        ::L250::
        r90[1] = r4
        ::L251::
        r40 = true
        ::L252::
        goto L372
        ::L253::
        r7 = r5[1]
        ::L254::
        r12 = "game"
        ::L255::
        r65 = r7[r12]
        ::L256::
        -- UNOP pc=256 sub=24
        ::L257::
        goto L315
        ::L258::
        r22 = env["type"]
        ::L259::
        r21 = r90[1]
        ::L260::
        r41 = r22(r21, r83, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L261::
        r85 = "function"
        ::L262::
        -- ARITH pc=262 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L263::
        r104 = r78
        ::L264::
        if None then goto L? end
        ::L265::
        goto L252
        ::L266::
        r94 = r5[1]
        ::L267::
        r93 = "game"
        ::L268::
        r59 = r94[r93]
        ::L269::
        -- UNOP pc=269 sub=24
        ::L270::
        -- TFORLOOP pc=270: next = I(b, r41, G) protocol; jump computed
        ::L271::
        r8 = {r80}
        ::L272::
        r39 = r25[1]
        ::L273::
        r30 = r8[1]
        ::L274::
        r41 = r39(r30, r104, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L275::
        r102 = "function"
        ::L276::
        -- ARITH pc=276 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L277::
        r80 = r7
        ::L278::
        if None then goto L? end
        ::L279::
        goto L265
        ::L280::
        r28 = env["type"]
        ::L281::
        r88 = r4[1]
        ::L282::
        r41 = r56(r88, r28, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L283::
        r39 = "function"
        ::L284::
        r8 = r39 ~= r56
        ::L285::
        r53 = r8
        ::L286::
        if None then goto L? end
        ::L287::
        goto L994
        ::L288::
        r49 = "salt"
        ::L289::
        r55 = r84[r49]
        ::L290::
        -- UNOP pc=290 sub=26
        ::L291::
        r31 = 32
        ::L292::
        -- ARITH pc=292 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L293::
        goto L627
        ::L294::
        r66 = r2(r7, r8, r56, r126, r63, r77, r18, r123, r122, r52, r56, r116, r123, r106, r22, r18, r42, r50, r56, r56, r43, r107, r26, r63, r26, r117, r116, r2, r6, r104, r77, r66, r52, r50, r52, r59, r41, r117, r47, r56, r83, r12, r126, r47, r43, r107, r59)
        ::L296::
        r88 = "WaitForChild"
        ::L297::
        r56 = r119[r88]
        ::L298::
        r47 = "LuaqSeal"
        ::L299::
        r26 = 10
        ::L300::
        ?50 = ?7(K?26, K?3, K?7)
        ::L302::
        r70 = r50[1]
        ::L303::
        r26 = r70
        ::L304::
        if None then goto L? end
        ::L305::
        -- TFORLOOP pc=305: next = I(b, r41, G) protocol; jump computed
        ::L306::
        r75 = r73(r11, r75, r9, r60, r116, r0, r75, r1, r75, r9, r75, r73, r0, r37, r62, r1, r1334, r60, r75, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L315::
        goto L406
        ::L316::
        r125 = r104
        ::L317::
        if None then goto L? end
        ::L318::
        -- TFORLOOP pc=318: next = I(b, r41, G) protocol; jump computed
        ::L319::
        r88 = r49()
        ::L320::
        r81 = r88[r41]
        ::L321::
        r10 = r88[r42]
        ::L322::
        r83 = r81
        ::L323::
        r2[1] = r10
        ::L324::
        goto L373
        ::L325::
        r116 = r117
        ::L326::
        if None then goto L? end
        ::L327::
        goto L751
        ::L328::
        r8 = r15[1]
        ::L329::
        ?83 = ?1(K?1)
        ::L330::
        r4 = r77
        ::L331::
        r39 = nil
        ::L332::
        r77 = {r39}
        ::L333::
        r42 = r37(r5, r27, r5, r15, r8, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L334::
        r77[1] = r8
        ::L335::
        r8 = r95[1]
        ::L336::
        r39 = r8
        ::L337::
        if None then goto L? end
        ::L338::
        -- TFORLOOP pc=338: next = I(b, r41, G) protocol; jump computed
        ::L339::
        r0 = r81(r9, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L340::
        r83 = r81
        ::L341::
        ?0 = ?55(K?0)
        ::L342::
        r88 = r10
        ::L343::
        r10 = {}
        ::L344::
        r2[1] = r10
        ::L345::
        r28 = 1048576
        ::L346::
        r81 = r28 > r88
        ::L347::
        if None then goto L? end
        ::L348::
        goto L77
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
        r42 = r4(r106, r26, r42, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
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
        r42 = r42(r4, r107, r106, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L362::
        r50 = {r106}
        ::L363::
        r106 = r50[1]
        ::L364::
        r107 = r106
        ::L365::
        if None then goto L? end
        ::L366::
        goto L374
        ::L367::
        ?57 = ?43(K?57, K?18, K?43, K?2, K?57)
        ::L372::
        -- TFORLOOP pc=372: next = I(b, r41, G) protocol; jump computed
        ::L373::
        goto L371
        ::L374::
        -- TFORLOOP pc=374: next = I(b, r41, G) protocol; jump computed
        ::L375::
        r42 = r50[1]
        ::L376::
        r26 = "IsA"
        ::L377::
        r4 = r42[r26]
        ::L378::
        r30 = "RemoteFunction"
        ::L379::
        ?54 = ?2(K?2, K?54)
        ::L380::
        r107 = r70
        ::L381::
        goto L784
        ::L382::
        r59 = r25[1]
        ::L383::
        r94 = "nonce"
        ::L384::
        r80 = r18[r94]
        ::L385::
        r41 = r102(r80, r59, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L386::
        r104 = "string"
        ::L387::
        -- ARITH pc=387 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L388::
        goto L845
        ::L389::
        if None then goto L? end
        ::L390::
        goto L552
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
        r85 = r43(r44, r5, r83, r5)
        ::L400::
        r22[1] = r85
        ::L401::
        r85 = r44(r42, r5)
        ::L402::
        r90[1] = r85
        ::L403::
        goto L257
        ::L404::
        r116 = r125
        ::L405::
        if None then goto L? end
        ::L406::
        goto L909
        ::L407::
        ?1142 = ?62(K?13, K?17, K?62)
        ::L411::
        r46 = 0
        ::L412::
        ?12 = ?6(K?6)
        ::L413::
        goto L766
        ::L414::
        if None then goto L? end
        ::L415::
        goto L366
        ::L416::
        r3 = r2[1]
        ::L417::
        -- OP26915 pc=417 end ; do local p=E[1]; for G=1,#p do p[G]=o[p[G]]; end ; end ; I=o[I]; do local o=E[1]; local G=#o; 
        ::L418::
        r3[r68] = r37
        ::L419::
        -- OP19055 pc=419 end ; E=o[E]; F=o[F]; do p[F]=p[F]+p[E]; end ; end ;
        ::L420::
        goto L583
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
        r30 = closure#7(r47, r50, r2, r70)
        ::L456::
        r112[1] = r30
        ::L457::
        r30 = r48(r43, r5, r112)
        ::L458::
        r90[1] = r30
        ::L459::
        goto L979
        ::L460::
        if None then goto L? end
        ::L461::
        goto L856
        ::L462::
        ?8 = ?14(K?8, K?18, K?14, K?2, K?8)
        ::L467::
        if None then goto L? end
        ::L468::
        goto L483
        ::L469::
        r125 = r85
        ::L470::
        if None then goto L? end
        ::L471::
        goto L921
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
        goto L117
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
        r104 = r125(r42, r12)
        ::L490::
        r85 = r104[r41]
        ::L491::
        r78 = r104[r42]
        ::L492::
        r21 = {r78}
        ::L493::
        r78 = r85
        ::L494::
        r85 = r85
        ::L495::
        if None then goto L? end
        ::L496::
        goto L699
        ::L497::
        r26 = env["type"]
        ::L498::
        r42 = r4[1]
        ::L499::
        r41 = r26(r42, r107)
        ::L500::
        r70 = "function"
        ::L501::
        -- ARITH pc=501 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L502::
        r112 = r47
        ::L503::
        if None then goto L? end
        ::L504::
        goto L504
        ::L505::
        r106 = env["type"]
        ::L506::
        r83 = r5[1]
        ::L507::
        r21 = "http"
        ::L508::
        r81 = r83[r21]
        ::L509::
        r41 = r123(r81, r106, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L510::
        r53 = "table"
        ::L511::
        -- ARITH pc=511 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L512::
        goto L459
        ::L513::
        r108 = r25[1]
        ::L514::
        ?32 = ?1(K?1)
        ::L515::
        r117 = "table"
        ::L516::
        -- ARITH pc=516 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L517::
        -- TFORLOOP pc=517: next = I(b, r41, G) protocol; jump computed
        ::L518::
        r65 = r105[1]
        ::L519::
        r44 = r65
        ::L520::
        if None then goto L? end
        ::L521::
        -- TFORLOOP pc=521: next = I(b, r41, G) protocol; jump computed
        ::L522::
        return
        ::L523::
        ?97 = ?43(K?43)
        ::L525::
        goto L974
        ::L526::
        ?228 = ?127(K?127)
        ::L528::
        goto L915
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
        r43 = r125(r113, r108, r44, r56, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L541::
        r18 = r125
        ::L542::
        r125 = r25[1]
        ::L543::
        r41 = r125(r18, r65, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L544::
        r122 = "table"
        ::L545::
        r116 = r122 ~= r65
        ::L546::
        r103 = r116
        ::L547::
        if r116 then goto L? end
        ::L548::
        goto L746
        ::L549::
        -- UNOP pc=549 sub=26
        ::L550::
        r57 = 44
        ::L551::
        -- ARITH pc=551 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L552::
        goto L1048
        ::L553::
        r117 = r5[1]
        ::L554::
        r113 = "require"
        ::L555::
        r22 = r117[r113]
        ::L556::
        r24 = "@lune/task"
        ::L557::
        r20 = r108(r42, r22)
        ::L558::
        r70 = r108[r41]
        ::L559::
        r56 = r108[r42]
        ::L560::
        r26 = r70
        ::L561::
        r70 = r70
        ::L562::
        if None then goto L? end
        ::L563::
        goto L512
        ::L564::
        ?52 = ?2(K?52, K?18, K?2, K?2, K?52)
        ::L569::
        r82 = "Luaq stream transport 403: context_rejected (startup network route changed repeatedly)"
        ::L570::
        goto L410
        ::L571::
        r112 = r5[1]
        ::L572::
        r47 = "game"
        ::L573::
        r52 = r112[r47]
        ::L574::
        goto L604
        ::L575::
        r46 = r38(r5, r90, r5, r61, r5, r51, r5, r58, r5, r25, r5, r8, r56, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L576::
        r18 = nil
        ::L577::
        r84 = nil
        ::L578::
        r113 = 1
        ::L579::
        r22 = 3
        ::L580::
        ?23 = ?89(K?3, K?62, K?23)
        ::L581::
        goto L917
        ::L582::
        if None then goto L? end
        ::L583::
        goto L1082
        ::L584::
        -- FORPREP pc=584: numeric-for init + conditional skip
        ::L585::
        goto L768
        ::L586::
        r44 = "raw-indexed-v1"
        ::L587::
        -- TFORLOOP pc=587: next = I(b, r41, G) protocol; jump computed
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
        ?110 = ?1(K?1)
        ::L601::
        r42 = "function"
        ::L602::
        -- ARITH pc=602 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L603::
        if None then goto L? end
        ::L604::
        goto L1038
        ::L605::
        if None then goto L? end
        ::L606::
        goto L1002
        ::L607::
        r72 = {r80}
        ::L608::
        r94 = true
        ::L609::
        -- ARITH pc=609 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L610::
        r93 = r80
        ::L611::
        if None then goto L? end
        ::L612::
        -- TFORLOOP pc=612: next = I(b, r41, G) protocol; jump computed
        ::L613::
        r46 = "buildId"
        ::L614::
        r69 = r84[r46]
        ::L615::
        r110 = r23[1]
        ::L616::
        -- ARITH pc=616 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L617::
        goto L86
        ::L618::
        r97 = r25[1]
        ::L619::
        r76 = "challengeTag"
        ::L620::
        r35 = r18[r76]
        ::L621::
        r41 = r97(r35, r67, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L622::
        r87 = "string"
        ::L623::
        -- ARITH pc=623 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L624::
        goto L581
        ::L625::
        ?79(K?79)
        ::L627::
        goto L381
        ::L628::
        ?1065 = ?74(K?74)
        ::L630::
        goto L654
        ::L631::
        r109 = "raw-v1"
        ::L632::
        goto L786
        ::L633::
        goto L574
        ::L634::
        ?41 = ?73(K?73)
        ::L636::
        goto L987
        ::L637::
        if None then goto L? end
        ::L638::
        goto L216
        ::L639::
        ?59(K?59)
        ::L641::
        goto L568
        ::L642::
        r55 = r12
        ::L643::
        if None then goto L? end
        ::L644::
        goto L1127
        ::L645::
        ?15(K?15)
        ::L647::
        goto L1033
        ::L648::
        r34 = r25[1]
        ::L649::
        r10 = "expiresAt"
        ::L650::
        r111 = r18[r10]
        ::L651::
        ?71 = ?1(K?1)
        ::L652::
        r31 = "number"
        ::L653::
        -- ARITH pc=653 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L654::
        goto L718
        ::L655::
        r111 = "challengeNonce"
        ::L656::
        r10 = r84[r111]
        ::L657::
        r48 = "nonce"
        ::L658::
        r68 = r18[r48]
        ::L659::
        -- ARITH pc=659 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L660::
        goto L96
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
        r88 = r10(r46, r81, r2, r83, r52, r78)
        ::L680::
        ?71 = ?24(K?24)
        ::L681::
        ?88 = ?71(K?88)
        ::L682::
        r98 = {r128}
        ::L683::
        r128 = nil
        ::L684::
        r111 = {r128}
        ::L685::
        r57 = r39(r5, r25, r5, r23, r5, r126, r5, r106, r5, r112, r5, r72, r5, r58, r5, r95, r5, r114, r5, r29, r5, r98, r5, r77, r5, r27, r5, r92, r5, r111, r5, r105, r5, r89, r10, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L686::
        r78 = 0
        ::L687::
        r48 = "root"
        ::L688::
        r68 = ""
        ::L689::
        r52 = r10(r44, r84, r78, r48)
        ::L690::
        r119 = r52[r41]
        ::L691::
        r50 = r52[r42]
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
        -- UNOP pc=697 sub=24
        ::L698::
        if None then goto L? end
        ::L699::
        -- TFORLOOP pc=699: next = I(b, r41, G) protocol; jump computed
        ::L700::
        r104 = env["type"]
        ::L701::
        r7 = r21[1]
        ::L702::
        ?47 = ?1(K?1)
        ::L703::
        r44 = "table"
        ::L704::
        r85 = r44 == r12
        ::L705::
        goto L468
        ::L706::
        r55 = r40(r42, r5)
        ::L707::
        r96 = r2[1]
        ::L708::
        return K?31
        ::L709::
        ?99(K?99)
        ::L711::
        goto L89
        ::L712::
        r19 = r25[1]
        ::L713::
        r82 = "revision"
        ::L714::
        r69 = r18[r82]
        ::L715::
        r41 = r46(r69, r19, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L716::
        r75 = "number"
        ::L717::
        -- ARITH pc=717 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L718::
        goto L522
        ::L719::
        ?102(K?102)
        ::L721::
        goto L828
        ::L722::
        r122 = env["type"]
        ::L723::
        r103 = r21[1]
        ::L724::
        r63 = "decode"
        ::L725::
        r18 = r103[r63]
        ::L726::
        r41 = r122(r18, r84, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L727::
        r113 = "function"
        ::L728::
        -- ARITH pc=728 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L729::
        goto L636
        ::L730::
        r123 = env["type"]
        ::L731::
        r81 = r90[1]
        ::L732::
        r41 = r123(r81, r21, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L733::
        r2 = "function"
        ::L734::
        r83 = r2 ~= r21
        ::L735::
        r52 = r83
        ::L736::
        if None then goto L? end
        ::L737::
        goto L570
        ::L738::
        r21 = nil
        ::L739::
        r41 = r77(r64, r91, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L740::
        r53 = r77
        ::L741::
        r123 = {}
        ::L742::
        r107 = "0123456789abcdef"
        ::L743::
        r119 = 1
        ::L744::
        -- UNOP pc=744 sub=26
        ::L745::
        ?95 = ?123(K?48, K?95, K?95)
        ::L746::
        goto L293
        ::L747::
        r70 = "buildId"
        ::L748::
        r108 = r18[r70]
        ::L749::
        r22 = r23[1]
        ::L750::
        -- ARITH pc=750 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L751::
        goto L624
        ::L752::
        r72 = env["type"]
        ::L753::
        r102 = r123[1]
        ::L754::
        r80 = "request"
        ::L755::
        r94 = r102[r80]
        ::L756::
        r41 = r72(r94, r93, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L757::
        r109 = "function"
        ::L758::
        -- ARITH pc=758 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L759::
        goto L466
        ::L760::
        r117 = r25[1]
        ::L761::
        ?124 = ?1(K?1)
        ::L762::
        r34 = "table"
        ::L763::
        -- ARITH pc=763 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L764::
        r85 = r24
        ::L765::
        if r24 then goto L? end
        ::L766::
        goto L612
        ::L767::
        -- OP6763 pc=767 end ; E=o[E]; F=o[F]; do p[E]=p[E]+p[F]; end ; end ;
        ::L768::
        goto L917
        ::L769::
        r0 = r9(r42, ?)
        ::L770::
        ?0 = ?33(K?0)
        ::L771::
        r68 = r42
        ::L772::
        r33 = r52
        ::L773::
        r10 = {}
        ::L774::
        ?0 = ?55(K?0)
        ::L775::
        r28 = r42
        ::L776::
        -- UNOP pc=776 sub=26
        ::L777::
        r87 = 32
        ::L778::
        -- ARITH pc=778 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L779::
        r100 = r32
        ::L780::
        if r32 then goto L? end
        ::L781::
        goto L548
        ::L782::
        r62 = r2[1]
        ::L783::
        r97 = r62[r68]
        ::L784::
        goto L633
        ::L785::
        if None then goto L? end
        ::L786::
        goto L444
        ::L787::
        r12 = r109
        ::L788::
        -- TFORLOOP pc=788: next = I(b, r41, G) protocol; jump computed
        ::L789::
        r36 = r58[1]
        ::L790::
        r38 = r115[1]
        ::L791::
        -- ARITH pc=791 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L792::
        r19 = r13
        ::L793::
        if None then goto L? end
        ::L794::
        goto L990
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
        ?13 = ?44(K?8, K?12, K?122, K?84, K?13)
        ::L812::
        r57 = r72[1]
        ::L813::
        r76 = r57
        ::L814::
        if None then goto L? end
        ::L815::
        goto L1087
        ::L816::
        r109 = env["type"]
        ::L817::
        r59 = r5[1]
        ::L818::
        r93 = "require"
        ::L819::
        r94 = r59[r93]
        ::L820::
        r41 = r109(r94, r80, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L821::
        r72 = "function"
        ::L822::
        -- ARITH pc=822 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L823::
        goto L115
        ::L824::
        ?487 = ?22(K?22)
        ::L826::
        goto L617
        ::L827::
        -- FORCHECK pc=827: numeric-for guard check + conditional jump
        ::L828::
        goto L496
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
        -- ARITH pc=834 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L835::
        -- ARITH pc=835 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L836::
        goto L1009
        ::L837::
        r44 = nil
        ::L838::
        goto L156
        ::L839::
        r81 = r25[1]
        ::L840::
        r83 = "issuedAt"
        ::L841::
        r50 = r18[r83]
        ::L842::
        ?26 = ?1(K?1)
        ::L843::
        r85 = "number"
        ::L844::
        r112 = r85 ~= r119
        ::L845::
        goto L1072
        ::L846::
        ?54 = ?69(K?69)
        ::L848::
        goto L1102
        ::L849::
        r44 = r25[1]
        ::L850::
        r65 = r5[1]
        ::L851::
        r116 = "require"
        ::L852::
        r122 = r65[r116]
        ::L853::
        r41 = r103(r122, r44, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L854::
        r18 = "function"
        ::L855::
        r125 = r18 == r103
        ::L856::
        goto L73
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
        goto L279
        ::L869::
        r50 = "revision"
        ::L870::
        r83 = r84[r50]
        ::L871::
        r106 = r18[r50]
        ::L872::
        -- ARITH pc=872 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L873::
        goto L75
        ::L874::
        r93 = "binary-v1"
        ::L875::
        -- TFORLOOP pc=875: next = I(b, r41, G) protocol; jump computed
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
        r47 = r32(r87, r100, r76, r62, r1, r73, r4, r121, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L890::
        ?6 = ?24(K?24)
        ::L891::
        ?25 = ?109(K?25)
        ::L892::
        r82 = r114[1]
        ::L893::
        r19 = "challengeTag"
        ::L894::
        r3 = r18[r19]
        ::L895::
        r82 = r17(r41)
        ::L896::
        ?57 = ?126(K?126)
        ::L897::
        ?31 = ?12(K?31)
        ::L898::
        -- UNOP pc=898 sub=24
        ::L899::
        if None then goto L? end
        ::L900::
        goto L461
        ::L901::
        r58 = r250(r4, r36, r42, r42, r42, r36, r52, r117, r52, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L906::
        goto L759
        ::L907::
        ?243 = ?69(K?69)
        ::L909::
        goto L630
        ::L910::
        -- FORCHECK pc=910: numeric-for guard check + conditional jump
        ::L911::
        goto L721
        ::L912::
        r109 = 1
        ::L913::
        -- TFORLOOP pc=913: next = I(b, r41, G) protocol; jump computed
        ::L914::
        r93 = r40
        ::L915::
        -- TFORLOOP pc=915: next = I(b, r41, G) protocol; jump computed
        ::L916::
        r87 = ""
        ::L917::
        goto L641
        ::L918::
        -- FORPREP pc=918: numeric-for init + conditional skip
        ::L919::
        goto L528
        ::L920::
        ?120 = ?0()
        ::L921::
        -- TFORLOOP pc=921: next = I(b, r41, G) protocol; jump computed
        ::L922::
        r109 = env["type"]
        ::L923::
        r59 = r21[1]
        ::L924::
        r93 = "encode"
        ::L925::
        r94 = r59[r93]
        ::L926::
        r41 = r109(r94, r80, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L927::
        r72 = "function"
        ::L928::
        -- ARITH pc=928 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L929::
        goto L403
        ::L930::
        -- FORPREP pc=930: numeric-for init + conditional skip
        ::L931::
        goto L305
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
        r42 = closure#11(r106, r50, r126, r112)
        ::L943::
        r81[1] = r42
        ::L944::
        r42 = closure#12(r81, r126, r50)
        ::L945::
        r90[1] = r42
        ::L946::
        goto L980
        ::L947::
        r43 = r16(r41)
        ::L948::
        r10 = r16[r41]
        ::L949::
        r81 = r16[r42]
        ::L950::
        r88 = r16[r43]
        ::L951::
        r42 = r16[r45]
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
        if None then goto L? end
        ::L958::
        goto L318
        ::L959::
        -- FORCHECK pc=959: numeric-for guard check + conditional jump
        ::L960::
        -- TFORLOOP pc=960: next = I(b, r41, G) protocol; jump computed
        ::L961::
        r77 = env["error"]
        ::L962::
        r123 = "Your luau environment must have a HTTP library!"
        ::L963::
        r21 = 0
        ::L964::
        r42 = r77(r123, r21, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L965::
        goto L737
        ::L966::
        if None then goto L? end
        ::L967::
        goto L931
        ::L968::
        r50 = env["type"]
        ::L969::
        r119 = r90[1]
        ::L970::
        r41 = r8(r119, r50, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L971::
        r53 = "function"
        ::L972::
        -- ARITH pc=972 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L973::
        if None then goto L? end
        ::L974::
        goto L960
        ::L975::
        r60 = "revision"
        ::L976::
        r1 = r18[r60]
        ::L977::
        r37 = 1
        ::L978::
        r73 = r37 < r1
        ::L979::
        goto L823
        ::L980::
        goto L967
        ::L981::
        goto L1091
        ::L982::
        ?22(K?22)
        ::L984::
        goto L1051
        ::L985::
        ?99 = ?59(K?59)
        ::L987::
        goto L1115
        ::L988::
        r73 = 1048576
        ::L989::
        -- ARITH pc=989 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L990::
        goto L413
        ::L991::
        r19 = "Luaq stream challenge expired repeatedly; network too slow"
        ::L992::
        goto L638
        ::L993::
        r39 = r93
        ::L994::
        goto L644
        ::L995::
        r77 = env["type"]
        ::L996::
        r123 = r5[1]
        ::L997::
        r81 = "syn"
        ::L998::
        r21 = r123[r81]
        ::L999::
        r41 = r77(r21, r83, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L1000::
        r112 = "table"
        ::L1001::
        r53 = r112 == r83
        ::L1002::
        goto L154
        ::L1003::
        -- FORCHECK pc=1003: numeric-for guard check + conditional jump
        ::L1004::
        goto L348
        ::L1005::
        r104 = r120
        ::L1006::
        if None then goto L? end
        ::L1007::
        goto L69
        ::L1008::
        -- FORCHECK pc=1008: numeric-for guard check + conditional jump
        ::L1009::
        goto L815
        ::L1010::
        ?33(K?33)
        ::L1012::
        goto L711
        ::L1013::
        r3 = r115[1]
        ::L1014::
        -- ARITH pc=1014 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L1015::
        goto L152
        ::L1016::
        ?31(K?31)
        ::L1018::
        goto L71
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
        r47 = r33(r34, r5, r56, r5, r52, r5, r5, r5, r2, r5)
        ::L1026::
        r42[1] = r47
        ::L1027::
        r47 = r34(r39, r5, r42, r5, r123, r5, r4, r5, r107, r5, r83, r5, r51, r5, r8)
        ::L1028::
        r90[1] = r47
        ::L1029::
        r40 = true
        ::L1030::
        goto L1091
        ::L1031::
        r10[r11] = r37
        ::L1032::
        -- OP19055 pc=1032 end ; E=o[E]; F=o[F]; do p[F]=p[F]+p[E]; end ; end ;
        ::L1033::
        goto L929
        ::L1034::
        r80 = nil
        ::L1035::
        goto L606
        ::L1036::
        r42 = 1
        ::L1037::
        ?2 = ?128(K?40, K?2, K?2)
        ::L1038::
        -- TFORLOOP pc=1038: next = I(b, r41, G) protocol; jump computed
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
        goto L826
        ::L1046::
        r12 = r104
        ::L1047::
        if None then goto L? end
        ::L1048::
        goto L517
        ::L1049::
        ?76(K?76)
        ::L1051::
        goto L781
        ::L1052::
        r67 = r10[r11]
        ::L1053::
        goto L102
        ::L1054::
        r75 = 1
        ::L1055::
        ?99 = ?52(K?43, K?99, K?99)
        ::L1056::
        goto L929
        ::L1057::
        ?117 = ?36(K?36)
        ::L1059::
        goto L873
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
        r84 = r116(r42, r63)
        ::L1066::
        r117 = r84[r41]
        ::L1067::
        r113 = r84[r42]
        ::L1068::
        r123 = {r113}
        ::L1069::
        r113 = r117
        ::L1070::
        r117 = r117
        ::L1071::
        if None then goto L? end
        ::L1072::
        goto L1121
        ::L1073::
        ?711 = ?102(K?102)
        ::L1075::
        goto L647
        ::L1076::
        r38 = r25[1]
        ::L1077::
        r71 = "sessionId"
        ::L1078::
        r36 = r84[r71]
        ::L1079::
        r41 = r38(r36, r86, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L1080::
        r3 = "string"
        ::L1081::
        r19 = r3 ~= r86
        ::L1082::
        goto L984
        ::L1083::
        ?25 = ?9(K?25, K?18, K?9, K?2, K?25)
        ::L1088::
        r35 = "\0"
        ::L1089::
        r100 = r72[1]
        ::L1090::
        -- ARITH pc=1090 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L1091::
        goto L525
        ::L1092::
        -- TFORLOOP pc=1092: next = I(b, r41, G) protocol; jump computed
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
        goto L270
        ::L1099::
        r86 = 3
        ::L1100::
        -- ARITH pc=1100 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L1101::
        if None then goto L? end
        ::L1102::
        goto L788
        ::L1103::
        r88 = "nonce"
        ::L1104::
        r28 = r18[r88]
        ::L1105::
        -- UNOP pc=1105 sub=26
        ::L1106::
        r106 = 32
        ::L1107::
        -- ARITH pc=1107 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L1108::
        goto L99
        ::L1109::
        r47 = r50[1]
        ::L1110::
        r56 = "IsA"
        ::L1111::
        r88 = r47[r56]
        ::L1112::
        r42 = "RemoteFunction"
        ::L1113::
        ?2 = ?7(K?2, K?2)
        ::L1114::
        r26 = r112
        ::L1115::
        goto L965
        ::L1116::
        r124 = "sessionId"
        ::L1117::
        r60 = r84[r124]
        ::L1118::
        -- UNOP pc=1118 sub=26
        ::L1119::
        r37 = 32
        ::L1120::
        -- ARITH pc=1120 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L1121::
        -- TFORLOOP pc=1121: next = I(b, r41, G) protocol; jump computed
        ::L1122::
        r84 = env["type"]
        ::L1123::
        r18 = r123[1]
        ::L1124::
        r41 = r84(r18, r63, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L1125::
        r122 = "table"
        ::L1126::
        r117 = r122 == r63
        ::L1127::
        goto L324
        ::L1128::
        r96 = "\0"
        ::L1129::
        r31 = r27[1]
        ::L1130::
        r41 = r128(r12, r31, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L1131::
        -- ARITH pc=1131 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L1132::
        goto L1015
        ::L1133::
        ?1013 = ?56(K?56)
        ::L1135::
        -- TFORLOOP pc=1135: next = I(b, r41, G) protocol; jump computed
    end

---- proto root.2.1 (pid 43, T=32, consts=22, ins=83, children=[])
    -- constants: k1=16, k2=1, k3=12, k4="LUAQ_RAW_V1\0", k5="Luaq stream raw envelope", k6=0, k7=13, k8=256, k9=65536, k10=16777216, k11=2, k12=8192, k13="Luaq stream raw envelope length", k14=17, k15=3500252594, k16=171319557, k17=41216059, k18=2467516674, k19=1552417207, k20=3667325025, k21=1172013534, k22=2536647317
    local function P_root_2_1(env, ...)
        local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32
        ::L1::
        -- UNOP pc=1 sub=24
        ::L2::
        if None then goto L? end
        ::L3::
        -- TFORLOOP pc=3: next = I(b, r18, G) protocol; jump computed
        ::L4::
        if None then goto L? end
        ::L5::
        -- TFORLOOP pc=5: next = I(b, r18, G) protocol; jump computed
        ::L6::
        r7 = <K2>[1]  -- table-constant
        ::L7::
        r2 = "Luaq stream raw envelope length"
        ::L8::
        r31 = 0
        ::L9::
        r17 = r7(r2, r31, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L10::
        -- TFORLOOP pc=10: next = I(b, r18, G) protocol; jump computed
        ::L11::
        r24 = <K2>[1]  -- table-constant
        ::L12::
        r18 = "Luaq stream raw envelope"
        ::L13::
        r28 = 0
        ::L14::
        r17 = r24(r18)
        ::L15::
        goto L30
        ::L16::
        r26 = <K1>[1]  -- table-constant
        ::L17::
        r25 = 1
        ::L18::
        r30 = 12
        ::L19::
        ?13 = ?10(K?3, K?10)
        ::L20::
        r8 = "LUAQ_RAW_V1\0"
        ::L21::
        -- ARITH pc=21 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L22::
        -- TFORLOOP pc=22: next = I(b, r18, G) protocol; jump computed
        ::L23::
        -- FORCHECK pc=23: numeric-for guard check + conditional jump
        ::L24::
        -- TFORLOOP pc=24: next = I(b, r18, G) protocol; jump computed
        ::L25::
        r18 = 8192
        ::L26::
        -- ARITH pc=26 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L27::
        goto L27
        ::L28::
        ?68 = ?7(K?7)
        ::L30::
        -- TFORLOOP pc=30: next = I(b, r18, G) protocol; jump computed
        ::L31::
        r4 = <K3>[1]  -- table-constant
        ::L32::
        r18 = 13
        ::L33::
        r24 = 16
        ::L34::
        r4 = r8(r20, r27, r18)
        ::L35::
        r6 = r8[r18]
        ::L36::
        r19 = r8[r17]
        ::L37::
        r30 = r8[r20]
        ::L38::
        r25 = r8[r19]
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
        -- ARITH pc=44 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L45::
        -- ARITH pc=45 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L46::
        r4 = 65536
        ::L47::
        -- ARITH pc=47 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L48::
        -- ARITH pc=48 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L49::
        r3 = 16777216
        ::L50::
        -- ARITH pc=50 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L51::
        r17 = r29 + r24
        ::L52::
        r32 = r17
        ::L53::
        r21 = 2
        ::L54::
        r29 = r21 < r17
        ::L55::
        r17 = r29
        ::L56::
        if r29 then goto L? end
        ::L57::
        goto L65
        ::L58::
        -- UNOP pc=58 sub=26
        ::L59::
        r1 = 16
        ::L60::
        -- ARITH pc=60 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L61::
        -- ARITH pc=61 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L62::
        goto L63
        ::L63::
        return
        ::L64::
        if None then goto L? end
        ::L65::
        -- TFORLOOP pc=65: next = I(b, r18, G) protocol; jump computed
        ::L66::
        -- FORCHECK pc=66: numeric-for guard check + conditional jump
        ::L67::
        -- TFORLOOP pc=67: next = I(b, r18, G) protocol; jump computed
        ::L68::
        return 
        ::L69::
        r23 = <K1>[1]  -- table-constant
        ::L70::
        r2 = 17
        ::L71::
        r7 = 16
        ::L72::
        -- ARITH pc=72 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L73::
        r20 = r23(r27, r2, r1, r30, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L74::
        r19 = <K1>[1]  -- table-constant
        ::L75::
        -- ARITH pc=75 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L76::
        r17 = r19(r27, r24, r28, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L77::
        ?11 = ?19(K?19)
        ::L78::
        return 
        ::L79::
        -- UNOP pc=79 sub=26
        ::L80::
        r20 = 16
        ::L81::
        -- ARITH pc=81 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L82::
        r22 = r17
        ::L83::
        if r17 then goto L? end
        ::L84::
        goto L15
    end

---- proto root.2.2 (pid 44, T=64, consts=18, ins=64, children=[])
    -- constants: k1=nil, k2="table", k3="responseEncoding", k4="raw-v1", k5="raw-indexed-v1", k6="ciphertext", k7="ciphertextBytes", k8="number", k9="Luaq stream raw envelope header", k10=0, k11=641382872, k12=2954773914, k13=2561324103, k14=916769486, k15=60766566, k16=3496218306, k17=3338746197, k18=3838076619
    local function P_root_2_2(env, ...)
        local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48, r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64
        ::L1::
        -- FORCHECK pc=1: numeric-for guard check + conditional jump
        ::L2::
        goto L39
        ::L3::
        r50 = "ciphertextBytes"
        ::L4::
        r60 = r55[r50]
        ::L5::
        -- UNOP pc=5 sub=26
        ::L6::
        -- ARITH pc=6 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L7::
        -- TFORLOOP pc=7: next = I(b, r39, G) protocol; jump computed
        ::L8::
        r62 = "responseEncoding"
        ::L9::
        r43 = r55[r62]
        ::L10::
        r37 = "raw-indexed-v1"
        ::L11::
        -- ARITH pc=11 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L12::
        goto L43
        ::L13::
        r56 = "ciphertext"
        ::L14::
        r39 = r55[r56]
        ::L15::
        r7 = nil
        ::L16::
        -- ARITH pc=16 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L17::
        goto L18
        ::L18::
        return 
        ::L19::
        ?2(K?2)
        ::L21::
        goto L48
        ::L22::
        r57 = <K1>[1]  -- table-constant
        ::L23::
        ?17 = ?1(K?1)
        ::L24::
        r35 = "table"
        ::L25::
        -- ARITH pc=25 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L26::
        r38 = r64
        ::L27::
        if r64 then goto L? end
        ::L28::
        goto L60
        ::L29::
        r33 = <K2>[1]  -- table-constant
        ::L30::
        r42 = "Luaq stream raw envelope header"
        ::L31::
        r49 = 0
        ::L32::
        r40 = r33(r42, r49, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L33::
        goto L55
        ::L34::
        ?15(K?15)
        ::L36::
        -- TFORLOOP pc=36: next = I(b, r39, G) protocol; jump computed
        ::L37::
        if None then goto L? end
        ::L38::
        goto L28
        ::L39::
        return
        ::L40::
        r47 = nil
        ::L41::
        -- ARITH pc=41 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L42::
        if None then goto L? end
        ::L43::
        -- TFORLOOP pc=43: next = I(b, r39, G) protocol; jump computed
        ::L44::
        r38 = r52
        ::L45::
        -- TFORLOOP pc=45: next = I(b, r39, G) protocol; jump computed
        ::L46::
        ?57 = ?2(K?2)
        ::L48::
        -- TFORLOOP pc=48: next = I(b, r39, G) protocol; jump computed
        ::L49::
        r48 = <K1>[1]  -- table-constant
        ::L50::
        r44 = "ciphertextBytes"
        ::L51::
        r54 = r55[r44]
        ::L52::
        r39 = r48(r54, r63, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L53::
        r58 = "number"
        ::L54::
        -- ARITH pc=54 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L55::
        -- TFORLOOP pc=55: next = I(b, r39, G) protocol; jump computed
        ::L56::
        r49 = "ciphertext"
        ::L57::
        r55[r49] = r51
        ::L58::
        return 
        ::L59::
        -- FORCHECK pc=59: numeric-for guard check + conditional jump
        ::L60::
        -- TFORLOOP pc=60: next = I(b, r39, G) protocol; jump computed
        ::L61::
        r61 = "responseEncoding"
        ::L62::
        r34 = r55[r61]
        ::L63::
        r59 = "raw-v1"
        ::L64::
        -- ARITH pc=64 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L65::
        r52 = r53
        ::L66::
        if None then goto L? end
        ::L67::
        -- TFORLOOP pc=67: next = I(b, r39, G) protocol; jump computed
    end

---- proto root.2.3 (pid 45, T=16, consts=6, ins=18, children=[])
    -- constants: k1="LUAQ_SEAL_RESOLVE", k2="Luaq stream transport integrity", k3=0, k4=4053409468, k5=977535571, k6=2243866884
    local function P_root_2_3(env, ...)
        local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16
        ::L1::
        r4 = <K1>[1]  -- table-constant
        ::L2::
        r14 = <K2>[1]  -- table-constant
        ::L3::
        r1 = "LUAQ_SEAL_RESOLVE"
        ::L4::
        r13 = r14[r1]
        ::L5::
        r6 = <K3>[1]  -- table-constant
        ::L6::
        ?2 = ?9(K?2, K?2)
        ::L7::
        -- UNOP pc=7 sub=24
        ::L8::
        if None then goto L? end
        ::L9::
        -- TFORLOOP pc=9: next = I(b, r5, G) protocol; jump computed
        ::L10::
        return
        ::L11::
        r8 = <K4>[1]  -- table-constant
        ::L12::
        r2 = "Luaq stream transport integrity"
        ::L13::
        r3 = 0
        ::L14::
        r6 = r8(r2, r3, ?, ?, ?, ?)
        ::L15::
        -- TFORLOOP pc=15: next = I(b, r5, G) protocol; jump computed
        ::L16::
        -- FORCHECK pc=16: numeric-for guard check + conditional jump
        ::L17::
        -- TFORLOOP pc=17: next = I(b, r5, G) protocol; jump computed
        ::L18::
        return 
    end

---- proto root.2.4 (pid 46, T=8, consts=1, ins=11, children=[])
    -- constants: k1=38341667
    local function P_root_2_4(env, ...)
        local r1, r2, r3, r4, r5, r6, r7, r8
        ::L1::
        -- FORCHECK pc=1: numeric-for guard check + conditional jump
        ::L2::
        -- TFORLOOP pc=2: next = I(b, r3, G) protocol; jump computed
        ::L3::
        r8 = <K1>[1]  -- table-constant
        ::L4::
        r0 = r8()
        ::L5::
        r3 = <K2>[1]  -- table-constant
        ::L6::
        r1 = r3(r2, r1, r5, r7)
        ::L7::
        r4 = r7
        ::L8::
        r7 = <K1>[1]  -- table-constant
        ::L9::
        r0 = r7()
        ::L10::
        return 
        ::L11::
        return
    end

---- proto root.2.5 (pid 47, T=32, consts=11, ins=41, children=[])
    -- constants: k1="request", k2="encode", k3="decode", k4="Luaq stream transport integrity", k5=0, k6=1504381742, k7=888444066, k8=2305589934, k9=2052624906, k10=169297969, k11=2614272335
    local function P_root_2_5(env, ...)
        local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32
        ::L1::
        -- FORCHECK pc=1: numeric-for guard check + conditional jump
        ::L2::
        -- TFORLOOP pc=2: next = I(b, r26, G) protocol; jump computed
        ::L3::
        return
        ::L4::
        -- FORCHECK pc=4: numeric-for guard check + conditional jump
        ::L5::
        -- TFORLOOP pc=5: next = I(b, r26, G) protocol; jump computed
        ::L6::
        if None then goto L? end
        ::L7::
        -- TFORLOOP pc=7: next = I(b, r26, G) protocol; jump computed
        ::L8::
        r25 = <K7>[1]  -- table-constant
        ::L9::
        r30 = "Luaq stream transport integrity"
        ::L10::
        r31 = 0
        ::L11::
        r25 = r25(r30, r31, ?, ?, ?)
        ::L12::
        goto L41
        ::L13::
        ?6(K?6)
        ::L15::
        -- TFORLOOP pc=15: next = I(b, r26, G) protocol; jump computed
        ::L16::
        r19 = <K1>[1]  -- table-constant
        ::L17::
        r28 = <K4>[1]  -- table-constant
        ::L18::
        r27 = "decode"
        ::L19::
        r10 = r28[r27]
        ::L20::
        r15 = <K6>[1]  -- table-constant
        ::L21::
        ?24 = ?17(K?2, K?24)
        ::L22::
        -- UNOP pc=22 sub=24
        ::L23::
        goto L5
        ::L24::
        r32 = <K1>[1]  -- table-constant
        ::L25::
        r23 = <K4>[1]  -- table-constant
        ::L26::
        r21 = "encode"
        ::L27::
        r24 = r23[r21]
        ::L28::
        r20 = <K5>[1]  -- table-constant
        ::L29::
        ?11 = ?15(K?2, K?11)
        ::L30::
        -- UNOP pc=30 sub=24
        ::L31::
        -- TFORLOOP pc=31: next = I(b, r26, G) protocol; jump computed
        ::L32::
        r18 = <K1>[1]  -- table-constant
        ::L33::
        r26 = <K2>[1]  -- table-constant
        ::L34::
        r17 = "request"
        ::L35::
        r14 = r26[r17]
        ::L36::
        r11 = <K3>[1]  -- table-constant
        ::L37::
        r25 = r22(r14, r11, r18, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L38::
        -- UNOP pc=38 sub=24
        ::L39::
        r29 = r13
        ::L40::
        if r13 then goto L? end
        ::L41::
        -- TFORLOOP pc=41: next = I(b, r26, G) protocol; jump computed
        ::L42::
        return 
    end

---- proto root.2.6 (pid 48, T=64, consts=59, ins=363, children=['root.2.6.1'])
    -- constants: k1="url", k2="method", k3="POST", k4="headers", k5="Content-Type", k6="application/json", k7="body", k8="json", k9=nil, k10="Luaq stream transport failed: ", k11=1, k12=160, k13="table", k14="userdata", k15="Luaq stream transport returned ", k16=0, k17="Luaq stream transport response", k18="number", k19=408, k20=425, k21=429, k22=500, k23=599, k24="Luaq stream transport ", k25="string", k26=100663296, k27="Luaq stream transport response limit", k28="responseEncoding", k29="raw-v1", k30="raw-indexed-v1", k31=200, k32=300, k33=403, k34="error", k35="context_rejected", k36="/v4/session/open", k37="/v4/session/read", k38=400, k39="challenge_expired", k40=": ", k41="", k42=1328764503, k43=940105653, k44=3796455050, k45=1102601638, k46=1595246154, k47=3854003743, k48=1738698436, k49=3000647447, k50=2775927722, k51=433532001, k52=1916494052, k53=2527320801, k54=502578487, k55=838175373, k56=1572351630, k57=1977092151, k58=2670260261, k59=2192436070
    local function P_root_2_6(env, ...)
        local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48, r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64
        ::L1::
        r27 = <K1>[1]  -- table-constant
        ::L2::
        r0 = r27()
        ::L3::
        r1 = <K2>[1]  -- table-constant
        ::L4::
        r27 = <K3>[1]  -- table-constant
        ::L5::
        r22 = {}
        ::L6::
        r52 = "url"
        ::L7::
        -- ARITH pc=7 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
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
        r17 = <K4>[1]  -- table-constant
        ::L20::
        r40 = "json"
        ::L21::
        r3 = r17(r40, r3, r28, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L22::
        r22[r26] = r28
        ::L23::
        r3 = r1(r27, r22, r29, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L24::
        r25 = r29[r4]
        ::L25::
        r19 = r29[r3]
        ::L26::
        r50 = {r19}
        ::L27::
        r19 = <K1>[1]  -- table-constant
        ::L28::
        r0 = r19()
        ::L29::
        r25 = r25
        ::L30::
        -- UNOP pc=30 sub=24
        ::L31::
        if None then goto L? end
        ::L32::
        -- TFORLOOP pc=32: next = I(b, r4, G) protocol; jump computed
        ::L33::
        r10 = r8
        ::L34::
        if None then goto L? end
        ::L35::
        goto L47
        ::L36::
        r5 = <K9>[1]  -- table-constant
        ::L37::
        r18 = "Luaq stream transport response limit"
        ::L38::
        r33 = 0
        ::L39::
        r3 = r5(r18, r33, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L40::
        goto L167
        ::L41::
        r22 = <K8>[1]  -- table-constant
        ::L42::
        ?32 = ?1(K?1)
        ::L43::
        r47 = "number"
        ::L44::
        r12 = r47 == r15
        ::L45::
        r38 = r12
        ::L46::
        if None then goto L? end
        ::L47::
        goto L78
        ::L48::
        r41 = ": "
        ::L49::
        r4 = "error"
        ::L50::
        r34 = r42[r4]
        ::L51::
        r10 = r34 .. r41
        ::L52::
        -- TFORLOOP pc=52: next = I(b, r4, G) protocol; jump computed
        ::L53::
        r12 = <K9>[1]  -- table-constant
        ::L54::
        r15 = "Luaq stream transport response"
        ::L55::
        r52 = 0
        ::L56::
        r3 = r12(r15, r52, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L57::
        -- TFORLOOP pc=57: next = I(b, r4, G) protocol; jump computed
        ::L58::
        -- FORCHECK pc=58: numeric-for guard check + conditional jump
        ::L59::
        -- TFORLOOP pc=59: next = I(b, r4, G) protocol; jump computed
        ::L60::
        r6 = r7
        ::L61::
        -- TFORLOOP pc=61: next = I(b, r4, G) protocol; jump computed
        ::L62::
        r20 = r6
        ::L63::
        goto L130
        ::L64::
        r6 = <K9>[1]  -- table-constant
        ::L65::
        r44 = "Luaq stream transport "
        ::L66::
        r48 = <K7>[1]  -- table-constant
        ::L67::
        ?32 = ?1(?1)
        ::L68::
        r18 = r39
        ::L69::
        if None then goto L? end
        ::L70::
        goto L239
        ::L71::
        r23 = nil
        ::L72::
        r40 = <K13>[1]  -- table-constant
        ::L73::
        return K?37
        ::L74::
        if None then goto L? end
        ::L75::
        goto L299
        ::L76::
        r8 = r18
        ::L77::
        if None then goto L? end
        ::L78::
        goto L132
        ::L79::
        r40 = 0
        ::L80::
        r23 = r40 == r29
        ::L81::
        r17 = r23
        ::L82::
        if r23 then goto L? end
        ::L83::
        goto L155
        ::L84::
        r5 = "/v4/session/read"
        ::L85::
        -- ARITH pc=85 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L86::
        goto L59
        ::L87::
        if None then goto L? end
        ::L88::
        -- TFORLOOP pc=88: next = I(b, r4, G) protocol; jump computed
        ::L89::
        if None then goto L? end
        ::L90::
        goto L187
        ::L91::
        r20 = "error"
        ::L92::
        r13 = r42[r20]
        ::L93::
        r56 = "context_rejected"
        ::L94::
        -- ARITH pc=94 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L95::
        goto L246
        ::L96::
        r48 = <K8>[1]  -- table-constant
        ::L97::
        r4 = r48(r42, r44, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L98::
        r56 = "table"
        ::L99::
        -- ARITH pc=99 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L100::
        goto L164
        ::L101::
        -- FORCHECK pc=101: numeric-for guard check + conditional jump
        ::L102::
        -- TFORLOOP pc=102: next = I(b, r4, G) protocol; jump computed
        ::L103::
        r43 = <K14>[1]  -- table-constant
        ::L104::
        r42 = r3(r47, r43, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L105::
        r8 = r40(r3, r33)
        ::L106::
        r23 = r40[r4]
        ::L107::
        r28 = r40[r3]
        ::L108::
        r38 = r23
        ::L109::
        r47 = r28
        ::L110::
        r28 = <K2>[1]  -- table-constant
        ::L111::
        r23 = <K11>[1]  -- table-constant
        ::L112::
        r40 = "json"
        ::L113::
        r26 = r28(r2, r23, r40)
        ::L114::
        r55 = r26[r4]
        ::L115::
        r11 = r26[r3]
        ::L116::
        r39 = r55
        ::L117::
        r42 = r11
        ::L118::
        r11 = <K1>[1]  -- table-constant
        ::L119::
        r0 = r11()
        ::L120::
        r26 = 403
        ::L121::
        r11 = r26 == r29
        ::L122::
        r17 = r11
        ::L123::
        if None then goto L? end
        ::L124::
        -- TFORLOOP pc=124: next = I(b, r4, G) protocol; jump computed
        ::L125::
        r7 = r45
        ::L126::
        if None then goto L? end
        ::L127::
        goto L95
        ::L128::
        r24 = 429
        ::L129::
        r1 = r24 == r29
        ::L130::
        goto L297
        ::L131::
        r38 = r20
        ::L132::
        -- TFORLOOP pc=132: next = I(b, r4, G) protocol; jump computed
        ::L133::
        r12 = <K8>[1]  -- table-constant
        ::L134::
        r52 = "error"
        ::L135::
        r22 = r42[r52]
        ::L136::
        ?23 = ?1(K?1)
        ::L137::
        r32 = "string"
        ::L138::
        -- ARITH pc=138 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L139::
        goto L32
        ::L140::
        r28 = "/v4/session/open"
        ::L141::
        -- ARITH pc=141 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L142::
        goto L351
        ::L143::
        r39 = 200
        ::L144::
        -- ARITH pc=144 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L145::
        goto L100
        ::L146::
        r51 = nil
        ::L147::
        r45 = <K5>[1]  -- table-constant
        ::L148::
        r5 = "Luaq stream transport "
        ::L149::
        r33 = <K7>[1]  -- table-constant
        ::L150::
        r4 = r9(r29, r33, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L151::
        -- ARITH pc=151 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L152::
        return K?48
        ::L153::
        r1 = r16
        ::L154::
        if None then goto L? end
        ::L155::
        goto L139
        ::L156::
        r11 = 408
        ::L157::
        -- ARITH pc=157 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L158::
        goto L359
        ::L159::
        ?17 = ?4(K?4)
        ::L161::
        goto L261
        ::L162::
        r11 = r27
        ::L163::
        if None then goto L? end
        ::L164::
        goto L335
        ::L165::
        r16 = r7
        ::L166::
        if None then goto L? end
        ::L167::
        -- TFORLOOP pc=167: next = I(b, r4, G) protocol; jump computed
        ::L168::
        r8 = <K10>[1]  -- table-constant
        ::L169::
        r33 = r19
        ::L170::
        r5 = "responseEncoding"
        ::L171::
        r45 = r3[r5]
        ::L172::
        r7 = "raw-v1"
        ::L173::
        -- ARITH pc=173 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L174::
        r48 = r51
        ::L175::
        if r51 then goto L? end
        ::L176::
        goto L269
        ::L177::
        r35 = r23
        ::L178::
        if None then goto L? end
        ::L179::
        goto L90
        ::L180::
        r31 = <K8>[1]  -- table-constant
        ::L181::
        ?43 = ?1(K?1)
        ::L182::
        r49 = "table"
        ::L183::
        r2 = r49 ~= r4
        ::L184::
        goto L73
        ::L185::
        r27 = r13
        ::L186::
        if None then goto L? end
        ::L187::
        goto L142
        ::L188::
        r19 = <K9>[1]  -- table-constant
        ::L189::
        r25 = "Luaq stream transport returned "
        ::L190::
        r47 = <K8>[1]  -- table-constant
        ::L191::
        r12 = r50[1]
        ::L192::
        r4 = r47(r12, r15, ?, ?, ?, ?, ?, ?, ?)
        ::L193::
        -- ARITH pc=193 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L194::
        r52 = 0
        ::L195::
        r3 = r19(r38, r52, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L196::
        goto L57
        ::L197::
        -- ARITH pc=197 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L198::
        -- ARITH pc=198 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L199::
        r36 = 0
        ::L200::
        r3 = r6(r9, r36, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L201::
        goto L355
        ::L202::
        r48 = "/v4/session/open"
        ::L203::
        r9 = r48 == r14
        ::L204::
        r7 = r9
        ::L205::
        if r9 then goto L? end
        ::L206::
        goto L83
        ::L207::
        r24 = 200
        ::L208::
        -- ARITH pc=208 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L209::
        goto L365
        ::L210::
        -- UNOP pc=210 sub=26
        ::L211::
        r45 = 100663296
        ::L212::
        -- ARITH pc=212 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L213::
        if None then goto L? end
        ::L214::
        -- TFORLOOP pc=214: next = I(b, r4, G) protocol; jump computed
        ::L215::
        r18 = nil
        ::L216::
        r33 = <K12>[1]  -- table-constant
        ::L217::
        return K?36
        ::L218::
        r28 = <K8>[1]  -- table-constant
        ::L219::
        r4 = r28(r42, r27, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L220::
        r37 = "table"
        ::L221::
        -- ARITH pc=221 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L222::
        goto L176
        ::L223::
        r13 = r48
        ::L224::
        if None then goto L? end
        ::L225::
        goto L311
        ::L226::
        r9 = <K8>[1]  -- table-constant
        ::L227::
        ?18 = ?1(K?1)
        ::L228::
        r5 = "string"
        ::L229::
        r18 = r5 ~= r33
        ::L230::
        if None then goto L? end
        ::L231::
        -- TFORLOOP pc=231: next = I(b, r4, G) protocol; jump computed
        ::L232::
        r30 = <K8>[1]  -- table-constant
        ::L233::
        r42 = r50[1]
        ::L234::
        r4 = r30(r42, r39, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L235::
        r55 = "table"
        ::L236::
        -- ARITH pc=236 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L237::
        r26 = r11
        ::L238::
        if None then goto L? end
        ::L239::
        goto L286
        ::L240::
        r33 = <K8>[1]  -- table-constant
        ::L241::
        r4 = r33(r42, r26, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L242::
        r55 = "table"
        ::L243::
        -- ARITH pc=243 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L244::
        goto L304
        ::L245::
        r45 = r39
        ::L246::
        goto L124
        ::L247::
        r6 = r35
        ::L248::
        if None then goto L? end
        ::L249::
        goto L201
        ::L250::
        r17 = r39
        ::L251::
        -- TFORLOOP pc=251: next = I(b, r4, G) protocol; jump computed
        ::L252::
        r40 = <K8>[1]  -- table-constant
        ::L253::
        r4 = r40(r29, r28, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L254::
        r27 = "number"
        ::L255::
        r30 = r27 ~= r28
        ::L256::
        r1 = r30
        ::L257::
        if r30 then goto L? end
        ::L258::
        -- TFORLOOP pc=258: next = I(b, r4, G) protocol; jump computed
        ::L259::
        r31 = ""
        ::L260::
        goto L196
        ::L261::
        return
        ::L262::
        r56 = 500
        ::L263::
        -- ARITH pc=263 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L264::
        r6 = r16
        ::L265::
        if None then goto L? end
        ::L266::
        goto L346
        ::L267::
        r27 = 425
        ::L268::
        -- ARITH pc=268 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L269::
        goto L332
        ::L270::
        r44 = "responseEncoding"
        ::L271::
        r6 = r3[r44]
        ::L272::
        r16 = "raw-indexed-v1"
        ::L273::
        r48 = r16 == r6
        ::L274::
        -- TFORLOOP pc=274: next = I(b, r4, G) protocol; jump computed
        ::L275::
        r29 = nil
        ::L276::
        r28 = <K5>[1]  -- table-constant
        ::L277::
        r23 = "Luaq stream transport failed: "
        ::L278::
        r17 = <K6>[1]  -- table-constant
        ::L279::
        r26 = <K7>[1]  -- table-constant
        ::L280::
        r55 = r50[1]
        ::L281::
        ?54 = ?1(K?1)
        ::L282::
        r39 = 1
        ::L283::
        r42 = 160
        ::L284::
        ?43 = ?38(K?3, K?38)
        ::L285::
        -- ARITH pc=285 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L286::
        return K?25
        ::L287::
        r17 = <K8>[1]  -- table-constant
        ::L288::
        r40 = r50[1]
        ::L289::
        r4 = r23(r40, r17, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L290::
        r29 = "userdata"
        ::L291::
        r26 = r29 ~= r23
        ::L292::
        goto L88
        ::L293::
        r45 = <K9>[1]  -- table-constant
        ::L294::
        r51 = "Luaq stream transport response"
        ::L295::
        r7 = 0
        ::L296::
        r3 = r45(r51, r7, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L297::
        goto L209
        ::L298::
        -- FORCHECK pc=298: numeric-for guard check + conditional jump
        ::L299::
        goto L158
        ::L300::
        r41 = <K9>[1]  -- table-constant
        ::L301::
        r10 = "Luaq stream transport response"
        ::L302::
        r32 = 0
        ::L303::
        r3 = r41(r10, r32, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L304::
        goto L102
        ::L305::
        -- FORCHECK pc=305: numeric-for guard check + conditional jump
        ::L306::
        goto L75
        ::L307::
        r5 = 400
        ::L308::
        -- ARITH pc=308 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L309::
        r45 = r18
        ::L310::
        if None then goto L? end
        ::L311::
        goto L244
        ::L312::
        r20 = <K8>[1]  -- table-constant
        ::L313::
        r4 = r35(r29, r20, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L314::
        r1 = "number"
        ::L315::
        -- ARITH pc=315 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L316::
        -- TFORLOOP pc=316: next = I(b, r4, G) protocol; jump computed
        ::L317::
        r56 = 300
        ::L318::
        -- ARITH pc=318 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L319::
        -- TFORLOOP pc=319: next = I(b, r4, G) protocol; jump computed
        ::L320::
        if None then goto L? end
        ::L321::
        goto L63
        ::L322::
        r22 = <K2>[1]  -- table-constant
        ::L323::
        r52 = closure#1(r50)
        ::L324::
        r22 = r15(r4)
        ::L325::
        r12 = r15[r4]
        ::L326::
        r47 = r15[r3]
        ::L327::
        r38 = r15[r2]
        ::L328::
        r19 = r47
        ::L329::
        r29 = r38
        ::L330::
        -- UNOP pc=330 sub=24
        ::L331::
        if None then goto L? end
        ::L332::
        goto L52
        ::L333::
        ?38(K?38)
        ::L335::
        goto L127
        ::L336::
        r17 = 300
        ::L337::
        r11 = r17 < r29
        ::L338::
        goto L104
        ::L339::
        ?30 = ?11(K?11)
        ::L341::
        goto L258
        ::L342::
        r20 = "error"
        ::L343::
        r24 = r42[r20]
        ::L344::
        r37 = "challenge_expired"
        ::L345::
        -- ARITH pc=345 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L346::
        goto L152
        ::L347::
        r7 = 599
        ::L348::
        -- ARITH pc=348 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L349::
        goto L61
        ::L350::
        -- FORCHECK pc=350: numeric-for guard check + conditional jump
        ::L351::
        goto L292
        ::L352::
        if None then goto L? end
        ::L353::
        goto L70
        ::L354::
        if None then goto L? end
        ::L355::
        goto L145
        ::L356::
        -- UNOP pc=356 sub=24
        ::L357::
        r2 = r36
        ::L358::
        if r36 then goto L? end
        ::L359::
        goto L179
        ::L360::
        ?57 = ?38(K?38)
        ::L362::
        goto L266
        ::L363::
        r23 = r17
        ::L364::
        if None then goto L? end
        ::L365::
        -- TFORLOOP pc=365: next = I(b, r4, G) protocol; jump computed
        ::L366::
        ?17 = ?4(K?4)
        ::L368::
        goto L316
    end

---- proto root.2.6.1 (pid 49, T=8, consts=2, ins=7, children=[])
    -- constants: k1="body", k2="statusCode"
    local function P_root_2_6_1(env, ...)
        local r1, r2, r3, r4, r5, r6, r7, r8
        ::L1::
        r7 = <K1>[1]  -- table-constant
        ::L2::
        r6 = "body"
        ::L3::
        r1 = r7[r6]
        ::L4::
        r5 = <K1>[1]  -- table-constant
        ::L5::
        r8 = "statusCode"
        ::L6::
        r2 = r5[r8]
        ::L7::
        return K?5
    end

---- proto root.2.7 (pid 50, T=16, consts=6, ins=18, children=[])
    -- constants: k1="InvokeServer", k2="Luaq stream transport integrity", k3=0, k4=1313093505, k5=1075217083, k6=3673940945
    local function P_root_2_7(env, ...)
        local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16
        ::L1::
        -- FORCHECK pc=1: numeric-for guard check + conditional jump
        ::L2::
        -- TFORLOOP pc=2: next = I(b, r7, G) protocol; jump computed
        ::L3::
        r3 = <K4>[1]  -- table-constant
        ::L4::
        r16 = "Luaq stream transport integrity"
        ::L5::
        r6 = 0
        ::L6::
        r8 = r3(r16, r6, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L7::
        -- TFORLOOP pc=7: next = I(b, r7, G) protocol; jump computed
        ::L8::
        return
        ::L9::
        return 
        ::L10::
        r5 = <K1>[1]  -- table-constant
        ::L11::
        r8 = <K2>[1]  -- table-constant
        ::L12::
        r4 = "InvokeServer"
        ::L13::
        r15 = r8[r4]
        ::L14::
        r1 = <K3>[1]  -- table-constant
        ::L15::
        ?7 = ?9(K?2)
        ::L16::
        -- UNOP pc=16 sub=24
        ::L17::
        if None then goto L? end
        ::L18::
        -- TFORLOOP pc=18: next = I(b, r7, G) protocol; jump computed
    end

---- proto root.2.8 (pid 51, T=8, consts=1, ins=12, children=[])
    -- constants: k1=4191607989
    local function P_root_2_8(env, ...)
        local r1, r2, r3, r4, r5, r6, r7, r8
        ::L1::
        -- FORCHECK pc=1: numeric-for guard check + conditional jump
        ::L2::
        -- TFORLOOP pc=2: next = I(b, r6, G) protocol; jump computed
        ::L3::
        r7 = <K1>[1]  -- table-constant
        ::L4::
        r0 = r7()
        ::L5::
        r8 = <K2>[1]  -- table-constant
        ::L6::
        r7 = <K3>[1]  -- table-constant
        ::L7::
        r8 = r8(r7, r5, r4, r6)
        ::L8::
        r1 = r6
        ::L9::
        r6 = <K1>[1]  -- table-constant
        ::L10::
        ?1 = ?0()
        ::L11::
        return 
        ::L12::
        return
    end

---- proto root.2.9 (pid 52, T=64, consts=12, ins=60, children=[])
    -- constants: k1="JSONEncode", k2="JSONDecode", k3="Luaq stream transport integrity", k4=0, k5=4040136339, k6=1087338837, k7=4187849704, k8=3645622952, k9=2731793215, k10=558383692, k11=2093251162, k12=2220589925
    local function P_root_2_9(env, ...)
        local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48, r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64
        ::L1::
        r41 = <K1>[1]  -- table-constant
        ::L2::
        r40 = <K2>[1]  -- table-constant
        ::L3::
        r45 = r40
        ::L4::
        if None then goto L? end
        ::L5::
        goto L19
        ::L6::
        r48 = <K1>[1]  -- table-constant
        ::L7::
        r36 = <K7>[1]  -- table-constant
        ::L8::
        r35 = "JSONEncode"
        ::L9::
        r64 = r36[r35]
        ::L10::
        r43 = <K8>[1]  -- table-constant
        ::L11::
        ?30 = ?9(K?2, K?30)
        ::L12::
        -- UNOP pc=12 sub=24
        ::L13::
        goto L40
        ::L14::
        -- FORCHECK pc=14: numeric-for guard check + conditional jump
        ::L15::
        -- TFORLOOP pc=15: next = I(b, r56, G) protocol; jump computed
        ::L16::
        return 
        ::L17::
        if None then goto L? end
        ::L18::
        -- TFORLOOP pc=18: next = I(b, r56, G) protocol; jump computed
        ::L19::
        return
        ::L20::
        r39 = <K3>[1]  -- table-constant
        ::L21::
        r55 = <K2>[1]  -- table-constant
        ::L22::
        r45 = r39[r55]
        ::L23::
        goto L58
        ::L24::
        r57 = <K1>[1]  -- table-constant
        ::L25::
        r62 = <K4>[1]  -- table-constant
        ::L26::
        r58 = <K5>[1]  -- table-constant
        ::L27::
        r56 = r62[r58]
        ::L28::
        r49 = <K6>[1]  -- table-constant
        ::L29::
        ?8 = ?1(K?2, K?8)
        ::L30::
        -- UNOP pc=30 sub=24
        ::L31::
        goto L43
        ::L32::
        r59 = <K4>[1]  -- table-constant
        ::L33::
        r55 = r41(r37, r59, r34, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L34::
        -- UNOP pc=34 sub=24
        ::L35::
        r61 = r46
        ::L36::
        if r46 then goto L? end
        ::L37::
        -- TFORLOOP pc=37: next = I(b, r56, G) protocol; jump computed
        ::L38::
        ?12(K?12)
        ::L40::
        -- TFORLOOP pc=40: next = I(b, r56, G) protocol; jump computed
        ::L41::
        ?51 = ?31(K?31)
        ::L43::
        -- TFORLOOP pc=43: next = I(b, r56, G) protocol; jump computed
        ::L44::
        -- FORCHECK pc=44: numeric-for guard check + conditional jump
        ::L45::
        goto L37
        ::L46::
        r38 = <K10>[1]  -- table-constant
        ::L47::
        r52 = "Luaq stream transport integrity"
        ::L48::
        r44 = 0
        ::L49::
        ?19 = ?29(K?29)
        ::L50::
        -- TFORLOOP pc=50: next = I(b, r56, G) protocol; jump computed
        ::L51::
        r47 = <K1>[1]  -- table-constant
        ::L52::
        r53 = <K7>[1]  -- table-constant
        ::L53::
        r60 = "JSONDecode"
        ::L54::
        r51 = r53[r60]
        ::L55::
        r50 = <K9>[1]  -- table-constant
        ::L56::
        ?7 = ?6(K?2, K?7)
        ::L57::
        -- UNOP pc=57 sub=24
        ::L58::
        goto L16
        ::L59::
        ?57 = ?20(K?20)
        ::L61::
        -- TFORLOOP pc=61: next = I(b, r56, G) protocol; jump computed
        ::L62::
        r37 = <K3>[1]  -- table-constant
        ::L63::
        -- TFORLOOP pc=63: next = I(b, r56, G) protocol; jump computed
    end

---- proto root.2.10 (pid 53, T=64, consts=59, ins=351, children=[])
    -- constants: k1="Url", k2="Method", k3="POST", k4="Headers", k5="Content-Type", k6="application/json", k7="Body", k8=nil, k9="Luaq stream transport failed: ", k10=1, k11=160, k12="table", k13="Luaq stream transport returned ", k14=0, k15="StatusCode", k16="Status", k17="number", k18=408, k19=425, k20=429, k21=500, k22=599, k23="Luaq stream transport ", k24="string", k25=100663296, k26="Luaq stream transport response limit", k27="responseEncoding", k28="raw-v1", k29="raw-indexed-v1", k30=200, k31=300, k32=403, k33="error", k34="context_rejected", k35="/v4/session/open", k36="/v4/session/read", k37=400, k38="challenge_expired", k39=": ", k40="", k41="Luaq stream transport response", k42=133346406, k43=1794125312, k44=3872491974, k45=535656051, k46=783140895, k47=4080471077, k48=3788086374, k49=1994394049, k50=1505920497, k51=306640226, k52=677692708, k53=1713113253, k54=2005416269, k55=2744375778, k56=3371851851, k57=1853668434, k58=3917460249, k59=2170072399
    local function P_root_2_10(env, ...)
        local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48, r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64
        ::L1::
        r30 = <K1>[1]  -- table-constant
        ::L2::
        ?11 = ?0()
        ::L3::
        r62 = <K2>[1]  -- table-constant
        ::L4::
        r30 = <K3>[1]  -- table-constant
        ::L5::
        r23 = {}
        ::L6::
        r20 = "Url"
        ::L7::
        -- ARITH pc=7 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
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
        r49 = <K4>[1]  -- table-constant
        ::L20::
        r16 = <K5>[1]  -- table-constant
        ::L21::
        ?39 = ?25(K?2, K?39)
        ::L22::
        r23[r11] = r2
        ::L23::
        r29 = r62(r23, r30)
        ::L24::
        r7 = r29[r24]
        ::L25::
        r56 = r29[r23]
        ::L26::
        r27 = <K1>[1]  -- table-constant
        ::L27::
        r0 = r27()
        ::L28::
        r7 = r7
        ::L29::
        -- UNOP pc=29 sub=24
        ::L30::
        if None then goto L? end
        ::L31::
        goto L45
        ::L32::
        r64 = ""
        ::L33::
        -- TFORLOOP pc=33: next = I(b, r24, G) protocol; jump computed
        ::L34::
        r52 = <K9>[1]  -- table-constant
        ::L35::
        r16 = "error"
        ::L36::
        r49 = r32[r16]
        ::L37::
        ?40 = ?1(K?1)
        ::L38::
        r57 = "string"
        ::L39::
        r59 = r57 == r63
        ::L40::
        goto L185
        ::L41::
        r62 = <K9>[1]  -- table-constant
        ::L42::
        r24 = r23(r11, r62, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L43::
        r3 = "number"
        ::L44::
        -- ARITH pc=44 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L45::
        goto L310
        ::L46::
        r29 = nil
        ::L47::
        r2 = <K6>[1]  -- table-constant
        ::L48::
        r18 = "Luaq stream transport failed: "
        ::L49::
        r49 = <K7>[1]  -- table-constant
        ::L50::
        r11 = <K8>[1]  -- table-constant
        ::L51::
        ?33 = ?1(K?1)
        ::L52::
        r54 = 1
        ::L53::
        r39 = 160
        ::L54::
        ?50 = ?35(K?3, K?35)
        ::L55::
        -- ARITH pc=55 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L56::
        return K?23
        ::L57::
        r32 = 408
        ::L58::
        -- ARITH pc=58 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L59::
        goto L226
        ::L60::
        -- FORCHECK pc=60: numeric-for guard check + conditional jump
        ::L61::
        goto L92
        ::L62::
        r51 = "Body"
        ::L63::
        r12 = r56[r51]
        ::L64::
        -- UNOP pc=64 sub=26
        ::L65::
        r13 = 100663296
        ::L66::
        -- ARITH pc=66 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L67::
        if None then goto L? end
        ::L68::
        goto L100
        ::L69::
        r31 = <K9>[1]  -- table-constant
        ::L70::
        ?33 = ?1(K?1)
        ::L71::
        r22 = "table"
        ::L72::
        r8 = r22 ~= r54
        ::L73::
        if None then goto L? end
        ::L74::
        goto L193
        ::L75::
        ?2 = ?16(K?16)
        ::L77::
        goto L250
        ::L78::
        r16 = "Status"
        ::L79::
        r2 = r56[r16]
        ::L80::
        -- TFORLOOP pc=80: next = I(b, r24, G) protocol; jump computed
        ::L81::
        r38 = 400
        ::L82::
        r13 = r38 == r11
        ::L83::
        r9 = r13
        ::L84::
        if None then goto L? end
        ::L85::
        goto L324
        ::L86::
        -- FORCHECK pc=86: numeric-for guard check + conditional jump
        ::L87::
        goto L216
        ::L88::
        r21 = <K15>[1]  -- table-constant
        ::L89::
        r32 = r23(r18, r21, ?, ?, ?, ?, ?)
        ::L90::
        r59 = 599
        ::L91::
        r38 = r59 <= r11
        ::L92::
        goto L341
        ::L93::
        r17 = r23
        ::L94::
        if None then goto L? end
        ::L95::
        goto L95
        ::L96::
        -- FORCHECK pc=96: numeric-for guard check + conditional jump
        ::L97::
        goto L124
        ::L98::
        r15 = 300
        ::L99::
        -- ARITH pc=99 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L100::
        goto L343
        ::L101::
        r5 = <K10>[1]  -- table-constant
        ::L102::
        r59 = "Luaq stream transport response limit"
        ::L103::
        r52 = 0
        ::L104::
        ?20 = ?37(K?37)
        ::L105::
        goto L253
        ::L106::
        r29 = "/v4/session/open"
        ::L107::
        -- ARITH pc=107 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L108::
        goto L290
        ::L109::
        r38 = "/v4/session/read"
        ::L110::
        -- ARITH pc=110 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L111::
        goto L306
        ::L112::
        r40 = <K10>[1]  -- table-constant
        ::L113::
        r14 = "Luaq stream transport response"
        ::L114::
        r57 = 0
        ::L115::
        ?49 = ?48(K?48)
        ::L116::
        goto L87
        ::L117::
        r3 = r1
        ::L118::
        if None then goto L? end
        ::L119::
        goto L105
        ::L120::
        r1 = r51
        ::L121::
        if None then goto L? end
        ::L122::
        goto L169
        ::L123::
        -- FORCHECK pc=123: numeric-for guard check + conditional jump
        ::L124::
        -- TFORLOOP pc=124: next = I(b, r24, G) protocol; jump computed
        ::L125::
        r37 = "/v4/session/open"
        ::L126::
        r61 = r37 == r58
        ::L127::
        r51 = r61
        ::L128::
        if r61 then goto L? end
        ::L129::
        goto L108
        ::L130::
        r27 = nil
        ::L131::
        r7 = <K14>[1]  -- table-constant
        ::L132::
        return K?18
        ::L133::
        r11 = r2
        ::L134::
        r49 = <K9>[1]  -- table-constant
        ::L135::
        r24 = r49(r2, r18, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L136::
        r29 = "number"
        ::L137::
        r2 = r29 == r18
        ::L138::
        r27 = r2
        ::L139::
        if None then goto L? end
        ::L140::
        -- TFORLOOP pc=140: next = I(b, r24, G) protocol; jump computed
        ::L141::
        r31 = 200
        ::L142::
        -- ARITH pc=142 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L143::
        goto L353
        ::L144::
        r17 = <K10>[1]  -- table-constant
        ::L145::
        r26 = "Luaq stream transport "
        ::L146::
        r37 = <K8>[1]  -- table-constant
        ::L147::
        ?30 = ?1(K?1)
        ::L148::
        r13 = r31
        ::L149::
        if None then goto L? end
        ::L150::
        -- TFORLOOP pc=150: next = I(b, r24, G) protocol; jump computed
        ::L151::
        r27 = r37
        ::L152::
        goto L191
        ::L153::
        if None then goto L? end
        ::L154::
        goto L313
        ::L155::
        r7 = <K9>[1]  -- table-constant
        ::L156::
        ?30 = ?1(K?1)
        ::L157::
        r55 = "number"
        ::L158::
        -- ARITH pc=158 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L159::
        r3 = r25
        ::L160::
        if r25 then goto L? end
        ::L161::
        -- TFORLOOP pc=161: next = I(b, r24, G) protocol; jump computed
        ::L162::
        r59 = r13
        ::L163::
        if None then goto L? end
        ::L164::
        -- TFORLOOP pc=164: next = I(b, r24, G) protocol; jump computed
        ::L165::
        r37 = <K9>[1]  -- table-constant
        ::L166::
        ?9 = ?1(K?1)
        ::L167::
        r15 = "table"
        ::L168::
        r51 = r15 == r26
        ::L169::
        goto L119
        ::L170::
        r62 = "error"
        ::L171::
        r30 = r32[r62]
        ::L172::
        r20 = "challenge_expired"
        ::L173::
        -- ARITH pc=173 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L174::
        -- TFORLOOP pc=174: next = I(b, r24, G) protocol; jump computed
        ::L175::
        ?70 = ?41(K?41)
        ::L177::
        goto L31
        ::L178::
        r9 = 500
        ::L179::
        -- ARITH pc=179 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L180::
        r38 = r12
        ::L181::
        if None then goto L? end
        ::L182::
        -- TFORLOOP pc=182: next = I(b, r24, G) protocol; jump computed
        ::L183::
        r30 = 200
        ::L184::
        -- ARITH pc=184 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L185::
        goto L316
        ::L186::
        r14 = r59
        ::L187::
        if None then goto L? end
        ::L188::
        goto L237
        ::L189::
        r22 = 300
        ::L190::
        -- ARITH pc=190 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L191::
        goto L263
        ::L192::
        if None then goto L? end
        ::L193::
        goto L204
        ::L194::
        r11 = <K10>[1]  -- table-constant
        ::L195::
        r49 = "Luaq stream transport returned "
        ::L196::
        r18 = <K9>[1]  -- table-constant
        ::L197::
        r24 = r18(r56, r29, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L198::
        -- ARITH pc=198 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L199::
        r27 = 0
        ::L200::
        r23 = r11(r16, r27, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L201::
        -- TFORLOOP pc=201: next = I(b, r24, G) protocol; jump computed
        ::L202::
        r20 = 425
        ::L203::
        -- ARITH pc=203 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L204::
        goto L74
        ::L205::
        r52 = nil
        ::L206::
        r6 = <K6>[1]  -- table-constant
        ::L207::
        r61 = "Luaq stream transport "
        ::L208::
        r17 = <K8>[1]  -- table-constant
        ::L209::
        ?30 = ?1(K?1)
        ::L210::
        -- ARITH pc=210 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L211::
        return K?19
        ::L212::
        r9 = r64 .. r12
        ::L213::
        -- ARITH pc=213 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L214::
        r60 = 0
        ::L215::
        ?8 = ?45(K?45)
        ::L216::
        goto L297
        ::L217::
        r27 = r22
        ::L218::
        if None then goto L? end
        ::L219::
        goto L331
        ::L220::
        ?52 = ?2(K?2)
        ::L222::
        goto L177
        ::L223::
        return
        ::L224::
        r24 = r37
        ::L225::
        if None then goto L? end
        ::L226::
        goto L40
        ::L227::
        ?307 = ?16(K?16)
        ::L229::
        goto L201
        ::L230::
        r1 = <K9>[1]  -- table-constant
        ::L231::
        r17 = "Body"
        ::L232::
        r26 = r56[r17]
        ::L233::
        r24 = r61(r26, r1, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L234::
        r52 = "string"
        ::L235::
        r6 = r52 ~= r61
        ::L236::
        if None then goto L? end
        ::L237::
        goto L345
        ::L238::
        r40 = ": "
        ::L239::
        r10 = "error"
        ::L240::
        r19 = r32[r10]
        ::L241::
        r14 = r19 .. r40
        ::L242::
        goto L174
        ::L243::
        r23 = r27
        ::L244::
        if None then goto L? end
        ::L245::
        goto L245
        ::L246::
        r62 = "error"
        ::L247::
        r24 = r32[r62]
        ::L248::
        r15 = "context_rejected"
        ::L249::
        -- ARITH pc=249 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L250::
        -- TFORLOOP pc=250: next = I(b, r24, G) protocol; jump computed
        ::L251::
        r24 = 429
        ::L252::
        -- ARITH pc=252 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L253::
        goto L219
        ::L254::
        r6 = <K11>[1]  -- table-constant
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
        -- ARITH pc=260 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L261::
        r37 = r12
        ::L262::
        if r12 then goto L? end
        ::L263::
        -- TFORLOOP pc=263: next = I(b, r24, G) protocol; jump computed
        ::L264::
        r23 = r6(r5, r39, r7, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L265::
        r27 = r7[r24]
        ::L266::
        r29 = r7[r23]
        ::L267::
        r2 = r27
        ::L268::
        r18 = r29
        ::L269::
        r29 = <K2>[1]  -- table-constant
        ::L270::
        r27 = <K12>[1]  -- table-constant
        ::L271::
        r7 = <K5>[1]  -- table-constant
        ::L272::
        r22 = r29(r27, r7, r2, r8, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L273::
        r54 = r8[r24]
        ::L274::
        r39 = r8[r23]
        ::L275::
        r31 = r54
        ::L276::
        r32 = r39
        ::L277::
        r39 = <K1>[1]  -- table-constant
        ::L278::
        r0 = r39()
        ::L279::
        r8 = 403
        ::L280::
        -- ARITH pc=280 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L281::
        r22 = r39
        ::L282::
        if None then goto L? end
        ::L283::
        goto L304
        ::L284::
        r26 = "responseEncoding"
        ::L285::
        r17 = r50[r26]
        ::L286::
        r1 = "raw-indexed-v1"
        ::L287::
        -- ARITH pc=287 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L288::
        -- TFORLOOP pc=288: next = I(b, r24, G) protocol; jump computed
        ::L289::
        -- FORCHECK pc=289: numeric-for guard check + conditional jump
        ::L290::
        goto L283
        ::L291::
        if None then goto L? end
        ::L292::
        -- TFORLOOP pc=292: next = I(b, r24, G) protocol; jump computed
        ::L293::
        r64 = <K9>[1]  -- table-constant
        ::L294::
        r24 = r64(r32, r10, ?, ?, ?, ?, ?, ?, ?)
        ::L295::
        r53 = "table"
        ::L296::
        -- ARITH pc=296 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L297::
        goto L308
        ::L298::
        -- UNOP pc=298 sub=24
        ::L299::
        r28 = r60
        ::L300::
        if r60 then goto L? end
        ::L301::
        goto L292
        ::L302::
        r51 = r9
        ::L303::
        if None then goto L? end
        ::L304::
        goto L164
        ::L305::
        r22 = r31
        ::L306::
        goto L85
        ::L307::
        r17 = r51
        ::L308::
        -- TFORLOOP pc=308: next = I(b, r24, G) protocol; jump computed
        ::L309::
        if None then goto L? end
        ::L310::
        goto L111
        ::L311::
        r55 = r24
        ::L312::
        if None then goto L? end
        ::L313::
        goto L140
        ::L314::
        r13 = nil
        ::L315::
        r5 = <K13>[1]  -- table-constant
        ::L316::
        return K?20
        ::L317::
        ?50 = ?43(K?43)
        ::L319::
        -- TFORLOOP pc=319: next = I(b, r24, G) protocol; jump computed
        ::L320::
        r5 = <K9>[1]  -- table-constant
        ::L321::
        r24 = r5(r32, r8, ?, ?, ?, ?, ?, ?, ?)
        ::L322::
        r54 = "table"
        ::L323::
        r13 = r54 == r8
        ::L324::
        goto L161
        ::L325::
        r9 = r31
        ::L326::
        -- TFORLOOP pc=326: next = I(b, r24, G) protocol; jump computed
        ::L327::
        r27 = "StatusCode"
        ::L328::
        r29 = r56[r27]
        ::L329::
        r2 = r29
        ::L330::
        if r29 then goto L? end
        ::L331::
        -- TFORLOOP pc=331: next = I(b, r24, G) protocol; jump computed
        ::L332::
        r29 = <K9>[1]  -- table-constant
        ::L333::
        ?9 = ?1(K?1)
        ::L334::
        r20 = "table"
        ::L335::
        -- ARITH pc=335 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L336::
        goto L242
        ::L337::
        r8 = 0
        ::L338::
        r22 = r8 == r11
        ::L339::
        r54 = r22
        ::L340::
        if r22 then goto L? end
        ::L341::
        goto L56
        ::L342::
        r37 = r38
        ::L343::
        goto L150
        ::L344::
        if None then goto L? end
        ::L345::
        goto L143
        ::L346::
        r59 = <K10>[1]  -- table-constant
        ::L347::
        r5 = "Luaq stream transport returned "
        ::L348::
        r38 = <K9>[1]  -- table-constant
        ::L349::
        r24 = r38(r56, r12, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L350::
        r13 = r12 .. r5
        ::L351::
        r51 = 0
        ::L352::
        r23 = r59(r13, r51, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L353::
        goto L61
        ::L354::
        r39 = r55
        ::L355::
        if None then goto L? end
        ::L356::
        goto L188
    end

---- proto root.2.11 (pid 54, T=16, consts=6, ins=18, children=[])
    -- constants: k1="InvokeServer", k2="Luaq stream transport integrity", k3=0, k4=4294367706, k5=3638761143, k6=1592692706
    local function P_root_2_11(env, ...)
        local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16
        ::L1::
        r4 = <K1>[1]  -- table-constant
        ::L2::
        r12 = <K2>[1]  -- table-constant
        ::L3::
        r1 = "InvokeServer"
        ::L4::
        r6 = r12[r1]
        ::L5::
        r8 = <K3>[1]  -- table-constant
        ::L6::
        r4 = r4(r6, r8, r2, ?, ?, ?, ?, ?)
        ::L7::
        -- UNOP pc=7 sub=24
        ::L8::
        if None then goto L? end
        ::L9::
        -- TFORLOOP pc=9: next = I(b, r3, G) protocol; jump computed
        ::L10::
        -- FORCHECK pc=10: numeric-for guard check + conditional jump
        ::L11::
        -- TFORLOOP pc=11: next = I(b, r3, G) protocol; jump computed
        ::L12::
        return 
        ::L13::
        r11 = <K4>[1]  -- table-constant
        ::L14::
        r3 = "Luaq stream transport integrity"
        ::L15::
        r7 = 0
        ::L16::
        r4 = r11(r3)
        ::L17::
        -- TFORLOOP pc=17: next = I(b, r3, G) protocol; jump computed
        ::L18::
        return
    end

---- proto root.2.12 (pid 55, T=8, consts=1, ins=12, children=[])
    -- constants: k1=1154563908
    local function P_root_2_12(env, ...)
        local r1, r2, r3, r4, r5, r6, r7, r8
        ::L1::
        -- FORCHECK pc=1: numeric-for guard check + conditional jump
        ::L2::
        -- TFORLOOP pc=2: next = I(b, r1, G) protocol; jump computed
        ::L3::
        r6 = <K1>[1]  -- table-constant
        ::L4::
        r0 = r6()
        ::L5::
        r4 = <K2>[1]  -- table-constant
        ::L6::
        r6 = <K3>[1]  -- table-constant
        ::L7::
        ?3 = ?2(K?3, K?2)
        ::L8::
        r5 = r7
        ::L9::
        r7 = <K1>[1]  -- table-constant
        ::L10::
        r0 = r7()
        ::L11::
        return 
        ::L12::
        return
    end

---- proto root.2.13 (pid 56, T=16, consts=6, ins=21, children=[])
    -- constants: k1=1, k2="LUAQ_STREAM_", k3="_V4\0", k4="\0", k5=2622547782, k6=2857948345
    local function P_root_2_13(env, ...)
        local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16
        ::L1::
        -- FORCHECK pc=1: numeric-for guard check + conditional jump
        ::L2::
        -- TFORLOOP pc=2: next = I(b, r13, G) protocol; jump computed
        ::L3::
        r10 = r9(r8, r12, r24, r8, r13, r14, r5, r16, r12, r9, r9, r16)
        ::L5::
        return
        ::L12::
        r5 = "LUAQ_STREAM_"
        ::L13::
        r14 = "_V4\0"
        ::L14::
        r15 = <K2>[1]  -- table-constant
        ::L15::
        r12 = "\0"
        ::L16::
        ?8 = ?4(K?2, K?8)
        ::L17::
        -- ARITH pc=17 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L18::
        -- ARITH pc=18 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L19::
        -- ARITH pc=19 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L20::
        return 
        ::L21::
        r8 = {}
        ::L22::
        r9 = SENTINEL
        ::L23::
        ?12 = ?5(K?12)
        ::L24::
        r16 = r8
        ::L25::
        r12 = 1
        ::L26::
        -- UNOP pc=26 sub=26
        ::L27::
        ?5 = ?8(K?3, K?7, K?5)
        ::L28::
        -- TFORLOOP pc=28: next = I(b, r13, G) protocol; jump computed
    end

---- proto root.2.14 (pid 57, T=32, consts=9, ins=63, children=[])
    -- constants: k1=1, k2=3, k3=" (after 3 attempts)", k4="", k5=0, k6="function", k7=0.5, k8=3419631317, k9=1501882328
    local function P_root_2_14(env, ...)
        local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32
        ::L1::
        r14 = 1
        ::L2::
        r15 = 3
        ::L3::
        ?3 = ?2(K?8, K?3, K?3)
        ::L4::
        -- TFORLOOP pc=4: next = I(b, r16, G) protocol; jump computed
        ::L5::
        -- FORPREP pc=5: numeric-for init + conditional skip
        ::L6::
        goto L20
        ::L7::
        -- ARITH pc=7 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L8::
        r6 = 0
        ::L9::
        r15 = r14(r3, r6, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L10::
        goto L34
        ::L11::
        r26 = <K6>[1]  -- table-constant
        ::L12::
        r15 = 0.5
        ::L13::
        -- ARITH pc=13 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L14::
        r16 = r26(r3, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L15::
        goto L15
        ::L16::
        -- OP59193 pc=16 end ; E=o[E]; F=o[F]; do p[F]=p[F]+p[E]; end ; end ;
        ::L17::
        goto L4
        ::L18::
        return K?19
        ::L19::
        -- FORCHECK pc=19: numeric-for guard check + conditional jump
        ::L20::
        -- TFORLOOP pc=20: next = I(b, r16, G) protocol; jump computed
        ::L21::
        r5 = r27
        ::L22::
        r15 = <K1>[1]  -- table-constant
        ::L23::
        r14 = <K2>[1]  -- table-constant
        ::L24::
        r15 = r13(r14, r14, r31)
        ::L25::
        r28 = r13[r16]
        ::L26::
        r1 = r13[r15]
        ::L27::
        r2 = r13[r14]
        ::L28::
        r29 = r28
        ::L29::
        r30 = r1
        ::L30::
        r12 = r2
        ::L31::
        r28 = <K3>[1]  -- table-constant
        ::L32::
        -- ARITH pc=32 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L33::
        if None then goto L? end
        ::L34::
        goto L17
        ::L35::
        r7 = <K5>[1]  -- table-constant
        ::L36::
        r6 = <K6>[1]  -- table-constant
        ::L37::
        ?11 = ?1(K?1)
        ::L38::
        r25 = "function"
        ::L39::
        -- ARITH pc=39 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L40::
        if None then goto L? end
        ::L41::
        goto L10
        ::L42::
        return
        ::L43::
        -- UNOP pc=43 sub=24
        ::L44::
        r28 = r13
        ::L45::
        if r13 then goto L? end
        ::L46::
        goto L61
        ::L47::
        r8 = ""
        ::L48::
        goto L6
        ::L49::
        r14 = <K4>[1]  -- table-constant
        ::L50::
        r15 = r12
        ::L51::
        r26 = r11
        ::L52::
        if None then goto L? end
        ::L53::
        goto L54
        ::L54::
        return 
        ::L55::
        r26 = " (after 3 attempts)"
        ::L56::
        goto L58
        ::L57::
        if None then goto L? end
        ::L58::
        goto L48
        ::L59::
        ?107 = ?9(K?9)
        ::L61::
        goto L46
        ::L62::
        r10 = 3
        ::L63::
        -- ARITH pc=63 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L64::
        goto L56
    end

---- proto root.2.15 (pid 58, T=128, consts=46, ins=307, children=[])
    -- constants: k1="table", k2="buildId", k3="sessionId", k4="revision", k5="expiresAt", k6="sequence", k7="region", k8="access", k9="responseEncoding", k10="number", k11="nonce", k12="string", k13="ciphertext", k14="responseTag", k15="Luaq stream response", k16=0, k17="raw-v1", k18="raw-indexed-v1", k19=nil, k20="RESPONSE_BYTES", k21="salt", k22="", k23="challengeNonce", k24="\0", k25="RESPONSE", k26="Luaq stream authentication", k27=12, k28="Luaq stream nonce", k29="ENCRYPTION", k30=2103216084, k31=1376432942, k32=2134416973, k33=3014774227, k34=881917320, k35=318674333, k36=3680226207, k37=2572736924, k38=3233156045, k39=945280283, k40=1273178230, k41=65264454, k42=1469968491, k43=3858309274, k44=1680919567, k45=1810393954, k46=1274997466
    local function P_root_2_15(env, ...)
        local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48, r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64, r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80, r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96, r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112, r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128
        ::L1::
        r47 = <K1>[1]  -- table-constant
        ::L2::
        r56 = r47(r59, r24, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L3::
        r55 = "table"
        ::L4::
        -- ARITH pc=4 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L5::
        r36 = r13
        ::L6::
        if r13 then goto L? end
        ::L7::
        goto L266
        ::L8::
        r45 = ""
        ::L9::
        goto L279
        ::L10::
        r39 = r128
        ::L11::
        r50 = <K10>[1]  -- table-constant
        ::L12::
        r128 = <K11>[1]  -- table-constant
        ::L13::
        r127 = <K8>[1]  -- table-constant
        ::L14::
        r33 = r127
        ::L15::
        if None then goto L? end
        ::L16::
        goto L225
        ::L17::
        -- FORCHECK pc=17: numeric-for guard check + conditional jump
        ::L18::
        goto L300
        ::L19::
        r57 = <K7>[1]  -- table-constant
        ::L20::
        r63 = "Luaq stream authentication"
        ::L21::
        r3 = 0
        ::L22::
        ?16 = ?54(K?54)
        ::L23::
        -- TFORLOOP pc=23: next = I(b, r56, G) protocol; jump computed
        ::L24::
        r42 = "access"
        ::L25::
        r25 = r59[r42]
        ::L26::
        -- ARITH pc=26 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L27::
        goto L130
        ::L28::
        -- OP51566 pc=28 end ; do O[E][1]=p[o[F]]; end ; end ;
        ::L29::
        r48 = 0
        ::L30::
        -- ARITH pc=30 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L31::
        r57 = r58
        ::L32::
        if None then goto L? end
        ::L33::
        -- TFORLOOP pc=33: next = I(b, r56, G) protocol; jump computed
        ::L34::
        ?55 = ?35(K?11, K?6, K?58, K?56, K?86, K?35)
        ::L35::
        r11 = r8
        ::L36::
        if None then goto L? end
        ::L37::
        goto L216
        ::L38::
        r6 = <K9>[1]  -- table-constant
        ::L39::
        r34 = "ciphertext"
        ::L40::
        r3 = r59[r34]
        ::L41::
        r56 = r6(r3, r63, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L42::
        r115 = r63
        ::L43::
        goto L67
        ::L44::
        ?462 = ?66(K?66)
        ::L46::
        -- TFORLOOP pc=46: next = I(b, r56, G) protocol; jump computed
        ::L47::
        r34 = <K7>[1]  -- table-constant
        ::L48::
        r17 = "Luaq stream nonce"
        ::L49::
        r6 = 0
        ::L50::
        ?23 = ?51(K?51)
        ::L51::
        goto L169
        ::L52::
        r7 = <K1>[1]  -- table-constant
        ::L53::
        r116 = "expiresAt"
        ::L54::
        r11 = r59[r116]
        ::L55::
        r56 = r35(r11, r7, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L56::
        r21 = "number"
        ::L57::
        -- ARITH pc=57 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L58::
        goto L64
        ::L59::
        ?15 = ?11(K?11)
        ::L61::
        -- TFORLOOP pc=61: next = I(b, r56, G) protocol; jump computed
        ::L62::
        ?39 = ?62(K?62)
        ::L64::
        goto L241
        ::L65::
        ?308 = ?83(K?83)
        ::L67::
        goto L204
        ::L68::
        r57 = <K15>[1]  -- table-constant
        ::L69::
        r115 = r54(r57, r23, r10, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L70::
        ?15(K?15)
        ::L72::
        goto L114
        ::L73::
        r99 = <K6>[1]  -- table-constant
        ::L74::
        r9 = "raw-indexed-v1"
        ::L75::
        r104 = r9 == r99
        ::L76::
        goto L96
        ::L77::
        r15 = <K6>[1]  -- table-constant
        ::L78::
        r1 = "raw-v1"
        ::L79::
        r119 = r1 == r15
        ::L80::
        r104 = r119
        ::L81::
        if r119 then goto L? end
        ::L82::
        -- TFORLOOP pc=82: next = I(b, r56, G) protocol; jump computed
        ::L83::
        r44 = "\0"
        ::L84::
        r100 = <K13>[1]  -- table-constant
        ::L85::
        -- UNOP pc=85 sub=26
        ::L86::
        r56 = r100(r117, r12, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L87::
        -- ARITH pc=87 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L88::
        -- ARITH pc=88 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L89::
        -- ARITH pc=89 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L90::
        -- ARITH pc=90 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L91::
        -- ARITH pc=91 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L92::
        goto L282
        ::L93::
        -- FORCHECK pc=93: numeric-for guard check + conditional jump
        ::L94::
        goto L160
        ::L95::
        -- FORCHECK pc=95: numeric-for guard check + conditional jump
        ::L96::
        -- TFORLOOP pc=96: next = I(b, r56, G) protocol; jump computed
        ::L97::
        r8 = r104
        ::L98::
        r16 = r104
        ::L99::
        if None then goto L? end
        ::L100::
        -- TFORLOOP pc=100: next = I(b, r56, G) protocol; jump computed
        ::L101::
        r23 = ""
        ::L102::
        -- TFORLOOP pc=102: next = I(b, r56, G) protocol; jump computed
        ::L103::
        ?39 = ?41(K?41)
        ::L105::
        goto L51
        ::L106::
        return
        ::L107::
        ?92 = ?4(K?4)
        ::L109::
        -- TFORLOOP pc=109: next = I(b, r56, G) protocol; jump computed
        ::L110::
        if None then goto L? end
        ::L111::
        goto L271
        ::L112::
        r17 = <K16>[1]  -- table-constant
        ::L113::
        r115 = <K15>[1]  -- table-constant
        ::L114::
        ?34 = ?70(K?18, K?34)
        ::L115::
        r3 = "expiresAt"
        ::L116::
        r34 = r59[r3]
        ::L117::
        r125 = <K5>[1]  -- table-constant
        ::L118::
        -- ARITH pc=118 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L119::
        -- TFORLOOP pc=119: next = I(b, r56, G) protocol; jump computed
        ::L120::
        r128 = nil
        ::L121::
        goto L9
        ::L122::
        r22 = ""
        ::L123::
        -- TFORLOOP pc=123: next = I(b, r56, G) protocol; jump computed
        ::L124::
        ?21(K?21)
        ::L126::
        goto L243
        ::L127::
        r63 = <K6>[1]  -- table-constant
        ::L128::
        r34 = "raw-indexed-v1"
        ::L129::
        -- ARITH pc=129 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L130::
        goto L167
        ::L131::
        ?9(K?9)
        ::L133::
        goto L317
        ::L134::
        r114 = "sequence"
        ::L135::
        r124 = r59[r114]
        ::L136::
        -- ARITH pc=136 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L137::
        goto L106
        ::L138::
        r15 = <K8>[1]  -- table-constant
        ::L139::
        r126 = r15
        ::L140::
        if None then goto L? end
        ::L141::
        goto L260
        ::L142::
        r34 = <K9>[1]  -- table-constant
        ::L143::
        r63 = "nonce"
        ::L144::
        r57 = r59[r63]
        ::L145::
        r56 = r34(r57, r48, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L146::
        r23 = r48
        ::L147::
        r48 = r48
        ::L148::
        -- UNOP pc=148 sub=26
        ::L149::
        r3 = 12
        ::L150::
        -- ARITH pc=150 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L151::
        if None then goto L? end
        ::L152::
        -- TFORLOOP pc=152: next = I(b, r56, G) protocol; jump computed
        ::L153::
        -- FORCHECK pc=153: numeric-for guard check + conditional jump
        ::L154::
        goto L252
        ::L155::
        ?4(K?4)
        ::L157::
        goto L23
        ::L158::
        ?16(K?16)
        ::L160::
        goto L133
        ::L161::
        r31 = <K1>[1]  -- table-constant
        ::L162::
        r39 = "ciphertext"
        ::L163::
        r50 = r59[r39]
        ::L164::
        r56 = r31(r50, r128, ?, ?, ?, ?, ?)
        ::L165::
        r33 = "string"
        ::L166::
        r27 = r33 ~= r128
        ::L167::
        goto L152
        ::L168::
        if None then goto L? end
        ::L169::
        goto L111
        ::L170::
        r115 = <K15>[1]  -- table-constant
        ::L171::
        r6 = r115
        ::L172::
        if r115 then goto L? end
        ::L173::
        -- TFORLOOP pc=173: next = I(b, r56, G) protocol; jump computed
        ::L174::
        r52 = <K12>[1]  -- table-constant
        ::L175::
        r5 = "RESPONSE"
        ::L176::
        r46 = <K2>[1]  -- table-constant
        ::L177::
        r60 = <K3>[1]  -- table-constant
        ::L178::
        r53 = <K4>[1]  -- table-constant
        ::L179::
        r121 = <K5>[1]  -- table-constant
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
        if r48 then goto L? end
        ::L191::
        goto L100
        ::L192::
        r4 = <K1>[1]  -- table-constant
        ::L193::
        r126 = "responseTag"
        ::L194::
        r8 = r59[r126]
        ::L195::
        r56 = r9(r8, r4, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L196::
        r99 = "string"
        ::L197::
        r103 = r99 ~= r9
        ::L198::
        goto L109
        ::L199::
        -- FORCHECK pc=199: numeric-for guard check + conditional jump
        ::L200::
        goto L123
        ::L201::
        r46 = "region"
        ::L202::
        r5 = r59[r46]
        ::L203::
        r53 = r28 ~= r5
        ::L204::
        goto L154
        ::L205::
        r2 = <K1>[1]  -- table-constant
        ::L206::
        r122 = "nonce"
        ::L207::
        r120 = r59[r122]
        ::L208::
        ?65 = ?1(K?1)
        ::L209::
        r49 = "string"
        ::L210::
        -- ARITH pc=210 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L211::
        goto L220
        ::L212::
        r122 = "challengeNonce"
        ::L213::
        r30 = r59[r122]
        ::L214::
        r2 = r30
        ::L215::
        if r30 then goto L? end
        ::L216::
        goto L223
        ::L217::
        r116 = "\0"
        ::L218::
        r7 = <K6>[1]  -- table-constant
        ::L219::
        r11 = r7 .. r116
        ::L220::
        -- TFORLOOP pc=220: next = I(b, r56, G) protocol; jump computed
        ::L221::
        ?139 = ?46(K?46)
        ::L223::
        goto L92
        ::L224::
        r2 = ""
        ::L225::
        goto L33
        ::L226::
        r103 = <K12>[1]  -- table-constant
        ::L227::
        r4 = "RESPONSE_BYTES"
        ::L228::
        r51 = <K2>[1]  -- table-constant
        ::L229::
        r126 = <K3>[1]  -- table-constant
        ::L230::
        r15 = <K4>[1]  -- table-constant
        ::L231::
        r119 = <K5>[1]  -- table-constant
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
        if r49 then goto L? end
        ::L241::
        goto L121
        ::L242::
        r18 = ""
        ::L243::
        goto L82
        ::L244::
        r19 = "sessionId"
        ::L245::
        r10 = r59[r19]
        ::L246::
        r45 = <K3>[1]  -- table-constant
        ::L247::
        -- ARITH pc=247 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L248::
        goto L94
        ::L249::
        r10 = <K17>[1]  -- table-constant
        ::L250::
        r115 = r39
        ::L251::
        if r39 then goto L? end
        ::L252::
        goto L37
        ::L253::
        ?46(K?46)
        ::L255::
        -- TFORLOOP pc=255: next = I(b, r56, G) protocol; jump computed
        ::L256::
        r6 = "revision"
        ::L257::
        r17 = r59[r6]
        ::L258::
        r48 = <K4>[1]  -- table-constant
        ::L259::
        -- ARITH pc=259 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L260::
        goto L69
        ::L261::
        r51 = <K9>[1]  -- table-constant
        ::L262::
        r103 = "ciphertext"
        ::L263::
        r33 = r59[r103]
        ::L264::
        r56 = r127(r33, r51, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L265::
        r126 = r127
        ::L266::
        -- TFORLOOP pc=266: next = I(b, r56, G) protocol; jump computed
        ::L267::
        r26 = "buildId"
        ::L268::
        r101 = r59[r26]
        ::L269::
        r40 = <K2>[1]  -- table-constant
        ::L270::
        -- ARITH pc=270 end ; do local G,P=p[o[Q]],p[o[u]]; local b=I; local V; if b
        ::L271::
        goto L198
        ::L272::
        r104 = <K7>[1]  -- table-constant
        ::L273::
        r1 = "Luaq stream response"
        ::L274::
        r119 = 0
        ::L275::
        ?81 = ?66(K?66)
        ::L276::
        goto L76
        ::L277::
        ?73 = ?66(K?66)
        ::L279::
        goto L119
        ::L280::
        ?28 = ?34(K?12, K?27, K?4, K?20, K?71, K?54, K?28)
        ::L281::
        r41 = r10
        ::L282::
        goto L288
        ::L283::
        ?8 = ?32(K?32)
        ::L285::
        goto L173
        ::L286::
        r104 = "ciphertext"
        ::L287::
        r16 = r59[r104]
        ::L288::
        goto L43
        ::L289::
        ?32 = ?73(K?2, K?32)
        ::L290::
        r14 = r19
        ::L291::
        r19 = <K14>[1]  -- table-constant
        ::L292::
        r56 = <K9>[1]  -- table-constant
        ::L293::
        r58 = "responseTag"
        ::L294::
        r115 = r59[r58]
        ::L295::
        r6 = r56(r56)
        ::L296::
        ?40 = ?59(K?59)
        ::L297::
        ?38 = ?34(K?38)
        ::L298::
        -- UNOP pc=298 sub=24
        ::L299::
        if None then goto L? end
        ::L300::
        -- TFORLOOP pc=300: next = I(b, r56, G) protocol; jump computed
        ::L301::
        r119 = r126
        ::L302::
        goto L276
        ::L303::
        r115 = "challengeNonce"
        ::L304::
        r58 = r59[r115]
        ::L305::
        r45 = r58
        ::L306::
        if r58 then goto L? end
        ::L307::
        goto L7
        ::L308::
        r17 = <K10>[1]  -- table-constant
        ::L309::
        r34 = <K11>[1]  -- table-constant
        ::L310::
        r3 = <K12>[1]  -- table-constant
        ::L311::
        r63 = "ENCRYPTION"
        ::L312::
        r57 = <K3>[1]  -- table-constant
        ::L313::
        r3 = r48(r55, r63)
        ::L314::
        ?15 = ?23(K?23)
        ::L315::
        ?15 = ?40(K?15)
        ::L316::
        r6 = r45
        ::L317::
        goto L27
        ::L318::
        r20 = "responseEncoding"
        ::L319::
        r44 = r59[r20]
        ::L320::
        r54 = <K6>[1]  -- table-constant
        ::L321::
        -- ARITH pc=321 end ; do local G,P=p[o[u]],p[o[Q]]; local b=I; local V; if b
        ::L322::
        goto L102
    end

---- proto root.2.16 (pid 59, T=16, consts=13, ins=47, children=[])
    -- constants: k1=nil, k2=3, k3=1, k4=2, k5="Luaq stream dependency", k6=0, k7=1519916834, k8=3620444195, k9=1792638236, k10=2822568500, k11=3751734835, k12=1472018729, k13=3610453910
    local function P_root_2_16(env, ...)
        local r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16
        ::L1::
        -- FORCHECK pc=1: numeric-for guard check + conditional jump
        ::L2::
        goto L18
        ::L3::
        r1 = 3
        ::L4::
        r11 = r8[r1]
        ::L5::
        r3 = r11(r1)
        ::L6::
        r5 = r3[r1]
        ::L7::
        r9 = r3[r2]
        ::L8::
        r6 = r5
        ::L9::
        r14 = r9
        ::L10::
        -- TFORLOOP pc=10: next = I(b, r1, G) protocol; jump computed
        ::L11::
        -- FORCHECK pc=11: numeric-for guard check + conditional jump
        ::L12::
        -- TFORLOOP pc=12: next = I(b, r1, G) protocol; jump computed
        ::L13::
        return K?9
        ::L14::
        r11 = r14
        ::L15::
        if None then goto L? end
        ::L16::
        -- TFORLOOP pc=16: next = I(b, r1, G) protocol; jump computed
        ::L17::
        r11 = r14[r7]
        ::L18::
        -- TFORLOOP pc=18: next = I(b, r1, G) protocol; jump computed
        ::L19::
        r6 = <K1>[1]  -- table-constant
        ::L20::
        r13 = r6[r12]
        ::L21::
        r8 = r13
        ::L22::
        r6 = nil
        ::L23::
        r14 = nil
        ::L24::
        if None then goto L? end
        ::L25::
        goto L25
        ::L26::
        r2 = 3
        ::L27::
        r10 = r8[r2]
        ::L28::
        if None then goto L? end
        ::L29::
        goto L10
        ::L30::
        -- TFORLOOP pc=30: next = I(b, r1, G) protocol; jump computed
        ::L31::
        return
        ::L32::
        r4 = <K2>[1]  -- table-constant
        ::L33::
        r11 = "Luaq stream dependency"
        ::L34::
        r1 = 0
        ::L35::
        r2 = r4(r11, r1, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ::L36::
        goto L12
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
        -- TFORLOOP pc=43: next = I(b, r1, G) protocol; jump computed
        ::L44::
        r9 = r11
        ::L45::
        -- UNOP pc=45 sub=24
        ::L46::
        if None then goto L? end
        ::L47::
        -- TFORLOOP pc=47: next = I(b, r1, G) protocol; jump computed
    end
