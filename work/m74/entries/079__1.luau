 table.pack,
    [14] = function(_, _, _, _, _) -- line: 3
        return function(_, p259) -- line: 3
            local v398 = p259[1]
            local v399 = p259[2]

            return function() -- line: 3
                -- upvalues: v398 (copy), v399 (copy)
                local n6 = 1

                while not (n6 <= 0) do
                    n6 = 0
                    v398[5][v398[4]](v399[5][v399[4]])
                end
            end
      