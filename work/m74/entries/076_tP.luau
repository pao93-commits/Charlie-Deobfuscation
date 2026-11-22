function(p246, p247, p248, p249, p250, p251, p252) -- tP | line: 3
        if not (p251 <= 5) then
            return 32, 1 + p248, p250
        end

        local v392 = p246[103](p249, p248 + 3)
        local v393 = (p250 - 128) * 2097152
        local v394 = p252 - 128
        local v395 = 16384 * (p247 - 128)
        local v396 = v392 % 128 * 128
        local v397 = 2097152 * (v392 - v392 % 128) + v395 + v396 + (v393 + v394)

        return 41, 4 + p248, v397
    end