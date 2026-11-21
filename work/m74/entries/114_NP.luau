function(p428, p429, p430, p431, p432, p433, p434, p435) -- NP | line: 3
        if p431 <= 11 then
            if p431 <= 10 then
                local v631 = 128 * (p430 - 128) + p433

                return 12, p432, 2 + p429, p434, v631, p433
            end

            local v632 = p428[103](p432, 2 + p429)

            return if v632 < 128 then 3 else 5, p432, p429, p434, p430, v632
        end

        if p431 <= 12 then
            p435[p434] = p430

            return 8, p432, p429, p434, p430, p433
        end

        if p431 <= 13 then
            local v633 = (p434 - 128) * 128 + p430

            return 41, p432, 2 + p429, v633, p430, p433
        end

        p428[105](p429, p432, p435)

        return 4, p432 + 4, p429, p434, p430, p433
    end