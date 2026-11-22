local v25, v17, v18, v19, v20, v22, v23, v24, v38, v32, v33, v34, v35, v39, v40;
local function v2(a1)
	local v5, v3, v1, v6, v7;
	local v4 = 2;
	if a1 < v4 then
		return a1;
	end;
	return v2(a1 - 1) + v2(a1 - 2);
end;
local function v3(a1, a2)
	local v2, v3, v1, v4, v5;
	while a2 ~= 0 do
		a1, a2 = a2, a1 % a2;
	end;
	return a1;
end;
local function v4(a1, a2)
	local v1, v4, v2, v5, v6;
	return (a1 * a2) / v3(a1, a2);
end;
local function v5(...)
	local v4, v5, v6, v10, v18, v19, v20;
	local v3 = true;
	local v2 = { ... };
	local v11, v12, v13 = ipairs(v2);
	for v14, v16 in v11, v12, v13 do
		v19 = v6;
		if v3 then
			v18, v19 = v16, v16;
			v6 = v19;
			v5 = v18;
			v3 = false;
		else
			if v16 < v5 then
				v20 = v16;
				v5 = v20;
			end;
			if v16 > v6 then
				v18 = v16;
				v6 = v18;
			end;
		end;
	end;
	local v1 = v5;
	v2 = v6;
	return v1, v2;
end;
local v6 = 0;
local function v7(a1)
	local v2 = 0;
	local function v1(a1_1)
		local v3, v4, v1, v5;
		v2 = v2 + a1_1;
		v6 = v6 + 1;
		return a1  .. ((":" .. v2));
	end;
	return v1;
end;
local v1 = v7("alpha");
local v9 = v7("beta");
local function v8(a1)
	local v2, v1, v3, v6, v7, v8, v9, v10, v11, v12, v13, v14;
	for v4 = 2, #a1, 1 do
		v6 = v4;
		v7 = a1[v6];
		v9 = v6 - 1;
		v8 = 1;
		v11 = v9 >= v8;
		if v11 then
			v11 = a1;
			v12 = v11[v9];
			v8 = v12 > v7;
		else
 
		end;
		while v9 >= 1 and a1[v9] > v7 do
			a1[v9 + 1] = a1[v9];
			v9 = v9 - 1;
		end;
		a1[v9 + 1] = v7;
	end;
	return a1;
end;
local function v11(a1, ...)
	local v3, v1;
	local v2 = { ... };
	return table.concat(v2, a1);
end;
local v12 = {};
for v15 = 1, 10, 1 do
	v17 = v15;
	v12[v17] = (v17 * 37) % 41 + v2(v17 % 7);
	v1(v17);
end;
local v14 = v8;
v14(v12);
local v13 = 0;
local v10 = 1;
while v10 <= #v12 do
	v14 = v13;
	v22 = nil;
	v13 = v14 + v12[v10] * v10;
	v14 = nil;
	if v13 > 900 then
		break;
	end;
	v10 = v10 + 1;
end;
v14 = 0;
repeat
	v14 = v14 + 7;
	v18 = v14 >= 30;
until v18;
v22 = {};
for v26 = 1, 4, 1 do
	v23 = "";
	for v30 = 1, v26, 1 do
		v23 = v23  .. "*";
	end;
	v22[v26] = v23;
end;
v18 = "";
for v36 = 1, 10, 1 do
	v24 = v36;
	v35 = "prometheus";
	v33 = string.sub(v35, v24, v24);
	v38 = v24 % 2;
	v39 = 0;
	v34 = v38 == v39;
	if v34 then
		v34 = v18;
		v35 = string.upper;
		v38 = v33;
		v39 = v35(v38);
		v18 = v34  .. v39;
	else
		v35 = v18;
		v34 = v33;
		v39 = v35  .. v34;
		v18 = v39;
	end;
end;
v34 = v2(12);
v38 = v2(15);
local v41 = v3(48, 36);
print(v11("|", "A", v34, v38, v41, v4(6, 8)));
v41 = "B " .. table.concat(v12, ",");
print(v41);
print("C " .. (v13  .. (" " .. (v10  .. (" " .. v14)))));
local v29 = v1(0);
v38 = v9(5) .. (" " .. (v9(2) .. (" " .. v6)));
print("D " .. (v29  .. (" " .. v38)));
print("E", v5(4, -2, 9, 7));
local v21 = "F ";
local v42 = v21  .. table.concat(v22, "/");
print(v42);
local v28 = print;
v28("G " .. v18);
v42 = v13 > 900;
if v42 then
	v28 = "H branch-high";
	v21 = #v18;
	print(v28, v21);
else
	v42 = 10;
	local v43 = v42;
	if #v43 == v42 then
		v21 = "H branch-mid";
		print(v21);
	else
		print("H branch-low");
	end;
end;