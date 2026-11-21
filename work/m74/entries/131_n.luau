function(p525, p526, p527, p528, p529, p530, p531, p532, p533) -- n | line: 3
        if p527 <= 171 then
            local v683 = p525[103](p530, p526 + 2)

            return if v683 < 128 then 49 else 168, p530, p526, p532, v683
        end

        if not (p527 <= 172) then
            return 118, p530, p526, 1 + p532, p533
        end

        local v684 = p525[103](p530, 3 + p526)
        local v685 = (p528 - 128) * 2097152
        local v686 = p529 - 128
        local v687 = 16384 * (p531 - 128)
        local v688 = v684 % 128 * 128

        return 101, 2097152 * (v684 - v684 % 128) + v687 + v688 + (v685 + v686), p526 + 4, p532, p533
    end