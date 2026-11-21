function(_, _, _, _, _) -- line: 3
        return function(_, p141) -- line: 3
            local v112 = p141[1]
            local v113 = p141[2]
            local v114 = p141[3]

            return function() -- line: 3
                -- upvalues: v112 (copy), v113 (copy), v114 (copy)
                local n1 = 1

                while not (n1 <= 0) do
                    v112[5][v112[4]] = true
                    v113[5][v113[4]] = v113[5][v113[4]] - v113[5][v113[4]] % 2 + 1
                    n1 = 0
                    v114[5][v114[4]] = (767919 * v114[5][v114[4]] + 105719507) % 268435456
                end
            end
        end
    end