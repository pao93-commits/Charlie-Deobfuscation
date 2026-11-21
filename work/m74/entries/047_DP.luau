function(p183, p184, p185, p186, p187, p188) -- DP | line: 3
        if p186 <= 0 then
            local v152 = p183[103](p184, p187)

            return if v152 >= 128 then 28 else 21, p184, p187, v152
        end

        local v153 = 128 * (p185 - 128) + p184

        return 9, 2 + p187, v153, p188
    end