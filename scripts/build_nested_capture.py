#!/usr/bin/env python3
"""build_nested_capture.py -- build an instrumented chunk + quiet runner that
records the nested-VM instruction stream (user bar: full devirt).

Records, per nested-VM proto invocation:
  __DQ   flat list of decode quads (J, u, o, x, _) at every decode site
  __DF   flat list of fetches (J, opcode) at the dispatch head
  __CT   constants-table dump: {k, type, tostring} rows (1 level deep)

The 20-second rule applies: the run is bounded by the caller's timeout; the
decode itself must complete fast or the runner is failing anti-tamper.

Usage: build_nested_capture.py <chunk> <nested_entry_src_marker> <outdir>
Writes: <outdir>/instrumented_chunk.luau, <outdir>/runner.luau
"""
import os
import re
import sys

chunk_path, outdir = sys.argv[1], sys.argv[2]
os.makedirs(outdir, exist_ok=True)
raw = open(chunk_path, "rb").read().decode("latin-1")

# ---- locate the nested VM (the function with the 39-op dispatch tree) ----
# its fetch head: `while true do local a_=u[J];`
FETCH = "while true do local a_=u[J];"
assert raw.count(FETCH) == 1, f"fetch head count = {raw.count(FETCH)}"
fetch_at = raw.index(FETCH)

# find the enclosing function start: search backwards for the middle closure
# pattern `return function(...)local R,j,M` right before the fetch head
mid_pat = "return function(...)local R,j,M,k,L,P,W,C,y,q,d,f;local t=v(Z);"
mid_at = raw.rindex(mid_pat, 0, fetch_at)
print(f"middle closure at {mid_at}, fetch at {fetch_at}")

# scope = from middle closure to the end of its outer function; we patch
# within [mid_at, fetch_at + 40000] and verify the patched text parses.

# ---- decode sites inside the nested VM -----------------------------------
REC = "__DQ[#__DQ+1]=J;__DQ[#__DQ+1]=u[J];__DQ[#__DQ+1]=o[J];" \
      "__DQ[#__DQ+1]=x[J];__DQ[#__DQ+1]=_[J];"

# site 1: single decode (op 28): ..._[J]=r(R,117,(X(D(f,14),127)));J-=1;
s1 = "_[J]=r(R,117,(X(D(f,14),127)));J-=1;"
n1 = raw.count(s1)
# site 1b: op 36 constant load -- record (index, type, value)
CV_REC36 = ("if _type2(A)=='table' and A[x[J]]~=nil then "
            "__CV[#__CV+1]=x[J];__CV[#__CV+1]=type(A[x[J]]);"
            "__CV[#__CV+1]=tostring(A[x[J]]); end;")
s36 = "t[o[J]]=A[x[J]];"
n36 = raw.count(s36)
# site 1c: op 22 constant-table load -- record result value
CV_REC22 = "__CV[#__CV+1]=x[J];__CV[#__CV+1]=type(t[o[J]]);__CV[#__CV+1]=tostring(t[o[J]]);"
# t[o[J]] may be nil: tostring(nil) is fine, type(nil) is fine -- no guard needed
s22 = "t[o[J]]=A[x[J]][t[_[J]]];"
n22 = raw.count(s22)
print(f"const sites: op36={n36} op22={n22}")

# site 2: bulk decode loop (op 18): ...u[f]=r(u[f],(X(D(M,21),127)));f=f+1;
s2 = "u[f]=r(u[f],(X(D(M,21),127)));f=f+1;"
n2 = raw.count(s2)
print(f"decode sites: single={n1} bulk={n2}")
assert n1 >= 1 and n2 >= 1, "decode sites not found"

# patch within the nested-VM region only (between mid_at and mid_at+60000)
end_region = raw.index("end,[97]=buffer.len", mid_at) if "[97]=buffer.len" \
    in raw[mid_at:] else len(raw)
region = raw[mid_at:end_region]
region_new = region.replace(s1, s1[:-len("J-=1;")] + REC + "J-=1;")
# bulk loop: record BEFORE f=f+1 uses f (the just-written slot)
region_new = region_new.replace(
    s2, "u[f]=r(u[f],(X(D(M,21),127)));__DQ[#__DQ+1]=f;__DQ[#__DQ+1]=u[f];"
        "__DQ[#__DQ+1]=o[f];__DQ[#__DQ+1]=x[f];__DQ[#__DQ+1]=_[f];f=f+1;")
