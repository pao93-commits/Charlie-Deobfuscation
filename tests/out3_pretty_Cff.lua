return ((function(b, u, d, p, S, T, o, a, W, c, r, U, q, N, I, H, X, k, s, Y, Z, f, i, L, n, g, h)
	N, k, f, h, g, q, i, Y, Z, X, I, s, n, H, U, L = function(...)
			return { n = o("#", ...), ... };
		end, function(y, b, ...)
			if T and y == T then
				local y = ...;
				if y == nil or y == 1 then
					return b;
				end;
			end;
			return y(...);
		end, function(b)
			for y = 1, #b, 1 do
				X[b[y]] = X[b[y]] + 1;
			end;
			if a then
				local u = a(true);
				local d = p(u);
				d.__index, d.__gc, d.__len = b, h, function()
						return 2767153;
					end;
				return u;
			else
				return W({}, { __gc = h, __index = b, __len = function()
						return 2767153;
					end });
			end;
		end, function(y)
			local b, u = 1, y[1];
			while u do
				X[u], b = X[u] - 1, b + 1;
				if 0 == X[u] then
					X[u], I[u] = nil, nil;
				end;
				u = y[b];
			end;
		end, function(y)
			X[y] = X[y] - 1;
			if 0 == X[y] then
				X[y], I[y] = nil, nil;
			end;
		end, 0, function(y, u, d)
			local p = f(u);
			local S = function(...)
					return H(y, N(...), u, p, T and T(1) or d);
				end;
			if b then
				b(S, d);
			end;
			return S;
		end, function()
			q = 1 + q;
			X[q] = 1;
			return q;
		end, function(u, d, p)
			local S = f(d);
			local o = function(b, o, a, W, c, r)
					return H(u, {
						b,
						o,
						a,
						W,
						c,
						r,
						n = 6,
					}, d, S, T and T(1) or p);
				end;
			if b then
				b(o, p);
			end;
			return o;
		end, {}, {}, function(u, d, p)
			local S = f(d);
			local o = function(b, o, a, W)
					return H(u, {
						b,
						o,
						a,
						W,
						n = 4,
					}, d, S, T and T(1) or p);
				end;
			if b then
				b(o, p);
			end;
			return o;
		end, function(u, d, p)
			local S = f(d);
			local o = function(b)
					return H(u, { b, n = 1 }, d, S, T and T(1) or p);
				end;
			if b then
				b(o, p);
			end;
			return o;
		end, function(b, d, p, T, a)
			local W, c, r, q, H, X, f, h, m, x, R, A, P, C, j, z, J, l, t, e, w, K, M, O, V, G, v, B, E, Q, F, D, yS, bS, uS, dS;
			while b do
				if b > 10352277.5 then
					if b > 13894259.5 then
						if 15303695 > b then
							if b < 14760469.5 then
								if 14444072.5 > b then
									b = 7593745;
								elseif 14567997 > b then
									H = w;
									r = e % w;
									w = r;
									r = nil;
									r = H;
									e = r;
									r = nil;
									H = nil;
									H = nil;
									b = 9117090;
								elseif 14676939 > b then
									uS = "";
									t, A = 1, bS;
									c = t;
									t = nil;
									t, J = A, 1;
									B = J;
									J = nil;
									c = u(c) or S("\'for\' initial value must be a number");
									t = u(t) or S("\'for\' limit must be a number");
									B = u(B) or S("\'for\' step must be a number");
									J = 0;
									K = J > B;
									J = nil;
									J = c - B;
									c = nil;
									b = 15798154;
								else
									H = Y();
									e = Y();
									I[e] = d[1];
									w = 0;
									I[H] = w;
									w = nil;
									w = n(6350085, { H, p[1], e }, a);
									q = N(w);
									w = nil;
									b = nil;
								end;
							else
								if b < 14968856.5 then
									V, yS, z, bS = nil, nil, nil, nil;
									bS, V, A = "prometheus", 1, "";
									z = V;
									V = nil;
									V = #bS;
									yS = V;
									V = nil;
									V = 1;
									uS = V;
									V = nil;
									V = 0;
									z = u(z) or S("\'for\' initial value must be a number");
									yS = u(yS) or S("\'for\' limit must be a number");
									uS = u(uS) or S("\'for\' step must be a number");
									t = V > uS;
									V = nil;
									V = z - uS;
									z = nil;
									b = 15143085;
								elseif 15172273 > b then
									c, V = not t, uS + V;
									z = V <= yS;
									z = c and z;
									c = V >= yS;
									c = t and c;
									z = c or z;
									c = nil;
									c = 15405929;
									b = z and c;
									c, z = nil, nil;
									z = 2927728;
									b = b or z;
									z = nil;
								else
									w = N(o(2, L(d)));
									e, R = d[1], "table";
									r = a[R];
									R = nil;
									R = "concat";
									H = r[R];
									r, R = nil, nil;
									R = { L(w) };
									r = N(k(H, a, R, e));
									H, R = nil, nil;
									q = N(L(r));
									r = nil;
									b = nil;
								end;
							end;
						else
							if b > 15523107.5 then
								if b < 15625570 then
									z = "print";
									V = a[z];
									z = nil;
									yS = "H branch-low";
									z = k(V, a, yS);
									V, z, yS = nil, nil, nil;
									b = 2300519;
								elseif 15756376 > b then
									W, w = not O, w + R;
									H = r >= w;
									H = W and H;
									W = r <= w;
									W = O and W;
									H = W or H;
									W = nil;
									W = 10939418;
									b = H and W;
									W, H = nil, nil;
									H = 6431936;
									b = b or H;
									H = nil;
								else
									l, J = not K, B + J;
									c = J <= t;
									c = l and c;
									l = J >= t;
									l = K and l;
									c = l or c;
									l = nil;
									l = 13408801;
									b = c and l;
									l, c = nil, nil;
									c = 1126846;
									b = b or c;
									c = nil;
								end;
							else
								if 15439501.5 > b then
									c, K = "sub", 2;
									c = bS[c];
									z = V;
									c = k(c, a, bS, z, z);
									B = z % K;
									K = nil;
									K = 0;
									J = B == K;
									K, B = nil, nil;
									b = J and 8170391 or 2548984;
									J = nil;
								elseif 15488826.5 > b then
									D = P;
									H = D;
									D = nil;
									b = 14379718;
								elseif 15507126 > b then
									D = P < w;
									b = D and 9009449 or 369691;
									D = nil;
								else
									f, P = O(W, f);
									b = f and 2355652 or 831645;
								end;
							end;
						end;
					else
						if 11883955.5 > b then
							if b < 11205153.5 then
								if b < 10779141.5 then
									b = nil;
									q = N(e);
								elseif 10808344 > b then
									w = Y();
									H = Z(3824549, { w }, a);
									e = d;
									I[w] = H;
									H = nil;
									H = Y();
									r = s(7051942, {}, a);
									I[H] = r;
									r = nil;
									r = U(12333691, { H }, a);
									R = i(6145500, {}, a);
									W = Y();
									O = 0;
									I[W] = O;
									O = nil;
									O = Z(14726311, { W }, a);
									P = "alpha";
									f = k(O, a, P);
									P = nil;
									D = "beta";
									P = k(O, a, D);
									D = nil;
									h = {};
									m = i(15201461, {}, a);
									D = n(12472367, {}, a);
									G = 1;
									dS = G;
									G = nil;
									G = 10;
									M = G;
									G = nil;
									G = 1;
									j = G;
									G = nil;
									dS = u(dS) or S("\'for\' initial value must be a number");
									M = u(M) or S("\'for\' limit must be a number");
									G = 0;
									j = u(j) or S("\'for\' step must be a number");
									bS = G > j;
									G = nil;
									G = dS - j;
									dS = nil;
									b = 12333703;
								elseif b < 10883121 then
									m = 1;
									D = f + m;
									P = e;
									m = nil;
									m = W;
									P[D] = m;
									P, D, m = nil, nil, nil;
									H = nil;
									H = nil;
									W = nil;
									W = nil;
									f = nil;
									f = nil;
									b = 15714598;
								else
									H = w;
									W = e[H];
									P = 1;
									f = H - P;
									P = nil;
									b = 11959975;
								end;
							else
								if b < 11487902.5 then
									m = 1;
									D = f + m;
									P = e;
									m = nil;
									m = e[f];
									P[D] = m;
									P, D, m = nil, nil, nil;
									D = 1;
									P = f - D;
									D = nil;
									f = P;
									P = nil;
									b = 11959975;
								elseif 11587195 > b then
									z = "print";
									V = a[z];
									z = nil;
									yS = "H branch-high";
									uS = #A;
									z = k(V, a, yS, uS);
									V, z, yS, uS = nil, nil, nil, nil;
									b = 2300519;
								elseif 11741906 > b then
									H = I[p[1]];
									O = 1;
									R = e - O;
									O = nil;
									r = k(H, a, R);
									H, R = nil, nil;
									H = I[p[1]];
									W = 2;
									O = e - W;
									W = nil;
									R = k(H, a, O);
									H, O = nil, nil;
									w = r + R;
									R, r = nil, nil;
									q = N(w);
									w = nil;
									b = nil;
								else
									z = nil;
									z = nil;
									c = nil;
									c = nil;
									b = 15143085;
								end;
							end;
						else
							if b < 12390039.5 then
								if 11956774 > b then
									bS, uS = bS + z, not yS;
									A = V >= bS;
									A = uS and A;
									uS = bS >= V;
									uS = yS and uS;
									A = uS or A;
									uS = nil;
									uS = 14627567;
									b = A and uS;
									uS, A = nil, nil;
									A = 14794628;
									b = b or A;
									A = nil;
								elseif 12146833 > b then
									m = 1;
									D = f >= m;
									m = nil;
									P, b = D, D and 7272271 or 1994749;
									D = nil;
								elseif 12333697 > b then
									w, e = d[2], d[1];
									r = e * w;
									R = I[p[1]];
									O = k(R, a, e, w);
									R = nil;
									H = r / O;
									O, r = nil, nil;
									q = N(H);
									H = nil;
									b = nil;
								else
									G = G + j;
									dS, A = M >= G, not bS;
									dS = A and dS;
									A = M <= G;
									A = bS and A;
									dS = A or dS;
									A = nil;
									A = 441104;
									b = dS and A;
									A, dS = nil, nil;
									dS = 763978;
									b = b or dS;
									dS = nil;
								end;
							else
								if 12459371.5 > b then
									bS = 7;
									j = M + bS;
									bS = nil;
									M = j;
									j = nil;
									bS = 30;
									j = M >= bS;
									bS = nil;
									b = j and 9936136 or 12446376;
									j = nil;
								elseif b < 12940584 then
									e, w = d[1], 2;
									H = w;
									w = nil;
									w = #e;
									r = w;
									w = nil;
									w = 1;
									R = w;
									w = nil;
									H = u(H) or S("\'for\' initial value must be a number");
									r = u(r) or S("\'for\' limit must be a number");
									w = 0;
									R = u(R) or S("\'for\' step must be a number");
									O = R < w;
									w = nil;
									w = H - R;
									H = nil;
									b = 15714598;
								else
									c, x = J, "*";
									l = uS .. x;
									x = nil;
									uS = l;
									l = nil;
									c = nil;
									c = nil;
									b = 15798154;
								end;
							end;
						end;
					end;
				else
					if b > 3860357.5 then
						if 7162106.5 > b then
							if b < 6247792.5 then
								if 3946912 > b then
									q = N(e);
									b = nil;
								elseif b < 4991001 then
									b, M = 12446376, 0;
								elseif 6064922 > b then
									z = #h;
									yS = 10;
									V = z == yS;
									yS, z = nil, nil;
									b = V and 9156730 or 15536542;
									V = nil;
								else
									e = N(o(1, L(d)));
									O, r, H = "ipairs", true, nil;
									w = nil;
									R = a[O];
									O = nil;
									P = { L(e) };
									D = { k(R, a, P) };
									O, f, W = D[1], D[3], D[2];
									D, R, P = nil, nil, nil;
									b = 15509673;
								end;
							else
								if 6391010.5 > b then
									H = I[p[1]];
									e = d[1];
									w = H + e;
									H = nil;
									I[p[1]] = w;
									w = nil;
									r = 1;
									H = I[p[2]];
									w = H + r;
									r, H = nil, nil;
									I[p[2]] = w;
									w = nil;
									H = I[p[3]];
									O = I[p[1]];
									R = ":";
									r = R .. O;
									O, R = nil, nil;
									w = H .. r;
									r, H = nil, nil;
									q = N(w);
									w = nil;
									b = nil;
								elseif 6707096 > b then
									r, O, R, w = nil, nil, nil, nil;
									q = N(e);
									b = nil;
								elseif 7017099 > b then
									j = #h;
									M = dS <= j;
									j = nil;
									b = M and 1679777 or 3997658;
									M = nil;
								else
									b, e, w = 9117090, d[1], d[2];
								end;
							end;
						else
							if b < 9063269.5 then
								if 7433008 > b then
									m = e[f];
									D = m > W;
									m = nil;
									P = D;
									D = nil;
									b = 1994749;
								elseif 7882068 > b then
									R = nil;
									R = nil;
									P = nil;
									P = nil;
									b = 15509673;
								elseif 8589920 > b then
									l = "string";
									K = a[l];
									l = nil;
									l = "upper";
									B = K[l];
									K, l = nil, nil;
									K = k(B, a, c);
									B = nil;
									J = A .. K;
									K = nil;
									A = J;
									J = nil;
									b = 11814338;
								else
									D = P;
									w = D;
									D = nil;
									b = 369691;
								end;
							else
								if 9136910 > b then
									r = 0;
									H = w ~= r;
									r = nil;
									b = H and 14508427 or 3896166;
									H = nil;
								elseif 9546433 > b then
									z = "print";
									V = a[z];
									z = nil;
									yS = "H branch-mid";
									z = k(V, a, yS);
									V, z, yS = nil, nil, nil;
									b = 2300519;
								else
									j, bS = {}, 1;
									A = bS;
									bS = nil;
									bS = 4;
									V = bS;
									bS = nil;
									bS = 1;
									z = bS;
									bS = nil;
									A = u(A) or S("\'for\' initial value must be a number");
									V = u(V) or S("\'for\' limit must be a number");
									bS = 0;
									z = u(z) or S("\'for\' step must be a number");
									yS = z < bS;
									bS = nil;
									bS = A - z;
									A = nil;
									b = 11953573;
								end;
							end;
						end;
					else
						if b > 2147634 then
							if b > 3075885.5 then
								if b < 3418256 then
									j = 1;
									M = dS + j;
									j = nil;
									dS = M;
									M = nil;
									b = 6982256;
								elseif b < 3718509 then
									D, m = P, P;
									H = m;
									m = nil;
									w = D;
									D = nil;
									D = false;
									r = D;
									D = nil;
									b = 7593745;
								else
									H, e = 2, d[1];
									w = e < H;
									H = nil;
									b = w and 10768419 or 11669474;
									w = nil;
								end;
							else
								if 2328085.5 > b then
									w = g(w);
									w = nil;
									H = g(H);
									H = nil;
									r = nil;
									r = nil;
									R = nil;
									R = nil;
									W = g(W);
									W = nil;
									O = nil;
									O = nil;
									f = nil;
									f = nil;
									P = nil;
									P = nil;
									D = nil;
									D = nil;
									m = nil;
									m = nil;
									h = nil;
									h = nil;
									G = nil;
									G = nil;
									dS = nil;
									dS = nil;
									M = nil;
									M = nil;
									j = nil;
									j = nil;
									bS = nil;
									bS = nil;
									A = nil;
									A = nil;
									b = nil;
									q = N();
								elseif 2452318 > b then
									R, b = f, r and 3612469 or 15504579;
								elseif 2738356 > b then
									J = A .. c;
									A = J;
									J = nil;
									b = 11814338;
								else
									yS, t, uS, V = nil, nil, nil, nil;
									z = "print";
									V = a[z];
									z = nil;
									uS, B = "|", 12;
									c = I[w];
									J = k(c, a, B);
									t = "A";
									c, B = nil, nil;
									K = 15;
									c = I[w];
									B = k(c, a, K);
									c, K = nil, nil;
									x, l = 36, 48;
									c = I[H];
									K = k(c, a, l, x);
									c, l, x = nil, nil, nil;
									x, l = 8, 6;
									c = N(k(r, a, l, x));
									l, x = nil, nil;
									yS = N(k(m, a, uS, t, J, B, K, L(c)));
									uS, t, J, B, K, c = nil, nil, nil, nil, nil, nil;
									z = k(V, a, L(yS));
									V, z, yS = nil, nil, nil;
									z = "print";
									V = a[z];
									z = nil;
									uS, J = "B ", "table";
									c = a[J];
									J = nil;
									J = "concat";
									t = c[J];
									c, J = nil, nil;
									J = ",";
									c = k(t, a, h, J);
									t, J = nil, nil;
									yS = uS .. c;
									c, uS = nil, nil;
									z = k(V, a, yS);
									V, z, yS = nil, nil, nil;
									z = "print";
									V = a[z];
									z = nil;
									uS, J, l = "C ", " ", " ";
									K = l .. M;
									l = nil;
									B = dS .. K;
									K = nil;
									c = J .. B;
									B, J = nil, nil;
									t = G .. c;
									c = nil;
									yS = uS .. t;
									t, uS = nil, nil;
									z = k(V, a, yS);
									V, z, yS = nil, nil, nil;
									z = "print";
									V = a[z];
									z = nil;
									J, uS = 0, "D ";
									c = k(f, a, J);
									J = nil;
									x = 5;
									l = k(P, a, x);
									B = " ";
									x = nil;
									C = 2;
									E = k(P, a, C);
									Q = " ";
									C = nil;
									v = " ";
									F = I[W];
									C = v .. F;
									F, v = nil, nil;
									X = E .. C;
									C, E = nil, nil;
									x = Q .. X;
									X, Q = nil, nil;
									K = l .. x;
									x, l = nil, nil;
									J = B .. K;
									K, B = nil, nil;
									t = c .. J;
									J, c = nil, nil;
									yS = uS .. t;
									t, uS = nil, nil;
									z = k(V, a, yS);
									V, z, yS = nil, nil, nil;
									z = "print";
									V = a[z];
									z = nil;
									B, t, c, yS, J = 7, 4, -2, "E", 9;
									uS = N(k(R, a, t, c, J, B));
									t, c, J, B = nil, nil, nil, nil;
									z = k(V, a, yS, L(uS));
									V, z, yS, uS = nil, nil, nil, nil;
									z = "print";
									V = a[z];
									z = nil;
									J, uS = "table", "F ";
									c = a[J];
									J = nil;
									J = "concat";
									t = c[J];
									c, J = nil, nil;
									J = "/";
									c = k(t, a, j, J);
									t, J = nil, nil;
									yS = uS .. c;
									c, uS = nil, nil;
									z = k(V, a, yS);
									V, z, yS = nil, nil, nil;
									z = "print";
									V = a[z];
									z = nil;
									uS = "G ";
									yS = uS .. A;
									uS = nil;
									z = k(V, a, yS);
									V, z, yS = nil, nil, nil;
									z = 900;
									V = G > z;
									z = nil;
									b = V and 11504916 or 5984344;
									V = nil;
								end;
							end;
						else
							if 884185 > b then
								if 405397.5 > b then
									D = P > H;
									b = D and 15473074 or 14379718;
									D = nil;
								elseif 602541 > b then
									t, dS = 37, G;
									uS = dS * t;
									V, A = dS, h;
									t = nil;
									t = 41;
									yS = uS % t;
									t, uS = nil, nil;
									J = 7;
									uS = I[w];
									c = dS % J;
									J = nil;
									t = k(uS, a, c);
									uS, c = nil, nil;
									z = yS + t;
									t, yS = nil, nil;
									A[V] = z;
									A, V, z = nil, nil, nil;
									A = k(f, a, dS);
									A = nil;
									dS = nil;
									dS = nil;
									b = 12333703;
								elseif b < 797811.5 then
									M, bS, j, G = nil, nil, nil, nil;
									G = k(D, a, h);
									G = nil;
									G = 0;
									dS = 1;
									b = 6982256;
								else
									O, W, f = nil, nil, nil;
									q = N(w, H);
									b = nil;
								end;
							else
								if b < 1031785.5 then
									b = 3997658;
								elseif 1403311.5 > b then
									t, K, B, J = nil, nil, nil, nil;
									t, J, c = j, uS, A;
									t[c] = J;
									t, c, J = nil, nil, nil;
									A = nil;
									A = nil;
									uS = nil;
									uS = nil;
									b = 11953573;
								elseif b < 1837263 then
									bS = h[dS];
									j = bS * dS;
									bS = nil;
									M = G + j;
									j = nil;
									G = M;
									M = nil;
									j = 900;
									M = G > j;
									j = nil;
									b = M and 936725 or 3224043;
									M = nil;
								else
									b = P and 11470889 or 10826824;
									P = nil;
								end;
							end;
						end;
					end;
				end;
			end;
			b = #T;
			return L(q);
		end, function(u, d, p)
			local S = f(d);
			local o = function(b, o, a)
					return H(u, {
						b,
						o,
						a,
						n = 3,
					}, d, S, T and T(1) or p);
				end;
			if b then
				b(o, p);
			end;
			return o;
		end, function(b)
			return c(b, 1, b.n);
		end;
	return ((i(10789864, {}, r)))(L(d));
end))(setfenv, tonumber, { n = select("#", ...), ... }, getmetatable, error, getfenv, select, newproxy, setmetatable, unpack or table.unpack, getfenv and getfenv() or _ENV);