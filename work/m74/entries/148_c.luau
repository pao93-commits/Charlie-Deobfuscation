function(p586, p587, p588, p589, p590, p591, p592, p593, p594) -- c | line: 3
        if p588 <= 116 then
            local v747 = p586[103](p593, p590 + 1)

            return if v747 < 128 then 150 else 38, p590, p589, v747, p591
        end

        if p588 <= 117 then
            local v748 = p592 + (p589 - 128) * 128

            return 68, 2 + p590, v748, p587, p591
        end

        local v749 = p594[4]
        local v750 = p594[2]
        local v751 = p594[5]
        local v752 = v749 + v750
        local v753 = v750 <= 0
        local v754 = v751 <= v752
        local v755 = v752 <= v751

        if not v753 or not v754 then
            v754 = not v753 and v755
        end

        p594[4] = v752

        if v754 then
            return 157, p590, p589, p587, v752
        end

        return 91, p590, p589, p587, p591
    end