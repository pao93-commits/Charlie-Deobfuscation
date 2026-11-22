function(p668, _, _, _, p672, _, _, _, _, p677, p678, p679, p680, _, _, p683, _, _) -- line: 3
        local v814 = p668[86]
        local v815 = p668[22]
        local _ = p668[127]
        local v816 = p668[54]
        local v817 = p668[19]
        local v818 = p668[82]
        local v819 = p668[52]
        local KP = p668.KP

        local function n(_) -- line: 3
            -- upvalues: p668 (copy), p672 (copy), p677 (copy), p678 (copy), p679 (copy), p680 (copy), p683 (copy), v814 (copy), v815 (copy), v816 (copy), v817 (copy), v818 (copy), v819 (copy), KP (copy)
            local function p(...) -- line: 3
                -- upvalues: p668 (copy), p672 (copy), p677 (copy), p678 (copy), p679 (copy), p680 (copy), p683 (copy), v814 (copy), v815 (copy), v816 (copy), v817 (copy), v818 (copy), v819 (copy), KP (copy)
                local v820 = v814(p678)
                local v821 = p683
                local v822, v823, v824, v825, v826 = v815(function(...) -- line: 3
                    -- upvalues: v820 (copy), v821 (ref), p672 (copy), p679 (copy), p680 (copy), v816 (copy), v817 (copy), v818 (copy)
                    while p680[v821] == 1 do
                        local v827 = p679[v821]
                        local v828 = p672[v821]

                        v816({ ... }, 1, v827 - 1, v828, v820)
                        v820[v828 + v827 - 1] = v817(v818(v827, ...))
                        v821 += 1
                    end

                    return false, false
                end, ...)

                if v822 then
                    if v823 then
                        if v824 then
                            return v820[v825](v819(v826, 1, v826.n))
                        end

                        return v820[v825](v819(v820, v825 + 1, v826))
                    end
                else
                    KP(p668, v823, v821, p677)
                end

                if (not v822 or v825) and v822 then
                    if v824 then
                        return v819(v825, 1, v825.n)
                    end

                    return v819(v820, v825, v826)
                end
            end

            return p
        end

        return n
    end