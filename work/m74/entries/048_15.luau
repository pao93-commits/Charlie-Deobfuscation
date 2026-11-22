function(p189, _, _) -- line: 3
        return function(_, p193, _) -- line: 3
            -- upvalues: p189 (copy)
            local v154 = p193[1]
            local v155 = p193[2]
            local v156 = p193[3]

            return function() -- line: 3
                -- upvalues: v154 (copy), v155 (copy), v156 (copy), p189 (copy)
                local n2 = 6
                local v157, v158, v159, v160, v161, v162, v163, v164, v165, v166, v167, v168, v169, v170

                while true do
                    if n2 <= 5 then
                        if n2 <= 2 then
                            if n2 <= 0 then
                                local v171 = p189[17](v160 + 1, 255)

                                v159 = p189[17](v161 + v165[v171], 255)

                                local v172 = v165[v159]
                                local v173 = v165[v171]

                                v165[v171] = v172
                                v165[v159] = v173
                                n2 = 5
                                v158 = 0
                                v160 = p189[120](v165[p189[17](v165[v171] + v165[v159], 255)], 0)
                                v161 = v171 + 1
                            elseif n2 <= 1 then
                                local v174 = v157[1]
                                local v175 = v157[3]
                                local v176 = v157[4]
                                local v177 = v174 + v175
                                local v178 = v175 <= 0
                                local v179 = v176 <= v177
                                local v180 = v177 <= v176

                                if not v178 or not v179 then
                                    v179 = not v178 and v180
                                end

                                v157[1] = v177

                                if v179 then
                                    v168 = v177
                                    n2 = 0
                                else
                                    n2 = 2
                                end
                            else
                                n2 = 7
                                v157 = v157[2]
                            end
                        elseif n2 <= 3 then
                            local v181 = v157[4]
                            local v182 = v157[1]
                            local v183 = v157[3]
                            local v184 = v181 + v182
                            local v185 = v182 <= 0
                            local v186 = v183 <= v184
                            local v187 = v184 <= v183

                            if not v185 or not v186 then
                                v186 = not v185 and v187
                            end

                            v157[4] = v184

                            if v186 then
                                v158 = v184
                                n2 = 8
                            else
                                n2 = 4
                            end
                        elseif n2 <= 4 then
                            n2 = 9
                            v157 = v157[2]
                        else
                            local v188 = p189[17](v161, 255)

                            v159 = p189[17](v159 + v165[v188], 255)

                            local v189 = v165[v159]
                            local v190 = v165[v188]

                            v165[v188] = v189
                            v165[v159] = v190
                            n2 = 10
                            v161 = p189[120](v165[p189[17](v165[v188] + v165[v159], 255)], 8)
                            v169 = p189[17](v188 + 1, 255)
                        end

                        continue
                    end

                    if n2 <= 8 then
                        if n2 <= 6 then
                            v162 = v154[5][v154[4]]
                            v163 = v155[5][v155[4]]
                            v164 = p189[62](v162) - v163
                            v165 = v156[5][v156[4]]
                            v166 = p189[69](v164)
                            v167 = v164 - v164 % 4
                            n2 = 1
                            v157 = {
                                -4,
                                v157,
                                4,
                                v167 - 1 + 0,
                                nil
                            }
                            v160 = 0
                            v161 = 0
                        elseif n2 <= 7 then
                            local v191 = v164 - 1
                            local v192 = v167 - 1

                            n2 = 3
                            v157 = {
                                1,
                                v157,
                                v191 + 0,
                                v192,
                                nil
                            }
                        else
                            v160 = p189[17](v160 + 1, 255)
                            v161 = p189[17](v161 + v165[v160], 255)

                            local v193 = v165[v161]
                            local v194 = v165[v160]

                            v165[v160] = v193
                            v165[v161] = v194

                            local v195 = v165[p189[17](v165[v160] + v165[v161], 255)]

                            n2 = 3
                            p189[88](v166, v158, (p189[38](p189[103](v162, v163 + v158), v195)))
                        end

                        continue
                    end

                    if n2 <= 9 then
                        break
                    end

                    if n2 <= 10 then
                        local v196 = p189[17](v159 + v165[v169], 255)
                        local v197 = v165[v196]
                        local v198 = v165[v169]

                        v165[v169] = v197
                        v165[v196] = v198
                        v159 = p189[120](v165[p189[17](v165[v169] + v165[v196], 255)], 16)
                        v169 = p189[17](v169 + 1, 255)
                        n2 = 11
                        v170 = v196 + v165[v169]
                    else
                        local v199 = p189[17](v170, 255)
                        local v200 = v165[v199]
                        local v201 = v165[v169]

                        v165[v169] = v200
                        v165[v199] = v201

                        local v202 = p189[84](v158, v160, v161, v159, (p189[120](v165[p189[17](v165[v169] + v165[v199], 255)], 24)))

                        v161 = v199
                        n2 = 1
                        p189[105](v166, v168, (p189[38](p189[92](v162, v163 + v168), v202)))
                        v158 = v169
                        v159 = v199
                        v160 = v169
                    end
                end

                return v166
            end
        end
    end