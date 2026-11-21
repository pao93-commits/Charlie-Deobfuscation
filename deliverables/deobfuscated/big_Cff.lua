local v68, v67, v81, v79, v78, v77, v76, v73, v8, v75, v74, v63, v72, v71, v70, v46, v69, v6, v5, v1, v4, v7, v3, v47, v2, v64, v65, v45, v66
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
v4 = function(...) local v33, v31, v28, v27
v27 = true
for v29, v30 in ipairs({...}) do
	if v27 then
		v31 = v30
		v28 = v30
		v33 = v31
		v31 = false
		v27 = v31
	else
		v31 = v30<v33
		if v31 then
			v33 = v30
		end
		v31 = v30>v28
		if v31 then
			v28 = v30
		end
	end
end
return v33, v28 end
v5 = 0
v6 = function(v36) local v38, v37
v37 = 0
v38 = function(v39) v37 = v37+v39
v5 = v5+1
return v36..(":"..v37) end
return v38 end
v46 = v6("alpha")
v45 = v6("beta")
v47 = {}
v7 = function(v48, ...) local v49
v49 = {...}
return table.concat(v49, v48) end
v8 = function(v52) local v58, v59, v54, v56, v57, v53
for v56 = 2, #v52 do
	v57 = v52[v56]
	v53 = 1
	v54 = v56-v53
	while (v54>=1) and v52[v54]>v57 do
		v59 = 1
		v58 = v54+v59
		v53 = v52
		v59 = v52[v54]
		v53[v58] = v59
		v58 = 1
		v53 = v54-v58
		v54 = v53
	end
	v59 = 1
	v58 = v54+v59
	v53 = v52
	v59 = v57
	v53[v58] = v59
end
return v52 end
for v64 = 1, 10 do
	v65 = 37
	v66 = v64*v65
	v68 = v47
	v65 = 41
	v69 = v66%v65
	v70 = 7
	v66 = v1
	v71 = v64%v70
	v65 = v66(v71)
	v72 = v69+v65
	v68[v64] = v72
	v68 = v46(v64)
end
v8(v47)
v63 = 0
v64 = 1
while v64<=#v47 do
	v74 = v47[v64]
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
for v68 = 1, 4 do
	v66 = ""
	for v71 = 1, v68 do
		v76 = "*"
		v77 = v66..v76
		v66 = v77
	end
	v70 = v66
	v75[v68] = v70
end
v74 = "prometheus"
v68 = ""
for v72 = 1, #"prometheus" do
	v71 = "sub"
	v78 = 2
	v71 = v74[v71]
	v71 = v71(v74, v72, v72)
	v79 = v72%v78
	v78 = 0
	v70 = v79==v78
	if v70 then
		v77 = "string"
		v78 = string
		v77 = "upper"
		v79 = v78[v77]
		v78 = v79(v71)
		v70 = v68..v78
		v68 = v70
	else
		v70 = v68..v71
		v68 = v70
	end
end
v66 = "|"
v70 = v1(12)
v65 = "A"
v79 = v1(15)
v78 = v2(48, 36)
v76 = 8
v77 = 6
v71 = {v3(v77, v76)}
v69 = {v7(v66, v65, v70, v79, v78, v3(v77, v76))}
print(v7(v66, v65, v70, v79, v78, v3(v77, v76)))
print("B "..table.concat(v47, ","))
print("C "..(v63..(" "..(v64..(" "..v73)))))
v71 = v46(0)
v77 = v45(5)
v81 = v45(2)
print("D "..(v71..(" "..(v77..(" "..(v81..(" "..v5)))))))
v79 = 7
v65 = 4
v71 = -2
v70 = 9
v66 = {v4(v65, v71, v70, v79)}
print("E", v4(v65, v71, v70, v79))
print("F "..table.concat(v75, "/"))
v66 = "G "
v69 = v66..v68
print(v69)
v72 = 900
v67 = v63>v72
if v67 then
	print("H branch-high", #v68)
else
	v69 = 10
	v67 = #v47==v69
	if v67 then
		print("H branch-mid")
	else
		print("H branch-low")
	end
end
