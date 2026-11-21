function(p574, p575, p576, p577, p578, p579, p580, p581, p582, p583, p584, p585) -- YP | line: 3
        if p579 <= 18 then
            local v742 = 52200625 * (p578 - p580)
            local v743 = 85 * (p576 - 37)
            local v744 = (p577 - 37) * 7225 + (p584 - 37) * 614125 + (v742 + p582 + v743)

            p585[p575] = v744

            return 14, p583, v744, p584, p575
        end

        if p579 <= 19 then
            local v745 = p574[103](p583, p581 + 2)

            if v745 < 128 then
                return 37, v745, p578, p584, p575
            end

            return 27, p583, p578, p584, v745
        end

        local v746 = p574[103](p583, p581 + 1)

        return if v746 >= 128 then 34 else 29, p583, p578, v746, p575
    end