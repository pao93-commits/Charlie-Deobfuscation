function(p365, p366, p367, p368, p369, p370, p371, p372, p373, p374) -- _ | line: 3
        if p366 <= 83 then
            if p366 <= 81 then
                return 163, p374, p369 + 1, p370, p367, p371, p368
            end

            if p366 <= 82 then
                return 19, p374, p373 + 1, p370, p367, p371, p368
            end

            local v594 = p365[103](p372, p373)

            return if v594 >= 128 then 134 else 145, p374, p373, p370, p367, p371, v594
        end

        if p366 <= 84 then
            return 70, p374, p373 + 1, p370, p367, p371, p368
        end

        if p366 <= 85 then
            local v595 = p374[5]

            if p373 == 0 then
                return 158, v595, p373, p370, p367, p371, p368
            end

            return 55, p374, p373, nil, v595, p371, p368
        end

        local v596 = p365[103](p372, 2 + p373)

        return if v596 < 128 then 146 else 80, p374, p373, p370, p367, v596, p368
    end