function(p260, p261, p262, p263, p264, p265, p266, p267, p268, p269, p270, p271) -- u | line: 3
        if p268 <= 109 then
            if p268 <= 108 then
                local v400 = (p269 - 128) * 16384
                local v401 = p267 - 128

                return 98, p266, 128 * p261 + v400 + v401, p262 + 3, p265, p264
            end

            local v402 = 16384 * (p265 - 128)
            local v403 = p270 - 128
            local v404 = p271 * 128 + (v402 + v403)

            return 70, p266, p269, 3 + p267, v404, p264
        end

        if p268 <= 110 then
            local v405 = p260[103](p263, 1 + p262)

            return if v405 < 128 then 161 else 132, p266, p269, v405, p265, p264
        end

        if p268 <= 111 then
            return 42, p266[5], p269, p267, p265, p264
        end

        local v406 = p260[103](p263, p267 + 1)

        return if v406 < 128 then 130 else 171, p266, p269, p267, p265, v406
    end