local function main(...)
	local v9, v1, v12, v13, v14, v4, v17, v102, v10, v142, v103, v104, v13_1, v8, v123, v152, v122, v153, v154, v21, v2, v35, v232, v26, v22, sub, v32, v23, v36, v19, sub2, v40, v41, print_1;
	v9 = function(a1)
			local v5, v3, a1_1, v6, v7;
			local v4 = 2;
			if a1 < v4 then
				return a1;
			end;
			return v1(a1 - 1) + v1(a1 - 2);
		end;
	v1 = v9;
	v9 = function(a1, a2)
			local a2_1, a22, v1, a23, v3;
			while a2 ~= 0 do
				a22 = a2;
				v3 = a1 % a2;
				a2 = v3;
				v3 = nil;
				v3 = a22;
				a1 = a22;
			end;
			return a1;
		end;
	v12 = v9;
	v9 = function(a1, a2)
			local v1, v4, v2, v5, v6;
			return ((a1 * a2)) / v12(a1, a2);
		end;
	v13 = v9;
	v9 = function(...)
			local v3, v4, v163, v162, v2, v10, v1, v16, v6, v164;
			v163 = nil;
			v162 = nil;
			v3 = true;
			v2 = { ... };
			local v11, v12, v13 = ipairs(v2);
			for v14, v16_1 in v11, v12, v13 do
				if v3 then
					v162 = v16_1;
					v163 = v16_1;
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
	v14 = v9;
	v4 = 0;
	v9 = function(a1)
			local v1, v15;
			v15 = 0;
			v1 = function(a1_1)
					local v3, v4_1, v1, v5;
					v1 = v15 + a1_1;
					v15 = v1;
					v4 = v4 + 1;
					v1 = a1  .. ((":" .. v1));
					return v1;
				end;
			return v1;
		end;
	v17 = v9;
	v9 = v17("alpha");
	v10 = v17("beta");
	v142 = function(a1)
			local v2, v1, v3, v42, a12, v43, a13, v92, a14, a15, v13, a16;
			for v4 = 2, #a1, 1 do
				a12 = a1;
				v43 = v4;
				a13 = a1[v4];
				a12 = a1[v4];
				a13 = nil;
				v43 = 1;
				v92 = v4 - 1;
				v43 = nil;
				a13 = v92;
				v92 = nil;
				v92 = a13;
				v43 = 1;
				a14 = a13 >= 1;
				v92 = a14;
				if a14 then
					a14 = nil;
					a14 = a1;
					v43 = a13;
					v43 = a1[a13] > a12;
					v92 = v43;
				end;
				while a13 >= 1 and a1[a13] > a12 do
					v43 = a1;
					a14 = 1;
					v13 = a13 + 1;
					a14 = a13;
					a16 = a1[a13];
					a1[v13] = a1[a13];
					v43 = 1;
					a16 = a13 - 1;
					a13 = a16;
				end;
				v92 = nil;
				v92 = a1;
				a16 = a13;
				v13 = 1;
				v43 = a13 + 1;
				a16 = a12;
				a1[v43] = a12;
			end;
			return a1;
		end;
	v102 = v142;
	v142 = function(a1, ...)
			local v2, v3, v1;
			v2 = { ... };
			return table.concat(v2, a1);
		end;
	v103 = v142;
	v142 = {};
	v104 = v142;
	for v15 = 1, 10, 1 do
		v122 = v104;
		v153 = v15;
		v154 = v15;
		v21 = 37;
		v2 = v15 * 37;
		v154 = 41;
		v21 = v2 % 41;
		v2 = v1;
		v35 = 7;
		v232 = v15 % 7;
		v154 = v1(v232);
		v2 = v21 + v154;
		v104[v15] = v2;
		v153 = v9;
		v122 = v15;
		v9(v15);
	end;
	v8 = v102;
	v102(v104);
	v13_1 = 0;
	v142 = 1;
	while v142 <= #v104 do
		v8 = v13_1;
		v123 = v104;
		v122 = v142;
		v2 = v104[v142];
		v122 = v104[v142] * v142;
		v2 = nil;
		v13_1 = v13_1 + v122;
		v8 = 900;
		v122 = v13_1 > 900;
		v8 = nil;
		if v122 then
			break;
		end;
		v122 = v142;
		v2 = 1;
		v8 = v142 + 1;
		v142 = v8;
	end;
	v8 = 0;
	repeat
		v153 = v8;
		v122 = 7;
		v2 = v8 + 7;
		v8 = v2;
		v153 = 30;
		v122 = v2 >= 30;
	until v122;
	v122 = {};
	v2 = v122;
	for v26_1 = 1, 4, 1 do
		v232 = "";
		v35 = "";
		for v30 = 1, v26_1, 1 do
			v23 = v35;
			v36 = "*";
			v19 = v35  .. "*";
			v35 = v19;
		end;
		v22 = v2;
		v154 = v26_1;
		v232 = v35;
		v2[v26_1] = v35;
	end;
	v122 = "";
	v153 = "prometheus";
	for v36_1 = 1, 10, 1 do
		v232 = v36_1;
		v19 = v153;
		sub = "sub";
		v23 = v153.sub;
		sub = nil;
		sub = v36_1;
		v36 = v36_1;
		sub2 = v153.sub(v153, v36_1, v36_1);
		v23 = sub2;
		sub2 = nil;
		v36 = 2;
		sub = v36_1 % 2;
		v36 = nil;
		sub2 = 0;
		v36 = sub == 0;
		if v36 then
			v36 = nil;
			v36 = v122;
			sub = string;
			sub2 = "upper";
			v19 = string.upper;
			sub = v23;
			sub2 = string.upper(v23);
			v122 = v122  .. sub2;
		else
			v19 = v122;
			v36 = v23;
			sub2 = v122  .. v23;
			v122 = sub2;
		end;
		sub2 = v36_1 + 1;
		v123 = sub2;
	end;
	v36 = v1(12);
	sub = v1(15);
	v41 = v12(48, 36);
	print(v103("|", "A", v36, sub, v41, v13(6, 8)));
	v41 = "B " .. table.concat(v104, ",");
	print(v41);
	print("C " .. ((v13_1  .. ((" " .. ((v142  .. ((" " .. v8)))))))));
	v22 = v9(0);
	sub2 = v10(5);
	v123 = v10(2);
	v123 = " " .. ((v123  .. ((" " .. v4))));
	sub2 = " " .. ((sub2  .. v123));
	v22 = "D " .. ((v22  .. sub2));
	print(v22);
	print("E", v14(4, -2, 9, 7));
	print_1 = "F " .. table.concat(v2, "/");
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
	return;
end;
main();