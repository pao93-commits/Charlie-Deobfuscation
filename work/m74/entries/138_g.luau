function(p553, p554, p555, p556, p557, p558, p559, p560, p561, p562, p563, p564, p565) -- g | line: 3
        if p555 then
            if p564 <= 135 then
                local v732 = p559 + 128 * (p561 - 128)

                return 138, p556, p560 + 2, p563, v732, p559, p562, p558, p565
            end

            if p564 <= 136 then
                local v733 = p553[103](p557, p560 + 1)

                return if v733 < 128 then 22 else 50, p556, p560, v733, p561, p559, p562, p558, p565
            end

            local v734 = p553[103](p557, 1 + p560)

            return if v734 >= 128 then 69 else 100, p556, p560, p563, p561, p559, p562, p558, v734
        end

        if p564 <= 138 then
            local v735 = p553[92](p557, p560)
            local v736 = p560 + 4

            return 118, {
                nil,
                1,
                p556,
                0,
                v735 + 0
            }, v736, p563, p561, 1, {}, p558, p565
        end

        if p564 <= 139 then
            local v737 = p553[103](p557, p560)

            return if v737 >= 128 then 66 else 123, p556, p560, v737, p561, p559, p562, p558, p565
        end

        local v738 = p554 + (p558 - 128) * 128

        return 19, p556, 2 + p560, p563, p561, p559, p562, v738, p565
    end