function(p608, p609, p610, p611, p612, p613, p614, p615, p616) -- Z | line: 3
        if p615 <= 11 then
            if p615 <= 10 then
                local v768 = p609 - 46318
                local v769 = p608[86](v768)
                local v770 = p608[86](v768)

                return 87, {
                    nil,
                    v768 + 0,
                    p614,
                    0, 1
                }, p611, p616, v769, v770, p612
            end

            local v771 = p608[103](p613, p611 + 2)

            return if v771 < 128 then 133 else 131, p614, p611, p616, p609, p610, v771
        end

        if p615 <= 12 then
            return 35, p614, 1 + p611, p616, p609, p610, p612
        end

        if p615 <= 13 then
            return 85, p614, p616 + (p611 - 128) * 128, 2, p609, p610, p612
        end

        return 139, p614[4], p611, p616, p609, p610, p612
    end