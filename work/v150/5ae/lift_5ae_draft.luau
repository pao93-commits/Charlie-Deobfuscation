-- deobfuscated from Luraph v15.0 payload VM trace (5ae reference)
-- executed path only; registers rendered as r<n>

-- [[pc 4225 mode 43]]
    u = 1
    E = --?AstExprTable
    P = 26
    Q(E, 1, (u - 1), P, L)
    L[((P + u) - 1)] = f(q(u, ...))
-- [[pc 4226 mode 43]]
    L[22] = L[63]
-- [[pc 4227 mode 43]]
    L[23] = L[28]
-- [[pc 4228 mode 43]]
    L[63] = L[57]
-- [[pc 4229 mode 43]]
    L[64] = L[107]
-- [[pc 4230 mode 43]]
    L[65] = L[38]
-- [[pc 4231 mode 43]]
    L[66] = L[84]
-- [[pc 4232 mode 43]]
    L[67] = L[88]
-- [[pc 4233 mode 43]]
    L[68] = L[39]
-- [[pc 4234 mode 43]]
    L[99] = 4179
-- [[pc 4235 mode 43]]
    -- pc := 6  (jump)
-- [[pc 7 mode 43]]
    -- pc := L[99] (dynamic)
-- [[pc 4180 mode 43]]
    L[69] = L[74]
-- [[pc 4181 mode 43]]
    L[20] = L[36]
-- [[pc 4182 mode 43]]
    L[43] = L[106]
-- [[pc 4183 mode 43]]
    L[9] = L[105]
-- [[pc 4184 mode 43]]
    L[70] = L[62]
-- [[pc 4185 mode 43]]
    L[99] = 4167
-- [[pc 4186 mode 43]]
    -- pc := 6  (jump)
-- [[pc 7 mode 43]]
    -- pc := L[99] (dynamic)
-- [[pc 4168 mode 43]]
    L[72] = L[41]
-- [[pc 4169 mode 43]]
    L[73] = L[44]
-- [[pc 4170 mode 43]]
    L[74] = L[1]
-- [[pc 4171 mode 43]]
    L[75] = L[103]
-- [[pc 4172 mode 43]]
    L[76] = L[32]
-- [[pc 4173 mode 43]]
    L[99] = 0
-- [[pc 4174 mode 43]]
    -- pc := 6  (jump)
-- [[pc 7 mode 43]]
    -- pc := L[99] (dynamic)
-- [[pc 1 mode 43]]
    L[77] = L[38]
-- [[pc 2 mode 43]]
    L[78] = L[83]
-- [[pc 3 mode 43]]
    L[79] = L[81]
-- [[pc 4 mode 43]]
    L[44] = L[39]
-- [[pc 5 mode 43]]
    L[80] = L[45]
