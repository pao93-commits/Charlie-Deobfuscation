function(p59, p60, p61, p62, p63, p64, p65, p66, p67, p68, p69) -- iP | line: 3
        if p61 <= 33 then
            p66[p65] = p62

            local v55, v56, v57 = p59:TP(p66, p64)
            local v58 = p59[103](p64, v57)

            return if v58 < 128 then 9 else 4, v55, v56, v57, p68, p69, v58
        end

        if p61 <= 34 then
            local v59 = (p60 - 128) * 16384 + (p63 - 128 + p67 * 128)

            return 20, p66, p65, p62, p68, 3 + p69, v59
        end

        local v60 = p66[4][p65]
        local v61 = p66[7]
        local v62 = v60 + 1
        local v63 = p59[103](v61, v62)

        return if v63 < 128 then 7 else 3, p66, p65, p62, v61, v62, v63
    end