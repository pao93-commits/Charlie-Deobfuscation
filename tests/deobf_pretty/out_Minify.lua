local function a(X)
	if X < 2 then
		return X;
	end;
	return a(X - 1) + a(X - 2);
end;
local X = "hunter2_mobile_infantry";
local r = {};
for X = 1, 5, 1 do
	r[X] = a(X) * 10 + 42;
end;
print("hello", X, r[1], r[5], a(10));
if r[5] > 100 then
	print("big number", #X);
else
	print("small");
end;