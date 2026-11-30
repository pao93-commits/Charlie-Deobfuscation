do
    if r20 == 19998 then
        upv1()
        return
    end
    upv3(r20 + 1)
    if r20 == 19997 then
        if not upv4(upv1, upv5) then
            return
        end
        upv6()
        if not upv7(upv1) then
            return
        end
    end
    return
end
do
    upv1 += 1
    if upv1 == 2499 then
        upv2()
        return
    end
    if upv1 == 2498 then
        upv4()
    end
    upv5()
    return
end
do
    r6 = { 0, r24 + 0, 1, r6, nil }
    while true do
        local r3 = r6[3]
        local r4 = r6[2]
        local r2_1 = r6[1] + r3
        local r3_1 = r3 <= 0
        local r5 = not r3_1
        local r7 = r2_1 >= r4
        local r4_1 = r2_1 <= r4
        r3_1 = r3_1 and r7
        r3_1 = r3_1 or r5 and r4_1
        r6[1] = r2_1
        if r3_1 then
            local r2 = r23 % 256
            r23 = (r23 - r2) / 256
            upv1 += 1
            upv2[upv1] = r2
        else
            r6 = r6[4]
            return
        end
    end
end
do
	coroutine.yield(upv1)
	coroutine.yield(upv2)
end
do
    local r3 = not upv2[not r25]
    if r3 then
        r2 = r25 == nil
    else
        r2 = r3
    end
    if not (r2) then
        upv1[r25] = true
        local r4 = upv1[r26]
        upv1[r25] = nil
        r25 = r4
        return r25
    end
    local r3_1 = not upv2[not r26]
    if r3_1 then
        r25 = r26 == nil
    else
        r25 = r3_1
    end
    if not (r25) then
        return false
    end
    return true
end
do
	upv1 += 1
	upv2[upv1] = r23 % 256
end
do
	upv1 = coroutine.running()
end
do
	coroutine.yield()
end
do
    r24 = { string.byte(r26, 1, -1) }
    r7 = { nil, 0, 1, #r24 + 0, r7 }
    while true do
        local r4 = r7[3]
        local r5 = r7[4]
        local r3 = r7[2] + r4
        local r4_1 = r4 <= 0
        local r6 = not r4_1
        local r11 = r3 >= r5
        local r5_1 = r3 <= r5
        r11 = r4_1 and r11
        r11 = r11 or r6 and r5_1
        r7[2] = r3
        if r11 then
            r10 = r3
            r26 = bit32.bxor(r26, r24[r10])
            if r26 < 134217728 then
                r26 = r26 * 16777619 % 4294967296
                continue
            else
                local r2 = r26 % 65536
                r26 = (((r26 - r2) / 26411008 + r2 * 256) * 65536 + r2 * 403) % 4294967296
                continue
            end
        else
            r7 = r7[5]
            r26 = bit32.bxor(r26, 1568391648)
            return r26
        end
    end
end
do
    local r22_4 = type(r18)
    if not upv4("userdata", r22_4) then
        upv3()
    end
    local r22 = typeof(r18)
    if not upv4("Instance", r22) then
        upv3()
    end
    local r8 = r18.Parent
    local r9 = r18.Parent
    if upv5[not r8] then
        r5 = r8
        r6 = r9
        if not upv4(r5, r6) then
            upv3()
        end
    end
    r5 = r18.Name
    r6 = r18.Name
    local r22_3 = type(r5)
    if not upv4("string", r22_3) then
        upv3()
    end
    if not upv4(r5, r6) then
        upv3()
    end
    if not upv4(#r5, #r6) then
        upv3()
    end
    if not upv4(tostring(r18), r5) then
        upv3()
    end
    if not upv4(r19, r18.ClassName) then
        upv3()
    end
    r19 = r18.Changed
    r5 = r18.Changed
    if upv4(r19, r5) then
        upv3()
    end
    if not upv5[not (r19 == r5)] then
        upv3()
    end
    local r21 = r19.Connect
    local r22_1 = r19.Connect
    upv1(r21, "Connect")
    upv1(r22_1, "Connect")
    if upv4(r21, r22_1) then
        upv3()
    end
    local r7 = false
    r19 = r18.DescendantAdded:Connect(function()
        r7 = true
    end)
    if upv5[not r7] then
        upv3()
    end
    if not upv5[not r19.Connected] then
        upv3()
    end
    local r9_1 = r19.Disconnect
    upv1(r9_1, "Disconnect")
    upv2(r9_1, nil)
    r9_1(r19)
    if upv5[not r19.Connected] then
        upv3()
    end
    local r22_2 = getmetatable(r18)
    if not upv4("The metatable is locked", r22_2) then
        upv3()
    end
    return
end
do
	upv1.Parent = upv2
end
do
local r15 = nil
    r28 = string.match(r31, ":(%d+)[:\r\n]")
    r15 = nil
    r29 = string.gmatch(r31, ":(%d+)[:\r\n]")()
    r7, r9 = string.find(r31, ":(%d+)[:\r\n]")
    if not r7 then
        upv1()
    end
    if not r9 then
        upv1()
    end
    local r10 = string.sub(r31, r7 + 1, r9 - 1)
    r7 = string.char(string.byte(r31, r7 + 1, r9 - 1))
    string.gsub(r31, ":(%d+)[:\r\n]", function(arg1)
    r15 = arg1
    end)
    if not r28 then
        r31 = r10
        upv1()
    else
        r31 = r10
    end
    if not r29 then
        upv1()
    end
    if not r31 then
        upv1()
    end
    r9 = r28 + 0
    if not r7 then
        upv1()
    end
    if not r15 then
        upv1()
    end
    local r5_1 = r7 + 0
    r25 = r29 + 0
    r2 = r31 + 0
    if not upv2(r28, r29) then
        r28 = r5_1
        upv1()
    else
        r28 = r5_1
    end
    if not upv2(r29, r31) then
        upv1()
    end
    local r8 = r15 + 0
    if not upv2(r31, r7) then
        r31 = r8
        upv1()
    else
        r31 = r8
    end
    if not upv2(r7, r15) then
        upv1()
    end
    if not upv2(r9, r25) then
        upv1()
    end
    if not upv2(r25, r2) then
        upv1()
    end
    if not upv2(r2, r28) then
        upv1()
    end
    if not upv2(r28, r31) then
        upv1()
    end
    return r9
end
do
    if not upv2[not r27] then
        upv1()
    end
    local r26_1 = type(r27)
    if not upv3("table", r26_1) then
        upv1()
    end
    local r26 = getmetatable(r27)
    if not upv3(nil, r26) then
        upv1()
    end
    pcall(setmetatable, r27, nil)
    return
end
