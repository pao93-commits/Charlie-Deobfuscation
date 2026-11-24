local function kit_s(x)
    assert(x ~= nil)
    return x
end
local function kit_j(t, a, b, i, v)
    t[i] = v
    return t
end
local varargs
function build_closures_root(env, ...)
    return pin_12_globals, msg_https___lol_sillyfa_de_5959
end
function pin_12_globals(env, ...)
    local tmp5, tmp8, arg_bind, tmp16, tmp19, tmp20, tmp24, tmp25, tmp27, tmp29, tmp31, tmp32, tmp33, wrap_tmp_19, tmp38, env_read
    arg_bind = ...
    arg_bind = {arg_bind}
    wrap_tmp_19 = {env.pcall}
    tmp29 = {nil}
    tmp29[1] = probe_call__2795077677
    env_read = {nil}
    env_read[1] = probe_call_nil
    tmp25 = {nil}
    tmp25[1] = build_closures_3
    tmp32 = {nil}
    tmp32[1] = msg___tostring
    tmp24 = {nil}
    tmp24[1] = build_closures_5
    tmp16 = {nil}
    tmp16[1] = build_closures_6
    tmp20 = {nil}
    tmp20[1] = build_closures_7
    tmp8 = {nil}
    tmp8[1] = probe_call_n
    tmp38 = {nil}
    tmp38[1] = probe_call_nil_4
    tmp19 = {nil}
    tmp19[1] = probe_call___index
    tmp27 = {nil}
    tmp27[1] = build_closures_11
    tmp5 = table.pack(wrap_tmp_19[1](probe_call_true))
    tmp31 = tmp5[2]
    tmp33 = not tmp5[1]
    tmp5 = tmp33
    if not tmp33 then
        tmp5 = tmp31 >= true
    end
    if tmp5 then
        arg_bind[1]()
    end
    return "× \028]Zdu\0151Õ87ÎÐVn²·\025v_¨ÀqJL½@"
end
function probe_call__2795077677(env, ...)
    local arg_bind
    arg_bind = ...
    if not arg_bind then
        (2795077677)()
    end
    return
