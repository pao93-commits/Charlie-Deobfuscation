function(p639, p640, p641, p642, p643, p644, p645, p646, p647, p648) -- b | line: 3
        if p642 <= 153 then
            if p642 <= 152 then
                return 101, p644, p648 + 128 * (p640 - 128), p646 + 2, p647, p641, p643
            end

            local v792 = p639[103](p648, p646)

            return if v792 >= 128 then 170 else 62, p644, p648, p646, p647, p641, v792
        end

        if p642 <= 154 then
            return 71, p644, p648, p646, p647, p639[103](p648, 2 + p646), p643
        end

        if not (p642 <= 155) then
            return 125, p644[3], p648, p646, p647, p641, p643
        end

        local v793 = p639[103](p648, p646 + 3)
        local v794 = (p647 - 128) * 2097152
        local v795 = p645 - 128
        local v796 = 16384 * (p640 - 128)
        local v797 = 128 * (v793 % 128)
        local v798 = (v793 - v793 % 128) * 2097152 + v796 + (v795 + v794 + v797)

        return 29, p644, p648, 4 + p646, v798, p641, p643
    end