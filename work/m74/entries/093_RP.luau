function(p307, p308, p309, p310, p311, p312, p313, p314, p315, p316, p317, p318) -- RP | line: 3
        if p311 <= 1 then
            if p311 <= 0 then
                local v545 = 16384 * (p308 - 128)
                local v546 = p314 - 128 + (p310 * 128 + v545)

                return 17, p317, p318 + 3, v546
            end

            local v547 = p307[103](p309, p318)

            return if v547 < 128 then 11 else 28, p317, p318, v547
        end

        if p311 <= 2 then
            local v548 = p316 - 1
            local v549 = p315 - 1

            return 18, {
                nil,
                1,
                p317,
                v548 + 0,
                v549
            }, p318, p308
        end

        local v550 = p307[103](p313, 1 + p312)

        return if v550 >= 128 then 10 else 29, p317, p318, v550
    end