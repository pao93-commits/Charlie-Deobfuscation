local v82, v1, v84, v71, v66, v83, v74, v80, v70, v81, v85, v77, v79, v75, v73, v78, v68;
local function v2(v9)
	local v15, v14, v13, v12;
	local v10 = 2;
	local v11 = v9 < v10;
	if v11 then
		return v9;
	else
		return v1(v9 - 1) + v1(v9 - 2);
	end;
end;
v1 = v2;
v2 = function(v16, v17)
		local v19, v18;
		while v17 ~= 0 do
			v16, v17 = v17, v16 % v17;
		end;
		return v16;
	end;
local function v3(v20, v21)
	local v25, v24, v22, v23;
	return (v20 * v21) / v2(v20, v21);
end;
local function v4(...)
	local v33, v28, v26, v31, v32;
	local v27 = true;
	for v29, v30 in ipairs({ ... }) do
		if v27 then
			v32 = v30;
			v28 = v32;
			v33 = v30;
			v31 = false;
			v27 = v31;
		else
			v31 = v30 < v33;
			if v31 then
				v31 = v30;
				v33 = v31;
			end;
			v31 = v30 > v28;
			if v31 then
				v31 = v30;
				v28 = v31;
			end;
		end;
	end;
	return v33, v28;
end;
local v5 = 0;
local function v6(v36)
	local v37 = 0;
	local function v38(v39)
		local v44, v43, v41, v40, v42;
		v37 = v37 + v39;
		v5 = v5 + 1;
		return v36  .. (":" .. v37);
	end;
	return v38;
end;
local v46 = v6("alpha");
local v45 = v6("beta");
local v47 = {};
local function v7(v48, ...)
	local v51, v50;
	local v49 = { ... };
	return table.concat(v49, v48);
end;
local function v8(v52)
	local v58, v59, v54, v56, v57, v53;
	for v56 = 2, #v52, 1 do
		v57 = v52[v56];
		v53 = 1;
		v54 = v56 - v53;
		while v54 >= 1 and v52[v54] > v57 do
			v52[v54 + 1] = v52[v54];
			v54 = v54 - 1;
		end;
		v52[v54 + 1] = v57;
	end;
	return v52;
end;
for v64 = 1, 10, 1 do
	v47[v64] = (v64 * 37) % 41 + v1(v64 % 7);
	v68 = v46(v64);
end;
v8(v47);
local v63 = 0;
local v64 = 1;
while v64 <= #v47 do
	v63 = v63 + v47[v64] * v64;
	v75 = 900;
	v73 = v63 > v75;
	if v73 then
		break;
	else
		v75 = 1;
		v73 = v64 + v75;
		v64 = v73;
	end;
end;
v73 = 0;
repeat
	v73 = v73 + 7;
	v74 = 30;
until v73 >= v74;
v75 = {};
for v68 = 1, 4, 1 do
	v66 = "";
	for v71 = 1, v68, 1 do
		v66 = v66  .. "*";
	end;
	v75[v68] = v66;
end;
v74 = "prometheus";
v68 = "";
for v72 = 1, 10, 1 do
	v71 = v74.sub(v74, v72, v72);
	v79 = v72 % 2;
	v78 = 0;
	v70 = v79 == v78;
	if v70 then
		v77 = "upper";
		v79 = string[v77];
		v78 = v79(v71);
		v70 = v68  .. v78;
		v68 = v70;
	else
		v70 = v68  .. v71;
		v68 = v70;
	end;
end;
v70 = v1(12);
v79 = v1(15);
v78 = v2(48, 36);
local v76 = 8;
v71 = { v3(6, v76) };
local v69 = { v7("|", "A", v70, v79, v78, v3(6, v76)) };
print(v7("|", "A", v70, v79, v78, v3(6, v76)));
print("B " .. table.concat(v47, ","));
print("C " .. (v63  .. (" " .. (v64  .. (" " .. v73)))));
v69 = "D " .. (v46(0) .. (" " .. (v45(5) .. (" " .. (v45(2) .. (" " .. v5))))));
print(v69);
v79 = 7;
local v65 = 4;
v71 = -2;
v70 = 9;
v66 = { v4(v65, v71, v70, v79) };
print("E", v4(v65, v71, v70, v79));
print("F " .. table.concat(v75, "/"));
v66 = "G ";
v69 = v66  .. v68;
print(v69);
local v72 = 900;
local v67 = v63 > v72;
if v67 then
	v69 = "H branch-high";
	v72 = print(v69, #v68);
else
	v72 = #v47;
	v69 = 10;
	v67 = v72 == v69;
	if v67 then
		v69 = "H branch-mid";
		print(v69);
	else
		print("H branch-low");
	end;
end;