function(p28, p29, p30, p31, p32, p33, p34) -- rP | line: 3
        if p30 <= 7 then
            local v25 = (p29 + p31 * p34) % 256
            local v26 = (p31 * v25 + p29) % 256
            local v27 = (p29 + p31 * v26) % 256
            local v28 = (p29 + v27 * p31) % 256
            local v = p28.v
            local v29 = 256 * v26
            local v30 = v27 * 65536
            local v31 = 16777216 * v28

            v[p34] = v30 + v25 + (v29 + v31)
            p28.eP[p34] = v28

            return 25, p31, p33
        end

        if p30 <= 8 then
            local v32 = p32[3]
            local v33 = p32[5]
            local v34 = p32[1]
            local v35 = v32 + v33
            local v36 = v33 <= 0
            local v37 = v34 <= v35
            local v38 = v35 <= v34

            if not v36 or not v37 then
                v37 = not v36 and v38
            end

            p32[3] = v35

            if v37 then
                return 0, p31, v35
            end

            return 35, p31, p33
        end

        p28[57] = p31

        return 38, p28:QP(p29, p34, 233)(nil, p28.E), p33
    end