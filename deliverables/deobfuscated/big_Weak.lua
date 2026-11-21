local v33, v1, v13, v3, v5_1, v7_1, v32, v12, v16, v9, v11, v31, v19, v15, v10, v30, v14, v23, v2, v4, v6, v22, v26, v18, v8_1, v21, v29, v25, v20, v34, v27, v28, v24, v17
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
v3 = function(v4, v2)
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
v3 = nil
v4 = 0
v3 = function(v2, v3)
		v1 = v2 * v3
		v4 = v2_1
		v5 = v4(v2, v3)
		v6 = v1 / v5
		v6 = nil
		return v6
	end
v5_1 = function()
		v1 = nil
		v2 = true
		for v3, v4 in "ipairs", { v3(v4) }, { v3(v4) } do
			if v2 then
				v5_1 = v4
				v6 = v4
				v7_1 = v6
				v1 = v5_1
				v5_1 = nil
				v5_1 = false
				v2 = v5_1
			else
				v5_1 = v4 < v1
				if v5_1 then
					v5_1 = v4
					v1 = v5_1
				end
				v5_1 = v4 > v7_1
				if v5_1 then
					v5_1 = v4
					v7_1 = v5_1
				end
			end
		end
		return v1
	end
v4 = nil
v6 = "alpha"
v4 = function(v3)
		v1 = 0
		v1 = nil
		v1 = function(v3_1)
				v1 = v2
				v2_1 = v1 + v3_1
				v1 = nil
				v2_1 = nil
				v4 = 1
				v1 = v7
				v2_1 = v1 + v4
				v4 = nil
				v1 = nil
				v2_1 = nil
				v1 = v3
				v5 = ":"
				v6 = v2
				v4 = v5  .. v6
				v2_1 = v1  .. v4
				v2_1 = nil
				return v2_1
			end
		v1 = nil
		return v1
	end
v8_1 = v4(v6)
v6 = nil
v9 = "beta"
v6 = v4(v9)
v9 = nil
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
			v5 = v4
			v8_1 = v6 + v7_1
			v7_1 = nil
			v7_1 = v3
			v5[v8_1] = v7_1
		end
		return v4
	end
v10 = function(v4, ...)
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
v11 = {}
v12 = nil
v12 = nil
v12 = nil
v12 = nil
for v13_1 = 1, 10 do
	v14 = v13
	v15 = v13 * v16
	v16 = nil
	v16 = 41
	v17 = v15 % v16
	v16 = nil
	v15 = nil
	v18 = 7
	v15 = v1
	v19 = v13 % v18
	v16 = v15(v19)
	v20 = v17 + v16
	v21[v14] = v20
	v21 = v8_1(v13)
end
v22 = nil
v24 = nil
v12 = nil
v12 = v9(v11)
v12 = nil
v12 = 0
v13 = 1
while v22 do
	v23 = v11[v13]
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
for v21_1 = 1, 4 do
	v16 = 1
	v19 = v16
	v16 = nil
	v16 = v21
	v18 = 1
	v25 = v18
	v18 = nil
	v19 = tonumber(v19) or error("\'for\' initial value must be a number")
	v18 = 0
	v16 = tonumber(v16) or error("\'for\' limit must be a number")
	v25 = tonumber(v25) or error("\'for\' step must be a number")
	v26 = v18 > v25
	v18 = nil
	v18 = v19 - v25
	v19 = nil
	while v19 do
		v28 = "*"
		v19 = v18
		v27 = v15  .. v28
		v15 = v27
	end
	v16 = nil
	v18 = nil
	v16 = v24
	v19 = v21
	v18 = v15
	v16[v19] = v18
end
v14 = nil
v17 = nil
v20 = nil
v21 = ""
v23 = "prometheus"
v14 = nil
v14 = nil
v14 = nil
v14 = nil
for v20_1 = 1, #"prometheus" do
	v19 = v23[v19]
	v19 = v19(v23, v20, v20)
	v26 = 2
	v25 = v20 % v26
	v26 = nil
	v26 = 0
	v18 = v25 == v26
	if v18 then
		v27 = "string"
		v26 = string
		v27 = nil
		v27 = "upper"
		v25 = v26[v27]
		v26 = nil
		v26 = v25(v19)
		v18 = v21  .. v26
		v21 = v18
	else
		v18 = v21  .. v19
		v21 = v18
	end
