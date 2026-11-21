function(p406, p407, p408, p409, p410, p411, p412, p413, p414) -- t | line: 3
        if p407 <= 23 then
            local v613 = p406[103](p412, 3 + p411)
            local v614 = (p413 - 128) * 2097152
            local v615 = p414 - 128
            local v616 = 16384 * (p409 - 128)
            local v617 = 128 * (v613 % 128)
            local v618 = 2097152 * (v613 - v613 % 128)

            return 163, v614 + (v616 + v615) + v617 + v618, p411 + 4, p411, p409
        end

        if p407 <= 24 then
            local v619 = p406[103](p412, 1)

            return if v619 < 128 then 13 else 5, p413, p414, v619, p409
        end

        local v620 = p406[103](p412, 3 + p414)
        local v621 = (p409 - 128) * 2097152
        local v622 = p410 - 128
        local v623 = 16384 * (p408 - 128)
        local v624 = 128 * (v620 % 128)
        local v625 = 2097152 * (v620 - v620 % 128)
        local v626 = v621 + v624 + (v625 + v623 + v622)

        return 10, p413, p414 + 4, p411, v626
    end