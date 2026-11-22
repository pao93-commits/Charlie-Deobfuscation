function(p687, p688, p689, p690, p691, p692, p693, p694, p695, p696, p697) -- i | line: 3
        if p693 <= 7 then
            local v829 = p687[103](p695, p697)

            return if v829 >= 128 then 148 else 81, v829, p696, p697, p691
        end

        if p693 <= 8 then
            local v830 = 16384 * (p697 - 128)
            local v831 = p690 - 128 + (128 * p688 + v830)

            return 29, p694, p696 + 3, v831, p691
        end

        local v832 = p687[103](p695, 3 + p696)
        local v833 = (p691 - 128) * 2097152
        local v834 = p692 - 128
        local v835 = 16384 * (p689 - 128)
        local v836 = 128 * (v832 % 128)
        local v837 = v834 + (2097152 * (v832 - v832 % 128) + v836 + v833 + v835)

        return 70, p694, 4 + p696, p697, v837
    end