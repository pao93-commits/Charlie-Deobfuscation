-- nested-VM full-state capture runner (20s-rule bounded; quiet stub env)
__DQ = {}
__DT = {}
__OH = {}
__DM = {}
__DU = {}
__DO = {}
__DX = {}
__DZ = {}
__DF = {}
__PD = {}
__SD = {}
__OS = {}
__CV = {}
local SHIMMT = {
    __name = "rbxshim",
    __tostring = function(s) return "rbxshim:" .. tostring(s[0]) end,
    __index = function(s, k) return nil end,
    __call = function(s) return nil end,
}
local function shimctor2(name)
    return function(...)
        local n = select("#", ...)
        local t = table.create(n + 1)
        t[0] = name
        for i = 1, n do t[i] = select(i, ...) end
        return setmetatable(t, SHIMMT)
    end
end
local S0 = getfenv(1)
for _, nm in ipairs({"Rect", "UDim", "UDim2", "Vector2", "Vector3",
                     "Vector2int16", "Vector3int16", "Color3", "CFrame",
                     "NumberSequence", "NumberSequenceKeypoint",
                     "ColorSequence", "ColorSequenceKeypoint",
                     "NumberRange", "Random", "Region3", "TweenInfo",
                     "Font", "Enum", "Drawing", "DateTime", "Ray",
                     "PhysicalProperties", "BrickColor", "Faces",
                     "Axes", "PathWaypoint", "TweenService"}) do
    if S0[nm] == nil then
        S0[nm] = setmetatable({}, {
            __index = function(tt, k)
                if nm == "Enum" then
                    return setmetatable({}, {
                        __index = function(t3, k3)
                            return setmetatable({}, {
                                __index = function(t4, k4)
                                    return "EnumToken." .. tostring(k)
                                        .. "." .. tostring(k3) .. "." .. tostring(k4)
                                end,
                                __call = function(t4, k4)
                                    return "EnumToken." .. tostring(k)
                                        .. "." .. tostring(k3)
                                end,
                            })
                        end,
                    })
                end
                return shimctor2(nm .. "." .. tostring(k))
            end,
        })
    end
