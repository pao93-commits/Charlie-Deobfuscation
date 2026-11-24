function(v, R, g, t, o, N, y, Z, U, i, Q, f)  -- @2,28738 - 2,29140
  if (t <= 1) then
    if (t <= 0) then
      local D = (N % 256)
      local F = (((N - D)) / 256)
      local m = (F % 256)
      F = (((F - m)) / 256)
      local W = (F % 256)
      return 1, 1, i, Z, D, m, W, ((((((F - W)) / 256) - 39)) * 52200625)
    else
      local D = (614125 * ((g - 39)))
      local F = (((7225 * ((f - 39))) + ((((85 * ((R - 39))) + ((N - 39))) + D))) + Q)
      U[o] = F
      return 1, 6, i, Z, F, g, f, Q
    end
  elseif
  if (t <= 2) then
    return 2
  else
    local R = i[4]
    v.G = y
    local t = v.X:(v.G, v[90])
    return 1, 2, R, v[t[3]](v, nil, v.n, t), N, g, f, Q
  end
  end
