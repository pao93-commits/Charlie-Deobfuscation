function(p195, p196, p197, p198, p199, p200, p201, p202, p203, p204, p205) -- X | line: 3
        if p198 <= 55 then
            if p198 <= 54 then
                local v203 = p195[103](p202, p200 + 2)

                if v203 < 128 then
                    return 3, v203, p200, p199, p197, p201
                end

                return 58, p202, p200, p199, p197, v203
            end

            if p200 == 2 then
                return 7, p202, p200, p199, p197, p201
            end

            return 36, p196, p205, p199, p197, p201
        end

        if p198 <= 56 then
            local v204 = p195[103](p202, 2 + p200)

            return if v204 < 128 then 144 else 0, p202, p200, p199, v204, p201
        end

        if p198 <= 57 then
            local v205 = p195[103](p202, p205 + 2)

            return if v205 >= 128 then 23 else 65, p202, p200, v205, p197, p201
        end

        local v206 = p195[103](p202, 3 + p200)
        local v207 = 2097152 * (p204 - 128)
        local v208 = p203 - 128
        local v209 = 16384 * (p201 - 128)
        local v210 = v206 % 128 * 128
        local v211 = (v206 - v206 % 128) * 2097152

        return 128, v207 + (v210 + v209 + (v208 + v211)), p200 + 4, p199, p197, p201
    end