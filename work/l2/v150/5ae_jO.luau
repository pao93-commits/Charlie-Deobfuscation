function(v, R, g, t, o, N, y, Z, U, i, Q, f, D)  -- @2,44 - 2,500
  if (U <= 161) then
    if (U <= 160) then
      Z(y, R, (v[3](g, i, (v[18](N, (R + Q))))))
      local F, m = 2, (((D + (i * t))) % 256)
      v[63](y, F, (v[3](g, v[18](N, (F + Q)), m)))
      F = 3
      local y = ((((t * m) + D)) % 256)
      return 213, Q, g, N, F, y, v[63], (v[3](y, v[18](N, (Q + F)), g))
    else
      return 25, Q, g, (1 + N), R, i, Z, f
    end
  elseif
  if (U <= 162) then
    return (((247 ~= D)  and  18)  or  116), Q, g, N, R, i, Z, f
  else
    local y, U, D, F = v[18](t, (3 + Q)), (g - 128), (128 * ((o - 128))), (((N - 128)) * 16384)
    local v = (y * 2097152)
    y = (((U + F) + v) + D)
    return 44, (4 + Q), y, N, R, i, Z, f
  end
  end
