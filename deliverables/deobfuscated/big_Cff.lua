local v33, v1, v13, v3_1, v5, v7_1, v32, v12, v16, v9, v11, v31, v19, v15, v10, v30, v14, v23, v2, v4, v6_1, v22, v26, v18, v8_1, v21, v29, v25, v20, v34, v27, v28, v24, v17
v2 = function(v3)
		v1 = 2
		v2 = v3 < v1
		if v2 then
			return v3
		else
			v1 = v1_1
			v4 = 1
			v5 = v3 - v4
			v4 = nil
			v6 = v1(v5)
			v1 = nil
			v5 = nil
			v1 = v1_1
			v7 = 2
			v4 = v3 - v7
			v5 = v1(v4)
			v2 = v6 + v5
			v2 = nil
			return v2
		end
	end
v2 = nil
v3_1 = function(v4, v2)
		while v1 do
			v1 = v2
			v3 = v4 % v2
			v2 = v3
			v3 = nil
			v3 = v1
			v4 = v3
		end
		return v4
	end
v3_1 = nil
v3_1 = function(v2, v3)
		v1 = v2 * v3
		v4 = v2_1
		v5 = v4(v2, v3)
		v6 = v1 / v5
		v6 = nil
		return v6
	end
v4 = function(...)
		v1 = "ipairs"
		v2 = true
		for v4, v5 in nil, { v4(v5) }, { v4(v5) } do
			if v2 then
				v6_1 = v5
				v7 = v5
				v3_1 = v7
				v8_1_1 = v6_1
				v6_1 = nil
				v6_1 = false
				v2 = v6_1
			else
				v6_1 = v5 < v8_1_1
				if v6_1 then
					v6_1 = v5
					v8_1_1 = v6_1
				end
				v6_1 = v5 > v3_1
				if v6_1 then
					v6_1 = v5
					v3_1 = v6_1
				end
			end
		end
		return v8_1_1
	end
v5 = 0
v5 = nil
v5 = function(v3)
		v1 = 0
		v1 = nil
		v1 = function(v3_1)
				v1 = v2
				v2_1 = v1 + v3_1
				v1 = nil
				v2_1 = nil
				v4 = 1
				v1 = v6
				v2_1 = v1 + v4
				v4 = nil
				v1 = nil
				v2_1 = nil
				v1 = v3
				v5 = v2
				v6_1 = ":"
				v4 = v6_1  .. v5
				v2_1 = v1  .. v4
				v2_1 = nil
				return v2_1
			end
		v1 = nil
		return v1
	end
v7_1 = "alpha"
v8_1 = v5(v7_1)
v7_1 = nil
v9 = "beta"
v7_1 = v5(v9)
v9 = nil
v10 = {}
v11 = function(v4, ...)
		v1 = "table"
		v2 = table
		v1 = nil
		v1 = "concat"
		v3 = v2[v1]
		v2 = nil
		v1 = nil
		v1 = { ... }
		v2 = { v3(v1, v4) }
		v2 = nil
		return v2
	end
v9 = function(v4)
		for v2 = 2, #v4 do
			v3 = v4[v2]
			v5 = 1
			v6 = v2 - v5
			v5 = nil
			while v5 do
				v7_1 = 1
				v8_1 = v6 + v7_1
				v5 = v4
				v7_1 = nil
				v7_1 = v4[v6]
				v5[v8_1] = v7_1
				v5 = nil
				v8_1 = nil
				v8_1 = 1
				v5 = v6 - v8_1
				v6 = v5
			end
			v7_1 = 1
			v8_1 = v6 + v7_1
			v5 = v4
			v7_1 = nil
			v7_1 = v3
			v5[v8_1] = v7_1
		end
		return v4
	end
v12 = nil
v12 = nil
v12 = nil
v12 = nil
for v13_1 = 1, 10 do
	v14 = v13 * v15
	v16 = v13
	v17 = v10
	v15 = nil
	v15 = 41
	v18 = v14 % v15
	v15 = nil
	v14 = nil
	v19 = 7
	v14 = v1
	v20 = v13 % v19
	v15 = v14(v20)
	v21 = v18 + v15
	v17[v16] = v21
	v17 = v8_1(v13)
end
v22 = nil
v24 = nil
v12 = nil
v12 = v9(v10)
v12 = nil
v12 = 0
v13 = 1
while v22 do
	v23 = v10[v13]
	v24 = v23 * v13
	v22 = v12 + v24
	v24 = nil
	v12 = v22
	v24 = 900
	v22 = v12 > v24
	if v22 then
		break
	else
		v24 = 1
		v22 = v13 + v24
		v13 = v22
	end
end
v22 = 0
repeat
 
