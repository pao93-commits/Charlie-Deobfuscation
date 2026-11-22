function(p509, p510, p511, p512, p513, p514, p515, p516) -- WP | line: 3
        if p514 <= 26 then
            local v672 = p509[103](p511, p515 + 1)

            if v672 >= 128 then
                return 19, p511, p515, v672, p510
            end

            return 1, v672, p515, p516, p510
        end

        if p514 <= 27 then
            local v673 = p509[103](p511, p515 + 3)
            local v674 = 2097152 * (p513 - 128)
            local v675 = p516 - 128
            local v676 = (p512 - 128) * 16384
            local v677 = 128 * (v673 % 128)
            local v678 = 2097152 * (v673 - v673 % 128)
            local v679 = v676 + (v675 + v677 + v674 + v678)

            return 9, p515 + 4, v679, p516, p510
        end

        local v680 = p509[103](p511, 1 + p515)

        return if v680 >= 128 then 23 else 10, p511, p515, p516, v680
    end