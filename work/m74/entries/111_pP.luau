function(p415, p416, p417, p418, p419, p420, p421, p422, p423, p424, p425, p426) -- pP | line: 3
        if not (p424 <= 20) then
            return 33, p425, p422, p415[89](p420), p421, p423, p426, p416, p417
        end

        local v627 = (p418 + p422) % 256
        local v628 = p415[69](p419)
        local v629 = p418 * 16843009
        local v630 = p419 - p419 % 4

        return 8, {
            nil,
            4,
            v630 - 1 + 0,
            -4,
            p425
        }, v627, p418, 241, 167, v628, v629, v630
    end