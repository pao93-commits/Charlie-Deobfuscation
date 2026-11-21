function(p629, p630, p631, p632, p633, p634, p635, p636, p637, p638) -- XP | line: 3
        if p636 <= 29 then
            local v785 = p638 + (p631 - 128) * 128

            return 32, 2 + p634, v785, p638, p630, p632, p637, p635
        end

        if p636 <= 30 then
            local v786 = p631 % 256
            local v787 = (p631 - v786) / 256
            local v788 = v787 % 256
            local v789 = (v787 - v788) / 256
            local v790 = v789 % 256

            return 18, p634, v788, p638, v790, (v789 - v790) / 256, (v786 - 37) * 1, 37
        end

        local v791 = p629[103](p633, p634)

        return if v791 < 128 then 39 else 16, p634, 7, v791, p630, p632, p637, p635
    end