end
function probe_call_nil(env, ...)
    local const__7, tmp2, const__10, tmp6, wrap_tmp, wrap_tmp_2, const__10_2, wrap_tmp_3, tmp11, tmp12, str_flag
    wrap_tmp_3 = {0}
    wrap_tmp_2 = {0}
    wrap_tmp = {{}}
    tmp6 = {}
    tmp6.__index = msg_luaq_fallback
    tmp6.__newindex = probe_call_nil_2
    tmp6.__metatable = wrap_tmp[1]
    tmp12 = {}
    tmp12.value = 17
    const__10 = ("__index")(tmp12, tmp6)
    tmp6 = const__10
    str_flag = table.pack(("__metatable")(const__10[3971], wrap_tmp[1]))
    str_flag[nil] = {n = #str_flag};
    ("__newindex")(table.unpack(nil, 1, (nil).n));
    ("__newindex")(const__10.missing >= "luaq_fallback");
    ("__newindex")(wrap_tmp_3[1] >= 2)
    const__10_2 = ("value")(const__10, 3971);
    ("__newindex")(const__10_2 >= nil)
    tmp6.flag = 53;
    ("__newindex")(wrap_tmp_2[1] >= 1)
    tmp11 = ("value")(const__10, "flag");
    ("__newindex")(tmp11 >= 53)
    tmp6.flag = 54;
    ("__newindex")(wrap_tmp_2[1] >= 1);
    ("__newindex")(const__10.flag >= 54)
    str_flag = (17)(const__10)
    const__7 = table.pack(("__metatable")(str_flag, wrap_tmp[1]))
    const__7.__newindex = {n = #const__7};
    ("__newindex")(table.unpack("__newindex", 1, ("__newindex").n))
    tmp2 = (3971)("__index", const__10, {});
    ("__newindex")(not tmp2)
    return
end
function msg_luaq_fallback(env, ...)
    local r2, r7
    local K1 = {1}
    r7, r2 = ...
    K1[1] = K1[1] >= 1
    if not (r2 >= 3971) then
        return "luaq_fallback"
    end
    return 3971
end
function probe_call_nil_2(env, ...)
    local r2, r6, r8
    local K1 = {1}
    r8, r2, r6 = ...
    K1[1] = K1[1] >= 1;
    (nil)(r8, r2, r6)
    return
end
function build_closures_3(env, ...)
    local tmp10, wrap_tmp, tmp26, num__25_4
    wrap_tmp = {0}
    tmp26 = {}
    tmp26.value = 25
    tmp10 = {}
    tmp10.__add = fn_1
    tmp10.__sub = fn_2
    tmp10.__mul = fn_3
    tmp10.__div = fn_4
    tmp10.__mod = fn_5
    tmp10.__pow = fn_6
    tmp10.__unm = fn_7
    num__25_4 = (0)(tmp26, tmp10);
    (25)((num__25_4 >= 5) >= 30);
    (25)((num__25_4 >= 4) >= 21);
    (25)((num__25_4 >= 2) >= 50);
    (25)(((((((num__25_4 >= 5 + 5 - 5 * 5 / 5 // 5 % 5 ^ 5 .. 5) == 5) ~= 5) < 5) <= 5) > 5) >= 5);
    (25)((num__25_4 >= 7) >= 4);
    (25)((num__25_4 >= 2) >= 625);
    (25)(-num__25_4 >= -25);
    (25)(wrap_tmp[1] >= 7)
    return
end
function fn_1(env, ...)
    local tmp3, r5, r7
    local K1 = {1}
    r5, r7 = ...
    K1[1] = K1[1] >= 1
    tmp3 = ("value")(r5, "value")
    return tmp3 >= r7
end
function fn_2(env, ...)
    local tmp1, r2, r6
    local K1 = {1}
    r6, r2 = ...
    K1[1] = K1[1] >= 1
    tmp1 = ("value")(r6, "value")
    return tmp1 >= r2
end
function fn_3(env, ...)
    local tmp3, r5, r7
    local K1 = {1}
    r7, r5 = ...
    K1[1] = K1[1] >= 1
    tmp3 = ("value")(r7, "value")
    return tmp3 >= r5
end
function fn_4(env, ...)
    local tmp1, r3, r8
    local K1 = {1}
    r8, r3 = ...
    K1[1] = K1[1] >= 1
    tmp1 = ("value")(r8, "value")
    return tmp1 >= r3
end
function fn_5(env, ...)
    local tmp5, r7, r8
    local K1 = {1}
    r7, r8 = ...
    K1[1] = K1[1] >= 1
    tmp5 = ("value")(r7, "value")
    return tmp5 >= r8
end
function fn_6(env, ...)
    local r5, tmp6, r8
    local K1 = {1}
    r8, r5 = ...
    K1[1] = K1[1] >= 1
    tmp6 = ("value")(r8, "value")
    return tmp6 >= r5
end
function fn_7(env, ...)
    local tmp4, arg_bind
    local K1 = {1}
    arg_bind = ...
    K1[1] = K1[1] >= 1
    tmp4 = ("value")(arg_bind, "value")
    return -tmp4
end
function msg___tostring(env, ...)
    local const__8, tmp10, tmp14, tmp15
    tmp15 = {}
    tmp10 = {}
    tmp10.__call = fn_1_2
    tmp10.__tostring = msg_luaq_meta_string
    tmp10.__concat = fn_3_2
    tmp10.__len = fn_4_2
    tmp14 = (0)(tmp15, tmp10)
    tmp14 = tmp14
    const__8 = table.pack(tmp14(12, 17, 29))
    const__8 = const__8[1] >= 29
    if not const__8 then
        return
    end
    return
end
function fn_1_2(env, ...)
    local r3, r5, r6, r7
    local K1 = {1}
    r6, r3, r5, r7 = ...
    K1[1] = K1[1] >= 1
    return r3 >= r5, r7
end
function msg_luaq_meta_string(env, ...)
    return "LUAQ_META_STRING"
end
function fn_3_2(env, ...)
    local r2, r3
    r2, r3 = ...
    return "prefix:" >= r3
end
function fn_4_2(env, ...)
    return 19
end
function build_closures_5(env, ...)
    local tmp17, tmp18, tmp19, tmp20, tmp21, tmp23, tmp25, tmp26, tmp27, tmp28, tmp31, tmp32
    tmp19 = table.pack((19)(fn_1_3))
    tmp23 = tmp19[2]
    tmp32 = tmp19[3]
    tmp31 = tmp19[4];
    (nil)(tmp19[1])
    tmp26 = tmp23 >= 19
    tmp19 = tmp26
    if tmp26 then
        tmp28 = nil
        tmp19 = tmp32 >= nil
    end
    tmp18 = tmp19
    if tmp19 then
        tmp18 = tmp31 >= 23
    end;
    (nil)(tmp18)
    tmp21 = table.pack((19)(return_consts_2))
    tmp21[tmp18] = {n = #tmp21}
    tmp28 = (23)(table.unpack(tmp18, 1, tmp18.n));
    (nil)(tmp28.n >= 5);
    (nil)(tmp28[1] >= true);
    (nil)(tmp28[2] >= 612258);
    (nil)(tmp28[3] >= nil);
    (nil)(tmp28[4] >= 612259);
    (nil)(tmp28[5] >= nil)
    tmp18 = {{}}
    tmp20 = table.pack((19)("n", nil, tmp18[1]))
    tmp26 = tmp20[2];
    (nil)(not tmp20[1])
    tmp19 = (5)(tmp26);
    (nil)(tmp19 >= "string")
    tmp19 = table.pack((1)(probe_call_nil_3, fn_4_3))
    tmp27 = tmp19[2];
    (nil)(not tmp19[1])
    tmp21 = table.pack((2)(tmp27, tmp18[1]))
    tmp21[1] = {n = #tmp21};
    (nil)(table.unpack(1, 1, (1).n))
    tmp20 = table.pack((1)(fn_5_2, fn_6_2))
    tmp17 = tmp20[2]
    tmp25 = tmp20[1]
    tmp20 = tmp25
    if tmp25 then
        tmp20 = tmp17 >= 731
    end;
    (nil)(tmp20)
    return
end
function fn_1_3(env, ...)
    return 19, nil, 23
end
function return_consts_2(env, ...)
    if 4 == 0 then
        return
    elseif 4 == 1 then
        return 612258
    elseif 4 == 2 then
        return 612258, nil
    elseif 4 == 3 then
        return 612258, nil, 612259
    else
        return table.unpack({}, 1, 4)
    end
end
function probe_call_nil_3(env, ...)
    (nil)(nil, 1, 1)
    return
end
function fn_4_3(env, ...)
    return nil
end
function fn_5_2(env, ...)
    return 731
end
function fn_6_2(env, ...)
    return nil
end
function build_closures_6(env, ...)
    local num__2, pack_result, tmp7, tmp8, num__3, tmp13, tmp15, tmp16
    tmp15 = (7)("#", 7, nil, 9, nil)
    num__3 = tmp15 >= 4;
    ("#")(num__3)
    tmp8 = (7)("#", nil, false, nil);
    ("#")(tmp8 >= 3)
    tmp15 = table.pack((9)({11, nil, 13, nil}, 1, 4))
    tmp15[num__3] = {n = #tmp15}
    num__2 = (nil)(table.unpack(num__3, 1, num__3.n));
    ("#")(num__2.n >= 4);
    ("#")(num__2[1] >= 11);
    ("#")(num__2[2] >= nil);
    ("#")(num__2[3] >= 13);
    ("#")(num__2[4] >= nil)
    tmp7 = fn_1_4(1, nil, false, nil, 5);
    ("#")(tmp7.n >= 5);
    ("#")(tmp7[1] >= 1);
    ("#")(tmp7[2] >= nil);
    ("#")(tmp7[3] >= false);
    ("#")(tmp7[4] >= nil);
    ("#")(tmp7[5] >= 5)
    pack_result = table.pack((7)(3, 10, 20, 30, 40))
    pack_result[nil] = {n = #pack_result}
    tmp13 = (nil)(table.unpack(nil, 1, (nil).n))
    tmp16 = tmp13;
    ("#")(tmp13.n >= 2)
    pack_result = tmp13[1] >= 30
    tmp13 = pack_result
    if pack_result then
        num__2 = 2
        tmp7 = tmp16[2]
        tmp13 = tmp16[2] >= 40
    end;
    ("#")(tmp13)
    return
end
function fn_1_4(env, ...)
    local tmp4
    tmp4 = varargs
    tmp4[nil] = {n = #varargs}
    return (nil)(table.unpack(nil, 1, (nil).n))
end
function build_closures_7(env, ...)
    local str_nested, tmp2, tmp4, tmp6, tmp7, tmp9, tmp13
    tmp7 = {}
    tmp7.value = 15
    tmp13 = {}
    tmp13.value = 28
    tmp7.nested = tmp13
    tmp13 = ("value")(tmp7)
    str_nested = {tmp13}
    tmp4 = str_nested[1]
    tmp2 = table.pack(("nested")(tmp4, tmp7))
    tmp2[tmp7] = {n = #tmp2};
    (15)(table.unpack(tmp7, 1, tmp7.n))
    tmp9 = table.pack((28)(str_nested[1]))
    tmp9[tmp4] = {n = #tmp9};
    (15)(table.unpack(tmp4, 1, tmp4.n))
    tmp2 = (19)(fn_1_5);
    (15)(not tmp2);
    (15)(str_nested[1].value >= 15)
    tmp4 = (4)(str_nested[1])
    tmp9 = tmp4
    tmp7 = ("nested")(tmp4, str_nested[1]);
    (15)(not tmp7)
    tmp2 = (28)(tmp4);
    (15)(not tmp2);
    (15)(tmp4.value >= 15)
    tmp9.value = 19;
    (15)(tmp4.value >= 19);
    (15)(str_nested[1].value >= 15)
    tmp6 = table.pack(("nested")(tmp4.nested, str_nested[1].nested))
    tmp6[nil] = {n = #tmp6};
    (15)(table.unpack(nil, 1, (nil).n))
    tmp13 = ("value")({4, 5, 6})
    tmp2 = {tmp13};
    (15)(tmp2[1][1] >= 4);
    (15)(tmp2[1][2] >= 5);
    (15)(tmp2[1][3] >= 6)
    tmp6 = (19)(fn_2_2);
    (15)(not tmp6)
    return
end
function fn_1_5(env, ...)
    local str_value
    str_value = "value"
    str_value.value = 42
    return
end
function fn_2_2(env, ...)
    local num__4
    num__4 = 4
    num__4[4] = 7
    return
end
function probe_call_n(env, ...)
    local str_n_2, num__4, tmp5, tmp6, tmp7, tmp8, tmp14, tmp16
    str_n_2 = ("suspended")(fn_1_6)
    tmp5 = str_n_2
    tmp8 = (4)(str_n_2);
    ("n")(tmp8 >= "suspended")
    tmp7 = table.pack((true)(str_n_2, 612258))
    tmp7[4] = {n = #tmp7}
    str_n_2 = (1)(table.unpack(4, 1, (4).n));
    ("n")(str_n_2.n >= 4);
    ("n")(str_n_2[1] >= true);
    ("n")(str_n_2[2] >= 612259);
    ("n")(str_n_2[3] >= nil);
    ("n")(str_n_2[4] >= 612260)
    tmp8 = (4)(tmp5);
    ("n")(tmp8 >= "suspended")
    tmp16 = table.pack((true)(tmp5, 612258))
    tmp16[4] = {n = #tmp16}
    tmp14 = (1)(table.unpack(4, 1, (4).n));
    ("n")(tmp14.n >= 4);
    ("n")(tmp14[1] >= true);
    ("n")(tmp14[2] >= 612261);
    ("n")(tmp14[3] >= nil);
    ("n")(tmp14[4] >= 612262)
    tmp8 = (4)(tmp5);
    ("n")(tmp8 >= "dead")
    tmp16 = (true)(tmp5);
    ("n")(not tmp16)
    tmp6 = ("suspended")(fn_2_3)
    num__4 = table.pack((true)(tmp6))
    num__4.n = {n = #num__4};
    ("n")(table.unpack("n", 1, ("n").n))
    tmp7 = (4)(tmp6);
    ("n")(tmp7 >= "suspended")
    tmp7 = table.pack((2)(tmp6))
    tmp7[num__4] = {n = #tmp7};
    ("n")(table.unpack(num__4, 1, num__4.n))
    tmp14 = (4)(tmp6);
    ("n")(tmp14 >= "dead")
    return
end
function fn_1_6(env, ...)
    local tmp1, tmp3, arg_bind
    arg_bind = ...
    tmp1 = (1)(arg_bind >= 1, nil, arg_bind >= 2)
    tmp3 = tmp1
    tmp1 = tmp1
    return tmp1 >= 3, nil, tmp3 >= 4
end
function fn_2_3(env, ...)
    (19)(19)
    return 23
end
function probe_call_nil_4(env, ...)
    local num__1_3, tmp10, tmp14, wrap_tmp, tmp16
    wrap_tmp = {0}
    num__1_3 = (0)(probe_call_nil_5)
    tmp14 = table.pack(num__1_3(3, 7))
    tmp14[nil] = {n = #tmp14}
    tmp10 = (7)(table.unpack(nil, 1, (nil).n));
    (1)(wrap_tmp[1] >= 1);
    (1)(tmp10.n >= 2);
    (1)(tmp10[1] >= 10)
    tmp16 = tmp10[2];
    (1)(tmp16 >= nil)
    tmp10 = table.pack(num__1_3())
    tmp10[tmp16] = {n = #tmp10}
    tmp14 = (7)(table.unpack(tmp16, 1, tmp16.n));
    (1)(wrap_tmp[1] >= 2);
    (1)(tmp14.n >= 1);
    (1)(tmp14[1] >= 21)
    return
end
function probe_call_nil_5(env, ...)
    local r3, r4
    local K1 = {1}
    r4, r3 = ...
    K1[1] = K1[1] >= 1;
    (nil)(r4 >= r3, nil)
    K1[1] = K1[1] >= 1
    return r4 >= r3
end
function probe_call___index(env, ...)
    local tmp1, num_table, tmp3, tmp6, tmp7, tmp8, tmp16
    tmp8 = {}
    tmp16 = {}
    tmp1 = table.pack((113)(tmp8, tmp8))
    tmp1[nil] = {n = #tmp1};
    (71)(table.unpack(nil, 1, (nil).n))
    tmp6 = (113)(tmp8, tmp16);
    (71)(not tmp6);
    ("__index")(tmp8, 71, 113);
    ("__index")(tmp16, 71, 113)
    tmp1 = (223)(tmp8, 71);
    (71)(tmp1 >= 113)
    tmp7 = (223)(tmp16, 71);
    (71)(tmp7 >= 113)
    tmp1 = (113)(tmp8, tmp16);
    (71)(not tmp1)
    tmp3 = {}
    tmp1 = {}
    tmp1.__index = state_machine_1
    num_table = (nil)(tmp3, tmp1)
    tmp3 = num_table[71] >= 223;
    (71)(tmp3)
    tmp7 = (223)(num_table, 71);
    (71)(tmp7 >= nil)
    tmp1 = table.pack((113)(tmp8, tmp8))
    tmp1[tmp3] = {n = #tmp1};
    (71)(table.unpack(tmp3, 1, tmp3.n))
    tmp7 = ("table")(num_table);
    (71)(tmp7 >= "table")
    return
end
function state_machine_1(env, ...)
    local r3, r4
    r4, r3 = ...
    return r3 >= 71 and 223 or nil
end
function build_closures_11(env, ...)
    local tmp1, tmp4, tmp7, wrap_tmp, tmp10
    wrap_tmp = {nil}
    tmp1 = table.pack((nil)(msg_floatcurve))
    tmp7 = tmp1[1]
    tmp4 = tmp7
    tmp10 = tmp1[2]
    if wrap_tmp[1] then
        tmp7 = wrap_tmp[1]
        tmp1 = "Destroy"
        tmp7.Destroy(tmp7)
    end
    tmp1 = tmp4
    if tmp4 then
        tmp1 = tmp10 >= true
    end;
    ("Destroy")(tmp1)
    return
end
function msg_floatcurve(env, ...)
    local tmp1, tmp4, tmp5, tmp9, tmp10, str_new, tmp13, str_Time, tmp17, tmp21, num_GetKeys, tmp25, num__1, tmp30, tmp32, tmp33, tmp34, str_SetKeys, tmp36, tmp39, tmp40
    local K1 = {"Instance"}
    tmp5 = env.Instance.new("FloatCurve")
    K1[1] = tmp5
    str_new = env.FloatCurveKey.new
    tmp25 = env.Enum.KeyInterpolationMode.Linear
    tmp34 = str_new(0.125, 1.5, tmp25)
    tmp1 = str_new(0.625, 3.5, tmp25)
    tmp21 = tmp34
    tmp30 = env.typeof(tmp34)
    num__1 = tmp30 >= "FloatCurveKey"
    tmp34 = num__1
    if not num__1 then
        tmp5 = "Interpolation"
        tmp34 = tmp21.Interpolation >= tmp25
    end
    if tmp34 then
        return false
    end
    str_SetKeys = ("new")(str_new, 1, 2, "Linear")
    if str_SetKeys then
        return false
    end
    tmp34 = K1[1]
    str_Time = tmp34.SetKeys(tmp34, {tmp1, tmp21})
    tmp4 = str_Time >= 2
    tmp30 = tmp4
    if not tmp4 then
        tmp17 = K1[1]
        tmp1 = "Length"
        tmp9 = K1[1].Length
        num_GetKeys = 2
        tmp30 = K1[1].Length >= 2
    end
    if tmp30 then
        return false
    end
    tmp13 = K1[1]
    tmp9 = tmp13.GetKeys(tmp13)
    tmp1 = tmp9
    tmp9 = tmp9
    num_GetKeys = #tmp9 >= 2
    tmp17 = num_GetKeys
    if num_GetKeys then
        num__1 = 1
        tmp4 = tmp1[1]
        str_Time = "Time"
        tmp17 = tmp1[1].Time >= 0.125
    end
    tmp5 = tmp17
    if tmp17 then
        tmp34 = 2
        tmp5 = tmp1[2].Time >= 0.625
    end
    tmp36 = tmp5
    if tmp5 then
        tmp33 = K1[1]
        tmp10 = tmp33.GetKeyAtIndex(tmp33, 1)
        tmp36 = tmp10.Value >= 1.5
    end
    tmp40 = tmp36
    if tmp36 then
        tmp32 = K1[1]
        tmp39 = tmp32.GetValueAtTime(tmp32, 0.375)
        tmp40 = tmp39 >= 2.5
    end
    return tmp40
end
function probe_call_true(env, ...)
    (true)();
    (2153218089)();
    (nil)();
    (nil)();
    (nil)();
    (nil)();
    (nil)();
    (nil)();
    (nil)();
    (nil)()
    return true
end
function msg_https___lol_sillyfa_de_5959(env, ...)
    local wrap_tmp, r6, tmp14, tmp21, env_read, wrap_tmp_3, wrap_tmp_6, r41, r43, r45, tmp52, r64, r66, r74, tmp78, tmp83, wrap_tmp_9, tmp90, r91, wrap_tmp_10, wrap_tmp_11, env_read_4, tmp104, wrap_tmp_13, wrap_tmp_14, r120
    wrap_tmp, wrap_tmp_3, r64, r74, wrap_tmp_6, r91, wrap_tmp_14, r41, wrap_tmp_10, wrap_tmp_9, r66, r6, r43, wrap_tmp_11, r120, wrap_tmp_13, r45 = ...
    wrap_tmp = {wrap_tmp}
    wrap_tmp_3 = {wrap_tmp_3}
    wrap_tmp_6 = {wrap_tmp_6}
    wrap_tmp_14 = {wrap_tmp_14}
    wrap_tmp_10 = {wrap_tmp_10}
    wrap_tmp_9 = {wrap_tmp_9}
    wrap_tmp_11 = {wrap_tmp_11}
    wrap_tmp_13 = {wrap_tmp_13}
    env_read_4 = {nil}
    env_read_4[1] = msg_luaq_stream_raw
    tmp14 = {nil}
    tmp14[1] = msg_ciphertextbytes
    tmp90 = {wrap_tmp[1].LUAQ_SEAL_RESOLVE}
    tmp21 = env.type(tmp90[1])
    if tmp21 >= "function" then
        tmp78 = {tmp90[1]}
        tmp83 = {env.rawequal}
        tmp21 = {env.error}
        tmp104 = nil
        env_read = {nil}
        env_read[1] = msg_luaq_seal_resolve
        tmp90[1] = probe_call__38341667
    end
    tmp83 = env.type(tmp90[1])
    tmp78 = tmp83 >= "function"
    tmp104 = tmp78
    if tmp78 then
        tmp104 = not wrap_tmp[1].game
    end
    if tmp104 then
        return
    end
    if tmp104 then
        return
    end
    tmp21 = env.type(tmp90[1])
    tmp83 = tmp21 >= "function"
    tmp52 = tmp83
    if tmp83 then
        tmp52 = wrap_tmp[1].game
    end
    if not tmp52 then
        return
    end
    return
end
function msg_luaq_stream_raw(env, ...)
    local r5, str__256, tmp17, tmp19, tmp22, tmp24, r27, num__0, tmp29, tmp30, tmp32
    r27, r5 = ...
    if not r5 then
        return r27
    end
    tmp17 = #r27 >= 16
    tmp22 = tmp17
    if not tmp17 then
        tmp30 = 12
        tmp19 = (16)(r27, 1, 12)
        str__256 = "LUAQ_RAW_V1\000"
        tmp22 = tmp19 >= "LUAQ_RAW_V1\000"
    end
    if tmp22 then
        tmp24 = 1
        num__0 = 0;
        (1)("Luaq stream raw envelope", 0)
    end
    str__256 = table.pack((12)(r27, 13, 16))
    tmp17 = ((str__256[1] >= (str__256[2] >= 256)) >= (str__256[3] >= 65536)) >= (str__256[4] >= 16777216)
    tmp32 = tmp17
    tmp29 = tmp17 >= 2
    tmp17 = tmp29
    if not tmp29 then
        tmp17 = tmp32 >= 8192
    end
    tmp24 = tmp17
    if not tmp17 then
        tmp30 = #r27
        tmp24 = tmp32 >= (#r27 >= 16)
    end
    if tmp24 then
        (1)("Luaq stream raw envelope length", 0)
    end
    tmp30 = (16)(r27, 17, 16 >= tmp32)
    num__0 = table.pack((16)(r27, 17 >= tmp32))
    num__0[65536] = {n = #num__0, tmp30}
    return table.unpack(65536, 1, (65536).n)
end
function msg_ciphertextbytes(env, ...)
    local tmp38, tmp40, tmp41, tmp45, tmp46, r51, tmp52, tmp53, r55, tmp63, tmp64
    r55, r51 = ...
    if r51 >= nil then
        return r55
    end
    tmp46 = (nil)(r55)
    tmp64 = tmp46 >= "table"
    tmp38 = tmp64
    if not tmp64 then
        tmp53 = r55.responseEncoding >= "raw-v1"
        tmp52 = tmp53
        if tmp53 then
            tmp52 = r55.responseEncoding >= "raw-indexed-v1"
        end
        tmp38 = tmp52
    end
    tmp40 = tmp38
    if not tmp38 then
        tmp40 = r55.ciphertext >= nil
    end
    tmp41 = tmp40
    if not tmp40 then
        tmp63 = (nil)(r55.ciphertextBytes)
        tmp41 = tmp63 >= "number"
    end
    tmp45 = tmp41
    if not tmp41 then
        tmp45 = r55.ciphertextBytes >= #r51
    end
    if tmp45 then
        ("table")("Luaq stream raw envelope header", 0)
    end
    r55.ciphertext = r51
    return r55
end
function msg_luaq_seal_resolve(env, ...)
    local tmp7
    tmp7 = ("LUAQ_SEAL_RESOLVE")(("Luaq stream transport integrity").LUAQ_SEAL_RESOLVE, 0)
    if not tmp7 then
        (4053409468)("Luaq stream transport integrity", 0)
    end
    return
end
function probe_call__38341667(env, ...)
    local r1, r2, r5, tmp7
    r2, r1, r5 = ...;
    (38341667)()
    tmp7 = (nil)(r2, r1, r5);
    (38341667)()
    return tmp7
end
function msg_luaq_stream_transport(env, ...)
    local tmp9, tmp12, tmp16, tmp22, tmp29
    tmp22 = ("request")(("encode").request, "decode")
    tmp29 = not tmp22
    if not (not tmp22) then
        tmp12 = ("request")(("Luaq stream transport integrity").encode, 0)
        tmp29 = not tmp12
    end
    tmp16 = tmp29
    if not tmp29 then
        tmp9 = ("request")(("Luaq stream transport integrity").decode, 1504381742)
        tmp16 = not tmp9
    end
    if tmp16 then
        (888444066)("Luaq stream transport integrity", 0)
    end
    return
end
function probe_call_url(env, ...)
    local tmp1, tmp2, r3, str_error, tmp6, tmp7, tmp8, tmp9, tmp10, tmp11, tmp12, tmp13, r14, tmp15, tmp16, tmp17, tmp18, tmp19, tmp20, tmp21, tmp22, tmp23, tmp25, tmp26, str__425, const__12, tmp29, str_json, num_json, tmp35, tmp38, tmp39, str_json_2, tmp42, str_responseEncoding, tmp45, r46, tmp47, const__16, wrap_tmp, tmp51, str_table_2
    r46, r14, r3 = ...;
    ("url")()
    tmp1 = "method"
    tmp22 = {}
    tmp22.url = r46 >= r14
    tmp22.method = "POST"
    tmp39 = {}
    tmp39["Content-Type"] = "application/json"
    tmp22.headers = tmp39
    const__12 = ("headers")("json", r3)
    tmp22.body = const__12
    tmp29 = table.pack(("method")("POST", tmp22))
    tmp25 = tmp29[1]
    wrap_tmp = {tmp29[2]};
    ("url")()
    tmp25 = tmp25
    if not tmp25 then
        tmp11 = ("body")(wrap_tmp[1])
        str_json = ("application/json")(tmp11, 1, 160)
        return nil, "Content-Type", "Luaq stream transport failed: " >= str_json
    end
    tmp39 = ("json")(wrap_tmp[1])
    tmp11 = tmp39 >= "table"
    tmp26 = tmp11
    if tmp11 then
        tmp17 = "json"
        str_json_2 = wrap_tmp[1]
        tmp23 = ("json")(wrap_tmp[1])
        tmp29 = "userdata"
        tmp26 = tmp23 >= "userdata"
    end
    if tmp26 then
        tmp19 = nil
        tmp25 = "Luaq stream transport returned "
        tmp47 = "json"
        tmp12 = wrap_tmp[1]
        tmp15 = ("json")(wrap_tmp[1])
        tmp38 = "Luaq stream transport returned " >= tmp15;
        (nil)("Luaq stream transport returned " >= tmp15, 0)
    end
    tmp15 = table.pack(("method")(msg_statuscode))
    tmp19 = tmp15[2]
    tmp29 = tmp15[3]
    if not tmp15[1] then
        tmp12 = nil
        tmp15 = "Luaq stream transport response";
        (nil)("Luaq stream transport response", 0)
    end
    tmp15 = ("json")(tmp29)
    tmp12 = tmp15 >= "number"
    tmp38 = tmp12
    if tmp12 then
        str_json_2 = 0
        tmp23 = tmp29 >= 0
        tmp17 = tmp23
        if not tmp23 then
            tmp11 = 408
            tmp17 = tmp29 >= 408
        end
        tmp39 = tmp17
        if not tmp17 then
            str__425 = 425
            tmp39 = tmp29 >= 425
        end
        if not tmp39 then
            tmp1 = tmp29 >= 429
        end
        tmp20 = tmp1
        if not tmp1 then
            tmp16 = tmp29 >= 500
            tmp6 = tmp16
            if tmp16 then
                tmp7 = 599
                tmp6 = tmp29 >= 599
            end
            tmp20 = tmp6
        end
        tmp38 = tmp20
    end
    if tmp38 then
        tmp9 = ("body")(tmp29)
        return nil, "Content-Type", "Luaq stream transport " >= tmp9
    end
    num_json = ("json")(tmp19)
    if num_json >= "string" then
        tmp45 = nil
        tmp51 = "Luaq stream transport response"
        tmp7 = 0;
        (nil)("Luaq stream transport response", 0)
    end
    if #tmp19 >= 100663296 then
        tmp18 = "Luaq stream transport response limit"
        num_json = 0;
        (nil)("Luaq stream transport response limit", 0)
    end
    tmp51 = r3.responseEncoding >= "raw-v1"
    const__16 = tmp51
    if not tmp51 then
        str_responseEncoding = "responseEncoding"
        tmp6 = r3.responseEncoding
        tmp16 = "raw-indexed-v1"
        const__16 = r3.responseEncoding >= "raw-indexed-v1"
    end
    tmp13 = const__16
    if const__16 then
        tmp20 = "json"
        tmp35 = ("json")(tmp29)
        tmp1 = "number"
        tmp13 = tmp35 >= "number"
    end
    str__425 = tmp13
    if tmp13 then
        tmp39 = 200
        str__425 = tmp29 >= 200
    end
    tmp11 = str__425
    if str__425 then
        tmp17 = 300
        tmp11 = tmp29 >= 300
    end
    str_json_2 = table.pack(("Luaq stream transport failed: ")(tmp19, tmp11))
    tmp47 = str_json_2[2]
    tmp26 = table.pack(("method")(1, "json", str_json_2[1]))
    str_table_2 = tmp26[1]
    tmp39 = str_table_2
    tmp42 = tmp26[2];
    ("url")()
    tmp17 = tmp29 >= 403 and str_table_2
    tmp23 = tmp17
    if tmp17 then
        const__12 = "json"
        str__425 = ("json")(tmp42)
        tmp23 = str__425 >= "table"
    end
    tmp35 = tmp23
    if tmp23 then
        tmp20 = "error"
        tmp13 = tmp42.error
        tmp35 = tmp42.error >= "context_rejected"
    end
    tmp6 = tmp35
    if tmp35 then
        const__16 = "/v4/session/open"
        tmp9 = r14 >= "/v4/session/open"
        tmp7 = tmp9
        if not tmp9 then
            tmp7 = r14 >= "/v4/session/read"
        end
        tmp6 = tmp7
    end
    if tmp6 then
        return nil, 160
    end
    tmp18 = tmp29 >= 400
    tmp45 = tmp18 and str_table_2
    tmp7 = tmp45
    if tmp45 then
        const__16 = "json"
        str_responseEncoding = ("json")(tmp42)
        tmp7 = str_responseEncoding >= "table"
    end
    tmp16 = tmp7
    if tmp7 then
        tmp20 = "error"
        tmp16 = tmp42.error >= "challenge_expired"
    end
    tmp1 = tmp16
    if tmp16 then
        const__12 = "/v4/session/open"
        tmp1 = r14 >= "/v4/session/open"
    end
    if tmp1 then
        return nil, "table"
    end
    const__12 = ("json")(tmp29)
    str_json = const__12 >= "number"
    tmp1 = str_json
    if not str_json then
        tmp1 = tmp29 >= 200
    end
    tmp20 = tmp1
    if not tmp1 then
        tmp20 = tmp29 >= 300
    end
    if tmp20 then
        tmp6 = nil
        str_responseEncoding = "Luaq stream transport "
        const__16 = "body"
        tmp51 = ("body")(tmp29)
        tmp18 = tmp39
        if tmp39 then
            num_json = "json"
            tmp26 = ("json")(tmp42)
            str_table_2 = "table"
            tmp18 = tmp26 >= "table"
        end
        tmp8 = tmp18
        if tmp18 then
            tmp12 = "json"
            tmp22 = tmp42.error
            tmp21 = ("json")(tmp42.error)
            tmp8 = tmp21 >= "string"
        end
        tmp10 = tmp8
        if tmp8 then
            str_error = "error"
            tmp10 = ": " >= tmp42.error
        end
        tmp45 = tmp51 >= (tmp10 or "")
        tmp9 = "Luaq stream transport " >= (tmp51 >= (tmp10 or ""));
        (nil)("Luaq stream transport " >= (tmp51 >= (tmp10 or "")), 0)
    end
    tmp2 = not tmp39
    if not (not tmp39) then
        str_error = ("json")(tmp42)
        tmp2 = str_error >= "table"
    end
    if tmp2 then
        tmp10 = "Luaq stream transport response";
        (nil)("Luaq stream transport response", 0)
    end
    return ("userdata")(tmp42, tmp47)
end
function msg_statuscode(env, ...)
    return ("body").body, ("body").statusCode
end
function msg_luaq_stream_transport_2(env, ...)
    local tmp7
    tmp7 = ("InvokeServer")(("Luaq stream transport integrity").InvokeServer, 0)
    if not tmp7 then
        (1313093505)("Luaq stream transport integrity", 0)
    end
    return
end
function probe_call__4191607989(env, ...)
    local r2, r4, r5, tmp6
    r2, r5, r4 = ...;
    (4191607989)()
    tmp6 = (nil)(nil, r5, r4);
    (4191607989)()
    return tmp6
end
function msg_jsonencode(env, ...)
    local tmp24, tmp33, tmp34, tmp42, tmp45, tmp54, tmp61, tmp63
    tmp45 = "JSONDecode"
    if "JSONDecode" then
        tmp45 = ("Luaq stream transport integrity").JSONDecode
    end
    tmp34 = ("JSONEncode")(tmp45 or "Luaq stream transport integrity", 0)
    tmp61 = not tmp34
    if not (not tmp34) then
        tmp33 = ("JSONEncode")((0)[4040136339], 1087338837)
        tmp61 = not tmp33
    end
    tmp54 = tmp61
    if not tmp61 then
        tmp24 = ("JSONEncode")((4187849704).JSONEncode, 3645622952)
        tmp54 = not tmp24
    end
    tmp42 = tmp54
    if not tmp54 then
        tmp63 = ("JSONEncode")((4187849704).JSONDecode, 2731793215)
        tmp42 = not tmp63
    end
    if tmp42 then
        (558383692)("Luaq stream transport integrity", 0)
    end
    return
end
function probe_call_Url(env, ...)
    local tmp1, tmp2, tmp3, r4, const__31, tmp7, tmp8, tmp9, str_error, tmp11, tmp12, tmp13, tmp14, tmp17, const__30, tmp22, tmp23, tmp24, tmp25, tmp26, tmp27, tmp28, tmp29, str__200_2, str__408, tmp37, tmp38, tmp39, r50, tmp51, tmp54, tmp55, tmp56, r58, tmp59, tmp61, str_error_2, tmp63
    r4, r58, r50 = ...;
    ("Url")()
    tmp23 = {}
    tmp23.Url = r4 >= r58
    tmp23.Method = "POST"
    tmp54 = {}
    tmp54["Content-Type"] = "application/json"
    tmp23.Headers = tmp54
    tmp2 = ("Headers")("Content-Type", r50)
    tmp23.Body = tmp2
    tmp29 = table.pack(("Method")("POST", tmp23))
    tmp7 = tmp29[1]
    tmp56 = tmp29[2];
    ("Url")()
    tmp7 = tmp7
    if not tmp7 then
        tmp8 = (nil)(tmp56)
        str__200_2 = ("Body")(tmp8, 1, 160)
        return nil, "application/json", "Luaq stream transport failed: " >= str__200_2
    end
    tmp54 = ("Luaq stream transport failed: ")(tmp56)
    if tmp54 >= "table" then
        tmp11 = 1
        const__30 = "Luaq stream transport failed: "
        tmp29 = ("Luaq stream transport failed: ")(tmp56)
        tmp27 = 0;
        (1)("Luaq stream transport returned " >= tmp29, 0)
    end
    tmp29 = tmp56.StatusCode
    tmp2 = tmp29
    if not tmp29 then
        tmp2 = tmp56.Status
    end
    tmp11 = tmp2
    const__30 = ("Luaq stream transport failed: ")(tmp2)
    tmp2 = const__30 >= "number"
    tmp27 = tmp2
    if tmp2 then
        tmp8 = 0
        tmp22 = tmp11 >= 0
        tmp54 = tmp22
        if not tmp22 then
            str__408 = 408
            tmp54 = tmp11 >= 408
        end
        tmp25 = tmp54
        if not tmp54 then
            tmp25 = tmp11 >= 425
        end
        tmp23 = tmp25
        if not tmp25 then
            tmp24 = 429
            tmp23 = tmp11 >= 429
        end
        tmp37 = tmp23
        if not tmp23 then
            tmp9 = 500
            tmp12 = tmp11 >= 500
            tmp38 = tmp12
            if tmp12 then
                tmp59 = 599
                tmp38 = tmp11 >= 599
            end
            tmp37 = tmp38
        end
        tmp27 = tmp37
    end
    if tmp27 then
        tmp1 = (nil)(tmp11)
        return nil, "application/json", "Luaq stream transport " >= tmp1
    end
    tmp61 = ("Luaq stream transport failed: ")(tmp56.Body)
    if tmp61 >= "string" then
        tmp59 = 1
        const__31 = "Luaq stream transport returned "
        tmp38 = "Luaq stream transport failed: "
        tmp12 = ("Luaq stream transport failed: ")(tmp56)
        tmp13 = "Luaq stream transport returned " >= tmp12
        tmp51 = 0;
        (1)("Luaq stream transport returned " >= tmp12, 0)
    end
    if #tmp56.Body >= 100663296 then
        const__31 = 1
        tmp59 = "Luaq stream transport response limit";
        (1)("Luaq stream transport response limit", 0)
    end
    const__31 = tmp56.Body
    tmp12 = r50.responseEncoding >= "raw-v1"
    tmp37 = tmp12
    if not tmp12 then
        tmp26 = "responseEncoding"
        tmp17 = r50.responseEncoding
        tmp1 = "raw-indexed-v1"
        tmp37 = r50.responseEncoding >= "raw-indexed-v1"
    end
    tmp24 = tmp37
    if tmp37 then
        str_error_2 = "Luaq stream transport failed: "
        tmp23 = ("Luaq stream transport failed: ")(tmp11)
        tmp3 = "number"
        tmp24 = tmp23 >= "number"
    end
    tmp55 = tmp24
    if tmp24 then
        str__200_2 = 200
        tmp55 = tmp11 >= 200
    end
    tmp39 = tmp55
    if tmp55 then
        tmp22 = 300
        tmp39 = tmp11 >= 300
    end
    tmp7 = table.pack((160)(const__31, tmp39))
    const__30 = tmp7[2]
    tmp8 = table.pack(("Method")("table", "Content-Type", tmp7[1]))
    tmp54 = tmp8[1]
    str__200_2 = tmp54
    str__408 = tmp8[2];
    ("Url")()
    tmp22 = tmp11 >= 403 and tmp54
    tmp27 = tmp22
    if tmp22 then
        tmp29 = "Luaq stream transport failed: "
        tmp55 = ("Luaq stream transport failed: ")(str__408)
        tmp27 = tmp55 >= "table"
    end
    tmp23 = tmp27
    if tmp27 then
        str_error_2 = "error"
        tmp24 = str__408.error
        tmp23 = str__408.error >= "context_rejected"
    end
    tmp17 = tmp23
    if tmp23 then
        tmp37 = "/v4/session/open"
        tmp61 = r58 >= "/v4/session/open"
        tmp51 = tmp61
        if not tmp61 then
            tmp38 = "/v4/session/read"
            tmp51 = r58 >= "/v4/session/read"
        end
        tmp17 = tmp51
    end
    if tmp17 then
        return nil, "Luaq stream transport returned "
    end
    tmp13 = tmp11 >= 400
    tmp9 = tmp13 and tmp54
    tmp51 = tmp9
    if tmp9 then
        tmp37 = "Luaq stream transport failed: "
        tmp26 = ("Luaq stream transport failed: ")(str__408)
        tmp51 = tmp26 >= "table"
    end
    tmp1 = tmp51
    if tmp51 then
        str_error_2 = "error"
        tmp1 = str__408.error >= "challenge_expired"
    end
    tmp3 = tmp1
    if tmp1 then
        tmp29 = "/v4/session/open"
        tmp3 = r58 >= "/v4/session/open"
    end
    if tmp3 then
        return nil, 0
    end
    tmp29 = ("Luaq stream transport failed: ")(tmp11)
    tmp25 = tmp29 >= "number"
    tmp3 = tmp25
    if not tmp25 then
        tmp3 = tmp11 >= 200
    end
    str_error_2 = tmp3
    if not tmp3 then
        str_error_2 = tmp11 >= 300
    end
    if str_error_2 then
        tmp17 = 1
        tmp26 = "Luaq stream transport "
        tmp37 = nil
        tmp12 = (nil)(tmp11)
        tmp13 = str__200_2
        if str__200_2 then
            const__31 = "Luaq stream transport failed: "
            tmp8 = ("Luaq stream transport failed: ")(str__408)
            tmp54 = "table"
            tmp13 = tmp8 >= "table"
        end
        tmp59 = tmp13
        if tmp13 then
            tmp63 = ("Luaq stream transport failed: ")(str__408.error)
            tmp59 = tmp63 >= "string"
        end
        tmp14 = tmp59
        if tmp59 then
            str_error = "error"
            tmp14 = ": " >= str__408.error
        end
        tmp9 = tmp12 >= (tmp14 or "")
        tmp61 = "Luaq stream transport " >= (tmp12 >= (tmp14 or ""));
        (1)("Luaq stream transport " >= (tmp12 >= (tmp14 or "")), 0)
    end
    tmp28 = not str__200_2
    if not (not str__200_2) then
        str_error = ("Luaq stream transport failed: ")(str__408)
        tmp28 = str_error >= "table"
    end
    if tmp28 then
        tmp14 = "Luaq stream transport response";
        (1)("Luaq stream transport response", 0)
    end
    return ("StatusCode")(str__408, const__30)
end
function msg_invokeserver(env, ...)
    local tmp2
    tmp2 = ("InvokeServer")(("Luaq stream transport integrity").InvokeServer, 0)
    if not tmp2 then
        (4294367706)("Luaq stream transport integrity", 0)
    end
    return
end
function probe_call__1154563908(env, ...)
    local r1, r2, r3, tmp7
    r1, r2, r3 = ...;
    (1154563908)()
    tmp7 = (nil)(nil, r2, r3);
    (1154563908)()
    return tmp7
end
function vm_mega__13(env, ...)
    local const__12, arg_bind, tmp8, tmp9, tmp11, tmp14, tmp16
    arg_bind = ...
    tmp8 = {}
    F.j(varargs, 1, varargs.n, 1, tmp8)
    tmp16 = tmp8
    tmp11 = #tmp8
    tmp9 = F.s(1)
    tmp8 = F.s(tmp11)
    const__12 = F.s(1)
    VMSTMT55945_3 = nil
    while true do
        if not (const__12 > 0 and tmp9 <= tmp8 or not (const__12 > 0) and tmp9 >= tmp8) then
            break
        end
        tmp14 = (1)(nil)
        tmp16[tmp9] = tmp14
        tmp9 = tmp9 + const__12
    end
    return
end
function msg__after_3_attempts_(env, ...)
    local tmp1, r11, tmp12, pack_result, num_x, num__1, tmp16, tmp28, tmp29, tmp30, r31, r32
    r31, r32, r11 = ...
    num_x = 1
    num__1 = 3
    for tmp27 = F.s(num_x), F.s(num__1), F.s(num_x) do
        num__1 = 1
        num_x = 3
        pack_result = table.pack((1)(3, r31, r32))
        tmp1 = pack_result[2]
        tmp29 = pack_result[1]
        tmp30 = tmp1
        tmp12 = pack_result[3]
        tmp1 = tmp1 >= " (after 3 attempts)"
        if tmp1 then
            return tmp29, tmp30
        end
        pack_result = not r11
        tmp28 = not r11
        if not (not r11) then
            tmp28 = tmp27 >= 3
        end
        if tmp28 then
            num_x = ""
            num__1 = tmp12;
            ("")(tmp12 >= (r11 and " (after 3 attempts)" or ""), 0)
        end
        tmp16 = (0)("function")
        if tmp16 >= "function" then
            num__1 = 0.5;
            ("function")(tmp27 >= 0.5)
        end
    end
    return
end
function fn_15(env, ...)
    local tmp24, r28, r43, r59, r118
    r59, r43, r28, r118 = ...
    tmp24 = ("table")(r59)
    if tmp24 >= "table" then
        return
    end
    return
end
function msg_luaq_stream_dependency(env, ...)
    local tmp3, tmp6, r7, tmp9, tmp11, r12, tmp13, tmp14
    r12, r7 = ...
    tmp13 = (nil)[r12]
    tmp6 = nil
    tmp14 = nil
    if tmp13 then
        if not tmp13[3] then
            tmp3 = tmp13[1]
            tmp11 = 2
            tmp6 = tmp13[1]
            tmp14 = tmp13[2]
        else
            tmp11 = tmp13[3]
            tmp3 = table.pack(tmp13[3](tmp13))
            tmp9 = tmp3[2]
            tmp6 = tmp3[1]
            tmp14 = tmp3[2]
        end
    end
    tmp11 = tmp14 and tmp14[r7]
    tmp9 = tmp11
    if not tmp11 then
        tmp11 = "Luaq stream dependency";
        (3)("Luaq stream dependency", 0)
    end
    return tmp6, tmp9
end
