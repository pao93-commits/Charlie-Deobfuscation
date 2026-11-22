function(p35, p36, p37, p38, p39, p40, p41, p42, p43, p44, p45) -- yP | line: 3
        if p40 <= 33 then
            if p40 <= 32 then
                local v39 = p45 - 96084
                local v40 = p35[86](v39)

                p43[4] = v40

                return 8, {
                    v39 + 0,
                    p37,
                    0,
                    nil,
                    1
                }, p42, v40, p38, p39
            end

            local v41 = (p39 - 128) * 16384
            local v42 = p36 - 128
            local v43 = 128 * p44 + v42 + v41

            return 12, p37, 3 + p42, p45, p38, v43
        end

        if p40 <= 34 then
            local v44 = p35[103](p41, p42 + 2)

            return if v44 >= 128 then 24 else 40, p37, p42, p45, p38, v44
        end

        if p40 <= 35 then
            return 31, p37[2], p42, p45, p38, p39
        end

        local v45 = p35[92](p42, p45)
        local v46 = p35[103](p42, p45 + 4)
        local v47 = 4294967296 * v46 + v45
        local v48 = p43[v47]

        if v48 then
            return 14, p37, p42, v48, p38, p39
        end

        return 30, p37, p42, v45, v46, v47
    end