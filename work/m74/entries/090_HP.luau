function(p295, p296, p297, p298, p299, p300, p301, p302, p303) -- HP | line: 3
        if p302 <= 23 then
            local v467 = p295[103](p303, p298 + 2)

            return if v467 >= 128 then 42 else 33, p298, p296, v467
        end

        if p302 <= 24 then
            local v468 = p295[103](p303, 3 + p298)
            local v469 = (p296 - 128) * 2097152
            local v470 = p300 - 128
            local v471 = (p301 - 128) * 16384
            local v472 = v468 % 128 * 128
            local v473 = v469 + (v470 + ((v468 - v468 % 128) * 2097152 + v471)) + v472

            return 32, p298 + 4, v473, p299
        end

        local v474 = p297[3]
        local v475 = p297[5]
        local v476 = p297[4]
        local v477 = v474 + v475
        local v478 = v475 <= 0
        local v479 = v476 <= v477
        local v480 = v477 <= v476

        if not v478 or not v479 then
            v479 = not v478 and v480
        end

        p297[3] = v477

        if v479 then
            return 7, v477, p296, p299
        end

        return 17, p298, p296, p299
    end