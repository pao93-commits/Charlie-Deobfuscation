local function R(f)
	if f < 2 then
		return f;
	end;
	return R(f - 1) + R(f - 2);
end;
local f = 0;
local function G(R)
	local G = R;
	return function(R)
		G = G + R;
		f = f + 1;
		return G;
	end;
end;
local K = G(100);
local h = G(0);
local C = {
		"alpha",
		"beta",
		"gamma",
		"delta",
	};
local y = "";
for R, f in ipairs(C) do
	y = y .. ((f .. ((R < #C and "-" or ""))));
end;
local function x(...)
	local R = 0;
	for f, G in ipairs({ ... }) do
		R = R + G;
	end;
	return R;
end;
local t = {};
for f = 1, 8, 1 do
	t[f] = R(f) * 3 + x(f, f * 2);
	K(f);
	h(R(f));
end;
local function P(R)
	local f = "";
	for G = #R, 1, -1 do
		f = f .. R:sub(G, G);
	end;
	return f;
end;
print(y);
print(K(0), h(0), f);
print(t[1], t[5], t[8]);
print(P("devirtualize"), x(1, 2, 3, 4, 5));
if t[8] > 200 then
	print("large", #y);
else
	print("compact");
end;