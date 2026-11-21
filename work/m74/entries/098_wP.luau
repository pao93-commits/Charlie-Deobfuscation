function(p330, p331, p332, p333, p334, p335, p336, p337, p338) -- wP | line: 3
        if p338 <= 5 then
            if not (p338 <= 4) then
                return 2
            end

            local v560 = p330[103](p331, 1 + p336)

            return 1, if v560 < 128 then 22 else 27, p335, v560, p334, p333
        end

        if p338 <= 6 then
            local v561 = p330[103](p331, 2 + p336)

            return 1, if v561 < 128 then 0 else 32, p335, p337, v561, p333
        end

        if p338 <= 7 then
            return 1, 20, p335 + 1, p337, p334, p333
        end

        local v562 = p332[4]
        local v563 = p332[2]
        local v564 = p332[3]
        local v565 = v562 + v563
        local v566 = v563 <= 0
        local v567 = v564 <= v565
        local v568 = v565 <= v564

        if not v566 or not v567 then
            v567 = not v566 and v568
        end

        p332[4] = v565

        if v567 then
            return 1, 13, p335, p337, p334, v565
        end

        return 1, 14, p335, p337, p334, p333
    end