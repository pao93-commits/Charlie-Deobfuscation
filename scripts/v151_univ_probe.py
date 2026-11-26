#!/usr/bin/env python3
"""v151_univ_probe.py -- build the universal-shim payload-call harness from
win_probe.luau: datatype shims become self-filling libraries (any field is a
constructor returning a universal value), so the payload's init can never die
on a missing datatype member.

Usage: python3 v151_univ_probe.py  (writes work/v151/probes/univ_probe.luau)
"""
TPL_IN = "/home/z/my-project/Charlie-Deobfuscation/work/v151/probes/win_probe.luau"
TPL_OUT = "/home/z/my-project/Charlie-Deobfuscation/work/v151/probes/univ_probe.luau"

OLD_SHIMS = """    Vector2 = { new = function(x, y) return { X = x, Y = y } end },
    Vector3 = { new = function(x, y, z) return { X = x, Y = y, Z = z } end },
    Color3 = { new = function(r, g, b) return { R = r, G = g, B = b } end },
    CFrame = { new = function(x, y, z) return { X = x, Y = y, Z = z } end },
    UDim = { new = function(a, b) return { Scale = a, Offset = b } end },
    UDim2 = { new = function(a, b, c, d) return { X = a, Y = b, Z = c, W = d } end },
    Rect = { new = function(a, b, c, d) return { Min = a, Max = b } end },
    Instance = { new = function(class, parent) return fakeInstance(class, parent) end },
    Random = { new = function(seed) return { NextNumber = function() return 0.5 end, NextInteger = function(_, a) return a or 1 end } end },
    TweenInfo = { new = function(t) return { Time = t } end },"""

NEW_SHIMS = """    Instance = { new = function(class, parent) return fakeInstance(class, parent) end },"""

UNIV_DEF = """local __UNIV
__UNIV = setmetatable({}, {
    __index = function() return __UNIV end,
    __call = function() return __UNIV end,
    __tostring = function() return "univ" end,
    __add = function() return __UNIV end,
    __sub = function() return __UNIV end,
    __mul = function() return __UNIV end,
    __div = function() return __UNIV end,
    __unm = function() return __UNIV end,
    __concat = function() return __UNIV end,
})
local function datatypeLib(name)
    return setmetatable({ __lib = name }, {
        __index = function(_, k)
            return function(...)
                return __UNIV
            end
        end,
        __call = function()
            return __UNIV
        end,
    })
end
"""

SIMPLE_PATS = [
    ("Enum", '    Enum = setmetatable({}, { __index = function() return setmetatable({}, { __index = function() return { Name = "EnumItem" } end }) end }),\n'),
    ("Vector2", '    Vector2 = { new = function(x, y) return { X = x, Y = y } end },\n'),
    ("Vector3", '    Vector3 = { new = function(x, y, z) return { X = x, Y = y, Z = z } end },\n'),
    ("Color3", '    Color3 = { new = function(r, g, b) return { R = r, G = g, B = b } end },\n'),
    ("CFrame", '    CFrame = { new = function(x, y, z) return { X = x, Y = y, Z = z } end },\n'),
    ("UDim", '    UDim = { new = function(a, b) return { Scale = a, Offset = b } end },\n'),
    ("UDim2", '    UDim2 = { new = function(a, b, c, d) return { X = a, Y = b, Z = c, W = d } end },\n'),
    ("Rect", '    Rect = { new = function(a, b, c, d) return { Min = a, Max = b } end },\n'),
    ("Random", '    Random = { new = function(seed) return { NextNumber = function() return 0.5 end, NextInteger = function(_, a) return a or 1 end } end },\n'),
    ("TweenInfo", '    TweenInfo = { new = function(t) return { Time = t } end },\n'),
    ("Region3", '    Region3 = { new = function(a, b) return { CFrame = a } end },\n'),
    ("Ray", '    Ray = { new = function(a, b) return { Origin = a, Direction = b } end },\n'),
    ("Font", '    Font = { new = function(a) return { Name = tostring(a) } end },\n'),
    ("Faces", '    Faces = { new = function(...) return { Front = true, Top = true } end },\n'),
    ("NumberRange", '    NumberRange = { new = function(a, b) return { Min = a, Max = b } end },\n'),
    ("ColorSequence", '    ColorSequence = { new = function() return {} end },\n'),
    ("NumberSequence", '    NumberSequence = { new = function(a) return {} end },\n'),
    ("NumberSequenceKeypoint", '    NumberSequenceKeypoint = { new = function(a, b, c) return { Time = a, Value = b } end },\n'),
    ("Path2DControlPoint", '    Path2DControlPoint = { new = function(a) return { Position = a } end },\n'),
    ("Vector2int16", '    Vector2int16 = { new = function(x, y) return { X = x, Y = y } end },\n'),
]


def main():
    tpl = open(TPL_IN, encoding="latin1").read()
    assert OLD_SHIMS in tpl
    tpl = tpl.replace(OLD_SHIMS, UNIV_DEF + NEW_SHIMS)
    for name, pat in SIMPLE_PATS:
        if pat in tpl:
            tpl = tpl.replace(pat, '    %s = datatypeLib("%s"),\n' % (name, name))
    open(TPL_OUT, "w", encoding="latin1").write(tpl)
    print("built", TPL_OUT, len(tpl))


if __name__ == "__main__":
    main()
