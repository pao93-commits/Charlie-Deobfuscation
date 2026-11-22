local v68, v75, v79, v71, v85, v80, v81, v84, v1, v77, v70, v66, v74, v73, v78, v83, v82;
local function v2(v9)
	local v15, v12, v13, v14;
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
	local v23, v25, v24, v22;
	return (v20 * v21) / v2(v20, v21);
end;
local v4 = 0;
local function v5(...)
	local v26, v32, v31, v30;
	local v27 = true;
	for v28, v29 in ipairs({ ... }) do
		if v27 then
			v31 = v29;
			v32 = v31;
			v26 = v29;
			v30 = false;
			v27 = v30;
		else
			v30 = v29 < v26;
			if v30 then
				v30 = v29;
				v26 = v30;
			end;
			v30 = v29 > v32;
			if v30 then
				v30 = v29;
				v32 = v30;
			end;
		end;
	end;
	return v26, v32;
end;
local function v6(v37)
	local v38 = 0;
	local function v39(v40)
		local v43, v45, v44, v41, v42;
		v38 = v38 + v40;
		v4 = v4 + 1;
		return v37  .. (":" .. v38);
	end;
	return v39;
end;
local v46 = v6("alpha");
local v36 = v6("beta");
local function v7(v47)
	local v53, v54, v49, v51, v52, v48;
	for v51 = 2, #v47, 1 do
		v52 = v47[v51];
		v48 = 1;
		v49 = v51 - v48;
		while v49 >= 1 and v47[v49] > v52 do
			v47[v49 + 1] = v47[v49];
			v49 = v49 - 1;
		end;
		v47[v49 + 1] = v52;
	end;
	return v47;
end;
local function v8(v58, ...)
	local v61, v60;
	local v59 = { ... };
	return table.concat(v59, v58);
end;
local v62 = {};
for v64 = 1, 10, 1 do
	v62[v64] = (v64 * 37) % 41 + v1(v64 % 7);
	v66 = v46(v64);
end;
v7(v62);
local v63 = 0;
local v64 = 1;
while v64 <= #v62 do
	v63 = v63 + v62[v64] * v64;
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
for v66 = 1, 4, 1 do
	v68 = "";
	for v71 = 1, v66, 1 do
		v68 = v68  .. "*";
	end;
	v75[v66] = v68;
end;
v66 = "";
v74 = "prometheus";
for v72 = 1, 10, 1 do
	v71 = v74.sub(v74, v72, v72);
	v79 = v72 % 2;
	v78 = 0;
	v70 = v79 == v78;
	if v70 then
		v77 = "upper";
		v79 = string[v77];
		v78 = v79(v71);
		v70 = v66  .. v78;
		v66 = v70;
	else
		v70 = v66  .. v71;
		v66 = v70;
	end;
end;
v70 = v1(12);
v79 = v1(15);
v78 = v2(48, 36);
local v76 = 8;
v71 = { v3(6, v76) };
local v69 = { v8("|", "A", v70, v79, v78, v3(6, v76)) };
print(v8("|", "A", v70, v79, v78, v3(6, v76)));
print("B " .. table.concat(v62, ","));
print("C " .. (v63  .. (" " .. (v64  .. (" " .. v73)))));
v69 = "D " .. (v46(0) .. (" " .. (v36(5) .. (" " .. (v36(2) .. (" " .. v4))))));
print(v69);
v79 = 7;
v70 = 9;
v71 = -2;
local v65 = 4;
v68 = { v5(v65, v71, v70, v79) };
print("E", v5(v65, v71, v70, v79));
print("F " .. table.concat(v75, "/"));
v68 = "G ";
v69 = v68  .. v66;
print(v69);
local v72 = 900;
local v67 = v63 > v72;
if v67 then
	v69 = "H branch-high";
	v72 = print(v69, #v66);
else
	v69 = 10;
	v72 = #v62;
	v67 = v72 == v69;
	if v67 then
		v69 = "H branch-mid";
		print(v69);
	else
		print("H branch-low");
	end;
end;