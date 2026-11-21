= buffer.writeu32,
    [21] = function(_, _, _, _) -- line: 3
        return function(_, p664, _, _, _) -- line: 3
            local v812 = p664[1]
            local v813 = p664[2]

            return function() -- line: 3
                -- upvalues: v812 (copy), v813 (copy)
                local n12 = 1

                while not (n12 <= 0) do
                    v812[5][v812[4]] = v812[5][v812[4]] - v812[5][v812[4]] % 2 + 1
                    v813[5][v813[4]] = (209241 * v813[5][v813[4]] + 15453201) % 268435456
                    n12 = 0
                    v813[5][v813[4]] = (880141 * v813[5][v813[4]] + 157062349) % 268435456
                end
            end
      