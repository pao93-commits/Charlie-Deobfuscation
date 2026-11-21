function(p288, p289, p290, p291, p292, p293) -- BP | line: 3
        if p291 <= 10 then
            if p291 <= 9 then
                return 1, p290 + 1, p292
            end

            local v466 = p288[103](p289, 2 + p293)

            return if v466 >= 128 then 26 else 34, p290, v466
        end

        if p291 <= 11 then
            return 17, p290 + 1, p292
        end

        return 25, p290, p292
    end