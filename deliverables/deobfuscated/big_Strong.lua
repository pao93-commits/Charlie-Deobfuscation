local function main(...)
	local v9, v1, v12, v13, v14, v4, v17, v102, v10, v142, v103, v104, v13_1, v8, v123, v152, v122, v153, v154, v21, v2, v35, v232, v26, v22, sub, v32, v23, v36, v19, sub2, v40, v41, print_1
	v9 = nil
	v1 = nil
	v9 = function(a1)
			local v5, v3, a1_1, v6, v7
			local v4 = 2
			if a1 < v4 then
				a1_1 = nil
				a1_1 = a1
				return a1
			end
			v6 = a1 - 1
			v5 = v1(v6)
			v6 = v1(a1 - 2)
			a1_1 = v5 + v6
			return a1_1
		end
	v1 = v9
	v9 = nil
	v9 = nil
	v12 = nil
	v9 = function(a1, a2)
			local a2_1, a22, v1, a23, v3
			while a2 ~= 0 do
				a2_1 = a2
				a22 = a2
				a2_1 = nil
				a2_1 = a1
				a23 = a2
				v3 = a1 % a2
				a2 = v3
				v3 = nil
				v3 = a22
				a1 = a22
			end
			return a1
		end
	v12 = v9
	v9 = nil
	v13 = nil
	v9 = function(a1, a2)
			local v1, v4, v2, v5, v6
			v2 = a1 * a2
			v6 = v12(a1, a2)
			v1 = v2 / v6
			return v1
		end
	v13 = v9
	v9 = nil
	v14 = nil
	v9 = function(...)
			local v3, v4, v163, v162, v2, v10, v1, v16, v6, v164
			v163 = nil
			v162 = nil
			v3 = true
			v2 = { ... }
			local v11, v12, v13 = ipairs(v2)
			for v14, v16_1 in v11, v12, v13 do
				v6 = v162
				if v3 then
					v16 = nil
					v16 = v16_1
					v6 = v16_1
					v162 = v16_1
					v163 = v16_1
					v3 = false
				else
					if v16_1 < v163 then
						v164 = nil
						v164 = v16_1
						v163 = v16_1
					end
					if v16_1 > v162 then
						v16 = nil
						v16 = v16_1
						v162 = v16_1
					end
				end
			end
			return v163, v162
		end
	v14 = v9
	v9 = nil
	v9 = 0
	v4 = 0
	v9 = nil
	v17 = nil
	v9 = function(a1)
			local v1, v15
			v15 = 0
			v1 = function(a1_1)
					local v3, v4_1, v1, v5
					v1 = v15 + a1_1
					v15 = v1
					v4_1 = v4 + 1
					v4 = v4_1
					v1 = a1  .. (":" .. v1)
					return v1
				end
			return v1
		end
	v17 = v9
	v9 = nil
	v9 = v17
	v102 = "alpha"
	v10 = v9("alpha")
	v9 = v10
	v10 = nil
	v10 = v17
	v102 = "beta"
	v142 = v17("beta")
	v10 = v142
	v142 = nil
	v102 = nil
	v142 = function(a1)
			local v2, v1, v3, v42, a12, v43, a13, v92, a14, a15, v13, a16
			for v4 = 2, #a1, 1 do
				v42 = v4
				a12 = a1
				v43 = v4
				a13 = a1[v4]
				a12 = a1[v4]
				a13 = nil
				v43 = 1
				v92 = v4 - 1
				v43 = nil
				a13 = v92
				v92 = nil
				v92 = a13
				v43 = 1
				a14 = a13 >= 1
				v92 = a14
				if a14 then
					a14 = nil
					a14 = a1
					v43 = a13
					a15 = a1[a13]
					v43 = a1[a13] > a12
					v92 = v43
				end
				while a13 >= 1 and a1[a13] > a12 do
					v43 = a1
					a15 = a13
					a14 = 1
					v13 = a13 + 1
					a15 = a1
					a14 = a13
					a16 = a1[a13]
					a1[v13] = a1[a13]
					v43 = 1
					a16 = a13 - 1
					a13 = a16
				end
				v92 = nil
				v92 = a1
				a16 = a13
				v13 = 1
				v43 = a13 + 1
				a16 = a12
				a1[v43] = a12
			end
			return a1
		end
	v102 = v142
	v142 = nil
	v103 = nil
	v142 = function(a1, ...)
			local v2, v3, v1
			v2 = { ... }
			return table.concat(v2, a1)
		end
	v103 = v142
	v142 = nil
	v142 = {}
	v104 = v142
	v142 = nil
	for v15 = 1, 10, 1 do
		v152 = v15
		v122 = v104
		v153 = v15
		v154 = v15
		v21 = 37
		v2 = v15 * 37
		v154 = 41
		v21 = v2 % 41
		v2 = v1
		v35 = 7
		v232 = v15 % 7
		v154 = v1(v232)
		v2 = v21 + v154
		v104[v15] = v2
		v153 = v9
		v122 = v15
		v9(v15)
	end
	v8 = v102
	v13_1 = v104
	v102(v104)
	v13_1 = 0
	v142 = 1
	while v142 <= #v104 do
		v8 = v13_1
		v123 = v104
		v122 = v142
		v2 = v104[v142]
		v122 = v104[v142] * v142
		v2 = nil
		v13_1 = v13_1 + v122
		v8 = 900
		v122 = v13_1 > 900
		v8 = nil
		if v122 then
			break
		end
		v122 = v142
		v2 = 1
		v8 = v142 + 1
		v142 = v8
	end
	v153 = nil
	v8 = 0
	repeat
		v153 = v8
		v122 = 7
		v2 = v8 + 7
		v8 = v2
		v153 = 30
		v122 = v2 >= 30
	until v122
	v122 = nil
	v122 = {}
	v2 = v122
	v122 = nil
	for v26_1 = 1, 4, 1 do
		v232 = ""
		v35 = ""
		for v30 = 1, v26_1, 1 do
			v23 = v35
			v36 = "*"
			v19 = v35  .. "*"
			v35 = v19
		end
		v22 = v2
		v154 = v26_1
		v26 = v26_1
		v232 = v35
		v2[v26_1] = v35
	end
	v122 = ""
	v26 = 1
	v153 = "prometheus"
	v123 = 1
	for v36_1 = 1, #"prometheus", 1 do
		v232 = v36_1
		v19 = v153
		sub = "sub"
		v23 = v153.sub
		sub = nil
		sub = v36_1
		v36 = v36_1
		sub2 = v153.sub(v153, v36_1, v36_1)
		v23 = sub2
		sub2 = nil
		v36 = 2
		sub = v36_1 % 2
		v36 = nil
		sub2 = 0
		v36 = sub == 0
		if v36 then
			v36 = nil
			v36 = v122
			sub = string
			sub2 = "upper"
			v19 = string.upper
			sub = v23
			sub2 = string.upper(v23)
			v122 = v122  .. sub2
		else
			v19 = v122
			v36 = v23
			sub2 = v122  .. v23
			v122 = sub2
		end
		sub2 = v36_1 + v26
		v123 = sub2
	end
	v26 = print
	v21 = v103
	v123 = "|"
	sub2 = "A"
	v22 = v1
	v19 = 12
	v36 = v1(12)
	v22 = v1
	v19 = 15
	sub = v1(15)
	v22 = v12
	v19 = 48
	v40 = 36
	v41 = v12(48, 36)
	v22 = v13
	v40 = 6
	v19 = 8
	print_1 = nil
	print(v103("|", "A", v36, sub, v41, v13(6, 8)))
	v26 = print
	v21 = "B "
	print_1 = table
	v22 = "concat"
	v41 = table.concat
	print_1 = v104
	v22 = ","
	sub = table.concat(v104, ",")
	v41 = "B " .. sub
	print(v41)
	v26 = print
	v41 = "C "
	v21 = v13_1
	sub = " "
	v22 = v142
	print_1 = " "
	sub2 = " " .. v8
	print_1 = nil
	print_1 = v142  .. sub2
	v22 = " " .. print_1
	sub = v13_1  .. v22
	v21 = "C " .. sub
	print(v21)
	v26 = print
	v21 = "D "
	v41 = v9
	sub = 0
	v22 = v9(0)
	v41 = " "
	sub = v10
	print_1 = 5
	sub2 = v10(5)
	sub = " "
	print_1 = v10
	v36 = 2
	v123 = v10(2)
	print_1 = " "
	v36 = v4
	v19 = " " .. v4
	print_1 = v123  .. v19
	v123 = " " .. print_1
	sub = sub2  .. v123
	sub2 = " " .. sub
	v41 = v22  .. sub2
	v22 = "D " .. v41
	print(v22)
	v26 = print
	v22 = "E"
	v21 = v14
	v41 = 4
	sub2 = -2
	sub = 9
	v123 = 7
	print("E", v14(4, -2, 9, 7))
	v26 = print
	v21 = "F "
	v123 = table
	v22 = "concat"
	print_1 = table.concat
	v123 = v2
	v22 = "/"
	sub = table.concat(v2, "/")
	print_1 = "F " .. sub
	print(print_1)
	v26 = print
	print_1 = "G "
	sub = "G " .. v122
	print_1 = nil
	print(sub)
	sub = 900
	print_1 = v13_1 > 900
	sub = nil
	if print_1 then
		print_1 = nil
		print_1 = print
		v26 = "H branch-high"
		sub = v122
		v21 = #v122
		print("H branch-high", v21)
	else
		print_1 = v104
		print_1 = 10
		local v43 = 10
		if #v43 == print_1 then
			v26 = nil
			v26 = print
			v21 = "H branch-mid"
			print("H branch-mid")
		else
			v26 = print
			v21 = "H branch-low"
			print("H branch-low")
		end
	end
	return
end
main();