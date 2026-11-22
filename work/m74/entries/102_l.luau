function(p357, p358, p359, p360, p361, p362, p363, p364) -- l | line: 3
        if p359 <= 62 then
            return 142, p364 + 1, p361, p362
        end

        if p359 <= 63 then
            local v586 = p357[103](p358, p364 + 3)
            local v587 = 2097152 * (p362 - 128)
            local v588 = p363 - 128
            local v589 = (p360 - 128) * 16384
            local v590 = 128 * (v586 % 128)
            local v591 = 2097152 * (v586 - v586 % 128)
            local v592 = v587 + (v589 + v590 + (v588 + v591))

            return 142, p364 + 4, p361, v592
        end

        local v593 = 128 * (p361 - 128) + p362

        return 153, 2 + p364, v593, p362
    end