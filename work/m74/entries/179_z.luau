function(p736, p737, p738, p739, p740, p741, p742, p743, p744) -- z | line: 3
        if p737 <= 45 then
            local v866 = p736[103](p743, 3)
            local v867 = (p740 - 128) * 2097152
            local v868 = p739 - 128
            local v869 = (p741 - 128) * 16384
            local v870 = 128 * (v866 % 128)

            return 85, p743, 2097152 * (v866 - v866 % 128) + v868 + (v870 + v869 + v867), 4, p742
        end

        if p737 <= 46 then
            local v871 = p736[103](p743, 2 + p740)

            return if v871 >= 128 then 51 else 103, p743, p740, p739, v871
        end

        local v872 = 16384 * (p744 - 128)
        local v873 = p738 - 128
        local v874 = p743 * 128

        return 101, v873 + v872 + v874, 3 + p740, p739, p742
    end