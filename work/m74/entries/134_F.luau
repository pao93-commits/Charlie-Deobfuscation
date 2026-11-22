function(p535, p536, p537, p538, p539, p540, p541, p542, p543, p544, p545, p546) -- F | line: 3
        if p540 then
            if p537 <= 92 then
                local v718 = p535[103](p541, 1 + p543)

                return if v718 >= 128 then 56 else 117, p543, p544, v718, p536, p538
            end

            local v719 = p535[103](p541, p543)

            return if v719 < 128 then 84 else 116, p543, p544, v719, p536, p538
        end

        if p537 <= 94 then
            local v720 = p535[103](p541, 1 + p543)

            return if v720 >= 128 then 73 else 64, p543, p544, p545, p536, v720
        end

        if p537 <= 95 then
            local v721 = p535[103](p541, 3 + p543)
            local v722 = (p536 - 128) * 2097152
            local v723 = p546 - 128
            local v724 = (p542 - 128) * 16384
            local v725 = 128 * (v721 % 128)
            local v726 = (v721 - v721 % 128) * 2097152
            local v727 = v724 + v722 + (v725 + v723) + v726

            return 138, p543 + 4, p544, p545, v727, p538
        end

        local v728 = 128 * (p544 - 128) + p539

        return 10, p543 + 2, v728, p545, p536, p538
    end