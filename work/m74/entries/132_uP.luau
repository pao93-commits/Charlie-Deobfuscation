function(p534, ...) -- uP | line: 3
        local v689, v690, v691, v692, v693, v694, v695, v696, v697, v698, v699, v700, v701 = p534:ZP()

        while true do
            if v689 then
                local v702, v703, v704, v705, v706, v707, v708, v709, v710, v711, v712, v713

                if v690 <= 20 then
                    v713 = v701
                    v704 = v694
                    v706 = v691
                    v707 = v693
                    v708 = v695
                    v709 = v696
                    v710 = v698

                    if v690 <= 9 then
                        v705 = v697

                        if v690 <= 4 then
                            if v690 <= 1 then
                                v702, v703, v704, v705 = p534:DP(v692, v695, v690, v694, v697)
                            else
                                v702, v706, v703, v707, v704, v708, v709 = p534:dP(v693, v695, v698, v694, v697, v691, v690, v696, v692)
                            end
                        elseif v690 <= 6 then
                            v703 = v692
                            v702, v704, v709 = p534:tP(v698, v694, v692, v696, v690, v697)
                        else
                            v702, v703, v709 = p534:rP(v693, v690, v692, v691, v696, v694)
                        end
                    elseif v690 <= 14 then
                        v702, v703, v704, v709, v705, v710 = p534:NP(v694, v697, v690, v692, v698, v696, v695)
                    elseif v690 <= 17 then
                        v702, v706, v703, v707, v704, v705 = p534:OP(v691, v692, v694, v697, v690, v693)
                    else
                        v702, v703, v708, v709, v705 = p534:YP(v697, v698, v699, v695, v690, v701, v694, v700, v692, v696, v693)
                    end

                    v711 = v699
                    v712 = v700
                elseif v690 <= 31 then
                    v705 = v697
                    v703 = v692
                    v706 = v691
                    v707 = v693
                    v708 = v695
                    v711 = v699
                    v712 = v700
                    v713 = v701

                    if v690 <= 25 then
                        if v690 <= 22 then
                            v702, v706, v703, v707, v704 = p534:zP(v693, v694, v691, v690, v692)
                        else
                            v702, v704, v708, v711 = p534:HP(v695, v691, v694, v699, v696, v697, v690, v692)
                        end

                        v709 = v696
                        v710 = v698
                    elseif v690 <= 28 then
                        v702, v703, v704, v709, v710 = p534:WP(v698, v692, v697, v695, v690, v694, v696)
                    else
                        v702, v704, v708, v709, v710, v711, v712, v713 = p534:XP(v698, v695, v699, v692, v694, v701, v690, v700, v696)
                    end
                elseif v690 <= 36 then
                    v713 = v701
                    v702, v706, v704, v708, v709, v705 = p534:yP(v698, v691, v696, v697, v690, v692, v694, v693, v699, v695)
                    v703 = v692
                    v707 = v693
                    v710 = v698
                    v711 = v699
                    v712 = v700
                elseif v690 <= 39 then
                    local v714, v715, v716, v717 = p534:lP(v692, v694, v690, v696, v695)

                    if v714 == 1 then
                        v713 = v701
                        v702 = v715
                        v706 = v691
                        v703 = v716
                        v707 = v693
                        v704 = v717
                        v708 = v695
                        v709 = v696
                        v705 = v697
                        v710 = v698
                        v711 = v699
                        v712 = v700
                    elseif v714 == 2 then
                        break
                    else
                        v713 = v701
                        v702 = v690
                        v706 = v691
                        v703 = v692
                        v707 = v693
                        v704 = v694
                        v708 = v695
                        v709 = v696
                        v705 = v697
                        v710 = v698
                        v711 = v699
                        v712 = v700
                    end
                else
                    v713 = v701
                    v702, v703, v704, v708, v705 = p534:GP(v693, v695, v696, v699, v692, v697, v698, v694, v690)
                    v706 = v691
                    v707 = v693
                    v709 = v696
                    v710 = v698
                    v711 = v699
                    v712 = v700
                end

                v690 = v702
                v691 = v706
                v692 = v703
                v693 = v707
                v694 = v704
                v695 = v708
                v696 = v709
                v697 = v705
                v698 = v710
                v699 = v711
                v700 = v712
                v701 = v713
                continue
            end

            return
        end

        return v692
    end