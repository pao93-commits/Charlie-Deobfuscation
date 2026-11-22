function(p128, p129, p130, p131, p132, p133, p134) -- OP | line: 3
        if p133 <= 15 then
            return 9, p129, 1 + p130, p134, p131, p132
        end

        if p133 <= 16 then
            local v108 = p128[103](p130, p131 + 1)

            return if v108 >= 128 then 11 else 13, p129, p130, p134, p131, v108
        end

        local v109 = p129[2]
        local v110 = p128[122](p128[45](p128.FP, 5), p128.AP, p128.VP)
        local v111 = p128[85](v110)

        return 4, {
            #v110 - 1 + 0,
            5,
            v109,
            -5,
            nil
        }, 0, {}, v111, p132
    end