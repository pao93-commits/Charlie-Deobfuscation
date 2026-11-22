function(p319, p320, p321, p322, p323, p324, p325) -- U | line: 3
        if p324 <= 124 then
            local v551 = 128 * (p321 - 128) + p325

            return 97, p323, p320 + 2, v551, p325
        end

        if p324 <= 125 then
            local v552 = p319[103](p322, p320)

            return if v552 < 128 then 120 else 92, p323, p320, p321, v552
        end

        return 162, p323[3], p320, p321, p325
    end