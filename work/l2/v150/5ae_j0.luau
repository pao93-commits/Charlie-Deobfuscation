function(v, R, g, t, o, N, y, Z, U)  -- @2,41539 - 2,42087
  if (g <= 5) then
    if (g <= 4) then
      local i, Q = v[88](y, U), v[18](y, (U + 4))
      local f = (i + (Q * 4294967296))
      local D = N[f]
      if not not D then
        return 6, R, Z, N, y, D, t, o
      else
        return 0, R, Z, N, y, i, Q, f
      end
    else
      local i, Q, f = R[1], R[3], R[2]
      local D, F = (i + Q), (Q <= 0)
      local i, Q, m = not F, (D >= f), (D <= f)
      f = ((F  and  Q)  or  (i  and  m))
      R[1] = D
      if f then
        return 4, R, Z, N, y, D, t, o
      else
        return 3, R, Z, N, y, U, t, o
      end
    end
  elseif
  if (g <= 6) then
    v[30](y, Z, U)
    return 5, R, (Z + 4), N, y, U, t, o
  else
    local g = v[17](v[60](v.iO, 5), v.lO, v.EO)
    local N, y, Z = v[92](g), (#g - 1), (5 + 0)
    return 5, {(0 - Z), (y + 0), Z, R, nil}, 0, {}, N, U, t, o
  end
  end
