function(p216, p217, p218, p219, p220, p221, p222, p223, p224) -- H | line: 3
        if p220 <= 48 then
            local v220 = p216[103](p219, p224 + 1)

            return if v220 >= 128 then 79 else 60, p224, p217, v220, p221
        end

        if p220 <= 49 then
            local v221 = (p221 - 128) * 16384
            local v222 = p222 - 128
            local v223 = v221 + p223 * 128 + v222

            return 44, p224 + 3, p217, p218, v223
        end

        local v224 = p216[103](p219, 2 + p224)

        return if v224 >= 128 then 155 else 8, p224, v224, p218, p221
    end