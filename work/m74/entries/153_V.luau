function(p595, p596, p597, p598, p599, p600, p601, p602, p603, p604, p605, p606, p607) -- V | line: 3
        if p602 <= 104 then
            if p602 <= 102 then
                local v756 = 16384 * (p600 - 128)
                local v757 = p596 - 128
                local v758 = v756 + (128 * p607 + v757)

                return 142, 3 + p603, p606, p601, v758, p596, p598
            end

            if p602 <= 103 then
                local v759 = 16384 * (p606 - 128)
                local v760 = p597 - 128
                local v761 = v759 + (128 * p604 + v760)

                return 97, 3 + p603, v761, p601, p600, p596, p598
            end

            local v762 = p595[103](p599, p603)

            return if v762 >= 128 then 137 else 28, p603, p606, p601, p600, p596, v762
        end

        if p602 <= 105 then
            local v763 = 16384 * (p596 - 128)
            local v764 = p607 - 128
            local v765 = v763 + 128 * p605 + v764

            return 19, p603 + 3, p606, p601, p600, v765, p598
        end

        if p602 <= 106 then
            return 101, 1 + p603, p606, p601, p600, p596, p598
        end

        local v766 = 16384 * (p601 - 128)
        local v767 = p600 - 128 + p596 * 128 + v766

        return 153, 3 + p603, p606, v767, p600, p596, p598
    end