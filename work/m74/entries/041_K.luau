function(p151, p152, p153, p154, p155, p156, p157, p158, p159, p160, p161, p162, p163) -- K | line: 3
        if p161 then
            if p158 <= 76 then
                local v121 = p151[103](p154, 0)

                return if v121 >= 128 then 24 else 32, p154, nil, v121, p153, p159, p155
            end

            local v122 = (p162 - 128) * 16384
            local v123 = p153 - 128

            return 85, p154, p152, v122 + (p157 * 128 + v123), 3, p159, p155
        end

        if p158 <= 78 then
            return 128, p154 + (p163 - 128) * 128, p152, 2 + p162, p153, p159, p155
        end

        if p158 <= 79 then
            local v124 = p151[103](p154, 2 + p162)

            return if v124 >= 128 then 169 else 127, p154, p152, p162, p153, v124, p155
        end

        local v125 = p151[103](p154, p162 + 3)
        local v126 = 2097152 * (p155 - 128)
        local v127 = p160 - 128
        local v128 = (p156 - 128) * 16384
        local v129 = 128 * (v125 % 128)
        local v130 = 2097152 * (v125 - v125 % 128) + (v127 + (v126 + (v129 + v128)))

        return 27, p154, p152, 4 + p162, p153, p159, v130
    end