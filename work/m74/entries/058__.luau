 = getfenv,
    Y = function(p212, p213, p214, p215) -- Y | line: 3
        if p213 <= 43 then
            local v212 = p214[5]
            local v213 = p214[4]
            local v214 = p214[3]
            local v215 = v212 + v213
            local v216 = v213 <= 0
            local v217 = v214 <= v215
            local v218 = v215 <= v214

            if not v216 or not v217 then
                v217 = not v216 and v218
            end

            p214[5] = v215

            if v217 then
                return 104, p214, v215
            end

            return 2, p214, p215
        end

        local v219 = p212[86](p215)

        return 166, {
            1,
            nil,
            p214,
            0,
            p215 + 0
      