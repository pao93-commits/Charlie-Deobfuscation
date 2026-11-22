function(p1, p2, p3, p4, p5, p6, p7, p8, p9, p10) -- y | line: 3
        if p7 <= 59 then
            local v1 = p1[103](p4, p6)

            if v1 < 128 then
                return 90, v1, p6, p2, p3, p9
            end

            return 151, p4, p6, p2, p3, v1
        end

        if p7 <= 60 then
            local v2 = p8 + (p2 - 128) * 128

            return 35, p4, p6 + 2, v2, p3, p9
        end

        local v3 = p1[103](p4, p6 + 3)
        local v4 = 2097152 * (p3 - 128)
        local v5 = p5 - 128
        local v6 = (p10 - 128) * 16384
        local v7 = 128 * (v3 % 128)
        local v8 = 2097152 * (v3 - v3 % 128) + (v7 + v5 + v6 + v4)

        return 19, p4, 4 + p6, p2, v8, p9
    end