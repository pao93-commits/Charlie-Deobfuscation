function(p105, p106, p107, p108, p109, p110, p111, p112, p113, p114, p115, p116, p117) -- hP | line: 3
        if p110 <= 14 then
            if not (p110 <= 13) then
                return 2, p115[5], p106, p107, p114
            end

            local v88 = p105[105]
            local v89 = p105[92](p112, p116 + p113)

            v88(p108, p116, (p105[38](p105.v[p106], v89, p111)))

            return 8, p115, p105.eP[p106], p107, p114
        end

        if p110 <= 15 then
            local v90 = (p114 - 128) * 16384
            local v91 = p117 - 128
            local v92 = p109 * 128 + (v91 + v90)

            return 1, p115, p106, p107 + 3, v92
        end

        if p110 <= 16 then
            local v93 = (p109 + p106 * p117) % 256

            p105[88](p108, p114, (p105[38](p105[103](p112, p114 + p113), v93, p107)))

            return 18, p115, v93, p107, p114
        end

        local v94 = p105[103](p108, p107)
        local _ = 1 + p107

        p105[60](p112, p113 + p114, v94, p117)

        return 5, p115, p106, p107, p114
    end