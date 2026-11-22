= bit32.lrotate,
    [7] = function(_, _, _, _) -- line: 3
        return function(_, p503, _, _) -- line: 3
            local v660 = p503[1]
            local v661 = p503[2]
            local v662 = p503[3]
            local v663 = p503[4]
            local v664 = p503[5]

            return function() -- line: 3
                -- upvalues: v660 (copy), v661 (copy), v662 (copy), v663 (copy), v664 (copy)
                local n10 = 1

                while not (n10 <= 0) do
                    v660[5][v660[4]] = true

                    local _ = v661[5][v661[4]][nil]

                    v662[5][v662[4]](221499656, 4)
                    v663[5][v663[4]] = 37997708
                    n10 = 0
                    v664[5][v664[4]]()
                end
            end
      