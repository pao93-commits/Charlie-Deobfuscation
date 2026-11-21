function(p171, p172, p173, p174, p175, p176, p177, p178, p179, p180, p181, p182) -- x | line: 3
        if p175 <= 164 then
            if p175 <= 163 then
                local v138 = p174 - 46318
                local v139 = p171[86](v138)
                local v140 = p171[86](v138)

                return 20, {
                    v138 + 0,
                    1, 0,
                    p172,
                    nil
                }, v139, p177, v140, p181, p180, p176
            end

            local v141 = p171[103](p178, p177)

            return if v141 >= 128 then 112 else 121, p172, p174, p177, p179, p181, v141, p176
        end

        if p175 <= 165 then
            return 98, p172, p174, p179 + 1, p179, p181, p180, p176
        end

        if p175 <= 166 then
            local v142 = p172[4]
            local v143 = p172[1]
            local v144 = p172[5]
            local v145 = v142 + v143
            local v146 = v143 <= 0
            local v147 = v144 <= v145
            local v148 = v145 <= v144

            if not v146 or not v147 then
                v147 = not v146 and v148
            end

            p172[4] = v145

            if v147 then
                return 74, p172, p174, p177, p179, p181, p180, v145
            end

            return 17, p172, p174, p177, p179, p181, p180, p176
        end

        local v149 = 16384 * (p181 - 128)
        local v150 = p173 - 128
        local v151 = v149 + (p182 * 128 + v150)

        return 10, p172, p174, 3 + p177, p179, v151, p180, p176
    end