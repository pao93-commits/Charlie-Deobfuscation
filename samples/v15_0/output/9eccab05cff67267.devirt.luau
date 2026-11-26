-- 9eccab05cff67267 -- inner VM program, lifted per-proto from the nested
-- machine's proto dump (work/v150/9ecc_pids/inner_machine_protos.json).
--
-- The sample is a nested Luraph v15 protection: outer machine -> VM chunk
-- (152,453B, committed as *_chunk_152453_881197099.luau) -> this program.
-- The chunk's closure maker produced 24 protos (21 pids + 3 VM object
-- tables t8/t26/t170, one shared closure maker at chunk offset 0,105347).
--
-- 20 of 21 pids lift cleanly (below, in pid order). The root bootstrap
-- (pid 1, the protection's own VM-init plumbing) is lifted as a BOUNDED
-- PARTIAL: its unrolled init loop carries loop-varying tables, so the SCCP
-- walk never converges (facts do not repeat between iterations); the walk
-- was stopped at 9,000 states and the reachable graph lowered with explicit
-- "devirt: unexplored successor" markers at the boundary (walk budget:
-- DEVIRT_LIFT_LIMIT, devirt.py). Within that bound the lift recovers the
-- bootstrap entry, the register/state initialization and 12 distinct
-- closures the bootstrap creates -- including the precheck closure, whose
-- body matches the independent per-pid lift of pid 16 statement for
-- statement (two recovery paths, same code). The machine-table store site
-- (table 206:34) lies beyond the bound; the full per-instruction evidence
-- stays in work/v150/9ecc_pids/ (pid1_root_instructions.txt,
-- pid1_bounded.luau).
--
-- Dynamic behavior (trace, run 2 of the outer pipeline): folder "384083980"
-- create/WaitForChild/Destroy, ChildRemoved + DescendantAdded handler
-- connect/disconnect pairs on HttpService and RunService, metatable-lock
-- and Changed probes, then print("in precheck ~ 25ms was here").

-- ==================== inner VM proto pid 1 ====================
-- bounded partial lift (walk stopped at 9,000 states; see file header)
do
	local r65 = nil
	local r68 = nil
	local r69 = nil
	local r70 = nil
	local r31 = nil
	local r7 = nil
	local r71 = nil
	local r73 = nil
	local r74 = nil
	local r75 = nil
	local r76 = nil
	local r48 = nil
	local r37 = nil
	local r36 = { n = 0 }
	local r39 = 146
	local r18 = nil
	local r1 = nil
	local r2 = nil
	local r4 = nil
	local r5 = nil
	local r13 = nil
	local r29 = nil
	local r40 = nil
	local r81 = nil
	local r32 = nil
	local r30 = nil
	local r26 = nil
	local r28 = nil
	local r24 = nil
	local r25 = nil
	local r82 = nil
	local r83 = nil
	local r85 = nil
	local r9 = nil
	local r38 = nil
	local r86 = nil
	local r87 = nil
	local r89 = nil
	local r10 = nil
	local r33 = nil
	local r34 = nil
	local r35 = nil
	local r90 = nil
	local r79, r19_1
	while true do
		if r39 <= 83 then
			local r16
			if r39 <= 41 then
				if r39 <= 20 then
					if r39 <= 9 then
						if r39 <= 4 then
							if r39 <= 1 then
								if r39 <= 0 then
									r85(r24(r25, r9(r10, r28.X)), 4)
									r85(string.unpack("<I4", string.pack("<f", r28.Y)), 4)
									r26 = r26:GetTangentOnCurveArcLength(0.57142859697341919)
									r85(string.unpack("<I4", string.pack("<f", r26.X)), 4)
									r28 = string.unpack
									r39 = 118
								else
									do
										local values = table.pack(r28:byte(1, -1))
										table.move(values, 1, values.n, 1, r26)
									end
									r83(r26[50])
									r83(r26[24])
									r83(r29[16])
									r83(r26[11])
									r83(r26[40])
									r83(r26[20])
									r83(r26[45])
									r83(r26[54])
									r83(r29[15])
									r39 = 14
									r28 = 32
								end
							elseif r39 <= 2 then
								r31()
								r39 = 8
							elseif r39 <= 3 then
								r31()
								r39 = 19
							else
								r31()
								r39 = 133
							end
						elseif r39 <= 6 then
							if r39 <= 5 then
								r83(r28)
								local r3 = getmetatable(r26)
								r39 = not r7("The metatable is locked", r3) and 134
								r28 = 178
								r39 = r39 or 44
							else
								r83(r32)
								local r3_1 = getmetatable(r29)
								r39 = not r7("The metatable is locked", r3_1) and 152
								r32 = 47
								r39 = r39 or 15
							end
						elseif r39 <= 7 then
							local r1_1 = r26:GetPositionOnCurve(0.28571429848670959)
							r85(string.unpack(">I4", string.pack(">f", r1_1.X.Scale)), 4)
							r85(string.unpack(">I4", string.pack("<f", r1_1.Y.Scale)), 4)
							r28 = r26:GetPositionOnCurve(0.28571429848670959)
							r39 = 160
						elseif r39 <= 8 then
							r83(r29)
							r29 = r82.new
							r71(r29, "new")
							r79(r29, {})
							r32 = r29(1493524019)
							r39 = not r7(type(r32), "userdata") and 142
							r30 = 42
							r39 = r39 or 57
						else
							r39 = r26 and 151 or 84
						end
					elseif r39 <= 14 then
						if r39 <= 11 then
							if r39 <= 10 then
								r30 = r29:GetService("RunService")
								r32(r30, "RunService")
								r39 = not r7(r29, r30.Parent) and 98
								r26 = 125
								r39 = r39 or 121
							else
								r31()
								r39 = 124
							end
						elseif r39 <= 12 then
							r39 = r32 and 139 or 79
						elseif r39 <= 13 then
							local r1_2 = coroutine.close
							local r2_1 = r28(function()
								local s4 = 0
								while s4 <= 0 do
									coroutine.yield()
									s4 = 1
								end
							end)
							r1_2(r2_1)
							local r1_3 = coroutine.close
							local r19 = r25(650, r31)
							r1_3(r19)
							r79 = nil
							r79 = function()
							end
							r79(getfenv, -27755)
							r79(setfenv, -22505)
							r79(getmetatable)
							r79(setmetatable)
							r79(tonumber)
							r79(tostring)
							r79(rawset)
							r79(rawget)
							r79(assert)
							r35 = type
							r39 = 150
							r87 = 0
						else
							r83(r26[r28])
							r83(r26[12])
							r83(r26[17])
							r83(r29[18])
							r83(r26[35])
							r83(r26[74])
							r83(r26[53])
							r83(r26[27])
							r83(r29[4])
							r83(r26[77])
							r83(r26[43])
							r39 = 100
						end
					elseif r39 <= 17 then
						if r39 <= 15 then
							r83(r32)
							r29 = r29.PartType.Wedge
							r39 = not r7(type(r29), "userdata") and 29
							r32 = 253
							r39 = r39 or 21
						elseif r39 <= 16 then
							r34.currentline = -1
							r34.source = "=[C]"
							r34 = Path2DControlPoint.new
							r71(getmetatable, "getmetatable")
							r71(setmetatable, "setmetatable")
							r71(tonumber, "tonumber")
							r71(tostring, "tostring")
							r71(rawset, "rawset")
							r71(rawget, "rawget")
							r35 = select
							r39 = 158
							r90 = "select"
						else
							r85(r24(">I4", string.pack(">f", r28.X.Scale)), 4)
							r85(string.unpack(">I4", string.pack("<f", r28.Y.Scale)), 4)
							r28 = r26:GetTangentOnCurveArcLength(0.4444444477558136)
							r24 = string.unpack
							r9 = string.pack
							r39 = 0
							r25 = "<I4"
							r10 = ">f"
						end
					elseif r39 <= 18 then
						r18 = r18[2]
						r39 = not r69[not {
							64600,
							1946669050,
							2726156711,
							2097604273,
							1363168997,
							295807652,
							3255500999,
							3948687574,
							1269346499,
						}] and 122
						r29 = 138
						r39 = r39 or 135
					elseif r39 <= 19 then
						r83(r35)
						r39 = not r7(r87(), r65) and 91
						r87 = 93
						r39 = r39 or 55
					else
						r29[1444584916] = 590298292
						r29[3376950695] = 1788431185
						r29[1657165064] = 1746670565
						r89(r38, r29)
						r89(r32, { [2450735048] = 376706992, [593276893] = 1946067518 })
						local r1_4 = workspace
						r29 = game
						r32 = function(s18, s19)
							local s2 = 7
							local s5 = nil
							local s6 = nil
							while true do
								if not (s2 <= 15) then
									if s2 <= 23 then
										if s2 <= 19 then
											if s2 <= 17 then
												if s2 <= 16 then
													local s22_2 = getmetatable(s18)
													s2 = not r7("The metatable is locked", s22_2) and 15 or 6
												else
													s2 = not r7(#s5, #s6) and 18 or 27
												end
											elseif s2 <= 18 then
												r31()
												s2 = 27
											else
												local s7 = false
												s19 = s18.DescendantAdded:Connect(function()
													local t2 = 1
													while not (t2 <= 0) do
														s7 = true
														t2 = 0
													end
												end)
												s2 = r69[not s7] and 20 or 11
											end
										elseif s2 <= 21 then
											if s2 <= 20 then
												r31()
												s2 = 11
											else
												r31()
												s2 = 10
											end
										elseif s2 <= 22 then
											s19 = s18.Changed
											s5 = s18.Changed
											s2 = r7(s19, s5) and 23 or 25
										else
											r31()
											s2 = 25
										end
									elseif s2 <= 27 then
										if s2 <= 25 then
											if s2 <= 24 then
												r31()
												s2 = 30
											else
												s2 = not r69[not (s19 == s5)] and 21 or 10
											end
										elseif s2 <= 26 then
											r31()
											s2 = 22
										else
											s2 = not r7(tostring(s18), s5) and 0 or 4
										end
									elseif s2 <= 29 then
										if s2 <= 28 then
											r31()
											s2 = 2
										else
											s2 = not r7(s5, s6) and 24 or 30
										end
									elseif s2 <= 30 then
										s5 = s18.Name
										s6 = s18.Name
										local s22_3 = type(s5)
										s2 = not r7("string", s22_3) and 13 or 31
									else
										s2 = not r7(s5, s6) and 3 or 17
									end
									continue
								end
								if not (s2 <= 7) then
									if s2 <= 11 then
										if s2 <= 9 then
											if s2 <= 8 then
												r31()
												s2 = 19
											else
												r31()
												s2 = 1
											end
										elseif s2 <= 10 then
											local s21 = s19.Connect
											local s22_1 = s19.Connect
											r71(s21, "Connect")
											r71(s22_1, "Connect")
											s2 = r7(s21, s22_1) and 8 or 19
										else
											s2 = not r69[not s19.Connected] and 14 or 12
										end
									elseif s2 <= 13 then
										if s2 <= 12 then
											local s9_1 = s19.Disconnect
											r71(s9_1, "Disconnect")
											r79(s9_1, nil)
											s9_1(s19)
											s2 = r69[not s19.Connected] and 5 or 16
										else
											r31()
											s2 = 31
										end
									elseif s2 <= 14 then
										r31()
										s2 = 12
									else
										r31()
										s2 = 6
									end
									continue
								end
								if s2 <= 3 then
									if s2 <= 1 then
										if s2 <= 0 then
											r31()
											s2 = 4
										else
											local s22 = typeof(s18)
											s2 = not r7("Instance", s22) and 28 or 2
										end
									elseif s2 <= 2 then
										local s8 = s18.Parent
										local s9 = s18.Parent
										if r69[not s8] then
											s2 = 29
											s5 = s8
											s6 = s9
										else
											s2 = 30
										end
									else
										r31()
										s2 = 17
									end
									continue
								end
								if s2 <= 5 then
									if s2 <= 4 then
										s2 = not r7(s19, s18.ClassName) and 26 or 22
									else
										r31()
										s2 = 16
									end
									continue
								end
								if not (s2 <= 6) then
									local s22_4 = type(s18)
									s2 = not r7("userdata", s22_4) and 9 or 1
									continue
								end
								break
							end
						end
						r32(r29, "DataModel")
						r32(r1_4, "Workspace")
						r39 = not r7(r29, r1_4.Parent) and 148
						r26 = 87
						r39 = r39 or 145
					end
				elseif r39 <= 30 then
					if r39 <= 25 then
						if r39 <= 22 then
							if r39 <= 21 then
								r83(r32)
								r39 = not r7(typeof(r29), "EnumItem") and 77
								r32 = 90
								r39 = r39 or 88
							else
								r83(r32)
								r39 = not r7(r30, r29) and 99
								r29 = 234
								r39 = r39 or 137
							end
						elseif r39 <= 23 then
							local r2_2 = r18[4]
							local r3_2 = r18[1]
							local r1_5 = r18[5] + r2_2
							local r2_3 = r2_2 <= 0
							local r5_1 = not r2_3
							local r6 = r1_5 >= r3_2
							local r3_3 = r1_5 <= r3_2
							r6 = r2_3 and r6
							r6 = r6 or r5_1 and r3_3
							r18[5] = r1_5
							if r6 then
								r39 = 46
								r25 = r1_5
							else
								r39 = 78
							end
						elseif r39 <= 24 then
							r83(r28)
							r39 = not r7(type(r30), "number") and 131
							r28 = 13
							r39 = r39 or 102
						else
							r31()
							r39 = 115
						end
					elseif r39 <= 27 then
						if r39 <= 26 then
							r85(r24(r25, r9(r10, r28[r33])), 4)
							r85(string.unpack("<I4", string.pack(">f", r28.Y)), 4)
							r28 = r26:GetTangentOnCurve(0.91666668653488159)
							r85(string.unpack(">I4", string.pack(">f", r28.X)), 4)
							r24 = string.unpack
							r39 = 40
							r25 = "<I4"
						else
							local r3_4 = r18[3]
							local r5_2 = r18[2]
							local r2_4 = r18[5] + r3_4
							local r3_5 = r3_4 <= 0
							local r6_1 = not r3_5
							local r12 = r2_4 >= r5_2
							local r5_3 = r2_4 <= r5_2
							r12 = r3_5 and r12
							r12 = r12 or r6_1 and r5_3
							r18[5] = r2_4
							if r12 then
								r39 = 143
								r24 = r2_4
							else
								r39 = 85
							end
						end
					elseif r39 <= 28 then
						local r6_2 = r30
						for r2_5 in r32:GetChildren() do
							r6_2 += 1
						end
						r39 = r6_2 <= 1 and 31 or 80
					elseif r39 <= 29 then
						r31()
						r39 = 21
					else
						r83(r30)
						r39 = r69[not pcall(function()
							local s2 = 1
							while not (s2 <= 0) do
								r48.Parent = r37
								s2 = 0
							end
						end)] and 149
						r30 = 200
						r39 = r39 or 162
					end
				elseif r39 <= 35 then
					if r39 <= 32 then
						if r39 <= 31 then
							r31()
							r39 = 80
						else
							r31()
							r39 = 5
						end
					elseif r39 <= 33 then
						r83(r26[5])
						r83(r26[49])
						r83(r26[66])
						r83(r26[26])
						r83(r26[48])
						r83(r26[34])
						r83(r26[71])
						r83(r26[41])
						r83(r26[68])
						r83(r26[70])
						r29 = r26[22]
						r39 = 39
					elseif r39 <= 34 then
						local r3_7 = r18[3]
						local r4_1 = r18[5]
						local r2_6 = r18[4] + r3_7
						local r3_8 = r3_7 <= 0
						local r5_4 = not r3_8
						local r6_3 = r2_6 >= r4_1
						local r4_2 = r2_6 <= r4_1
						r6_3 = r3_8 and r6_3
						r6_3 = r6_3 or r5_4 and r4_2
						r18[4] = r2_6
						if r6_3 then
							r39 = 159
							r29 = r2_6
						else
							r39 = 93
						end
					else
						r31()
						r39 = 22
					end
				elseif r39 <= 38 then
					if r39 <= 36 then
						r83(r32)
						r39 = not r7(typeof(r29), "Enums") and 76
						r32 = 118
						r39 = r39 or 6
					elseif r39 <= 37 then
						r31()
						r39 = 36
					else
						r83(r32)
						local r3_9 = r26:FromValue(r30)
						r39 = not r7(r29, r3_9) and 2
						r29 = 241
						r39 = r39 or 8
					end
				elseif r39 <= 39 then
					r83(r29)
					r71(r34, "new")
					r79(r34, nil)
					r29 = r30("ScreenGui")
					local r6_4 = r30("Frame")
					r6_4.Position = r33(0, 0, 0, 0)
					r6_4.Size = r33(0, 259, 0, 198)
					r6_4.Parent = r29
					r26 = r30("Path2D")
					r26.Parent = r6_4
					r39 = 120
				elseif r39 <= 40 then
					r85(r24(r25, string.pack("<f", r28.Y)), 4)
					local r1_6 = r26:GetTangentOnCurve(0.66666668653488159)
					r85(string.unpack(">I4", string.pack("<f", r1_6.X)), 4)
					r28 = string.unpack(">I4", string.pack(">f", r1_6.Y))
					r39 = 51
					r24 = 4
				else
					r36.n = 3 + r36.n - 1
					table.move(r36, 1, r36.n, 3, r36)
					r36[1] = r10
					r36[2] = r35
					r19_1 = r34(table.unpack(r36, 1, r36.n))
					local t2871_2613_1 = table.pack(r34(r33(0.125, 8, 0.5, 7), r33(0, 7, 0, 2), r33(0.125, -7, 0, -4)))
					r25[1] = r9
					r25[2] = r19_1
					do
						local values = table.pack(table.unpack(t2871_2613_1, 1, t2871_2613_1.n))
						table.move(values, 1, values.n, 3, r25)
					end
					r28(r24, r25)
					r16 = r26:GetLength()
					r85(string.unpack("<I4", string.pack(">f", r16)), 4)
					r39 = 7
				end
				continue
			else
				if r39 <= 62 then
					if r39 <= 51 then
						if r39 <= 46 then
							if r39 <= 43 then
								if r39 <= 42 then
									r83(r26[52])
									r83(r26[39])
									r83(r26[21])
									r83(r29[6])
									r83(r26[29])
									r83(r29[3])
									r83(r26[31])
									r83(r29[7])
									r83(r29[13])
									r83(r26[10])
									r28 = r26[38]
									r39 = 107
								else
									r31()
									r39 = 86
								end
							elseif r39 <= 44 then
								r83(r28)
								r71(r26.FromName, "FromName")
								r71(r26.FromValue, "FromValue")
								r79(r26.FromName)
								r79(r26.FromValue)
								local r3_10 = r26:FromName(r32)
								r39 = not r7(r29, r3_10) and 125
								r32 = 231
								r39 = r39 or 38
							elseif r39 <= 45 then
								r79(coroutine.create)
								r79(coroutine.status)
								r79(coroutine.close)
								r79(coroutine.resume)
								r79(coroutine.wrap)
								r79(r26)
								r79(r28)
								r79(r24)
								r79(r25)
								r79(r29, {})
								r79(unpack)
								r79(r86)
								r79(r9)
								r71(r30, "new")
								r79(r30, nil)
								r71(r73, "new")
								r71(r75, "new")
								r71(r33, "new")
								r71(r10, "new")
								r39 = 156
							else
								r24[r25] = r25
								r39 = 23
							end
							continue
						end
						if r39 <= 48 then
							if r39 <= 47 then
								r71(r29, r35)
								r71(coroutine.close, "close")
								r29 = r32.wait
								r71(coroutine.resume, "resume")
								r71(coroutine.wrap, "wrap")
								r71(r26, "cancel")
								r71(r28, "spawn")
								r71(r24, "defer")
								r71(r25, "delay")
								local r78 = function()
									local s2 = 0
									local s4 = nil
									local s6 = nil
									while true do
										if s2 <= 0 then
											r76 = (26081 * r76 + 223621093) % 268435456
											r76 = (682873 * r76 + 209091935) % 268435456
											s4 = 298313 * r76
											s2 = 2
											s6 = 226538949
											continue
										end
										if not (s2 <= 1) then
											r76 = (s4 + s6) % 268435456
											r76 = (561993 * r76 + 31883483) % 268435456
											r76 = (677843 * r76 + 124093755) % 268435456
											s2 = 1
											continue
										end
										break
									end
								end
								r71(r29, "wait")
								r71(unpack, "unpack")
								r71(r86, "info")
								r39 = 71
								r35 = "traceback"
							else
								r83(r28)
								r83(r26[2])
								r83(r29[8])
								r83(r29[1])
								r83(r26[18])
								r83(r26[4])
								r83(r26[65])
								r83(r26[61])
								r83(r26[36])
								r83(r26[25])
								r83(r26[64])
								r39 = 110
								r28 = 63
							end
							continue
						end
						if r39 <= 49 then
							r81 += 1
							r25[r81] = r40[r28]
							r39 = 81
							continue
						end
						if r39 <= 50 then
							return ...
						end
						r85(r28, r24)
						local r1_7 = r26:GetPositionOnCurveArcLength(0.75)
						r85(string.unpack("<I4", string.pack(">f", r1_7.X.Scale)), 4)
						r85(string.unpack("<I4", string.pack("<f", r1_7.Y.Scale)), 4)
						r39 = 168
						continue
					end
					if r39 <= 56 then
						if r39 <= 53 then
							if r39 <= 52 then
								r24[1603954080] = r29
								r24[1016180824] = r26
								r24[3217389557] = r29
								r24[3376750835] = r28
								r24[3993123708] = r29
								r24[3786823356] = r29
								r24[2592794980] = r28
								r24[90354506] = r29
								r24[1225365158] = r29
								r24[3831140942] = r29
								r24[385667521] = r29
								r24[219562490] = r29
								local r2_7 = r30
								local r1_8 = r32
								for r13_1 in getfenv(), nil, nil do
									local r17 = type(r13_1)
									if r7("string", r17) and #r13_1 < 20 then
										r2_7 += r24[r74(r13_1)] or 0
										r1_8 += 1
										if not (r1_8 > 50) then
											continue
										end
									else
										continue
									end
									break
								end
								r39 = r2_7 >= r29 and 43 or 86
							else
								r31()
								r39 = 60
							end
						elseif r39 <= 54 then
							local r2_8 = r18[2]
							local r3_12 = r18[4]
							local r1_9 = r18[5] + r2_8
							local r2_9 = r2_8 <= 0
							local r4_3 = not r2_9
							local r5_5 = r1_9 >= r3_12
							local r3_13 = r1_9 <= r3_12
							r5_5 = r2_9 and r5_5
							r5_5 = r5_5 or r4_3 and r3_13
							r18[5] = r1_9
							if r5_5 then
								r39 = 164
								r82 = r1_9
							else
								r39 = 154
							end
						elseif r39 <= 55 then
							r83(r87)
							r39 = 117
						else
							r18 = r18[3]
							if r81 < 256 then
								r39 = 144
							else
								r39 = 105
								r28 = r81
							end
						end
					elseif r39 <= 59 then
						if r39 <= 57 then
							r83(r30)
							r39 = not r7(typeof(r32), "Random") and 112
							r30 = 39
							r39 = r39 or 75
						elseif r39 <= 58 then
							r31()
							r39 = 113
						else
							r83(r30)
							local r1_10 = r37.WaitForChild
							r71(r1_10, "WaitForChild")
							r79(r1_10, nil)
							local r3_14 = tostring(1795597983)
							r48.Name = r3_14
							local r3_15 = r1_10(r37, r3_14)
							r39 = not r7(r48, r3_15) and 25
							r30 = 186
							r39 = r39 or 115
						end
					elseif r39 <= 60 then
						r83(r32)
						r71(r29.IsA, "IsA")
						r79(r29.IsA)
						r32 = r29.Name
						r30 = r29.Value
						r26 = r29.EnumType
						r39 = not r7(type(r32), "string") and 104
						r28 = 166
						r39 = r39 or 24
					elseif r39 <= 61 then
						r71(r35, r90)
						r71(string.gmatch, "gmatch")
						r71(string.format, "format")
						r71(string.match, "match")
						r71(string.find, "find")
						r71(string.char, "char")
						r71(string.byte, "byte")
						r71(string.gsub, "gsub")
						r71(string.sub, "sub")
						r71(string.rep, "rep")
						r35 = string.unpack
						r39 = 82
					else
						r26 = bit32.band(r26 + 1, 255)
						r28 = bit32.band(r28 + r24[r26], 255)
						local r3_16 = r24[r26]
						r24[r26] = r24[r28]
						r24[r28] = r3_16
						r25[r82] = r24[bit32.band(r24[r26] + r24[r28], 255)]
						r39 = 166
					end
					continue
				end
				if r39 <= 72 then
					if r39 <= 67 then
						if r39 <= 64 then
							if r39 <= 63 then
								r32 = type(r29) ~= "string"
								r39 = 12
							else
								local r3_17 = type(({
									64600,
									1946669050,
									2726156711,
									2097604273,
									1363168997,
									295807652,
									3255500999,
									3948687574,
									1269346499,
								})[r29])
								r39 = not r7("number", r3_17) and 97 or 108
							end
						elseif r39 <= 65 then
							r39 = 130
							r25 = 256
						elseif r39 <= 66 then
							local r3_18 = r18[2]
							local r4_4 = r18[5]
							local r2_10 = r18[1] + r3_18
							local r3_19 = r3_18 <= 0
							local r5_6 = not r3_19
							local r6_5 = r2_10 >= r4_4
							local r4_5 = r2_10 <= r4_4
							r6_5 = r3_19 and r6_5
							r4_5 = r5_6 and r4_5
							r4_5 = r6_5 or r4_5
							r18[1] = r2_10
							if r4_5 then
								r39 = 106
								r24 = r2_10
							else
								r39 = 126
							end
						else
							r83(r26[r28])
							r83(r26[7])
							r83(r26[44])
							r83(r29[11])
							r83(r26[23])
							r83(r26[73])
							r83(r29[12])
							r83(r26[9])
							r83(r26[30])
							r83(r26[55])
							r83(r26[51])
							r39 = 33
						end
						continue
					end
					if r39 <= 69 then
						if r39 <= 68 then
							r83(r29)
							r29 = Enum
							r39 = not r7(type(r29), "userdata") and 37
							r32 = 250
							r39 = r39 or 36
						else
							r26 = r32[r26]
							r28 = r32.spawn
							r24 = r32.defer
							r25 = r32.delay
							local r6_6 = Vector3
							r82 = Random
							r83 = function(s23)
								local s1 = 1
								while not (s1 <= 0) do
									r68 += 1
									r70[r68] = s23 % 256
									s1 = 0
								end
							end
							r85 = function(s23, s24)
								local s9 = 4
								local s6 = nil
								while true do
									if s9 <= 1 then
										if s9 <= 0 then
											local s2 = s23 % 256
											s23 = (s23 - s2) / 256
											r68 += 1
											r70[r68] = s2
											s9 = 2
										else
											s6 = s6[4]
											s9 = 3
										end
										continue
									end
									if s9 <= 2 then
										local s3 = s6[3]
										local s4 = s6[2]
										local s2_1 = s6[1] + s3
										local s3_1 = s3 <= 0
										local s5 = not s3_1
										local s7 = s2_1 >= s4
										local s4_1 = s2_1 <= s4
										s3_1 = s3_1 and s7
										s3_1 = s3_1 or s5 and s4_1
										s6[1] = s2_1
										if s3_1 then
											s9 = 0
											s24 = s2_1
										else
											s9 = 1
										end
										continue
									end
									if not (s9 <= 3) then
										s9 = 2
										s6 = { 0, s24 + 0, 1, s6, nil }
										continue
									end
									break
								end
							end
							r9 = loadstring
							r38 = assert(debug, "The debug library is required on Luau platforms. Please open a support ticket.")
							r86 = r38.info
							r87 = r38.traceback
							local r101 = {}
							r31 = function()
								local s4 = 2
								while true do
									if s4 <= 0 then
										LPH_CRASH()
									else
										if s4 <= 1 then
											break
										end
										s4 = 0
									end
								end
							end
							r7 = function(s25, s26)
								local s1 = 7
								local s2 = nil
								while true do
									if s1 <= 4 then
										if s1 <= 1 then
											if s1 <= 0 then
												return s25
											end
											return false
										end
										if s1 <= 2 then
											s25 = s26 == nil
											s1 = 5
										elseif s1 <= 3 then
											local s3_1 = not r69[not s26]
											if s3_1 then
												s1 = 2
											else
												s1 = 5
												s25 = s3_1
											end
										else
											r101[s25] = true
											local s4 = r101[s26]
											r101[s25] = nil
											s1 = 0
											s25 = s4
										end
									else
										if s1 <= 6 then
											if s1 <= 5 then
												s1 = s25 and 8 or 1
											else
												s2 = s25 == nil
												s1 = 9
											end
											continue
										end
										if s1 <= 7 then
											local s3 = not r69[not s25]
											if s3 then
												s1 = 6
											else
												s1 = 9
												s2 = s3
											end
											continue
										end
										if s1 <= 8 then
											break
										end
										s1 = s2 and 3 or 4
									end
								end
								return true
							end
							r71 = function()
							end
							r73 = r6_6.new
							local r88 = function(s27)
								local s2 = 6
								while true do
									if not (s2 <= 3) then
										if s2 <= 5 then
											if s2 <= 4 then
												r31()
												s2 = 2
											else
												pcall(setmetatable, s27, nil)
												s2 = 0
											end
										elseif s2 <= 6 then
											s2 = not r69[not s27] and 1 or 3
										else
											r31()
											s2 = 5
										end
										continue
									end
									if not (s2 <= 1) then
										if s2 <= 2 then
											local s26 = getmetatable(s27)
											s2 = not r7(nil, s26) and 7 or 5
										else
											local s26_1 = type(s27)
											s2 = not r7("table", s26_1) and 4 or 2
										end
										continue
									end
									if not (s2 <= 0) then
										r31()
										s2 = 3
										continue
									end
									break
								end
							end
							r74 = function(s26)
								local s9 = 7
								local s7 = nil
								local s24 = nil
								local s10 = nil
								while true do
									if not (s9 <= 3) then
										if s9 <= 5 then
											if s9 <= 4 then
												s26 = bit32.bxor(s26, 1568391648)
												s9 = 2
											else
												s7 = s7[5]
												s9 = 4
											end
										elseif s9 <= 6 then
											s26 = s26 * 16777619 % 4294967296
											s9 = 3
										else
											s24 = { string.byte(s26, 1, -1) }
											s9 = 3
											s26 = 2166136261
											s7 = { nil, 0, 1, #s24 + 0, s7 }
										end
										continue
									end
									if s9 <= 1 then
										if s9 <= 0 then
											s26 = bit32.bxor(s26, s24[s10])
											s9 = s26 < 134217728 and 6 or 1
										else
											local s2 = s26 % 65536
											s26 = (((s26 - s2) / 65536 * 403 + s2 * 256) * 65536 + s2 * 403) % 4294967296
											s9 = 3
										end
										continue
									end
									if not (s9 <= 2) then
										local s4 = s7[3]
										local s5 = s7[4]
										local s3 = s7[2] + s4
										local s4_1 = s4 <= 0
										local s6 = not s4_1
										local s11 = s3 >= s5
										local s5_1 = s3 <= s5
										s11 = s4_1 and s11
										s11 = s11 or s6 and s5_1
										s7[2] = s3
										if s11 then
											s9 = 0
											s10 = s3
										else
											s9 = 5
										end
										continue
									end
									break
								end
								return s26
							end
							r39 = 163
						end
						continue
					end
					if r39 <= 70 then
						local r3_20 = r18[5]
						local r4_6 = r18[1]
						local r2_11 = r18[2] + r3_20
						local r3_21 = r3_20 <= 0
						local r6_7 = not r3_21
						local r12_1 = r2_11 >= r4_6
						local r4_7 = r2_11 <= r4_6
						r12_1 = r3_21 and r12_1
						r12_1 = r12_1 or r6_7 and r4_7
						r18[2] = r2_11
						if r12_1 then
							r39 = 127
							r28 = r2_11
						else
							r39 = 56
						end
						continue
					end
					if r39 <= 71 then
						r71(r87, r35)
						r71(r9)
						error("devirt: value <luasym.LuaFunc object at 0x7f1bfe209750> in an expression (at 92:563)")
					end
					local r1_11 = r29:GetService(nil --[[ constant not decoded ]])
					r32(r1_11, nil --[[ constant not decoded ]])
					r39 = not r7(r29, r1_11.Parent) and 128
					r30 = 0
					if r39 then
						r32 = r1_11
					else
						r39 = 28
						r32 = r1_11
					end
					continue
				end
				if not (r39 <= 77) then
					error("devirt: unexplored successor 92:4047")
				end
				if r39 <= 74 then
					if r39 <= 73 then
						r39 = r32 and 161 or 9
					else
						r85(r24(r25, string.pack(">f", r28.X.Scale)), 4)
						r85(string.unpack("<I4", string.pack(">f", r28.Y.Scale)), 4)
						r28 = r26:GetTangentOnCurve(0.1428571492433548)
						r24 = string.unpack
						r9 = string.pack
						r39 = 26
						r25 = ">I4"
						r10 = ">f"
						r33 = "X"
					end
					continue
				end
				if not (r39 <= 75) then
					error("devirt: unexplored successor 92:1093")
				end
				r83(r30)
				r71(r32.NextUnitVector, "NextUnitVector")
				r71(r32.NextInteger, "NextInteger")
				r71(r32.NextNumber, "NextNumber")
				r71(r32.Shuffle, "Shuffle")
				r71(r32.Clone, "Clone")
				r29 = r29(536714767)
				r32 = string.unpack
				local t1166_4639_1 = table.pack(string.pack(">f", r29:NextNumber()))
				r36 = table.pack(table.unpack(t1166_4639_1, 1, t1166_4639_1.n))
				local r39_1 = 123
				r30 = ">I4"
				local exitTo = nil
				while true do
					if r39_1 <= 83 then
						if r39_1 <= 41 then
							if r39_1 <= 20 then
								if r39_1 <= 9 then
									if r39_1 <= 4 then
										if r39_1 <= 1 then
											if r39_1 <= 0 then
												r85(r24(r25, r9(r10, r28.X)), 4)
												r85(string.unpack("<I4", string.pack("<f", r28.Y)), 4)
												r26 = r26:GetTangentOnCurveArcLength(0.57142859697341919)
												r85(string.unpack("<I4", string.pack("<f", r26.X)), 4)
												r28 = string.unpack
												r39_1 = 118
											else
												do
													local values = table.pack(r28:byte(1, -1))
													table.move(values, 1, values.n, 1, r26)
												end
												r83(r26[50])
												r83(r26[24])
												r83(r29[16])
												r83(r26[11])
												r83(r26[40])
												r83(r26[20])
												r83(r26[45])
												r83(r26[54])
												r83(r29[15])
												r39_1 = 14
												r28 = 32
											end
										elseif r39_1 <= 2 then
											r31()
											r39_1 = 8
										elseif r39_1 <= 3 then
											r31()
											r39_1 = 19
										else
											r31()
											r39_1 = 133
										end
									elseif r39_1 <= 6 then
										if r39_1 <= 5 then
											r83(r28)
											local r3_22 = getmetatable(r26)
											r39_1 = not r7("The metatable is locked", r3_22) and 134
											r28 = 178
											r39_1 = r39_1 or 44
										else
											r83(r32)
											local r3_23 = getmetatable(r29)
											r39_1 = not r7("The metatable is locked", r3_23) and 152
											r32 = 47
											r39_1 = r39_1 or 15
										end
									elseif r39_1 <= 7 then
										local r1_12 = r26:GetPositionOnCurve(0.28571429848670959)
										r85(string.unpack(">I4", string.pack(">f", r1_12.X.Scale)), 4)
										r85(string.unpack(">I4", string.pack("<f", r1_12.Y.Scale)), 4)
										r28 = r26:GetPositionOnCurve(0.28571429848670959)
										r39_1 = 160
									elseif r39_1 <= 8 then
										r83(r29)
										r29 = r82.new
										r71(r29, "new")
										r79(r29, {})
										r32 = r29(1493524019)
										r39_1 = not r7(type(r32), "userdata") and 142
										r30 = 42
										r39_1 = r39_1 or 57
									else
										r39_1 = r26 and 151 or 84
									end
								elseif r39_1 <= 14 then
									if r39_1 <= 11 then
										if r39_1 <= 10 then
											r30 = r29:GetService("RunService")
											r32(r30, "RunService")
											r39_1 = not r7(r29, r30.Parent) and 98
											r26 = 125
											r39_1 = r39_1 or 121
										else
											r31()
											r39_1 = 124
										end
									elseif r39_1 <= 12 then
										r39_1 = r32 and 139 or 79
									elseif r39_1 <= 13 then
										local r1_13 = coroutine.close
										local r2_12 = r28(function()
											local s4 = 0
											while s4 <= 0 do
												coroutine.yield()
												s4 = 1
											end
										end)
										r1_13(r2_12)
										local r1_14 = coroutine.close
										local r19_2 = r25(650, r31)
										r1_14(r19_2)
										r79 = nil
										r79 = function()
										end
										r79(getfenv, -27755)
										r79(setfenv, -22505)
										r79(getmetatable)
										r79(setmetatable)
										r79(tonumber)
										r79(tostring)
										r79(rawset)
										r79(rawget)
										r79(assert)
										r35 = type
										r39_1 = 150
										r87 = 0
									else
										r83(r26[r28])
										r83(r26[12])
										r83(r26[17])
										r83(r29[18])
										r83(r26[35])
										r83(r26[74])
										r83(r26[53])
										r83(r26[27])
										r83(r29[4])
										r83(r26[77])
										r83(r26[43])
										r39_1 = 100
									end
								elseif r39_1 <= 17 then
									if r39_1 <= 15 then
										r83(r32)
										r29 = r29.PartType.Wedge
										r39_1 = not r7(type(r29), "userdata") and 29
										r32 = 253
										r39_1 = r39_1 or 21
									elseif r39_1 <= 16 then
										r34.currentline = -1
										r34.source = "=[C]"
										r34 = Path2DControlPoint.new
										r71(getmetatable, "getmetatable")
										r71(setmetatable, "setmetatable")
										r71(tonumber, "tonumber")
										r71(tostring, "tostring")
										r71(rawset, "rawset")
										r71(rawget, "rawget")
										r35 = select
										r39_1 = 158
										r90 = "select"
									else
										r85(r24(">I4", string.pack(">f", r28.X.Scale)), 4)
										r85(string.unpack(">I4", string.pack("<f", r28.Y.Scale)), 4)
										r28 = r26:GetTangentOnCurveArcLength(0.4444444477558136)
										r24 = string.unpack
										r9 = string.pack
										r39_1 = 0
										r25 = "<I4"
										r10 = ">f"
									end
								elseif r39_1 <= 18 then
									r18 = r18[2]
									r39_1 = not r69[not {
										64600,
										1946669050,
										2726156711,
										2097604273,
										1363168997,
										295807652,
										3255500999,
										3948687574,
										1269346499,
									}] and 122
									r29 = 138
									r39_1 = r39_1 or 135
								elseif r39_1 <= 19 then
									r83(r35)
									r39_1 = not r7(r87(), r65) and 91
									r87 = 93
									r39_1 = r39_1 or 55
								else
									r29[1444584916] = 590298292
									r29[3376950695] = 1788431185
									r29[1657165064] = 1746670565
									r89(r38, r29)
									r89(r32, { [2450735048] = 376706992, [593276893] = 1946067518 })
									local r1_15 = workspace
									r29 = game
									r32 = function(s18, s19)
										local s2 = 7
										local s5 = nil
										local s6 = nil
										while true do
											if not (s2 <= 15) then
												if s2 <= 23 then
													if s2 <= 19 then
														if s2 <= 17 then
															if s2 <= 16 then
																local s22_2 = getmetatable(s18)
																s2 = not r7("The metatable is locked", s22_2) and 15 or 6
															else
																s2 = not r7(#s5, #s6) and 18 or 27
															end
														elseif s2 <= 18 then
															r31()
															s2 = 27
														else
															local s7 = false
															s19 = s18.DescendantAdded:Connect(function()
																local t2 = 1
																while not (t2 <= 0) do
																	s7 = true
																	t2 = 0
																end
															end)
															s2 = r69[not s7] and 20 or 11
														end
													elseif s2 <= 21 then
														if s2 <= 20 then
															r31()
															s2 = 11
														else
															r31()
															s2 = 10
														end
													elseif s2 <= 22 then
														s19 = s18.Changed
														s5 = s18.Changed
														s2 = r7(s19, s5) and 23 or 25
													else
														r31()
														s2 = 25
													end
												elseif s2 <= 27 then
													if s2 <= 25 then
														if s2 <= 24 then
															r31()
															s2 = 30
														else
															s2 = not r69[not (s19 == s5)] and 21 or 10
														end
													elseif s2 <= 26 then
														r31()
														s2 = 22
													else
														s2 = not r7(tostring(s18), s5) and 0 or 4
													end
												elseif s2 <= 29 then
													if s2 <= 28 then
														r31()
														s2 = 2
													else
														s2 = not r7(s5, s6) and 24 or 30
													end
												elseif s2 <= 30 then
													s5 = s18.Name
													s6 = s18.Name
													local s22_3 = type(s5)
													s2 = not r7("string", s22_3) and 13 or 31
												else
													s2 = not r7(s5, s6) and 3 or 17
												end
												continue
											end
											if not (s2 <= 7) then
												if s2 <= 11 then
													if s2 <= 9 then
														if s2 <= 8 then
															r31()
															s2 = 19
														else
															r31()
															s2 = 1
														end
													elseif s2 <= 10 then
														local s21 = s19.Connect
														local s22_1 = s19.Connect
														r71(s21, "Connect")
														r71(s22_1, "Connect")
														s2 = r7(s21, s22_1) and 8 or 19
													else
														s2 = not r69[not s19.Connected] and 14 or 12
													end
												elseif s2 <= 13 then
													if s2 <= 12 then
														local s9_1 = s19.Disconnect
														r71(s9_1, "Disconnect")
														r79(s9_1, nil)
														s9_1(s19)
														s2 = r69[not s19.Connected] and 5 or 16
													else
														r31()
														s2 = 31
													end
												elseif s2 <= 14 then
													r31()
													s2 = 12
												else
													r31()
													s2 = 6
												end
												continue
											end
											if s2 <= 3 then
												if s2 <= 1 then
													if s2 <= 0 then
														r31()
														s2 = 4
													else
														local s22 = typeof(s18)
														s2 = not r7("Instance", s22) and 28 or 2
													end
												elseif s2 <= 2 then
													local s8 = s18.Parent
													local s9 = s18.Parent
													if r69[not s8] then
														s2 = 29
														s5 = s8
														s6 = s9
													else
														s2 = 30
													end
												else
													r31()
													s2 = 17
												end
												continue
											end
											if s2 <= 5 then
												if s2 <= 4 then
													s2 = not r7(s19, s18.ClassName) and 26 or 22
												else
													r31()
													s2 = 16
												end
												continue
											end
											if not (s2 <= 6) then
												local s22_4 = type(s18)
												s2 = not r7("userdata", s22_4) and 9 or 1
												continue
											end
											break
										end
									end
									r32(r29, "DataModel")
									r32(r1_15, "Workspace")
									r39_1 = not r7(r29, r1_15.Parent) and 148
									r26 = 87
									r39_1 = r39_1 or 145
								end
							elseif r39_1 <= 30 then
								if r39_1 <= 25 then
									if r39_1 <= 22 then
										if r39_1 <= 21 then
											r83(r32)
											r39_1 = not r7(typeof(r29), "EnumItem") and 77
											r32 = 90
											r39_1 = r39_1 or 88
										else
											r83(r32)
											r39_1 = not r7(r30, r29) and 99
											r29 = 234
											r39_1 = r39_1 or 137
										end
									elseif r39_1 <= 23 then
										local r2_13 = r18[4]
										local r3_24 = r18[1]
										local r1_16 = r18[5] + r2_13
										local r2_14 = r2_13 <= 0
										local r5_7 = not r2_14
										local r6_8 = r1_16 >= r3_24
										local r3_25 = r1_16 <= r3_24
										r6_8 = r2_14 and r6_8
										r6_8 = r6_8 or r5_7 and r3_25
										r18[5] = r1_16
										if r6_8 then
											r39_1 = 46
											r25 = r1_16
										else
											r39_1 = 78
										end
									elseif r39_1 <= 24 then
										r83(r28)
										r39_1 = not r7(type(r30), "number") and 131
										r28 = 13
										r39_1 = r39_1 or 102
									else
										r31()
										r39_1 = 115
									end
								elseif r39_1 <= 27 then
									if r39_1 <= 26 then
										r85(r24(r25, r9(r10, r28[r33])), 4)
										r85(string.unpack("<I4", string.pack(">f", r28.Y)), 4)
										r28 = r26:GetTangentOnCurve(0.91666668653488159)
										r85(string.unpack(">I4", string.pack(">f", r28.X)), 4)
										r24 = string.unpack
										r39_1 = 40
										r25 = "<I4"
									else
										local r3_26 = r18[3]
										local r5_8 = r18[2]
										local r2_15 = r18[5] + r3_26
										local r3_27 = r3_26 <= 0
										local r6_9 = not r3_27
										local r12_2 = r2_15 >= r5_8
										local r5_9 = r2_15 <= r5_8
										r12_2 = r3_27 and r12_2
										r12_2 = r12_2 or r6_9 and r5_9
										r18[5] = r2_15
										if r12_2 then
											r39_1 = 143
											r24 = r2_15
										else
											r39_1 = 85
										end
									end
								elseif r39_1 <= 28 then
									local r6_10 = r30
									for r2_16 in r32:GetChildren() do
										r6_10 += 1
									end
									r39_1 = r6_10 <= 1 and 31 or 80
								elseif r39_1 <= 29 then
									r31()
									r39_1 = 21
								else
									r83(r30)
									r39_1 = r69[not pcall(function()
										local s2 = 1
										while not (s2 <= 0) do
											r48.Parent = r37
											s2 = 0
										end
									end)] and 149
									r30 = 200
									r39_1 = r39_1 or 162
								end
							elseif r39_1 <= 35 then
								if r39_1 <= 32 then
									if r39_1 <= 31 then
										r31()
										r39_1 = 80
									else
										r31()
										r39_1 = 5
									end
								elseif r39_1 <= 33 then
									r83(r26[5])
									r83(r26[49])
									r83(r26[66])
									r83(r26[26])
									r83(r26[48])
									r83(r26[34])
									r83(r26[71])
									r83(r26[41])
									r83(r26[68])
									r83(r26[70])
									r29 = r26[22]
									r39_1 = 39
								elseif r39_1 <= 34 then
									local r3_29 = r18[3]
									local r4_8 = r18[5]
									local r2_17 = r18[4] + r3_29
									local r3_30 = r3_29 <= 0
									local r5_10 = not r3_30
									local r6_11 = r2_17 >= r4_8
									local r4_9 = r2_17 <= r4_8
									r6_11 = r3_30 and r6_11
									r6_11 = r6_11 or r5_10 and r4_9
									r18[4] = r2_17
									if r6_11 then
										r39_1 = 159
										r29 = r2_17
									else
										r39_1 = 93
									end
								else
									r31()
									r39_1 = 22
								end
							elseif r39_1 <= 38 then
								if r39_1 <= 36 then
									r83(r32)
									r39_1 = not r7(typeof(r29), "Enums") and 76
									r32 = 118
									r39_1 = r39_1 or 6
								elseif r39_1 <= 37 then
									r31()
									r39_1 = 36
								else
									r83(r32)
									local r3_31 = r26:FromValue(r30)
									r39_1 = not r7(r29, r3_31) and 2
									r29 = 241
									r39_1 = r39_1 or 8
								end
							elseif r39_1 <= 39 then
								r83(r29)
								r71(r34, "new")
								r79(r34, nil)
								r29 = r30("ScreenGui")
								local r6_12 = r30("Frame")
								r6_12.Position = r33(0, 0, 0, 0)
								r6_12.Size = r33(0, 259, 0, 198)
								r6_12.Parent = r29
								r26 = r30("Path2D")
								r26.Parent = r6_12
								r39_1 = 120
							elseif r39_1 <= 40 then
								r85(r24(r25, string.pack("<f", r28.Y)), 4)
								local r1_17 = r26:GetTangentOnCurve(0.66666668653488159)
								r85(string.unpack(">I4", string.pack("<f", r1_17.X)), 4)
								r28 = string.unpack(">I4", string.pack(">f", r1_17.Y))
								r39_1 = 51
								r24 = 4
							else
								exitTo = 10
								break
							end
						elseif r39_1 <= 62 then
							if r39_1 <= 51 then
								if r39_1 <= 46 then
									if r39_1 <= 43 then
										if r39_1 <= 42 then
											r83(r26[52])
											r83(r26[39])
											r83(r26[21])
											r83(r29[6])
											r83(r26[29])
											r83(r29[3])
											r83(r26[31])
											r83(r29[7])
											r83(r29[13])
											r83(r26[10])
											r28 = r26[38]
											r39_1 = 107
										else
											r31()
											r39_1 = 86
										end
									elseif r39_1 <= 44 then
										r83(r28)
										r71(r26.FromName, "FromName")
										r71(r26.FromValue, "FromValue")
										r79(r26.FromName)
										r79(r26.FromValue)
										local r3_32 = r26:FromName(r32)
										r39_1 = not r7(r29, r3_32) and 125
										r32 = 231
										r39_1 = r39_1 or 38
									elseif r39_1 <= 45 then
										r79(coroutine.create)
										r79(coroutine.status)
										r79(coroutine.close)
										r79(coroutine.resume)
										r79(coroutine.wrap)
										r79(r26)
										r79(r28)
										r79(r24)
										r79(r25)
										r79(r29, {})
										r79(unpack)
										r79(r86)
										r79(r9)
										r71(r30, "new")
										r79(r30, nil)
										r71(r73, "new")
										r71(r75, "new")
										r71(r33, "new")
										r71(r10, "new")
										r39_1 = 156
									else
										r24[r25] = r25
										r39_1 = 23
									end
								elseif r39_1 <= 48 then
									if r39_1 <= 47 then
										r71(r29, r35)
										r71(coroutine.close, "close")
										r29 = r32.wait
										r71(coroutine.resume, "resume")
										r71(coroutine.wrap, "wrap")
										r71(r26, "cancel")
										r71(r28, "spawn")
										r71(r24, "defer")
										r71(r25, "delay")
										local r78_1 = function()
											local s2 = 0
											local s4 = nil
											local s6 = nil
											while true do
												if s2 <= 0 then
													r76 = (26081 * r76 + 223621093) % 268435456
													r76 = (682873 * r76 + 209091935) % 268435456
													s4 = 298313 * r76
													s2 = 2
													s6 = 226538949
													continue
												end
												if not (s2 <= 1) then
													r76 = (s4 + s6) % 268435456
													r76 = (561993 * r76 + 31883483) % 268435456
													r76 = (677843 * r76 + 124093755) % 268435456
													s2 = 1
													continue
												end
												break
											end
										end
										r71(r29, "wait")
										r71(unpack, "unpack")
										r71(r86, "info")
										r39_1 = 71
										r35 = "traceback"
									else
										r83(r28)
										r83(r26[2])
										r83(r29[8])
										r83(r29[1])
										r83(r26[18])
										r83(r26[4])
										r83(r26[65])
										r83(r26[61])
										r83(r26[36])
										r83(r26[25])
										r83(r26[64])
										r39_1 = 110
										r28 = 63
									end
								elseif r39_1 <= 49 then
									r81 += 1
									r25[r81] = r40[r28]
									r39_1 = 81
								elseif r39_1 <= 50 then
									exitTo = 9
									break
								else
									r85(r28, r24)
									local r1_18 = r26:GetPositionOnCurveArcLength(0.75)
									r85(string.unpack("<I4", string.pack(">f", r1_18.X.Scale)), 4)
									r85(string.unpack("<I4", string.pack("<f", r1_18.Y.Scale)), 4)
									r39_1 = 168
								end
							elseif r39_1 <= 56 then
								if r39_1 <= 53 then
									if r39_1 <= 52 then
										r24[1603954080] = r29
										r24[1016180824] = r26
										r24[3217389557] = r29
										r24[3376750835] = r28
										r24[3993123708] = r29
										r24[3786823356] = r29
										r24[2592794980] = r28
										r24[90354506] = r29
										r24[1225365158] = r29
										r24[3831140942] = r29
										r24[385667521] = r29
										r24[219562490] = r29
										local r2_18 = r30
										local r1_19 = r32
										for r13_2 in getfenv(), nil, nil do
											local r17_1 = type(r13_2)
											if r7("string", r17_1) and #r13_2 < 20 then
												r2_18 += r24[r74(r13_2)] or 0
												r1_19 += 1
												if not (r1_19 > 50) then
													continue
												end
											else
												continue
											end
											break
										end
										r39_1 = r2_18 >= r29 and 43 or 86
									else
										r31()
										r39_1 = 60
									end
								elseif r39_1 <= 54 then
									local r2_19 = r18[2]
									local r3_34 = r18[4]
									local r1_20 = r18[5] + r2_19
									local r2_20 = r2_19 <= 0
									local r4_10 = not r2_20
									local r5_11 = r1_20 >= r3_34
									local r3_35 = r1_20 <= r3_34
									r5_11 = r2_20 and r5_11
									r5_11 = r5_11 or r4_10 and r3_35
									r18[5] = r1_20
									if r5_11 then
										r39_1 = 164
										r82 = r1_20
									else
										r39_1 = 154
									end
								elseif r39_1 <= 55 then
									r83(r87)
									r39_1 = 117
								else
									r18 = r18[3]
									if r81 < 256 then
										r39_1 = 144
									else
										r39_1 = 105
										r28 = r81
									end
								end
							elseif r39_1 <= 59 then
								if r39_1 <= 57 then
									r83(r30)
									r39_1 = not r7(typeof(r32), "Random") and 112
									r30 = 39
									r39_1 = r39_1 or 75
								elseif r39_1 <= 58 then
									r31()
									r39_1 = 113
								else
									r83(r30)
									local r1_21 = r37.WaitForChild
									r71(r1_21, "WaitForChild")
									r79(r1_21, nil)
									local r3_36 = tostring(1795597983)
									r48.Name = r3_36
									local r3_37 = r1_21(r37, r3_36)
									r39_1 = not r7(r48, r3_37) and 25
									r30 = 186
									r39_1 = r39_1 or 115
								end
							elseif r39_1 <= 60 then
								r83(r32)
								r71(r29.IsA, "IsA")
								r79(r29.IsA)
								r32 = r29.Name
								r30 = r29.Value
								r26 = r29.EnumType
								r39_1 = not r7(type(r32), "string") and 104
								r28 = 166
								r39_1 = r39_1 or 24
							elseif r39_1 <= 61 then
								r71(r35, r90)
								r71(string.gmatch, "gmatch")
								r71(string.format, "format")
								r71(string.match, "match")
								r71(string.find, "find")
								r71(string.char, "char")
								r71(string.byte, "byte")
								r71(string.gsub, "gsub")
								r71(string.sub, "sub")
								r71(string.rep, "rep")
								r35 = string.unpack
								r39_1 = 82
							else
								r26 = bit32.band(r26 + 1, 255)
								r28 = bit32.band(r28 + r24[r26], 255)
								local r3_38 = r24[r26]
								r24[r26] = r24[r28]
								r24[r28] = r3_38
								r25[r82] = r24[bit32.band(r24[r26] + r24[r28], 255)]
								r39_1 = 166
							end
						elseif r39_1 <= 72 then
							if r39_1 <= 67 then
								if r39_1 <= 64 then
									if r39_1 <= 63 then
										r32 = type(r29) ~= "string"
										r39_1 = 12
									else
										local r3_39 = type(({
											64600,
											1946669050,
											2726156711,
											2097604273,
											1363168997,
											295807652,
											3255500999,
											3948687574,
											1269346499,
										})[r29])
										r39_1 = not r7("number", r3_39) and 97 or 108
									end
								elseif r39_1 <= 65 then
									r39_1 = 130
									r25 = 256
								elseif r39_1 <= 66 then
									local r3_40 = r18[2]
									local r4_11 = r18[5]
									local r2_21 = r18[1] + r3_40
									local r3_41 = r3_40 <= 0
									local r5_12 = not r3_41
									local r6_13 = r2_21 >= r4_11
									local r4_12 = r2_21 <= r4_11
									r6_13 = r3_41 and r6_13
									r4_12 = r5_12 and r4_12
									r4_12 = r6_13 or r4_12
									r18[1] = r2_21
									if r4_12 then
										r39_1 = 106
										r24 = r2_21
									else
										r39_1 = 126
									end
								else
									r83(r26[r28])
									r83(r26[7])
									r83(r26[44])
									r83(r29[11])
									r83(r26[23])
									r83(r26[73])
									r83(r29[12])
									r83(r26[9])
									r83(r26[30])
									r83(r26[55])
									r83(r26[51])
									r39_1 = 33
								end
							elseif r39_1 <= 69 then
								if r39_1 <= 68 then
									r83(r29)
									r29 = Enum
									r39_1 = not r7(type(r29), "userdata") and 37
									r32 = 250
									r39_1 = r39_1 or 36
								else
									r26 = r32[r26]
									r28 = r32.spawn
									r24 = r32.defer
									r25 = r32.delay
									local r6_14 = Vector3
									r82 = Random
									r83 = function(s23)
										local s1 = 1
										while not (s1 <= 0) do
											r68 += 1
											r70[r68] = s23 % 256
											s1 = 0
										end
									end
									r85 = function(s23, s24)
										local s9 = 4
										local s6 = nil
										while true do
											if s9 <= 1 then
												if s9 <= 0 then
													local s2 = s23 % 256
													s23 = (s23 - s2) / 256
													r68 += 1
													r70[r68] = s2
													s9 = 2
												else
													s6 = s6[4]
													s9 = 3
												end
												continue
											end
											if s9 <= 2 then
												local s3 = s6[3]
												local s4 = s6[2]
												local s2_1 = s6[1] + s3
												local s3_1 = s3 <= 0
												local s5 = not s3_1
												local s7 = s2_1 >= s4
												local s4_1 = s2_1 <= s4
												s3_1 = s3_1 and s7
												s3_1 = s3_1 or s5 and s4_1
												s6[1] = s2_1
												if s3_1 then
													s9 = 0
													s24 = s2_1
												else
													s9 = 1
												end
												continue
											end
											if not (s9 <= 3) then
												s9 = 2
												s6 = { 0, s24 + 0, 1, s6, nil }
												continue
											end
											break
										end
									end
									r9 = loadstring
									r38 = assert(debug, "The debug library is required on Luau platforms. Please open a support ticket.")
									r86 = r38.info
									r87 = r38.traceback
									local r101_1 = {}
									r31 = function()
										local s4 = 2
										while true do
											if s4 <= 0 then
												LPH_CRASH()
											else
												if s4 <= 1 then
													break
												end
												s4 = 0
											end
										end
									end
									r7 = function(s25, s26)
										local s1 = 7
										local s2 = nil
										while true do
											if s1 <= 4 then
												if s1 <= 1 then
													if s1 <= 0 then
														return s25
													end
													return false
												end
												if s1 <= 2 then
													s25 = s26 == nil
													s1 = 5
												elseif s1 <= 3 then
													local s3_1 = not r69[not s26]
													if s3_1 then
														s1 = 2
													else
														s1 = 5
														s25 = s3_1
													end
												else
													r101_1[s25] = true
													local s4 = r101_1[s26]
													r101_1[s25] = nil
													s1 = 0
													s25 = s4
												end
											else
												if s1 <= 6 then
													if s1 <= 5 then
														s1 = s25 and 8 or 1
													else
														s2 = s25 == nil
														s1 = 9
													end
													continue
												end
												if s1 <= 7 then
													local s3 = not r69[not s25]
													if s3 then
														s1 = 6
													else
														s1 = 9
														s2 = s3
													end
													continue
												end
												if s1 <= 8 then
													break
												end
												s1 = s2 and 3 or 4
											end
										end
										return true
									end
									r71 = function()
									end
									r73 = r6_14.new
									local r88_1 = function(s27)
										local s2 = 6
										while true do
											if not (s2 <= 3) then
												if s2 <= 5 then
													if s2 <= 4 then
														r31()
														s2 = 2
													else
														pcall(setmetatable, s27, nil)
														s2 = 0
													end
												elseif s2 <= 6 then
													s2 = not r69[not s27] and 1 or 3
												else
													r31()
													s2 = 5
												end
												continue
											end
											if not (s2 <= 1) then
												if s2 <= 2 then
													local s26 = getmetatable(s27)
													s2 = not r7(nil, s26) and 7 or 5
												else
													local s26_1 = type(s27)
													s2 = not r7("table", s26_1) and 4 or 2
												end
												continue
											end
											if not (s2 <= 0) then
												r31()
												s2 = 3
												continue
											end
											break
										end
									end
									r74 = function(s26)
										local s9 = 7
										local s7 = nil
										local s24 = nil
										local s10 = nil
										while true do
											if not (s9 <= 3) then
												if s9 <= 5 then
													if s9 <= 4 then
														s26 = bit32.bxor(s26, 1568391648)
														s9 = 2
													else
														s7 = s7[5]
														s9 = 4
													end
												elseif s9 <= 6 then
													s26 = s26 * 16777619 % 4294967296
													s9 = 3
												else
													s24 = { string.byte(s26, 1, -1) }
													s9 = 3
													s26 = 2166136261
													s7 = { nil, 0, 1, #s24 + 0, s7 }
												end
												continue
											end
											if s9 <= 1 then
												if s9 <= 0 then
													s26 = bit32.bxor(s26, s24[s10])
													s9 = s26 < 134217728 and 6 or 1
												else
													local s2 = s26 % 65536
													s26 = (((s26 - s2) / 65536 * 403 + s2 * 256) * 65536 + s2 * 403) % 4294967296
													s9 = 3
												end
												continue
											end
											if not (s9 <= 2) then
												local s4 = s7[3]
												local s5 = s7[4]
												local s3 = s7[2] + s4
												local s4_1 = s4 <= 0
												local s6 = not s4_1
												local s11 = s3 >= s5
												local s5_1 = s3 <= s5
												s11 = s4_1 and s11
												s11 = s11 or s6 and s5_1
												s7[2] = s3
												if s11 then
													s9 = 0
													s10 = s3
												else
													s9 = 5
												end
												continue
											end
											break
										end
										return s26
									end
									r39_1 = 163
								end
							elseif r39_1 <= 70 then
								local r3_42 = r18[5]
								local r4_13 = r18[1]
								local r2_22 = r18[2] + r3_42
								local r3_43 = r3_42 <= 0
								local r6_15 = not r3_43
								local r12_3 = r2_22 >= r4_13
								local r4_14 = r2_22 <= r4_13
								r12_3 = r3_43 and r12_3
								r12_3 = r12_3 or r6_15 and r4_14
								r18[2] = r2_22
								if r12_3 then
									r39_1 = 127
									r28 = r2_22
								else
									r39_1 = 56
								end
							elseif r39_1 <= 71 then
								exitTo = 8
								break
							else
								local r1_22 = r29:GetService(nil --[[ constant not decoded ]])
								r32(r1_22, nil --[[ constant not decoded ]])
								r39_1 = not r7(r29, r1_22.Parent) and 128
								r30 = 0
								if r39_1 then
									r32 = r1_22
								else
									r39_1 = 28
									r32 = r1_22
								end
							end
						elseif r39_1 <= 77 then
							if r39_1 <= 74 then
								if r39_1 <= 73 then
									r39_1 = r32 and 161 or 9
								else
									exitTo = 7
									break
								end
							else
								exitTo = 6
								break
							end
						else
							exitTo = 5
							break
						end
					else
						if r39_1 <= 125 then
							if r39_1 <= 114 then
								if r39_1 <= 109 then
									if r39_1 <= 106 then
										if r39_1 <= 105 then
											local r15_2 = { -1, 1, r18, nil, r28 - 1 + 0 }
											r39_1 = 66
											r28 = 0
											r18 = r15_2
											continue
										else
											exitTo = 4
											break
										end
									else
										exitTo = 3
										break
									end
								else
									exitTo = 2
									break
								end
							else
								exitTo = 1
								break
							end
						end
						break
					end
				end
				if exitTo == 1 then
					error("devirt: unexplored successor 92:1581")
				end
				if exitTo == 2 then
					error("devirt: unexplored successor 92:2463")
				end
				if exitTo == 3 then
					error("devirt: unexplored successor 92:452")
				end
				if exitTo == 4 then
					error("devirt: unexplored successor 92:347")
				end
				if exitTo == 5 then
					error("devirt: unexplored successor 92:4047")
				end
				if exitTo == 6 then
					error("devirt: unexplored successor 92:1092")
				end
				if exitTo == 7 then
					r85(r24(r25, string.pack(">f", r28.X.Scale)), 4)
					r85(string.unpack("<I4", string.pack(">f", r28.Y.Scale)), 4)
					r26:GetTangentOnCurve(0.1428571492433548)
					error("devirt: unexplored successor 92:30")
				end
				if exitTo == 8 then
					r71(r87, r35)
					r71(r9)
					error("devirt: value <luasym.LuaFunc object at 0x7f1bfe968e80> in an expression (at 92:563)")
				end
				if exitTo == 9 then
					return ...
				end
				if exitTo ~= 10 then
					error("devirt: unexplored successor 92:1545")
				end
				r19_1 = r34(r10, r35, table.unpack(t1166_4639_1, 1, t1166_4639_1.n))
			end
			local t2871_2613_1 = table.pack(r34(r33(0.125, 8, 0.5, 7), r33(0, 7, 0, 2), r33(0.125, -7, 0, -4)))
			r25[1] = r9
			r25[2] = r19_1
			do
				local values = table.pack(table.unpack(t2871_2613_1, 1, t2871_2613_1.n))
				table.move(values, 1, values.n, 3, r25)
			end
			r28(r24, r25)
			r16 = r26:GetLength()
			r85(string.unpack("<I4", string.pack(">f", r16)), 4)
			r39 = 7
		else
			if r39 <= 125 then
				if r39 <= 114 then
					if r39 <= 109 then
						if r39 <= 106 then
							if r39 <= 105 then
								local r15 = { -1, 1, r18, nil, r28 - 1 + 0 }
								r39 = 66
								r28 = 0
								r18 = r15
								continue
							end
							error("devirt: unexplored successor 92:347")
						end
						error("devirt: unexplored successor 92:452")
					end
					error("devirt: unexplored successor 92:2463")
				end
				error("devirt: unexplored successor 92:1581")
			end
			break
		end
	end
	error("devirt: unexplored successor 92:1545")
	-- stats {'functions': 15, 'errors': 17, 'fallbacks': 0}, 2 constant requests
end

-- ==================== inner VM proto pid 2 ====================
do
-- lift stats {'functions': 1, 'errors': 0, 'fallbacks': 0}, 0 constant requests
end

-- ==================== inner VM proto pid 3 ====================
do
local r2 = 1
while true do
	if r2 <= 5 then
		if r2 <= 2 then
			if r2 <= 0 then
				upv6()
				r2 = not upv7(upv1) and 10 or 9
			elseif r2 <= 1 then
				r2 = r20 == 19998 and 2 or 6
			else
				upv1()
				upv2 = (589117 * upv2 + 2378429) % 268435456
				upv2 = (66839 * upv2 + 229786151) % 268435456
				r20 = (130719 * upv2 + 122802009) % 268435456
				r2 = 5
			end
			continue
		end
		if r2 <= 3 then
			return
		end
		if r2 <= 4 then
			upv2 = (688203 * upv2 + 118931769) % 268435456
			return
		end
		upv2 = r20
		upv2 = (419619 * upv2 + 117343389) % 268435456
		upv2 = (872715 * upv2 + 13360195) % 268435456
		upv2 = (822349 * upv2 + 113397669) % 268435456
		return
	else
		if r2 <= 8 then
			if r2 <= 6 then
				upv3(r20 + 1)
				r2 = r20 == 19997 and 7 or 8
			elseif r2 <= 7 then
				r2 = not upv4(upv1, upv5) and 4 or 0
			else
				upv2 = (192259 * upv2 + 31651419) % 268435456
				upv2 = (419795 * upv2 + 252357405) % 268435456
				r2 = 3
			end
			continue
		end
		if r2 <= 9 then
			r2 = upv4(upv8, upv9) and 11 or 8
			continue
		end
		if r2 <= 10 then
			break
		end
		upv2 = (595565 * upv2 + 57319161) % 268435456
		upv2 = (571301 * upv2 + 114623903) % 268435456
		r2 = 8
	end
end
upv2 = (427083 * upv2 + 79984983) % 268435456
-- lift stats {'functions': 1, 'errors': 0, 'fallbacks': 0}, 0 constant requests
end

-- ==================== inner VM proto pid 4 ====================
do
local r2 = 0
local r4 = nil
local r6 = nil
while true do
	if r2 <= 0 then
		upv1 = (26081 * upv1 + 223621093) % 268435456
		upv1 = (682873 * upv1 + 209091935) % 268435456
		r4 = 298313 * upv1
		r2 = 2
		r6 = 226538949
		continue
	end
	if not (r2 <= 1) then
		upv1 = (r4 + r6) % 268435456
		upv1 = (561993 * upv1 + 31883483) % 268435456
		upv1 = (677843 * upv1 + 124093755) % 268435456
		r2 = 1
		continue
	end
	break
end
-- lift stats {'functions': 1, 'errors': 0, 'fallbacks': 0}, 0 constant requests
end

-- ==================== inner VM proto pid 5 ====================
do
local r2 = 0
while r2 <= 0 do
	upv1 = (463545 * upv1 + 240105855) % 268435456
	upv1 = (934249 * upv1 + 259360465) % 268435456
	r2 = 1
end
-- lift stats {'functions': 1, 'errors': 0, 'fallbacks': 0}, 0 constant requests
end

-- ==================== inner VM proto pid 6 ====================
do
local r1 = 6
local r3 = nil
while true do
	if not (r1 <= 2) then
		if r1 <= 4 then
			if r1 <= 3 then
				upv2()
				upv3 = (1015393 * upv3 + 60238601) % 268435456
				upv3 = (929955 * upv3 + 92758009) % 268435456
				upv3 = (229845 * upv3 + 161513501) % 268435456
				r3 = 902251 * upv3
				r1 = 1
			else
				upv3 = (100535 * upv3 + 40799149) % 268435456
				upv3 = (984263 * upv3 + 103450543) % 268435456
				upv5()
				r1 = 0
			end
		elseif r1 <= 5 then
			r1 = upv1 == 2498 and 2 or 4
		else
			upv1 += 1
			r1 = upv1 == 2499 and 3 or 5
		end
		continue
	end
	if r1 <= 0 then
		return
	end
	if r1 <= 1 then
		break
	end
	upv4()
	r1 = 4
end
upv3 = (r3 + 74106533) % 268435456
upv3 = (25553 * upv3 + 184620735) % 268435456
upv3 = (771933 * upv3 + 134984835) % 268435456
upv3 = (567633 * upv3 + 133361829) % 268435456
-- lift stats {'functions': 1, 'errors': 0, 'fallbacks': 0}, 0 constant requests
end

-- ==================== inner VM proto pid 7 ====================
do
local r9 = 4
local r6 = nil
while true do
	if r9 <= 1 then
		if r9 <= 0 then
			local r2 = r23 % 256
			r23 = (r23 - r2) / 256
			upv1 += 1
			upv2[upv1] = r2
			r9 = 2
		else
			r6 = r6[4]
			r9 = 3
		end
		continue
	end
	if r9 <= 2 then
		local r3 = r6[3]
		local r4 = r6[2]
		local r2_1 = r6[1] + r3
		local r3_1 = r3 <= 0
		local r5 = not r3_1
		local r7 = r2_1 >= r4
		local r4_1 = r2_1 <= r4
		r3_1 = r3_1 and r7
		r3_1 = r3_1 or r5 and r4_1
		r6[1] = r2_1
		if r3_1 then
			r9 = 0
			r24 = r2_1
		else
			r9 = 1
		end
		continue
	end
	if not (r9 <= 3) then
		r9 = 2
		r6 = { 0, r24 + 0, 1, r6, nil }
		continue
	end
	break
end
-- lift stats {'functions': 1, 'errors': 0, 'fallbacks': 0}, 0 constant requests
end

-- ==================== inner VM proto pid 8 ====================
do
local r2 = 0
while r2 <= 0 do
	coroutine.yield(upv1)
	coroutine.yield(upv2)
	r2 = 1
end
-- lift stats {'functions': 1, 'errors': 0, 'fallbacks': 0}, 0 constant requests
end

-- ==================== inner VM proto pid 9 ====================
do
local r1 = 7
local r2 = nil
while true do
	if r1 <= 4 then
		if r1 <= 1 then
			if r1 <= 0 then
				return r25
			end
			return false
		end
		if r1 <= 2 then
			r25 = r26 == nil
			r1 = 5
		elseif r1 <= 3 then
			local r3_1 = not upv2[not r26]
			if r3_1 then
				r1 = 2
			else
				r1 = 5
				r25 = r3_1
			end
		else
			upv1[r25] = true
			local r4 = upv1[r26]
			upv1[r25] = nil
			r1 = 0
			r25 = r4
		end
	else
		if r1 <= 6 then
			if r1 <= 5 then
				r1 = r25 and 8 or 1
			else
				r2 = r25 == nil
				r1 = 9
			end
			continue
		end
		if r1 <= 7 then
			local r3 = not upv2[not r25]
			if r3 then
				r1 = 6
			else
				r1 = 9
				r2 = r3
			end
			continue
		end
		if r1 <= 8 then
			break
		end
		r1 = r2 and 3 or 4
	end
end
return true
-- lift stats {'functions': 1, 'errors': 0, 'fallbacks': 0}, 0 constant requests
end

-- ==================== inner VM proto pid 10 ====================
do
local r1 = 1
while not (r1 <= 0) do
	upv1 += 1
	upv2[upv1] = r23 % 256
	r1 = 0
end
-- lift stats {'functions': 1, 'errors': 0, 'fallbacks': 0}, 0 constant requests
end

-- ==================== inner VM proto pid 11 ====================
do
local r2 = 1
while not (r2 <= 0) do
	upv1 = coroutine.running()
	r2 = 0
end
-- lift stats {'functions': 1, 'errors': 0, 'fallbacks': 0}, 0 constant requests
end

-- ==================== inner VM proto pid 12 ====================
do
local r4 = 0
while r4 <= 0 do
	coroutine.yield()
	r4 = 1
end
-- lift stats {'functions': 1, 'errors': 0, 'fallbacks': 0}, 0 constant requests
end

-- ==================== inner VM proto pid 13 ====================
do
-- lift stats {'functions': 1, 'errors': 0, 'fallbacks': 0}, 0 constant requests
end

-- ==================== inner VM proto pid 14 ====================
do
local r2 = 1
while not (r2 <= 0) do
	for r33 in next, r30, nil do
		r31[upv1(r33)] = nil
	end
	for r33_1 in next, r31, nil do
		upv2()
	end
	r2 = 0
end
-- lift stats {'functions': 1, 'errors': 0, 'fallbacks': 0}, 0 constant requests
end

-- ==================== inner VM proto pid 15 ====================
do
local r9 = 7
local r7 = nil
local r24 = nil
local r10 = nil
while true do
	if not (r9 <= 3) then
		if r9 <= 5 then
			if r9 <= 4 then
				r26 = bit32.bxor(r26, 1568391648)
				r9 = 2
			else
				r7 = r7[5]
				r9 = 4
			end
		elseif r9 <= 6 then
			r26 = r26 * 16777619 % 4294967296
			r9 = 3
		else
			r24 = { string.byte(r26, 1, -1) }
			r9 = 3
			r26 = 2166136261
			r7 = { nil, 0, 1, #r24 + 0, r7 }
		end
		continue
	end
	if r9 <= 1 then
		if r9 <= 0 then
			r26 = bit32.bxor(r26, r24[r10])
			r9 = r26 < 134217728 and 6 or 1
		else
			local r2 = r26 % 65536
			r26 = (((r26 - r2) / 65536 * 403 + r2 * 256) * 65536 + r2 * 403) % 4294967296
			r9 = 3
		end
		continue
	end
	if not (r9 <= 2) then
		local r4 = r7[3]
		local r5 = r7[4]
		local r3 = r7[2] + r4
		local r4_1 = r4 <= 0
		local r6 = not r4_1
		local r11 = r3 >= r5
		local r5_1 = r3 <= r5
		r11 = r4_1 and r11
		r11 = r11 or r6 and r5_1
		r7[2] = r3
		if r11 then
			r9 = 0
			r10 = r3
		else
			r9 = 5
		end
		continue
	end
	break
end
return r26
-- lift stats {'functions': 1, 'errors': 0, 'fallbacks': 0}, 0 constant requests
end

-- ==================== inner VM proto pid 16 ====================
do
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
-- lift stats {'functions': 2, 'errors': 0, 'fallbacks': 0}, 0 constant requests
end

-- ==================== inner VM proto pid 17 ====================
do
local r2 = 1
while not (r2 <= 0) do
	upv1.Parent = upv2
	r2 = 0
end
-- lift stats {'functions': 1, 'errors': 0, 'fallbacks': 0}, 0 constant requests
end

-- ==================== inner VM proto pid 18 ====================
do
local r15 = nil
local r16 = 11
local r28 = nil
local r29 = nil
local r7 = nil
local r9 = nil
local r25 = nil
local r2 = nil
while true do
	if not (r16 <= 14) then
		if r16 <= 22 then
			if r16 <= 18 then
				if r16 <= 16 then
					if r16 <= 15 then
						upv1()
						r16 = 12
					else
						upv1()
						r16 = 1
					end
				elseif r16 <= 17 then
					upv1()
					r16 = 5
				else
					upv1()
					r16 = 3
				end
			elseif r16 <= 20 then
				if r16 <= 19 then
					upv1()
					r16 = 21
				else
					upv1()
					r16 = 27
				end
			elseif r16 <= 21 then
				r16 = not r15 and 23 or 0
			else
				upv1()
				r16 = 6
			end
		elseif r16 <= 26 then
			if r16 <= 24 then
				if r16 <= 23 then
					upv1()
					r16 = 0
				else
					r16 = not r31 and 17 or 5
				end
			elseif r16 <= 25 then
				r16 = not upv2(r9, r25) and 18 or 3
			else
				local r10 = string.sub(r31, r7 + 1, r9 - 1)
				r7 = string.char(string.byte(r31, r7 + 1, r9 - 1))
				string.gsub(r31, ":(%d+)[:\r\n]", function(arg1)
					r15 = arg1
				end)
				r16 = not r28 and 30
				if r16 then
					r31 = r10
				else
					r16 = 4
					r31 = r10
				end
			end
		elseif r16 <= 28 then
			if r16 <= 27 then
				r16 = not upv2(r7, r15) and 7 or 25
			else
				upv1()
				r16 = 24
			end
		elseif r16 <= 29 then
			r16 = not upv2(r28, r31) and 14 or 8
		else
			upv1()
			r16 = 4
		end
		continue
	end
	if r16 <= 6 then
		if r16 <= 2 then
			if r16 <= 0 then
				local r5_1 = r7 + 0
				r25 = r29 + 0
				r2 = r31 + 0
				r16 = not upv2(r28, r29) and 22
				if r16 then
					r28 = r5_1
				else
					r16 = 6
					r28 = r5_1
				end
			elseif r16 <= 1 then
				r16 = not upv2(r2, r28) and 10 or 29
			else
				upv1()
				r16 = 9
			end
		elseif r16 <= 4 then
			if r16 <= 3 then
				r16 = not upv2(r25, r2) and 16 or 1
			else
				r16 = not r29 and 28 or 24
			end
		elseif r16 <= 5 then
			r9 = r28 + 0
			r16 = not r7 and 19 or 21
		else
			r16 = not upv2(r29, r31) and 2 or 9
		end
		continue
	end
	if not (r16 <= 10) then
		if r16 <= 12 then
			if r16 <= 11 then
				r28 = string.match(r31, ":(%d+)[:\r\n]")
				r15 = nil
				r29 = string.gmatch(r31, ":(%d+)[:\r\n]")()
				r7, r9 = string.find(r31, ":(%d+)[:\r\n]")
				r16 = not r7 and 15 or 12
			else
				r16 = not r9 and 13 or 26
			end
		elseif r16 <= 13 then
			upv1()
			r16 = 26
		else
			upv1()
			r16 = 8
		end
		continue
	end
	if not (r16 <= 8) then
		if r16 <= 9 then
			local r8 = r15 + 0
			r16 = not upv2(r31, r7) and 20
			if r16 then
				r31 = r8
			else
				r16 = 27
				r31 = r8
			end
		else
			upv1()
			r16 = 29
		end
		continue
	end
	if r16 <= 7 then
		upv1()
		r16 = 25
		continue
	end
	break
end
return r9
-- lift stats {'functions': 2, 'errors': 0, 'fallbacks': 0}, 0 constant requests
end

-- ==================== inner VM proto pid 19 ====================
do
upv1 = arg1
-- lift stats {'functions': 1, 'errors': 0, 'fallbacks': 0}, 0 constant requests
end

-- ==================== inner VM proto pid 20 ====================
do
local r2 = 6
while true do
	if not (r2 <= 3) then
		if r2 <= 5 then
			if r2 <= 4 then
				upv1()
				r2 = 2
			else
				pcall(setmetatable, r27, nil)
				r2 = 0
			end
		elseif r2 <= 6 then
			r2 = not upv2[not r27] and 1 or 3
		else
			upv1()
			r2 = 5
		end
		continue
	end
	if not (r2 <= 1) then
		if r2 <= 2 then
			local r26 = getmetatable(r27)
			r2 = not upv3(nil, r26) and 7 or 5
		else
			local r26_1 = type(r27)
			r2 = not upv3("table", r26_1) and 4 or 2
		end
		continue
	end
	if not (r2 <= 0) then
		upv1()
		r2 = 3
		continue
	end
	break
end
-- lift stats {'functions': 1, 'errors': 0, 'fallbacks': 0}, 0 constant requests
end

-- ==================== inner VM proto pid 21 ====================
do
local r2 = 1
while not (r2 <= 0) do
	upv1 = true
	r2 = 0
end
-- lift stats {'functions': 1, 'errors': 0, 'fallbacks': 0}, 0 constant requests
end
