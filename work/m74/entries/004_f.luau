function(p19, p20, p21, p22, p23, p24, p25, p26, p27) -- f | line: 3
        if p21 <= 132 then
            local v19 = p19[103](p25, 2 + p20)

            return if v19 < 128 then 108 else 89, p22, v19, p26, p24
        end

        if p21 <= 133 then
            local v20 = 16384 * (p26 - 128)
            local v21 = p24 - 128
            local v22 = 128 * p27
            local v23 = v21 + v20 + v22

            return 59, p22 + 3, p23, v23, p24
        end

        local v24 = p19[103](p25, 1 + p22)

        return if v24 < 128 then 37 else 11, p22, p23, p26, v24
    end