end
v17 = nil
v16 = nil
v15 = nil
v20 = "print"
v14 = print
v20 = nil
v19 = v1
v15 = "|"
v16 = "A"
v25 = 12
v18 = v19(v25)
v19 = nil
v25 = nil
v26 = 15
v19 = v1
v25 = v19(v26)
v19 = nil
v26 = nil
v19 = v2
v28 = 36
v27 = 48
v26 = v19(v27, v28)
v19 = nil
v27 = nil
v28 = nil
v28 = 8
v27 = 6
v19 = { v3(v27, v28) }
v27 = nil
v28 = nil
v17 = { v10(v15, v16, v18, v25, v26, v19) }
v15 = nil
v16 = nil
v18 = nil
v25 = nil
v26 = nil
v19 = nil
v20 = v14(v17)
v20 = nil
v17 = nil
v20 = "print"
v14 = print
v20 = nil
v15 = "B "
v18 = "table"
v19 = table
v18 = nil
v18 = "concat"
v16 = v19[v18]
v19 = nil
v18 = nil
v18 = ","
v19 = v16(v11, v18)
v16 = nil
v18 = nil
v17 = v15  .. v19
v19 = nil
v15 = nil
v20 = v14(v17)
v20 = nil
v17 = nil
v20 = "print"
v14 = print
v20 = nil
v27 = " "
v26 = v27  .. v22
v18 = " "
v15 = "C "
v27 = nil
v25 = v13  .. v26
v26 = nil
v19 = v18  .. v25
v25 = nil
v18 = nil
v16 = v12  .. v19
v19 = nil
v17 = v15  .. v16
v16 = nil
v15 = nil
v20 = v14(v17)
v20 = nil
v17 = nil
v20 = "print"
v14 = print
v20 = nil
v18 = 0
v19 = v8_1(v18)
v15 = "D "
v18 = nil
v25 = " "
v28 = 5
v27 = v6(v28)
v28 = nil
v29 = 2
v30 = " "
v31 = v6(v29)
v29 = nil
v32 = v7_1
v33 = " "
v29 = v33  .. v32
v34 = v31  .. v29
v28 = v30  .. v34
v26 = v27  .. v28
v18 = v25  .. v26
v25 = nil
v16 = v19  .. v18
v18 = nil
v19 = nil
v17 = v15  .. v16
v16 = nil
v15 = nil
v20 = v14(v17)
v20 = nil
v17 = nil
v20 = "print"
v14 = print
v20 = nil
v25 = 7
v18 = 9
v19 = -2
v16 = 4
v17 = "E"
v15 = { v5_1(v16, v19, v18, v25) }
v16 = nil
v19 = nil
v18 = nil
v20 = v14(v17, v15)
v20 = nil
v17 = nil
v15 = nil
v20 = "print"
v14 = print
v20 = nil
v18 = "table"
v15 = "F "
v19 = table
v18 = nil
v18 = "concat"
v16 = v19[v18]
v19 = nil
v18 = nil
v18 = "/"
v19 = v16(v24, v18)
v17 = v15  .. v19
v15 = nil
v20 = v14(v17)
v20 = nil
v17 = nil
v20 = "print"
v14 = print
v20 = nil
v15 = "G "
v17 = v15  .. v21
v20 = v14(v17)
v20 = nil
v20 = 900
v14 = v12 > v20
if v14 then
	v20 = "print"
	v14 = print
	v17 = "H branch-high"
	v15 = #v21
	v20 = v14(v17, v15)
else
	v17 = 10
	v20 = #v11
	v14 = v20 == v17
	if v14 then
		v20 = "print"
		v14 = print
		v17 = "H branch-mid"
		v20 = v14(v17)
	else
		v20 = "print"
		v14 = print
		v17 = "H branch-low"
		v20 = v14(v17)
	end
end;