-- [[pc 6 mode 43]]
    local q = 6
    if (o < 33) then
        if (o == 32) then
            L[15] = L[c[6]](L[4211])
        else
            -- ?stmt AstStatBlock
        end
    else
        if (o < 34) then
            u = Z[6]
            local a = X[6], O = R
            local n = a and (#a / 2) or 0
            local J = (n > 0) and --?AstExprTable, S = nil
            if J then
                S = _
                -- ?stmt AstStatFor
            else
                -- ?stmt AstStatBlock
            end
            P = v[u[3]](v, nil, J, u)
            b(P, G)
            L[4211] = P
            E = J
            _ = S
        else
            if (o ~= 35) then
                -- mode switch: h := 15
                -- pc := (4211 + 1) (dynamic)
                -- ?stmt AstStatBreak
            else
                -- ?stmt AstStatBlock
            end
        end
    end
-- [[pc 4212 mode 15]]
    L[81] = L[82]
-- [[pc 4213 mode 15]]
    L[13] = L[108]
-- [[pc 4214 mode 15]]
    L[11] = L[97]
-- [[pc 4215 mode 15]]
    u = 22
    E = 21
    P = --?AstExprTable
    Q(L, u, E, 1, P)
    L[21] = P
-- [[pc 4216 mode 15]]
    L[39] = 38
-- [[pc 4217 mode 15]]
    L[32] = L[93]
-- [[pc 4218 mode 15]]
    L[1] = L[95]
-- [[pc 4219 mode 15]]
    L[2] = L[57]
-- [[pc 4220 mode 15]]
    L[3] = L[56]
-- [[pc 4221 mode 15]]
    L[4] = L[108]
-- [[pc 4222 mode 15]]
    L[5] = L[55]
-- [[pc 4223 mode 15]]
    L[99] = 4202
-- [[pc 4224 mode 15]]
    -- pc := 4238  (jump)
-- [[pc 4239 mode 15]]
    -- pc := L[99] (dynamic)
-- [[pc 4203 mode 15]]
    L[6] = L[38]
-- [[pc 4204 mode 15]]
    L[7] = L[88]
-- [[pc 4205 mode 15]]
    L[10] = L[31]
-- [[pc 4206 mode 15]]
    L[40] = L[45]
-- [[pc 4207 mode 15]]
    L[41] = L[97]
-- [[pc 4208 mode 15]]
    L[82] = L[52]
-- [[pc 4209 mode 15]]
    if (o >= 60) then
        if (o < 70) then
            if (o >= 65) then
                if (o >= 67) then
                    if (o < 68) then
                        -- pc := L[c[4209]] (dynamic)
                    else
                        if (o == 69) then
                            L[c[4209]] = (L[v[4209]] Mod X[4209])
                        else
                            -- ?stmt AstStatBlock
                        end
                    end
                else
                    if (o == 66) then
                        u = v[4209]
                        E = c[4209]
                        P = m[4209]
                        s = (u < 2097152) and 7 or 14
                        T = y(u, (N(1, s) - 1))
                        B = Z(u, s)
                        local q = M, a = v:d0(P)
                        q[4209] = v:d0(((v:H0(2147483649, 4294967295) + v:H0(2147483648, a)) + ((v:H0(2147483648, 57) + v:H0(2147483647, (i((U(a, 57)))))))))
                        q = C
                        a = v:d0(E)
                        q[4209] = v:d0(((v:H0(2147483649, 4294967295) + v:H0(2147483648, a)) + ((v:H0(2147483648, 22) + v:H0(2147483647, (i((U(a, 22)))))))))
                        local a = V, O = v:d0(T), n = v:d0(u)
                        a[4209] = v:d0(((U(O, 81) + v:H0(1232880779, 4294967295)) + ((v:H0(3062086517, n) + v:H0(3062086517, (i(n)))))))
                        a = j
                        n = v:d0(B)
                        q = v:d0(E)
                        a[4209] = v:d0(((U(n, 99) + v:H0(80222685, 4294967295)) + ((v:H0(4214744611, q) + v:H0(4214744611, (i(q)))))))
                        -- pc adjust (Sub 1)
                    end
                end
            else
                if (o >= 62) then
                    if (o < 63) then
                        -- pc := (if L[m[4209]] then c[4209] else v[4209]) (dynamic)
                    else
                        if (o ~= 64) then
                            L[v[4209]] = (L[c[4209]] == L[m[4209]])
                        else
                            -- ?stmt AstStatBlock
                        end
                    end
                else
                    if (o == 61) then
                        L[c[4209]][L[v[4209]]] = L[m[4209]]
                    else
                        -- ?stmt AstStatBlock
                    end
                end
            end
        else
            if (o < 75) then
                if (o >= 72) then
                    if (o >= 73) then
                        if (o == 74) then
                            L[m[4209]]()
                        else
                            -- ?stmt AstStatBlock
                        end
                    else
                        -- ?stmt AstStatBlock
                    end
                else
                    if (o ~= 71) then
                        L[v[4209]] = U(L[m[4209]], L[c[4209]])
                    else
                        -- ?stmt AstStatBlock
                    end
                end
            else
                if (o < 78) then
                    if (o >= 76) then
                        if (o == 77) then
                            r = k[5]
                            w = k[7]
                            Y = k[6]
                            k = k[8]
                        else
                            -- ?stmt AstStatBlock
                        end
                    else
                        -- ?stmt AstStatBlock
                    end
                else
                    if (o < 79) then
                        L[c[4209]] = m[4209]
                    else
                        if (o == 80) then
                            u = R[v[4209]]
                            u[3][u[5]] = L[m[4209]]
                        else
                            -- ?stmt AstStatBlock
                        end
                    end
                end
            end
        end
    else
        if (o >= 50) then
            if (o >= 55) then
                if (o >= 57) then
                    if (o < 58) then
                        u = v[4209]
                        E = r()
                        P = nil
                        s = nil
                        if E then
                            L[(u + 1)] = P
                            L[(u + 2)] = s
                            -- pc := m[4209] (dynamic)
                        end
                    else
                        if (o ~= 59) then
                            L[m[4209]] = L[c[4209]]
                        else
                            -- ?stmt AstStatBlock
                        end
                    end
                else
                    if (o ~= 56) then
                        L[m[4209]][Z[4209]] = L[v[4209]]
                    else
                        -- ?stmt AstStatBlock
                    end
                end
            else
                if (o >= 52) then
                    if (o >= 53) then
                        if (o == 54) then
                            L[m[4209]](L[c[4209]])
                        else
                            -- ?stmt AstStatBlock
                        end
                    else
                        -- ?stmt AstStatBlock
                    end
                else
                    if (o ~= 51) then
                        L[c[4209]] = L[m[4209]][L[v[4209]]]
                    else
                        -- ?stmt AstStatBlock
                    end
                end
            end
        else
            if (o >= 45) then
                if (o >= 47) then
                    if (o >= 48) then
                        if (o == 49) then
                            L[v[4209]] = (X[4209] + Z[4209])
                        else
                            -- ?stmt AstStatBlock
                        end
                    else
                        -- ?stmt AstStatBlock
                    end
                else
                    if (o == 46) then
                        local q = g, a = m[4209], O = c[4209]
                        local n = q[1]
                        q = n[7]
                        local J = U(q[a], 163112689)
                        q[a] = J
                        q = n[6]
                        a = (J + 1)
                        J = W(q, a)
                        local S = nil, vB = nil
                        if (J < 128) then
                            S = J
                            vB = (a + 1)
                        else
                            -- ?stmt AstStatBlock
                        end
                        -- ?stmt AstStatFor
                        -- stream write M[4209] = 65
                        -- stream write C[4209] = 57
                        -- stream write V[4209] = 152
                        -- stream write j[4209] = 65
                    else
                        -- ?stmt AstStatBlock
                    end
                end
            else
                if (o >= 42) then
                    if (o < 43) then
                        L[m[4209]] = L[v[4209]](D(L[c[4209]], 1, L[c[4209]][F]))
                    else
                        if (o == 44) then
                            L[m[4209]] = (L[c[4209]] == v[4209])
                        else
                            -- ?stmt AstStatBlock
                        end
                    end
                else
                    if (o == 41) then
                        L[m[4209]] = v[c[4209]]
                    else
                        -- ?stmt AstStatBlock
                    end
                end
            end
        end
    end
-- [[pc 4210 mode 15]]
    L[99] = 11
-- [[pc 4211 mode 15]]
    -- pc := 4238  (jump)
-- [[pc 4239 mode 15]]
    -- pc := L[99] (dynamic)
-- [[pc 12 mode 15]]
    L[16] = L[109]
-- [[pc 13 mode 15]]
    L[19] = L[96]
-- [[pc 14 mode 15]]
    L[17] = L[84]
-- [[pc 15 mode 15]]
    L[18] = L[48]
-- [[pc 16 mode 15]]
    L[14] = L[15]
-- [[pc 17 mode 15]]
    L[15] = L[94]
-- [[pc 18 mode 15]]
    L[62] = L[93]
-- [[pc 19 mode 15]]
    if (o >= 60) then
        if (o < 70) then
            if (o >= 65) then
                if (o >= 67) then
                    if (o < 68) then
                        -- pc := L[c[19]] (dynamic)
                    else
                        if (o == 69) then
                            L[c[19]] = (L[v[19]] Mod X[19])
                        else
                            -- ?stmt AstStatBlock
                        end
                    end
                else
                    if (o == 66) then
                        u = v[19]
                        E = c[19]
                        P = m[19]
                        s = (u < 2097152) and 7 or 14
                        T = y(u, (N(1, s) - 1))
                        B = Z(u, s)
                        local q = M, a = v:d0(P)
                        q[19] = v:d0(((v:H0(2147483649, 4294967295) + v:H0(2147483648, a)) + ((v:H0(2147483648, 57) + v:H0(2147483647, (i((U(a, 57)))))))))
                        q = C
                        a = v:d0(E)
                        q[19] = v:d0(((v:H0(2147483649, 4294967295) + v:H0(2147483648, a)) + ((v:H0(2147483648, 22) + v:H0(2147483647, (i((U(a, 22)))))))))
                        local a = V, O = v:d0(T), n = v:d0(u)
                        a[19] = v:d0(((U(O, 81) + v:H0(1232880779, 4294967295)) + ((v:H0(3062086517, n) + v:H0(3062086517, (i(n)))))))
                        a = j
                        n = v:d0(B)
                        q = v:d0(E)
                        a[19] = v:d0(((U(n, 99) + v:H0(80222685, 4294967295)) + ((v:H0(4214744611, q) + v:H0(4214744611, (i(q)))))))
                        -- pc adjust (Sub 1)
                    end
                end
            else
                if (o >= 62) then
                    if (o < 63) then
                        -- pc := (if L[m[19]] then c[19] else v[19]) (dynamic)
                    else
                        if (o ~= 64) then
                            L[v[19]] = (L[c[19]] == L[m[19]])
                        else
                            -- ?stmt AstStatBlock
                        end
                    end
                else
                    if (o == 61) then
                        L[c[19]][L[v[19]]] = L[m[19]]
                    else
                        -- ?stmt AstStatBlock
                    end
                end
            end
        else
            if (o < 75) then
                if (o >= 72) then
                    if (o >= 73) then
                        if (o == 74) then
                            L[m[19]]()
                        else
                            -- ?stmt AstStatBlock
                        end
                    else
                        -- ?stmt AstStatBlock
                    end
                else
                    if (o ~= 71) then
                        L[v[19]] = U(L[m[19]], L[c[19]])
                    else
                        -- ?stmt AstStatBlock
                    end
                end
            else
                if (o < 78) then
                    if (o >= 76) then
                        if (o == 77) then
                            r = k[5]
                            w = k[7]
                            Y = k[6]
                            k = k[8]
                        else
                            -- ?stmt AstStatBlock
                        end
                    else
                        -- ?stmt AstStatBlock
                    end
                else
                    if (o < 79) then
                        L[c[19]] = m[19]
                    else
                        if (o == 80) then
                            u = R[v[19]]
                            u[3][u[5]] = L[m[19]]
                        else
                            -- ?stmt AstStatBlock
                        end
                    end
                end
            end
        end
    else
        if (o >= 50) then
            if (o >= 55) then
                if (o >= 57) then
                    if (o < 58) then
                        u = v[19]
                        E = r()
                        P = nil
                        s = nil
                        if E then
                            L[(u + 1)] = P
                            L[(u + 2)] = s
                            -- pc := m[19] (dynamic)
                        end
                    else
                        if (o ~= 59) then
                            L[m[19]] = L[c[19]]
                        else
                            -- ?stmt AstStatBlock
                        end
                    end
                else
                    if (o ~= 56) then
                        L[m[19]][Z[19]] = L[v[19]]
                    else
                        -- ?stmt AstStatBlock
                    end
                end
            else
                if (o >= 52) then
                    if (o >= 53) then
                        if (o == 54) then
                            L[m[19]](L[c[19]])
                        else
                            -- ?stmt AstStatBlock
                        end
                    else
                        -- ?stmt AstStatBlock
                    end
                else
                    if (o ~= 51) then
                        L[c[19]] = L[m[19]][L[v[19]]]
                    else
                        -- ?stmt AstStatBlock
                    end
                end
            end
        else
            if (o >= 45) then
                if (o >= 47) then
                    if (o >= 48) then
                        if (o == 49) then
                            L[v[19]] = (X[19] + Z[19])
                        else
                            -- ?stmt AstStatBlock
                        end
                    else
                        -- ?stmt AstStatBlock
                    end
                else
                    if (o == 46) then
                        local q = g, a = m[19], O = c[19]
                        local n = q[1]
                        q = n[7]
                        local J = U(q[a], 163112689)
                        q[a] = J
                        q = n[6]
                        a = (J + 1)
                        J = W(q, a)
                        local S = nil, vB = nil
                        if (J < 128) then
                            S = J
                            vB = (a + 1)
                        else
                            -- ?stmt AstStatBlock
                        end
                        -- ?stmt AstStatFor
                        -- stream write M[19] = 65
                        -- stream write C[19] = 57
                        -- stream write V[19] = 152
                        -- stream write j[19] = 65
                    else
                        -- ?stmt AstStatBlock
                    end
                end
            else
                if (o >= 42) then
                    if (o < 43) then
                        L[m[19]] = L[v[19]](D(L[c[19]], 1, L[c[19]][F]))
                    else
                        if (o == 44) then
                            L[m[19]] = (L[c[19]] == v[19])
                        else
                            -- ?stmt AstStatBlock
                        end
                    end
                else
                    if (o == 41) then
                        L[m[19]] = v[c[19]]
                    else
                        -- ?stmt AstStatBlock
                    end
                end
            end
        end
    end
-- [[pc 20 mode 15]]
    -- mode switch: h := M[q]
    -- pc := (V[q] + 1) (dynamic)
    -- ?stmt AstStatBreak
-- [[pc 4167 mode 40]]
    -- op None: no arm
-- [[pc 1996 mode 40]]
    -- op None: no arm
-- [[pc 1997 mode 40]]
    -- op None: no arm
-- [[pc 1998 mode 40]]
    -- op None: no arm
-- [[pc 1999 mode 40]]
    -- op None: no arm
-- [[pc 2000 mode 40]]
    -- op None: no arm
-- [[pc 4191 mode 40]]
    -- op None: no arm
-- [[pc 4192 mode 40]]
    -- op None: no arm
-- [[pc 4193 mode 40]]
    -- op None: no arm
-- [[pc 4194 mode 40]]
    -- op None: no arm
-- [[pc 4195 mode 40]]
    -- op None: no arm
-- [[pc 4196 mode 40]]
    -- op None: no arm
-- [[pc 4197 mode 40]]
    -- op None: no arm
-- [[pc 4198 mode 40]]
    -- op None: no arm
-- [[pc 4199 mode 40]]
    -- op None: no arm
-- [[pc 4200 mode 40]]
    -- op None: no arm
-- [[pc 4201 mode 40]]
    -- op None: no arm
-- [[pc 3069 mode 40]]
    -- op None: no arm
-- [[pc 4159 mode 40]]
    -- op None: no arm
-- [[pc 1992 mode 40]]
    -- op None: no arm
-- [[pc 1993 mode 40]]
    -- op None: no arm
-- [[pc 1994 mode 40]]
    -- op None: no arm
-- [[pc 1995 mode 40]]
    -- op None: no arm
-- [[pc 4191 mode 40]]
    -- op None: no arm
-- [[pc 4192 mode 40]]
    -- op None: no arm
-- [[pc 4193 mode 40]]
    -- op None: no arm
-- [[pc 4194 mode 40]]
    -- op None: no arm
-- [[pc 4195 mode 40]]
    -- op None: no arm
-- [[pc 4196 mode 40]]
    -- op None: no arm
-- [[pc 4197 mode 40]]
    -- op None: no arm
-- [[pc 4198 mode 40]]
    -- op None: no arm
-- [[pc 4199 mode 40]]
    -- op None: no arm
-- [[pc 4200 mode 40]]
    -- op None: no arm
-- [[pc 4201 mode 40]]
    -- op None: no arm
-- [[pc 2001 mode 40]]
    -- op None: no arm
-- [[pc 2002 mode 40]]
    -- op None: no arm
-- [[pc 2003 mode 40]]
    -- op None: no arm
-- [[pc 4191 mode 40]]
    -- op None: no arm
-- [[pc 4192 mode 40]]
    -- op None: no arm
-- [[pc 4193 mode 40]]
    -- op None: no arm
-- [[pc 4194 mode 40]]
    -- op None: no arm
-- [[pc 4195 mode 40]]
    -- op None: no arm
-- [[pc 4196 mode 40]]
    -- op None: no arm
-- [[pc 4197 mode 40]]
    -- op None: no arm
-- [[pc 4198 mode 40]]
    -- op None: no arm
-- [[pc 4199 mode 40]]
    -- op None: no arm
-- [[pc 4200 mode 40]]
    -- op None: no arm
-- [[pc 4201 mode 40]]
    -- op None: no arm
-- [[pc 2458 mode 40]]
    -- op None: no arm
-- [[pc 2459 mode 40]]
    -- op None: no arm
-- [[pc 2460 mode 40]]
    -- op None: no arm
-- [[pc 4191 mode 40]]
    -- op None: no arm
-- [[pc 4192 mode 40]]
    -- op None: no arm
-- [[pc 4193 mode 40]]
    -- op None: no arm
-- [[pc 4194 mode 40]]
    -- op None: no arm
-- [[pc 4195 mode 40]]
    -- op None: no arm
-- [[pc 4196 mode 40]]
    -- op None: no arm
-- [[pc 4197 mode 40]]
    -- op None: no arm
-- [[pc 4198 mode 40]]
    -- op None: no arm
-- [[pc 4199 mode 40]]
    -- op None: no arm
-- [[pc 4200 mode 40]]
    -- op None: no arm
-- [[pc 4201 mode 40]]
    -- op None: no arm
-- [[pc 2018 mode 40]]
    -- op None: no arm
-- [[pc 2019 mode 40]]
    -- op None: no arm
-- [[pc 2020 mode 40]]
    -- op None: no arm
-- [[pc 4191 mode 40]]
    -- op None: no arm
-- [[pc 4192 mode 40]]
    -- op None: no arm
-- [[pc 4193 mode 40]]
    -- op None: no arm
-- [[pc 4194 mode 40]]
    -- op None: no arm
-- [[pc 4195 mode 40]]
    -- op None: no arm
-- [[pc 4196 mode 40]]
    -- op None: no arm
-- [[pc 4197 mode 40]]
    -- op None: no arm
-- [[pc 4198 mode 40]]
    -- op None: no arm
-- [[pc 4199 mode 40]]
    -- op None: no arm
-- [[pc 4200 mode 40]]
    -- op None: no arm
-- [[pc 4201 mode 40]]
    -- op None: no arm
-- [[pc 2027 mode 40]]
    -- op None: no arm
-- [[pc 2326 mode 40]]
    -- op None: no arm
-- [[pc 2327 mode 40]]
    -- op None: no arm
-- [[pc 2328 mode 40]]
    -- op None: no arm
-- [[pc 2329 mode 40]]
    -- op None: no arm
-- [[pc 2330 mode 40]]
    -- op None: no arm
-- [[pc 2331 mode 40]]
    -- op None: no arm
-- [[pc 2332 mode 40]]
    -- op None: no arm
-- [[pc 2333 mode 40]]
    -- op None: no arm
-- [[pc 2334 mode 40]]
    -- op None: no arm
-- [[pc 2335 mode 40]]
    -- op None: no arm
-- [[pc 2434 mode 40]]
    -- op None: no arm
-- [[pc 2435 mode 40]]
    -- op None: no arm
-- [[pc 2436 mode 40]]
    -- op None: no arm
-- [[pc 2437 mode 40]]
    -- op None: no arm
-- [[pc 2438 mode 40]]
    -- op None: no arm
-- [[pc 2439 mode 40]]
    -- op None: no arm
-- [[pc 2440 mode 40]]
    -- op None: no arm
-- [[pc 2441 mode 40]]
    -- op None: no arm
-- [[pc 2442 mode 40]]
    -- op None: no arm
-- [[pc 2443 mode 40]]
    -- op None: no arm
-- [[pc 2444 mode 40]]
    -- op None: no arm
-- [[pc 2445 mode 40]]
    -- op None: no arm
-- [[pc 2446 mode 40]]
    -- op None: no arm
-- [[pc 2447 mode 40]]
    -- op None: no arm
-- [[pc 2448 mode 40]]
    -- op None: no arm
-- [[pc 2449 mode 40]]
    -- op None: no arm
-- [[pc 2450 mode 40]]
    -- op None: no arm
-- [[pc 2451 mode 40]]
    -- op None: no arm
-- [[pc 2452 mode 40]]
    -- op None: no arm
-- [[pc 2453 mode 40]]
    -- op None: no arm
-- [[pc 2454 mode 40]]
    -- op None: no arm
-- [[pc 2455 mode 40]]
    -- op None: no arm
-- [[pc 2336 mode 40]]
    -- op None: no arm
-- [[pc 2337 mode 40]]
    -- op None: no arm
-- [[pc 4191 mode 40]]
    -- op None: no arm
-- [[pc 4192 mode 40]]
    -- op None: no arm
-- [[pc 4193 mode 40]]
    -- op None: no arm
-- [[pc 4194 mode 40]]
    -- op None: no arm
-- [[pc 4195 mode 40]]
    -- op None: no arm
-- [[pc 4196 mode 40]]
    -- op None: no arm
-- [[pc 4197 mode 40]]
    -- op None: no arm
-- [[pc 4198 mode 40]]
    -- op None: no arm
-- [[pc 4199 mode 40]]
    -- op None: no arm
-- [[pc 4200 mode 40]]
    -- op None: no arm
-- [[pc 4201 mode 40]]
    -- op None: no arm
-- [[pc 2434 mode 40]]
    -- op None: no arm
-- [[pc 2435 mode 40]]
    -- op None: no arm
-- [[pc 2436 mode 40]]
    -- op None: no arm
-- [[pc 2437 mode 40]]
    -- op None: no arm
-- [[pc 2438 mode 40]]
    -- op None: no arm
-- [[pc 2439 mode 40]]
    -- op None: no arm
-- [[pc 2442 mode 40]]
    -- op None: no arm
-- [[pc 2443 mode 40]]
    -- op None: no arm
-- [[pc 2444 mode 40]]
    -- op None: no arm
-- [[pc 2445 mode 40]]
    -- op None: no arm
-- [[pc 2446 mode 40]]
    -- op None: no arm
-- [[pc 2447 mode 40]]
    -- op None: no arm
-- [[pc 2448 mode 40]]
    -- op None: no arm
-- [[pc 2449 mode 40]]
    -- op None: no arm
-- [[pc 2450 mode 40]]
    -- op None: no arm
-- [[pc 2451 mode 40]]
    -- op None: no arm
-- [[pc 2452 mode 40]]
    -- op None: no arm
-- [[pc 2453 mode 40]]
    -- op None: no arm
-- [[pc 2454 mode 40]]
    -- op None: no arm
-- [[pc 2455 mode 40]]
    -- op None: no arm
-- [[pc 2440 mode 40]]
    -- op None: no arm
-- [[pc 2441 mode 40]]
    -- op None: no arm
-- [[pc 4191 mode 40]]
    -- op None: no arm
-- [[pc 4192 mode 40]]
    -- op None: no arm
-- [[pc 4193 mode 40]]
    -- op None: no arm
-- [[pc 4194 mode 40]]
    -- op None: no arm
-- [[pc 4195 mode 40]]
    -- op None: no arm
-- [[pc 4196 mode 40]]
    -- op None: no arm
-- [[pc 4197 mode 40]]
    -- op None: no arm
-- [[pc 4198 mode 40]]
    -- op None: no arm
-- [[pc 4199 mode 40]]
    -- op None: no arm
-- [[pc 4200 mode 40]]
    -- op None: no arm
-- [[pc 4201 mode 40]]
    -- op None: no arm
-- [[pc 2446 mode 40]]
    -- op None: no arm
-- [[pc 2447 mode 40]]
    -- op None: no arm
-- [[pc 2448 mode 40]]
    -- op None: no arm
-- [[pc 2449 mode 40]]
    -- op None: no arm
-- [[pc 2450 mode 40]]
    -- op None: no arm
-- [[pc 2451 mode 40]]
    -- op None: no arm
-- [[pc 2452 mode 40]]
    -- op None: no arm
-- [[pc 2453 mode 40]]
    -- op None: no arm

-- unrendered node types: {}
