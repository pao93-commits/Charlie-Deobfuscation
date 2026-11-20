local function main(...)
	local v1, v2, v3, v4, v5, v6, v14, v8, v9, v10, v11, v12, v13;
	v1 = nil;
	v2 = v1;
	v1 = function(a1)
			local pc, v4, v3, v1, v5, v6;
			pc = 1;
			while pc do
				if pc == 1 then
					v3 = 2;
					v1 = a1 < v3;
					if v1 then
						pc = 5;
					else
						pc = 10;
					end;
				elseif pc == 5 then
					v1 = nil;
					v1 = a1;
					return v1;
				elseif pc == 8 then
					pc = 10;
				elseif pc == 10 then
					v1 = v2;
					v4 = a1;
					v3 = 1;
					v5 = v4 - v3;
					v4 = v1(v5);
					v1 = v2;
					v3 = 2;
					v6 = a1 - v3;
					v5 = v1(v6);
					v1 = v4 + v5;
					return v1;
				elseif pc == 26 then
					return;
				end;
			end;
		end;
	v2 = v1;
	v1 = nil;
	v3 = "hunter2_mobile_infantry";
	v1 = {};
	v4 = v1;
	v1 = nil;
	for v7 = 1, 5, 1 do
		v8 = v7;
		v9 = v4;
		v10 = v8;
		v11 = v2;
		v12 = v8;
		v13 = v11(v12);
		v11 = 10;
		v12 = v13 * v11;
		v13 = 42;
		v11 = v12 + v13;
		v9[v10] = v11;
	end;
	v6 = print;
	v1 = v3;
	v10 = v4;
	v14 = 1;
	v9 = v10[v14];
	v10 = v4;
	v14 = 5;
	v11 = v10[v14];
	v10 = v2;
	v14 = 10;
	v6("hello", v1, v9, v11, v10(v14));
	v6 = v4;
	v10 = 5;
	v12 = v6[v10];
	v6 = 100;
	v10 = v12 > v6;
	if v10 then
		v10 = nil;
		v10 = print;
		v12 = "big number";
		v6 = v3;
		v11 = #v6;
		v10(v12, v11);
	else
		v10 = print;
		v11 = "small";
		v10(v11);
	end;
	return;
end;
main();