# fetch recorder: after `local a_=u[J];` record (J, u, o, x, _) in exec
# order; hard fetch cap keeps the run bounded (shim loops otherwise spin)
region_new = region_new.replace(
    FETCH, FETCH + "__NF=(__NF or 0)+1;if __NF>60000 then error('FETCHCAP') end;if __NF%10000==0 then print('\\x01NF\\x01'..__NF) end;"
                   "__DF[#__DF+1]=J;__DF[#__DF+1]=a_;__DF[#__DF+1]=o[J];"
                   "__DF[#__DF+1]=x[J];__DF[#__DF+1]=_[J];")
region_new = region_new.replace(s36, s36[:-1] + ";" + CV_REC36)
region_new = region_new.replace(s22, s22[:-1] + ";" + CV_REC22)
# outer-VM step cap (the familyA interpreter loop): bounded run
OUTERCAP = ("__OC=(__OC or 0)+1;if __OC%500==0 then "
            "print('\\x01OC\\x01'..__OC..' k='.._tostring(k)) end;if __OC>500000 then "
            "error('OUTERCAP') end;")
n_outer = raw.count("while E do if k<=14 then")
print("outer loop sites:", n_outer)
region_new2 = region_new.replace("while E do if k<=14 then",
                                 "while E do " + OUTERCAP + "if k<=14 then")
region_new = region_new2

# constants dump at middle-closure start: record A entries (one level)
CT_DUMP = ("if type(A)=='table' then "
           "for ck,cv in pairs(A) do __CT[#__CT+1]=ck;__CT[#__CT+1]=type(cv);"
           "__CT[#__CT+1]=tostring(cv); if type(cv)=='table' then "
           "for k2,v2 in pairs(cv) do __CT[#__CT+1]=ck..'.'..tostring(k2);"
           "__CT[#__CT+1]=type(v2);__CT[#__CT+1]=tostring(v2); end; end; end; end;")
region_new = region_new.replace(
    "local t=v(Z);", "local t=v(Z);__PN[#__PN+1]=1;"
    "__PN[#__PN+1]=type(A)=='table' and 1 or 0;"
    "__PN[#__PN+1]=type(A)=='table' and #A or -1;"
    "__PN[#__PN+1]=type(H);"
    + CT_DUMP, 1)
n_repl = region_new.count(REC) + region_new.count("__DF[#__DF+1]=a_") \
    + region_new.count("__PN[#__PN+1]=1")
print(f"patched sites in region: {n_repl}")
new = raw[:mid_at] + region_new + raw[end_region:]
# outer-VM step cap: the familyA interpreter loop lives in the chunk HEAD
# (outside the nested-VM region) -- patch the assembled chunk
new = new.replace("while E do if k<=14 then",
                  "while E do " + OUTERCAP + "if k<=14 then")
# the boot state machine (yI): same cap
new = new.replace("while a do if R<=17 then",
                  "while a do " + OUTERCAP + "if R<=17 then")

# ---- sanity: balanced do/end roughly unchanged ---------------------------
for probe in ("__DQ[#__DQ+1]=J;", "__DF[#__DF+1]=J;", "__PN[#__PN+1]=1;"):
    assert probe in new, f"probe missing: {probe}"

new = new.replace("[48]=pairs,", "[48]=__PW,")
# string-decoder loops can get garbage bounds (hang inside ONE vm step)
new = new.replace("for F_=Z_,E_-1,1 do",
                  "if E_-Z_>2000000 then error('STRCAP') end;"
                  "for F_=Z_,E_-1,1 do")
new = new.replace("for N_=u_,Z_-1,4 do",
                  "if Z_-u_>2000000 then error('STRCAP') end;"
                  "for N_=u_,Z_-1,4 do")
new = new.replace("for N_=u_,Z_-1,4 do", "if Z_-u_>2000000 then "
                  "error('STRCAP') end;for N_=u_,Z_-1,4 do")
new = new.replace("[116]=table.move,", "[116]=__TM,")
new = new.replace("[93]=unpack,", "[93]=__UN,")
new = new.replace("[122]=table.create,", "[122]=__TC,")
chunk_out = os.path.join(outdir, "instrumented_chunk.luau")
open(chunk_out, "w", encoding="latin-1", newline="\n").write(new)
print(f"wrote {chunk_out} ({len(new)} bytes)")

