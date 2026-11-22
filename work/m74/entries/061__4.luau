 buffer.readstring,
    [43] = function(_, _, _, _) -- line: 3
        return function(_, p230) -- line: 3
            local v225 = p230[1]
            local v226 = p230[2]
            local v227 = p230[3]

            return function() -- line: 3
                -- upvalues: v225 (copy), v226 (copy), v227 (copy)
                local n3 = 0

                while n3 <= 0 do
                    v225[5][v225[4]] = true
                    v226[5][v226[4]] = v226[5][v226[4]] - v226[5][v226[4]] % 2 + 1
                    v227[5][v227[4]] = (364643 * v227[5][v227[4]] + 254025347) % 268435456
                    n3 = 1
                    v227[5][v227[4]] = (196195 * v227[5][v227[4]] + 250516579) % 268435456
                end
            end
      