end
local SIGNAL = {}
SIGNAL.Connect = function(self, f) return { Connected = true, Disconnect = function() end } end
SIGNAL.Disconnect = function(self) end
local __PERMISSIVE_FWD
local INSTMT = {
    __index = function(s, k)
        if k == "Changed" then return SIGNAL end
        if k == "DescendantAdded" or k == "ChildAdded" then return SIGNAL end
        if k == "Parent" then return rawget(s, "_parent") end
        return __PERMISSIVE_FWD
    end,
    __call = function(s, ...) return __PERMISSIVE_FWD end,
    __newindex = function(s, k, v)
        if k == "Parent" then rawset(s, "_parent", v) else rawset(s, k, v) end
    end,
}
S0.Instance = setmetatable({}, {
    __index = function(tt, k)
        if k == "new" then
            return function(name)
                local t = {}
                t.Name = tostring(name)
                t.ClassName = tostring(name)
                return setmetatable(t, INSTMT)
            end
        end
        return nil
    end,
})
S0.game = setmetatable({}, {
    __index = function(tt, k)
        return setmetatable({}, {
            __index = function(t2, k2)
                return setmetatable({}, {
                    __call = function() return setmetatable({}, INSTMT) end,
                    __index = function() return nil end,
                })
            end,
        })
    end,
})
S0.task = setmetatable({}, { __index = function(t, k) return function() end end })
S0.warn = function(...) end
S0.tick = os.clock
S0.wait = function() return 0 end
S0.getgenv = function() return S0 end
S0.print = print
__MISS = {}
local __missSet = {}
local function __missRec(kind, name)
    local key = kind .. ":" .. tostring(name)
    if not __missSet[key] then
        __missSet[key] = true
        __MISS[#__MISS + 1] = key
    end
end

local CHUNK = [======[
@@CHUNK@@
]======]

local fn = loadstring(CHUNK, "@nested_capture")
if not fn then
    print("\x01NESTED\x01loadstring-failed")
    return
end
local HEX = [======[
@@HEX@@
]======]
local _buffer, _string = buffer, string
local digits = {}
for i = 0, 15 do
    digits[_string.sub("0123456789abcdef", i + 1, i + 1)] = i
    digits[_string.sub("0123456789ABCDEF", i + 1, i + 1)] = i
end
local _table_create = table.create
print("\x01HEXSTART\x01")
local buf = _buffer.create(#HEX // 2)
for i = 1, #HEX, 2 do
    local hi = digits[_string.sub(HEX, i, i)]
    local lo = digits[_string.sub(HEX, i + 1, i + 1)]
    if hi and lo then _buffer.writeu8(buf, (i - 1) // 2, hi * 16 + lo) end
    if i % 40000 == 1 then print("\x01HEXPROG\x01" .. i) end
end
print("\x01HEXDONE\x01")
print("\x01NESTED\x01buf=" .. buffer.len(buf))
local _type = type
local __PERMISSIVE
__PERMISSIVE = setmetatable({}, {
    __call = function(self, ...) __missRec("call", tostring(self.__pn or "?")) return __PERMISSIVE end,
    __index = function(self, k) __missRec("idx", tostring(self.__pn or "?") .. "." .. tostring(k))
        local child = setmetatable({ __pn = tostring(self.__pn or "?") .. "." .. tostring(k) }, getmetatable(__PERMISSIVE))
        return child end,
    __newindex = function(self, k, v) return nil end,
    __tostring = function() return "shim" end,
    __concat = function(a, b) return "shim" end,
    __add = function(a, b) local n = _type(a) == "number" and a or
        (_type(b) == "number" and b or 0) return n end,
    __sub = function(a, b) local n = _type(a) == "number" and a or
        (_type(b) == "number" and b or 0) return n end,
    __mul = function(a, b) return 0 end,
    __div = function(a, b) return 0 end,
    __mod = function(a, b) return 0 end,
    __unm = function(a) return 0 end,
    __len = function(a) return 0 end,
    __eq = function(a, b) return false end,
    __lt = function(a, b) return false end,
    __le = function(a, b) return false end,
})
S0.require = function(p) return __PERMISSIVE end
__PERMISSIVE_FWD = __PERMISSIVE
local _type, _getmetatable = type, getmetatable
local __hooked = false
local OLDMT = _getmetatable(S0)
local OLDIX = OLDMT and OLDMT.__index or nil
setmetatable(S0, {
    __index = function(t, k)
        if __hooked then return nil end
        __hooked = true
        local v = nil
        if _type(OLDIX) == "function" then v = OLDIX(t, k)
        elseif _type(OLDIX) == "table" then v = OLDIX[k] end
        __hooked = false
        if v ~= nil then return v end
        __missRec("global", tostring(k))
        return __PERMISSIVE
    end,
})
__TM = function(a, f, e, t, s)
    local _type = type
    if _type(e) == "number" and _type(f) == "number" and e - f > 200000 then
        error("TMOVECAP " .. tostring(f) .. ".." .. tostring(e))
    end
    return table.move(a, f, e, t, s)
end
__TC = function(n, ...)
    local _type = type
    if _type(n) == "number" and n > 4000000 then
        error("TCREATECAP " .. tostring(n))
    end
    return table.create(n, ...)
end
__UN = function(a, f, e)
    local _type = type
    if _type(f) == "number" and _type(e) == "number" and e - f > 200000 then
        error("UNPACKCAP")
    end
    return unpack(a, f, e)
end
local __PWNIL_IT = function(_, _) return nil end
__PW = function(t)
    if t == nil then
        print("\x01PWNIL\x01pairs(nil) called")
        return __PWNIL_IT, nil, nil
    end
    return pairs(t)
end
local ok, ret = pcall(fn, buf)
print("\x01NESTED\x01boot-ok=" .. tostring(ok) .. " ret=" .. typeof(ret))
if type(ret) == "function" then
    local ok2, ret2 = pcall(ret, buf)
    print("\x01NESTED\x01chain-ok=" .. tostring(ok2) .. " ret2=" .. typeof(ret2)
          .. " msg=" .. tostring(ret2):sub(1, 160))
    if type(ret2) == "function" then
        local ok3, ret3 = pcall(ret2)
        print("\x01NESTED\x01chain2-ok=" .. tostring(ok3) .. " ret3=" .. typeof(ret3))
    end
end
local function ser(name, t)
    local parts = {}
    for i = 1, #t do parts[i] = tostring(t[i]) end
    print("\x01" .. name .. "\x01" .. #t)
    local acc = {}
    local na = 0
    for i = 1, #t do
        na = na + 1
        acc[na] = parts[i]
        if na >= 2000 then
            print(table.concat(acc, ","))
            acc = {}
            na = 0
        end
    end
    if na > 0 then print(table.concat(acc, ",")) end
    print("\x01" .. name .. "END\x01")
end

if type(__LASTN) == "table" and type(__LASTN[5]) == "userdata" then
    local nb = __LASTN[5]
    local n = buffer.len(nb)
    print("\x01NBUF\x01" .. n)
    local acc = {}
    local na = 0
    local cap = n > 4000000 and 4000000 or n
    for i = 0, cap - 1 do
        acc[na + 1] = string.format("%02x", buffer.readu8(nb, i))
        na = na + 1
        if na >= 1000 then
            print(table.concat(acc))
            acc = {}
            na = 0
        end
    end
    if na > 0 then print(table.concat(acc)) end
    print("\x01NBUFEND\x01")
end
local function serbufhex()
    print("\x01BUFHX\x01" .. buffer.len(buf))
    local n = buffer.len(buf)
    local acc = {}
    local na = 0
    for i = 0, n - 1 do
        local b = buffer.readu8(buf, i)
        acc[na + 1] = string.format("%02x", b)
        na = na + 1
        if na >= 1000 then
            print(table.concat(acc))
            acc = {}
            na = 0
        end
    end
    if na > 0 then print(table.concat(acc)) end
    print("\x01BUFHXEND\x01")
end
serbufhex()
ser("MISS", __MISS)
ser("DQ", __DQ)
ser("DT", __DT)
ser("OH", __OH)
ser("DM", __DM)
ser("DU", __DU)
ser("DO", __DO)
ser("DX", __DX)
ser("DZ", __DZ)
ser("DF", __DF)
ser("PD", __PD)
ser("SD", __SD)
ser("OS", __OS)
ser("CV", __CV)
