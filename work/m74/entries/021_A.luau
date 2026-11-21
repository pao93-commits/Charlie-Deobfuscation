function(p81, p82, p83, p84, p85, p86, p87, p88, p89, p90, p91, p92, p93, p94) -- A | line: 3
        if p85 <= 98 then
            if p85 <= 97 then
                p84[p94] = p91

                return 20, p86, p93, p82, p94, p90, p88, p92
            end

            local v78 = p81[103](p87, p93)

            return if v78 >= 128 then 136 else 30, p86, p93, v78, p94, p90, p88, p92
        end

        if p85 <= 99 then
            local v79 = p81[92](p87, p93)
            local v80 = p93 + 4
            local v81 = p81[92](p87, v80)
            local v82 = v80 + 4
            local v83 = p90 - p90 % 1 - 1

            return 6, {
                1,
                v79 + 0,
                nil,
                v83,
                p86
            }, v79, p82, p94, v81, v82, p92
        end

        if p85 <= 100 then
            local v84 = 128 * (p92 - 128) + p83

            return 21, p86, 2 + p93, p82, p94, p90, p88, v84
        end

        p94[-2] = p82
        p94[-1] = {}
        p81[66](p94, p89)

        return 36, p86, p93, p82, p81[p84](p81, p94, nil), p90, p88, p92
    end