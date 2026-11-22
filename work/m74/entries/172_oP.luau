function(p698, p699, p700, p701, p702, p703, p704) -- oP | line: 3
        if p701 <= 22 then
            local v838 = p702 + (p703 - 128) * 128

            return 1, p704 + 2, v838
        end

        local v839 = p698[103](p699, p704 + 3)
        local v840 = (p703 - 128) * 2097152
        local v841 = p702 - 128
        local v842 = 16384 * (p700 - 128)
        local v843 = 128 * (v839 % 128)
        local v844 = (v839 - v839 % 128) * 2097152 + v842 + (v841 + v840) + v843

        return 1, 4 + p704, v844
    end