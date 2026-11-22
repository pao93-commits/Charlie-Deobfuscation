function(p705, p706, p707, p708, p709, p710, p711, p712, p713, p714, p715) -- C | line: 3
        if p714 <= 159 then
            if p714 <= 157 then
                local v845 = p705[92](p713, p711)
                local v846 = p711 + 4
                local v847 = v845 / 2

                if v845 % 2 == 0 then
                    return 88, p713, p709, v846, p707, p706, p710, v847
                end

                return 99, p713, p709, v846, p707, p706, v847, p708
            end

            if p714 <= 158 then
                local v848 = p705[103](p713, p715)

                return if v848 < 128 then 165 else 110, p713, v848, p711, p707, p706, p710, p708
            end

            local v849 = p712 + (p710 - 128) * 128

            return 27, p713, p709, p711 + 2, p707, p706, v849, p708
        end

        if p714 <= 160 then
            local v850 = p705[103](p713, p711)

            return if v850 >= 128 then 41 else 72, p713, p709, p711, p707, v850, p710, p708
        end

        if p714 <= 161 then
            return 98, p713, (p709 - 128) * 128 + p711, p715 + 2, p707, p706, p710, p708
        end

        local v851 = p705[103](p713, p711)

        if v851 >= 128 then
            return 147, p713, p709, p711, v851, p706, p710, p708
        end

        return 106, v851, p709, p711, p707, p706, p710, p708
    end