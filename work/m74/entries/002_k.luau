function(_, p12, p13, p14, p15, p16, p17, p18) -- k | line: 3
        if p13 <= 2 then
            return 164, p14[1], p18, p16, p12
        end

        if p13 <= 3 then
            local v9 = (p17 - 128) * 16384
            local v10 = p15 - 128
            local v11 = p18 * 128

            return 128, p14, v10 + v9 + v11, p16 + 3, p12
        end

        local v12 = p14[4]
        local v13 = p14[3]
        local v14 = p14[1]
        local v15 = v12 + v13
        local v16 = v13 <= 0
        local v17 = v14 <= v15
        local v18 = v15 <= v14

        if not v16 or not v17 then
            v17 = not v16 and v18
        end

        p14[4] = v15

        if v17 then
            return 115, p14, p18, p16, v15
        end

        return 111, p14, p18, p16, p12
    end