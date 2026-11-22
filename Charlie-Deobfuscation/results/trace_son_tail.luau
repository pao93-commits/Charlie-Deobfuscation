-- trace_son_tail.luau -- recover what sample_v150_son does AFTER the SCRIPT_KEY gate.
-- Runs the sample with SCRIPT_KEY preset, EXECUTING unset, and logging proxies on
-- debug / getgenv / game / loadstring / warn / unknown globals.

local __RAW = {
    print = print, tostring = tostring, tonumber = tonumber, type = type,
    pairs = pairs, ipairs = ipairs, pcall = pcall, setfenv = setfenv,
    getfenv = getfenv, loadstring = loadstring, rawget = rawget, setmetatable = setmetatable,
    getmetatable = getmetatable, unpack = unpack, string = string, table = table,
    os = os, select = select, error = error,
}

local srcf = io.open(arg and arg[1] or "luraph-deob/samples/v15_0/sample_v150_son.lua", "r")
local __SOURCE = srcf:read("*a")
srcf:close()
__RAW.print("SRCBYTES " .. #__SOURCE)

local LOG = {}
local function log(kind, detail)
    LOG[#LOG + 1] = kind .. " " .. detail
    if #LOG > 4000 then __RAW.error("log overflow") end
end
local function describe(v)
    local t = __RAW.type(v)
    if t == "string" then
        local s = v
        if #s > 120 then s = s:sub(1, 120) .. "...(" .. #s .. " bytes)" end
        return "str:" .. s:gsub("[%c]", function(c) return string.format("\\x%02x", string.byte(c)) end)
    elseif t == "table" then
        return "table<" .. tostring(v):sub(1, 12) .. ">"
    elseif t == "function" then
        return "fn<" .. tostring(v):sub(1, 12) .. ">"
    end
    return t .. ":" .. __RAW.tostring(v)
end

-- getgenv table: preset SCRIPT_KEY, EXECUTING unset -> gate takes the main path
local GENV = { SCRIPT_KEY = "PROBEKEY" }
setmetatable(GENV, {
    __index = function(t, k) log("genv.read", __RAW.tostring(k)); return __RAW.rawget(t, k) end,
    __newindex = function(t, k, v) log("genv.write", __RAW.tostring(k) .. " = " .. describe(v)); __RAW.rawset(t, k, v) end,
})

-- debug proxy: log every member access, return call-logging functions
local dbgLog = {}
local function dbgfn(name)
    return function(...)
        local n = select("#", ...)
        local parts = {}
        for i = 1, math.min(n, 4) do parts[i] = describe(select(i, ...)) end
        dbgLog[#dbgLog + 1] = name .. "(" .. table.concat(parts, ", ") .. ")#" .. n
        -- plausible 5.1-style returns: nil / table
        if name == "getinfo" then
            return { source = "=Script", short_src = "Script", what = "Lua", name = "main",
                currentline = 1, linedefined = 0, lastlinedefined = 0, nups = 0, nparams = 0,
                isvararg = false, func = nil, ftransfer = 0, ntransfer = 0, nvals = 0, maxstack = 0, namewhat = "" }
        end
        return nil
    end
end
local DEBUG = setmetatable({}, {
    __index = function(t, k)
        log("debug.read", __RAW.tostring(k))
        return dbgfn(__RAW.tostring(k))
    end,
    __newindex = function(t, k, v) log("debug.write", __RAW.tostring(k) .. " = " .. describe(v)) end,
})

-- game proxy with HttpGet logging
local gameObj
gameObj = setmetatable({}, {
    __index = function(t, k)
        log("game.read", __RAW.tostring(k))
        if k == "HttpGet" or k == "GetAsync" then
            return function(_, url)
                log("http.get", describe(url))
                return "print('FAKE-HTTP-BODY')"
            end
        elseif k == "HttpPost" then
            return function(_, url, data)
                log("http.post", describe(url) .. " body=" .. describe(data))
                return ""
            end
        end
        return function() log("game.call", __RAW.tostring(k)) end
    end,
    __newindex = function(t, k, v) log("game.write", __RAW.tostring(k)) end,
})

local function loadstringLogged(src, chunk)
    log("loadstring.call", "#" .. __RAW.tostring(#src) .. " chunk=" .. __RAW.tostring(chunk))
    local fn, err = __RAW.loadstring(src, chunk)
    if fn then
        return function(...)
            log("loaded.run", __RAW.tostring(chunk or "?"))
            return fn(...)
        end
    end
    log("loadstring.err", describe(err))
    return fn, err
end

local ENV = {}
local known = {
    getgenv = function() return GENV end,
    game = gameObj,
    debug = DEBUG,
    loadstring = loadstringLogged,
    warn = function(...) local p = {} for i = 1, select("#", ...) do p[i] = describe(select(i, ...)) end log("warn", table.concat(p, " ")) end,
    print = function(...) local p = {} for i = 1, select("#", ...) do p[i] = describe(select(i, ...)) end log("print", table.concat(p, " ")) end,
    error = function(m, lvl) log("error", describe(m)) __RAW.error(m, lvl) end,
    SCRIPT_KEY = nil,
    bit32 = bit32, buffer = buffer, task = { defer = function(f, ...) log("task.defer", describe(f)); return nil end,
        spawn = function(f, ...) log("task.spawn", describe(f)) end, wait = function(t) log("task.wait", __RAW.tostring(t)); return 0.03 end },
    pcall = pcall, xpcall = xpcall, tostring = tostring, tonumber = tonumber, type = type,
    pairs = pairs, ipairs = ipairs, next = next, unpack = unpack, select = select,
    string = string, table = table, math = math, os = os, setmetatable = setmetatable, getmetatable = getmetatable,
    rawget = rawget, rawset = rawset, rawequal = rawequal, rawlen = rawlen,
    tick = function() return 0 end, time = function() return 0 end, wait = function(t) log("wait", __RAW.tostring(t)); return 0.03 end,
    typeof = function(v) return __RAW.type(v) end,
    getidentified = nil,
    identifyexecutor = function() return "Wave", "1.0" end,
    request = function(o) log("request", describe(type(o) == "table" and (o.Url or o.url) or o)); return { Success = true, StatusCode = 200, Body = "print('FAKE-HTTP-BODY')" } end,
    setclipboard = function(s) log("setclipboard", describe(s)) end,
    writefile = function(a, b) log("writefile", describe(a) .. " " .. describe(b)) end,
    readfile = function(a) log("readfile", describe(a)); return "" end,
    isfile = function(a) log("isfile", describe(a)); return false end,
    queue_on_teleport = function(s) log("queue_on_teleport", describe(s)) end,
    hookfunction = function(a, b) log("hookfunction", describe(a) .. " " .. describe(b)); return a end,
    hookmetamethod = function(...) local p = {} for i = 1, select("#", ...) do p[i] = describe(select(i, ...)) end log("hookmetamethod", table.concat(p, " ")); return nil end,
    getgc = function() return {} end,
    getconnections = function() return {} end,
    firesignal = function() end,
    newproxy = function(x) return newproxy(x) end,
    getfenv = getfenv, setfenv = setfenv,
    coroutine = coroutine,
}
for k, v in pairs(known) do ENV[k] = v end
setmetatable(ENV, {
    __index = function(t, k)
        log("global.read", __RAW.tostring(k))
        return nil
    end,
    __newindex = function(t, k, v)
        log("global.write", __RAW.tostring(k) .. " = " .. describe(v))
        __RAW.rawset(t, k, v)
    end,
})

local fn, err = __RAW.loadstring(__SOURCE, "=tailtrace")
if not fn then
    __RAW.print("LOADSTRING-FAIL " .. __RAW.tostring(err))
    return
end
__RAW.setfenv(fn, ENV)
local ok, e = pcall(fn)
__RAW.print("RUN ok=" .. __RAW.tostring(ok) .. " err=" .. describe(e))
__RAW.print("EVENTS " .. #LOG)
for i = 1, math.min(#LOG, 300) do __RAW.print(i .. "|" .. LOG[i]) end
__RAW.print("DBG-CALLS " .. #dbgLog)
for i = 1, math.min(#dbgLog, 200) do __RAW.print("D" .. i .. "|" .. dbgLog[i]) end
__RAW.print("GENV-FINAL " .. (function()
    local p = {}
    for k, v in __RAW.pairs(GENV) do p[#p + 1] = __RAW.tostring(k) .. "=" .. describe(v) end
    return table.concat(p, "; ")
end)())
