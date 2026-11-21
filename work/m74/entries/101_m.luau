function(p346, p347, p348, p349, p350, p351, p352, p353, p354, p355, p356) -- m | line: 3
        if p355 <= 168 then
            local v571 = p346[103](p356, 3 + p352)
            local v572 = 2097152 * (p349 - 128)
            local v573 = p350 - 128
            local v574 = 16384 * (p354 - 128)
            local v575 = v571 % 128 * 128
            local v576 = 2097152 * (v571 - v571 % 128)
            local v577 = v574 + (v573 + (v572 + v575) + v576)

            return 44, 4 + p352, p353, p351, v577
        end

        if p355 <= 169 then
            local v578 = p346[103](p356, p352 + 3)
            local v579 = 2097152 * (p353 - 128)
            local v580 = p348 - 128
            local v581 = (p347 - 128) * 16384
            local v582 = v578 % 128 * 128
            local v583 = 2097152 * (v578 - v578 % 128)
            local v584 = v582 + v580 + (v579 + (v581 + v583))

            return 35, p352 + 4, v584, p351, p349
        end

        local v585 = p346[103](p356, 1 + p352)

        return if v585 >= 128 then 52 else 26, p352, p353, v585, p349
    end