function(p46, p47, p48, p49, p50, p51, p52, p53, p54, p55, p56, p57, p58) -- L | line: 3
        if p49 <= 148 then
            if p49 <= 146 then
                local v49 = (p50 - 128) * 16384
                local v50 = p56 - 128 + p53 * 128 + v49

                return 27, p48, p55 + 3, p58, p54, v50, p57
            end

            if p49 <= 147 then
                local v51 = p46[103](p48, p55 + 1)

                if v51 >= 128 then
                    return 67, p48, p55, v51, p54, p50, p57
                end

                return 152, v51, p55, p58, p54, p50, p57
            end

            local v52 = p46[103](p48, p47 + 1)

            return if v52 >= 128 then 57 else 15, p48, v52, p58, p54, p50, p57
        end

        if p49 <= 149 then
            p56[p51] = p50

            return 6, p48, p55, p58, p54, p50, p57
        end

        if p49 <= 150 then
            local v53 = (p54 - 128) * 128 + p52

            return 70, p48, 2 + p55, p58, v53, p50, p57
        end

        local v54 = p46[103](p48, p55 + 1)

        if v54 < 128 then
            return 78, v54, p55, p58, p54, p50, p57
        end

        return 54, p48, p55, p58, p54, p50, v54
    end