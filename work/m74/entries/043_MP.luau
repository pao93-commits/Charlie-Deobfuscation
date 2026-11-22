function(p164, p165, p166, p167, p168, p169, p170) -- MP | line: 3
        if p167 <= 31 then
            local v131 = p169 + 128 * (p168 - 128)

            return 17, p166 + 2, v131
        end

        local v132 = p164[103](p170, p166 + 3)
        local v133 = 2097152 * (p168 - 128)
        local v134 = p169 - 128
        local v135 = (p165 - 128) * 16384
        local v136 = v132 % 128 * 128
        local v137 = (v132 - v132 % 128) * 2097152 + v133 + v135 + (v136 + v134)

        return 17, p166 + 4, v137
    end