] = type,
    N = function(_, p438, p439, p440, p441, p442, p443) -- N | line: 3
        if p443 <= 33 then
            if p443 <= 32 then
                return 1, 85, p441, 1
            end

            return 1, 27, p441 + 1, p442
        end

        if p443 <= 34 then
            return 1, if p438 < 128 then 135 else 18, p441, p442
        end

        if p443 <= 35 then
            p442[p439] = p440

            return 1, 31, p441, p442
        end

      