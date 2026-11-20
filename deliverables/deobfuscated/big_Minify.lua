local function x(c)
	if c < 2 then
		return c;
	end;
	return x(c - 1) + x(c - 2);
end;
local function c(x, c)
	while c ~= 0 do
		local C = c;
		c = x % c;
		x = C;
	end;
	return x;
end;
local function C(x, C)
	return ((x * C)) / c(x, C);
end;
local function h(...)
	local x, c;
	local C = true;
	for h, b in ipairs({ ... }) do
		if C then
			x, c = b, b;
			C = false;
		else
			if b < x then
				x = b;
			end;
			if b > c then
				c = b;
			end;
		end;
	end;
	return x, c;
end;
local b = 0;
local function i(x)
	local c = 0;
	return function(C)
		c = c + C;
		b = b + 1;
		return x .. ((":" .. c));
	end;
end;
local d = i("alpha");
local V = i("beta");
local function n(x)
	for c = 2, #x, 1 do
		local C = x[c];
		local h = c - 1;
		while h >= 1 and x[h] > C do
			x[h + 1] = x[h];
			h = h - 1;
		end;
		x[h + 1] = C;
	end;
	return x;
end;
local function P(x, ...)
	return table.concat({ ... }, x);
end;
local O = {};
for c = 1, 10, 1 do
	O[c] = ((c * 37)) % 41 + x(c % 7);
	d(c);
end;
n(O);
local R = 0;
local m = 1;
while m <= #O do
	R = R + O[m] * m;
	if R > 900 then
		break;
	end;
	m = m + 1;
end;
local s = 0;
repeat
	s = s + 7;
until s >= 30;
local t = {};
for x = 1, 4, 1 do
	local c = "";
	for x = 1, x, 1 do
		c = c .. "*";
	end;
	t[x] = c;
end;
local U = "prometheus";
local a = "";
for x = 1, #U, 1 do
	local c = U:sub(x, x);
	if x % 2 == 0 then
		a = a .. string.upper(c);
	else
		a = a .. c;
	end;
end;
print(P("|", "A", x(12), x(15), c(48, 36), C(6, 8)));
print("B " .. table.concat(O, ","));
print("C " .. ((R .. ((" " .. ((m .. ((" " .. s)))))))));
print("D " .. ((d(0) .. ((" " .. ((V(5) .. ((" " .. ((V(2) .. ((" " .. b)))))))))))));
print("E", h(4, -2, 9, 7));
print("F " .. table.concat(t, "/"));
print("G " .. a);
if R > 900 then
	print("H branch-high", #a);
elseif #O == 10 then
	print("H branch-mid");
else
	print("H branch-low");
end;