local H = "M0L";
for e = 0, 4, 1 do
	if e == 0 then
		if H ~= "M0L" then
			while true do
 
			end;
		end;
		H = true;
	elseif e == 1 then
		if H == true then
 
		end;
	elseif e == 2 then
		H = true;
	elseif e == 3 then
		if H == true then
 
		else
			while true do
 
			end;
		end;
	elseif e == 4 then
		H = true;
	end;
end;
H = true;
local Y = string.gmatch;
local T = function()
		error("Tamper Detected!");
	end;
local N = false;
local E = pcall(function()
		N = true;
	end) and N;
local X = math.random;
local s = table.concat;
local W = table and table.unpack or unpack;
local q = X(3, 65);
local G = 0;
local I = 0;
local Q = { pcall(function()
			local H = 6524277 - "nk" ^ (9429674);
			return "oBhlRDlUr7foVN" / H;
		end) };
local f = Q[2];
local A = tonumber(((Y(tostring(f), ":(%d*):")))());
for T = 1, q, 1 do
	local N = math.random(1, 100);
	local E = X(0, 255);
	local s = X(1, N);
	local Q = X(1, 2) == 1;
	local p = f:gsub(":(%d*):", ":" .. ((tostring(X(0, 10000)) .. ":")));
	local w = { pcall(function()
				if X(1, 2) == 1 or T == q then
					local T = tonumber(((Y(tostring((({ pcall(function()
								local H = (10554199) - "MrM74didsO0" ^ (5630302);
								return "5BErbJO8u0r" / H;
							end) }))[2]), ":(%d*):")))());
					H = H and A == T;
				end;
				if Q then
					error(p, 0);
				end;
				local G = {};
				for H = 1, N, 1 do
					G[H] = X(0, 255);
				end;
				G[s] = E;
				return W(G);
			end) };
	if Q then
		H = H and ((w[1] == false and w[2] == p));
	else
		H = H and w[1];
		G = ((G + w[s + (1)])) % (256);
		I = ((I + E)) % (256);
	end;
end;
H = H and G == I;
if H then
 
else
	repeat
		return ((function()
			while true do
				l1, l2 = l2, l1;
				T();
			end;
		end))();
	until true;
	while true do
		l2 = X(1, 6);
		if l2 > 2 then
			l2 = tostring(l1);
		else
			l1 = l2;
		end;
	end;
	return;
end;
local Y_1, T_1;
local H_1 = 0;
local N_1 = math.floor;
local E_1 = math.random;
local X_1 = table.remove;
local s_1 = {};
local W_1 = string.char;
local q_1 = 2;
local G_1 = {};
for H = 1, 256, 1 do
	G_1[H] = H;
