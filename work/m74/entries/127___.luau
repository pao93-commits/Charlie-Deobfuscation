 = coroutine.status,
    EP = function(_, p507, p508) -- EP | line: 3
        local v665 = p508[5]
        local v666 = p508[2]
        local v667 = p508[4]
        local v668 = v665 + v666
        local v669 = v666 <= 0
        local v670 = v667 <= v668
        local v671 = v668 <= v667

        if not v669 or not v670 then
            v670 = not v669 and v671
        end

        p508[5] = v668

        if v670 then
            return 16, v668
        end

      