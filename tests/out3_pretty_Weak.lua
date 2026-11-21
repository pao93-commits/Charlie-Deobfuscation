return ((function(q, m, N, H, t, E, b, B, G, W, k, w, L, g, Y, i, T, p, f, M, e, a, n, Q, V, X)
	L, w, Y, Q, X, n, g, i, V, M, p, T, e, f, a = 0, function(q, S, l)
			local m = f(S);
			local N = function(...)
					return e(q, M(...), S, m, k and k(1) or l);
				end;
			if G then
				G(N, l);
			end;
			return N;
		end, function(q, S, m)
			local N = f(S);
			local H = function(H, t, E, b)
					return e(q, {
						H,
						t,
						E,
						b,
						n = 4,
					}, S, N, k and k(1) or m);
				end;
			if G then
				G(H, m);
			end;
			return H;
		end, function(q)
			local S, l = 1, q[1];
			while l do
				T[l], S = T[l] - 1, S + 1;
				if T[l] == 0 then
					T[l], V[l] = nil, nil;
				end;
				l = q[S];
			end;
		end, function(q, S, m)
			local N = f(S);
			local H = function(H, t)
					return e(q, { H, t, n = 2 }, S, N, k and k(1) or m);
				end;
			if G then
				G(H, m);
			end;
			return H;
		end, function(q)
			return t(q, 1, q.n);
		end, function(q)
			T[q] = T[q] - 1;
			if T[q] == 0 then
				T[q], V[q] = nil, nil;
			end;
		end, function()
			L = L + 1;
			T[L] = 1;
			return L;
		end, {}, function(...)
			return { n = m("#", ...), ... };
		end, function(q, S, m)
			local N = f(S);
			local H = function(H, t, E, b, B)
					return e(q, {
						H,
						t,
						E,
						b,
						B,
						n = 5,
					}, S, N, k and k(1) or m);
				end;
			if G then
				G(H, m);
			end;
			return H;
		end, {}, function(q, H, t, E, b)
			local B, G, k, L, T, f, e, Q, h, o, R, y, F, D, U, s, r, A, v, Z, C, J, z, c, I, d, K, P, x, O, j, u, qG, SG, lG, mG;
			while q do
				if 9641902.5 > q then
					if 5477660 > q then
						if 3620554 > q then
							if q > 1957312 then
								if q < 2635252 then
									z = g(z);
									z = nil;
									k = g(k);
									k = nil;
									r = nil;
									r = nil;
									f = nil;
									f = nil;
									e = g(e);
									e = nil;
									A = nil;
									A = nil;
									C = nil;
									C = nil;
									v = nil;
									v = nil;
									F = nil;
									F = nil;
									T = nil;
									T = nil;
									L = nil;
									L = nil;
									D = nil;
									D = nil;
									c = nil;
									c = nil;
									B = nil;
									B = nil;
									Z = nil;
									Z = nil;
									u = nil;
									u = nil;
									R = nil;
									R = nil;
									Q = M();
									q = nil;
								elseif q < 3151642.5 then
									u = 7;
									Z = B + u;
									u = nil;
									B = Z;
									Z = nil;
									u = 30;
									Z = B >= u;
									u = nil;
									q = Z and 15363016 or 3054481;
									Z = nil;
								elseif q < 3382833.5 then
									G, d = not I, d + j;
									J = d <= O;
									J = G and J;
									G = d >= O;
									G = I and G;
									J = G or J;
									G = nil;
									G = 12376722;
									q = J and G;
									G, J = nil, nil;
									J = 3724245;
									q = q or J;
									J = nil;
								else
									k, h = 2, H[1];
									z = h < k;
									k = nil;
									q = z and 11825333 or 5412248;
									z = nil;
								end;
							else
								if q < 275940 then
									Z = #L;
									B = c <= Z;
									Z = nil;
									q = B and 13210675 or 10831529;
									B = nil;
								elseif 605372 > q then
									h, z, q = H[1], H[2], 16627953;
								elseif 1283220.5 > q then
									k = V[t[1]];
									h = H[1];
									z = k + h;
									k = nil;
									V[t[1]] = z;
									z = nil;
									r = 1;
									k = V[t[2]];
									z = k + r;
									r, k = nil, nil;
									V[t[2]] = z;
									z = nil;
									k = V[t[3]];
									f = ":";
									A = V[t[1]];
									r = f .. A;
									A, f = nil, nil;
									z = k .. r;
									r, k = nil, nil;
									Q = M(z);
									z = nil;
									q = nil;
								else
									h = H;
									z = i();
									k = X(3516863, { z }, b);
									V[z] = k;
									k = nil;
									k = i();
									r = p(342904, {}, b);
									V[k] = r;
									r = nil;
									A = 0;
									r = Y(11180857, { k }, b);
									e = i();
									V[e] = A;
									f = w(12645476, {}, b);
									A = nil;
									v = "alpha";
									A = X(7451601, { e }, b);
									C = a(A, b, v);
									v = nil;
									F = "beta";
									v = a(A, b, F);
									F = nil;
									D = 1;
									c = D;
									F = p(14666033, {}, b);
									T = w(15462954, {}, b);
									L = {};
									D = nil;
									D = 10;
									B = D;
									D = nil;
									D = 1;
									Z = D;
									D = nil;
									c = N(c) or W("\'for\' initial value must be a number");
									B = N(B) or W("\'for\' limit must be a number");
									Z = N(Z) or W("\'for\' step must be a number");
									D = 0;
									u = D > Z;
									D = nil;
									D = c - Z;
									c = nil;
									q = 12634744;
								end;
							end;
						else
							if q < 4613552 then
								if 3733355 > q then
									O, I, j, d = nil, nil, nil, nil;
									J = "print";
									d = b[J];
									J = nil;
									G = V[z];
									j, I, s = "|", "A", 12;
									o = a(G, b, s);
									G, s = nil, nil;
									y = 15;
									G = V[z];
									s = a(G, b, y);
									G, y = nil, nil;
									G = V[k];
									x, lG = 36, 48;
									y = a(G, b, lG, x);
									G, lG, x = nil, nil, nil;
									x, lG = 8, 6;
									G = M(a(r, b, lG, x));
									lG, x = nil, nil;
									O = M(a(T, b, j, I, o, s, y, n(G)));
									j, I, o, s, y, G = nil, nil, nil, nil, nil, nil;
									J = a(d, b, n(O));
									d, J, O = nil, nil, nil;
									J = "print";
									d = b[J];
									J = nil;
									j, o = "B ", "table";
									G = b[o];
									o = nil;
									o = "concat";
									I = G[o];
									G, o = nil, nil;
									o = ",";
									G = a(I, b, L, o);
									I, o = nil, nil;
									O = j .. G;
									G, j = nil, nil;
									J = a(d, b, O);
									d, J, O = nil, nil, nil;
									J = "print";
									d = b[J];
									J = nil;
									lG = " ";
									y = lG .. B;
									o, j = " ", "C ";
									lG = nil;
									s = c .. y;
									y = nil;
									G = o .. s;
									s, o = nil, nil;
									I = D .. G;
									G = nil;
									O = j .. I;
									I, j = nil, nil;
									J = a(d, b, O);
									d, J, O = nil, nil, nil;
									J = "print";
									d = b[J];
									J = nil;
									o = 0;
									G = a(C, b, o);
									j = "D ";
									o = nil;
									s, x = " ", 5;
									lG = a(v, b, x);
									x = nil;
									U, P = 2, " ";
									SG = a(v, b, U);
									U = nil;
									K = V[e];
									qG = " ";
									U = qG .. K;
									K, qG = nil, nil;
									mG = SG .. U;
									U, SG = nil, nil;
									x = P .. mG;
									mG, P = nil, nil;
									y = lG .. x;
									x, lG = nil, nil;
									o = s .. y;
									y, s = nil, nil;
									I = G .. o;
									o, G = nil, nil;
									O = j .. I;
									I, j = nil, nil;
									J = a(d, b, O);
									d, J, O = nil, nil, nil;
									J = "print";
									d = b[J];
									J = nil;
									s, o, G, I, O = 7, 9, -2, 4, "E";
									j = M(a(f, b, I, G, o, s));
									I, G, o, s = nil, nil, nil, nil;
									J = a(d, b, O, n(j));
									d, J, O, j = nil, nil, nil, nil;
									J = "print";
									d = b[J];
									J = nil;
									o, j = "table", "F ";
									G = b[o];
									o = nil;
									o = "concat";
									I = G[o];
									G, o = nil, nil;
									o = "/";
									G = a(I, b, Z, o);
									I, o = nil, nil;
									O = j .. G;
									G, j = nil, nil;
									J = a(d, b, O);
									d, J, O = nil, nil, nil;
									J = "print";
									d = b[J];
									J = nil;
									j = "G ";
									O = j .. R;
									j = nil;
									J = a(d, b, O);
									d, J, O = nil, nil, nil;
									J = 900;
									d = D > J;
									J = nil;
									q = d and 9486648 or 14615710;
									d = nil;
								elseif 3891264 > q then
									Z = 1;
									B = c + Z;
									Z = nil;
									c = B;
									B = nil;
									q = 208976;
								elseif 4161824 > q then
									q = v and 15497062 or 10354079;
									v = nil;
								else
									A, e, C = nil, nil, nil;
									q = nil;
									Q = M(z, k);
								end;
							else
								if 5153369 > q then
									J = "print";
									d = b[J];
									J = nil;
									O = "H branch-mid";
									J = a(d, b, O);
									d, J, O = nil, nil, nil;
									q = 2216023;
								elseif 5387733.5 > q then
									o = R .. G;
									R = o;
									o = nil;
									q = 7075067;
								else
									k = V[t[1]];
									A = 1;
									f = h - A;
									A = nil;
									r = a(k, b, f);
									k, f = nil, nil;
									k = V[t[1]];
									e = 2;
									A = h - e;
									e = nil;
									f = a(k, b, A);
									k, A = nil, nil;
									z = r + f;
									f, r = nil, nil;
									Q = M(z);
									z = nil;
									q = nil;
								end;
							end;
						end;
					else
						if q < 7352732 then
							if q > 6375334.5 then
								if 6693751 > q then
									T = h[C];
									F = T > e;
									T = nil;
									v = F;
									F = nil;
									q = 4040063;
								elseif 7036854.5 > q then
									r, A, f, z = nil, nil, nil, nil;
									Q = M(h);
									q = nil;
								elseif 7164465 > q then
									J = nil;
									J = nil;
									G = nil;
									G = nil;
									q = 3248804;
								else
									d, O, J, u = nil, nil, nil, nil;
									R, u = "", "prometheus";
									d = 1;
									J = d;
									d = nil;
									d = #u;
									O = d;
									d = nil;
									d = 1;
									j = d;
									d = nil;
									J = N(J) or W("\'for\' initial value must be a number");
									d = 0;
									O = N(O) or W("\'for\' limit must be a number");
									j = N(j) or W("\'for\' step must be a number");
									I = d > j;
									d = nil;
									d = J - j;
									J = nil;
									q = 3248804;
								end;
							else
								if q < 5659710 then
									J = "print";
									d = b[J];
									J = nil;
									O = "H branch-low";
									J = a(d, b, O);
									d, J, O = nil, nil, nil;
									q = 2216023;
								elseif q < 5877195 then
									F = v;
									z = F;
									F = nil;
									q = 9475848;
								elseif q < 6169925.5 then
									T = 1;
									F = C >= T;
									T = nil;
									q, v = F and 6388860 or 4040063, F;
									F = nil;
								else
									e, z = not A, f + z;
									k = r >= z;
									k = e and k;
									e = z >= r;
									e = A and e;
									k = e or k;
									e = nil;
									e = 8591109;
									q = k and e;
									e, k = nil, nil;
									k = 6998642;
									q = q or k;
									k = nil;
								end;
							end;
						else
							if 9121395.5 > q then
								if 7493249 > q then
									h = i();
									V[h] = H[1];
									z = 0;
									k = i();
									V[k] = z;
									z = nil;
									z = Y(867840, { k, t[1], h }, b);
									Q = M(z);
									z = nil;
									q = nil;
								elseif q < 8063003 then
									B, u, Z, D = nil, nil, nil, nil;
									D = a(F, b, L);
									D = nil;
									D, q = 0, 208976;
									c = 1;
								elseif 8812602 > q then
									k = z;
									e = h[k];
									v = 1;
									C = k - v;
									v = nil;
									q = 5978042;
								else
									F = v;
									k = F;
									F = nil;
									q = 12507917;
								end;
							else
								if 9342272 > q then
									I, R, c = 37, L, D;
									d = c;
									j = c * I;
									I = nil;
									I = 41;
									O = j % I;
									I, j = nil, nil;
									o = 7;
									j = V[z];
									G = c % o;
									o = nil;
									I = a(j, b, G);
									j, G = nil, nil;
									J = O + I;
									I, O = nil, nil;
									R[d] = J;
									R, d, J = nil, nil, nil;
									R = a(C, b, c);
									R = nil;
									c = nil;
									c = nil;
									q = 12634744;
								elseif 9481248 > q then
									F = v > k;
									q = F and 9034095 or 12507917;
									F = nil;
								else
									J = "print";
									d = b[J];
									J = nil;
									O = "H branch-high";
									j = #R;
									J = a(d, b, O, j);
									d, J, O, j = nil, nil, nil, nil;
									q = 2216023;
								end;
							end;
						end;
					end;
				else
					if 14150780.5 > q then
						if q > 11503095 then
							if q > 12640110 then
								if 12928075.5 > q then
									z = nil;
									r = true;
									h = M(m(1, n(H)));
									k, A = nil, "ipairs";
									f = b[A];
									A = nil;
									v = { n(h) };
									F = { a(f, b, v) };
									C, A, e = F[3], F[1], F[2];
									F, f, v = nil, nil, nil;
									q = 9797157;
								elseif 13666085 > q then
									u = L[c];
									Z = u * c;
									u = nil;
									B = D + Z;
									Z = nil;
									D = B;
									B = nil;
									Z = 900;
									B = D > Z;
									Z = nil;
									q = B and 9919422 or 3742465;
									B = nil;
								else
									x, G = "*", o;
									lG = j .. x;
									x = nil;
									j = lG;
									lG = nil;
									G = nil;
									G = nil;
									q = 15823902;
								end;
							else
								if 12101027.5 > q then
									q = nil;
									Q = M(h);
								elseif 12442319.5 > q then
									G, J = "sub", d;
									G = u[G];
									G = a(G, b, u, J, J);
									y = 2;
									s = J % y;
									y = nil;
									y = 0;
									o = s == y;
									y, s = nil, nil;
									q = o and 15562625 or 5363219;
									o = nil;
								elseif q < 12571330.5 then
									q = 15568996;
								else
									D, R = Z + D, not u;
									c = D <= B;
									c = R and c;
									R = D >= B;
									R = u and R;
									c = R or c;
									R = nil;
									R = 9208696;
									q = c and R;
									R, c = nil, nil;
									c = 7534897;
									q = q or c;
									c = nil;
								end;
							end;
						else
							if 9941901 > q then
								if 9832338 > q then
									C, v = A(e, C);
									q = C and 16137921 or 4283585;
								elseif q < 9873397 then
									q = nil;
									Q = M(h);
								elseif 9899348.5 > q then
									u, j = J + u, not O;
									R = d >= u;
									R = j and R;
									j = d <= u;
									j = O and j;
									R = j or R;
									j = nil;
									j = 14500753;
									q = R and j;
									j, R = nil, nil;
									R = 7253863;
									q = q or R;
									R = nil;
								else
									q = 10831529;
								end;
							else
								if 10159229.5 > q then
									F = v < z;
									q = F and 5776348 or 9475848;
									F = nil;
								elseif 10592804 > q then
									T, v = 1, h;
									F = C + T;
									T = nil;
									T = e;
									v[F] = T;
									v, F, T = nil, nil, nil;
									k = nil;
									k = nil;
									e = nil;
									e = nil;
									C = nil;
									C = nil;
									q = 6361809;
								elseif 11006193 > q then
									B, q = 0, 3054481;
								else
									z, h = H[2], H[1];
									r = h * z;
									f = V[t[1]];
									A = a(f, b, h, z);
									f = nil;
									k = r / A;
									A, r = nil, nil;
									Q = M(k);
									k = nil;
									q = nil;
								end;
							end;
						end;
					else
						if q > 15480008 then
							if 15696449 > q then
								if 15515501 > q then
									T = 1;
									F = C + T;
									v = h;
									T = nil;
									T = h[C];
									v[F] = T;
									v, F, T = nil, nil, nil;
									F = 1;
									v = C - F;
									F = nil;
									C = v;
									v = nil;
									q = 5978042;
								elseif q < 15548282.5 then
									F, T = v, v;
									k = T;
									T = nil;
									z = F;
									F = nil;
									F = false;
									r = F;
									F = nil;
									q = 15568996;
								elseif q < 15565810.5 then
									lG = "string";
									y = b[lG];
									lG = nil;
									lG = "upper";
									s = y[lG];
									y, lG = nil, nil;
									y = a(s, b, G);
									s = nil;
									o = R .. y;
									y = nil;
									R = o;
									o = nil;
									q = 7075067;
								else
									f = nil;
									f = nil;
									v = nil;
									v = nil;
									q = 9797157;
								end;
							else
								if q < 15980911.5 then
									lG, o = not y, o + s;
									G = o <= I;
									G = lG and G;
									lG = I <= o;
									lG = y and lG;
									G = lG or G;
									lG = nil;
									lG = 14121495;
									q = G and lG;
									lG, G = nil, nil;
									G = 14180066;
									q = q or G;
									G = nil;
								elseif q < 16382937 then
									f, q = C, r and 15533940 or 9964380;
								else
									r = 0;
									k = z ~= r;
									r = nil;
									q = k and 14631627 or 9867519;
									k = nil;
								end;
							end;
						else
							if q < 14648830 then
								if 14340409.5 > q then
									I, y, s, o = nil, nil, nil, nil;
									I, G, o = Z, R, j;
									I[G] = o;
									I, G, o = nil, nil, nil;
									R = nil;
									R = nil;
									j = nil;
									j = nil;
									q = 9879275;
								elseif q < 14558231.5 then
									j, R = "", u;
									I = 1;
									G = I;
									I = nil;
									I, o = R, 1;
									s = o;
									o = nil;
									G = N(G) or W("\'for\' initial value must be a number");
									o = 0;
									I = N(I) or W("\'for\' limit must be a number");
									s = N(s) or W("\'for\' step must be a number");
									y = o > s;
									o = nil;
									o = G - s;
									G = nil;
									q = 15823902;
								elseif q < 14623668.5 then
									O = 10;
									J = #L;
									d = J == O;
									O, J = nil, nil;
									q = d and 4943519 or 5543072;
									d = nil;
								else
									k = z;
									r = h % z;
									z = r;
									r = nil;
									r = k;
									h = r;
									r = nil;
									k = nil;
									k = nil;
									q = 16627953;
								end;
							else
								if 15014524.5 > q then
									z = 2;
									k, h = z, H[1];
									z = nil;
									z = #h;
									r = z;
									z = nil;
									z = 1;
									f = z;
									z = nil;
									k = N(k) or W("\'for\' initial value must be a number");
									r = N(r) or W("\'for\' limit must be a number");
									z = 0;
									f = N(f) or W("\'for\' step must be a number");
									A = z > f;
									z = nil;
									z = k - f;
									k = nil;
									q = 6361809;
								elseif 15412985 > q then
									Z, u = {}, 1;
									R = u;
									u = nil;
									u = 4;
									d = u;
									u = nil;
									u = 1;
									J = u;
									u = nil;
									R = N(R) or W("\'for\' initial value must be a number");
									d = N(d) or W("\'for\' limit must be a number");
									J = N(J) or W("\'for\' step must be a number");
									u = 0;
									O = J < u;
									u = nil;
									u = R - J;
									R = nil;
									q = 9879275;
								else
									h, f = H[1], "table";
									r = b[f];
									z = M(m(2, n(H)));
									f = nil;
									f = "concat";
									k = r[f];
									r, f = nil, nil;
									f = { n(z) };
									r = M(a(k, b, f, h));
									k, f = nil, nil;
									Q = M(n(r));
									r = nil;
									q = nil;
								end;
							end;
						end;
					end;
				end;
			end;
			q = #E;
			return n(Q);
		end, function(S)
			for q = 1, #S, 1 do
				T[S[q]] = 1 + T[S[q]];
			end;
			if B then
				local q = B(true);
				local m = E(q);
				m.__index, m.__gc, m.__len = S, Q, function()
						return -352250;
					end;
				return q;
			else
				return q({}, { __gc = Q, __index = S, __len = function()
						return -352250;
					end });
			end;
		end, function(q, S, ...)
			if k and q == k then
				local q = ...;
				if q == nil or q == 1 then
					return S;
				end;
			end;
			return q(...);
		end;
	return ((w(1698601, {}, b)))(n(H));
end))(setmetatable, select, tonumber, { n = select("#", ...), ... }, unpack or table.unpack, getmetatable, getfenv and getfenv() or _ENV, newproxy, setfenv, error, getfenv);