function(p70, p71, p72, p73, p74, p75, p76, p77, p78, p79, p80) -- W | line: 3
        if p71 <= 51 then
            local v64 = p70[103](p72, 3 + p73)
            local v65 = (p74 - 128) * 2097152
            local v66 = p79 - 128
            local v67 = 16384 * (p78 - 128)
            local v68 = v64 % 128 * 128
            local v69 = 2097152 * (v64 - v64 % 128)
            local v70 = v65 + (v67 + v68) + (v69 + v66)

            return 97, p73 + 4, v70, p76, p75
        end

        if p71 <= 52 then
            local v71 = p70[103](p72, p73 + 2)

            return if v71 < 128 then 102 else 63, p73, p74, p76, v71
        end

        local v72 = p70[103](p72, p73 + 3)
        local v73 = 2097152 * (p76 - 128)
        local v74 = p80 - 128
        local v75 = (p77 - 128) * 16384
        local v76 = v72 % 128 * 128
        local v77 = (v72 - v72 % 128) * 2097152 + (v76 + v75) + v74 + v73

        return 153, 4 + p73, p74, v77, p75
    end