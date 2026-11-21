function(p118, p119, p120, p121, p122, p123, p124, p125, p126, p127) -- dP | line: 3
        if p125 <= 2 then
            local v95 = p124[3]

            p118.e = p122

            local e = p118.e
            local v96 = p118[57]
            local v97 = p118[103](e, v96)
            local v98 = 1 + v96
            local t2 = {}

            t2[6] = v97 ~= 0

            local v99 = p118[103](e, v98)

            return if v99 >= 128 then 20 else 6, v95, e, t2, v98, v99, p126
        end

        if p125 <= 3 then
            local v100 = 16384 * (p126 - 128) + (p123 - 128 + 128 * p121)

            return 41, p124, p127, p119, p122 + 3, p120, v100
        end

        local v101 = p124[4]
        local v102 = p124[2]
        local v103 = p124[1]
        local v104 = v101 + v102
        local v105 = v102 <= 0
        local v106 = v103 <= v104
        local v107 = v104 <= v103

        if not v105 or not v106 then
            v106 = not v105 and v107
        end

        p124[4] = v104

        if v106 then
            return 36, p124, p127, p119, p122, v104, p126
        end

        return 2, p124, p127, p119, p122, p120, p126
    end