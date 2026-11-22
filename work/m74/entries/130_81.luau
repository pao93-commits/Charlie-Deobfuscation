function(_, _, _, _) -- line: 3
        return function(_, p523, _) -- line: 3
            local v681 = p523[1]
            local v682 = p523[2]

            return function() -- line: 3
                -- upvalues: v681 (copy), v682 (copy)
                local n11 = 0

                while n11 <= 0 do
                    n11 = 1
                    v681[5][v681[4]](v682[5][v682[4]])
                end
            end
        end
    end