local v69, v82, v75, v6, v78, v77, v68, v76, v73, v67, v74, v63, v72, v71, v46, v70, v4, v79, v5, v2, v3, v1, v7, v36, v8, v62, v64, v65, v66
v2 = function(v9) local v11, v10
v10 = 2
v11 = v9<v10
if v11 then
	return v9
else
	return v1(v9-1)+v1(v9-2)
end end
v1 = v2
v3 = function(v16, v17) local v19, v18
while v17~=0 do
	v18 = v17
	v19 = v16%v17
	v17 = v19
	v19 = v18
	v16 = v19
end
return v16 end
v2 = v3
v3 = function(v20, v21) return (v20*v21)/v2(v20, v21) end
v4 = 0
v5 = function(...) local v26, v32, v27, v30
v27 = true
for v28, v29 in ipairs({...}) do
	if v27 then
		v30 = v29
		v32 = v29
		v26 = v30
		v30 = false
		v27 = v30
	else
		v30 = v29<v26
		if v30 then
			v26 = v29
		end
		v30 = v29>v32
		if v30 then
			v32 = v29
		end
	end
end
return v26, v32 end
v6 = function(v37) local v38, v39
v38 = 0
v39 = function(v40) v38 = v38+v40
v4 = v4+1
return v37..(":"..v38) end
return v39 end
v46 = v6("alpha")
v36 = v6("beta")
v7 = function(v47) local v48, v51, v53, v54, v49, v52
for v51 = 2, #v47 do
	v52 = v47[v51]
	v48 = 1
	v49 = v51-v48
	while (v49>=1) and v47[v49]>v52 do
		v54 = 1
		v53 = v49+v54
		v48 = v47
		v54 = v47[v49]
		v48[v53] = v54
		v53 = 1
		v48 = v49-v53
		v49 = v48
	end
	v54 = 1
	v48 = v47
	v53 = v49+v54
	v54 = v52
	v48[v53] = v54
end
return v47 end
v8 = function(v58, ...) local v59
v59 = {...}
return table.concat(v59, v58) end
v62 = {}
for v64 = 1, 10 do
	v65 = 37
	v66 = v62
	v68 = v64*v65
	v65 = 41
	v69 = v68%v65
	v70 = 7
	v68 = v1
	v71 = v64%v70
	v65 = v68(v71)
	v72 = v69+v65
	v66[v64] = v72
	v66 = v46(v64)
end
v7(v62)
v63 = 0
v64 = 1
while v64<=#v62 do
	v74 = v62[v64]
	v75 = v74*v64
	v73 = v63+v75
	v63 = v73
	v75 = 900
	v73 = v63>v75
	if v73 then
		break
	else
		v75 = 1
		v73 = v64+v75
		v64 = v73
	end
end
v73 = 0
repeat
	v74 = 7
	v75 = v73+v74
	v73 = v75
	v74 = 30
until v73>=v74
v75 = {}
for v66 = 1, 4 do
	v68 = ""
	for v71 = 1, v66 do
		v76 = "*"
		v77 = v68..v76
		v68 = v77
	end
	v70 = v68
	v75[v66] = v70
end
v66 = ""
v74 = "prometheus"
for v72 = 1, #"prometheus" do
	v71 = "sub"
	v71 = v74[v71]
	v71 = v71(v74, v72, v72)
	v78 = 2
	v79 = v72%v78
	v78 = 0
	v70 = v79==v78
	if v70 then
		v77 = "string"
		v78 = string
		v77 = "upper"
		v79 = v78[v77]
		v78 = v79(v71)
		v70 = v66..v78
		v66 = v70
	else
		v70 = v66..v71
		v66 = v70
	end
end
v68 = "|"
v65 = "A"
v70 = v1(12)
v79 = v1(15)
v78 = v2(48, 36)
v76 = 8
v77 = 6
v71 = {v3(v77, v76)}
v69 = {v8(v68, v65, v70, v79, v78, v3(v77, v76))}
print(v8(v68, v65, v70, v79, v78, v3(v77, v76)))
print("B "..table.concat(v62, ","))
print("C "..(v63..(" "..(v64..(" "..v73)))))
v71 = v46(0)
v77 = v36(5)
v82 = v36(2)
print("D "..(v71..(" "..(v77..(" "..(v82..(" "..v4)))))))
v79 = 7
v70 = 9
v71 = -2
v65 = 4
v68 = {v5(v65, v71, v70, v79)}
print("E", v5(v65, v71, v70, v79))
print("F "..table.concat(v75, "/"))
v68 = "G "
v69 = v68..v66
print(v69)
v72 = 900
v67 = v63>v72
if v67 then
	print("H branch-high", #v66)
else
	v69 = 10
	v67 = #v62==v69
	if v67 then
		print("H branch-mid")
	else
		print("H branch-low")
	end
end