# ---- runner ---------------------------------------------------------------
runner = '''-- nested-VM capture runner (20s-rule bounded; quiet stub env)
__DQ = {}
__DF = {}
__CT = {}
__PN = {}
__CV = {}
local SHIMMT = {
    __name = "rbxshim",
    __tostring = function(s) return "rbxshim:" .. tostring(s[0]) end,
    __index = function(s, k) return nil end,
    __call = function(s) return nil end,
}
local function shimctor(name)
    local n = select("#", ...)
    return nil
end
local S0 = getfenv(1)
-- missing-global logger: wrap the script env so unknown reads are recorded

local function shimctor2(name)
    return function(...)
        local n = select("#", ...)
        local t = table.create(n + 1)
        t[0] = name
        for i = 1, n do t[i] = select(i, ...) end
        return setmetatable(t, SHIMMT)
    end
end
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
                    -- Enum.Material.Neon -> a token string; any depth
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
-- generic instance stub: Instance.new(name) -> tagged table with common
-- members (Parent settable, Changed signal stub, Destroy, Connect stubs)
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
S0 tostring = nil

local CHUNK = [======[
@@CHUNK@@
]======]

local fn = loadstring(CHUNK, "@nested_capture")
if not fn then
    print("\\x01NESTED\\x01loadstring-failed")
    return
end
-- rebuild the captured VM data buffer (hex -> buffer)
local HEX = [======[
@@HEX@@
]======]
local _buffer, _string = buffer, string
local digits = _table_create and 0 or 0
digits = {}
for i = 0, 15 do
    digits[_string.sub("0123456789abcdef", i + 1, i + 1)] = i
    digits[_string.sub("0123456789ABCDEF", i + 1, i + 1)] = i
end
local _table_create = table.create
print("\\x01HEXSTART\\x01")
local buf = _buffer.create(#HEX // 2)
for i = 1, #HEX, 2 do
    local hi = digits[_string.sub(HEX, i, i)]
    local lo = digits[_string.sub(HEX, i + 1, i + 1)]
    if hi and lo then _buffer.writeu8(buf, (i - 1) // 2, hi * 16 + lo) end
    if i % 40000 == 1 then print("\\x01HEXPROG\\x01" .. i) end
end
print("\\x01HEXDONE\\x01")
print("\\x01NESTED\\x01buf=" .. buffer.len(buf))
-- permissive fallback: unknown globals become a callable/indexable shim
local _type = type
local __PERMISSIVE
__PERMISSIVE = setmetatable({}, {
    __call = function(self, ...) return __PERMISSIVE end,
    __index = function(self, k) return __PERMISSIVE end,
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
__PW = function(t)
    if t == nil then
        print("\x01PWNIL\x01pairs(nil) called")
        error("PAIRSNIL-TRACE")
    end
    return pairs(t)
end
local ok, ret = pcall(fn, buf)
print("\\x01NESTED\\x01boot-ok=" .. tostring(ok) .. " ret=" .. typeof(ret))
if type(ret) == "function" then
    local ok2, ret2 = pcall(ret, buf)
    print("\\x01NESTED\\x01chain-ok=" .. tostring(ok2) .. " ret2=" .. typeof(ret2)
          .. " msg=" .. tostring(ret2):sub(1, 160))
    if type(ret2) == "function" then
        local ok3, ret3 = pcall(ret2)
        print("\\x01NESTED\\x01chain2-ok=" .. tostring(ok3) .. " ret3=" .. typeof(ret3))
    end
end
-- serialize the recorded data (flat numeric list -> compact text)
local function ser(name, t)
    local parts = {}
    for i = 1, #t do parts[i] = tostring(t[i]) end
    print("\\x01" .. name .. "\\x01" .. #t)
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
    print("\\x01" .. name .. "END\\x01")
end
ser("DQ", __DQ)
ser("DF", __DF)
ser("CT", __CT)
ser("PN", __PN)
ser("CV", __CV)
ser("MISS", __SER_MISS)
'''
runner = runner.replace("@@CHUNK@@", new)
hexdata = open("/home/z/my-project/Charlie-Deobfuscation/work/zain20m/runs/v152_1da214294f01db61_vmbuf_1_1.hex").read().strip()
runner = runner.replace("@@HEX@@", hexdata)
# fix typo
runner = runner.replace("S0 tostring = nil\n", "")
runner = runner.replace("local function shimctor(name)\n    local n = select(\"#\", ...)\n    return nil\nend\n", "")
runner_out = os.path.join(outdir, "runner.luau")
open(runner_out, "w", encoding="latin-1", newline="\n").write(runner)
print(f"wrote {runner_out} ({len(runner)} bytes)")
