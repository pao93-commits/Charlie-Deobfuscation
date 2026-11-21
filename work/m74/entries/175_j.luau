function(p724, p725, p726, p727, p728, p729, p730, p731) -- j | line: 3
        if p726 <= 0 then
            local v856 = p724[103](p731, p730 + 3)
            local v857 = 2097152 * (p727 - 128)
            local v858 = p725 - 128
            local v859 = (p729 - 128) * 16384
            local v860 = v856 % 128 * 128
            local v861 = (v856 - v856 % 128) * 2097152 + (v860 + v857 + v858 + v859)

            return 68, p730 + 4, p728, v861
        end

        local v862 = p724[103](p731, p730)

        return if v862 >= 128 then 48 else 12, p730, v862, p727
    end