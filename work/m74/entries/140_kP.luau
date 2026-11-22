function(p566, p567, p568, p569, p570, p571, p572, p573) -- kP | line: 3
        if p573 <= 28 then
            if p573 <= 27 then
                local v739 = p566[103](p569, p570 + 2)

                return if v739 < 128 then 15 else 23, p572, p567, v739
            end

            local v740 = p566[103](p569, p570 + 1)

            return if v740 >= 128 then 6 else 31, p572, p567, v740
        end

        if p573 <= 29 then
            local v741 = (p567 - 128) * 128 + p571

            return 20, p572 + 2, v741, p568
        end

        return 33, p572, p567, p568
    end