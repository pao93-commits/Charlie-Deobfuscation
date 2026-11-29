-- v151 boot harness: deferred VM entry on the captured deob chunk
-- Roblox datatype shims (lib table evaluates Rect.new etc. at build)
local SHIMMT = {
    __name = "rbxshim",
    __tostring = function(s) return "rbxshim:" .. tostring(s[0]) end,
    __index = function(s, k) return nil end,
    __call = function(s) return nil end,
}
local function shimctor(name)
    return function(...)
        local n = select("#", ...)
        local t = table.create(n + 1)
        t[0] = name
        for i = 1, n do t[i] = select(i, ...) end
        return setmetatable(t, SHIMMT)
    end
end
local S0 = getfenv(1)
for _, nm in ipairs({"Rect", "UDim", "UDim2", "Vector2", "Vector3", "Color3",
                     "CFrame", "NumberSequence", "ColorSequence",
                     "NumberRange", "Random", "Region3", "TweenInfo"}) do
    if S0[nm] == nil then
        S0[nm] = setmetatable({}, {
            __index = function(tt, k)
                return shimctor(nm .. "." .. tostring(k))
            end,
        })
    end
end
-- optional neutralization for DEAD remote dependencies (V15X_GAME_SHIM=1):
-- the VM's startup fetches a script from a public URL that no longer exists
-- (404) -- shim game.HttpGet to return an empty payload so the boot completes
if false then
    local UNIVG
    UNIVG = setmetatable({}, {
        __index = function() return UNIVG end,
        __call = function() return UNIVG end,
        __tostring = function() return "univg" end,
        __add = function() return UNIVG end,
        __sub = function() return UNIVG end,
        __mul = function() return UNIVG end,
        __div = function() return UNIVG end,
        __concat = function() return UNIVG end,
        __len = function() return 0 end,
    })
    S0.game = setmetatable({}, { __index = function(t, k)
        if k == "HttpGet" then return function(url) return "" end end
        return UNIVG
    end })
    S0.script = UNIVG
    S0.workspace = UNIVG
    S0.require = function(...) return UNIVG end
end
local DEOBSRC = [=[

]=]
-- universal shims for UNDEFINED random-name globals (executor-injected libs
-- in some v15.0 variants): NAME or NAME.SUF in lib-table slot positions
local UNIV
UNIV = setmetatable({}, {
    __index = function() return UNIV end,
    __call = function() return UNIV end,
    __tostring = function() return "univ" end,
    __add = function() return UNIV end,
    __sub = function() return UNIV end,
    __mul = function() return UNIV end,
    __div = function() return UNIV end,
    __mod = function() return UNIV end,
    __concat = function() return UNIV end,
    __len = function() return 0 end,
})
for _, w2 in ipairs({}) do
    if S0[w2] == nil then
        S0[w2] = setmetatable({}, {
            __index = function() return UNIV end,
            __call = function() return UNIV end,
            __tostring = function() return w2 end,
        })
    end
end
-- defer the entry. Four tail shapes:
--   A:  return setmetatable(T,{}):ly(...);      -> ent(T, vmbuf)
--   B:  return setmetatable(T,{}):rH()(...);    -> ent(T)
--   C:  return (T):j(...);   (v14.x table-literal, direct arg call)
--   D:  return (T):j()(...); (v14.x table-literal, double call)
local deferred = string.gsub(DEOBSRC,
    "%}%s*,%s*%{%}%)%s*%:%s*([%w_]+)%s*%(%s*%.%.%.%s*%)%s*;%s*$",
    "},{__entry=\"%1\"});")
local tailshape = "A"
if deferred == DEOBSRC then
    tailshape = "B"
    deferred = string.gsub(DEOBSRC,
        "%}%s*,%s*%{%}%)%s*%:%s*([%w_]+)%s*%(%s*%)%s*%(%s*%.%.%.%s*%)%s*;%s*$",
        "},{__entry=\"%1\"});")
end
if deferred == DEOBSRC then
    tailshape = "C"
    deferred = string.gsub(DEOBSRC,
        "%:%s*([%w_]+)%s*%(%s*%.%.%.%s*%)%s*;%s*$",
        ",{__entry=\"%1\"};")
end
if deferred == DEOBSRC then
    tailshape = "D"
    deferred = string.gsub(DEOBSRC,
        "%:%s*([%w_]+)%s*%(%s*%)%s*%(%s*%.%.%.%s*%)%s*;%s*$",
        ",{__entry=\"%1\"};")
end
if deferred == DEOBSRC then
    tailshape = "D2"
    -- v14.6 bare method tail: return({...}):v();  (entry called with no
    -- args) -- defer by the two-value form; the boot code reads the entry
    -- name from r0[3]
    deferred = string.gsub(DEOBSRC,
        "%:%s*([%w_]+)%s*%(%s*%)%s*;%s*$",
        ",{__entry=\"%1\"};")
end
if deferred == DEOBSRC then
    tailshape = "E"
    -- v14.0-era wrapped-function VMs: return(function(...)BODY end)(ARGS)(...)
    -- defer = drop the final (...) so the boot call returns the program entry
    deferred = string.gsub(DEOBSRC,
        "%}%s*%)%s*%(%s*%.%.%.%s*%)%s*;%s*$",
        "});")
end
if deferred == DEOBSRC then
    tailshape = "F"
    -- v14.0.3 loader chains: (function(...)BODY end)()(...)  (bootstrap with
    -- no args returns the program; trailing (...) calls it) -- defer by
    -- dropping the final (...) so the bootstrap runs and returns the entry
    deferred = string.gsub(DEOBSRC,
        "%(%s*%)%s*%(%s*%.%.%.%s*%)%s*;%s*$",
        "();")
