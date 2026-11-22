local function main(...)
	local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v25, v17, v18, v19, v20, v21, v22, v23, v24, v28, v29, v38, v32, v33, v34, v35, v39, v40, v41, v42;
	v1 = nil;
	v2 = v1;
	v1 = function(a1)
			local v5, v3, v1, v6, v7;
			local v4 = 2;
			if a1 < v4 then
				return a1;
			end;
			return v2(a1 - 1) + v2(a1 - 2);
		end;
	v2 = v1;
	v1 = nil;
	v3 = v1;
	v1 = function(a1, a2)
			local v2, v3, v1, v4, v5;
			while a2 ~= 0 do
				v2 = a2;
				v3 = v2;
				v2 = nil;
				v2 = a1;
				v4 = a2;
				v5 = v2 % v4;
				a2 = v5;
				v5 = nil;
				v5 = v3;
				a1 = v5;
			end;
			return a1;
		end;
	v3 = v1;
	v1 = function(a1, a2)
			local v1, v4, v2, v5, v6;
			return (a1 * a2) / v3(a1, a2);
		end;
	v4 = v1;
	v1 = function(...)
			local v3, v4, v5, v6, v2, v10, v1, v18, v19, v20;
			v3 = nil;
			v4 = nil;
			v5 = v3;
			v6 = v4;
			v3 = true;
			v2 = { ... };
			local v11, v12, v13 = ipairs(v2);
			for v14, v16 in v11, v12, v13 do
				v19 = v6;
				if v3 then
					v18 = nil;
					v18 = v16;
					v19 = v16;
					v6 = v19;
					v5 = v18;
					v3 = false;
				else
					if v16 < v5 then
						v20 = nil;
						v20 = v16;
						v5 = v20;
					end;
					if v16 > v6 then
						v18 = nil;
						v18 = v16;
						v6 = v18;
					end;
				end;
			end;
			return v5, v6;
		end;
	v5 = v1;
	v6 = 0;
	v1 = function(a1)
			local v1, v2;
			v2 = 0;
			v1 = function(a1_1)
					local v3, v4, v1, v5;
					v2 = v2 + a1_1;
					v6 = v6 + 1;
					v1 = ":";
					v1 = a1  .. (v1  .. v2);
					return v1;
				end;
			return v1;
		end;
	v7 = v1;
	v1 = v7("alpha");
	v9 = v7("beta");
	v10 = function(a1)
			local v2, v1, v3, v6, v7, v8, v9, v10, v11, v12, v13, v14;
			for v4 = 2, #a1, 1 do
				v6 = v4;
				v7 = a1;
				v8 = v6;
				v9 = v7[v8];
				v7 = v9;
				v9 = nil;
				v8 = 1;
				v10 = v6 - v8;
				v8 = nil;
				v9 = v10;
				v10 = nil;
				v10 = v9;
				v8 = 1;
				v11 = v10 >= v8;
				v10 = v11;
				if v11 then
					v11 = nil;
					v11 = a1;
					v8 = v9;
					v12 = v11[v8];
					v8 = v12 > v7;
					v10 = v8;
				else
 
				end;
				while v9 >= 1 and a1[v9] > v7 do
					v8 = a1;
					v12 = v9;
					v11 = 1;
					v13 = v12 + v11;
					v12 = a1;
					v11 = v9;
					v14 = v12[v11];
					v8[v13] = v14;
					v8 = 1;
					v14 = v9 - v8;
					v9 = v14;
				end;
				v10 = nil;
				v10 = a1;
				v14 = v9;
				v13 = 1;
				v8 = v14 + v13;
				v14 = v7;
				v10[v8] = v14;
			end;
			return a1;
		end;
	v8 = v10;
	v10 = function(a1, ...)
			local v2, v3, v1;
			v2 = { ... };
			return table.concat(v2, a1);
		end;
	v11 = v10;
	v10 = {};
	v12 = v10;
	for v15 = 1, 10, 1 do
		v17 = v15;
		v18 = v12;
		v19 = v17;
		v20 = v17;
		v21 = 37;
		v22 = v20 * v21;
		v20 = 41;
		v21 = v22 % v20;
		v22 = v2;
		v23 = 7;
		v24 = v17 % v23;
		v20 = v22(v24);
		v22 = v21 + v20;
		v18[v19] = v22;
		v19 = v1;
		v18 = v17;
		v19(v18);
	end;
	v14 = v8;
	v14(v12);
	v13 = 0;
	v10 = 1;
	while v10 <= #v12 do
		v14 = v13;
		v25 = v12;
		v18 = v10;
		v22 = v25[v18];
		v18 = v22 * v10;
		v22 = nil;
		v13 = v14 + v18;
		v14 = 900;
		v18 = v13 > v14;
		v14 = nil;
		if v18 then
			break;
		end;
		v18 = v10;
		v22 = 1;
		v14 = v18 + v22;
		v10 = v14;
	end;
	v19 = nil;
	v14 = 0;
	repeat
		v19 = v14;
		v18 = 7;
		v22 = v19 + v18;
		v14 = v22;
		v19 = 30;
		v18 = v14 >= v19;
	until v18;
	v18 = {};
	v22 = v18;
	for v26 = 1, 4, 1 do
		v24 = "";
		v23 = v24;
		for v30 = 1, v26, 1 do
			v33 = v23;
			v34 = "*";
			v35 = v33  .. v34;
			v23 = v35;
		end;
		v29 = v22;
		v20 = v26;
		v28 = v20;
		v24 = v23;
		v29[v28] = v24;
	end;
	v18 = "";
	for v36 = 1, #"prometheus", 1 do
		v24 = v36;
		v35 = "prometheus";
		v38 = "sub";
		v33 = v35[v38];
		v38 = nil;
		v38 = v24;
		v34 = v24;
		v39 = v33(v35, v38, v34);
		v33 = v39;
		v39 = nil;
		v34 = 2;
		v38 = v24 % v34;
		v34 = nil;
		v39 = 0;
		v34 = v38 == v39;
		if v34 then
			v34 = nil;
			v34 = v18;
			v38 = string;
			v39 = "upper";
			v35 = v38[v39];
			v38 = v33;
			v39 = v35(v38);
			v18 = v34  .. v39;
		else
			v35 = v18;
			v34 = v33;
			v39 = v35  .. v34;
			v18 = v39;
		end;
		v39 = v36 + 1;
		v25 = v39;
	end;
	v34 = v2(12);
	v38 = v2(15);
	v41 = v3(48, 36);
	print(v11("|", "A", v34, v38, v41, v4(6, 8)));
	v41 = "B " .. table.concat(v12, ",");
	print(v41);
	print("C " .. (v13  .. (" " .. (v10  .. (" " .. v14)))));
	v29 = v1(0);
	v39 = v9(5);
	v25 = v9(2);
	v25 = " " .. (v25  .. (" " .. v6));
	v39 = " " .. (v39  .. v25);
	v29 = "D " .. (v29  .. v39);
	print(v29);
	print("E", v5(4, -2, 9, 7));
	v21 = "F ";
	v42 = v21  .. table.concat(v22, "/");
	print(v42);
	v28 = print;
	v28("G " .. v18);
	v42 = v13 > 900;
	v38 = nil;
	if v42 then
		print("H branch-high", #v18);
	else
		v42 = 10;
		local v43 = v42;
		if #v43 == v42 then
			print("H branch-mid");
		else
			print("H branch-low");
		end;
	end;
	return;
end;
main();