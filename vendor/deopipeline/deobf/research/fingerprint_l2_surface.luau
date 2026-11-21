-- Environment fingerprint for the luraph2 (Luraph v14.7) service+Enum probe
-- surface. Reproduces the exact ptrace walk (see results/luraph2/trace_raw.txt,
-- ptrace lines 244-339). Run through deob.py offline and read the print()
-- lines; compare against documented Roblox semantics.
-- Ground truth used (public Roblox API documentation / API dump):
--   * typeof(Enum) == "Enums"; typeof(<enum type>) == "Enum";
--     typeof(<enum item>) == "EnumItem"
--   * item.EnumType is the enum-type object itself (identity: ==
--     Enum.NormalId is true)
--   * FromName/FromValue/dot-index return the SAME item object per name
--   * EnumItem members: Name (string), Value (number), EnumType, IsA
--   * EnumItem:IsA("EnumItem") is true; :IsA(<anything else>) is false
--   * NormalId values: Top=0, Back=1, Front=2, Left=3, Bottom=4, Right=5
--   * RunService:Is* are METHODS (API dump); GetService returns the same
--     object per name; tostring(item) == "Enum.NormalId.Top" style

local function show(label, ...)
        local r = table.pack(...)
        local parts = {}
        for i = 1, r.n do
                local v = r[i]
                local s = tostring(v)
                if type(v) == "table" or type(v) == "function" or type(v) == "thread" then
                        s = type(v) .. ":" .. s
                elseif type(v) == "userdata" then
                        s = "userdata(" .. typeof(v) .. "):" .. s
                end
                parts[i] = s
        end
        print(label .. " = " .. table.concat(parts, " | "))
end

-- ================= RunService surface =================
local rs = game:GetService("RunService")
show("rs.getservice.identity", rs == game:GetService("RunService"))
show("rs.typeof", typeof(rs), type(rs))
show("rs.name", rs.Name, rs.ClassName)
show("rs.tostring", tostring(rs))
show("rs.parent.isgame", rs.Parent == game, rs.Parent == nil)
local m1 = rs.IsServer
local m2 = rs.IsServer
show("rs.method.identity", m1 == m2, rawequal(m1, m2))
show("rs.method.type", type(m1), typeof(m1))
show("rs.isserver", rs:IsServer())
show("rs.isclient", rs:IsClient())
show("rs.isstudio", rs:IsStudio())
show("rs.isrunning", rs:IsRunning())
show("rs.isrunmode", rs:IsRunMode())
show("rs.isedit", rs:IsEdit())
show("rs.method.fenv", getfenv(m1) == getfenv(0))

-- ================= Enum surface (exact walk order) =================
show("enum.typeof-root", typeof(Enum))
local nid = Enum.NormalId
show("nid.typeof", typeof(nid), type(nid))
show("nid.tostring", tostring(nid))
show("nid.dot-eq-root", nid == Enum.NormalId)
show("nid.fromname.fn-identity", nid.FromName == nid.FromName, type(nid.FromName))
show("nid.fromvalue.fn-identity", nid.FromValue == nid.FromValue)

local back = nid:FromName("Back")
show("back.typeof", typeof(back), type(back))
show("back.enumtype.identity", back.EnumType == nid, back.EnumType == Enum.NormalId)
show("back.fields", back.Name, back.Value, tostring(back))
show("back.dot-identity", back == Enum.NormalId.Back)
show("back.fromvalue-identity", nid:FromValue(1) == back, nid:FromValue(1) == Enum.NormalId.Back)
show("back.fromname-identity", nid:FromName("Back") == back)

local top = Enum.NormalId.Top
show("top.typeof", typeof(top))
show("top.fields", top.Name, top.Value, tostring(top))
show("top.enumtype.identity", top.EnumType == nid)
show("top.fromvalue", nid:FromValue(0) == top, nid:FromValue(0).Name, nid:FromValue(0).Value)
show("top.isa.enumitem", top:IsA("EnumItem"))
show("top.isa.ownname", top:IsA("NormalId"))
show("top.isa.other", top:IsA("Instance"))
show("top.isa.fn-identity", top.IsA == top.IsA, top.IsA == back.IsA)

local bottom = Enum.NormalId.Bottom
show("bottom.enumtype.identity", bottom.EnumType == nid)
show("bottom.fromvalue-identity", nid:FromValue(4) == bottom)

show("nid.getenumitems.fn", type(nid.GetEnumItems), nid.GetEnumItems == nid.GetEnumItems)
local items = nid:GetEnumItems()
show("nid.getenumitems.count", #items, items[1].Name, items[1].Value, items[6].Name, items[6].Value)
show("nid.getenumitems.identity", items[1] == top or items[1] == nil, items[1] == Enum.NormalId.Top)
show("nid.fromname.bad", tostring(nid:FromName("Nope")))
show("nid.fromvalue.bad", tostring(nid:FromValue(999)))

-- cross-enum-type facts
local mat = Enum.Material
show("mat.shared-fromname", nid.FromName == mat.FromName)
show("mat.identity", mat ~= nid, mat == Enum.Material)
show("mat.item.enumtype", mat.Plastic.EnumType == mat)

-- getfenv view (the VM reads globals through getfenv too)
local ge = getfenv()
show("genv.enum.identity", ge.Enum == Enum, ge.Enum.NormalId == nid)

-- ================= typeof on real userdata seen in the walk =================
local u = UDim2.new(0, 5, 0, 5)
show("udim2.typeof", typeof(u), type(u))
local buf = buffer.create(8)
show("buffer.typeof", typeof(buf), type(buf))
show("buffer.roundtrip", (function()
        buffer.writeu8(buf, 0, 42)
        return buffer.readu8(buf, 0)
end)())