end;
repeat
	local H = E_1(1, #G_1);
	local e = X_1(G_1, H);
	s_1[e] = W_1(e - (1));
until #G_1 == 0;
local I_1 = {};
local function Q_1()
	if #I_1 == 0 then
		H_1 = ((H_1 * (185) + (25633772705287))) % (35184372088832);
		repeat
			q_1 = ((q_1 * (203))) % (257);
		until q_1 ~= 1;
		local e = q_1 % (32);
		local R = 13 - ((q_1 - e)) / (32);
		local Y = ((N_1(H_1 / (2) ^ R) % (4294967296))) / (2) ^ e;
		local T = N_1(((Y % (1))) * (4294967296)) + N_1(Y);
		local E = T % (65536);
		local X = ((T - E)) / (65536);
		I_1 = {
				E % (256),
				((E - E % (256))) / (256),
				X % (256),
				((X - X % (256))) / (256),
			};
	end;
	local e = #I_1;
	local R = I_1[e];
	I_1[e] = nil;
	return R;
end;
local f_1 = {};
T_1 = setmetatable({}, { __index = f_1, __metatable = nil });
function Y_1(Y, T)
	local N = f_1;
	if (N[T]) then
		return T;
	else
		I_1 = {};
		local E = s_1;
		H_1 = T % (35184372088832);
		q_1 = T % (255) + (2);
		local X = #Y;
		N[T] = "";
		local W = 197;
		local G = "";
		for H = 1, X, 1 do
			W = ((((string.byte(Y, H) + Q_1())) + W)) % (256);
			G = G .. E[W + (1)];
		end;
		N[T] = G;
	end;
	return T;
end;
local function N_2(H, e, R)
	local Y = {};
	for H = 1, e, 1 do
		Y[H] = {};
	end;
	for e = 1, #H, 1 do
		local R = H[e];
		for H = 1, #R, 1 do
			local e = R[H];
			local T = e[3];
			if e[4] then
				T = Y[T];
			end;
			Y[e[1]][e[2]] = T;
		end;
		H[e] = nil;
	end;
	return Y[R];
end;
return ((function(...)
	return ((function(...)
		return ((function(H, Y, T, N, E, X, s, W, q, G, I, Q, f, A, p, w, l, K, V, u, t, i, y, F, o)
			F, p, K, u, i, V, w, f, A, l, y, Q, o, t = function(H)
					local e, R = 1, H[1];
					while R do
						Q[R], e = Q[R] - (1), e + (1);
						if Q[R] == 0 then
							Q[R], u[R] = nil, nil;
						end;
						R = H[e];
					end;
				end, function(H, e, ...)
					if X and H == X then
						local H = ...;
						if H == nil or H == 1 then
							return e;
						end;
					end;
					return H(...);
				end, 0, {}, function(H)
					return q(H, 1, H.n);
				end, function(e, Y, T)
					local N = A(Y);
					local E = function(H, E, s, W, q, G, I)
							return w(e, {
								H,
								E,
								s,
								W,
								q,
								G,
								I,
								n = 7,
							}, Y, N, X and X(1) or T);
						end;
					if H then
						H(E, T);
					end;
					return E;
				end, function(H, Y, T, E, X)
					local s, q, G, Q, A, w, K, F, o, D, P, L, J, m, v, j, g, Z, C, M, b, r, O, h, c, a, n, x, z;
					while H do
						if H > 8425067.5 then
							if H < 12582392 then
								if H < 10842316.5 then
									if 9652310.5 > H then
										if 8998521 > H then
											if 8782538 > H then
												if H > 8580030 then
													if H < 8664293.5 then
														z = q;
														s = x[Q];
														g = x;
														F = x[L];
														v = s * F;
														F, s = nil, nil;
														g[z] = v;
														g, z, v = nil, nil, nil;
														H = 10804853;
													elseif 8728045.5 > H then
														H = g and 12490298 or 7229492;
														g = nil;
													elseif 8766221 > H then
														H = 3908487;
													else
														z = 28;
														g = J == z;
														z = nil;
														H = g and 9588542 or 1639246;
														g = nil;
													end;
												else
													if H > 8519979 then
														if 8524139.5 > H then
															H = 16157423;
														else
															H = 10803629;
														end;
													else
														if H < 8454751 then
															v, g, z = G, x, q;
															g[z] = v;
															g, z, v = nil, nil, nil;
															H = 8759823;
														elseif 8493005.5 > H then
															g = u[T[1]];
															F = u[T[2]];
															m, c = 22390166555531, "\251\142.\150\173` \231$\150\209\009[J\192\224\164\155\145";
															M = u[T[3]];
															D = p(M, X, c, m);
															M, c, m = nil, nil, nil;
															s = F[D];
															F, D = nil, nil;
															M = "tostring";
															F = X[M];
															M = nil;
															M = p(F, X, J);
															F = nil;
															v = s .. M;
															M, s = nil, nil;
															s = 0;
															z = p(g, X, v, s);
															g, z, v, s = nil, nil, nil, nil;
															H = 2255461;
														else
															g = u[T[1]];
															c = "\166\180\202\012\172\140\227U=,\237*\176\027\255\004\159LX";
															F = u[T[2]];
															m = 17235195611033;
															M = u[T[3]];
															D = p(M, X, c, m);
															M, c, m = nil, nil, nil;
															s = F[D];
															F, D = nil, nil;
															M = "tostring";
															F = X[M];
															M = nil;
															M = p(F, X, J);
															F = nil;
															v = s .. M;
															M, s = nil, nil;
															s = 0;
															z = p(g, X, v, s);
															g, z, v, s = nil, nil, nil, nil;
															H = 4630385;
														end;
													end;
												end;
											else
												if 8913855.5 > H then
													if H < 8813044 then
														H = 15463468;
													elseif H < 8854347.5 then
														z = 1;
														g = J == z;
														z = nil;
														H = g and 9206571 or 14075283;
														g = nil;
													elseif H < 8893326.5 then
														H = 16463371;
													else
														H = 14364008;
													end;
												else
													if 8924698.5 > H then
														H = 1164657;
													elseif H < 8944730.5 then
														H = 5625435;
													elseif H < 8973006 then
														z = 38;
														g = J <= z;
														z = nil;
														H = g and 5412273 or 6424086;
														g = nil;
													else
														s = x[Q];
														g = x;
														F = x[L];
														v = s % F;
														z = q;
														F, s = nil, nil;
														g[z] = v;
														g, z, v = nil, nil, nil;
														H = 11319431;
													end;
												end;
											end;
										else
											if 9411348 > H then
												if H > 9277049 then
													if 9347635 > H then
														z = -1;
														g = K == z;
														z = nil;
														H = g and 13447067 or 11909219;
														g = nil;
													elseif 9360443 > H then
														M, g = not F, g + s;
														z = g <= v;
														z = M and z;
														M = g >= v;
														M = F and M;
														z = M or z;
														M = nil;
														M = 4281094;
														H = z and M;
														M, z = nil, nil;
														z = 232528;
														H = H or z;
														z = nil;
													elseif 9384868 > H then
														H = 16027631;
													else
														g, C = 1, n;
														o = K[g];
														g = nil;
														g = { h };
														C[o] = g;
														C, o, g = nil, nil, nil;
														H = 16199875;
													end;
												else
													if 9111916.5 > H then
														if H < 9045583 then
															z = 36;
															g = J <= z;
															z = nil;
															H = g and 11661027 or 14030049;
															g = nil;
														elseif 9090799 > H then
															z = 16;
															g = J <= z;
															z = nil;
															H = g and 11610446 or 12516900;
															g = nil;
														else
															g = u[T[8]];
															v = x[q];
															z = p(g, X, v);
															g, v = nil, nil;
															h = z;
															z = nil;
															z = nil;
															g = h == z;
															z = nil;
															H = g and 9872789 or 16712277;
															g = nil;
														end;
													else
														if H < 9166378 then
															H = 10858205;
														else
															g = x[q];
															r = l(g);
															g = nil;
															H = nil;
														end;
													end;
												end;
											else
												if H < 9582911 then
													if 9449643.5 > H then
														s = 1;
														v = L[s];
														s = nil;
														z = x[v];
														v = nil;
														F = 2;
														s = L[F];
														F = nil;
														v = x[s];
														s = nil;
														M = 3;
														F = L[M];
														M = nil;
														s = x[F];
														F = nil;
														g = p(h, X, z, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 16651226;
													elseif H < 9496131 then
														H = g and 1328890 or 12261391;
														g = nil;
													elseif 9548179 > H then
														H = 10384798;
													else
														m = 1;
														c = L[m];
														m = nil;
														D = x[c];
														c = nil;
														c = 1;
														M = D == c;
														c, D = nil, nil;
														s = M;
														M = nil;
														H = 13374145;
													end;
												else
													if 9594522 > H then
														g = x[Q];
														h = g;
														g = nil;
														g, v, z = x, { h }, q;
														g[z] = v;
														g, z, v = nil, nil, nil;
														H = 2382635;
													elseif 9609679 > H then
														z = 48;
														g = J <= z;
														z = nil;
														H = g and 15349269 or 1792918;
														g = nil;
													elseif H < 9626535.5 then
														g, v, z = x, nil, q;
														g[z] = v;
														g, z, v = nil, nil, nil;
														H = 2255461;
													else
														H = F;
														F = nil;
														z = s;
														s = nil;
														H = 8303482;
													end;
												end;
											end;
										end;
									else
										if H < 10304149 then
											if 10096587.5 > H then
												if 9839491.5 > H then
													if H < 9780698 then
														if H < 9689093.5 then
															g, z, v = x, Q, h;
															g[z] = v;
															g, z, v = nil, nil, nil;
															g = u[T[8]];
															v = x[L];
															z = p(g, X, v);
															g, v = nil, nil;
															h = z;
															z = nil;
															z = nil;
															g = h == z;
															z = nil;
															H = g and 7545579 or 15758821;
															g = nil;
														elseif H < 9737284 then
															z = 1;
															g = K == z;
															z = nil;
															H = g and 5601137 or 4028108;
															g = nil;
														else
															g = x[q];
															h = g;
															g = nil;
															g, z, v = x, q, nil;
															g[z] = v;
															g, z, v = nil, nil, nil;
															g = not h;
															H = g and 6966311 or 5688554;
															g = nil;
														end;
													else
														if H < 9800401.5 then
															z = 46;
															g = J <= z;
															z = nil;
															H = g and 2904738 or 9600502;
															g = nil;
														else
															H = 2514950;
														end;
													end;
												else
													if H < 9905956 then
														g = u[T[1]];
														c = 2734905025087;
														s = u[T[2]];
														F = u[T[3]];
														D = "\254>L\167\183\0218\174Qh\139\025\0080\181\182l6\1888\003\1871\168\225\215u\176\027\023\192&\161[\1941";
														M = p(F, X, D, c);
														F, D, c = nil, nil, nil;
														v = s[M];
														s, M = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 16712277;
													elseif H < 9981573.5 then
														H = 10235372;
													elseif 10047984 > H then
														F = u[T[4]];
														s = h == F;
														v = H;
														F = nil;
														z, H = s, s and 12142365 or 991409;
														s = nil;
													else
														g = "_G";
														o = X[g];
														g = nil;
														h = o;
														o = nil;
														H = 12341484;
													end;
												end;
											else
												if H < 10188862.5 then
													if H < 10135589 then
														H = 8911589;
													elseif 10151453.5 > H then
														g = x;
														s = x[Q];
														F = x[L];
														v = s <= F;
														z = q;
														F, s = nil, nil;
														g[z] = v;
														g, z, v = nil, nil, nil;
														H = 5441050;
													elseif H < 10153168.5 then
														K, w = not L, Q + w;
														J = q >= w;
														J = K and J;
														K = w >= q;
														K = L and K;
														J = K or J;
														K = nil;
														K = 1946531;
														H = J and K;
														K, J = nil, nil;
														J = 6184006;
														H = H or J;
														J = nil;
													else
														H = g and 7909672 or 256091;
														g = nil;
													end;
												else
													if 10229860 > H then
														H = 975312;
													elseif H < 10254141.5 then
														H = 13952708;
													elseif 10276417.5 > H then
														O = 2;
														a = M[O];
														c, D = z, C;
														O = nil;
														m = x[a];
														a = nil;
														D[c] = m;
														D, c, m = nil, nil, nil;
														H = 205525;
													else
														z = 23;
														g = J == z;
														z = nil;
														H = g and 2928067 or 11220751;
														g = nil;
													end;
												end;
											end;
										else
											if H > 10580078.5 then
												if H > 10746636 then
													if H < 10798435 then
														H = 9806194;
													elseif 10804241 > H then
														H = 6270944;
													elseif 10815640.5 > H then
														H = 3655615;
													else
														m = 30958581454493;
														g = u[T[1]];
														F = u[T[2]];
														c = "\208\173\248\201!\251g\172*\019\172f\247wA>\138:8";
														M = u[T[3]];
														D = p(M, X, c, m);
														M, c, m = nil, nil, nil;
														s = F[D];
														F, D = nil, nil;
														M = "tostring";
														F = X[M];
														M = nil;
														M = p(F, X, J);
														F = nil;
														v = s .. M;
														M, s = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 8337374;
													end;
												else
													if H < 10631454.5 then
														n = f(574403, {
																T[3],
																Z,
																j,
																G,
															}, X);
														x = n;
														n = nil;
														H = 16317252;
													elseif 10667824 > H then
														z = x[K];
														v = x[K];
														g = z ~= v;
														v, z = nil, nil;
														H = g and 16010131 or 3913895;
														g = nil;
													elseif H < 10685268 then
														z = 1;
														g = K == z;
														z = nil;
														H = g and 8442911 or 8759823;
														g = nil;
													else
														H = C;
														C = nil;
														K, H = h, h and 14336141 or 5053799;
														h = nil;
													end;
												end;
											else
												if H > 10534506 then
													if 10544161 > H then
														H = 15790120;
													elseif H < 10547788.5 then
														v, F, s, g = nil, nil, nil, nil;
														H = 10398831;
													elseif H < 10556340.5 then
														H = 15090177;
													else
														z = 26;
														g = J <= z;
														z = nil;
														H = g and 12062457 or 4665584;
														g = nil;
													end;
												else
													if H > 10391814.5 then
														if 10462404 > H then
															v, z, g = h, q, x;
															g[z] = v;
															g, z, v = nil, nil, nil;
															H = 12514139;
														else
															Q, K, L, J = nil, nil, nil, nil;
															w = nil;
															w = nil;
															H = 2787202;
														end;
													else
														if H < 10343084 then
															g = x[L];
															h = g;
															g = nil;
															g = 1;
															z = g;
															g = nil;
															v = -12002041;
															g = h[v];
															v = nil;
															v = g;
															g = nil;
															g = 1;
															s = g;
															g = nil;
															g = 0;
															z = N(z) or I("\'for\' initial value must be a number");
															v = N(v) or I("\'for\' limit must be a number");
															s = N(s) or I("\'for\' step must be a number");
															F = s < g;
															g = nil;
															g = z - s;
															z = nil;
															H = 15167075;
														elseif H < 10371296 then
															H = 8933275;
														else
															H = 15069687;
														end;
													end;
												end;
											end;
										end;
									end;
								else
									if H > 11776038.5 then
										if 12252956.5 > H then
											if H > 12082478 then
												if 12160163.5 > H then
													if H < 12096222.5 then
														m = 982615484243;
														g = u[T[1]];
														c = "\172eC\166\014\127M\195\184Trj\014\"q4y\169\015";
														F = u[T[2]];
														M = u[T[3]];
														D = p(M, X, c, m);
														M, c, m = nil, nil, nil;
														s = F[D];
														F, D = nil, nil;
														M = "tostring";
														F = X[M];
														M = nil;
														M = p(F, X, J);
														F = nil;
														v = s .. M;
														M, s = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 4251607;
													elseif H < 12113847 then
														H = 15577845;
													elseif 12131844.5 > H then
														g, C = 1, n;
														o = K[g];
														g = nil;
														g = h;
														C[o] = g;
														C, o, g = nil, nil, nil;
														H = 14463257;
													else
														F, m = H, 1;
														c = Q[m];
														m = nil;
														D = x[c];
														c = nil;
														c = nil;
														M = D == c;
														c, D = nil, nil;
														s, H = M, M and 4654301 or 8407224;
														M = nil;
													end;
												else
													if 12188542 > H then
														z = 14;
														g = J <= z;
														z = nil;
														H = g and 11114066 or 4944761;
														g = nil;
													elseif H < 12212975.5 then
														g = x[q];
														z = x[Q];
														v = x[L];
														g[z] = v;
														g, z, v = nil, nil, nil;
														H = 8337374;
													elseif 12235872 > H then
														H = g and 15103127 or 7450914;
														g = nil;
													else
														s = x[Q];
														g = x;
														v = -s;
														z = q;
														s = nil;
														g[z] = v;
														g, z, v = nil, nil, nil;
														H = 14365557;
													end;
												end;
											else
												if H < 11916966.5 then
													if H > 11898068.5 then
														if H < 11909420 then
															z = 1;
															g = K == z;
															z = nil;
															H = g and 12926664 or 16115715;
															g = nil;
														else
															H = 13463442;
														end;
													else
														if 11784959 > H then
															z = 30;
															g = J <= z;
															z = nil;
															H = g and 8170025 or 1982693;
															g = nil;
														elseif 11839800 > H then
															H = 8527741;
														else
															H = 4411817;
														end;
													end;
												else
													if H < 11941050 then
														w = u[T[4]];
														A = p(w, X, i(x));
														w = nil;
														w = {};
														n = w;
														w = nil;
														w = 1;
														J = w;
														w = nil;
														w = #P;
														q = w;
														w = nil;
														w = 1;
														Q = w;
														w = nil;
														J = N(J) or I("\'for\' initial value must be a number");
														q = N(q) or I("\'for\' limit must be a number");
														Q = N(Q) or I("\'for\' step must be a number");
														w = 0;
														L = w > Q;
														w = nil;
														w = J - Q;
														J = nil;
														H = 234409;
													elseif 12010122.5 > H then
														z = 10;
														g = J == z;
														z = nil;
														H = g and 3654313 or 4167865;
														g = nil;
													elseif 12070669 > H then
														z = 26;
														g = J == z;
														z = nil;
														H = g and 1052110 or 6710284;
														g = nil;
													else
														z = 3;
														g = J == z;
														z = nil;
														H = g and 3546883 or 14585292;
														g = nil;
													end;
												end;
											end;
										else
											if 12473730.5 > H then
												if 12396694.5 > H then
													if H < 12261194.5 then
														H = 8911589;
													elseif H < 12301437.5 then
														z = u[T[9]];
														M = -12002041;
														F = C[M];
														s = 1;
														M = nil;
														v = l(p(z, X, C, s, F));
														z, s, F = nil, nil, nil;
														g = l(p(h, X, i(v)));
														v = nil;
														r = l(i(g));
														g = nil;
														H = nil;
													elseif H < 12360867 then
														H = C;
														C = nil;
														K = h;
														h = nil;
														H = 14336141;
													else
														v = H;
														F = u[T[4]];
														s = h == F;
														F = nil;
														H, z = s and 2547300 or 338696, s;
														s = nil;
													end;
												else
													if H < 12421081 then
														v = u[T[5]];
														c, z = 1, q;
														D = L[c];
														g = x;
														c = nil;
														M = x[D];
														D = nil;
														F = l(p(h, X, M));
														M = nil;
														s = p(v, X, i(F));
														v, F = nil, nil;
														g[z] = s;
														g, z, s = nil, nil, nil;
														H = 8875064;
													elseif H < 12439083.5 then
														H = 11886918;
													elseif 12456268.5 > H then
														g, F, z, s = x, 1, q, -12002041;
														v = { [s] = F, G };
														F, s = nil, nil;
														g[z] = v;
														g, z, v = nil, nil, nil;
														H = 10996046;
													else
														g = x;
														s = x[Q];
														F = x[L];
														z = q;
														v = s == F;
														F, s = nil, nil;
														g[z] = v;
														g, z, v = nil, nil, nil;
														H = 15203119;
													end;
												end;
											else
												if 12515519.5 > H then
													if H < 12487183 then
														c, D, O = z, C, 2;
														a = M[O];
														O = nil;
														m = j[a];
														a = nil;
														D[c] = m;
														D, c, m = nil, nil, nil;
														H = 205525;
													elseif H < 12496975.5 then
														z = -1;
														g = K == z;
														z = nil;
														H = g and 6027561 or 9707781;
														g = nil;
													elseif H < 12508896 then
														w = u[T[5]];
														A = l(p(w, X, Z, j, G, n, b));
														w = nil;
														r = l(i(A));
														A = nil;
														H = nil;
													else
														H = 1357261;
													end;
												else
													if 12535878.5 > H then
														z = 17;
														g = J <= z;
														z = nil;
														H = g and 11618739 or 7249828;
														g = nil;
													elseif H < 12560018 then
														F = u[T[4]];
														v = H;
														s = h == F;
														F = nil;
														z, H = s, s and 12959007 or 11156061;
														s = nil;
													elseif H < 12572148.5 then
														z = 2;
														g = J == z;
														z = nil;
														H = g and 13100492 or 8519420;
														g = nil;
													else
														H = 12688791;
													end;
												end;
											end;
										end;
									else
										if H > 11334321.5 then
											if 11606873 > H then
												if 11525954.5 > H then
													if 11488382 > H then
														if 11381811 > H then
															F = u[T[4]];
															s = h == F;
															v = H;
															F = nil;
															z, H = s, s and 1375037 or 14573469;
															s = nil;
														elseif 11447333 > H then
															v = u[T[4]];
															z = h == v;
															v = nil;
															g = z;
															z = nil;
															H = 3749134;
														else
															z = 6;
															g = J <= z;
															z = nil;
															H = g and 7262818 or 16080535;
															g = nil;
														end;
													else
														if 11508345.5 > H then
															s, z, v, g, D, F, c, m, M = nil, nil, nil, nil, nil, nil, nil, nil, nil;
															o = m;
															m = nil;
															C = c;
															c = nil;
															h = D;
															D = nil;
															K = M;
															M = nil;
															L = F;
															F = nil;
															Q = s;
															s = nil;
															q = v;
															v = nil;
															J = z;
															z = nil;
															A = g;
															g = nil;
															H = 3179404;
														else
															H = 10543035;
														end;
													end;
												else
													if H < 11541613.5 then
														H = F;
														F = nil;
														z = s;
														s = nil;
														H = 338696;
													elseif 11570893 > H then
														g, z = x, q;
														s = x[Q];
														F = x[L];
														v = s >= F;
														F, s = nil, nil;
														g[z] = v;
														g, z, v = nil, nil, nil;
														H = 5441050;
													elseif H < 11597886 then
														g = x;
														v = p(h, X);
														z = q;
														g[z] = v;
														g, z, v = nil, nil, nil;
														H = 14899023;
													else
														s = 1;
														v = Q[s];
														s = nil;
														z = x[v];
														v = nil;
														g = l(p(h, X, z));
														z = nil;
														r = l(i(g));
														g = nil;
														H = nil;
													end;
												end;
											else
												if H > 11639883 then
													if 11674360 > H then
														z = 36;
														g = J == z;
														z = nil;
														H = g and 10665143 or 6218252;
														g = nil;
													elseif H < 11694943.5 then
														z = 12;
														g = J == z;
														z = nil;
														H = g and 14485810 or 8152700;
														g = nil;
													elseif 11738517.5 > H then
														n = f(5823935, {
																T[1],
																T[3],
																Z,
																j,
															}, X);
														x = n;
														n = nil;
														n = u[T[2]];
														b = u[G];
														P = p(n, X, x, b);
														n, P, b = nil, nil, nil;
														H = 16317252;
													else
														z = 4;
														g = J == z;
														z = nil;
														H = g and 6695481 or 3648981;
														g = nil;
													end;
												else
													if H < 11609352.5 then
														H = 7893451;
													elseif H < 11610771 then
														z = 15;
														g = J <= z;
														z = nil;
														H = g and 274321 or 13646430;
														g = nil;
													elseif H < 11614917.5 then
														z = 8;
														g = J == z;
														z = nil;
														H = g and 12199122 or 10826428;
														g = nil;
													else
														z = 17;
														g = J == z;
														z = nil;
														H = g and 13787711 or 3646058;
														g = nil;
													end;
												end;
											end;
										else
											if 11135063.5 > H then
												if H > 11048634 then
													if H < 11061765.5 then
														c, m = "\242:9x/\134*\143T\199s\179U\232\208[\004N\253", 4648307469082;
														g = u[T[1]];
														F = u[T[2]];
														M = u[T[3]];
														D = p(M, X, c, m);
														M, c, m = nil, nil, nil;
														s = F[D];
														F, D = nil, nil;
														M = "tostring";
														F = X[M];
														M = nil;
														M = p(F, X, J);
														F = nil;
														v = s .. M;
														M, s = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 637079;
													elseif H < 11065077 then
														g = x[Q];
														z = x[L];
														C = z;
														z = nil;
														h = g;
														g = nil;
														z = u[T[4]];
														H, g = z and 2251258 or 16025293, z;
														z = nil;
													elseif 11090117.5 > H then
														s = x[Q];
														z = q;
														v = #s;
														g = x;
														s = nil;
														g[z] = v;
														g, z, v = nil, nil, nil;
														H = 2219901;
													else
														z = 7;
														g = J <= z;
														z = nil;
														H = g and 6639504 or 13476164;
														g = nil;
													end;
												else
													if 10998320.5 > H then
														if H < 10859981.5 then
															H = 933685;
														elseif H < 10928902 then
															z, g = q, x;
															v = b[Q];
															g[z] = v;
															g, z, v = nil, nil, nil;
															H = 6126885;
														else
															H = 14899023;
														end;
													else
														if H < 11019158.5 then
															H = 15069687;
														else
															z = 54;
															g = J == z;
															z = nil;
															H = g and 4451680 or 4763458;
															g = nil;
														end;
													end;
												end;
											else
												if H < 11198142 then
													if 11158260 > H then
														H = v;
														v = nil;
														g = z;
														z = nil;
														H = 14545637;
													elseif 11171552 > H then
														z, M = q, 1;
														F = L[M];
														g = x;
														M = nil;
														s = x[F];
														F = nil;
														D = 2;
														M = L[D];
														D = nil;
														F = x[M];
														M = nil;
														c = 3;
														D = L[c];
														c = nil;
														M = x[D];
														D = nil;
														v = p(h, X, s, F, M);
														s, F, M = nil, nil, nil;
														g[z] = v;
														g, z, v = nil, nil, nil;
														H = 16651226;
													elseif H < 11183216 then
														z = 51;
														g = J == z;
														z = nil;
														H = g and 15416757 or 7790366;
														g = nil;
													else
														g = u[T[1]];
														F = u[T[2]];
														c, m = "\024\000\134*\169\2518\163\n*RL\0209\008\164Y\017\145", 5756975825615;
														M = u[T[3]];
														D = p(M, X, c, m);
														M, c, m = nil, nil, nil;
														s = F[D];
														F, D = nil, nil;
														M = "tostring";
														F = X[M];
														M = nil;
														M = p(F, X, J);
														F = nil;
														v = s .. M;
														M, s = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 4754856;
													end;
												else
													if H < 11216624 then
														z = 32;
														g = J == z;
														z = nil;
														H = g and 12650704 or 242397;
														g = nil;
													elseif H < 11256740.5 then
														c = "3\186\214\140\003u\229[\234o\009\019lH\226\007\169\131o";
														g = u[T[1]];
														F = u[T[2]];
														m = 5137049413701;
														M = u[T[3]];
														D = p(M, X, c, m);
														M, c, m = nil, nil, nil;
														s = F[D];
														F, D = nil, nil;
														M = "tostring";
														F = X[M];
														M = nil;
														M = p(F, X, J);
														F = nil;
														v = s .. M;
														M, s = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 13733380;
													elseif H < 11306080.5 then
														H = 10235372;
													else
														H = 8933275;
													end;
												end;
											end;
										end;
									end;
								end;
							else
								if H < 14582735 then
									if H > 13748228.5 then
										if 14248081 > H then
											if 14045849.5 > H then
												if H > 13897179.5 then
													if H < 13952865.5 then
														H = 7893451;
													elseif 13991536 > H then
														c = "@\141\224g\238,\241\253\149\250\237CA\187\02342O^";
														g = u[T[1]];
														m = 21852015348100;
														F = u[T[2]];
														M = u[T[3]];
														D = p(M, X, c, m);
														M, c, m = nil, nil, nil;
														s = F[D];
														F, D = nil, nil;
														M = "tostring";
														F = X[M];
														M = nil;
														M = p(F, X, J);
														F = nil;
														v = s .. M;
														M, s = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 1766912;
													elseif H < 14033967 then
														z = 37;
														g = J == z;
														z = nil;
														H = g and 1222427 or 13171755;
														g = nil;
													else
														z = 41;
														g = J <= z;
														z = nil;
														H = g and 7278333 or 6412423;
														g = nil;
													end;
												else
													if H < 13803922 then
														if H < 13775394 then
															m = 1;
															c = Q[m];
															m = nil;
															D = x[c];
															c = nil;
															c = 1;
															M = D == c;
															c, D = nil, nil;
															s = M;
															M = nil;
															H = 12904307;
														elseif H < 13795003 then
															v = 16639768;
															z = Z[v];
															v = nil;
															g = z[Q];
															z = nil;
															h = g;
															g = nil;
															g = {};
															C = g;
															g = nil;
															g = 1;
															z = g;
															g = nil;
															s = 3409778;
															v = h[s];
															s = nil;
															g = #v;
															v = nil;
															v = g;
															g = nil;
															g = 1;
															s = g;
															g = nil;
															z = N(z) or I("\'for\' initial value must be a number");
															g = 0;
															v = N(v) or I("\'for\' limit must be a number");
															s = N(s) or I("\'for\' step must be a number");
															F = s < g;
															g = nil;
															g = z - s;
															z = nil;
															H = 9347743;
														else
															g = x[Q];
															h = g;
															g = nil;
															z = u[T[4]];
															g, H = z, z and 11349212 or 2833521;
															z = nil;
														end;
													else
														if 13823600 > H then
															x = nil;
															j = t();
															Z = t();
															u[Z] = Y[1];
															u[j] = Y[2];
															G = t();
															u[G] = Y[3];
															P = u[T[1]];
															H, n = P and 4714111 or 16501972, P;
															P = nil;
														else
															D, a = H, 1;
															m = C[a];
															a = nil;
															a = nil;
															c = m == a;
															a, m = nil, nil;
															H, M = c and 16695884 or 15023000, c;
															c = nil;
														end;
													end;
												end;
											else
												if 14112591.5 > H then
													if H < 14057953.5 then
														z = 1;
														g = K == z;
														z = nil;
														H = g and 15507933 or 4124256;
														g = nil;
													elseif 14068688 > H then
														H = 4753451;
													elseif 14080138.5 > H then
														m = 20099654138647;
														g = u[T[1]];
														F = u[T[2]];
														M = u[T[3]];
														c = "\178\144L\150s\251\186\213\235Y\236\250\189\231q\247|LZ";
														D = p(M, X, c, m);
														M, c, m = nil, nil, nil;
														s = F[D];
														F, D = nil, nil;
														M = "tostring";
														F = X[M];
														M = nil;
														M = p(F, X, J);
														F = nil;
														v = s .. M;
														M, s = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 8520538;
													else
														g = x[q];
														h = g;
														g = nil;
														g, v, z = x, nil, q;
														g[z] = v;
														g, z, v = nil, nil, nil;
														H = h and 14423826 or 10550290;
													end;
												else
													if 14147350 > H then
														J = L + J;
														q, h = J <= Q, not K;
														q = h and q;
														h = Q <= J;
														h = K and h;
														q = h or q;
														h = nil;
														h = 8135531;
														H = q and h;
														h, q = nil, nil;
														q = 10525977;
														H = H or q;
														q = nil;
													elseif H < 14174204 then
														H = 6270944;
													elseif 14218818.5 > H then
														H = 14062093;
													else
														z = 1;
														g = K == z;
														z = nil;
														H = g and 5586208 or 11520183;
														g = nil;
													end;
												end;
											end;
										else
											if H < 14409534 then
												if H > 14350074.5 then
													if H < 14364551 then
														H = 6403366;
													elseif H < 14365325.5 then
														H = F;
														F = nil;
														z = s;
														s = nil;
														H = 5405372;
													elseif H < 14380399.5 then
														H = 10121231;
													else
														D, a = H, 1;
														m = C[a];
														a = nil;
														a = nil;
														c = m == a;
														a, m = nil, nil;
														M, H = c, c and 13717387 or 7364640;
														c = nil;
													end;
												else
													if 14263731 > H then
														z = 41;
														g = J == z;
														z = nil;
														H = g and 15327832 or 7114101;
														g = nil;
													elseif 14290216.5 > H then
														r = l(G);
														H = nil;
													elseif H < 14320767 then
														z = 56;
														g = J == z;
														z = nil;
														H = g and 724211 or 11059546;
														g = nil;
													else
														h = u[Q];
														g = 1;
														o = Z[g];
														g = nil;
														g = {};
														C = p(h, X, o, g, K);
														h, o, g = nil, nil, nil;
														h = l(p(C, X, i(j)));
														C = nil;
														r = l(i(h));
														h = nil;
														H = nil;
													end;
												end;
											else
												if H > 14504684.5 then
													if 14534598 > H then
														z = 43;
														g = J == z;
														z = nil;
														H = g and 2727104 or 4358101;
														g = nil;
													elseif H < 14559553 then
														H = g and 5401445 or 11605487;
														g = nil;
													elseif H < 14576823.5 then
														H = v;
														v = nil;
														g = z;
														z = nil;
														H = 2833521;
													else
														g = l(p(h, X));
														r = l(i(g));
														g = nil;
														H = nil;
													end;
												else
													if H < 14426470.5 then
														g = Q;
														w = g;
														g = nil;
														H = 10550290;
													elseif 14446186 > H then
														H = v;
														v = nil;
														g = z;
														z = nil;
														H = 16025293;
													elseif 14474533.5 > H then
														J = nil;
														J = nil;
														K = nil;
														K = nil;
														h = nil;
														h = nil;
														H = 10152960;
													else
														g = x[Q];
														h = g;
														g = nil;
														z = u[T[4]];
														H, g = z and 5310715 or 8696268, z;
														z = nil;
													end;
												end;
											end;
										end;
									else
										if H > 13149177.5 then
											if H > 13374435.5 then
												if H > 13556506.5 then
													if 13641639.5 > H then
														H = 11000595;
													elseif H < 13681908.5 then
														z = 16;
														g = J == z;
														z = nil;
														H = g and 8632319 or 15329357;
														g = nil;
													elseif H < 13725383.5 then
														H = D;
														D = nil;
														s = M;
														M = nil;
														H = 16636992;
													else
														H = 11909621;
													end;
												else
													if H < 13410896.5 then
														H = F;
														F = nil;
														z = s;
														s = nil;
														H = 6011474;
													elseif H < 13455254.5 then
														a = -12002041;
														v = u[T[5]];
														M = u[T[9]];
														m = C[a];
														c, z, g = 1, q, x;
														a = nil;
														D = l(p(M, X, C, c, m));
														M, c, m = nil, nil, nil;
														F = l(p(h, X, i(D)));
														D = nil;
														s = p(v, X, i(F));
														v, F = nil, nil;
														g[z] = s;
														g, z, s = nil, nil, nil;
														H = 3908487;
													elseif H < 13469803 then
														H = 9806194;
													else
														z = 11;
														g = J <= z;
														z = nil;
														H = g and 3955928 or 8220293;
														g = nil;
													end;
												end;
											else
												if H < 13249183 then
													if 13196028 > H then
														if H < 13161478.5 then
															z = 52;
															g = J <= z;
															z = nil;
															H = g and 2340918 or 1880679;
															g = nil;
														elseif H < 13172382.5 then
															c = "CI\226\016Z\228\188}\177\184\127\017fy2\008!\022\146";
															g = u[T[1]];
															F = u[T[2]];
															M = u[T[3]];
															m = 17810547931154;
															D = p(M, X, c, m);
															M, c, m = nil, nil, nil;
															s = F[D];
															F, D = nil, nil;
															M = "tostring";
															F = X[M];
															M = nil;
															M = p(F, X, J);
															F = nil;
															v = s .. M;
															M, s = nil, nil;
															s = 0;
															z = p(g, X, v, s);
															g, z, v, s = nil, nil, nil, nil;
															H = 13173010;
														else
															H = 12106370;
														end;
													else
														if 13226243.5 > H then
															g, M, z = x, 1, q;
															F = L[M];
															M = nil;
															s = x[F];
															F = nil;
															D = 2;
															M = L[D];
															D = nil;
															F = x[M];
															M = nil;
															v = p(h, X, s, F);
															s, F = nil, nil;
															g[z] = v;
															g, z, v = nil, nil, nil;
															H = 10543035;
														else
															H = 5157737;
														end;
													end;
												else
													if H < 13274676.5 then
														m = 27771140457423;
														g = u[T[1]];
														F = u[T[2]];
														c = "\237\202\003\136\145x\152/\188\162\182\130\168\220\151\016\2219\170";
														M = u[T[3]];
														D = p(M, X, c, m);
														M, c, m = nil, nil, nil;
														s = F[D];
														F, D = nil, nil;
														M = "tostring";
														F = X[M];
														M = nil;
														M = p(F, X, J);
														F = nil;
														v = s .. M;
														M, s = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 6962494;
													elseif 13290756.5 > H then
														v = x[Q];
														z, g = q, x;
														g[z] = v;
														g, z, v = nil, nil, nil;
														H = 12429023;
													elseif 13335615 > H then
														z = 1;
														g = K == z;
														z = nil;
														H = g and 13219046 or 16002067;
														g = nil;
													else
														H = F;
														F = nil;
														z = s;
														s = nil;
														H = 14573469;
													end;
												end;
											end;
										else
											if H > 12915485.5 then
												if H < 13013445 then
													if H < 12932058 then
														z, M = q, 1;
														s = u[T[9]];
														g, c = x, -12002041;
														D = C[c];
														c = nil;
														F = l(p(s, X, C, M, D));
														s, M, D = nil, nil, nil;
														v = p(h, X, i(F));
														F = nil;
														g[z] = v;
														g, z, v = nil, nil, nil;
														H = 3908487;
													elseif 12948229.5 > H then
														z = 54;
														g = J <= z;
														z = nil;
														H = g and 11037722 or 7102550;
														g = nil;
													elseif H < 12972605 then
														m = 1;
														c = Q[m];
														F = H;
														m = nil;
														D = x[c];
														c = nil;
														c = nil;
														M = D == c;
														c, D = nil, nil;
														H, s = M and 12904307 or 13763077, M;
														M = nil;
													else
														H = 3990066;
													end;
												else
													if H < 13070589.5 then
														z, s, g, F = q, -12002041, x, 1;
														v = { [s] = F, G };
														F, s = nil, nil;
														g[z] = v;
														g, z, v = nil, nil, nil;
														H = 8759823;
													elseif H < 13110303 then
														g = q;
														w = g;
														g = nil;
														H = 4630385;
													elseif 13133633.5 > H then
														z = 34;
														g = J == z;
														z = nil;
														H = g and 10328374 or 1447604;
														g = nil;
													else
														g = u[T[1]];
														c = "I,n?\193\009l4\167\008\128\184\169\185Q*v\142\210";
														F = u[T[2]];
														m = 22810008112023;
														M = u[T[3]];
														D = p(M, X, c, m);
														M, c, m = nil, nil, nil;
														s = F[D];
														F, D = nil, nil;
														M = "tostring";
														F = X[M];
														M = nil;
														M = p(F, X, J);
														F = nil;
														v = s .. M;
														M, s = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 1740202;
													end;
												end;
											else
												if 12757898.5 > H then
													if 12678655 > H then
														if 12618185 > H then
															z = 1;
															g = K == z;
															z = nil;
															H = g and 11590285 or 5868115;
															g = nil;
														elseif 12659611.5 > H then
															g, z, v = x, q, n;
															g[z] = v;
															g, z, v = nil, nil, nil;
															H = 9939123;
														else
															g = 1;
															z = g;
															g = nil;
															g = #q;
															v = g;
															g = nil;
															g = 1;
															s = g;
															g = nil;
															z = N(z) or I("\'for\' initial value must be a number");
															g = 0;
															v = N(v) or I("\'for\' limit must be a number");
															s = N(s) or I("\'for\' step must be a number");
															F = s < g;
															g = nil;
															g = z - s;
															z = nil;
															H = 6570422;
														end;
													else
														if H < 12702090.5 then
															H = 11608259;
														else
															z = 11;
															g = J == z;
															z = nil;
															H = g and 5341922 or 1115416;
															g = nil;
														end;
													end;
												else
													if 12807889 > H then
														H = 16051292;
													elseif 12847080.5 > H then
														g = x[q];
														v = x[Q];
														z = 1;
														g[z] = v;
														g, z, v = nil, nil, nil;
														H = 1740202;
													elseif 12891548.5 > H then
														H = 11496508;
													else
														H = F;
														F = nil;
														z = s;
														s = nil;
														H = 11156061;
													end;
												end;
											end;
										end;
									end;
								else
									if H < 15773146.5 then
										if 15161416.5 > H then
											if H < 14915364.5 then
												if 14828120 > H then
													if H > 14768039 then
														if 14819518.5 > H then
															z = 13;
															g = J == z;
															z = nil;
															H = g and 4943893 or 2808246;
															g = nil;
														else
															c = "\237?\240\252\234\157\210\193L~O\144\188\130vle\147\213";
															g = u[T[1]];
															m = 815252238271;
															F = u[T[2]];
															M = u[T[3]];
															D = p(M, X, c, m);
															M, c, m = nil, nil, nil;
															s = F[D];
															F, D = nil, nil;
															M = "tostring";
															F = X[M];
															M = nil;
															M = p(F, X, J);
															F = nil;
															v = s .. M;
															M, s = nil, nil;
															s = 0;
															z = p(g, X, v, s);
															g, z, v, s = nil, nil, nil, nil;
															H = 1633175;
														end;
													else
														if H < 14600481 then
															g = u[T[1]];
															c = "g\025\009G.\192I\195\165\130\145\011\008a1\183A)\009";
															F = u[T[2]];
															M = u[T[3]];
															m = 9985680821448;
															D = p(M, X, c, m);
															M, c, m = nil, nil, nil;
															s = F[D];
															F, D = nil, nil;
															M = "tostring";
															F = X[M];
															M = nil;
															M = p(F, X, J);
															F = nil;
															v = s .. M;
															M, s = nil, nil;
															s = 0;
															z = p(g, X, v, s);
															g, z, v, s = nil, nil, nil, nil;
															H = 1324089;
														elseif 14670175 > H then
															Z = nil;
															Z = nil;
															j = nil;
															j = nil;
															G = nil;
															G = nil;
															x = nil;
															x = nil;
															n = nil;
															n = nil;
															P = nil;
															P = nil;
															b = nil;
															b = nil;
															w = nil;
															w = nil;
															A = nil;
															A = nil;
															J = nil;
															J = nil;
															q = nil;
															q = nil;
															Q = nil;
															Q = nil;
															L = nil;
															L = nil;
															K = nil;
															K = nil;
															h = nil;
															h = nil;
															C = nil;
															C = nil;
															o = nil;
															o = nil;
															r = l();
															H = nil;
														else
															H = 15463468;
														end;
													end;
												else
													if 14851761 > H then
														F, m = H, 1;
														c = Q[m];
														m = nil;
														D = x[c];
														c = nil;
														c = nil;
														M = D == c;
														c, D = nil, nil;
														H, s = M and 9634215 or 15007984, M;
														M = nil;
													elseif H < 14884116.5 then
														g = u[T[1]];
														F = u[T[2]];
														m = 32169847011140;
														M = u[T[3]];
														c = "\156\243\228W5\167\148\253\001\241!T\002C\220\186\173\170\224";
														D = p(M, X, c, m);
														M, c, m = nil, nil, nil;
														s = F[D];
														F, D = nil, nil;
														M = "tostring";
														F = X[M];
														M = nil;
														M = p(F, X, J);
														F = nil;
														v = s .. M;
														M, s = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 5053270;
													elseif 14896167.5 > H then
														c = "y}\191qCR9\223\027\151\207\237\132\146\135\150\255\236i";
														g = u[T[1]];
														F = u[T[2]];
														m = 20376202288727;
														M = u[T[3]];
														D = p(M, X, c, m);
														M, c, m = nil, nil, nil;
														s = F[D];
														F, D = nil, nil;
														M = "tostring";
														F = X[M];
														M = nil;
														M = p(F, X, J);
														F = nil;
														v = s .. M;
														M, s = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 2219901;
													else
														H = 2227819;
													end;
												end;
											else
												if 15079932 > H then
													if 14969845 > H then
														m = 1;
														c = L[m];
														m = nil;
														D = x[c];
														c = nil;
														c = 1;
														M = D == c;
														c, D = nil, nil;
														s = M;
														M = nil;
														H = 13374726;
													elseif 15015492 > H then
														m = 1;
														c = Q[m];
														m = nil;
														D = x[c];
														c = nil;
														c = 1;
														M = D == c;
														c, D = nil, nil;
														s = M;
														M = nil;
														H = 9634215;
													elseif 15046343.5 > H then
														a = 1;
														m = C[a];
														a = nil;
														a = 1;
														c = m == a;
														a, m = nil, nil;
														M = c;
														c = nil;
														H = 16695884;
													else
														H = 2514950;
													end;
												else
													if 15096652 > H then
														H = 8792457;
													elseif H < 15106955.5 then
														z = -1;
														g = K == z;
														z = nil;
														H = g and 12449144 or 7530696;
														g = nil;
													elseif 15133271 > H then
														z = 37;
														g = J <= z;
														z = nil;
														H = g and 9007216 or 8956186;
														g = nil;
													else
														z = 49;
														g = J <= z;
														z = nil;
														H = g and 9794609 or 1645795;
														g = nil;
													end;
												end;
											end;
										else
											if H < 15395557.5 then
												if H > 15328594.5 then
													if 15337651 > H then
														g = u[T[1]];
														m, c = 26405472324876, "\225\221w\154\027\250\201\012gy\021\220\218\226\003J\206m\243";
														F = u[T[2]];
														M = u[T[3]];
														D = p(M, X, c, m);
														M, c, m = nil, nil, nil;
														s = F[D];
														F, D = nil, nil;
														M = "tostring";
														F = X[M];
														M = nil;
														M = p(F, X, J);
														F = nil;
														v = s .. M;
														M, s = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 10804853;
													elseif 15347607 > H then
														H = 12878790;
													elseif H < 15361813.5 then
														z = 47;
														g = J <= z;
														z = nil;
														H = g and 7021482 or 2698075;
														g = nil;
													else
														H = g and 554536 or 6834070;
														g = nil;
													end;
												else
													if 15273607 > H then
														if H < 15185097 then
															M, g = not F, g + s;
															z = v >= g;
															z = M and z;
															M = g >= v;
															M = F and M;
															z = M or z;
															M = nil;
															M = 5548351;
															H = z and M;
															M, z = nil, nil;
															z = 4834318;
															H = H or z;
															z = nil;
														elseif 15234731.5 > H then
															H = 2586683;
														else
															z = q;
															s = x[Q];
															g = x;
															F = x[L];
															v = s + F;
															F, s = nil, nil;
															g[z] = v;
															g, z, v = nil, nil, nil;
															H = 10224348;
														end;
													else
														if 15304351 > H then
															s, F = z(v, s);
															H = s and 15909798 or 4345943;
														else
															g, z = x, q;
															s = x[Q];
															F = x[L];
															v = s >= F;
															F, s = nil, nil;
															g[z] = v;
															g, z, v = nil, nil, nil;
															H = 3566702;
														end;
													end;
												end;
											else
												if H < 15589819 then
													if 15440112.5 > H then
														z = 1;
														g = j[q];
														v = x[Q];
														g[z] = v;
														g, z, v = nil, nil, nil;
														H = 2057946;
													elseif H < 15485700.5 then
														H = 14062093;
													elseif 15542889 > H then
														M, z = 1, q;
														F = L[M];
														g = x;
														M = nil;
														s = x[F];
														F = nil;
														v = p(h, X, s);
														s = nil;
														g[z] = v;
														g, z, v = nil, nil, nil;
														H = 8875064;
													else
														H = 14364008;
													end;
												else
													if H < 15621738 then
														x, j, G, n, b, Z = Y[4], Y[2], Y[3], Y[5], 630307, Y[1];
														P = Z[b];
														b = nil;
														w = 16412474;
														b = Z[w];
														w = nil;
														J = nil;
														L, C, q, h, w = nil, nil, nil, nil, 1;
														Q = nil;
														K, A = nil, nil;
														o = nil;
														H = 3179404;
													elseif 15658188 > H then
														z = 21;
														g = J == z;
														z = nil;
														H = g and 8228684 or 4331065;
														g = nil;
													elseif 15716757 > H then
														g = u[T[1]];
														c = "\163b\0217um\167B\186\213g\175\025\235\130W[&q";
														F = u[T[2]];
														M = u[T[3]];
														m = 21105035376785;
														D = p(M, X, c, m);
														M, c, m = nil, nil, nil;
														s = F[D];
														F, D = nil, nil;
														M = "tostring";
														F = X[M];
														M = nil;
														M = p(F, X, J);
														F = nil;
														v = s .. M;
														M, s = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 7105855;
													else
														g, z, v = x, L, h;
														g[z] = v;
														g, z, v = nil, nil, nil;
														H = 1633175;
													end;
												end;
											end;
										end;
									else
										if H > 16258563.5 then
											if H < 16501872.5 then
												if H > 16470347 then
													if 16479744.5 > H then
														z = 40;
														g = J == z;
														z = nil;
														H = g and 12244915 or 5378096;
														g = nil;
													elseif H < 16483665 then
														z = 20;
														g = J <= z;
														z = nil;
														H = g and 4426442 or 15641683;
														g = nil;
													elseif 16493468.5 > H then
														H = nil;
														r = l(G);
													else
														q, L, Q, w = nil, nil, nil, nil;
														q, J = 0, -12002041;
														w = { [J] = q };
														q, J = nil, nil;
														b = w;
														w = nil;
														J = 67417;
														w = Z[J];
														J = nil;
														H = w and 6028354 or 2787202;
														w = nil;
													end;
												else
													if 16360129.5 > H then
														H = nil;
														r = l(x);
													elseif 16413648.5 > H then
														z = 33;
														g = J <= z;
														z = nil;
														H = g and 4522605 or 13120114;
														g = nil;
													elseif H < 16443830.5 then
														m = 24939274054771;
														g = u[T[1]];
														c = "\025\150\208\195D5\200B\181N\004\028(\152\129\014I\011\023";
														F = u[T[2]];
														M = u[T[3]];
														D = p(M, X, c, m);
														M, c, m = nil, nil, nil;
														s = F[D];
														F, D = nil, nil;
														M = "tostring";
														F = X[M];
														M = nil;
														M = p(F, X, J);
														F = nil;
														v = s .. M;
														M, s = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 9126185;
													else
														H = 10357794;
													end;
												end;
											else
												if H > 16644109 then
													if 16673555 > H then
														H = 1324089;
													elseif H < 16700594 then
														H = D;
														D = nil;
														s = M;
														M = nil;
														H = 14365094;
													elseif 16708790.5 > H then
														v, g, z = G, x, q;
														g[z] = v;
														g, z, v = nil, nil, nil;
														H = 1540549;
													else
														z, g, v = q, x, h;
														g[z] = v;
														g, z, v = nil, nil, nil;
														g = u[T[8]];
														v = x[Q];
														z = p(g, X, v);
														g, v = nil, nil;
														h = z;
														z = nil;
														z = nil;
														g = h == z;
														z = nil;
														H = g and 1204379 or 9670406;
														g = nil;
													end;
												else
													if H < 16524417.5 then
														H = n and 11702194 or 10597766;
														n = nil;
													elseif 16547831 > H then
														g = x[q];
														h = g;
														g = nil;
														z = u[T[4]];
														g, H = z, z and 11414410 or 3749134;
														z = nil;
													elseif 16592895.5 > H then
														z = 32;
														g = J <= z;
														z = nil;
														H = g and 11777236 or 5401452;
														g = nil;
													else
														H = F;
														F = nil;
														z = s;
														s = nil;
														H = 14429115;
													end;
												end;
											end;
										else
											if H > 16017712 then
												if H < 16082790.5 then
													if 16026462 > H then
														H = g and 5732024 or 9347527;
														g = nil;
													elseif H < 16039461.5 then
														H = 13952708;
													elseif 16065913.5 > H then
														H = 14193897;
													else
														z = 7;
														g = J == z;
														z = nil;
														H = g and 3454622 or 15674693;
														g = nil;
													end;
												else
													if H < 16100380.5 then
														g = x[q];
														z = x[Q];
														C = z;
														z = nil;
														h = g;
														g = nil;
														z = u[T[4]];
														g, H = z, z and 8383538 or 9473184;
														z = nil;
													elseif H < 16136569 then
														z = u[T[9]];
														s, M = 1, -12002041;
														F = C[M];
														M = nil;
														v = l(p(z, X, C, s, F));
														z, s, F = nil, nil, nil;
														g = p(h, X, i(v));
														g, v = nil, nil;
														H = 3908487;
													elseif 16178649 > H then
														H = 10803629;
													else
														J = nil;
														J = nil;
														K = nil;
														K = nil;
														h = nil;
														h = nil;
														H = 234409;
													end;
												end;
											else
												if H < 15927973 then
													if H > 15864335.5 then
														if H < 15901614 then
															C, g = n, 1;
															o = K[g];
															g = nil;
															g = h;
															C[o] = g;
															C, o, g = nil, nil, nil;
															H = 16199875;
														else
															M, g, a = h, s, -12002041;
															m = h[a];
															D = -12002041;
															a = nil;
															a = 1;
															c = m + a;
															a, m = nil, nil;
															M[D] = c;
															M, D, c = nil, nil, nil;
															c, M = -12002041, h;
															D = h[c];
															c = nil;
															c = x[F];
															M[D] = c;
															M, D, c = nil, nil, nil;
															g = nil;
															g = nil;
															F = nil;
															F = nil;
															H = 15280870;
														end;
													else
														if H < 15788796 then
															m, F = 1, H;
															c = L[m];
															m = nil;
															D = x[c];
															c = nil;
															c = nil;
															M = D == c;
															c, D = nil, nil;
															H, s = M and 13374726 or 14931706, M;
															M = nil;
														elseif H < 15812680.5 then
															H = 9519078;
														else
															c, m = "\237w\2516..0o,xu\216\189\142\020\165\159:\174", 32431016842239;
															g = u[T[1]];
															F = u[T[2]];
															M = u[T[3]];
															D = p(M, X, c, m);
															M, c, m = nil, nil, nil;
															s = F[D];
															F, D = nil, nil;
															M = "tostring";
															F = X[M];
															M = nil;
															M = p(F, X, J);
															F = nil;
															v = s .. M;
															M, s = nil, nil;
															s = 0;
															z = p(g, X, v, s);
															g, z, v, s = nil, nil, nil, nil;
															H = 1909644;
														end;
													end;
												else
													if H < 15950772.5 then
														H = g and 14275040 or 1956164;
														g = nil;
													elseif 15978732 > H then
														c = "\176)fZ \157\016\201\205^\238\129\182`\193\156\146\021A";
														g = u[T[1]];
														F = u[T[2]];
														M = u[T[3]];
														m = 11287747704304;
														D = p(M, X, c, m);
														M, c, m = nil, nil, nil;
														s = F[D];
														F, D = nil, nil;
														M = "tostring";
														F = X[M];
														M = nil;
														M = p(F, X, J);
														F = nil;
														v = s .. M;
														M, s = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 15790120;
													elseif 16006099 > H then
														s = 1;
														v = L[s];
														s = nil;
														z = x[v];
														v = nil;
														F = 2;
														s = L[F];
														F = nil;
														v = x[s];
														s = nil;
														g = p(h, X, z, v);
														g, z, v = nil, nil, nil;
														H = 10543035;
													else
														v, z, g = false, q, x;
														g[z] = v;
														g, z, v = nil, nil, nil;
														H = 5441050;
													end;
												end;
											end;
										end;
									end;
								end;
							end;
						else
							if H < 4169285.5 then
								if H < 2034813.5 then
									if 1269905.5 > H then
										if H > 680645 then
											if 1060368 > H then
												if 983360.5 > H then
													if H < 922570.5 then
														if 786690 > H then
															g, z = x, q;
															s = j[Q];
															F = 1;
															v = s[F];
															s, F = nil, nil;
															g[z] = v;
															g, z, v = nil, nil, nil;
															H = 637079;
														elseif H < 880312.5 then
															s, z, F, g = -12002041, q, 1, x;
															v = { [s] = F, G };
															F, s = nil, nil;
															g[z] = v;
															g, z, v = nil, nil, nil;
															H = 1540549;
														else
															z = 3;
															g = J <= z;
															z = nil;
															H = g and 12078881 or 11774841;
															g = nil;
														end;
													else
														if 954498.5 > H then
															H = 5625435;
														else
															H = 15577845;
														end;
													end;
												else
													if H < 1003014.5 then
														H = v;
														v = nil;
														g = z;
														z = nil;
														H = 15946148;
													elseif 1033365 > H then
														s = x[Q];
														v, g, z = not s, x, q;
														s = nil;
														g[z] = v;
														g, z, v = nil, nil, nil;
														H = 3353987;
													elseif 1053979.5 > H then
														z = q;
														s = x[Q];
														F = x[L];
														v = s - F;
														g = x;
														F, s = nil, nil;
														g[z] = v;
														g, z, v = nil, nil, nil;
														H = 8212089;
													else
														H = 10357794;
													end;
												end;
											else
												if H < 1204940 then
													if H < 1090151.5 then
														v, F, s, g = nil, nil, nil, nil;
														H = 4754856;
													elseif H < 1140036.5 then
														c = "u\247\178pk\145\245\147\158\163L\255\240Pr\181\203\199Y";
														g = u[T[1]];
														m = 26234038042176;
														F = u[T[2]];
														M = u[T[3]];
														D = p(M, X, c, m);
														M, c, m = nil, nil, nil;
														s = F[D];
														F, D = nil, nil;
														M = "tostring";
														F = X[M];
														M = nil;
														M = p(F, X, J);
														F = nil;
														v = s .. M;
														M, s = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 12986203;
													elseif 1184518 > H then
														H = 13463442;
													else
														c = 34364106645698;
														g = u[T[1]];
														D = "C,\2170,!\144\184\171\175\175\194\023\177=\184$U\195\165\174\017\254\155\2144\129\185";
														s = u[T[2]];
														F = u[T[3]];
														M = p(F, X, D, c);
														F, D, c = nil, nil, nil;
														v = s[M];
														s, M = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 9670406;
													end;
												else
													if 1213964 > H then
														n = nil;
														G, j = Y[3], Y[2];
														x = l(W(4, i(Y)));
														b, Z = 13015127, Y[1];
														P = Z[b];
														b = nil;
														b = nil;
														q = 67417;
														J = Z[q];
														q = nil;
														A = not J;
														J = nil;
														H, w = A and 7381899 or 7305750, A;
														A = nil;
													elseif H < 1229172 then
														r = l();
														H = nil;
													elseif 1247495.5 > H then
														H = 14724680;
													else
														g = u[T[1]];
														m = 8874655483994;
														F = u[T[2]];
														c = "G\245\009\193\220\200\182\188\0124\233\"\207\001\156<b\232\014";
														M = u[T[3]];
														D = p(M, X, c, m);
														M, c, m = nil, nil, nil;
														s = F[D];
														F, D = nil, nil;
														M = "tostring";
														F = X[M];
														M = nil;
														M = p(F, X, J);
														F = nil;
														v = s .. M;
														M, s = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 11319431;
													end;
												end;
											end;
										else
											if H < 340907 then
												if 238403 > H then
													if H < 219026.5 then
														if 136051 > H then
															z = 25;
															g = J <= z;
															z = nil;
															H = g and 1700957 or 4170706;
															g = nil;
														elseif 183563.5 > H then
															z = 22;
															g = J <= z;
															z = nil;
															H = g and 5639387 or 10279924;
															g = nil;
														else
															z = nil;
															z = nil;
															M = nil;
															M = nil;
															H = 9347743;
														end;
													else
														if 233468.5 > H then
															v, F, s, g = nil, nil, nil, nil;
															z = q;
															v = u[T[6]];
															g = x;
															s = p(v, X, h, C, G);
															v = nil;
															g[z] = s;
															g, z, s = nil, nil, nil;
															H = 6357319;
														else
															w, K = w + Q, not L;
															J = w <= q;
															J = K and J;
															K = q <= w;
															K = L and K;
															J = K or J;
															K = nil;
															K = 3659201;
															H = J and K;
															K, J = nil, nil;
															J = 16501773;
															H = H or J;
															J = nil;
														end;
													end;
												else
													if H < 249244 then
														g = u[T[1]];
														F = u[T[2]];
														M = u[T[3]];
														m, c = 31935851718936, "\197\229Ca 7\223\171\160\172\188\223\144,{\241\214|3";
														D = p(M, X, c, m);
														M, c, m = nil, nil, nil;
														s = F[D];
														F, D = nil, nil;
														M = "tostring";
														F = X[M];
														M = nil;
														M = p(F, X, J);
														F = nil;
														v = s .. M;
														M, s = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 9939123;
													elseif 265206 > H then
														z = -1;
														g = K == z;
														z = nil;
														H = g and 1564937 or 3546819;
														g = nil;
													elseif 306508.5 > H then
														z = 15;
														g = J == z;
														z = nil;
														H = g and 5555750 or 12086075;
														g = nil;
													else
														H = v;
														v = nil;
														g = z;
														z = nil;
														H = 10153377;
													end;
												end;
											else
												if 465419.5 > H then
													if 349726 > H then
														H = 975312;
													elseif H < 367241 then
														z = 50;
														g = J == z;
														z = nil;
														H = g and 14084994 or 1514366;
														g = nil;
													elseif H < 392876.5 then
														F, s, g, z = 1, -12002041, x, q;
														v = { [s] = F, G };
														F, s = nil, nil;
														g[z] = v;
														g, z, v = nil, nil, nil;
														H = 11520183;
													else
														g = u[T[1]];
														F = u[T[2]];
														M = u[T[3]];
														m, c = 26092268779914, "\149\163\237bF8\0220\218\195\029\014sz\027\202\137\023N";
														D = p(M, X, c, m);
														M, c, m = nil, nil, nil;
														s = F[D];
														F, D = nil, nil;
														M = "tostring";
														F = X[M];
														M = nil;
														M = p(F, X, J);
														F = nil;
														v = s .. M;
														M, s = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 10224348;
													end;
												else
													if 538885 > H then
														z = 6;
														g = J == z;
														z = nil;
														H = g and 12463393 or 3050676;
														g = nil;
													elseif H < 564469.5 then
														H = nil;
														r = l(G);
													elseif 605741 > H then
														j = u[T[1]];
														Z = l(W(1, i(Y)));
														x = u[T[2]];
														n = u[T[3]];
														P = u[T[4]];
														G = l(p(j, X, x, n, P, i(Z)));
														j, x, n, P = nil, nil, nil, nil;
														r = l(i(G));
														G = nil;
														H = nil;
													else
														H = 14193897;
													end;
												end;
											end;
										end;
									else
										if 1695864 > H then
											if 1527457.5 > H then
												if H > 1366149 then
													if 1411320.5 > H then
														F, m = H, 1;
														c = L[m];
														m = nil;
														D = x[c];
														c = nil;
														c = nil;
														M = D == c;
														c, D = nil, nil;
														H, s = M and 13374145 or 9577280, M;
														M = nil;
													elseif 1460607.5 > H then
														c, m = "<\190\012\236\026\236\166\132J\248\007\224\244\249\197Wg\175\003", 31838603903039;
														g = u[T[1]];
														F = u[T[2]];
														M = u[T[3]];
														D = p(M, X, c, m);
														M, c, m = nil, nil, nil;
														s = F[D];
														F, D = nil, nil;
														M = "tostring";
														F = X[M];
														M = nil;
														M = p(F, X, J);
														F = nil;
														v = s .. M;
														M, s = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 12579118;
													elseif H < 1493988.5 then
														H = 10793241;
													else
														m = 21671139933736;
														g = u[T[1]];
														F = u[T[2]];
														M = u[T[3]];
														c = "\157\255.\187\224G\142\137\155jk-\198\241E\212x^-";
														D = p(M, X, c, m);
														M, c, m = nil, nil, nil;
														s = F[D];
														F, D = nil, nil;
														M = "tostring";
														F = X[M];
														M = nil;
														M = p(F, X, J);
														F = nil;
														v = s .. M;
														M, s = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 15090177;
													end;
												else
													if H > 1328908 then
														if H < 1343093.5 then
															g, z, v = x, q, {};
															g[z] = v;
															g, z, v = nil, nil, nil;
															H = 343118;
														else
															H = 11000595;
														end;
													else
														if H < 1302413 then
															c, m = "~\009M\242\162t\137\000\025.\134\229c\n\007\139\148\144\190", 7234238015612;
															g = u[T[1]];
															F = u[T[2]];
															M = u[T[3]];
															D = p(M, X, c, m);
															M, c, m = nil, nil, nil;
															s = F[D];
															F, D = nil, nil;
															M = "tostring";
															F = X[M];
															M = nil;
															M = p(F, X, J);
															F = nil;
															v = s .. M;
															M, s = nil, nil;
															s = 0;
															z = p(g, X, v, s);
															g, z, v, s = nil, nil, nil, nil;
															H = 12260998;
														elseif 1326489.5 > H then
															H = 8527741;
														else
															r = l(G);
															H = nil;
														end;
													end;
												end;
											else
												if 1636210.5 > H then
													if 1552743 > H then
														H = 16651226;
													elseif 1568790 > H then
														v = u[T[5]];
														g, c, z = x, 1, q;
														D = L[c];
														c = nil;
														M = x[D];
														D = nil;
														m = 2;
														c = L[m];
														m = nil;
														D = x[c];
														c = nil;
														a = 3;
														m = L[a];
														a = nil;
														c = x[m];
														m = nil;
														F = l(p(h, X, M, D, c));
														M, D, c = nil, nil, nil;
														s = p(v, X, i(F));
														v, F = nil, nil;
														g[z] = s;
														g, z, s = nil, nil, nil;
														H = 16651226;
													elseif H < 1602909 then
														J = 1;
														q = J;
														J = nil;
														Q = -12002041;
														J = b[Q];
														Q = nil;
														Q = J;
														J = nil;
														J = 1;
														L = J;
														J = nil;
														q = N(q) or I("\'for\' initial value must be a number");
														J = 0;
														Q = N(Q) or I("\'for\' limit must be a number");
														L = N(L) or I("\'for\' step must be a number");
														K = J > L;
														J = nil;
														J = q - L;
														q = nil;
														H = 14140189;
													else
														H = 1164657;
													end;
												else
													if H < 1642520.5 then
														g = u[T[1]];
														c = "$\130>\162\252&`.{\023\239w67(\193B\014\220";
														F = u[T[2]];
														m = 3697986970408;
														M = u[T[3]];
														D = p(M, X, c, m);
														M, c, m = nil, nil, nil;
														s = F[D];
														F, D = nil, nil;
														M = "tostring";
														F = X[M];
														M = nil;
														M = p(F, X, J);
														F = nil;
														v = s .. M;
														M, s = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 2382635;
													elseif H < 1651256 then
														z = 53;
														g = J <= z;
														z = nil;
														H = g and 7888325 or 4720673;
														g = nil;
													elseif H < 1673791.5 then
														z = 18;
														g = J <= z;
														z = nil;
														H = g and 9083950 or 16482166;
														g = nil;
													else
														H = 3990066;
													end;
												end;
											end;
										else
											if H > 1861972 then
												if H < 1928087.5 then
													if H < 1877233.5 then
														M, z = x, g;
														D = q[z];
														c = nil;
														M[D] = c;
														M, D, c = nil, nil, nil;
														z = nil;
														z = nil;
														H = 6570422;
													elseif 1889373.5 > H then
														z = 53;
														g = J == z;
														z = nil;
														H = g and 9766787 or 6270030;
														g = nil;
													elseif 1903856 > H then
														v = H;
														F = u[T[4]];
														s = h == F;
														F = nil;
														H, z = s and 14828601 or 8303482, s;
														s = nil;
													else
														H = 2871982;
													end;
												else
													if H < 1951347.5 then
														J = w;
														K = P[J];
														h = nil;
														C = J <= A;
														H = C and 2656347 or 2620484;
														C = nil;
													elseif 1969428.5 > H then
														s = 1;
														v = Q[s];
														s = nil;
														z = x[v];
														v = nil;
														F = 2;
														s = Q[F];
														F = nil;
														v = x[s];
														s = nil;
														g = l(p(h, X, z, v));
														z, v = nil, nil;
														r = l(i(g));
														g = nil;
														H = nil;
													elseif H < 2005710 then
														z = 31;
														g = J <= z;
														z = nil;
														H = g and 5018890 or 11212497;
														g = nil;
													else
														H = 11496508;
													end;
												end;
											else
												if H < 1748499 then
													if H > 1720504 then
														if H < 1735370.5 then
															g, z = x, q;
															v = u[T[5]];
															F = l(p(h, X));
															s = p(v, X, i(F));
															v, F = nil, nil;
															g[z] = s;
															g, z, s = nil, nil, nil;
															H = 14899023;
														else
															H = 12688791;
														end;
													else
														if 1700909.5 > H then
															m = 1974617546666;
															g = u[T[1]];
															c = "\243\002o\170\028B\162\141\233\225\001&\005\177$\223\171\004g";
															F = u[T[2]];
															M = u[T[3]];
															D = p(M, X, c, m);
															M, c, m = nil, nil, nil;
															s = F[D];
															F, D = nil, nil;
															M = "tostring";
															F = X[M];
															M = nil;
															M = p(F, X, J);
															F = nil;
															v = s .. M;
															M, s = nil, nil;
															s = 0;
															z = p(g, X, v, s);
															g, z, v, s = nil, nil, nil, nil;
															H = 6100696;
														elseif H < 1705713 then
															z = 23;
															g = J <= z;
															z = nil;
															H = g and 161602 or 7595959;
															g = nil;
														else
															z, g, v = q, x, G;
															g[z] = v;
															g, z, v = nil, nil, nil;
															H = 10996046;
														end;
													end;
												else
													if H < 1761854 then
														F, c = H, -12002041;
														D = C[c];
														c = nil;
														c = 0;
														M = D == c;
														c, D = nil, nil;
														H, s = M and 16636992 or 14395242, M;
														M = nil;
													elseif H < 1779915 then
														H = 1473611;
													elseif 1821537 > H then
														z = 49;
														g = J == z;
														z = nil;
														H = g and 8296336 or 2362874;
														g = nil;
													else
														z = 14;
														g = J == z;
														z = nil;
														H = g and 8989826 or 1259074;
														g = nil;
													end;
												end;
											end;
										end;
									end;
								else
									if H < 3115040 then
										if H > 2604640.5 then
											if H > 2839759.5 then
												if 2916402.5 > H then
													if 2855707 > H then
														w = {};
														n = w;
														w = nil;
														h = 30634232860736;
														w = u[T[1]];
														q = u[T[2]];
														Q = u[T[3]];
														K = ":";
														L = p(Q, X, K, h);
														Q, K, h = nil, nil, nil;
														J = q[L];
														q, L = nil, nil;
														A = p(w, X, J, i(x));
														w, J = nil, nil;
														w = 1;
														J = w;
														w = nil;
														w = #P;
														q = w;
														w = nil;
														w = 1;
														Q = w;
														w = nil;
														w = 0;
														J = N(J) or I("\'for\' initial value must be a number");
														q = N(q) or I("\'for\' limit must be a number");
														Q = N(Q) or I("\'for\' step must be a number");
														L = w > Q;
														w = nil;
														w = J - Q;
														J = nil;
														H = 10152960;
													elseif H < 2868699 then
														z = 10;
														g = J <= z;
														z = nil;
														H = g and 11957788 or 12715390;
														g = nil;
													elseif H < 2888360 then
														H = 13233441;
													else
														z = 44;
														g = J <= z;
														z = nil;
														H = g and 4449760 or 6746601;
														g = nil;
													end;
												else
													if 2935810 > H then
														g = x[q];
														h = g;
														g = nil;
														z = u[T[4]];
														H, g = z and 10024024 or 15946148, z;
														z = nil;
													elseif 2962300 > H then
														z = 8;
														g = J <= z;
														z = nil;
														H = g and 11611096 or 5435078;
														g = nil;
													elseif H < 3015861.5 then
														M, z, D, a = h, g, -12002041, -12002041;
														m = h[a];
														a = nil;
														a = 1;
														c = m + a;
														a, m = nil, nil;
														M[D] = c;
														M, D, c = nil, nil, nil;
														M, c = h, -12002041;
														D = h[c];
														c = nil;
														c = C[z];
														M[D] = c;
														M, D, c = nil, nil, nil;
														z = nil;
														z = nil;
														H = 3596465;
													else
														m = 20229533533726;
														g = u[T[1]];
														F = u[T[2]];
														M = u[T[3]];
														c = "N\232\011\003\200\006\1528D[\160J\228\026\236\132\175\205\004";
														D = p(M, X, c, m);
														M, c, m = nil, nil, nil;
														s = F[D];
														F, D = nil, nil;
														M = "tostring";
														F = X[M];
														M = nil;
														M = p(F, X, J);
														F = nil;
														v = s .. M;
														M, s = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 15203119;
													end;
												end;
											else
												if H < 2720569.5 then
													if H < 2678495.5 then
														if H < 2638415.5 then
															o = 2;
															C = K[o];
															o = nil;
															H = C and 4707872 or 12121324;
															C = nil;
														elseif 2657631.5 > H then
															C = u[T[1]];
															o = p(C, X, J, i(x));
															C = nil;
															h = o;
															o = nil;
															H = 2620484;
														else
															z = 1;
															o = u[n];
															g = p(o, X, z);
															o, z = nil, nil;
															h = g;
															g = nil;
															H = 10700031;
														end;
													else
														if H < 2706055 then
															z = 48;
															g = J == z;
															z = nil;
															H = g and 12668519 or 11183787;
															g = nil;
														else
															H = 6976293;
														end;
													end;
												else
													if 2757153 > H then
														g = x[q];
														h = g;
														g = nil;
														z = u[T[4]];
														H, g = z and 12554857 or 14545637, z;
														z = nil;
													elseif 2797724 > H then
														w = nil;
														A = w;
														w = nil;
														A = nil;
														A = nil;
														H = 12503653;
													elseif H < 2820883.5 then
														g = u[T[1]];
														F = u[T[2]];
														m, c = 29279829270862, "\167\203M\250n\136\188\214\194\251\233\244_$\167\023\138\186!";
														M = u[T[3]];
														D = p(M, X, c, m);
														M, c, m = nil, nil, nil;
														s = F[D];
														F, D = nil, nil;
														M = "tostring";
														F = X[M];
														M = nil;
														M = p(F, X, J);
														F = nil;
														v = s .. M;
														M, s = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 1055849;
													else
														H = g and 7391493 or 4671996;
														g = nil;
													end;
												end;
											end;
										else
											if H > 2351896 then
												if H > 2545554.5 then
													if 2551928.5 > H then
														m = 1;
														c = L[m];
														F = H;
														m = nil;
														D = x[c];
														c = nil;
														c = nil;
														M = D == c;
														c, D = nil, nil;
														H, s = M and 11531726 or 8108026, M;
														M = nil;
													elseif H < 2571620 then
														w = "table";
														b = X[w];
														w = nil;
														A = u[T[1]];
														Q, L = "\178i\018d-B", 29940717252976;
														J = u[T[2]];
														q = p(J, X, Q, L);
														J, Q, L = nil, nil, nil;
														w = A[q];
														A, q = nil, nil;
														P = b[w];
														b, w = nil, nil;
														x = P;
														P = nil;
														H = 6131905;
													elseif H < 2587740 then
														H = 14154511;
													else
														z = 1;
														g = K == z;
														z = nil;
														H = g and 16705304 or 1540549;
														g = nil;
													end;
												else
													if H < 2372754.5 then
														g = u[T[1]];
														c = "\129\005\251\027\165\162\2420\169}\231\1642Xd\154\184\168\202";
														F = u[T[2]];
														m = 188312203966;
														M = u[T[3]];
														D = p(M, X, c, m);
														M, c, m = nil, nil, nil;
														s = F[D];
														F, D = nil, nil;
														M = "tostring";
														F = X[M];
														M = nil;
														M = p(F, X, J);
														F = nil;
														v = s .. M;
														M, s = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 8070357;
													elseif H < 2448792.5 then
														H = 10793241;
													elseif 2529379.5 > H then
														H = 12878790;
													else
														g, z, v = x, q, nil;
														g[z] = v;
														g, z, v = nil, nil, nil;
														H = 12260998;
													end;
												end;
											else
												if 2223860 > H then
													if H < 2113994.5 then
														if H < 2049423 then
															x = "getfenv";
															G = X[x];
															j = l(W(2, i(Y)));
															Z = Y[1];
															x = nil;
															n = "setfenv";
															x = X[n];
															n = nil;
															n = t();
															u[n] = G;
															G = nil;
															G = t();
															u[G] = x;
															x = nil;
															b = "unpack";
															P = X[b];
															b = nil;
															x, H = P, P and 6131905 or 2556557;
															P = nil;
														elseif H < 2085084.5 then
															H = 8792457;
														else
															g = u[T[1]];
															F = u[T[2]];
															M = u[T[3]];
															c, m = "7oU9\227l&\137\232\136*\140l\207\023]\229\182\219", 25149606754962;
															D = p(M, X, c, m);
															M, c, m = nil, nil, nil;
															s = F[D];
															F, D = nil, nil;
															M = "tostring";
															F = X[M];
															M = nil;
															M = p(F, X, J);
															F = nil;
															v = s .. M;
															M, s = nil, nil;
															s = 0;
															z = p(g, X, v, s);
															g, z, v, s = nil, nil, nil, nil;
															H = 9373143;
														end;
													else
														if 2167833.5 > H then
															g = u[T[1]];
															F = u[T[2]];
															m, c = 13517859341929, "o\244r5\186\235\249-W\222\018\141\164^\016\230\254\245\141";
															M = u[T[3]];
															D = p(M, X, c, m);
															M, c, m = nil, nil, nil;
															s = F[D];
															F, D = nil, nil;
															M = "tostring";
															F = X[M];
															M = nil;
															M = p(F, X, J);
															F = nil;
															v = s .. M;
															M, s = nil, nil;
															s = 0;
															z = p(g, X, v, s);
															g, z, v, s = nil, nil, nil, nil;
															H = 343118;
														else
															H = 6976293;
														end;
													end;
												else
													if H < 2239538.5 then
														H = 14724680;
													elseif 2253359.5 > H then
														v = H;
														F = u[T[4]];
														s = h == F;
														F = nil;
														z, H = s, s and 1756796 or 14429115;
														s = nil;
													elseif 2298189.5 > H then
														H = 1357261;
													else
														z = 52;
														g = J == z;
														z = nil;
														H = g and 7552127 or 7765359;
														g = nil;
													end;
												end;
											end;
										end;
									else
										if H > 3654964 then
											if 3911191 > H then
												if H < 3719148.5 then
													if H < 3657408 then
														H = 10384798;
													elseif 3668004.5 > H then
														J = w;
														K = P[J];
														h = A[J];
														o = 2;
														C = K[o];
														o = nil;
														H = C and 9396593 or 15893430;
														C = nil;
													elseif 3682985.5 > H then
														z = 2;
														g = J <= z;
														z = nil;
														H = g and 5983498 or 911456;
														g = nil;
													else
														F, c = H, -12002041;
														D = C[c];
														c = nil;
														c = 0;
														M = D == c;
														c, D = nil, nil;
														s, H = M, M and 14365094 or 13841651;
														M = nil;
													end;
												else
													if 3754024.5 > H then
														H = g and 16485164 or 14580178;
														g = nil;
													elseif H < 3811624 then
														g = x[q];
														h = g;
														g = nil;
														z = u[T[4]];
														g, H = z, z and 1898068 or 15374358;
														z = nil;
													elseif 3886410 > H then
														z = 5;
														g = J == z;
														z = nil;
														H = g and 10861758 or 5223204;
														g = nil;
													else
														H = 2714035;
													end;
												end;
											else
												if H > 4009087 then
													if 4031016 > H then
														H = 8875064;
													elseif 4079090 > H then
														v = u[T[4]];
														z = h == v;
														v = nil;
														g = z;
														z = nil;
														H = 12226829;
													elseif 4146060.5 > H then
														s = 1;
														v = L[s];
														s = nil;
														z = x[v];
														v = nil;
														g = p(h, X, z);
														g, z = nil, nil;
														H = 8875064;
													else
														m = 24054132522790;
														g = u[T[1]];
														F = u[T[2]];
														c = "\158\139\199o\\w\127a\"V\224Q\r,5\162\192\187X";
														M = u[T[3]];
														D = p(M, X, c, m);
														M, c, m = nil, nil, nil;
														s = F[D];
														F, D = nil, nil;
														M = "tostring";
														F = X[M];
														M = nil;
														M = p(F, X, J);
														F = nil;
														v = s .. M;
														M, s = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 1690866;
													end;
												else
													if 3934911.5 > H then
														v = 0;
														z = x[K];
														g = z > v;
														v, z = nil, nil;
														H = g and 10149947 or 11551501;
														g = nil;
													elseif 3955930.5 > H then
														z = 9;
														g = J <= z;
														z = nil;
														H = g and 2943553 or 2865416;
														g = nil;
													elseif H < 3972999.5 then
														m = 28671688806711;
														g = u[T[1]];
														c = "t\224\175\143\r\162\207\011\145o\178\151<\190\209?\'\220|";
														F = u[T[2]];
														M = u[T[3]];
														D = p(M, X, c, m);
														M, c, m = nil, nil, nil;
														s = F[D];
														F, D = nil, nil;
														M = "tostring";
														F = X[M];
														M = nil;
														M = p(F, X, J);
														F = nil;
														v = s .. M;
														M, s = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 2714035;
													else
														H = 933685;
													end;
												end;
											end;
										else
											if H > 3501936.5 then
												if 3616517 > H then
													if 3546851 > H then
														z = 1;
														g = K == z;
														z = nil;
														H = g and 11160459 or 9426103;
														g = nil;
													elseif 3556792.5 > H then
														g = x[Q];
														h = g;
														g = nil;
														z = u[T[4]];
														H, g = z and 12380250 or 10153377, z;
														z = nil;
													elseif 3581583.5 > H then
														H = 10121231;
													else
														M, g = not F, g + s;
														z = v >= g;
														z = M and z;
														M = v <= g;
														M = F and M;
														z = M or z;
														M = nil;
														M = 2981047;
														H = z and M;
														M, z = nil, nil;
														z = 10545287;
														H = H or z;
														z = nil;
													end;
												else
													if 3641313.5 > H then
														H = 12106370;
													elseif H < 3647519.5 then
														g = u[T[1]];
														c = "\184ZU1\n\225\226\005\235q\145\018l=\157o\160/\161";
														F = u[T[2]];
														m = 27992708478901;
														M = u[T[3]];
														D = p(M, X, c, m);
														M, c, m = nil, nil, nil;
														s = F[D];
														F, D = nil, nil;
														M = "tostring";
														F = X[M];
														M = nil;
														M = p(F, X, J);
														F = nil;
														v = s .. M;
														M, s = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 6357319;
													elseif 3651647 > H then
														m = 4386681425079;
														g = u[T[1]];
														F = u[T[2]];
														M = u[T[3]];
														c = "J/G\186D\215TlLx.\\\028\173\142\158oo\023";
														D = p(M, X, c, m);
														M, c, m = nil, nil, nil;
														s = F[D];
														F, D = nil, nil;
														M = "tostring";
														F = X[M];
														M = nil;
														M = p(F, X, J);
														F = nil;
														v = s .. M;
														M, s = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 11792682;
													else
														z = q;
														s = x[Q];
														F = x[L];
														g = x;
														v = s < F;
														F, s = nil, nil;
														g[z] = v;
														g, z, v = nil, nil, nil;
														H = 1690866;
													end;
												end;
											else
												if H > 3406420.5 then
													if H < 3436465 then
														z = 20;
														g = J == z;
														z = nil;
														H = g and 9618856 or 8466591;
														g = nil;
													elseif H < 3452686 then
														z = 29;
														g = J == z;
														z = nil;
														H = g and 16085046 or 2112223;
														g = nil;
													elseif H < 3455838 then
														z = q;
														s = x[Q];
														g = x;
														v = s[L];
														s = nil;
														g[z] = v;
														g, z, v = nil, nil, nil;
														H = 7105855;
													else
														z = 44;
														g = J == z;
														z = nil;
														H = g and 13284428 or 8055392;
														g = nil;
													end;
												else
													if H < 3364607.5 then
														if 3204295 > H then
															g = true;
															H = g and 7964332 or 14615670;
															g = nil;
														elseif 3291586.5 > H then
															z = 45;
															g = J == z;
															z = nil;
															H = g and 11066169 or 14893312;
															g = nil;
														else
															H = 16051292;
														end;
													else
														if 3382944.5 > H then
															c = "<A8\173\243\196\148\127\145\200\028\186g\129j\163t\030]";
															g = u[T[1]];
															F = u[T[2]];
															M = u[T[3]];
															m = 15487267757811;
															D = p(M, X, c, m);
															M, c, m = nil, nil, nil;
															s = F[D];
															F, D = nil, nil;
															M = "tostring";
															F = X[M];
															M = nil;
															M = p(F, X, J);
															F = nil;
															v = s .. M;
															M, s = nil, nil;
															s = 0;
															z = p(g, X, v, s);
															g, z, v, s = nil, nil, nil, nil;
															H = 12514139;
														else
															z = 30;
															g = J == z;
															z = nil;
															H = g and 16546863 or 13264925;
															g = nil;
														end;
													end;
												end;
											end;
										end;
									end;
								end;
							else
								if H < 6046710 then
									if 5150930.5 > H then
										if H < 4675780.5 then
											if H < 4438101 then
												if 4352022 > H then
													if H < 4306079.5 then
														if 4211156.5 > H then
															z = 27;
															g = J <= z;
															z = nil;
															H = g and 10562391 or 8772619;
															g = nil;
														elseif 4266350.5 > H then
															H = 3655615;
														else
															z, c = g, 3409778;
															D = h[c];
															c = nil;
															M = D[z];
															D = nil;
															m = 1;
															c = M[m];
															m = nil;
															m = 0;
															D = c == m;
															m, c = nil, nil;
															H = D and 10272911 or 12484068;
															D = nil;
														end;
													else
														if 4338504 > H then
															g = u[T[1]];
															F = u[T[2]];
															c = "\191\005_\177>\"\000\002\200\127\008\133\181\235] \168I\129";
															M = u[T[3]];
															m = 3058315186493;
															D = p(M, X, c, m);
															M, c, m = nil, nil, nil;
															s = F[D];
															F, D = nil, nil;
															M = "tostring";
															F = X[M];
															M = nil;
															M = p(F, X, J);
															F = nil;
															v = s .. M;
															M, s = nil, nil;
															s = 0;
															z = p(g, X, v, s);
															g, z, v, s = nil, nil, nil, nil;
															H = 13636849;
														else
															z, v, s = nil, nil, nil;
															z = 0;
															g = L ~= z;
															z = nil;
															H = g and 4679565 or 10398831;
															g = nil;
														end;
													end;
												else
													if H < 4382054.5 then
														g = u[T[1]];
														c = "\161\004\176\1275\2379\223\240\1732\217\191!n\180\223c\179";
														F = u[T[2]];
														M = u[T[3]];
														m = 24301054706625;
														D = p(M, X, c, m);
														M, c, m = nil, nil, nil;
														s = F[D];
														F, D = nil, nil;
														M = "tostring";
														F = X[M];
														M = nil;
														M = p(F, X, J);
														F = nil;
														v = s .. M;
														M, s = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 7436050;
													elseif H < 4408912.5 then
														z = 42;
														g = J <= z;
														z = nil;
														H = g and 5162933 or 15155758;
														g = nil;
													elseif 4419129.5 > H then
														H = 5157737;
													else
														z = 19;
														g = J <= z;
														z = nil;
														H = g and 4615364 or 3422180;
														g = nil;
													end;
												end;
											else
												if 4622874.5 > H then
													if H < 4450720 then
														z = 43;
														g = J <= z;
														z = nil;
														H = g and 14523559 or 3457054;
														g = nil;
													elseif 4487142.5 > H then
														s = x[Q];
														g = x;
														F = x[L];
														v = s .. F;
														z = q;
														F, s = nil, nil;
														g[z] = v;
														g, z, v = nil, nil, nil;
														H = 12800407;
													elseif 4568984.5 > H then
														z = 33;
														g = J == z;
														z = nil;
														H = g and 12815371 or 13147153;
														g = nil;
													else
														z = 19;
														g = J == z;
														z = nil;
														H = g and 4772522 or 3375228;
														g = nil;
													end;
												else
													if 4642343 > H then
														H = 16157423;
													elseif H < 4659942.5 then
														H = F;
														F = nil;
														z = s;
														s = nil;
														H = 991409;
													elseif 4668790 > H then
														z = 27;
														g = J == z;
														z = nil;
														H = g and 7270055 or 13953023;
														g = nil;
													else
														z = -1;
														g = K == z;
														z = nil;
														H = g and 4708192 or 13297085;
														g = nil;
													end;
												end;
											end;
										else
											if 4803420 > H then
												if 4737062 > H then
													if 4711151.5 > H then
														if H < 4693718.5 then
															g = x[L];
															C = g;
															g = nil;
															g = 1;
															z = g;
															g = nil;
															v = -12002041;
															g = C[v];
															v = nil;
															v = g;
															g = nil;
															g = 1;
															s = g;
															g = nil;
															z = N(z) or I("\'for\' initial value must be a number");
															v = N(v) or I("\'for\' limit must be a number");
															g = 0;
															s = N(s) or I("\'for\' step must be a number");
															F = g > s;
															g = nil;
															g = z - s;
															z = nil;
															H = 3596465;
														elseif H < 4708032 then
															g, C = 1, n;
															o = K[g];
															g = nil;
															g = { h };
															C[o] = g;
															C, o, g = nil, nil, nil;
															H = 14463257;
														else
															v = u[T[5]];
															c, g = 1, x;
															D = L[c];
															z = q;
															c = nil;
															M = x[D];
															D = nil;
															m = 2;
															c = L[m];
															m = nil;
															D = x[c];
															c = nil;
															F = l(p(h, X, M, D));
															M, D = nil, nil;
															s = p(v, X, i(F));
															v, F = nil, nil;
															g[z] = s;
															g, z, s = nil, nil, nil;
															H = 10543035;
														end;
													else
														if H < 4717392 then
															P = u[T[2]];
															n = P;
															P = nil;
															H = 16501972;
														else
															z = 55;
															g = J <= z;
															z = nil;
															H = g and 12937452 or 14305393;
															g = nil;
														end;
													end;
												else
													if 4754153.5 > H then
														H = 2028727;
													elseif 4759157 > H then
														H = 2871982;
													elseif H < 4767990 then
														g = u[T[1]];
														F = u[T[2]];
														c, m = " {w\165\029\249\252\188\254 \234\143\005\219Uv\223\227\145", 24945128198557;
														M = u[T[3]];
														D = p(M, X, c, m);
														M, c, m = nil, nil, nil;
														s = F[D];
														F, D = nil, nil;
														M = "tostring";
														F = X[M];
														M = nil;
														M = p(F, X, J);
														F = nil;
														v = s .. M;
														M, s = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 12800407;
													else
														v, z = 0, -12002041;
														g = { [z] = v };
														v, z = nil, nil;
														h = g;
														g = nil;
														g = u[T[7]];
														F = { p(g, X, Q) };
														s, v, z = F[3], F[2], F[1];
														F, g = nil, nil;
														H = 15280870;
													end;
												end;
											else
												if H < 4989712.5 then
													if H < 4889105.5 then
														v, F, s, g = nil, nil, nil, nil;
														H = 12579118;
													elseif H < 4944327 then
														g = x[q];
														z = x[Q];
														v = x[L];
														r = l(g, z, v);
														g, z, v = nil, nil, nil;
														H = nil;
													elseif H < 4952648 then
														z = 21;
														g = J <= z;
														z = nil;
														H = g and 1656717 or 110500;
														g = nil;
													else
														z = 39;
														g = J <= z;
														z = nil;
														H = g and 15110784 or 14037885;
														g = nil;
													end;
												else
													if 5036080 > H then
														z = 31;
														g = J == z;
														z = nil;
														H = g and 3758915 or 6900869;
														g = nil;
													elseif 5053534.5 > H then
														H = 11608259;
													elseif 5098961.5 > H then
														g = "_ENV";
														o = X[g];
														C = H;
														g = nil;
														H, h = o and 12341484 or 10071944, o;
														o = nil;
													else
														g = x[q];
														h = g;
														g = nil;
														F, v = -12002041, 1;
														g = u[T[9]];
														s = h[F];
														F = nil;
														z = l(p(g, X, h, v, s));
														g, v, s = nil, nil, nil;
														r = l(i(z));
														z = nil;
														H = nil;
													end;
												end;
											end;
										end;
									else
										if H < 5563791 then
											if 5401448.5 > H then
												if H > 5326318.5 then
													if H < 5357187.5 then
														F = 1;
														s = x[Q];
														v = s[F];
														z, g = q, x;
														s, F = nil, nil;
														g[z] = v;
														g, z, v = nil, nil, nil;
														H = 12986203;
													elseif 5375274.5 > H then
														z = 24;
														g = J == z;
														z = nil;
														H = g and 6403437 or 7677384;
														g = nil;
													elseif 5389770.5 > H then
														m = 18774263473934;
														g = u[T[1]];
														c = "?T\018\221{.\148*\161s\239\221D%/\140\205\170I";
														F = u[T[2]];
														M = u[T[3]];
														D = p(M, X, c, m);
														M, c, m = nil, nil, nil;
														s = F[D];
														F, D = nil, nil;
														M = "tostring";
														F = X[M];
														M = nil;
														M = p(F, X, J);
														F = nil;
														v = s .. M;
														M, s = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 14365557;
													else
														r = l(G);
														H = nil;
													end;
												else
													if H < 5242923.5 then
														if 5160335 > H then
															H = 4753451;
														elseif H < 5193068.5 then
															z = 35;
															g = J <= z;
															z = nil;
															H = g and 16548799 or 4960535;
															g = nil;
														else
															g = u[T[1]];
															F = u[T[2]];
															c = "\174\165Q\225\249\0173\135-\147\157J\228/EUK\162\131";
															M = u[T[3]];
															m = 27078995907283;
															D = p(M, X, c, m);
															M, c, m = nil, nil, nil;
															s = F[D];
															F, D = nil, nil;
															M = "tostring";
															F = X[M];
															M = nil;
															M = p(F, X, J);
															F = nil;
															v = s .. M;
															M, s = nil, nil;
															s = 0;
															z = p(g, X, v, s);
															g, z, v, s = nil, nil, nil, nil;
															H = 6126885;
														end;
													else
														if H < 5286679 then
															z = 25;
															g = J == z;
															z = nil;
															H = g and 9097648 or 14827639;
															g = nil;
														else
															F = u[T[4]];
															s = h == F;
															v = H;
															F = nil;
															H, z = s and 15787472 or 6011474, s;
															s = nil;
														end;
													end;
												end;
											else
												if 5438064 > H then
													if 5403412 > H then
														z = 34;
														g = J <= z;
														z = nil;
														H = g and 16403007 or 7026892;
														g = nil;
													elseif H < 5408822.5 then
														H = v;
														v = nil;
														g = z;
														z = nil;
														H = 9473184;
													elseif H < 5423675.5 then
														z = 38;
														g = J == z;
														z = nil;
														H = g and 1328926 or 2115766;
														g = nil;
													else
														z = 9;
														g = J == z;
														z = nil;
														H = g and 5978154 or 16424290;
														g = nil;
													end;
												else
													if 5448811 > H then
														H = 3636569;
													elseif H < 5502461.5 then
														z = q;
														s = x[Q];
														g = x;
														F = x[L];
														v = s ~= F;
														F, s = nil, nil;
														g[z] = v;
														g, z, v = nil, nil, nil;
														H = 1909644;
													elseif 5552050.5 > H then
														M = x[q];
														z = g;
														c = Q + z;
														m = 1;
														D = c - m;
														m, c = nil, nil;
														c = h[z];
														M[D] = c;
														M, D, c = nil, nil, nil;
														z = nil;
														z = nil;
														H = 15167075;
													else
														z, g = q, x;
														s = x[Q];
														F = x[L];
														v = s / F;
														F, s = nil, nil;
														g[z] = v;
														g, z, v = nil, nil, nil;
														H = 4251607;
													end;
												end;
											end;
										else
											if H < 5846025 then
												if H < 5663970.5 then
													if H < 5613286 then
														if H < 5579020 then
															K = -12002041;
															L = A[K];
															q, J = -12002041, b;
															K = nil;
															K = #P;
															Q = L - K;
															K, L = nil, nil;
															J[q] = Q;
															J, q, Q = nil, nil, nil;
															H = 1572643;
														elseif H < 5593672.5 then
															v, g, z = G, x, q;
															g[z] = v;
															g, z, v = nil, nil, nil;
															H = 11520183;
														else
															v, g, z = G, x, q;
															g[z] = v;
															g, z, v = nil, nil, nil;
															H = 4028108;
														end;
													else
														if 5632411 > H then
															H = 15345945;
														else
															z = 22;
															g = J == z;
															z = nil;
															H = g and 5931697 or 1700862;
															g = nil;
														end;
													end;
												else
													if H < 5697929 then
														H = 1235917;
													elseif 5719664 > H then
														z = 46;
														g = J == z;
														z = nil;
														H = g and 11063985 or 3955933;
														g = nil;
													elseif 5777979.5 > H then
														z = -1;
														g = K == z;
														z = nil;
														H = g and 13040687 or 10670505;
														g = nil;
													else
														j = u[T[1]];
														Z = l(W(1, i(Y)));
														x = 1;
														G = p(j, X, x);
														j, x = nil, nil;
														j = u[T[2]];
														n = u[T[3]];
														P = u[T[4]];
														x = l(p(j, X, n, P, G, i(Z)));
														j, n, P = nil, nil, nil;
														r = l(i(x));
														x = nil;
														H = nil;
													end;
												end;
											else
												if H < 5980826 then
													if H < 5899906 then
														g = p(h, X);
														g = nil;
														H = 14899023;
													elseif 5947368 > H then
														s = x[Q];
														g = x;
														F = x[L];
														v = s ^ F;
														z = q;
														F, s = nil, nil;
														g[z] = v;
														g, z, v = nil, nil, nil;
														H = 6100696;
													elseif 5970596.5 > H then
														z = 12;
														g = J <= z;
														z = nil;
														H = g and 11687693 or 14811398;
														g = nil;
													else
														g = G;
														z = b[q];
														v = x[Q];
														g[z] = v;
														g, z, v = nil, nil, nil;
														H = 9126185;
													end;
												else
													if 5997486 > H then
														z = 1;
														g = J <= z;
														z = nil;
														H = g and 8833631 or 12565179;
														g = nil;
													elseif H < 6019517.5 then
														H = v;
														v = nil;
														g = z;
														z = nil;
														H = 8696268;
													elseif 6027957.5 > H then
														g, z, F, s = x, q, 1, -12002041;
														v = { [s] = F, G };
														F, s = nil, nil;
														g[z] = v;
														g, z, v = nil, nil, nil;
														H = 4028108;
													else
														q = 1;
														J = #P;
														w = J + q;
														q, J = nil, nil;
														Q = -12002041;
														q = A[Q];
														Q = nil;
														Q = #P;
														J = q > Q;
														Q, q = nil, nil;
														H = J and 5571832 or 1572643;
														J = nil;
													end;
												end;
											end;
										end;
									end;
								else
									if H < 7292041.5 then
										if H < 6702882.5 then
											if 6356796 > H then
												if H > 6201129 then
													if 6244141 > H then
														m = 34162759988163;
														g = u[T[1]];
														F = u[T[2]];
														M = u[T[3]];
														c = "\213\156\005\178x\195\151\253\130k\183\239\253fsg4\183\157";
														D = p(M, X, c, m);
														M, c, m = nil, nil, nil;
														s = F[D];
														F, D = nil, nil;
														M = "tostring";
														F = X[M];
														M = nil;
														M = p(F, X, J);
														F = nil;
														v = s .. M;
														M, s = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 3636569;
													elseif 6270487 > H then
														g = u[T[1]];
														F = u[T[2]];
														M = u[T[3]];
														m, c = 23795742418060, "\234i7E\254sS\216\134\005q\235\029\023\215j\160:}";
														D = p(M, X, c, m);
														M, c, m = nil, nil, nil;
														s = F[D];
														F, D = nil, nil;
														M = "tostring";
														F = X[M];
														M = nil;
														M = p(F, X, J);
														F = nil;
														v = s .. M;
														M, s = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 1235917;
													elseif 6313608.5 > H then
														H = 15345945;
													else
														g = u[T[1]];
														F = u[T[2]];
														m, c = 32977281946137, "\209\207@\205\163\232\199\138\153t\227G\159BD\026\244\251@";
														M = u[T[3]];
														D = p(M, X, c, m);
														M, c, m = nil, nil, nil;
														s = F[D];
														F, D = nil, nil;
														M = "tostring";
														F = X[M];
														M = nil;
														M = p(F, X, J);
														F = nil;
														v = s .. M;
														M, s = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 3353987;
													end;
												else
													if H < 6129395 then
														if 6082881 > H then
															Z = Y;
															x = t();
															j = Z[1];
															u[x] = j;
															G = Z[2];
															j = nil;
															j = t();
															u[j] = G;
															G = nil;
															G = f(2040900, { x, j }, X);
															b = "select";
															P = X[b];
															b = nil;
															w = 3;
															b = l(p(P, X, w, i(Z)));
															P, w = nil, nil;
															n = l(p(G, X, i(b)));
															G, b = nil, nil;
															r = l(i(n));
															n = nil;
															H = nil;
														elseif H < 6113790.5 then
															H = 11909621;
														else
															H = 2586683;
														end;
													else
														if 6157955.5 > H then
															P = t();
															u[P] = x;
															x = nil;
															b = "tonumber";
															x = X[b];
															b = nil;
															w = "error";
															b = X[w];
															w = nil;
															w = t();
															u[w] = x;
															x = nil;
															x = t();
															u[x] = b;
															b = nil;
															A = "select";
															b = X[A];
															A = nil;
															J = "ipairs";
															A = X[J];
															J = nil;
															J = t();
															u[J] = b;
															b = nil;
															b = t();
															u[b] = A;
															A = nil;
															A = t();
															q = f(7552688, { J, T[1], T[2] }, X);
															u[A] = q;
															q = nil;
															Q = t();
															q = nil;
															u[Q] = q;
															q = nil;
															q = t();
															L = V(15601793, {
																	x,
																	T[1],
																	T[2],
																	n,
																	A,
																	Q,
																	b,
																	w,
																	P,
																}, X);
															u[q] = L;
															L = nil;
															L = t();
															K = f(1205501, {
																	J,
																	T[1],
																	T[2],
																	A,
																	q,
																}, X);
															u[L] = K;
															K = nil;
															K = y(13805549, { n, G, L }, X);
															u[Q] = K;
															K = nil;
															o = u[n];
															C, h = H, o;
															H = o and 2658916 or 10700031;
															o = nil;
														else
															q, L, Q, w = nil, nil, nil, nil;
															A = nil;
															A = nil;
															H = 12503653;
														end;
													end;
												end;
											else
												if H < 6418254.5 then
													if 6380342.5 > H then
														H = 9519078;
													elseif H < 6403401.5 then
														H = 2028727;
													elseif 6407930 > H then
														g = x[q];
														z = x[Q];
														r = l(g, z);
														g, z = nil, nil;
														H = nil;
													else
														z = 42;
														g = J == z;
														z = nil;
														H = g and 2543809 or 1280737;
														g = nil;
													end;
												else
													if 6497254 > H then
														z = 39;
														g = J == z;
														z = nil;
														H = g and 15266344 or 407605;
														g = nil;
													elseif H < 6604963 then
														M, g = not F, s + g;
														z = v >= g;
														z = M and z;
														M = g >= v;
														M = F and M;
														z = M or z;
														M = nil;
														M = 1873788;
														H = z and M;
														M, z = nil, nil;
														z = 1064887;
														H = H or z;
														z = nil;
													elseif H < 6667492.5 then
														z = 4;
														g = J <= z;
														z = nil;
														H = g and 3676808 or 11480256;
														g = nil;
													else
														g, z = x, q;
														s = x[Q];
														F = x[L];
														v = s > F;
														F, s = nil, nil;
														g[z] = v;
														g, z, v = nil, nil, nil;
														H = 11792682;
													end;
												end;
											end;
										else
											if H > 7064721 then
												if H < 7239660 then
													if H < 7104202.5 then
														z = 55;
														g = J == z;
														z = nil;
														H = g and 1014620 or 6356273;
														g = nil;
													elseif H < 7109978 then
														H = 14154511;
													elseif 7171796.5 > H then
														g = u[T[1]];
														m = 24008237817941;
														F = u[T[2]];
														M = u[T[3]];
														c = "\182\134\162\204\137\011\247;\246~\129\140\2449\170\211\255j\199";
														D = p(M, X, c, m);
														M, c, m = nil, nil, nil;
														s = F[D];
														F, D = nil, nil;
														M = "tostring";
														F = X[M];
														M = nil;
														M = p(F, X, J);
														F = nil;
														v = s .. M;
														M, s = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 3566702;
													else
														z = -1;
														g = K == z;
														z = nil;
														H = g and 12413139 or 14053814;
														g = nil;
													end;
												else
													if 7256323 > H then
														z = 18;
														g = J == z;
														z = nil;
														H = g and 13802295 or 15955397;
														g = nil;
													elseif H < 7266436.5 then
														z = 5;
														g = J <= z;
														z = nil;
														H = g and 3864333 or 523234;
														g = nil;
													elseif 7274194 > H then
														s = x[Q];
														g = x;
														F = x[L];
														z = q;
														v = s[F];
														s, F = nil, nil;
														g[z] = v;
														g, z, v = nil, nil, nil;
														H = 1766912;
													else
														z = 40;
														g = J <= z;
														z = nil;
														H = g and 16477323 or 14252422;
														g = nil;
													end;
												end;
											else
												if 6964402.5 > H then
													if 6867469.5 > H then
														if 6728442.5 > H then
															g = u[T[1]];
															F = u[T[2]];
															c = "j\008\137\221\016)\196\2112\209\181\0229$U\235!\189S";
															M = u[T[3]];
															m = 25708092151667;
															D = p(M, X, c, m);
															M, c, m = nil, nil, nil;
															s = F[D];
															F, D = nil, nil;
															M = "tostring";
															F = X[M];
															M = nil;
															M = p(F, X, J);
															F = nil;
															v = s .. M;
															M, s = nil, nil;
															s = 0;
															z = p(g, X, v, s);
															g, z, v, s = nil, nil, nil, nil;
															H = 8212089;
														elseif H < 6790335.5 then
															z = 45;
															g = J <= z;
															z = nil;
															H = g and 3229186 or 5707304;
															g = nil;
														else
															s = 1;
															v = Q[s];
															s = nil;
															z = x[v];
															v = nil;
															F = 2;
															s = Q[F];
															F = nil;
															v = x[s];
															s = nil;
															M = 3;
															F = Q[M];
															M = nil;
															s = x[F];
															F = nil;
															g = l(p(h, X, z, v, s));
															z, v, s = nil, nil, nil;
															r = l(i(g));
															g = nil;
															H = nil;
														end;
													else
														if 6931681.5 > H then
															g = u[T[1]];
															c, m = "\209\128)\r\194}\157\164\203\128\162\168\217Y\145\191\017@&", 1565118282880;
															F = u[T[2]];
															M = u[T[3]];
															D = p(M, X, c, m);
															M, c, m = nil, nil, nil;
															s = F[D];
															F, D = nil, nil;
															M = "tostring";
															F = X[M];
															M = nil;
															M = p(F, X, J);
															F = nil;
															v = s .. M;
															M, s = nil, nil;
															s = 0;
															z = p(g, X, v, s);
															g, z, v, s = nil, nil, nil, nil;
															H = 11292730;
														else
															H = 16027631;
														end;
													end;
												else
													if H < 6971302 then
														g = Q;
														w = g;
														g = nil;
														H = 5688554;
													elseif 6998887.5 > H then
														H = 4411817;
													elseif 7024187 > H then
														z = 47;
														g = J == z;
														z = nil;
														H = g and 5456572 or 15835241;
														g = nil;
													else
														z = 35;
														g = J == z;
														z = nil;
														H = g and 5144124 or 14874921;
														g = nil;
													end;
												end;
											end;
										end;
									else
										if H > 7937002 then
											if H < 8216191 then
												if 8121778.5 > H then
													if H < 8009862 then
														g = P[w];
														A = g;
														g = nil;
														z = 1;
														g = w + z;
														z = nil;
														w = g;
														g = nil;
														z = 1;
														g = A[z];
														z = nil;
														J = g;
														g = nil;
														z = 5;
														g = A[z];
														z = nil;
														v = 4;
														z = A[v];
														v = nil;
														s = 3;
														v = A[s];
														s = nil;
														F = 2;
														s = A[F];
														F = nil;
														K = s;
														s = nil;
														L = v;
														v = nil;
														Q = z;
														z = nil;
														q = g;
														g = nil;
														z = 28;
														g = J <= z;
														z = nil;
														H = g and 12177962 or 4406008;
														g = nil;
													elseif H < 8062874.5 then
														m = 942181323599;
														g = u[T[1]];
														F = u[T[2]];
														M = u[T[3]];
														c = "\206\199\\\142\156\246\201j\2116|\019\172\\NP\226,I";
														D = p(M, X, c, m);
														M, c, m = nil, nil, nil;
														s = F[D];
														F, D = nil, nil;
														M = "tostring";
														F = X[M];
														M = nil;
														M = p(F, X, J);
														F = nil;
														v = s .. M;
														M, s = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 12429023;
													elseif H < 8089191.5 then
														H = 13233441;
													else
														m = 1;
														c = L[m];
														m = nil;
														D = x[c];
														c = nil;
														c = 1;
														M = D == c;
														c, D = nil, nil;
														s = M;
														M = nil;
														H = 11531726;
													end;
												else
													if H < 8144115.5 then
														q, h = J, b;
														C, v = q, 1;
														z = w + q;
														g = z - v;
														v, z = nil, nil;
														o = A[g];
														g = nil;
														h[C] = o;
														h, C, o = nil, nil, nil;
														q = nil;
														q = nil;
														H = 14140189;
													elseif H < 8161362.5 then
														g = u[T[1]];
														m, c = 13747562278346, "\232%0v)\253\2308\238\212\236\255\209\159\151\027\\\221\208";
														F = u[T[2]];
														M = u[T[3]];
														D = p(M, X, c, m);
														M, c, m = nil, nil, nil;
														s = F[D];
														F, D = nil, nil;
														M = "tostring";
														F = X[M];
														M = nil;
														M = p(F, X, J);
														F = nil;
														v = s .. M;
														M, s = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 16463371;
													elseif 8191057 > H then
														z = 29;
														g = J <= z;
														z = nil;
														H = g and 3450750 or 3390661;
														g = nil;
													else
														H = 1473611;
													end;
												end;
											else
												if 8299909 > H then
													if 8224488.5 > H then
														z = 13;
														g = J <= z;
														z = nil;
														H = g and 5963039 or 1850156;
														g = nil;
													elseif H < 8240183.5 then
														z, g = q, x;
														s = x[Q];
														F = x[L];
														v = s <= F;
														F, s = nil, nil;
														g[z] = v;
														g, z, v = nil, nil, nil;
														H = 13636849;
													elseif H < 8274009.5 then
														z = 50;
														g = J <= z;
														z = nil;
														H = g and 356334 or 11182645;
														g = nil;
													else
														z = q;
														s = b[Q];
														g = x;
														v = G[s];
														s = nil;
														g[z] = v;
														g, z, v = nil, nil, nil;
														H = 8070357;
													end;
												else
													if H < 8320428 then
														H = v;
														v = nil;
														g = z;
														z = nil;
														H = 15374358;
													elseif 8360456 > H then
														H = 10858205;
													elseif 8395381 > H then
														F = u[T[4]];
														v = H;
														s = h == F;
														F = nil;
														H, z = s and 3689163 or 5405372, s;
														s = nil;
													else
														m = 1;
														c = Q[m];
														m = nil;
														D = x[c];
														c = nil;
														c = 1;
														M = D == c;
														c, D = nil, nil;
														s = M;
														M = nil;
														H = 4654301;
													end;
												end;
											end;
										else
											if H > 7552407.5 then
												if 7777862.5 > H then
													if H < 7574323.5 then
														Z = l(W(1, i(Y)));
														J, q, G = "\174", 16783011555354, -12002041;
														x = u[T[1]];
														b = u[T[2]];
														w = u[T[3]];
														A = p(w, X, J, q);
														w, J, q = nil, nil, nil;
														P = b[A];
														b, A = nil, nil;
														n = p(x, X, P, i(Z));
														x, P = nil, nil;
														j = { [G] = n, i(Z) };
														n, G = nil, nil;
														r = l(j);
														j = nil;
														H = nil;
													elseif 7636671.5 > H then
														z = 24;
														g = J <= z;
														z = nil;
														H = g and 5372453 or 5262643;
														g = nil;
													elseif 7721371.5 > H then
														g = u[T[1]];
														c = "!\141g\007\193Eo)M\232J,\020\016\180Ob\245\144";
														F = u[T[2]];
														M = u[T[3]];
														m = 7831085845722;
														D = p(M, X, c, m);
														M, c, m = nil, nil, nil;
														s = F[D];
														F, D = nil, nil;
														M = "tostring";
														F = X[M];
														M = nil;
														M = p(F, X, J);
														F = nil;
														v = s .. M;
														M, s = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 8916122;
													else
														g = u[T[1]];
														c, m = "u\198\202\025\174\206m\207\174\023\237\177\176\252#\179\244\217w", 18632777169996;
														F = u[T[2]];
														M = u[T[3]];
														D = p(M, X, c, m);
														M, c, m = nil, nil, nil;
														s = F[D];
														F, D = nil, nil;
														M = "tostring";
														F = X[M];
														M = nil;
														M = p(F, X, J);
														F = nil;
														v = s .. M;
														M, s = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 2227819;
													end;
												else
													if H < 7839345.5 then
														g = u[T[1]];
														F = u[T[2]];
														M = u[T[3]];
														c, m = "\153MK\237\1970\182O\137rT\159Wv$\'5\001\193", 28595906918302;
														D = p(M, X, c, m);
														M, c, m = nil, nil, nil;
														s = F[D];
														F, D = nil, nil;
														M = "tostring";
														F = X[M];
														M = nil;
														M = p(F, X, J);
														F = nil;
														v = s .. M;
														M, s = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 2057946;
													elseif 7890888 > H then
														z = 51;
														g = J <= z;
														z = nil;
														H = g and 8251683 or 13151202;
														g = nil;
													elseif H < 7901561.5 then
														H = 6403366;
													else
														z = -1;
														g = K == z;
														z = nil;
														H = g and 849169 or 2588797;
														g = nil;
													end;
												end;
											else
												if H > 7443482 then
													if H < 7490805 then
														z = -1;
														g = K == z;
														z = nil;
														H = g and 1730539 or 12585666;
														g = nil;
													elseif 7538137.5 > H then
														z = 1;
														g = K == z;
														z = nil;
														H = g and 1710469 or 10996046;
														g = nil;
													elseif H < 7548853 then
														g = u[T[1]];
														D, c = "\127\018\238\195tD\159\229\020\028\153a\238N\183\023\185\203<\160\247\146i\0030\248\017", 10180283884367;
														s = u[T[2]];
														F = u[T[3]];
														M = p(F, X, D, c);
														F, D, c = nil, nil, nil;
														v = s[M];
														s, M = nil, nil;
														s = 0;
														z = p(g, X, v, s);
														g, z, v, s = nil, nil, nil, nil;
														H = 15758821;
													else
														g = x[Q];
														h = g;
														g = nil;
														z = u[T[4]];
														g, H = z, z and 4033924 or 12226829;
														z = nil;
													end;
												else
													if 7386696 > H then
														if 7335195 > H then
															H = w and 2845998 or 11924312;
															w = nil;
														elseif H < 7373269.5 then
															a = 1;
															m = C[a];
															a = nil;
															a = 1;
															c = m == a;
															a, m = nil, nil;
															M = c;
															c = nil;
															H = 13717387;
														else
															J = #P;
															q = 3;
															A = J <= q;
															q, J = nil, nil;
															w = A;
															A = nil;
															H = 7305750;
														end;
													else
														if H < 7413771.5 then
															z = -1;
															g = K == z;
															z = nil;
															H = g and 378148 or 14243740;
															g = nil;
														else
															H = 11886918;
														end;
													end;
												end;
											end;
										end;
									end;
								end;
							end;
						end;
					end;
					H = #E;
					return i(r);
				end, function(e, R, Y)
					local T = A(R);
					local N = function(...)
							return w(e, l(...), R, T, X and X(1) or Y);
						end;
					if H then
						H(N, Y);
					end;
					return N;
				end, function(H)
					for e = 1, #H, 1 do
						Q[H[e]] = Q[H[e]] + 1;
					end;
					if E then
						local e = E(true);
						local T = Y(e);
						T.__index, T.__gc, T.__len = H, F, function()
								return -4084243;
							end;
						return e;
					else
						return T({}, { __gc = F, __index = H, __len = function()
								return -4084243;
							end });
					end;
				end, function(...)
					return { n = W("#", ...), ... };
				end, function(e, Y, T)
					local N = A(Y);
					local E = function(H, E, s, W, q)
							return w(e, {
								H,
								E,
								s,
								W,
								q,
								n = 5,
							}, Y, N, X and X(1) or T);
						end;
					if H then
						H(E, T);
					end;
					return E;
				end, {}, function(H)
					Q[H] = Q[H] - 1;
					if 0 == Q[H] then
						Q[H], u[H] = nil, nil;
					end;
				end, function()
					K = K + (1);
					Q[K] = 1;
					return K;
				end;
			return ((f(6065066, {}, G)))(i(s));
		end))(setfenv, getmetatable, setmetatable, tonumber, newproxy, getfenv, { n = select("#", ...), ... }, select, unpack or table.unpack, getfenv and getfenv() or _ENV, error);
	end))(T_1, Y_1, ...);
end))(N_2({
	{
		{ 54, 3, 3 },
		{ 59, 3, 3 },
		{ 73, 4, 2 },
		{
			48,
			5,
			92,
			1,
		},
		{ 48, 1, 48 },
		{ 94, 1, 48 },
		{ 3, 5, 4 },
		{
			85,
			1,
			119,
			1,
		},
		{
			24,
			57,
			74,
			1,
		},
		{ 33, 3, 9 },
		{
			24,
			53,
			53,
			1,
		},
		{
			143,
			5,
			102,
			1,
		},
		{
			1,
			5,
			25,
			1,
		},
		{ 59, 4, 1 },
		{ 5, 4, 1 },
		{ 132, 1, 5 },
		{
			24,
			17,
			65,
			1,
		},
		{ 19, 5, 1 },
		{ 64, 2, 2 },
		{ 11, 5, 1 },
		{ 58, 5, 10 },
		{ 102, 5, 12 },
		{ 102, 2, 1 },
		{ 70, 5, 13 },
		{ 32, 9, T_1[Y_1("\241\000?t2\250\138\169\159\016", 1400687754744)] },
		{ 62, 4, 10 },
		{
			113,
			4,
			90,
			1,
		},
		{ 44, 67417, true },
		{ 126, 1, 48 },
		{ 91, 4, 70 },
		{ 9, 5, 7 },
		{ 20, 1, 5 },
		{
			129,
			3,
			28,
			1,
		},
		{
			44,
			16639768,
			137,
			1,
		},
		{ 32, 4, 10 },
		{ 8, 5, 3 },
		{
			24,
			1,
			63,
			1,
		},
		{ 115, 5, 10 },
		{ 15, 5, 4 },
		{ 56, 4, 6 },
		{ 46, 5, 10 },
		{ 116, 5, 6 },
		{ 13, 4, 11 },
		{
			66,
			5,
			96,
			1,
		},
		{ 15, 3, 5 },
		{ 32, 3, 5 },
		{ 80, 5, 4 },
		{ 130, 4, 3 },
		{
			24,
			33,
			51,
			1,
		},
		{ 44, 8915529, 13 },
		{ 90, 4, 10 },
		{ 129, 2, 1 },
		{ 103, 5, 0 },
		{ 42, 1, 37 },
		{
			24,
			22,
			66,
			1,
		},
		{
			24,
			66,
			116,
			1,
		},
		{ 101, 1, 7 },
		{ 6, 1, 5 },
		{ 131, 1, 11 },
		{ 38, 2, 0 },
		{ 129, 1, 12 },
		{ 20, 4, 2 },
		{
			24,
			4,
			128,
			1,
		},
		{ 132, 4, 3 },
		{ 75, 1, 5 },
		{ 88, 5, 7 },
		{
			24,
			10,
			6,
			1,
		},
		{ 74, 5, 6 },
		{ 112, 5, 10 },
		{ 127, 5, 10 },
		{ 92, 1, 11 },
		{ 32, 10, T_1[Y_1("G;Q\159~", 351668430506)] },
		{
			24,
			5,
			67,
			1,
		},
		{ 36, 4, 12 },
		{ 89, 1, 48 },
		{ 132, 5, 7 },
		{
			24,
			15,
			43,
			1,
		},
		{ 53, 5, 6 },
		{ 77, 4, 1 },
		{ 21, 4, 6 },
		{ 58, 1, 42 },
		{ 107, 4, 12 },
		{ 93, 2, 4 },
		{
			24,
			26,
			70,
			1,
		},
		{ 59, 5, 6 },
		{ 73, 1, 5 },
		{ 32, 6, T_1[Y_1("\219\232]\207\247", 23322083902064)] },
		{ 122, 3, 11 },
		{
			24,
			67,
			103,
			1,
		},
		{ 134, 3, 7 },
		{ 41, 1, 6 },
		{ 1, 1, 48 },
		{
			113,
			5,
			144,
			1,
		},
		{ 139, 4, 8 },
		{
			111,
			630307,
			113,
			1,
		},
		{ 105, 5, 3 },
		{ 43, 1, 53 },
		{ 106, 1, 56 },
		{ 31, 1, 45 },
	},
	{
		{ 122, 4, 13 },
		{ 120, 3, 6 },
		{ 86, 1, 39 },
		{ 76, 5, 4 },
		{
			111,
			13015127,
			47,
			1,
		},
		{
			24,
			55,
			99,
			1,
		},
		{ 29, 1, 6 },
		{ 130, 5, 5 },
		{ 9, 4, 4 },
		{
			113,
			14,
			94,
			1,
		},
		{ 53, 4, 4 },
		{ 142, 4, 4 },
		{ 73, 5, 3 },
		{ 124, 2, 3 },
		{ 30, 4, 9 },
		{ 18, 1, 42 },
		{ 32, 8, 100 },
		{
			24,
			68,
			89,
			1,
		},
		{
			24,
			18,
			135,
			1,
		},
		{ 112, 4, 2 },
		{ 69, 4, 4 },
		{
			23,
			5,
			124,
			1,
		},
		{
			24,
			9,
			19,
			1,
		},
		{ 32, 5, 42 },
		{ 125, 4, 10 },
		{ 4, 4, 10 },
		{ 10, 1, 48 },
		{ 3, 1, 42 },
		{
			111,
			16639768,
			71,
			1,
		},
		{ 141, 1, 7 },
		{ 115, 1, 19 },
		{
			113,
			18,
			77,
			1,
		},
		{ 25, 2, 2 },
		{
			113,
			6,
			61,
			1,
		},
		{ 12, 5, 5 },
		{ 95, 1, 48 },
		{ 18, 5, 3 },
		{ 75, 2, 4 },
		{
			24,
			54,
			17,
			1,
		},
		{
			24,
			32,
			114,
			1,
		},
		{ 15, 1, 39 },
		{
			24,
			49,
			115,
			1,
		},
		{
			24,
			37,
			98,
			1,
		},
		{ 131, 2, 13 },
		{ 33, 1, 5 },
		{ 107, 1, 39 },
		{ 6, 5, 1 },
		{ 37, 5, 5 },
		{ 43, 5, 7 },
		{
			24,
			56,
			14,
			1,
		},
		{
			115,
			4,
			33,
			1,
		},
		{ 125, 5, 12 },
		{ 106, 5, 4 },
		{ 84, 2, 1 },
		{ 109, 1, 48 },
		{ 13, 5, 13 },
		{
			113,
			24,
			1,
			1,
		},
		{
			24,
			75,
			42,
			1,
		},
		{ 97, 5, 4 },
		{ 107, 5, 11 },
		{
			83,
			5,
			93,
			1,
		},
		{
			24,
			63,
			30,
			1,
		},
		{
			24,
			52,
			2,
			1,
		},
		{ 36, 3, 6 },
		{ 117, 1, 11 },
		{
			113,
			13,
			12,
			1,
		},
		{ 52, 2, 11 },
		{ 63, 5, 1 },
		{ 22, 1, 48 },
		{
			113,
			23,
			15,
			1,
		},
		{ 128, 4, 1 },
		{ 105, 1, 5 },
		{ 122, 5, 12 },
		{
			24,
			8,
			76,
			1,
		},
		{ 13, 1, 12 },
		{
			95,
			5,
			141,
			1,
		},
		{ 104, 4, 2 },
		{
			51,
			5,
			55,
			1,
		},
		{ 138, 1, 5 },
		{ 54, 5, 4 },
		{ 98, 1, 44 },
		{ 74, 1, 5 },
		{ 130, 1, 5 },
		{ 74, 4, 8 },
		{
			24,
			71,
			72,
			1,
		},
		{ 127, 1, 49 },
		{ 63, 1, 20 },
		{
			100,
			5,
			60,
			1,
		},
		{ 37, 4, 7 },
		{ 53, 1, 44 },
		{
			24,
			58,
			36,
			1,
		},
		{ 110, 5, 3 },
		{ 134, 1, 27 },
		{ 59, 1, 26 },
		{ 116, 1, 42 },
		{ 9, 1, 5 },
		{
			113,
			9,
			49,
			1,
		},
		{ 142, 1, 5 },
		{ 13, 2, 1 },
	},
	{
		{ 54, 4, 1 },
		{
			24,
			59,
			126,
			1,
		},
		{ 99, 3, 10 },
		{ 115, 3, 12 },
		{ 88, 1, 36 },
		{
			24,
			29,
			62,
			1,
		},
		{ 12, 1, 26 },
		{ 86, 5, 1 },
		{ 78, 1, 4 },
		{ 104, 5, 11 },
		{ 96, 2, 11 },
		{ 46, 4, 4 },
		{ 135, 5, 10 },
		{
			24,
			44,
			95,
			1,
		},
		{ 138, 5, 7 },
		{ 36, 1, 4 },
		{ 34, 2, 0 },
		{ 134, 4, 10 },
		{
			24,
			21,
			13,
			1,
		},
		{ 8, 4, 1 },
		{
			89,
			5,
			52,
			1,
		},
		{ 66, 1, 48 },
		{ 11, 4, 3 },
		{ 19, 1, 42 },
		{
			24,
			36,
			11,
			1,
		},
		{ 79, 1, 13 },
		{ 57, 4, 1 },
		{ 83, 1, 48 },
		{ 76, 1, 44 },
		{
			113,
			7,
			80,
			1,
		},
		{ 52, 3, 10 },
		{ 102, 4, 11 },
		{ 139, 3, 10 },
		{ 23, 1, 48 },
		{
			24,
			6,
			105,
			1,
		},
		{ 77, 5, 3 },
		{ 40, 1, 44 },
		{
			82,
			5,
			16,
			1,
		},
		{ 29, 2, 12 },
		{ 61, 5, 4 },
		{
			113,
			11,
			68,
			1,
		},
		{
			113,
			2,
			54,
			1,
		},
		{ 16, 2, 10 },
		{
			24,
			50,
			143,
			1,
		},
		{
			113,
			12,
			73,
			1,
		},
		{ 65, 1, 44 },
		{
			113,
			17,
			106,
			1,
		},
		{ 127, 4, 6 },
		{
			44,
			630307,
			24,
			1,
		},
		{
			24,
			41,
			46,
			1,
		},
		{ 114, 5, 14 },
		{ 108, 1, 48 },
		{ 91, 5, 10 },
		{
			22,
			5,
			139,
			1,
		},
		{
			24,
			2,
			5,
			1,
		},
		{ 61, 1, 44 },
		{ 21, 5, 10 },
		{ 25, 1, 5 },
		{ 76, 4, 1 },
		{ 55, 3, 1 },
		{ 102, 1, 5 },
		{ 36, 5, 10 },
		{
			24,
			16,
			40,
			1,
		},
		{ 129, 4, 4 },
		{ 32, 7, T_1[Y_1("M\209\205\177\009", 9593772014437)] },
		{ 68, 5, 2 },
		{
			24,
			45,
			112,
			1,
		},
		{ 38, 1, 46 },
		{
			113,
			22,
			83,
			1,
		},
		{
			113,
			19,
			59,
			1,
		},
		{
			44,
			3409778,
			7,
			1,
		},
		{ 139, 1, 11 },
		{ 138, 4, 2 },
		{ 123, 4, 1 },
		{ 141, 2, 10 },
		{
			111,
			3409778,
			85,
			1,
		},
		{
			24,
			43,
			134,
			1,
		},
		{ 31, 5, 11 },
		{
			24,
			34,
			56,
			1,
		},
		{ 35, 1, 48 },
		{ 12, 4, 2 },
		{ 4, 1, 27 },
		{ 144, 5, 4 },
		{ 86, 4, 1 },
		{ 100, 1, 48 },
		{
			113,
			26,
			10,
			1,
		},
		{ 99, 4, 6 },
		{ 67, 1, 42 },
		{
			47,
			1,
			45,
			1,
		},
		{ 46, 1, 44 },
		{
			113,
			16,
			108,
			1,
		},
		{
			24,
			31,
			86,
			1,
		},
		{ 123, 1, 56 },
		{ 118, 1, 10 },
		{ 54, 1, 10 },
		{ 107, 3, 13 },
		{
			24,
			13,
			120,
			1,
		},
		{ 125, 2, -1 },
		{ 65, 4, 4 },
	},
	{
		{ 5, 1, 28 },
		{ 133, 2, 11 },
		{ 98, 4, 4 },
		{
			24,
			69,
			26,
			1,
		},
		{ 26, 1, 2 },
		{ 12, 3, 3 },
		{ 27, 4, 3 },
		{ 124, 3, 4 },
		{ 51, 1, 48 },
		{ 67, 5, 1 },
		{ 103, 4, 10 },
		{ 103, 2, 0 },
		{ 139, 2, 9 },
		{ 70, 1, 5 },
		{ 28, 1, 5 },
		{ 62, 3, 11 },
		{ 103, 1, 18 },
		{ 134, 5, 11 },
		{ 120, 4, 5 },
		{
			81,
			1,
			44,
			1,
		},
		{
			24,
			12,
			20,
			1,
		},
		{ 114, 1, 2 },
		{
			24,
			42,
			132,
			1,
		},
		{ 128, 5, 2 },
		{ 17, 5, 10 },
		{ 4, 5, 9 },
		{ 80, 1, 1 },
		{ 15, 4, 2 },
		{ 65, 5, 9 },
		{ 26, 5, 74 },
		{ 56, 1, 49 },
		{ 27, 5, 6 },
		{
			2,
			5,
			87,
			1,
		},
		{ 128, 1, 33 },
		{
			108,
			5,
			75,
			1,
		},
		{ 90, 1, 53 },
		{
			10,
			5,
			78,
			1,
		},
		{ 121, 5, 12 },
		{ 122, 1, 16 },
		{
			113,
			15,
			129,
			1,
		},
		{ 97, 1, 1 },
		{ 135, 4, 8 },
		{ 49, 5, 10 },
		{
			24,
			60,
			91,
			1,
		},
		{ 6, 4, 2 },
		{ 99, 5, 12 },
		{
			24,
			23,
			142,
			1,
		},
		{ 55, 5, 6 },
		{
			35,
			5,
			79,
			1,
		},
		{
			24,
			11,
			130,
			1,
		},
		{ 34, 1, 12 },
		{ 69, 1, 12 },
		{ 72, 1, 5 },
		{ 49, 1, 2 },
		{
			137,
			1,
			111,
			1,
		},
		{ 99, 1, 27 },
		{ 62, 1, 8 },
		{ 87, 2, 6 },
		{ 32, 1, T_1[Y_1("-\253\030\183o\167\009\139\198\241\252\'@\011%\003x\221X\176\248l\221", 28528745389229)] },
		{ 57, 1, 17 },
		{ 78, 2, 1 },
		{ 56, 5, 6 },
		{ 92, 2, 10 },
		{ 69, 5, 5 },
		{
			24,
			51,
			38,
			1,
		},
		{ 45, 2, false },
		{ 88, 4, 1 },
		{
			24,
			3,
			57,
			1,
		},
		{
			24,
			28,
			35,
			1,
		},
		{ 20, 5, 6 },
		{ 57, 5, 1 },
		{ 60, 1, 7 },
		{ 55, 2, 10 },
		{ 27, 1, 44 },
		{ 88, 2, 6 },
		{ 121, 4, 8 },
		{
			113,
			10,
			123,
			1,
		},
		{
			125,
			3,
			101,
			1,
		},
		{ 88, 3, 5 },
		{ 106, 4, 1 },
		{
			94,
			5,
			64,
			1,
		},
		{ 60, 2, 10 },
		{ 144, 1, 42 },
		{
			24,
			30,
			22,
			1,
		},
		{
			113,
			21,
			69,
			1,
		},
		{ 37, 1, 5 },
		{ 111, 8915529, 6 },
		{ 98, 5, 10 },
		{ 50, 1, 37 },
		{ 120, 5, 1 },
		{ 90, 5, 4 },
		{ 129, 5, 2 },
		{
			24,
			27,
			107,
			1,
		},
		{ 45, 1, 1 },
		{ 39, 5, 1 },
		{
			24,
			46,
			9,
			1,
		},
		{
			103,
			3,
			133,
			1,
		},
		{ 40, 4, 1 },
		{ 52, 1, 12 },
	},
	{
		{ 96, 1, 12 },
		{
			24,
			14,
			88,
			1,
		},
		{ 5, 5, 2 },
		{ 102, 3, 9 },
		{
			34,
			3,
			117,
			1,
		},
		{ 8, 1, 5 },
		{ 79, 2, 12 },
		{ 93, 1, 6 },
		{
			44,
			16412474,
			32,
			1,
		},
		{ 105, 4, 1 },
		{ 31, 4, 6 },
		{
			24,
			24,
			122,
			1,
		},
		{ 34, 4, 10 },
		{ 118, 2, 6 },
		{
			24,
			64,
			27,
			1,
		},
		{ 121, 1, 44 },
		{ 110, 1, 42 },
		{ 11, 1, 44 },
		{
			69,
			3,
			41,
			1,
		},
		{ 87, 1, 10 },
		{
			113,
			1,
			8,
			1,
		},
		{
			24,
			47,
			125,
			1,
		},
		{ 68, 4, 1 },
		{ 30, 1, 5 },
		{ 111, 67417, false },
		{ 72, 4, 10 },
		{
			24,
			48,
			82,
			1,
		},
		{
			24,
			61,
			58,
			1,
		},
		{
			113,
			20,
			110,
			1,
		},
		{
			24,
			38,
			138,
			1,
		},
		{
			24,
			74,
			23,
			1,
		},
		{ 72, 5, 11 },
		{ 86, 3, 6 },
		{
			126,
			5,
			29,
			1,
		},
		{ 16, 1, 7 },
		{ 55, 4, 5 },
		{
			24,
			73,
			48,
			1,
		},
		{ 119, 2, 2 },
		{ 123, 5, 4 },
		{ 32, 2, 1 },
		{ 61, 4, 1 },
		{ 33, 4, 11 },
		{
			24,
			62,
			21,
			1,
		},
		{ 120, 1, 25 },
		{
			113,
			27,
			50,
			1,
		},
		{ 17, 4, 3 },
		{
			113,
			3,
			18,
			1,
		},
		{ 39, 1, 38 },
		{
			24,
			7,
			39,
			1,
		},
		{ 91, 1, 53 },
		{
			24,
			39,
			4,
			1,
		},
		{ 77, 1, 5 },
		{
			24,
			65,
			31,
			1,
		},
		{ 40, 5, 8 },
		{ 38, 4, 6 },
		{ 2, 1, 48 },
		{
			13,
			3,
			140,
			1,
		},
		{ 142, 5, 11 },
		{ 17, 1, 5 },
		{ 55, 1, 7 },
		{
			24,
			35,
			37,
			1,
		},
		{ 30, 5, 12 },
		{ 104, 1, 11 },
		{ 82, 1, 48 },
		{
			24,
			19,
			104,
			1,
		},
		{ 4, 3, 7 },
		{ 133, 1, 12 },
		{
			113,
			8,
			3,
			1,
		},
		{ 33, 2, 1 },
		{
			44,
			13015127,
			136,
			1,
		},
		{ 64, 1, 3 },
		{ 69, 2, 1 },
		{ 125, 1, 12 },
		{
			24,
			40,
			100,
			1,
		},
		{ 143, 1, 48 },
		{
			14,
			5,
			118,
			1,
		},
		{ 112, 1, 11 },
		{
			111,
			16412474,
			84,
			1,
		},
		{ 43, 4, 33 },
		{
			24,
			70,
			127,
			1,
		},
		{ 70, 4, 5 },
		{ 38, 3, 10 },
		{ 38, 5, 0 },
		{ 21, 1, 49 },
		{
			113,
			25,
			97,
			1,
		},
		{ 14, 1, 48 },
		{
			24,
			72,
			34,
			1,
		},
		{ 119, 1, 0 },
		{ 62, 5, 9 },
		{
			24,
			25,
			109,
			1,
		},
		{ 34, 5, 0 },
		{
			109,
			5,
			131,
			1,
		},
		{ 140, 1, 12 },
		{ 135, 1, 44 },
		{
			24,
			20,
			121,
			1,
		},
		{ 124, 1, 2 },
		{ 84, 1, 2 },
		{ 68, 1, 44 },
	},
}, 144, 81), ...);