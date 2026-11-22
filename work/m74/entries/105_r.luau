function(p375, p376, p377, p378, p379, p380, p381, p382, p383, p384, p385, p386) -- r | line: 3
        if p380 <= 28 then
            if p380 <= 26 then
                local v597 = p378 + (p381 - 128) * 128

                return 142, p382, 2 + p377, p386, p376, p379, v597
            end

            if not (p380 <= 27) then
                return 21, p382, p377 + 1, p386, p376, p379, p381
            end

            p385[p384] = p383

            return 4, p382, p377, p386, p376, p379, p381
        end

        if p380 <= 29 then
            local v598 = p375[86](p386)
            local v599 = p375[86](p386)

            return 31, {
                nil,
                0,
                p382,
                p386 + 0,
                1
            }, p377, v598, v599, p379, p381
        end

        if p380 <= 30 then
            return 29, p382, 1 + p377, p386, p376, p379, p381
        end

        local v600 = p382[2]
        local v601 = p382[5]
        local v602 = p382[4]
        local v603 = v600 + v601
        local v604 = v601 <= 0
        local v605 = v602 <= v603
        local v606 = v603 <= v602

        if not v604 or not v605 then
            v605 = not v604 and v606
        end

        p382[2] = v603

        if v605 then
            return 1, p382, p377, p386, p376, v603, p381
        end

        return 126, p382, p377, p386, p376, p379, p381
    end