function(p142, p143, p144, p145, p146, p147, p148, p149, p150) -- jP | line: 3
        if p149 <= 25 then
            local v115 = p148[5]

            if v115 then
                return 30, v115, p143, p147
            end

            return 19, p150, p143, p147
        end

        local v116 = p142[103](p146, p143 + 3)
        local v117 = (p147 - 128) * 2097152
        local v118 = p144 - 128
        local v119 = 16384 * (p145 - 128)
        local v120 = v117 + (128 * (v116 % 128) + (v118 + ((v116 - v116 % 128) * 2097152 + v119)))

        return 20, p150, p143 + 4, v120
    end