return ((function(i, m, E, J, Q, y, p, g, D, M, o, L, c, R, e, U, v, V, f, G, d, N, Z, S)
	N, G, v, c, e, S, d, U, f, V, L, R, Z = function(...)
			return { n = E("#", ...), ... };
		end, function(i)
			local q, r = 1, i[1];
			while r do
				S[r], q = S[r] - 1, 1 + q;
				if S[r] == 0 then
					S[r], U[r] = nil, nil;
				end;
				r = i[q];
			end;
		end, function(q)
			for i = 1, #q, 1 do
				S[q[i]] = 1 + S[q[i]];
			end;
			if D then
				local m = D(true);
				local E = i(m);
				E.__index, E.__gc, E.__len = q, G, function()
						return 104460;
					end;
				return m;
			else
				return o({}, { __gc = G, __index = q, __len = function()
						return 104460;
					end });
			end;
		end, function()
			e = e + 1;
			S[e] = 1;
			return e;
		end, 0, {}, function(i, q, r)
			local m = v(q);
			local E = function(...)
					return Z(i, N(...), q, m, Q and Q(1) or r);
				end;
			if p then
				p(E, r);
			end;
			return E;
		end, {}, function(i, q, ...)
			if Q and i == Q then
				local i = ...;
				if i == nil or i == 1 then
					return q;
				end;
			end;
			return i(...);
		end, function(i, q, m)
			local E = v(q);
			local J = function(J, y, p, g, D)
					return Z(i, {
						J,
						y,
						p,
						g,
						D,
						n = 5,
					}, q, E, Q and Q(1) or m);
				end;
			if p then
				p(J, m);
			end;
			return J;
		end, function(i)
			S[i] = S[i] - 1;
			if S[i] == 0 then
				S[i], U[i] = nil, nil;
			end;
		end, function(i)
			return g(i, 1, i.n);
		end, function(i, E, Q, y, p)
			local g, D, M, o, e, v, G, d, Z, S, Y, F, s, I, C, z;
			while i do
				if 10980738.5 > i then
					if 6150590.5 > i then
						if i < 3551612.5 then
							Y = "print";
							z = p[Y];
							Y = nil;
							s = "small";
							Y = f(z, p, s);
							z, Y, s = nil, nil, nil;
							i = 13450328;
						elseif 4984314.5 > i then
							e, G = E[1], 2;
							v = e < G;
							G = nil;
							i = v and 13763154 or 15942883;
							v = nil;
						else
							v = c();
							G = V(4312525, { v }, p);
							U[v] = G;
							e = E;
							G = nil;
							z = 1;
							Y, G, o = z, "hunter2_mobile_infantry", {};
							z = nil;
							z = 5;
							s = z;
							z = nil;
							z = 1;
							d = z;
							z = nil;
							Y = m(Y) or J("\'for\' initial value must be a number");
							s = m(s) or J("\'for\' limit must be a number");
							d = m(d) or J("\'for\' step must be a number");
							z = 0;
							g = z > d;
							z = nil;
							z = Y - d;
							Y = nil;
							i = 14969064;
						end;
					else
						if 7578113 > i then
							Y = "print";
							z = p[Y];
							Y = nil;
							s = "big number";
							d = #G;
							Y = f(z, p, s, d);
							z, Y, s, d = nil, nil, nil, nil;
							i = 13450328;
						else
							s, g, d, z = nil, nil, nil, nil;
							Y = "print";
							z = p[Y];
							Y = nil;
							g = 1;
							d = o[g];
							s = "hello";
							g = nil;
							C = 5;
							g = o[C];
							C = nil;
							I = 10;
							C = U[v];
							D = N(f(C, p, I));
							C, I = nil, nil;
							Y = f(z, p, s, G, d, g, R(D));
							z, Y, s, d, g, D = nil, nil, nil, nil, nil, nil;
							s = 5;
							Y = o[s];
							s = nil;
							s = 100;
							z = Y > s;
							s, Y = nil, nil;
							i = z and 6645077 or 2790700;
							z = nil;
						end;
					end;
				else
					if i < 14816036.5 then
						if 13606741 > i then
							v = L(v);
							v = nil;
							G = nil;
							G = nil;
							o = nil;
							o = nil;
							i = nil;
							S = N();
						elseif 14213081.5 > i then
							i = nil;
							S = N(e);
						else
							C, Y = o, z;
							D = Y;
							Z = U[v];
							F = f(Z, p, Y);
							Z = nil;
							Z = 10;
							M = F * Z;
							Z, F = nil, nil;
							Z = 42;
							I = M + Z;
							Z, M = nil, nil;
							C[D] = I;
							C, D, I = nil, nil, nil;
							Y = nil;
							Y = nil;
							i = 14969064;
						end;
					else
						if 15455973.5 > i then
							C, z = not g, z + d;
							Y = z <= s;
							Y = C and Y;
							C = z >= s;
							C = g and C;
							Y = C or Y;
							C = nil;
							C = 14663009;
							i = Y and C;
							C, Y = nil, nil;
							Y = 8511149;
							i = i or Y;
							Y = nil;
						else
							G = U[Q[1]];
							Y = 1;
							z = e - Y;
							Y = nil;
							o = f(G, p, z);
							G, z = nil, nil;
							s = 2;
							G = U[Q[1]];
							Y = e - s;
							s = nil;
							z = f(G, p, Y);
							G, Y = nil, nil;
							v = o + z;
							z, o = nil, nil;
							S = N(v);
							v = nil;
							i = nil;
						end;
					end;
				end;
			end;
			i = #y;
			return R(S);
		end;
	return ((d(5656104, {}, y)))(R(M));
end))(getmetatable, tonumber, select, error, getfenv, getfenv and getfenv() or _ENV, setfenv, unpack or table.unpack, newproxy, { n = select("#", ...), ... }, setmetatable);