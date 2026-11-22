function(p765, p766, p767, p768, p769, p770, p771, p772, p773) -- a | line: 3
        if p773 <= 113 then
            local v1186 = p765[103](p766, p771 + 1)

            return if v1186 < 128 then 159 else 86, p771, p769, v1186, p772
        end

        if p773 <= 114 then
            local v1187 = p765[103](p766, p771 + 3)
            local v1188 = (p772 - 128) * 2097152
            local v1189 = p770 - 128
            local v1190 = 16384 * (p767 - 128) + (v1187 % 128 * 128 + (v1188 + ((v1187 - v1187 % 128) * 2097152 + v1189)))

            return 21, p771 + 4, p769, p768, v1190
        end

        local v1191 = p765[103](p766, p771)

        return if v1191 >= 128 then 113 else 33, p771, v1191, p768, p772
    end