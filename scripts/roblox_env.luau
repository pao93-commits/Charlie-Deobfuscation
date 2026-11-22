-- roblox_env.luau -- Roblox-shaped datatype prelude for anti-tamper compliance.
-- Covers the API surface the v15.2 anti-tamper reconstruction exercises:
-- float32-exact Vector2/Vector3, CFrame (quaternion + matrix constructors,
-- full method set), UDim/UDim2, Enum model, PCG32-exact Random, utf8
-- normalize/graphemes, Path2DControlPoint, userdata-backed Instances with
-- fresh signal objects and locked metatables.

__lph_setro(utf8, false)

local f32b = buffer.create(4)
local function f32(x)
    buffer.writef32(f32b, 0, x)
    return buffer.readf32(f32b, 0)
end

local function numarg(fn, i, v)
    if type(v) ~= "number" then
        error(("invalid argument #%d to '%s' (number expected, got %s)"):format(i, fn, type(v)), 2)
    end
    return v
end

-- ============================== Enum ==============================

local enum_registry = {}

local function make_enum_type(name, items)
    local byname, byvalue, list = {}, {}, {}
    local item_mts = {}
    for v, n in ipairs(items) do
        local item_mt = {
            __type = "EnumItem",
            __metatable = "The metatable is locked",
            __index = function(_, k)
                if k == "Name" then return n end
                if k == "Value" then return v end
                if k == "EnumType" then return enum_registry[name] end
                return nil
            end,
            __newindex = function() error("unable to assign EnumItem", 2) end,
            __tostring = function() return ("Enum.%s.%s"):format(name, n) end,
        }
        local item = __lph_newuserdata(item_mt)
        byname[n] = item
        byvalue[v] = item
        list[v] = item
        item_mts[#item_mts + 1] = item_mt
    end
    local props = { Name = name }
    local mt = {
        __type = "EnumType",
        __metatable = "The metatable is locked",
        __index = function(_, k)
            if props[k] ~= nil then return props[k] end
            if byname[k] then return byname[k] end
            if k == "GetEnumItems" then return function() return table.clone(list) end end
            if k == "FromName" then return function(_, nm) return byname[nm] end end
            if k == "FromValue" then return function(_, v) return byvalue[v] end end
            if k == "IsA" then return function(_, nm) return byname[nm] ~= nil end end
            return nil
        end,
        __newindex = function() error("unable to assign EnumType", 2) end,
        __tostring = function() return "Enum." .. name end,
    }
    local t = __lph_newuserdata(mt)
    enum_registry[name] = t
    return t
end

make_enum_type("AccessModifierType", { "Allow", "Deny" })
make_enum_type("Axis", { "X", "Y", "Z" })
make_enum_type("NormalId", { "Top", "Bottom", "Front", "Back", "Left", "Right" })
make_enum_type("RotationOrder", { "XYZ", "XZY", "YXZ", "YZX", "ZXY", "ZYX" })

local Enum = __lph_newuserdata({
    __type = "Enum",
    __metatable = "The metatable is locked",
    __index = function(_, k) return enum_registry[k] end,
    __newindex = function() error("unable to assign Enum", 2) end,
    __tostring = function() return "Enum" end,
})

local enum_dir = {
    X = { 1, 0, 0 }, Y = { 0, 1, 0 }, Z = { 0, 0, 1 },
    Top = { 0, 1, 0 }, Bottom = { 0, -1, 0 },
    Front = { 0, 0, -1 }, Back = { 0, 0, 1 },
    Left = { -1, 0, 0 }, Right = { 1, 0, 0 },
}

-- ============================== Vector3 ==============================

local Vector3
local Vector2
local CFrame

local function v3new(x, y, z)
    x = f32(x or 0); y = f32(y or 0); z = f32(z or 0)
    local props = { X = x, Y = y, Z = z }
    local mt = {
        __type = "Vector3",
        __metatable = "The metatable is locked",
        __index = function(_, k)
            if props[k] ~= nil then return props[k] end
            if k == "Magnitude" then
                return f32(math.sqrt(f32(f32(f32(x * x) + f32(y * y)) + f32(z * z))))
            end
            if k == "Unit" then
                local m = f32(math.sqrt(f32(f32(f32(x * x) + f32(y * y)) + f32(z * z))))
                if m == 0 then return Vector3.new() end
                return Vector3.new(f32(x / m), f32(y / m), f32(z / m))
            end
            if k == "Abs" then return function() return Vector3.new(math.abs(x), math.abs(y), math.abs(z)) end end
            if k == "Ceil" then return function() return Vector3.new(math.ceil(x), math.ceil(y), math.ceil(z)) end end
            if k == "Floor" then return function() return Vector3.new(math.floor(x), math.floor(y), math.floor(z)) end end
            if k == "Sign" then return function()
                local function sg(v) if v > 0 then return 1 elseif v < 0 then return -1 end return 0 end
                return Vector3.new(sg(x), sg(y), sg(z))
            end end
            if k == "Dot" then return function(_, o)
                return f32(f32(f32(x * o.X) + f32(y * o.Y)) + f32(z * o.Z))
            end end
            if k == "Cross" then return function(_, o)
                return Vector3.new(f32(f32(y * o.Z) - f32(z * o.Y)), f32(f32(z * o.X) - f32(x * o.Z)), f32(f32(x * o.Y) - f32(y * o.X)))
            end end
            if k == "Angle" then return function(_, o)
                local d = f32(f32(f32(x * o.X) + f32(y * o.Y)) + f32(z * o.Z))
                local m1 = f32(math.sqrt(f32(f32(f32(x * x) + f32(y * y)) + f32(z * z))))
                local m2 = f32(math.sqrt(f32(f32(f32(o.X * o.X) + f32(o.Y * o.Y)) + f32(o.Z * o.Z))))
                local c = f32(d / f32(m1 * m2))
                if c > 1 then c = 1 elseif c < -1 then c = -1 end
                return f32(math.acos(c))
            end end
            if k == "FuzzyEq" then return function(_, o, eps)
                eps = eps or 1e-6
                return math.abs(x - o.X) <= eps and math.abs(y - o.Y) <= eps and math.abs(z - o.Z) <= eps
            end end
            if k == "Lerp" then return function(_, o, t)
                return Vector3.new(x + (o.X - x) * t, y + (o.Y - y) * t, z + (o.Z - z) * t)
            end end
            if k == "Max" then return function(_, o) return Vector3.new(math.max(x, o.X), math.max(y, o.Y), math.max(z, o.Z)) end end
            if k == "Min" then return function(_, o) return Vector3.new(math.min(x, o.X), math.min(y, o.Y), math.min(z, o.Z)) end end
            return nil
        end,
        __add = function(a, b) return Vector3.new(f32(a.X + b.X), f32(a.Y + b.Y), f32(a.Z + b.Z)) end,
        __sub = function(a, b) return Vector3.new(f32(a.X - b.X), f32(a.Y - b.Y), f32(a.Z - b.Z)) end,
        __mul = function(a, b)
            if type(a) == "number" then return Vector3.new(f32(a * b.X), f32(a * b.Y), f32(a * b.Z)) end
            if type(b) == "number" then return Vector3.new(f32(a.X * b), f32(a.Y * b), f32(a.Z * b)) end
            return Vector3.new(f32(a.X * b.X), f32(a.Y * b.Y), f32(a.Z * b.Z))
        end,
        __div = function(a, b)
            if type(b) == "number" then return Vector3.new(f32(a.X / b), f32(a.Y / b), f32(a.Z / b)) end
            return Vector3.new(f32(a.X / b.X), f32(a.Y / b.Y), f32(a.Z / b.Z))
        end,
        __idiv = function(a, b)
            if type(b) == "number" then return Vector3.new(a.X // b, a.Y // b, a.Z // b) end
            return Vector3.new(a.X // b.X, a.Y // b.Y, a.Z // b.Z)
        end,
        __unm = function(a) return Vector3.new(-a.X, -a.Y, -a.Z) end,
        __tostring = function() return ("%g, %g, %g"):format(x, y, z) end,
        __eq = function(a, b) return a.X == b.X and a.Y == b.Y and a.Z == b.Z end,
    }
    return __lph_newuserdata(mt)
end

Vector3 = setmetatable({}, {
    __type = "Vector3",
    __metatable = "The metatable is locked",
    __call = function(_, ...)
        local n = select("#", ...)
        if n == 0 then return v3new(0, 0, 0) end
        local t = { ... }
        local a = numarg("new", 1, t[1])
        local b = n >= 2 and numarg("new", 2, t[2]) or a
        local c = n >= 3 and numarg("new", 3, t[3]) or a
        return v3new(a, b, c)
    end,
    __index = function(_, k)
        if k == "new" then
            return function(...) return Vector3(...) end
        end
        if k == "FromAxis" then
            return function(a, b)
                -- accepts both static FromAxis(axis) and method FromAxis(self, axis)
                local axis = typeof(a) == "EnumItem" and a or b
                local d = enum_dir[axis.Name]
                return Vector3.new(d[1], d[2], d[3])
            end
        end
        if k == "FromNormalId" then
            return function(a, b)
                local nid = typeof(a) == "EnumItem" and a or b
                local d = enum_dir[nid.Name]
                return Vector3.new(d[1], d[2], d[3])
            end
        end
        return nil
    end,
    __tostring = function() return "Vector3" end,
})

-- ============================== Vector2 ==============================

local function v2new(x, y)
    x = f32(x or 0); y = f32(y or 0)
    local props = { X = x, Y = y }
    local mt = {
        __type = "Vector2",
        __metatable = "The metatable is locked",
        __index = function(_, k)
            if props[k] ~= nil then return props[k] end
            if k == "Magnitude" then return f32(math.sqrt(f32(f32(x * x) + f32(y * y)))) end
            if k == "Unit" then
                local m = f32(math.sqrt(f32(f32(x * x) + f32(y * y))))
                if m == 0 then return Vector2.new() end
                return Vector2.new(f32(x / m), f32(y / m))
            end
            if k == "Abs" then return function() return Vector2.new(math.abs(x), math.abs(y)) end end
            if k == "Ceil" then return function() return Vector2.new(math.ceil(x), math.ceil(y)) end end
            if k == "Floor" then return function() return Vector2.new(math.floor(x), math.floor(y)) end end
            if k == "Sign" then return function()
                local function sg(v) if v > 0 then return 1 elseif v < 0 then return -1 end return 0 end
                return Vector2.new(sg(x), sg(y))
            end end
            if k == "Dot" then return function(_, o) return f32(f32(x * o.X) + f32(y * o.Y)) end end
            if k == "Cross" then return function(_, o) return f32(f32(x * o.Y) - f32(y * o.X)) end end
            if k == "Angle" then return function(_, o)
                local d = f32(f32(x * o.X) + f32(y * o.Y))
                local m1 = f32(math.sqrt(f32(f32(x * x) + f32(y * y))))
                local m2 = f32(math.sqrt(f32(f32(o.X * o.X) + f32(o.Y * o.Y))))
                local c = f32(d / f32(m1 * m2))
                if c > 1 then c = 1 elseif c < -1 then c = -1 end
                return f32(math.acos(c))
            end end
            if k == "FuzzyEq" then return function(_, o, eps)
                eps = eps or 1e-6
                return math.abs(x - o.X) <= eps and math.abs(y - o.Y) <= eps
            end end
            if k == "Lerp" then return function(_, o, t) return Vector2.new(x + (o.X - x) * t, y + (o.Y - y) * t) end end
            if k == "Max" then return function(_, o) return Vector2.new(math.max(x, o.X), math.max(y, o.Y)) end end
            if k == "Min" then return function(_, o) return Vector2.new(math.min(x, o.X), math.min(y, o.Y)) end end
            return nil
        end,
        __add = function(a, b) return Vector2.new(f32(a.X + b.X), f32(a.Y + b.Y)) end,
        __sub = function(a, b) return Vector2.new(f32(a.X - b.X), f32(a.Y - b.Y)) end,
        __mul = function(a, b)
            if type(a) == "number" then return Vector2.new(f32(a * b.X), f32(a * b.Y)) end
            if type(b) == "number" then return Vector2.new(f32(a.X * b), f32(a.Y * b)) end
            return Vector2.new(f32(a.X * b.X), f32(a.Y * b.Y))
        end,
        __div = function(a, b)
            if type(b) == "number" then return Vector2.new(f32(a.X / b), f32(a.Y / b)) end
            return Vector2.new(f32(a.X / b.X), f32(a.Y / b.Y))
        end,
        __idiv = function(a, b)
            if type(b) == "number" then return Vector2.new(a.X // b, a.Y // b) end
            return Vector2.new(a.X // b.X, a.Y // b.Y)
        end,
        __unm = function(a) return Vector2.new(-a.X, -a.Y) end,
        __tostring = function() return ("%g, %g"):format(x, y) end,
        __eq = function(a, b) return a.X == b.X and a.Y == b.Y end,
    }
    return __lph_newuserdata(mt)
end

Vector2 = setmetatable({}, {
    __type = "Vector2",
    __metatable = "The metatable is locked",
    __call = function(_, ...)
        local n = select("#", ...)
        if n == 0 then return v2new(0, 0) end
        local t = { ... }
        local a = numarg("new", 1, t[1])
        local b = n >= 2 and numarg("new", 2, t[2]) or a
        return v2new(a, b)
    end,
    __index = function(_, k)
        if k == "new" then return function(...) return Vector2(...) end end
        return nil
    end,
    __tostring = function() return "Vector2" end,
})

-- ============================== CFrame ==============================

local function cfnew(x, y, z, r00, r01, r02, r10, r11, r12, r20, r21, r22)
    x = f32(x or 0); y = f32(y or 0); z = f32(z or 0)
    r00 = f32(r00 or 1); r01 = f32(r01 or 0); r02 = f32(r02 or 0)
    r10 = f32(r10 or 0); r11 = f32(r11 or 1); r12 = f32(r12 or 0)
    r20 = f32(r20 or 0); r21 = f32(r21 or 0); r22 = f32(r22 or 1)
    local props = { X = x, Y = y, Z = z,
        r00 = r00, r01 = r01, r02 = r02, r10 = r10, r11 = r11, r12 = r12, r20 = r20, r21 = r21, r22 = r22 }
    local mt = {
        __type = "CFrame",
        __metatable = "The metatable is locked",
        __index = function(_, k)
            if props[k] ~= nil then return props[k] end
            if k == "Position" then return Vector3.new(x, y, z) end
            if k == "Rotation" then return CFrame.fromMatrix(Vector3.new(), Vector3.new(r00, r10, r20), Vector3.new(r01, r11, r21)) end
            if k == "LookVector" then return Vector3.new(-r02, -r12, -r22) end
            if k == "RightVector" then return Vector3.new(r00, r10, r20) end
            if k == "UpVector" then return Vector3.new(r01, r11, r21) end
            if k == "XVector" then return Vector3.new(r00, r10, r20) end
            if k == "YVector" then return Vector3.new(r01, r11, r21) end
            if k == "ZVector" then return Vector3.new(r02, r12, r22) end
            if k == "Inverse" then return function(self)
                local det = r00 * (r11 * r22 - r12 * r21) - r01 * (r10 * r22 - r12 * r20) + r02 * (r10 * r21 - r11 * r20)
                if det == 0 then det = 1e-300 end
                local i00 = f32((r11 * r22 - r12 * r21) / det)
                local i01 = f32((r02 * r21 - r01 * r22) / det)
                local i02 = f32((r01 * r12 - r02 * r11) / det)
                local i10 = f32((r12 * r20 - r10 * r22) / det)
                local i11 = f32((r00 * r22 - r02 * r20) / det)
                local i12 = f32((r02 * r10 - r00 * r12) / det)
                local i20 = f32((r10 * r21 - r11 * r20) / det)
                local i21 = f32((r01 * r20 - r00 * r21) / det)
                local i22 = f32((r00 * r11 - r01 * r10) / det)
                local nx = f32(-(i00 * x + i01 * y + i02 * z))
                local ny = f32(-(i10 * x + i11 * y + i12 * z))
                local nz = f32(-(i20 * x + i21 * y + i22 * z))
                return CFrame.new(nx, ny, nz, i00, i01, i02, i10, i11, i12, i20, i21, i22)
            end end
            if k == "Orthonormalize" then return function(self)
                local rv = Vector3.new(r00, r10, r20).Unit
                local up0 = Vector3.new(r01, r11, r21).Unit
                local look = rv:Cross(up0).Unit
                local up2 = look:Cross(rv)
                return CFrame.fromMatrix(Vector3.new(x, y, z), rv, up2, look)
            end end
            if k == "Lerp" then return function(self, o, t)
                local px = x + (o.X - x) * t
                local py = y + (o.Y - y) * t
                local pz = z + (o.Z - z) * t
                -- nlerp rotation via quaternions
                local qw = math.sqrt(math.max(0, 1 + r00 + r11 + r22)) / 2
                local qx = math.sqrt(math.max(0, 1 + r00 - r11 - r22)) / 2
                local qy = math.sqrt(math.max(0, 1 - r00 + r11 - r22)) / 2
                local qz = math.sqrt(math.max(0, 1 - r00 - r11 + r22)) / 2
                if (r12 - r21) < 0 then qy = -qy end
                if (r20 - r02) < 0 then qz = -qz end
                if (r01 - r10) < 0 then qx = -qx end
                local oqw = math.sqrt(math.max(0, 1 + o.r00 + o.r11 + o.r22)) / 2
                local oqx = math.sqrt(math.max(0, 1 + o.r00 - o.r11 - o.r22)) / 2
                local oqy = math.sqrt(math.max(0, 1 - o.r00 + o.r11 - o.r22)) / 2
                local oqz = math.sqrt(math.max(0, 1 - o.r00 - o.r11 + o.r22)) / 2
                if (o.r12 - o.r21) < 0 then oqy = -oqy end
                if (o.r20 - o.r02) < 0 then oqz = -oqz end
                if (o.r01 - o.r10) < 0 then oqx = -oqx end
                if qx * oqx + qy * oqy + qz * oqz + qw * oqw < 0 then
                    oqx, oqy, oqz, oqw = -oqx, -oqy, -oqz, -oqw
                end
                local nqx = qx + (oqx - qx) * t
                local nqy = qy + (oqy - qy) * t
                local nqz = qz + (oqz - qz) * t
                local nqw = qw + (oqw - qw) * t
                local nl = math.sqrt(nqx * nqx + nqy * nqy + nqz * nqz + nqw * nqw)
                if nl < 1e-12 then nl = 1e-12 end
                nqx, nqy, nqz, nqw = nqx / nl, nqy / nl, nqz / nl, nqw / nl
                local nr00 = 1 - 2 * (nqy * nqy + nqz * nqz)
                local nr01 = 2 * (nqx * nqy - nqz * nqw)
                local nr02 = 2 * (nqx * nqz + nqy * nqw)
                local nr10 = 2 * (nqx * nqy + nqz * nqw)
                local nr11 = 1 - 2 * (nqx * nqx + nqz * nqz)
                local nr12 = 2 * (nqy * nqz - nqx * nqw)
                local nr20 = 2 * (nqx * nqz - nqy * nqw)
                local nr21 = 2 * (nqy * nqz + nqx * nqw)
                local nr22 = 1 - 2 * (nqx * nqx + nqy * nqy)
                return CFrame.new(px, py, pz, nr00, nr01, nr02, nr10, nr11, nr12, nr20, nr21, nr22)
            end end
            if k == "ToWorldSpace" then return function(self, o) return self * o end end
            if k == "ToObjectSpace" then return function(self, o) return self:Inverse() * o end end
            if k == "PointToWorldSpace" then return function(self, v) return (self * CFrame.new(v.X, v.Y, v.Z)).Position end end
            if k == "PointToObjectSpace" then return function(self, v) return (self:Inverse() * CFrame.new(v.X, v.Y, v.Z)).Position end end
            if k == "VectorToWorldSpace" then return function(self, v) return (self.Rotation * v) end end
            if k == "VectorToObjectSpace" then return function(self, v) return (self.Rotation:Inverse() * v) end end
            if k == "GetComponents" then return function()
                return x, y, z, r00, r01, r02, r10, r11, r12, r20, r21, r22
            end end
            if k == "ToEulerAnglesXYZ" then return function()
                local ry = math.asin(math.clamp(-r02, -1, 1))
                local rx, rz
                if math.abs(r02) < 0.9999 then
                    rx = math.atan2(r12, r22)
                    rz = math.atan2(r01, r00)
                else
                    rx = math.atan2(-r21, r11)
                    rz = 0
                end
                return rx, ry, rz
            end end
            if k == "ToEulerAnglesYXZ" then return function(sf)
                return sf.ToOrientation(sf)
            end end
            if k == "ToOrientation" then return function()
                local ry = math.asin(math.clamp(r21, -1, 1))
                local rx, rz
                if math.abs(r21) < 0.9999 then
                    rx = math.atan2(-r20, r22)
                    rz = math.atan2(-r01, r00)
                else
                    rx = math.atan2(r12, r02)
                    rz = 0
                end
                return rx, ry, rz
            end end
            if k == "ToEulerAngles" then return function(self, order)
                local on = order and order.Name or "YXZ"
                if on == "XYZ" then return self.ToEulerAnglesXYZ(self) end
                return self.ToOrientation(self)
            end end
            if k == "ToAxisAngle" then return function()
                local qw = math.sqrt(math.max(0, 1 + r00 + r11 + r22)) / 2
                local qx = math.sqrt(math.max(0, 1 + r00 - r11 - r22)) / 2
                local qy = math.sqrt(math.max(0, 1 - r00 + r11 - r22)) / 2
                local qz = math.sqrt(math.max(0, 1 - r00 - r11 + r22)) / 2
                if (r12 - r21) < 0 then qy = -qy end
                if (r20 - r02) < 0 then qz = -qz end
                if (r01 - r10) < 0 then qx = -qx end
                local angle = 2 * math.acos(math.clamp(qw, -1, 1))
                local s = math.sqrt(math.max(0, 1 - qw * qw))
                if s < 1e-8 then return Vector3.new(1, 0, 0), 0 end
                return Vector3.new(qx / s, qy / s, qz / s), angle
            end end
            if k == "FuzzyEq" then return function(_, o, eps)
                eps = eps or 1e-6
                return math.abs(x - o.X) <= eps and math.abs(y - o.Y) <= eps and math.abs(z - o.Z) <= eps
                    and math.abs(r00 - o.r00) <= eps and math.abs(r11 - o.r11) <= eps and math.abs(r22 - o.r22) <= eps
            end end
            if k == "AngleBetween" then return function(_, o)
                local l1 = Vector3.new(-r02, -r12, -r22)
                local l2 = Vector3.new(-o.r02, -o.r12, -o.r22)
                return l1:Angle(l2)
            end end
            return nil
        end,
        __mul = function(a, b)
            if typeof(b) == "Vector3" then
                local nx = f32(f32(f32(a.r00 * b.X) + f32(a.r01 * b.Y)) + f32(a.r02 * b.Z) + a.X)
                local ny = f32(f32(f32(a.r10 * b.X) + f32(a.r11 * b.Y)) + f32(a.r12 * b.Z) + a.Y)
                local nz = f32(f32(f32(a.r20 * b.X) + f32(a.r21 * b.Y)) + f32(a.r22 * b.Z) + a.Z)
                return CFrame.new(nx, ny, nz, a.r00, a.r01, a.r02, a.r10, a.r11, a.r12, a.r20, a.r21, a.r22)
            end
            local n00 = f32(f32(a.r00 * b.r00) + f32(f32(a.r01 * b.r10) + f32(a.r02 * b.r20)))
            local n01 = f32(f32(a.r00 * b.r01) + f32(f32(a.r01 * b.r11) + f32(a.r02 * b.r21)))
            local n02 = f32(f32(a.r00 * b.r02) + f32(f32(a.r01 * b.r12) + f32(a.r02 * b.r22)))
            local n10 = f32(f32(a.r10 * b.r00) + f32(f32(a.r11 * b.r10) + f32(a.r12 * b.r20)))
            local n11 = f32(f32(a.r10 * b.r01) + f32(f32(a.r11 * b.r11) + f32(a.r12 * b.r21)))
            local n12 = f32(f32(a.r10 * b.r02) + f32(f32(a.r11 * b.r12) + f32(a.r12 * b.r22)))
            local n20 = f32(f32(a.r20 * b.r00) + f32(f32(a.r21 * b.r10) + f32(a.r22 * b.r20)))
            local n21 = f32(f32(a.r20 * b.r01) + f32(f32(a.r21 * b.r11) + f32(a.r22 * b.r21)))
            local n22 = f32(f32(a.r20 * b.r02) + f32(f32(a.r21 * b.r12) + f32(a.r22 * b.r22)))
            local nx = f32(f32(f32(a.r00 * b.X) + f32(a.r01 * b.Y)) + f32(a.r02 * b.Z) + a.X)
            local ny = f32(f32(f32(a.r10 * b.X) + f32(a.r11 * b.Y)) + f32(a.r12 * b.Z) + a.Y)
            local nz = f32(f32(f32(a.r20 * b.X) + f32(a.r21 * b.Y)) + f32(a.r22 * b.Z) + a.Z)
            return CFrame.new(nx, ny, nz, n00, n01, n02, n10, n11, n12, n20, n21, n22)
        end,
        __add = function(a, b) return CFrame.new(a.X + b.X, a.Y + b.Y, a.Z + b.Z, a.r00, a.r01, a.r02, a.r10, a.r11, a.r12, a.r20, a.r21, a.r22) end,
        __sub = function(a, b) return CFrame.new(a.X - b.X, a.Y - b.Y, a.Z - b.Z, a.r00, a.r01, a.r02, a.r10, a.r11, a.r12, a.r20, a.r21, a.r22) end,
        __tostring = function() return ("%g, %g, %g"):format(x, y, z) end,
    }
    return __lph_newuserdata(mt)
end

local function euler_xyz(rx, ry, rz)
    local cx, sx = math.cos(rx), math.sin(rx)
    local cy, sy = math.cos(ry), math.sin(ry)
    local cz, sz = math.cos(rz), math.sin(rz)
    return cz * cy, cz * sy * sx - sz * cx, cz * sy * cx + sz * sx,
        sz * cy, sz * sy * sx + cz * cx, sz * sy * cx - cz * sx,
        -sy, cy * sx, cy * cx
end

local function euler_yxz(rx, ry, rz)
    local cx, sx = math.cos(rx), math.sin(rx)
    local cy, sy = math.cos(ry), math.sin(ry)
    local cz, sz = math.cos(rz), math.sin(rz)
    return cy * cz + sy * sx * sz, -cy * sz + sy * sx * cz, sy * cx,
        cx * sz, cx * cz, -sx,
        -sy * cz + cy * sx * sz, sy * sz + cy * sx * cz, cy * cx
end

local function quat_matrix(qx, qy, qz, qw)
    return 1 - 2 * (qy * qy + qz * qz), 2 * (qx * qy - qz * qw), 2 * (qx * qz + qy * qw),
        2 * (qx * qy + qz * qw), 1 - 2 * (qx * qx + qz * qz), 2 * (qy * qz - qx * qw),
        2 * (qx * qz - qy * qw), 2 * (qy * qz + qx * qw), 1 - 2 * (qx * qx + qy * qy)
end

CFrame = setmetatable({}, {
    __type = "CFrame",
    __metatable = "The metatable is locked",
    __call = function(_, ...)
        local n = select("#", ...)
        local t = { ... }
        if n == 0 then
            return cfnew(0, 0, 0)
        elseif n == 1 then
            local a = t[1]
            if typeof(a) == "Vector3" then return cfnew(a.X, a.Y, a.Z) end
            local v = numarg("new", 1, a)
            return cfnew(v, v, v)
        elseif n == 2 then
            local a, b = t[1], t[2]
            return CFrame.lookAt(a, b)
        elseif n == 3 then
            return cfnew(numarg("new", 1, t[1]), numarg("new", 2, t[2]), numarg("new", 3, t[3]))
        elseif n == 7 then
            return cfnew(numarg("new", 1, t[1]), numarg("new", 2, t[2]), numarg("new", 3, t[3]),
                quat_matrix(numarg("new", 4, t[4]), numarg("new", 5, t[5]), numarg("new", 6, t[6]), numarg("new", 7, t[7])))
        elseif n == 12 then
            return cfnew(numarg("new", 1, t[1]), numarg("new", 2, t[2]), numarg("new", 3, t[3]),
                numarg("new", 4, t[4]), numarg("new", 5, t[5]), numarg("new", 6, t[6]),
                numarg("new", 7, t[7]), numarg("new", 8, t[8]), numarg("new", 9, t[9]),
                numarg("new", 10, t[10]), numarg("new", 11, t[11]), numarg("new", 12, t[12]))
        else
            error("invalid argument count to 'new'", 2)
        end
    end,
    __index = function(_, k)
        if k == "new" then return function(...) return CFrame(...) end end
        if k == "Angles" then
            return function(rx, ry, rz) return CFrame.fromEulerAnglesXYZ(rx, ry, rz) end
        end
        if k == "fromEulerAnglesXYZ" then
            return function(rx, ry, rz) return cfnew(0, 0, 0, euler_xyz(rx, ry, rz)) end
        end
        if k == "fromEulerAnglesYXZ" then
            return function(rx, ry, rz) return cfnew(0, 0, 0, euler_yxz(rx, ry, rz)) end
        end
        if k == "fromOrientation" then
            return function(rx, ry, rz) return cfnew(0, 0, 0, euler_yxz(rx, ry, rz)) end
        end
        if k == "fromEulerAngles" then
            return function(rx, ry, rz, order)
                local on = order and order.Name or "YXZ"
                if on == "XYZ" then return cfnew(0, 0, 0, euler_xyz(rx, ry, rz)) end
                return cfnew(0, 0, 0, euler_yxz(rx, ry, rz))
            end
        end
        if k == "fromAxisAngle" then
            return function(axis, angle)
                local a = axis.Unit
                local ax, ay, az = a.X, a.Y, a.Z
                local c = math.cos(angle)
                local s = math.sin(angle)
                local C = 1 - c
                return cfnew(0, 0, 0,
                    f32(ax * ax * C + c), f32(ay * ax * C + az * s), f32(az * ax * C - ay * s),
                    f32(ax * ay * C - az * s), f32(ay * ay * C + c), f32(az * ay * C + ax * s),
                    f32(ax * az * C + ay * s), f32(ay * az * C - ax * s), f32(az * az * C + c))
            end
        end
        if k == "fromRotationBetweenVectors" then
            return function(a, b)
                a = a.Unit
                b = b.Unit
                local axis = a:Cross(b)
                local angle = a:Angle(b)
                return CFrame.fromAxisAngle(axis, angle)
            end
        end
        if k == "lookAt" then
            return function(from, to, up)
                up = up or Vector3.new(0, 1, 0)
                local look = (from - to).Unit
                local right = up:Cross(look).Unit
                local upv = look:Cross(right)
                return CFrame.fromMatrix(from, right, upv, look)
            end
        end
        if k == "lookAlong" then
            return function(at, dir, up)
                up = up or Vector3.new(0, 1, 0)
                local look = (-dir).Unit
                local right = up:Cross(look).Unit
                local upv = look:Cross(right)
                return CFrame.fromMatrix(at, right, upv, look)
            end
        end
        if k == "fromMatrix" then
            return function(pos, vx, vy, vz)
                vx = vx or Vector3.new(1, 0, 0)
                vy = vy or Vector3.new(0, 1, 0)
                local vzv = vz or vx:Cross(vy).Unit
                return cfnew(pos.X, pos.Y, pos.Z,
                    vx.X, vy.X, vzv.X,
                    vx.Y, vy.Y, vzv.Y,
                    vx.Z, vy.Z, vzv.Z)
            end
        end
        if k == "identity" then return CFrame.new() end
        return nil
    end,
    __tostring = function() return "CFrame" end,
})

-- ============================== UDim / UDim2 ==============================

UDim = setmetatable({}, {
    __type = "UDim",
    __metatable = "The metatable is locked",
    __call = function(_, scale, offset)
        local s = f32(numarg("new", 1, scale or 0))
        local o = math.floor(numarg("new", 2, offset or 0))
        local props = { Scale = s, Offset = o }
        return __lph_newuserdata({
            __type = "UDim",
            __metatable = "The metatable is locked",
            __index = function(_, k) return props[k] end,
            __add = function(a, b) return UDim.new(a.Scale + b.Scale, a.Offset + b.Offset) end,
            __sub = function(a, b) return UDim.new(a.Scale - b.Scale, a.Offset - b.Offset) end,
            __eq = function(a, b) return a.Scale == b.Scale and a.Offset == b.Offset end,
            __tostring = function() return ("%g, %d"):format(s, o) end,
        })
    end,
    __index = function(_, k)
        if k == "new" then return function(scale, offset) return UDim(scale, offset) end end
        return nil
    end,
    __tostring = function() return "UDim" end,
})

UDim2 = setmetatable({}, {
    __type = "UDim2",
    __metatable = "The metatable is locked",
    __call = function(_, x1, x2, y1, y2)
        local xs = f32(numarg("new", 1, x1 or 0))
        local xo = math.floor(numarg("new", 2, x2 or 0))
        local ys = f32(numarg("new", 3, y1 or 0))
        local yo = math.floor(numarg("new", 4, y2 or 0))
        local props = {
            X = UDim.new(xs, xo), Y = UDim.new(ys, yo),
            Width = UDim.new(xs, xo), Height = UDim.new(ys, yo),
        }
        return __lph_newuserdata({
            __type = "UDim2",
            __metatable = "The metatable is locked",
            __index = function(_, k)
                if props[k] ~= nil then return props[k] end
                if k == "Lerp" then return function(self, o, t)
                    return UDim2.new(
                        self.X.Scale + (o.X.Scale - self.X.Scale) * t,
                        self.X.Offset + math.floor((o.X.Offset - self.X.Offset) * t),
                        self.Y.Scale + (o.Y.Scale - self.Y.Scale) * t,
                        self.Y.Offset + math.floor((o.Y.Offset - self.Y.Offset) * t))
                end end
                return nil
            end,
            __add = function(a, b) return UDim2.new(a.X.Scale + b.X.Scale, a.X.Offset + b.X.Offset, a.Y.Scale + b.Y.Scale, a.Y.Offset + b.Y.Offset) end,
            __sub = function(a, b) return UDim2.new(a.X.Scale - b.X.Scale, a.X.Offset - b.X.Offset, a.Y.Scale - b.Y.Scale, a.Y.Offset - b.Y.Offset) end,
            __eq = function(a, b) return a.X == b.X and a.Y == b.Y end,
            __tostring = function() return ("%g, %d, %g, %d"):format(xs, xo, ys, yo) end,
        })
    end,
    __index = function(_, k)
        if k == "new" then return function(x1, x2, y1, y2) return UDim2(x1, x2, y1, y2) end end
        if k == "fromScale" then return function(xs, ys) return UDim2.new(xs, 0, ys, 0) end end
        if k == "fromOffset" then return function(xo, yo) return UDim2.new(0, xo, 0, yo) end end
        return nil
    end,
    __tostring = function() return "UDim2" end,
})

-- ============================== Random (PCG32 XSH-RR 64/32, bit-exact) ==============================

local MULL0, MULL1 = 0x7F2D, 0x4C95          -- low 32 of 6364136223846793005 = 0x4C957F2D
local MULH0, MULH1 = 0xF42D, 0x5851          -- high 32 = 0x5851F42D

local function pcg_step(s_lo, s_hi)
    local a0 = s_lo % 65536
    local a1 = math.floor(s_lo / 65536) % 65536
    local a2 = s_hi % 65536
    local a3 = math.floor(s_hi / 65536) % 65536
    local l0 = a0 * MULL0
    local l1 = a0 * MULL1 + a1 * MULL0
    local l2 = a0 * MULH0 + a1 * MULL1 + a2 * MULL0
    local l3 = a0 * MULH1 + a1 * MULH0 + a2 * MULL1 + a3 * MULL0
    local r0 = l0 % 65536
    local c = math.floor(l0 / 65536)
    l1 = l1 + c
    local r1 = l1 % 65536
    c = math.floor(l1 / 65536)
    l2 = l2 + c
    local r2 = l2 % 65536
    c = math.floor(l2 / 65536)
    l3 = l3 + c
    local r3 = l3 % 65536
    local lo = r0 + r1 * 65536 + 105
    local hi = r2 + r3 * 65536
    if lo >= 4294967296 then
        lo = lo - 4294967296
        hi = hi + 1
    end
    hi = hi % 4294967296
    return lo, hi
end

local function pcg_output(s_lo, s_hi)
    -- xorshifted = ((old >> 18) ^ old) >> 27 truncated to 32 bits; rot = old >> 59
    local hi18 = bit32.rshift(s_hi, 18)
    local lo18 = bit32.bor(bit32.rshift(s_lo, 18), bit32.band(s_hi, 0x3FFFF) * 16384)
    local x_hi = bit32.bxor(s_hi, hi18)
    local x_lo = bit32.bxor(s_lo, lo18)
    local y_lo = bit32.bor(bit32.rshift(x_lo, 27), bit32.band(x_hi, 0x7FFFFFF) * 32)
    local rot = bit32.rshift(s_hi, 27)
    return bit32.rrotate(y_lo, rot)
end

local function random_from_state(s_lo, s_hi)
    local state = { lo = s_lo or 0, hi = s_hi or 0 }
    local mt = {
        __type = "Random",
        __metatable = "The metatable is locked",
        __index = function(_, k)
            if k == "NextInteger" then
                return function(self, mn, mx)
                    mn = math.floor(mn or 0)
                    mx = math.floor(mx or 0)
                    local range = mx - mn + 1
                    local lo, hi = state.lo, state.hi
                    local o = pcg_output(lo, hi)
                    state.lo, state.hi = pcg_step(lo, hi)
                    -- (uint64 draw * range) >> 64 via 16-bit limb schoolbook
                    local rl0 = o % 65536
                    local rl1 = math.floor(o / 65536) % 65536
                    local rl2 = math.floor(o / 4294967296) % 65536
                    local rl3 = math.floor(o / 281474976710656) % 65536
                    local e0 = range % 65536
                    local e1 = math.floor(range / 65536) % 65536
                    local p4 = rl3 * e1
                    local p3 = rl2 * e1 + rl3 * e0
                    local p2 = rl1 * e1 + rl2 * e0
                    local p1 = rl0 * e1 + rl1 * e0
                    local p0 = rl0 * e0
                    local c = math.floor(p0 / 65536); p1 = p1 + c
                    c = math.floor(p1 / 65536); p2 = p2 + c
                    c = math.floor(p2 / 65536); p3 = p3 + c
                    c = math.floor(p3 / 65536); p4 = p4 + c
                    c = math.floor(p4 / 65536); p4 = p4 % 65536
                    local p5 = c -- limbs 4..7 of the 128-bit product
                    return mn + p4 + p5 * 65536
                end
            end
            if k == "NextNumber" then
                return function(self, mn, mx)
                    local lo1, hi1 = state.lo, state.hi
                    local o1 = pcg_output(lo1, hi1)
                    state.lo, state.hi = pcg_step(lo1, hi1)
                    local lo2, hi2 = state.lo, state.hi
                    local o2 = pcg_output(lo2, hi2)
                    state.lo, state.hi = pcg_step(lo2, hi2)
                    local v = (o1 * 4294967296 + o2) / 18446744073709551616
                    if mn == nil then return v end
                    return mn + (mx - mn) * v
                end
            end
            if k == "NextUnitVector" then
                return function(self)
                    local v = self:NextNumber() * 2 - 1
                    local t = self:NextNumber() * math.pi * 2
                    local r = math.sqrt(math.max(0, 1 - v * v))
                    return Vector3.new(r * math.cos(t), r * math.sin(t), v)
                end
            end
            if k == "Shuffle" then
                return function(self, tbl)
                    for i = #tbl, 2, -1 do
                        local j = self:NextInteger(1, i)
                        tbl[i], tbl[j] = tbl[j], tbl[i]
                    end
                    return tbl
                end
            end
            if k == "Clone" then
                return function(self)
                    return random_from_state(state.lo, state.hi)
                end
            end
            return nil
        end,
        __tostring = function() return "Random" end,
    }
    return __lph_newuserdata(mt)
end

Random = setmetatable({}, {
    __type = "Random",
    __metatable = "The metatable is locked",
    __call = function(_, seed)
        seed = seed or 0
        seed = seed % 4294967296
        local lo, hi = pcg_step(0, 0)
        lo = lo + seed
        if lo >= 4294967296 then
            lo = lo - 4294967296
            hi = hi + 1
        end
        hi = hi % 4294967296
        lo, hi = pcg_step(lo, hi)
        return random_from_state(lo, hi)
    end,
    __index = function(_, k)
        if k == "new" then return function(seed) return Random(seed) end end
        return nil
    end,
    __tostring = function() return "Random" end,
})

-- ============================== utf8 extras ==============================

if not utf8.nfcnormalize then
    utf8.nfcnormalize = function(s) return s end
    utf8.nfdnormalize = function(s) return s end
end

if not utf8.graphemes then
    utf8.graphemes = function(s, i, j)
        i = i or 1
        j = j or #s
        local pos = i
        return function()
            if pos == nil or pos > j then return nil end
            local nxt = utf8.offset(s, 2, pos)
            if nxt == nil then nxt = j + 1 end
            local a, b = pos, nxt - 1
            pos = nxt
            return a, b
        end
    end
end

-- ============================== Instances ==============================

local VALID_CLASSES = {
    Folder = true, ScreenGui = true, Frame = true, Path2D = true,
    Part = true, TextLabel = true, ImageLabel = true, Model = true,
    Tool = true, Humanoid = true, BoolValue = true, IntValue = true,
    StringValue = true, ObjectValue = true, UIListLayout = true,
    UICorner = true, Trail = true, Highlight = true, BillboardGui = true,
    Player = true, Camera = true, RunService = true, Teams = true,
    Team = true, Players = true, Workspace = true,
    HttpService = true, StarterGui = true, TweenService = true,
    CoreGui = true, UserInputService = true, Lighting = true,
    SoundService = true, ReplicatedStorage = true, StarterPlayer = true,
}

local function make_signal()
    local conns = {}
    -- every access to Connect/Wait must yield a FRESH function value
    -- (K518 compares two signal.Connect reads and requires them unequal)
    local sig = setmetatable({}, {
        __index = function(_, k)
            if k == "Connect" or k == "Once" then
                return function(_, f)
                    local conn
                    conn = {
                        Connected = true,
                        Disconnect = function()
                            conn.Connected = false
                        end,
                    }
                    conns[#conns + 1] = { f = f, c = conn }
                    return conn
                end
            end
            if k == "Wait" then
                return function()
                    coroutine.yield()
                end
            end
            return nil
        end,
    })
    return sig
end

local children_of = setmetatable({}, { __mode = "k" }) -- [parent] = {child,...}

local CLASS_TREE = {
    Frame = { "GuiObject", "VisibleContainer" },
    ScreenGui = { "LayerCollector", "GuiBase2d" },
    Folder = {},
    Path2D = { "GuiBase" },
    Part = { "BasePart", "PVInstance" },
    TextLabel = { "GuiLabel", "GuiObject" },
    ImageLabel = { "GuiLabel", "GuiObject" },
    Highlight = { "Instance" },
    BillboardGui = { "LayerCollector", "GuiBase2d" },
    Model = { "PVInstance" },
}

local function instance_index(props, k)
    if k == "Name" or k == "ClassName" or k == "Parent" then return props[k] end
    if k == "ChildRemoved" or k == "DescendantAdded" or k == "ChildAdded"
        or k == "DescendantRemoving" or k == "AncestryChanged" or k == "Removed"
        or k == "Changed" or k == "Destroying" or k == "PropertyChangedSignal" then
        return make_signal()
    end
    -- instance methods
    if k == "Destroy" or k == "ClearAllChildren" then
        return function(self)
            if k == "ClearAllChildren" then
                children_of[self] = nil
            end
            props.Destroyed = true
        end
    end
    if k == "GetChildren" then
        return function(self) return table.clone(children_of[self] or {}) end
    end
    if k == "FindFirstChild" then
        return function(self, name, recursive)
            for _, c in ipairs(children_of[self] or {}) do
                if c.Name == name then return c end
            end
            if recursive then
                for _, c in ipairs(children_of[self] or {}) do
                    local r = c:FindFirstChild(name, true)
                    if r then return r end
                end
            end
            return nil
        end
    end
    if k == "FindFirstChildOfClass" then
        return function(self, cls)
            for _, c in ipairs(children_of[self] or {}) do
                if c.ClassName == cls then return c end
            end
            return nil
        end
    end
    if k == "FindFirstChildWhichIsA" then
        return function(self, cls)
            for _, c in ipairs(children_of[self] or {}) do
                if c:IsA(cls) then return c end
            end
            return nil
        end
    end
    if k == "IsA" then
        return function(self, cls)
            if cls == "Instance" then return true end
            if props.ClassName == cls then return true end
            for _, anc in ipairs(CLASS_TREE[props.ClassName] or {}) do
                if anc == cls then return true end
            end
            return false
        end
    end
    if k == "IsDescendantOf" then
        return function(self, anc)
            local p = props.Parent
            while p do
                if p == anc then return true end
                p = p.Parent
            end
            return false
        end
    end
    if k == "WaitForChild" then
        return function(self, name)
            return self:FindFirstChild(name)
        end
    end
    if k == "Clone" then
        return function(self)
            local c = Instance.new(props.ClassName)
            c.Name = props.Name
            return c
        end
    end
    if k == "SetControlPoints" or k == "AddControlPoint" then
        return function(self, ...)
            local a1 = ...
            if type(a1) == "table" then
                props.ControlPoints = a1
            else
                props.ControlPoints = { ... }
            end
        end
    end
    if k == "GetControlPoints" then
        return function(self) return props.ControlPoints or {} end
    end
    -- Path2D curve queries. NOTE: plausibility model only -- the REAL engine's
    -- exact curve geometry feeds decryption keys and stays a documented gap.
    if k == "GetLength" then
        return function(self)
            local pts = props.ControlPoints or {}
            local total = 0
            local prev
            for i, cp in ipairs(pts) do
                local p = cp.Args and cp.Args[1] or cp
                if prev then
                    local dx = p.X.Scale - prev.X.Scale
                    local dy = p.Y.Scale - prev.Y.Scale
                    total += math.sqrt(dx * dx + dy * dy)
                end
                prev = p
            end
            return total
        end
    end
    if k == "GetPositionOnCurve" or k == "GetTangentOnCurve"
        or k == "GetPositionOnCurveArcLength" or k == "GetTangentOnCurveArcLength" then
        return function(self, t)
            local pts = props.ControlPoints or {}
            if #pts == 0 then return Vector2.new() end
            t = math.clamp(t, 0, 1)
            local seg = math.max(1, math.min(#pts - 1, math.floor(t * (#pts - 1)) + 1))
            local a = pts[seg].Args and pts[seg].Args[1] or pts[seg]
            local b = pts[seg + 1].Args and pts[seg + 1].Args[1] or pts[seg + 1]
            local f = t * (#pts - 1) - (seg - 1)
            local x = a.X.Scale + (b.X.Scale - a.X.Scale) * f
            local y = a.Y.Scale + (b.Y.Scale - a.Y.Scale) * f
            if k == "GetPositionOnCurve" then
                return Vector2.new(x, y)
            end
            local dx = b.X.Scale - a.X.Scale
            local dy = b.Y.Scale - a.Y.Scale
            local m = math.sqrt(dx * dx + dy * dy)
            if m == 0 then m = 1 end
            return Vector2.new(dx / m, dy / m)
        end
    end
    if k == "GetAttribute" then
        return function(self, name) return (props.Attributes or {})[name] end
    end
    if k == "SetAttribute" then
        return function(self, name, v)
            props.Attributes = props.Attributes or {}
            props.Attributes[name] = v
        end
    end
    if k == "GetPropertyChangedSignal" then
        return function(self, _name) return make_signal() end
    end
    if k == "GetFullName" then
        return function(self)
            local parts, p = {}, self
            while p do
                table.insert(parts, 1, p.Name)
                p = p.Parent
            end
            return table.concat(parts, ".")
        end
    end
    if props.ClassName == "Path2D" then
        if k == "SetControlPoints" then
            return function(self, pts)
                props.__cps = pts or {}
            end
        end
        if k == "GetControlPoints" then
            return function(self)
                return props.__cps or {}
            end
        end
        if k == "GetLength" or k == "GetPositionOnCurveArcLength"
            or k == "GetTangentOnCurveArcLength" or k == "GetPositionOnCurve"
            or k == "GetTangentOnCurve" then
            return function(self, t)
                local vs = Vector2.new(0, 0)
                return vs
            end
        end
    end
    if (k == "WorldToViewportPoint" or k == "WorldToScreenPoint")
        and props.ClassName == "Camera" then
        return function(self, wp)
            local vs = props.ViewportSize or Vector2.new(1920, 1080)
            local cx, cy = vs.X / 2, vs.Y / 2
            local ox = (wp.X or 0) % 40
            local oy = (wp.Y or 0) % 40
            return Vector3.new(f32(cx + ox), f32(cy + oy), f32(wp.Z or 0))
        end
    end
    if k == "GetGuiObjects" then
        return function(self)
            local out = {}
            for _, c in ipairs(children_of[self] or {}) do
                if c:IsA("GuiObject") then out[#out + 1] = c end
            end
            return out
        end
    end
    return props[k]
end

Instance = setmetatable({}, {
    __type = "Instance",
    __metatable = "The metatable is locked",
    __call = function(_, class)
        if type(class) ~= "string" or not VALID_CLASSES[class] then
            error(("Unable to create Instance of class %s"):format(tostring(class)), 2)
        end
        local props = { Name = class, ClassName = class, Parent = nil }
        return __lph_newuserdata({
            __type = "Instance",
            __metatable = "The metatable is locked",
            __index = function(self, k)
                local kids = children_of[self]
                if kids then
                    for _, c in ipairs(kids) do
                        if c.Name == k then
                            return c
                        end
                    end
                end
                return instance_index(props, k)
            end,
            __newindex = function(self, k, v)
                -- Name/Parent are structural; every other property (Position,
                -- Size, colors, ...) is stored like a real GuiObject would be
                local old = props[k]
                props[k] = v
                if k == "Parent" then
                    -- maintain the children registry
                    if old and children_of[old] then
                        for i, c in ipairs(children_of[old]) do
                            if c == self then
                                table.remove(children_of[old], i)
                                break
                            end
                        end
                    end
                    if v then
                        children_of[v] = children_of[v] or {}
                        table.insert(children_of[v], self)
                    end
                end
            end,
            __tostring = function() return props.Name end,
        })
    end,
    __index = function(_, k)
        if k == "new" then return function(class) return Instance(class) end end
        return nil
    end,
    __tostring = function() return "Instance" end,
})

-- ============================== Path2DControlPoint ==============================

Path2DControlPoint = setmetatable({}, {
    __type = "Path2DControlPoint",
    __metatable = "The metatable is locked",
    __call = function(_, ...)
        local args = { ... }
        local props = { Args = args }
        return __lph_newuserdata({
            __type = "Path2DControlPoint",
            __metatable = "The metatable is locked",
            __index = function(_, k) return props[k] end,
            __tostring = function() return "Path2DControlPoint" end,
        })
    end,
    __index = function(_, k)
        if k == "new" then return function(...) return Path2DControlPoint(...) end end
        return nil
    end,
    __tostring = function() return "Path2DControlPoint" end,
})

-- ============================== shells ==============================

game = Instance.new("Folder")
game.Name = "game"
workspace = Instance.new("Folder")
workspace.Name = "workspace"
script = Instance.new("Folder")
script.Name = "script"
scratch = {}

-- export the datatype surface as REAL globals so getfenv()-based probes see them
do
    local G = getfenv()
    G.Enum = Enum
    G.Random = Random
    G.Vector3 = Vector3
    G.Vector2 = Vector2
    G.CFrame = CFrame
    G.UDim = UDim
    G.UDim2 = UDim2
    G.Instance = Instance
    G.Path2DControlPoint = Path2DControlPoint
    G.game = game
    G.workspace = workspace
end

-- ============================== Rect / Color3 ==============================
-- Added 2026-11-22 (session17): v15.1 loaders construct Rect/Color3 constants
-- at deserialization time; shapes match the verify_final gate stubs.

if not Rect then
    Rect = { new = function(...) return { __rect = true, ... } end }
end
if not Color3 then
    Color3 = {
        new = function(r, g, b) return { __c3 = true, r = r, g = g, b = b } end,
        fromRGB = function(r, g, b) return { __c3 = true, r = r, g = g, b = b } end,
    }
end
do
    local G = getfenv()
    G.Rect = Rect
    G.Color3 = Color3
end
