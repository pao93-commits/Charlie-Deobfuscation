local function Z(Z, Q, f)
	local u = {};
	for Z = 1, Q, 1 do
		u[Z] = {};
	end;
	for Q = 1, #Z, 1 do
		local f = Z[Q];
		for Z = 1, #f, 1 do
			local Q = f[Z];
			local k = Q[3];
			if Q[4] then
				k = u[k];
			end;
			u[Q[1]][Q[2]] = k;
		end;
		Z[Q] = nil;
	end;
	return u[f];
end;
return ((function(Z, ...)
	local Q, f = getfenv, setfenv;
	local u = unpack or table.unpack;
	local k, q = tonumber, error;
	local p, S = select, ipairs;
	local function r(...)
		return { [-8768858] = p("#", ...), ... };
	end;
	local t;
	local function w(Z, f, p, w, F)
		local n, X = Z[6787757], Z[16386881];
		local D = 1;
		local e, T, K, o, d, C, x, O, G;
		while true do
			e = n[D];
			D = D + 1;
			T = e[1];
			K, o, d, C = e[2], e[3], e[4], e[5];
			if T <= 28 then
				if T <= 14 then
					if T <= 7 then
						if T <= 4 then
							if T <= 2 then
								if T <= 1 then
									if T == 1 then
										w[K] = w[o] <= w[d];
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								else
									if T == 2 then
										x = w[o];
										if Q and x == Q then
											if C == -1 then
												w[K] = { [-8768858] = 1, p };
											elseif C == 1 then
												w[K] = p;
											end;
										elseif C == -1 then
											w[K] = r(x());
										elseif C == 1 then
											w[K] = x();
										else
											x();
										end;
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								end;
							else
								if T <= 3 then
									if T == 3 then
										w[K] = w[o] ^ w[d];
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								else
									if T == 4 then
										w[K] = #w[o];
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								end;
							end;
						else
							if T <= 6 then
								if T <= 5 then
									if T == 5 then
										w[K] = nil;
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								else
									if T == 6 then
										w[K] = w[o][d];
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								end;
							else
								if T == 7 then
									x, O = w[K], w[o];
									if Q and ((x == Q and ((O[-8768858] == 0 or O[1] == nil or O[1] == 1)))) then
										return p;
									end;
									return x(u(O, 1, O[-8768858]));
								else
									q("unknown VM opcode: " .. tostring(T), 0);
								end;
							end;
						end;
					else
						if T <= 11 then
							if T <= 9 then
								if T <= 8 then
									if T == 8 then
										x = w[K];
										w[K] = nil;
										if not x then
											D = o;
										end;
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								else
									if T == 9 then
										return;
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								end;
							else
								if T <= 10 then
									if T == 10 then
										f[K][1] = w[o];
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								else
									if T == 11 then
										return w[K], w[o], w[d];
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								end;
							end;
						else
							if T <= 13 then
								if T <= 12 then
									if T == 12 then
										w[K] = w[o] % w[d];
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								else
									if T == 13 then
										x, O = w[o], w[d];
										if Q and ((x == Q and ((O[-8768858] == 0 or O[1] == nil or O[1] == 1)))) then
											if C == -1 then
												w[K] = { [-8768858] = 1, p };
											elseif C == 1 then
												w[K] = p;
											end;
										elseif C == -1 then
											w[K] = r(x(u(O, 1, O[-8768858])));
										elseif C == 1 then
											w[K] = x(u(O, 1, O[-8768858]));
										else
											x(u(O, 1, O[-8768858]));
										end;
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								end;
							else
								if T == 14 then
									x = w[K];
									if Q and ((x == Q and ((w[o[1]] == nil or w[o[1]] == 1)))) then
										return p;
									end;
									return x(w[o[1]], w[o[2]], w[o[3]]);
								else
									q("unknown VM opcode: " .. tostring(T), 0);
								end;
							end;
						end;
					end;
				else
					if T <= 21 then
						if T <= 18 then
							if T <= 16 then
								if T <= 15 then
									if T == 15 then
										x = w[o];
										w[K] = { x };
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								else
									if T == 16 then
										w[K] = w[o] + w[d];
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								end;
							else
								if T <= 17 then
									if T == 17 then
										D = K;
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								else
									if T == 18 then
										w[K] = f[o][1];
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								end;
							end;
						else
							if T <= 20 then
								if T <= 19 then
									if T == 19 then
										x = w[K];
										if Q and ((x == Q and ((w[o[1]] == nil or w[o[1]] == 1)))) then
											return p;
										end;
										return x(w[o[1]]);
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								else
									if T == 20 then
										w[K] = F;
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								end;
							else
								if T == 21 then
									w[K] = w[o][1];
								else
									q("unknown VM opcode: " .. tostring(T), 0);
								end;
							end;
						end;
					else
						if T <= 25 then
							if T <= 23 then
								if T <= 22 then
									if T == 22 then
										w[K] = w[o] == w[d];
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								else
									if T == 23 then
										w[K][1] = w[o];
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								end;
							else
								if T <= 24 then
									if T == 24 then
										w[K] = w[o] .. w[d];
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								else
									if T == 25 then
										for Z = 1, #K, 1 do
											w[K[Z]] = nil;
										end;
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								end;
							end;
						else
							if T <= 27 then
								if T <= 26 then
									if T == 26 then
										w[K] = not w[o];
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								else
									if T == 27 then
										x = w[o];
										if Q and ((x == Q and ((w[d[1]] == nil or w[d[1]] == 1)))) then
											if C == -1 then
												w[K] = { [-8768858] = 1, p };
											elseif C == 1 then
												w[K] = p;
											end;
										elseif C == -1 then
											w[K] = r(x(w[d[1]], w[d[2]], w[d[3]]));
										elseif C == 1 then
											w[K] = x(w[d[1]], w[d[2]], w[d[3]]);
										else
											x(w[d[1]], w[d[2]], w[d[3]]);
										end;
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								end;
							else
								if T == 28 then
									w[K] = {};
								else
									q("unknown VM opcode: " .. tostring(T), 0);
								end;
							end;
						end;
					end;
				end;
			else
				if T <= 42 then
					if T <= 35 then
						if T <= 32 then
							if T <= 30 then
								if T <= 29 then
									if T == 29 then
										return w[K];
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								else
									if T == 30 then
										w[K] = X[o];
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								end;
							else
								if T <= 31 then
									if T == 31 then
										x = w[K];
										if Q and x == Q then
											return p;
										end;
										return x();
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								else
									if T == 32 then
										w[K] = nil;
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								end;
							end;
						else
							if T <= 34 then
								if T <= 33 then
									if T == 33 then
										w[K] = p[X[o]];
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								else
									if T == 34 then
										w[K] = -w[o];
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								end;
							else
								if T == 35 then
									p[X[K]] = w[o];
								else
									q("unknown VM opcode: " .. tostring(T), 0);
								end;
							end;
						end;
					else
						if T <= 39 then
							if T <= 37 then
								if T <= 36 then
									if T == 36 then
										w[K][w[o]] = w[d];
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								else
									if T == 37 then
										x = { [-8768858] = 0 };
										for Z, Q in S(o) do
											x[-8768858] = x[-8768858] + 1;
											x[x[-8768858]] = w[Q];
										end;
										if d ~= 0 then
											O = w[d];
											for Z = 1, O[-8768858], 1 do
												x[-8768858] = x[-8768858] + 1;
												x[x[-8768858]] = O[Z];
											end;
										end;
										w[K] = x;
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								end;
							else
								if T <= 38 then
									if T == 38 then
										x = w[d];
										for Z = 1, x[-8768858], 1 do
											w[K][((o + Z)) - 1] = x[Z];
										end;
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								else
									if T == 39 then
										x = w[o];
										if Q and ((x == Q and ((w[d[1]] == nil or w[d[1]] == 1)))) then
											if C == -1 then
												w[K] = { [-8768858] = 1, p };
											elseif C == 1 then
												w[K] = p;
											end;
										elseif C == -1 then
											w[K] = r(x(w[d[1]]));
										elseif C == 1 then
											w[K] = x(w[d[1]]);
										else
											x(w[d[1]]);
										end;
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								end;
							end;
						else
							if T <= 41 then
								if T <= 40 then
									if T == 40 then
										w[K] = w[o] > w[d];
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								else
									if T == 41 then
										x = Z[12322323][o];
										O = {};
										for Z = 1, #x[9985623], 1 do
											local Q = x[9985623][Z];
											if Q[1] == 0 then
												O[Z] = w[Q[2]];
											else
												O[Z] = f[Q[2]];
											end;
										end;
										w[K] = t(x, O, p);
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								end;
							else
								if T == 42 then
									if w[C] ~= w[C] then
										w[K] = false;
									elseif w[C] > 0 then
										w[K] = w[o] <= w[d];
									else
										w[K] = w[o] >= w[d];
									end;
								else
									q("unknown VM opcode: " .. tostring(T), 0);
								end;
							end;
						end;
					end;
				else
					if T <= 49 then
						if T <= 46 then
							if T <= 44 then
								if T <= 43 then
									if T == 43 then
										w[K] = w[o] * w[d];
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								else
									if T == 44 then
										x = k(w[K]);
										if x == nil then
											q("\'for\' initial value must be a number", 0);
										end;
										w[K] = x;
										x = k(w[o]);
										if x == nil then
											q("\'for\' limit must be a number", 0);
										end;
										w[o] = x;
										x = k(w[d]);
										if x == nil then
											q("\'for\' step must be a number", 0);
										end;
										w[d] = x;
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								end;
							else
								if T <= 45 then
									if T == 45 then
										w[K] = w[o] ~= w[d];
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								else
									if T == 46 then
										w[K] = w[o] - w[d];
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								end;
							end;
						else
							if T <= 48 then
								if T <= 47 then
									if T == 47 then
										return w[K], w[o];
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								else
									if T == 48 then
										x = w[K];
										w[K] = nil;
										if x then
											D = o;
										end;
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								end;
							else
								if T == 49 then
									w[K] = w[o] / w[d];
								else
									q("unknown VM opcode: " .. tostring(T), 0);
								end;
							end;
						end;
					else
						if T <= 53 then
							if T <= 51 then
								if T <= 50 then
									if T == 50 then
										x = w[K];
										return u(x, 1, x[-8768858]);
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								else
									if T == 51 then
										w[K] = w[o] < w[d];
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								end;
							else
								if T <= 52 then
									if T == 52 then
										x = w[o];
										if Q and ((x == Q and ((w[d[1]] == nil or w[d[1]] == 1)))) then
											if C == -1 then
												w[K] = { [-8768858] = 1, p };
											elseif C == 1 then
												w[K] = p;
											end;
										elseif C == -1 then
											w[K] = r(x(w[d[1]], w[d[2]]));
										elseif C == 1 then
											w[K] = x(w[d[1]], w[d[2]]);
										else
											x(w[d[1]], w[d[2]]);
										end;
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								else
									if T == 53 then
										x = w[K];
										if Q and ((x == Q and ((w[o[1]] == nil or w[o[1]] == 1)))) then
											return p;
										end;
										return x(w[o[1]], w[o[2]]);
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								end;
							end;
						else
							if T <= 55 then
								if T <= 54 then
									if T == 54 then
										w[K] = w[o][w[d]];
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								else
									if T == 55 then
										w[K] = w[o];
									else
										q("unknown VM opcode: " .. tostring(T), 0);
									end;
								end;
							else
								if T == 56 then
									w[K] = w[o] >= w[d];
								else
									q("unknown VM opcode: " .. tostring(T), 0);
								end;
							end;
						end;
					end;
				end;
			end;
			e, T, K, o, d, C, x, O, G = nil, nil, nil, nil, nil, nil, nil, nil, nil;
		end;
	end;
	local function F(Z, Q, f, ...)
		local u;
		local k = Z[5958453];
		local q;
		if not Z[1319536] and #k <= 3 then
			u = {};
			local Z = p("#", ...);
			for Q = 1, #k, 1 do
				local f = k[Q];
				local q;
				if Q <= Z then
					q = p(Q, ...);
				end;
				if f[2] then
					u[f[1]] = { q };
				else
					u[f[1]] = q;
				end;
			end;
		else
			local Q = r(...);
			u = {};
			for Z = 1, #k, 1 do
				local f = k[Z];
				local q = Q[Z];
				if f[2] then
					u[f[1]] = { q };
				else
					u[f[1]] = q;
				end;
			end;
			q = { [-8768858] = 0 };
			if Z[1319536] then
				local Z = #k + 1;
				if Q[-8768858] > #k then
					q[-8768858] = Q[-8768858] - #k;
				end;
				for f = 1, q[-8768858], 1 do
					q[f] = Q[((Z + f)) - 1];
				end;
			end;
			Q = nil;
		end;
		return w(Z, Q, f, u, q);
	end;
	t = function(Z, u, k)
			local q;
			if Q and f then
				q = function(...)
						local f = Q(1);
						return F(Z, u, f, ...);
					end;
				f(q, k);
			else
				q = function(...)
						return F(Z, u, k, ...);
					end;
			end;
			return q;
		end;
	local n = Q and Q(1) or _ENV or _G;
	return ((t(Z[1], {}, n)))(...);
end))(Z({
	{
		{ 19, 3, 10 },
		{
			59,
			2,
			94,
			1,
		},
		{ 81, 3, 1 },
		{
			44,
			2,
			9,
			1,
		},
		{
			20,
			13,
			3,
			1,
		},
		{ 143, 2, 1 },
		{ 142, 5, 1 },
		{ 52, 2, 10 },
		{ 63, 2, 0 },
		{
			20,
			12,
			65,
			1,
		},
		{ 1, 2, 1 },
		{
			20,
			67,
			77,
			1,
		},
		{ 129, 2, 4 },
		{ 141, 3, 9 },
		{ 19, 2, 11 },
		{ 25, 1, 25 },
		{
			46,
			2,
			21,
			1,
		},
		{ 78, 1, 7 },
		{ 32, 1, 8 },
		{
			70,
			4,
			97,
			1,
		},
		{ 90, 1, 55 },
		{
			34,
			2,
			130,
			1,
		},
		{ 106, 3, 8 },
		{ 52, 4, 5 },
		{
			76,
			5958453,
			5,
			1,
		},
		{ 82, 3, 4 },
		{ 36, 1, 5 },
		{ 60, 1, 17 },
		{ 83, 1, 5 },
		{ 115, 1, 40 },
		{ 69, 2, 10 },
		{
			25,
			2,
			107,
			1,
		},
		{ 67, 3, 3 },
		{ 78, 2, 10 },
		{ 124, 1, 12 },
		{
			20,
			9,
			101,
			1,
		},
		{ 40, 2, 9 },
		{
			93,
			17,
			74,
			1,
		},
		{ 63, 1, 39 },
		{
			20,
			66,
			100,
			1,
		},
		{
			20,
			58,
			115,
			1,
		},
		{ 125, 3, 1 },
		{
			76,
			16386881,
			1,
			1,
		},
		{ 47, 2, 12 },
		{ 101, 1, 5 },
		{ 47, 1, 43 },
		{ 6, 1, 41 },
		{
			20,
			36,
			87,
			1,
		},
		{ 119, 3, 1 },
		{ 35, 1, 37 },
		{ 52, 5, 6 },
		{
			20,
			68,
			73,
			1,
		},
		{
			17,
			2,
			29,
			1,
		},
		{
			77,
			4,
			124,
			1,
		},
		{ 17, 1, 25 },
		{ 71, 3, 1 },
		{ 49, 1, 12 },
		{
			20,
			51,
			123,
			1,
		},
		{
			20,
			74,
			59,
			1,
		},
		{ 7, 1, 2 },
		{
			142,
			4,
			68,
			1,
		},
		{ 1, 1, "hunter2_mobile_infantry" },
		{ 79, 1, 5 },
		{ 35, 2, 10 },
		{ 67, 2, 5 },
		{ 31, 1, 32 },
		{ 43, 1, 55 },
		{ 103, 1, 30 },
		{ 94, 1, 2 },
		{ 119, 4, 5 },
		{ 10, 3, 8 },
		{ 115, 3, 12 },
		{
			93,
			10,
			81,
			1,
		},
		{ 140, 4, 6 },
		{ 125, 2, 4 },
		{ 117, 2, 3 },
		{ 14, 2, 6 },
		{
			20,
			31,
			140,
			1,
		},
		{ 137, 2, 12 },
		{ 15, 4, 13 },
		{
			20,
			39,
			40,
			1,
		},
		{
			126,
			5958453,
			58,
			1,
		},
		{
			35,
			3,
			22,
			1,
		},
		{ 31, 2, 1 },
		{
			12,
			2,
			121,
			1,
		},
		{ 105, 2, 3 },
		{ 61, 2, 1 },
		{ 103, 3, 1 },
		{ 139, 2, 2 },
		{
			20,
			55,
			80,
			1,
		},
		{ 80, 3, 6 },
		{ 8, 3, 2 },
		{ 113, 1, 30 },
		{ 141, 1, 30 },
		{
			93,
			11,
			139,
			1,
		},
		{
			110,
			2,
			78,
			1,
		},
		{ 84, 2, 13 },
		{
			93,
			24,
			64,
			1,
		},
		{ 80, 2, 12 },
	},
	{
		{
			93,
			16,
			134,
			1,
		},
		{ 24, 2, 4 },
		{
			20,
			7,
			53,
			1,
		},
		{ 22, 1, 5 },
		{
			20,
			40,
			54,
			1,
		},
		{
			54,
			2,
			69,
			1,
		},
		{ 70, 3, 11 },
		{
			20,
			26,
			88,
			1,
		},
		{ 61, 3, 2 },
		{ 115, 2, 10 },
		{ 76, 1319536, true },
		{ 100, 1, 5 },
		{ 132, 2, 4 },
		{ 89, 1, 25 },
		{ 1, 4, 10 },
		{
			93,
			7,
			132,
			1,
		},
		{ 38, 3, 4 },
		{ 99, 3, 2 },
		{ 3, 4, 6 },
		{ 15, 2, 11 },
		{ 92, 1, 30 },
		{ 16, 1, 21 },
		{ 46, 1, 25 },
		{ 122, 1, 25 },
		{ 91, 2, 2 },
		{ 106, 2, 6 },
		{ 102, 2, 12 },
		{ 96, 2, 3 },
		{ 95, 2, false },
		{
			76,
			9985623,
			138,
			1,
		},
		{ 16, 2, 10 },
		{ 123, 1, 13 },
		{ 142, 1, 39 },
		{ 87, 1, 55 },
		{
			93,
			1,
			117,
			1,
		},
		{
			20,
			62,
			111,
			1,
		},
		{ 27, 3, 4 },
		{ 35, 4, 12 },
		{ 30, 1, 9 },
		{
			20,
			48,
			46,
			1,
		},
		{ 52, 3, 1 },
		{ 66, 2, 2 },
		{
			58,
			1,
			95,
			1,
		},
		{ 51, 2, 3 },
		{ 95, 1, 1 },
		{ 66, 1, 15 },
		{
			93,
			6,
			114,
			1,
		},
		{ 8, 2, 4 },
		{
			20,
			6,
			103,
			1,
		},
		{ 15, 1, 16 },
		{ 126, 8880324, 6 },
		{ 121, 1, 11 },
		{ 45, 2, 10 },
		{ 114, 1, 55 },
		{ 19, 4, 7 },
		{
			20,
			29,
			41,
			1,
		},
		{ 23, 1, 4 },
		{
			93,
			18,
			105,
			1,
		},
		{ 123, 3, 6 },
		{
			20,
			75,
			30,
			1,
		},
		{
			20,
			1,
			31,
			1,
		},
		{ 22, 4, 11 },
		{ 109, 2, 7 },
		{ 67, 1, 30 },
		{ 26, 3, 4 },
		{
			134,
			2,
			36,
			1,
		},
		{ 94, 2, 3 },
		{ 1, 3, 5 },
		{ 123, 2, 0 },
		{
			20,
			60,
			45,
			1,
		},
		{ 28, 1, 17 },
		{ 44, 1, 25 },
		{ 139, 1, 55 },
		{ 119, 1, 42 },
		{ 86, 1, 25 },
		{ 79, 2, 3 },
		{ 88, 1, 30 },
		{
			20,
			21,
			70,
			1,
		},
		{ 99, 2, 11 },
		{
			39,
			1,
			76,
			1,
		},
		{ 87, 3, 3 },
		{
			20,
			14,
			119,
			1,
		},
		{ 140, 2, 1 },
		{
			93,
			9,
			28,
			1,
		},
		{ 96, 3, 2 },
		{ 9, 1, 11 },
		{ 142, 2, 2 },
		{ 85, 1, 25 },
		{ 71, 1, 51 },
		{ 73, 1, 25 },
		{ 101, 2, 1 },
		{
			20,
			37,
			26,
			1,
		},
		{ 105, 1, 30 },
		{ 65, 3, 2 },
		{ 143, 3, 9 },
		{ 40, 4, 7 },
		{
			20,
			44,
			110,
			1,
		},
		{
			64,
			2,
			91,
			1,
		},
		{ 61, 1, 30 },
	},
	{
		{
			126,
			16386881,
			7,
			1,
		},
		{ 141, 2, 12 },
		{ 113, 2, 5 },
		{
			20,
			72,
			63,
			1,
		},
		{
			20,
			42,
			135,
			1,
		},
		{
			20,
			50,
			89,
			1,
		},
		{ 107, 1, 6 },
		{ 137, 3, 10 },
		{ 6, 2, 1 },
		{ 41, 1, 36 },
		{ 137, 1, 39 },
		{
			93,
			8,
			83,
			1,
		},
		{
			57,
			2,
			4,
			1,
		},
		{ 62, 3, 2 },
		{ 48, 1, 12 },
		{ 70, 5, 1 },
		{ 84, 1, 11 },
		{ 127, 3, 1 },
		{
			20,
			34,
			133,
			1,
		},
		{ 53, 1, 28 },
		{ 108, 1, 7 },
		{ 80, 1, 54 },
		{
			20,
			69,
			60,
			1,
		},
		{
			20,
			15,
			32,
			1,
		},
		{ 81, 2, 4 },
		{
			20,
			27,
			15,
			1,
		},
		{
			122,
			2,
			49,
			1,
		},
		{ 70, 1, 39 },
		{ 75, 3, 4 },
		{ 48, 2, 11 },
		{ 1, 5, 42 },
		{ 24, 3, 10 },
		{ 142, 3, 4 },
		{
			20,
			16,
			43,
			1,
		},
		{ 76, 8880324, 13 },
		{ 56, 2, 6 },
		{ 32, 3, 33 },
		{
			75,
			4,
			104,
			1,
		},
		{
			20,
			25,
			86,
			1,
		},
		{
			89,
			2,
			143,
			1,
		},
		{
			93,
			20,
			51,
			1,
		},
		{
			20,
			45,
			16,
			1,
		},
		{
			20,
			4,
			127,
			1,
		},
		{ 18, 2, 10 },
		{ 98, 1, 46 },
		{ 1, 8, 100 },
		{
			93,
			13,
			62,
			1,
		},
		{ 111, 2, 10 },
		{
			126,
			6787757,
			93,
			1,
		},
		{
			20,
			30,
			12,
			1,
		},
		{ 1, 7, "hello" },
		{ 127, 1, 23 },
		{ 68, 1, 5 },
		{ 143, 5, 12 },
		{ 135, 2, 7 },
		{ 26, 2, 10 },
		{ 90, 2, 10 },
		{ 7, 2, 1 },
		{ 60, 2, 74 },
		{ 103, 2, 3 },
		{
			63,
			4,
			13,
			1,
		},
		{ 27, 1, 30 },
		{ 106, 1, 30 },
		{ 75, 1, 39 },
		{
			20,
			52,
			72,
			1,
		},
		{ 131, 2, 10 },
		{
			50,
			2,
			116,
			1,
		},
		{ 120, 2, 1 },
		{ 33, 2, 2 },
		{ 109, 3, 2 },
		{ 121, 4, 8 },
		{
			93,
			12,
			96,
			1,
		},
		{ 50, 1, 25 },
		{ 3, 1, 44 },
		{ 12, 1, 25 },
		{ 97, 1, 12 },
		{
			86,
			2,
			84,
			1,
		},
		{ 28, 2, 10 },
		{ 140, 1, 16 },
		{ 123, 4, 10 },
		{ 40, 3, 10 },
		{ 98, 2, 6 },
		{ 115, 4, 6 },
		{ 65, 1, 30 },
		{
			20,
			22,
			122,
			1,
		},
		{ 41, 4, 11 },
		{ 144, 2, 9 },
		{ 27, 2, 7 },
		{
			20,
			17,
			144,
			1,
		},
		{ 29, 1, 13 },
		{ 133, 2, 6 },
		{ 74, 2, 4 },
		{
			20,
			65,
			23,
			1,
		},
		{ 71, 4, 3 },
		{
			126,
			9985623,
			128,
			1,
		},
		{
			20,
			5,
			120,
			1,
		},
		{ 33, 1, 0 },
		{
			93,
			4,
			24,
			1,
		},
		{ 92, 3, 10 },
	},
	{
		{
			128,
			1,
			33,
			1,
		},
		{ 104, 1, 6 },
		{
			20,
			32,
			37,
			1,
		},
		{
			20,
			57,
			106,
			1,
		},
		{
			20,
			20,
			10,
			1,
		},
		{ 80, 4, 10 },
		{
			20,
			8,
			125,
			1,
		},
		{ 54, 1, 25 },
		{ 135, 1, 30 },
		{
			93,
			5,
			136,
			1,
		},
		{
			76,
			12322323,
			2,
			1,
		},
		{ 77, 5, 0 },
		{ 42, 1, 5 },
		{ 64, 1, 25 },
		{ 43, 3, 1 },
		{
			112,
			2,
			102,
			1,
		},
		{ 105, 3, 1 },
		{ 133, 1, 33 },
		{ 124, 2, 11 },
		{ 53, 2, 1 },
		{ 42, 2, 10 },
		{
			20,
			61,
			42,
			1,
		},
		{ 65, 2, 6 },
		{ 14, 3, 3 },
		{ 77, 3, 10 },
		{ 114, 2, 4 },
		{ 10, 2, 12 },
		{ 18, 3, 6 },
		{ 116, 1, 4 },
		{ 129, 1, 29 },
		{ 37, 1, 17 },
		{ 38, 2, 6 },
		{
			20,
			54,
			131,
			1,
		},
		{ 140, 3, 1 },
		{
			137,
			4,
			108,
			1,
		},
		{ 14, 1, 55 },
		{
			93,
			27,
			118,
			1,
		},
		{ 48, 3, 10 },
		{ 9, 2, 10 },
		{ 96, 1, 30 },
		{
			20,
			24,
			47,
			1,
		},
		{ 99, 1, 21 },
		{ 82, 1, 30 },
		{ 72, 1, 25 },
		{ 111, 3, 6 },
		{ 22, 2, 1 },
		{ 119, 2, 7 },
		{ 98, 3, 1 },
		{ 4, 1, 10 },
		{ 10, 1, 55 },
		{ 43, 2, 8 },
		{ 100, 2, 6 },
		{ 127, 2, 2 },
		{ 132, 1, 29 },
		{ 134, 1, 25 },
		{ 56, 1, 10 },
		{
			20,
			11,
			67,
			1,
		},
		{ 45, 3, 70 },
		{
			93,
			15,
			142,
			1,
		},
		{ 111, 1, 33 },
		{ 119, 5, 6 },
		{ 123, 5, 0 },
		{ 88, 2, 13 },
		{ 57, 1, 25 },
		{ 131, 3, 3 },
		{
			93,
			23,
			8,
			1,
		},
		{ 121, 3, 10 },
		{ 23, 3, 6 },
		{ 92, 2, 11 },
		{ 74, 3, 1 },
		{ 62, 4, 3 },
		{
			20,
			41,
			90,
			1,
		},
		{
			20,
			63,
			141,
			1,
		},
		{ 26, 1, 55 },
		{ 113, 3, 7 },
		{ 90, 3, 4 },
		{ 136, 2, 4 },
		{ 32, 2, 7 },
		{
			20,
			53,
			38,
			1,
		},
		{ 81, 1, 18 },
		{
			20,
			73,
			44,
			1,
		},
		{ 23, 2, 11 },
		{
			126,
			12322323,
			55,
			1,
		},
		{ 34, 1, 25 },
		{ 125, 1, 55 },
		{
			20,
			59,
			112,
			1,
		},
		{ 130, 2, 2 },
		{
			20,
			38,
			109,
			1,
		},
		{ 118, 1, 9 },
		{ 75, 5, 1 },
		{
			20,
			64,
			14,
			1,
		},
		{
			20,
			18,
			11,
			1,
		},
		{ 70, 2, 13 },
		{ 11, 1, 55 },
		{ 62, 2, 5 },
		{ 3, 2, 1 },
		{
			73,
			2,
			48,
			1,
		},
		{ 98, 4, 3 },
		{ 131, 1, 30 },
	},
	{
		{
			20,
			19,
			99,
			1,
		},
		{ 1, 9, "big number" },
		{ 47, 4, 11 },
		{
			20,
			33,
			85,
			1,
		},
		{ 24, 1, 8 },
		{
			20,
			71,
			92,
			1,
		},
		{ 8, 1, 16 },
		{ 77, 1, 52 },
		{
			93,
			22,
			25,
			1,
		},
		{ 110, 1, 25 },
		{ 109, 1, 30 },
		{ 121, 2, 9 },
		{ 19, 1, 54 },
		{
			93,
			19,
			98,
			1,
		},
		{
			20,
			46,
			27,
			1,
		},
		{ 135, 3, 3 },
		{
			20,
			28,
			17,
			1,
		},
		{ 77, 2, 0 },
		{ 47, 3, 13 },
		{ 45, 1, 8 },
		{
			20,
			35,
			113,
			1,
		},
		{ 8, 4, 5 },
		{ 4, 2, 6 },
		{ 144, 1, 55 },
		{ 59, 1, 25 },
		{ 136, 1, 5 },
		{ 52, 1, 7 },
		{
			76,
			6787757,
			20,
			1,
		},
		{ 130, 1, 3 },
		{ 82, 2, 11 },
		{ 69, 1, 7 },
		{ 66, 3, 1 },
		{ 40, 1, 54 },
		{ 22, 3, 9 },
		{
			93,
			3,
			79,
			1,
		},
		{ 143, 4, 11 },
		{ 6, 3, 1 },
		{
			20,
			3,
			6,
			1,
		},
		{ 71, 2, 4 },
		{
			93,
			21,
			75,
			1,
		},
		{ 1, 6, "print" },
		{
			2,
			1,
			126,
			1,
		},
		{ 63, 5, 0 },
		{ 137, 5, -1 },
		{ 38, 1, 55 },
		{ 16, 3, 2 },
		{ 102, 1, 6 },
		{
			20,
			43,
			19,
			1,
		},
		{ 63, 3, 10 },
		{ 143, 1, 5 },
		{ 11, 2, 10 },
		{
			93,
			26,
			50,
			1,
		},
		{ 21, 1, 7 },
		{ 18, 1, 33 },
		{ 107, 2, 4 },
		{ 116, 2, 1 },
		{
			93,
			25,
			129,
			1,
		},
		{
			20,
			2,
			66,
			1,
		},
		{
			20,
			70,
			18,
			1,
		},
		{ 117, 3, 1 },
		{ 88, 3, 5 },
		{ 114, 3, 1 },
		{ 126, 1319536, false },
		{ 144, 3, 4 },
		{ 13, 1, 11 },
		{ 91, 1, 5 },
		{ 41, 3, 10 },
		{
			20,
			47,
			137,
			1,
		},
		{ 21, 2, 10 },
		{ 37, 2, 14 },
		{ 94, 3, 4 },
		{ 74, 1, 18 },
		{
			72,
			2,
			56,
			1,
		},
		{
			20,
			49,
			35,
			1,
		},
		{ 75, 2, 5 },
		{ 15, 3, 12 },
		{
			93,
			2,
			71,
			1,
		},
		{
			85,
			2,
			52,
			1,
		},
		{ 11, 3, 8 },
		{ 139, 3, 1 },
		{
			20,
			23,
			82,
			1,
		},
		{ 36, 2, 4 },
		{ 51, 1, 5 },
		{ 3, 3, 5 },
		{ 112, 1, 25 },
		{ 120, 1, 5 },
		{ 83, 2, 4 },
		{ 29, 2, 12 },
		{ 49, 2, 11 },
		{
			20,
			10,
			61,
			1,
		},
		{
			93,
			14,
			34,
			1,
		},
		{ 1, 10, "small" },
		{ 133, 3, 6 },
		{ 87, 2, 1 },
		{ 117, 1, 30 },
		{ 62, 1, 46 },
		{
			20,
			56,
			57,
			1,
		},
		{ 41, 2, 9 },
	},
}, 144, 39), ...);