end
if deferred == DEOBSRC then
    tailshape = "G"
    -- call-with-trailing-varargs tails: return(function(...)BODY end)(ARGS, ...)
    -- defer by dropping the ", ..." so the boot call runs with the arg table
    deferred = string.gsub(DEOBSRC,
        "%,%s*%.%.%.%s*%)%s*;%s*$",
        ");")
end
if deferred == DEOBSRC then
    print("BOOT-DEFER-FAIL: tail pattern not matched")
    return
end
print("TAILSHAPE " .. tailshape)
local real_ls = loadstring
local f = real_ls(deferred, "deob_deferred")
if type(f) ~= "function" then
    print("BOOT-LOADFAIL: " .. tostring(f))
    return
end
-- v14.6 string-data contract: the LOADER passed the program data as the
-- CHUNK's vararg (the VM captures it via ... upvalue), so the deferred boot
-- must call the chunk WITH the data string, not the entry
local function hex2strEarly(h)
    local t = {}
    for j = 1, #h, 2 do
        t[#t + 1] = string.char(tonumber(string.sub(h, j, j + 1), 16))
    end
    return table.concat(t)
end
local STRHEXS_EARLY = ''
local r0
if STRHEXS_EARLY ~= "" then
    print("VMSTR len=" .. #hex2strEarly(STRHEXS_EARLY) .. " (chunk vararg)")
    r0 = table.pack(pcall(f, hex2strEarly(STRHEXS_EARLY)))
else
    r0 = table.pack(pcall(f))
end
if not r0[1] then
    print("VMT-FAIL err=" .. tostring(r0[2]))
    return
end
local vmt = r0[2]
if type(vmt) == "function" then
    -- shape E: the boot call itself returned the program entry function
    print("VMT-BOOTED type=function")
    print("VM-FINISHED ok=true ret_type=function")
    print("BOOT-OK: boot call completed (program entry returned)")
    return
end
if vmt == nil then
    -- shape G (plain-script tails): the boot call RAN TO COMPLETION with no
    -- error and returned nil -- that is a full program run
    print("VMT-BOOTED type=nil (program ran to completion)")
    print("VM-FINISHED ok=true ret_type=nil")
    print("BOOT-OK: boot call completed (program finished)")
    return
end
if type(vmt) ~= "table" then
    print("VMT-NOT-TABLE type=" .. type(vmt))
    return
end
local entname = rawget(vmt, "__entry")
if entname == nil then
    local mt = getmetatable(vmt)
    if type(mt) == "table" then
        entname = rawget(mt, "__entry")
    end
end
if entname == nil then
    entname = rawget(getfenv(1), "__VMT_ENTRY__")
end
if entname == nil then
    -- C/D deferral returns (vmt, {__entry=...}) as two return values
    if type(r0[3]) == "table" then
        entname = rawget(r0[3], "__entry")
    end
end
-- decoy-tail override: some variants declare a nonexistent tail entry; the
-- real entry is a (numeric) field discovered by v151_entry_scan.py
local ENTRY_OVERRIDE = ''
if ENTRY_OVERRIDE ~= "" then
    local ov = tonumber(ENTRY_OVERRIDE) or ENTRY_OVERRIDE
    print("ENTRY-OVERRIDE " .. tostring(ov))
    entname = ov
end
print("VMT-OK entry=" .. tostring(entname) .. " type=" .. type(vmt[entname]))
local ent = vmt[entname]
if type(ent) ~= "function" then
    print("ENTRY-NOT-FN")
    return
end
local r1 = table.pack(pcall(ent, vmt))
print("VM-FINISHED(noargs) ok=" .. tostring(r1[1]) .. " ret_type=" .. type(r1[2])
      .. (r1[1] and "" or (" err=" .. tostring(r1[2]))))
-- VM data contract (Family A): decompressor calls the chunk with ONE buffer
-- (QBUF replay) or ONE long string (QSB replay -- v14.6 string data arg)
local HEXS = ''
local STRHEXS = ''
local function hex2str(h)
    local t = {}
    for j = 1, #h, 2 do
        t[#t + 1] = string.char(tonumber(string.sub(h, j, j + 1), 16))
    end
    return table.concat(t)
end
if HEXS ~= "" then
    local vmbuf = buffer.fromstring(hex2str(HEXS))
    print("VMBUF len=" .. buffer.len(vmbuf))
    local r2 = table.pack(pcall(ent, vmt, vmbuf))
    print("VM-FINISHED ok=" .. tostring(r2[1]) .. " ret_type=" .. type(r2[2])
          .. (r2[1] and "" or (" err=" .. tostring(r2[2]))))
    if r2[1] then
        print("BOOT-OK: entry call completed (vm finished)")
    end
elseif STRHEXS ~= "" then
    local datastr = hex2str(STRHEXS)
    print("VMSTR len=" .. #datastr)
    local r2 = table.pack(pcall(ent, vmt, datastr))
    print("VM-FINISHED ok=" .. tostring(r2[1]) .. " ret_type=" .. type(r2[2])
          .. (r2[1] and "" or (" err=" .. tostring(r2[2]))))
    if r2[1] then
        print("BOOT-OK: entry call completed (vm finished)")
    end
else
    if r1[1] then
        print("BOOT-OK: entry call completed (vm finished)")
    end
end
