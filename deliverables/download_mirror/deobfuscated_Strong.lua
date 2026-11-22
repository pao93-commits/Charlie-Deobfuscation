local v123, v152, v122, v153, v154, v21, v2, v35, v232, v26, v22, sub, v32, v23, v36, v19, sub2, v40;
local function v1(a1)
	local v5, v3, a1_1, v6, v7;
	local v4 = 2;
	if a1 < v4 then
		return a1;
	end;
	return v1(a1 - 1) + v1(a1 - 2);
end;
local function v12(a1, a2)
	local a2_1, a22, v1, a23, v3;
	while a2 ~= 0 do
		a22 = a2;
		a2 = a1 % a2;
		v3, a1 = a22, a22;
	end;
	return a1;
end;
local function v13(a1, a2)
	local v1, v4, v2, v5, v6;
	return ((a1 * a2)) / v12(a1, a2);
end;
local function v14(...)
	local v4, v163, v162, v10, v1, v16, v6, v164;
	local v3 = true;
	local v2 = { ... };
	local v11, v12, v13 = ipairs(v2);
	for v14, v16_1 in v11, v12, v13 do
		if v3 then
			v162, v163 = v16_1, v16_1;
			v3 = false;
		else
			if v16_1 < v163 then
				v163 = v16_1;
			end;
			if v16_1 > v162 then
				v162 = v16_1;
			end;
		end;
	end;
	return v163, v162;
end;
local v4 = 0;
local function v17(a1)
	local v15 = 0;
	local function v1(a1_1)
		local v3, v4_1, v5;
		local v1 = v15 + a1_1;
		v15 = v1;
		v4 = v4 + 1;
		v1 = a1  .. ((":" .. v1));
		return v1;
	end;
	return v1;
end;
local v9 = v17("alpha");
local v10 = v17("beta");
local function v102(a1)
	local v2, v1, v3, v42, a12, v43, a13, v92, a14, a15, v13, a16;
	for v4 = 2, #a1, 1 do
		a12 = a1[v4];
		a13 = v4 - 1;
		a14 = a13 >= 1;
		if a14 then
			a14 = a1;
		end;
		while a13 >= 1 and a1[a13] > a12 do
			a14 = a13;
			a1[a13 + 1] = a1[a13];
			a13 = a13 - 1;
		end;
		a1[a13 + 1] = a12;
	end;
	return a1;
end;
local function v103(a1, ...)
	local v3, v1;
	local v2 = { ... };
	return table.concat(v2, a1);
end;
local v104 = {};
for v15 = 1, 10, 1 do
	v2 = v1;
	v35 = 7;
	v104[v15] = ((v15 * 37)) % 41 + v1(v15 % 7);
	v122 = v15;
	v9(v15);
end;
local v8 = v102;
v102(v104);
local v13_1 = 0;
local v142 = 1;
while v142 <= #v104 do
	v13_1 = v13_1 + v104[v142] * v142;
	if v13_1 > 900 then
		break;
	end;
	v122 = v142;
	v2 = 1;
	v142 = v142 + 1;
end;
v8 = 0;
repeat
	v2 = v8 + 7;
	v8 = v2;
	v122 = v2 >= 30;
until v122;
v2 = {};
for v26_1 = 1, 4, 1 do
	v35 = "";
	for v30 = 1, v26_1, 1 do
		v23 = v35;
		v36 = "*";
		v35 = v35  .. "*";
	end;
	v22 = v2;
	v2[v26_1] = v35;
end;
v122 = "";
for v36_1 = 1, 10, 1 do
	v23 = string.sub("prometheus", v36_1, v36_1);
	sub = v36_1 % 2;
	sub2 = 0;
	v36 = sub == 0;
	if v36 then
		v36 = v122;
		sub = v23;
		sub2 = string.upper(v23);
		v122 = v122  .. sub2;
	else
		v36 = v23;
		sub2 = v122  .. v23;
		v122 = sub2;
	end;
end;
v36 = v1(12);
sub = v1(15);
local v41 = v12(48, 36);
print(v103("|", "A", v36, sub, v41, v13(6, 8)));
v41 = "B " .. table.concat(v104, ",");
print(v41);
print("C " .. ((v13_1  .. ((" " .. ((v142  .. ((" " .. v8)))))))));
v22 = "D " .. ((v9(0) .. ((" " .. ((v10(5) .. ((" " .. ((v10(2) .. ((" " .. v4))))))))))));
print(v22);
print("E", v14(4, -2, 9, 7));
local print_1 = "F " .. table.concat(v2, "/");
print(print_1);
print("G " .. v122);
if v13_1 > 900 then
	print("H branch-high", #v122);
else
	local v43 = 10;
	if #v43 == 10 then
		print("H branch-mid");
	else
		print("H branch-low");
	end;
end;