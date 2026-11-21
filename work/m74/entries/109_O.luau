function(p395, p396, p397, p398, p399, p400, p401, p402, p403, p404, p405) -- O | line: 3
        if p397 <= 39 then
            if p397 <= 37 then
                local v608 = 128 * (p400 - 128) + p399

                return 59, p404, 2 + p398, p402, p405, p396, v608
            end

            if p397 <= 38 then
                local v609 = p395[103](p403, p398 + 2)

                return if v609 < 128 then 109 else 9, p404, p398, p402, p405, v609, p400
            end

            local v610 = p395[103](p403, p398)

            return if v610 >= 128 then 94 else 16, p404, p398, p402, p405, v610, p400
        end

        if p397 <= 40 then
            return 173, p404[5], p401, p402, p405, p398, p400
        end

        if p397 <= 41 then
            local v611 = p395[103](p403, 1 + p398)

            return if v611 >= 128 then 46 else 124, p404, p398, v611, p405, p396, p400
        end

        local v612 = p395[103](p403, p398)

        return if v612 < 128 then 75 else 141, p404, p398, p402, v612, p396, p400
    end