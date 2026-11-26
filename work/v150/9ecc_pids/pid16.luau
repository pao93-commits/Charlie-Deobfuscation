local r2 = 7
local r5 = nil
local r6 = nil
while true do
	if not (r2 <= 15) then
		if r2 <= 23 then
			if r2 <= 19 then
				if r2 <= 17 then
					if r2 <= 16 then
						local r22_2 = getmetatable(r18)
						r2 = not upv4("The metatable is locked", r22_2) and 15 or 6
					else
						r2 = not upv4(#r5, #r6) and 18 or 27
					end
				elseif r2 <= 18 then
					upv3()
					r2 = 27
				else
					local r7 = false
					r19 = r18.DescendantAdded:Connect(function()
						local s2 = 1
						while not (s2 <= 0) do
							r7 = true
							s2 = 0
						end
					end)
					r2 = upv5[not r7] and 20 or 11
				end
			elseif r2 <= 21 then
				if r2 <= 20 then
					upv3()
					r2 = 11
				else
					upv3()
					r2 = 10
				end
			elseif r2 <= 22 then
				r19 = r18.Changed
				r5 = r18.Changed
				r2 = upv4(r19, r5) and 23 or 25
			else
				upv3()
				r2 = 25
			end
		elseif r2 <= 27 then
			if r2 <= 25 then
				if r2 <= 24 then
					upv3()
					r2 = 30
				else
					r2 = not upv5[not (r19 == r5)] and 21 or 10
				end
			elseif r2 <= 26 then
				upv3()
				r2 = 22
			else
				r2 = not upv4(tostring(r18), r5) and 0 or 4
			end
		elseif r2 <= 29 then
			if r2 <= 28 then
				upv3()
				r2 = 2
			else
				r2 = not upv4(r5, r6) and 24 or 30
			end
		elseif r2 <= 30 then
			r5 = r18.Name
			r6 = r18.Name
			local r22_3 = type(r5)
			r2 = not upv4("string", r22_3) and 13 or 31
		else
			r2 = not upv4(r5, r6) and 3 or 17
		end
		continue
	end
	if not (r2 <= 7) then
		if r2 <= 11 then
			if r2 <= 9 then
				if r2 <= 8 then
					upv3()
					r2 = 19
				else
					upv3()
					r2 = 1
				end
			elseif r2 <= 10 then
				local r21 = r19.Connect
				local r22_1 = r19.Connect
				upv1(r21, "Connect")
				upv1(r22_1, "Connect")
				r2 = upv4(r21, r22_1) and 8 or 19
			else
				r2 = not upv5[not r19.Connected] and 14 or 12
			end
		elseif r2 <= 13 then
			if r2 <= 12 then
				local r9_1 = r19.Disconnect
				upv1(r9_1, "Disconnect")
				upv2(r9_1, nil)
				r9_1(r19)
				r2 = upv5[not r19.Connected] and 5 or 16
			else
				upv3()
				r2 = 31
			end
		elseif r2 <= 14 then
			upv3()
			r2 = 12
		else
			upv3()
			r2 = 6
		end
		continue
	end
	if r2 <= 3 then
		if r2 <= 1 then
			if r2 <= 0 then
				upv3()
				r2 = 4
			else
				local r22 = typeof(r18)
				r2 = not upv4("Instance", r22) and 28 or 2
			end
		elseif r2 <= 2 then
			local r8 = r18.Parent
			local r9 = r18.Parent
			if upv5[not r8] then
				r2 = 29
				r5 = r8
				r6 = r9
			else
				r2 = 30
			end
		else
			upv3()
			r2 = 17
		end
		continue
	end
	if r2 <= 5 then
		if r2 <= 4 then
			r2 = not upv4(r19, r18.ClassName) and 26 or 22
		else
			upv3()
			r2 = 16
		end
		continue
	end
	if not (r2 <= 6) then
		local r22_4 = type(r18)
		r2 = not upv4("userdata", r22_4) and 9 or 1
		continue
	end
	break
end
-- stats {'functions': 2, 'errors': 0, 'fallbacks': 0}, 0 constant requests
