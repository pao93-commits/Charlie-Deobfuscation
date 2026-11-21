function(p617, p618, p619, p620, p621, p622, p623, p624, p625, p626, p627, p628) -- s | line: 3
        if p619 <= 88 then
            if p619 <= 87 then
                local v772 = p625[4]
                local v773 = p625[5]
                local v774 = p625[2]
                local v775 = v772 + v773
                local v776 = v773 <= 0
                local v777 = v774 <= v775
                local v778 = v775 <= v774

                if not v776 or not v777 then
                    v777 = not v776 and v778
                end

                p625[4] = v775

                if v777 then
                    return 93, p625, p627, p628, v775
                end

                return 156, p625, p627, p628, p622
            end

            p618[p623] = p620 - p620 % 1

            return 173, p625, p627, p628, p622
        end

        if p619 <= 89 then
            local v779 = p617[103](p621, p624 + 3)
            local v780 = (p627 - 128) * 2097152
            local v781 = p628 - 128
            local v782 = (p626 - 128) * 16384
            local v783 = 128 * (v779 % 128)
            local v784 = 2097152 * (v779 - v779 % 128)

            return 98, p625, v780 + v783 + v781 + (v784 + v782), p624 + 4, p622
        end

        if p619 <= 90 then
            return 128, p625, p627, 1 + p628, p622
        end

        return 39, p625[3], p627, p628, p622
    end