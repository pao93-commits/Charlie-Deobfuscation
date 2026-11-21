function(p476, p477, p478, p479, p480, p481, p482, p483, p484, p485) -- I | line: 3
        if p482 <= 142 then
            if p482 <= 141 then
                return 34, p478, p477, p476[103](p481, p478 + 1), p484, p479
            end

            local v649 = p476[103](p481, p478)

            return if v649 < 128 then 82 else 122, p478, p477, p480, v649, p479
        end

        if p482 <= 143 then
            local v650 = p476[103](p481, p478 + 2)

            return if v650 >= 128 then 61 else 105, p478, p477, p480, p484, v650
        end

        if p482 <= 144 then
            local v651 = 16384 * (p477 - 128) + (p485 - 128 + p483 * 128)

            return 68, p478 + 3, v651, p480, p484, p479
        end

        return 59, p478 + 1, p477, p480, p484, p479
    end