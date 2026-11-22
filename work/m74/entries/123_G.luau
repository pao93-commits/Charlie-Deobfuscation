function(p486, p487, p488, p489, p490, p491, p492, p493, p494, p495, p496, p497) -- G | line: 3
        if p488 <= 66 then
            if p488 <= 65 then
                local v652 = 16384 * (p494 - 128)
                local v653 = p493 - 128

                return 163, p490, p497, v652 + p495 * 128 + v653, p489 + 3, p487, p492, p491, p496
            end

            local v654 = p486[103](p497, 1 + p493)

            return if v654 >= 128 then 154 else 96, p490, p497, p494, p493, v654, p492, p491, p496
        end

        if p488 <= 67 then
            local v655 = p486[103](p497, p493 + 2)

            if v655 >= 128 then
                return 172, p490, p497, p494, p493, p487, v655, p491, p496
            end

            return 47, p490, v655, p494, p493, p487, p492, p491, p496
        end

        if p488 <= 68 then
            local v656 = p492 - 46318
            local v657 = p486[86](v656)
            local v658 = p486[86](v656)

            return 4, {
                v656 + 0,
                nil,
                1, 0,
                p490
            }, p497, p494, p493, p487, v657, v658, p496
        end

        local v659 = p486[103](p497, 2 + p493)

        return if v659 >= 128 then 114 else 119, p490, p497, p494, p493, p487, p492, p491, v659
    end