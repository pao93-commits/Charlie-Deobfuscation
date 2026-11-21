function(p649, p650, p651, p652, p653, p654, p655, p656, p657, p658) -- GP | line: 3
        if p658 <= 40 then
            local v799 = 16384 * (p651 - 128)
            local v800 = p652 - 128
            local v801 = 128 * p655 + v799 + v800

            return 32, p654, p657 + 3, v801, p655
        end

        if p658 <= 41 then
            local v802 = p649[69](p652)

            p649[107](v802, 0, p654, p657, p652)

            local v803 = p657 + p652

            p650[p651] = v802

            local v804 = p649[103](p654, v803)

            if v804 >= 128 then
                return 26, p654, v803, v804, p655
            end

            return 15, v803, v804, p651, p655
        end

        local v805 = p649[103](p654, 3 + p657)
        local v806 = (p655 - 128) * 2097152
        local v807 = p656 - 128
        local v808 = (p653 - 128) * 16384
        local v809 = 128 * (v805 % 128)
        local v810 = 2097152 * (v805 - v805 % 128)
        local v811 = v806 + (v808 + v809 + v810 + v807)

        return 12, p654, 4 + p657, p651, v811
    end