function(p282, p283, p284, p285, p286, p287) -- M | line: 3
        if p283 <= 5 then
            local v458 = p282[103](p287, 2)

            return if v458 < 128 then 77 else 45, v458, p286
        end

        local v459 = p285[4]
        local v460 = p285[1]
        local v461 = p285[2]
        local v462 = v459 + v460
        local v463 = v460 <= 0
        local v464 = v461 <= v462
        local v465 = v462 <= v461

        if not v463 or not v464 then
            v464 = not v463 and v465
        end

        p285[4] = v462

        if v464 then
            return 149, p284, v462
        end

        return 40, p284, p286
    end