function(p238, p239, p240, p241, p242, p243, p244, p245) -- P | line: 3
        if p242 <= 130 then
            local v384 = p241 + (p244 - 128) * 128

            return 44, p243 + 2, v384, p241
        end

        local v385 = p238[103](p240, 3 + p243)
        local v386 = 2097152 * (p241 - 128)
        local v387 = p245 - 128
        local v388 = 16384 * (p239 - 128)
        local v389 = 128 * (v385 % 128)
        local v390 = (v385 - v385 % 128) * 2097152
        local v391 = v386 + (v387 + v389) + (v388 + v390)

        return 59, p243 + 4, p244, v391
    end