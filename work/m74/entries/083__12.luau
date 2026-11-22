 bit32.lshift,
    [112] = function(p272, _, _, _, _) -- line: 3
        return function(_, p278) -- line: 3
            -- upvalues: p272 (copy)
            local v407 = p278[1]
            local v408 = p278[2]

            return function(p279, p280, p281) -- line: 3
                -- upvalues: v407 (copy), v408 (copy), p272 (copy)
                local n7 = 30
                local v410 = p279
                local v411 = p280
                local v412 = p281
                local v413, v414, v415, v416, v417, v418, v419, v420, v421
                local v409

                while true do
                    if not (n7 <= 14) then
                        if n7 <= 22 then
                            if n7 <= 18 then
                                if n7 <= 16 then
                                    if n7 <= 15 then
                                        v416 = p272[103](v418, v412)
                                        n7 = if v416 < 128 then 10 else 23
                                    else
                                        local v423 = p272[103](v418, v412 + 3)

                                        v415 = (v415 - 128) * 2097152 + (v416 - 128) + (v417 - 128) * 16384 + v423 % 128 * 128 + (v423 - v423 % 128) * 2097152
                                        n7 = 15
                                        v412 += 4
                                    end
                                elseif n7 <= 17 then
                                    n7 = if v416 < 128 then 9 else 25
                                else
                                    n7 = 17
                                    v416 = p272[103](v413, v414 + 1)
                                end
                            elseif n7 <= 20 then
                                if n7 <= 19 then
                                    v415 = (v415 - 128) * 16384 + (v416 - 128) + v417 * 128
                                    n7 = 15
                                    v412 += 3
                                else
                                    v411 = (v416 * v411 + v417) % 256
                                    n7 = 5
                                    p272[88](v418, v415, (p272[38](p272[103](v413, v414 + v415), v412, v411)))
                                end
                            elseif n7 <= 21 then
                                local v424 = v409[2]

                                v410[5] = p272[89](v410)

                                local v425, v426, v427 = p272:TP(v410, v418)

                                v415 = p272[103](v418, v427)
                                n7 = if v415 < 128 then 27 else 2
                                v409 = v424
                                v410 = v425
                                v411 = v426
                                v412 = v427
                            else
                                local v429 = p272[103](v418, v412)
                                local _ = v412 + 1

                                n7 = 14
                                p272[60](v413, v414 + v415, v429, v416)
                            end
                        elseif n7 <= 26 then
                            if n7 <= 24 then
                                if n7 <= 23 then
                                    v417 = p272[103](v418, v412 + 1)
                                    n7 = if v417 < 128 then 0 else 1
                                else
                                    n7 = 29
                                    v414 += 1
                                end
                            elseif n7 <= 25 then
                                v417 = p272[103](v413, v414 + 2)
                                n7 = if v417 < 128 then 26 else 6
                            else
                                v415 = (v415 - 128) * 16384 + (v416 - 128) + v417 * 128
                                n7 = 29
                                v414 += 3
                            end
                        elseif n7 <= 28 then
                            if n7 <= 27 then
                                n7 = 15
                                v412 += 1
                            else
                                v416 = (v416 - 128) * 16384 + (v417 - 128) + v419 * 128
                                n7 = 22
                                v412 += 3
                            end
                        elseif n7 <= 29 then
                            v411 = (v412 + v411) % 256
                            v418 = p272[69](v415)
                            v419 = v412 * 16843009
                            v420 = v415 - v415 % 4
                            n7 = 7
                            v409 = {
                                -4, 4,
                                nil,
                                v409,
                                v420 - 1 + 0
                            }
                            v416 = 21
                            v417 = 99
                        else
                            local v432 = v410[4][v411]
                            local v433 = v410[7]
                            local v434 = v432 + 1

                            v415 = p272[103](v433, v434)
                            n7 = if v415 < 128 then 24 else 18
                            v413 = v433
                            v414 = v434
                        end

                        continue
                    end

                    if n7 <= 6 then
                        if n7 <= 2 then
                            if n7 <= 0 then
                                v416 = (v416 - 128) * 128 + v417
                                n7 = 22
                                v412 += 2
                            elseif n7 <= 1 then
                                v419 = p272[103](v418, v412 + 2)
                                n7 = if v419 < 128 then 28 else 13
                            else
                                v416 = p272[103](v418, v412 + 1)
                                n7 = if v416 < 128 then 11 else 4
                            end
                        elseif n7 <= 4 then
                            if n7 <= 3 then
                                local v437 = p272[105]
                                local v438 = p272[92](v413, v414 + v421)
                                local v439 = v407[5][v407[4]][v411]

                                v437(v418, v421, (p272[38](v438, v439, v419)))
                                n7 = 7
                                v411 = v408[5][v408[4]][v411]
                            else
                                v417 = p272[103](v418, v412 + 2)
                                n7 = if v417 < 128 then 19 else 16
                            end
                        elseif n7 <= 5 then
                            local v441 = v409[1]
                            local v442 = v409[4]
                            local v443 = v409[3]
                            local v444 = v441 + v442
                            local v445 = v442 <= 0
                            local v446 = v443 <= v444
                            local v447 = v444 <= v443

                            if not v445 or not v446 then
                                v446 = not v445 and v447
                            end

                            v409[1] = v444

                            if v446 then
                                v415 = v444
                                n7 = 20
                            else
                                n7 = 21
                            end
                        else
                            local v448 = p272[103](v413, v414 + 3)

                            v415 = (v415 - 128) * 2097152 + (v416 - 128) + (v417 - 128) * 16384 + v448 % 128 * 128 + (v448 - v448 % 128) * 2097152
                            n7 = 29
                            v414 += 4
                        end

                        continue
                    end

                    if n7 <= 10 then
                        if n7 <= 8 then
                            if n7 <= 7 then
                                local v449 = v409[1]
                                local v450 = v409[2]
                                local v451 = v409[5]
                                local v452 = v449 + v450
                                local v453 = v450 <= 0
                                local v454 = v451 <= v452
                                local v455 = v452 <= v451

                                if not v453 or not v454 then
                                    v454 = not v453 and v455
                                end

                                v409[1] = v452

                                if v454 then
                                    v421 = v452
                                    n7 = 3
                                else
                                    n7 = 8
                                end
                            else
                                n7 = 12
                                v409 = v409[4]
                            end
                        elseif n7 <= 9 then
                            v415 = (v415 - 128) * 128 + v416
                            n7 = 29
                            v414 += 2
                        else
                            n7 = 22
                            v412 += 1
                        end

                        continue
                    end

                    if n7 <= 12 then
                        if n7 <= 11 then
                            v415 = (v415 - 128) * 128 + v416
                            n7 = 15
                            v412 += 2
                        else
                            local v456 = v415 - 1

                            n7 = 5
                            v409 = {
                                v420 - 1,
                                v409,
                                v456 + 0,
                                1,
                                nil
                            }
                        end

                        continue
                    end

                    if n7 <= 13 then
                        local v457 = p272[103](v418, v412 + 3)

                        v416 = (v416 - 128) * 2097152 + (v417 - 128) + (v419 - 128) * 16384 + v457 % 128 * 128 + (v457 - v457 % 128) * 2097152
                        n7 = 22
                        v412 += 4
                        continue
                    end

                    break
                end

                return v410, v411
            end
      