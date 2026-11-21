function(p95, p96, p97, p98, p99, p100, p101, p102, p103, p104) -- T | line: 3
        if p101 <= 72 then
            if p101 <= 70 then
                p97[p103] = p96

                return 87, p99, p102
            end

            if not (p101 <= 71) then
                return 97, p99 + 1, p102
            end

            return if p103 >= 128 then 25 else 167, p99, p102
        end

        if p101 <= 73 then
            local v85 = p95[103](p104, 2 + p99)

            return if v85 < 128 then 107 else 53, p99, v85
        end

        if p101 <= 74 then
            local v86 = p95[92](p104, p99)
            local v87 = 4 + p99

            p100[p98] = v86

            return 166, v87, p102
        end

        return 138, 1 + p99, p102
    end