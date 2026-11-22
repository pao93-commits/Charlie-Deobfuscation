function(p716, p717, p718, p719, p720, p721, p722, p723) -- q | line: 3
        if p720 <= 120 then
            if not (p720 <= 119) then
                return 68, p719 + 1, p722, p717
            end

            local v852 = (p717 - 128) * 16384
            local v853 = p718 - 128
            local v854 = 128 * p723 + v852 + v853

            return 21, 3 + p719, p722, v854
        end

        if p720 <= 121 then
            return 44, 1 + p719, p722, p717
        end

        if p720 <= 122 then
            local v855 = p716[103](p721, p719 + 1)

            return if v855 < 128 then 140 else 143, p719, v855, p717
        end

        return 10, p719 + 1, p722, p717
    end