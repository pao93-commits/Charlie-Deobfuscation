function(p326, p327, p328, p329) -- KP | line: 3
        local v553 = p326[9]
        local v554 = p326[13]
        local v555 = p326[47]
        local n8 = 3
        local v556 = p329
        local v557 = p328
        local v558

        while true do
            if n8 <= 3 then
                if n8 <= 1 then
                    if n8 <= 0 then
                        n8 = 6
                        v553(p327, 0)
                    else
                        n8 = 4
                        v558 = "?"
                    end
                else
                    n8 = if n8 <= 2 then if v554(p327, "[:][^%l%L]*(%d+)[\n:\r][^%a%A]*") then 5 else 0 elseif v555(p327) == "string" then 2 else 7
                end

                continue
            end

            if n8 <= 5 then
                if n8 <= 4 then
                    n8 = 6
                    v556(v557 .. v558 .. ": " .. p327, 0)
                else
                    local v559 = v556[v557]

                    if v559 then
                        v558 = v559
                        n8 = 4
                    else
                        n8 = 1
                    end

                    v556 = v553
                    v557 = "LPH:"
                end

                continue
            end

            if n8 <= 6 then
                break
            end

            n8 = 6
            v553(p327, 1)
        end
    end