until v24
for v17_1 = 1, 4 do
	v14 = ""
	v20 = v15
	v15 = nil
	v15 = v17
	v19 = 1
	v25 = v19
	v19 = nil
	v20 = tonumber(v20) or error("\'for\' initial value must be a number")
	v15 = tonumber(v15) or error("\'for\' limit must be a number")
	v25 = tonumber(v25) or error("\'for\' step must be a number")
	v19 = 0
	v26 = v19 > v25
	v19 = nil
	v19 = v20 - v25
	v20 = nil
	while v20 do
		v20 = v19
		v28 = "*"
		v27 = v14  .. v28
		v14 = v27
	end
	v15 = nil
	v19 = nil
	v15 = v24
	v19 = v14
	v20 = v17
	v15[v20] = v19
end
v16 = nil
v18 = nil
v21 = nil
v16 = nil
v16 = nil
v16 = nil
v16 = nil
for v21_1 = 1, #"prometheus" do
	v20 = "sub"
	v26 = 2
	v20 = v23[v20]
	v20 = v20(v23, v21, v21)
	v25 = v21 % v26
	v26 = nil
	v26 = 0
	v19 = v25 == v26
	if v19 then
		v27 = "string"
		v26 = string
		v27 = nil
		v27 = "upper"
		v25 = v26[v27]
		v26 = nil
		v26 = v25(v20)
		v19 = v17  .. v26
		v17 = v19
	else
		v19 = v17  .. v20
		v17 = v19
	end
end
v18 = nil
v15 = nil
v14 = nil
v21 = "print"
v16 = print
v21 = nil
v14 = "|"
v25 = 12
v20 = v1
v19 = v20(v25)
v15 = "A"
v20 = nil
v25 = nil
v26 = 15
v20 = v1
v25 = v20(v26)
v20 = nil
v26 = nil
v28 = 36
v27 = 48
v20 = v2
v26 = v20(v27, v28)
v20 = nil
v27 = nil
v28 = nil
v28 = 8
v27 = 6
v20 = { v3_1(v27, v28) }
v27 = nil
v28 = nil
v18 = { v11(v14, v15, v19, v25, v26, v20) }
v14 = nil
v15 = nil
v19 = nil
v25 = nil
v26 = nil
v20 = nil
v21 = v16(v18)
v21 = nil
v18 = nil
v21 = "print"
v16 = print
v21 = nil
v14 = "B "
v19 = "table"
v20 = table
v19 = nil
v19 = "concat"
v15 = v20[v19]
v20 = nil
v19 = nil
v19 = ","
v20 = v15(v10, v19)
v15 = nil
v19 = nil
v18 = v14  .. v20
v20 = nil
v14 = nil
v21 = v16(v18)
v21 = nil
v18 = nil
v21 = "print"
v16 = print
v21 = nil
v14 = "C "
v19 = " "
v27 = " "
v26 = v27  .. v22
v27 = nil
v25 = v13  .. v26
v26 = nil
v20 = v19  .. v25
v25 = nil
v19 = nil
v15 = v12  .. v20
v20 = nil
v18 = v14  .. v15
v15 = nil
v14 = nil
v21 = v16(v18)
v21 = nil
v18 = nil
v21 = "print"
v16 = print
v21 = nil
v19 = 0
v14 = "D "
v20 = v8_1(v19)
v19 = nil
v28 = 5
v27 = v7_1(v28)
v25 = " "
v28 = nil
v29 = 2
v30 = v7_1(v29)
v31 = " "
v29 = nil
v32 = " "
v33 = v6_1
v29 = v32  .. v33
v34 = v30  .. v29
v28 = v31  .. v34
v26 = v27  .. v28
v19 = v25  .. v26
v25 = nil
v15 = v20  .. v19
v19 = nil
v20 = nil
v18 = v14  .. v15
v15 = nil
v14 = nil
v21 = v16(v18)
v21 = nil
v18 = nil
v21 = "print"
v16 = print
v21 = nil
v25 = 7
v15 = 4
v20 = -2
v18 = "E"
v19 = 9
v14 = { v4(v15, v20, v19, v25) }
v15 = nil
v20 = nil
v19 = nil
v21 = v16(v18, v14)
v21 = nil
v18 = nil
v14 = nil
v21 = "print"
v16 = print
v21 = nil
v19 = "table"
v14 = "F "
v20 = table
v19 = nil
v19 = "concat"
v15 = v20[v19]
v20 = nil
v19 = nil
v19 = "/"
v20 = v15(v24, v19)
v18 = v14  .. v20
v14 = nil
v21 = v16(v18)
v21 = nil
v18 = nil
v21 = "print"
v16 = print
v21 = nil
v14 = "G "
v18 = v14  .. v17
v21 = v16(v18)
v21 = nil
v21 = 900
v16 = v12 > v21
if v16 then
	v21 = "print"
	v16 = print
	v18 = "H branch-high"
	v14 = #v17
	v21 = v16(v18, v14)
else
	v21 = #v10
	v18 = 10
	v16 = v21 == v18
	if v16 then
		v21 = "print"
		v16 = print
		v18 = "H branch-mid"
		v21 = v16(v18)
	else
		v21 = "print"
		v16 = print
		v18 = "H branch-low"
		v21 = v16(v18)
	end
end;