function(p464, p465, p466, p467, p468, p469, p470, p471, p472, p473, p474, p475) -- D | line: 3
        if p465 then
            if p475 <= 15 then
                return 163, p473, 128 * (p474 - 128) + p470, p466 + 2, p469, p468, p472, p471
            end

            if p475 <= 16 then
                return 153, p473, p474, p470 + 1, p469, p468, p472, p471
            end

            return 83, p473[3], p474, p470, p469, p468, p472, p471
        end

        if p475 <= 18 then
            local v638 = p464[103](p467, 2 + p470)

            return if v638 < 128 then 129 else 95, p473, p474, p470, p469, v638, p472, p471
        end

        if p475 <= 19 then
            local v639 = p472 - 46318
            local v640 = p464[86](v639)
            local v641 = p464[86](v639)

            return 43, {
                p473,
                nil,
                v639 + 0,
                1, 0
            }, p474, p470, p469, p468, v640, v641
        end

        local v642 = p473[3]
        local v643 = p473[2]
        local v644 = p473[1]
        local v645 = v642 + v643
        local v646 = v643 <= 0
        local v647 = v644 <= v645
        local v648 = v645 <= v644

        if not v646 or not v647 then
            v647 = not v646 and v648
        end

        p473[3] = v645

        if v647 then
            return 160, p473, p474, p470, v645, p468, p472, p471
        end

        return 14, p473, p474, p470, p469, p468, p472, p471
    end