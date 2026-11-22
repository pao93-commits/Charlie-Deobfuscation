function(_, p548, p549, p550, p551, p552) -- lP | line: 3
        if p550 <= 37 then
            local v729 = 16384 * (p552 - 128)
            local v730 = p551 - 128
            local v731 = p548 * 128 + (v729 + v730)

            return 1, 9, 3 + p549, v731
        end

        if p550 <= 38 then
            return 2
        end

        return 1, 41, p548, 1 + p549
    end