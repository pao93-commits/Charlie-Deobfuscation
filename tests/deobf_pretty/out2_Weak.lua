return ((function(H, u, D, T, h, v, Z, z, y, A, J, G, c, W, i, b, E, C, K, Y, g, p, B, O, x)
	c, g, Y, C, p, i, x, W, G, O, K, B, b, E = function(H, w, q)
			local u = i(w);
			local D = function(...)
					return b(H, C(...), w, u, v and v(1) or q);
				end;
			if h then
				h(D, q);
			end;
			return D;
		end, function(H)
			local w, q = 1, H[1];
			while q do
				E[q], w = E[q] - 1, 1 + w;
				if E[q] == 0 then
					E[q], G[q] = nil, nil;
				end;
				q = H[w];
			end;
		end, function(H)
			E[H] = E[H] - 1;
			if 0 == E[H] then
				E[H], G[H] = nil, nil;
			end;
		end, function(...)
			return { n = D("#", ...), ... };
		end, function(H, w, ...)
			if v and H == v then
				local H = ...;
				if H == nil or H == 1 then
					return w;
				end;
			end;
			return H(...);
		end, function(H)
			for w = 1, #H, 1 do
				E[H[w]] = 1 + E[H[w]];
			end;
			if J then
				local w = J(true);
				local D = u(w);
				D.__index, D.__gc, D.__len = H, g, function()
						return -2353201;
					end;
				return w;
			else
				return y({}, { __gc = g, __index = H, __len = function()
						return -2353201;
					end });
			end;
		end, function(H, w, u)
			local D = i(w);
			local T = function(T, h, Z, z, y)
					return b(H, {
						T,
						h,
						Z,
						z,
						y,
						n = 5,
					}, w, D, v and v(1) or u);
				end;
			if h then
				h(T, u);
			end;
			return T;
		end, 0, {}, function(H)
			return A(H, 1, H.n);
		end, function()
			W = W + 1;
			E[W] = 1;
			return W;
		end, function(H, w, u)
			local D = i(w);
			local T = function(T)
					return b(H, { T, n = 1 }, w, D, v and v(1) or u);
				end;
			if h then
				h(T, u);
			end;
			return T;
		end, function(H, u, T, h, v)
			local y, A, J, W, i, b, E, g, r, n, t, Q, L, k, s, I, U, m, d, e, l, S, R;
			while H do
				if H > 8200343.5 then
					if H > 14097960.5 then
						if H > 15739939.5 then
							if H < 16321837.5 then
								m = G[T[1]];
								i = 1;
								I = L - i;
								i = nil;
								t = p(m, v, I);
								m, I = nil, nil;
								b = 2;
								m = G[T[1]];
								i = L - b;
								b = nil;
								I = p(m, v, i);
								m, i = nil, nil;
								e = t + I;
								I, t = nil, nil;
								r = C(e);
								e = nil;
								H = nil;
							else
								L, m = u[1], 2;
								e = L < m;
								m = nil;
								H = e and 1175400 or 16088779;
								e = nil;
							end;
						else
							if H < 14981541 then
								L = u[1];
								m = G[T[1]];
								e = m + L;
								m = nil;
								G[T[1]] = e;
								e = nil;
								m = G[T[2]];
								t = 1;
								e = m + t;
								t, m = nil, nil;
								G[T[2]] = e;
								e = nil;
								e = G[T[1]];
								r = C(e);
								e = nil;
								H = nil;
							elseif H < 15380444 then
								A = "print";
								y = v[A];
								A = nil;
								R = "compact";
								A = p(y, v, R);
								y, A, R = nil, nil, nil;
								H = 5373651;
							else
								e = K();
								L = u[1];
								G[e] = L;
								m = B(14593294, { e, T[1] }, v);
								r = C(m);
								m = nil;
								H = nil;
							end;
						end;
					else
						if H < 11972103.5 then
							if 9777375.5 > H then
								e = K();
								m = B(16554896, { e }, v);
								L = u;
								G[e] = m;
								m = nil;
								m = 0;
								t = K();
								G[t] = m;
								m = nil;
								i = 100;
								m = x(15391100, { t }, v);
								I = p(m, v, i);
								i = nil;
								b = 0;
								i = p(m, v, b);
								b = nil;
								s, n, J = "gamma", "alpha", "beta";
								d = "delta";
								b = {
										n,
										J,
										s,
										d,
									};
								n, J, s, d = nil, nil, nil, nil;
								s, n = "ipairs", "";
								J = v[s];
								s = nil;
								A = { p(J, v, b) };
								s, d, y = A[1], A[2], A[3];
								A, J = nil, nil;
								H = 6380174;
							elseif 11421301 > H then
								I, b, i, m = nil, nil, nil, nil;
								H = nil;
								r = C(e);
							else
								t, J = m, "sub";
								J = L[J];
								J = p(J, v, L, t, t);
								n = e .. J;
								J = nil;
								e = n;
								n = nil;
								t = nil;
								t = nil;
								H = 13582832;
							end;
						else
							if H < 12921976 then
								i, b = t(I, i);
								H = i and 4078681 or 6390081;
							elseif H < 13592729.5 then
								m, n = i + m, not b;
								t = I >= m;
								t = n and t;
								n = m >= I;
								n = b and n;
								t = n or t;
								n = nil;
								n = 11683087;
								H = t and n;
								n, t = nil, nil;
								t = 11159515;
								H = H or t;
								t = nil;
							else
								t, e = "ipairs", 0;
								m = v[t];
								L = C(D(1, O(u)));
								t = nil;
								b = { O(L) };
								n = { p(m, v, b) };
								i, t, I = n[3], n[1], n[2];
								n, m, b = nil, nil, nil;
								H = 12261120;
							end;
						end;
					end;
				else
					if H > 4353032 then
						if H < 5876912.5 then
							if 4642274 > H then
								L = u[1];
								m = #L;
								e = "";
								t = m;
								m = nil;
								m = 1;
								I = m;
								m = nil;
								m = -1;
								i = m;
								m = nil;
								t = z(t) or Z("\'for\' initial value must be a number");
								I = z(I) or Z("\'for\' limit must be a number");
								i = z(i) or Z("\'for\' step must be a number");
								m = 0;
								b = i < m;
								m = nil;
								m = t - i;
								t = nil;
								H = 13582832;
							elseif 5038844 > H then
								A = "print";
								y = v[A];
								A = nil;
								R = "large";
								g = #n;
								A = p(y, v, R, g);
								y, A, R, g = nil, nil, nil, nil;
								H = 5373651;
							else
								e = Y(e);
								e = nil;
								t = Y(t);
								t = nil;
								m = nil;
								m = nil;
								I = nil;
								I = nil;
								i = nil;
								i = nil;
								b = nil;
								b = nil;
								n = nil;
								n = nil;
								J = nil;
								J = nil;
								s = nil;
								s = nil;
								d = nil;
								d = nil;
								H = nil;
								r = C();
							end;
						else
							if H < 6385127.5 then
								y, A = s(d, y);
								H = y and 8005451 or 4061535;
							elseif 7197766 > H then
								t, I, i = nil, nil, nil;
								r = C(e);
								H = nil;
							else
								k = #b;
								J = y;
								l = J < k;
								U = H;
								k = nil;
								k = "-";
								W = l and k;
								U, l, k = nil, nil, nil;
								U = "";
								S = W or U;
								W, U = nil, nil;
								g = A .. S;
								S = nil;
								R = n .. g;
								g = nil;
								n = R;
								R = nil;
								J = nil;
								J = nil;
								A = nil;
								A = nil;
								H = 6380174;
							end;
						end;
					else
						if H < 3785679.5 then
							if H < 1425176 then
								H = nil;
								r = C(L);
							elseif 2592388 > H then
								y = d;
								k = G[e];
								Q = p(k, v, y);
								S, W = s, y;
								k = nil;
								k = 3;
								l = Q * k;
								k, Q = nil, nil;
								E = 2;
								Q = y * E;
								E = nil;
								k = p(J, v, y, Q);
								Q = nil;
								U = l + k;
								k, l = nil, nil;
								S[W] = U;
								S, W, U = nil, nil, nil;
								S = p(I, v, y);
								S = nil;
								W = G[e];
								U = C(p(W, v, y));
								W = nil;
								S = p(i, v, O(U));
								S, U = nil, nil;
								y = nil;
								y = nil;
								H = 3509824;
							else
								d = d + R;
								y, S = A >= d, not g;
								y = S and y;
								S = d >= A;
								S = g and S;
								y = S or y;
								S = nil;
								S = 1674952;
								H = y and S;
								S, y = nil, nil;
								y = 4125553;
								H = H or y;
								y = nil;
							end;
						else
							if 4070108 > H then
								s, d, y = nil, nil, nil;
								d = 1;
								y, s = d, {};
								J = c(13602627, {}, v);
								d = nil;
								d = 8;
								A = d;
								d = nil;
								d = 1;
								R = d;
								d = nil;
								y = z(y) or Z("\'for\' initial value must be a number");
								A = z(A) or Z("\'for\' limit must be a number");
								d = 0;
								R = z(R) or Z("\'for\' step must be a number");
								g = d > R;
								d = nil;
								d = y - R;
								y = nil;
								H = 3509824;
							elseif 4102117 > H then
								n = e + b;
								e, m = n, i;
								n = nil;
								m = nil;
								m = nil;
								b = nil;
								b = nil;
								H = 12261120;
							else
								A, g, R, d = nil, nil, nil, nil;
								A = "print";
								y = v[A];
								d = B(4580511, {}, v);
								A = nil;
								A = p(y, v, n);
								y, A = nil, nil;
								A = "print";
								y = v[A];
								A = nil;
								g = 0;
								R = p(I, v, g);
								g = nil;
								S = 0;
								g = p(i, v, S);
								S = nil;
								S = G[t];
								A = p(y, v, R, g, S);
								y, A, R, g, S = nil, nil, nil, nil, nil;
								A = "print";
								y = v[A];
								A = nil;
								g = 1;
								R = s[g];
								g = nil;
								S = 5;
								g = s[S];
								S = nil;
								W = 8;
								S = s[W];
								W = nil;
								A = p(y, v, R, g, S);
								y, A, R, g, S = nil, nil, nil, nil, nil;
								A = "print";
								y = v[A];
								A = nil;
								g = "devirtualize";
								R = p(d, v, g);
								g = nil;
								l, W, U, S, k = 4, 2, 3, 1, 5;
								g = C(p(J, v, S, W, U, l, k));
								S, W, U, l, k = nil, nil, nil, nil, nil;
								A = p(y, v, R, O(g));
								y, A, R, g = nil, nil, nil, nil;
								R = 8;
								A = s[R];
								R = nil;
								R = 200;
								y = A > R;
								R, A = nil, nil;
								H = y and 4704037 or 15369788;
								y = nil;
							end;
						end;
					end;
				end;
			end;
			H = #h;
			return O(r);
		end, {};
	return ((c(8395236, {}, H)))(O(T));
end))(getfenv and getfenv() or _ENV, getmetatable, select, { n = select("#", ...), ... }, setfenv, getfenv, error, tonumber, setmetatable, unpack or table.unpack, newproxy);