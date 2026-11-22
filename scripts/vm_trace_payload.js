'use strict';
// vm_trace.js v2 -- instrument a captured Luraph VM chunk.
// Transforms `return setmetatable({...},{}):ly(...)` into a chunk-local
// instrumentation: wrap every function field of the state table (state
// dispatchers + builtin slots), log all calls, dump the state table at end.
// usage: node scripts/vm_trace.js <key> [--maxlog N]
const path = require('path');
const fs = require('fs');
const { spawnSync } = require('child_process');
const ROOT = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';
const RES = '/home/z/my-project/Charlie-Deobfuscation/results';
const CAP = path.join(RES, 'decomp_all');

const KEY = process.argv[2];
if (!KEY) { console.error('usage: vm_trace_payload.js <key>'); process.exit(1); }
const FILES = {
  v152_3: 'samples/v15_2/sample_v152_3.lua',
  v151_2153b: 'samples/v15_1/sample_v151_2153b779fa7a87f2.lua',
  v151_390ea: 'samples/v15_1/sample_v151_390ea6acb88b8f9f.lua',
  v151_cf96: 'samples/v15_1/sample_v151_cf96f658de290478.lua',
  v151_e20f: 'samples/v15_1/sample_v151_e20f3887d419069f.lua',
  v152_4: 'samples/v15_2/sample_v152_4.lua',
  v152_1: 'samples/v15_2/sample_v152_1.lua',
  v152_2: 'samples/v15_2/sample_v152_2.lua',
  v152_5: 'samples/v15_2/sample_v152_5.lua',
  v152_6: 'samples/v15_2/sample_v152_6.lua',
  v147: 'samples/v14_7/sample_v147_a.lua',
  v148: 'samples/v14_8/sample_v148_a.lua',
  v149: 'samples/v14_9/sample_v149_a.lua',
  v150_dispatch: 'samples/v15_0/sample_v150_dispatch.lua',
  v151_5e5dcf: 'samples/v15_1/sample_v151_5e5dcf27e9390a08.lua',
  v151_6a35e9: 'samples/v15_1/sample_v151_6a35e90516a17661.lua',
  v151_99ba87: 'samples/v15_1/sample_v151_99ba879f8b2ec51c.lua',
};
const wd = path.join(CAP, KEY);
fs.mkdirSync(wd, { recursive: true });
const chunk = fs.readFileSync(path.join(ROOT, FILES[KEY]), 'latin1');
const bufHex = '';

function longBracket(s) {
  let maxRun = 0, run = 0;
  for (const c of s) { if (c === '=') { run++; maxRun = Math.max(maxRun, run); } else run = 0; }
  const eq = '='.repeat(maxRun + 1);
  return '[' + eq + '[' + s + ']' + eq + ']';
}

const tailM = /\):([A-Za-z]\w*)\(\)(\(\.\.\.\));\s*$/.exec(chunk) || /\):([A-Za-z]\w*)\((\.\.\.)\);\s*$/.exec(chunk);
if (!tailM) { console.error('chunk tail does not match :<main>(...); pattern'); process.exit(1); }
const MAINFN = tailM[1];
const INDIRECT = Boolean(tailM[2] && tailM[2].startsWith('(\('));
let body = chunk.replace(/return setmetatable\(/, 'local __T = setmetatable(').replace(tailM[0], ')');
console.error(`main fn: ${MAINFN}`);

const INSTR = [];
INSTR.push(`
local __INDIRECT = true;
local __LOG = {} local __IDS = setmetatable({}, { __mode = "k" }) local __NEXTID = 0 local __MAXLOG = __MAXLOG or 4000000
local function __id(v) local i = __IDS[v] if not i then __NEXTID += 1 i = __NEXTID __IDS[v] = i end return "t" .. i end
local __fullstr = function(v) return string.format("%q", v) end
local __DUMPFIRED = false
local function __sv(v)
  local t = type(v)
  if t == "number" then return tostring(v) end
  if t == "string" then if #v > 80 then return "s(" .. #v .. "):" .. v:sub(1, 80):gsub("%c", " ") end return "s(" .. #v .. "):" .. v:gsub("%c", " ") end
  if t == "buffer" then return "buf(" .. buffer.len(v) .. ")" end
  if t == "table" then return __id(v) .. "#" .. #v end
  if t == "function" then return "fn" .. __id(v) end
  if t == "nil" then return "nil" end
  if t == "boolean" then return tostring(v) end
  if t == "thread" then return "th" .. __id(v) end
  if t == "vector" then return "vec" end
  return t
end
local __WLOG = {}
local __RUNMODE = false
local function __watchtbl(t, tag)
  __IDS[t] = __NEXTID + 1 __NEXTID += 1
  __WLOG[#__WLOG + 1] = "C " .. __IDS[t] .. "|" .. tostring(tag)
  return setmetatable(t, {
    __newindex = function(tt, k, v)
      local kt = type(k)
      if kt == "number" or kt == "string" then
        local vs = type(v) == "string" and __fullstr(v) or __sv(v)
        __WLOG[#__WLOG + 1] = "W " .. __IDS[tt] .. "|" .. tostring(k) .. "|" .. vs
      end
      rawset(tt, k, v)
    end,
    __index = function(tt, k)
      local v = rawget(tt, k)
      if v == nil and __TRACEON then
        v = __STUBS[k]
        if v == nil and type(k) == "string" then v = __GE2[k] end
        if v == nil and type(k) == "string" and #__GLG < 400 then
          local _l = "W? " .. __IDS[tt] .. "|" .. tostring(k)
          __GLG[#__GLG + 1] = _l
        end
      end
      return v
    end,
  })
end
local function __mkwatch(n)
  return __watchtbl(table.create(n), n)
end
local __RUNCNT = 0
local __BITHOT = { [9]=1,[32]=1,[48]=1,[74]=1,[78]=1,[89]=1,[98]=1,[115]=1,[117]=1,[127]=1,[51]=1,[120]=1,[84]=1 }
local __TRACE = {}
local __TRACEON = false
__U8CNT = 0
__U8LOG = nil
__RLOG = nil
__BUFID = {}
__BUFIDS = {}
__RCNT = {}
local __SKIPLOG = { [6]=1,[7]=1,[38]=1,[43]=1,[85]=1,[114]=1,[51]=1,[120]=1,[84]=1,[21]=1,[36]=1,[26]=1,[77]=1,[40]=1,[80]=1,[24]=1,[88]=1,[3]=1,[93]=1,[118]=1,[119]=1,[106]=1,[45]=1,[10]=1,[15]=1,[87]=1,[103]=1,[97]=1,[123]=1,[59]=1,[76]=1,[82]=1 }
local function __wrapAPI(f, name)
  return function(...)
    if __TRACEON then
      __RUNCNT += 1
      local nk = tonumber(name)
      if not __SKIPLOG[nk] and #__TRACE < 400000 then
        local a = {}
        for i = 1, select("#", ...) do a[i] = __sv((select(i, ...))) end
        local line1 = ">A " .. name .. "|" .. table.concat(a, "|")
        __TRACE[#__TRACE + 1] = line1
        print(line1 .. string.rep(" ", 4100 - (#line1 % 4100)))
        local r = table.pack(f(...))
        local b = {}
        for i = 1, r.n do b[i] = __sv(r[i]) end
        local line2 = "<A " .. name .. "|" .. table.concat(b, "|")
        __TRACE[#__TRACE + 1] = line2
        print(line2 .. string.rep(" ", 4100 - (#line2 % 4100)))
      end
      return f(...)
    end
    return f(...)
  end
end
local function __wrap72(f)
  return function(buf, pos)
    local v = f(buf, pos)
    if __TRACEON and #__TRACE < 3000000 then
      __TRACE[#__TRACE + 1] = "U8 " .. __sv(buf) .. "|" .. tostring(pos) .. "=" .. tostring(v)
    end
    return v
  end
end
local function __wrap(f, name)
  return function(...)
    if __TRACEON then
      __RUNCNT += 1
      if __RUNCNT % 150000 == 0 then
        local m = "\\0P " .. __RUNCNT .. " tr=" .. #__TRACE .. " u8=" .. __U8CNT
        print(m .. string.rep(" ", 4100 - #m))
      end
      return f(...)
    end
    __RUNCNT += 1
    if not __DUMPFIRED and type(__DUMPAT) == "number" and __RUNCNT >= __DUMPAT then
      __DUMPFIRED = true
      __dumpBufs()
    end
    if __RUNCNT % 150000 == 0 then
      local m = "\\0P ph1 slot=" .. name .. " n=" .. __RUNCNT
      print(m .. string.rep(" ", 4100 - (#m % 4100)))
    end
    if type(__WSTART) == "number" and __RUNCNT > __WSTART and __RUNCNT < __WSTART + (type(__WLEN) == "number" and __WLEN or 4000) then
      local a = {}
      for i = 1, math.min(select("#", ...), 4) do a[i] = __sv((select(i, ...))) end
      local m2 = "\\0D " .. name .. "|" .. table.concat(a, "|")
      print(m2 .. string.rep(" ", 4100 - (#m2 % 4100)))
    end
    if __RUNCNT % 10000 == 0 then
      local a = {}
      for i = 1, math.min(select("#", ...), 3) do a[i] = __sv((select(i, ...))) end
      local m2 = "\\0C " .. name .. "|" .. table.concat(a, "|")
      print(m2 .. string.rep(" ", 4100 - (#m2 % 4100)))
    end
    if #__LOG < __MAXLOG then
      local a = {}
      for i = 1, select("#", ...) do a[i] = __sv((select(i, ...))) end
      __LOG[#__LOG + 1] = ">" .. name .. "|" .. table.concat(a, "|")
      local r = table.pack(f(...))
      local b = {}
      for i = 1, r.n do b[i] = __sv(r[i]) end
      __LOG[#__LOG + 1] = "<" .. name .. "|" .. table.concat(b, "|")
      return table.unpack(r, 1, r.n)
    end
    return f(...)
  end
end
local function __dumpTbl(t, name, depth, maxd, budget)
  if depth > maxd or budget.n <= 0 then return end
  local keys = {}
  for k, v in pairs(t) do keys[#keys + 1] = k end
  table.sort(keys, function(a, b)
    local ta, tb = type(a), type(b)
    if ta ~= tb then return ta == "number" end
    if ta == "number" then return a < b end
    return tostring(a) < tostring(b)
  end)
  for _, k in ipairs(keys) do
    budget.n -= 1
    if budget.n <= 0 then __LOG[#__LOG + 1] = "D " .. name .. " ...TRUNCATED" return end
    local v = t[k]
    local vt = type(v)
    if vt == "table" and depth < maxd then
      __LOG[#__LOG + 1] = "D " .. name .. "." .. tostring(k) .. " = table#" .. #v
      __dumpTbl(v, name .. "." .. tostring(k), depth + 1, maxd, budget)
    elseif vt == "function" or vt == "thread" then
      __LOG[#__LOG + 1] = "D " .. name .. "." .. tostring(k) .. " = " .. vt
    elseif vt == "string" then
      local s = v
      if #s > 120 then s = "s(" .. #s .. "):" .. s:sub(1, 120):gsub("%c", " ") else s = "s(" .. #s .. "):" .. s end
      __LOG[#__LOG + 1] = "D " .. name .. "." .. tostring(k) .. " = " .. s
    elseif vt == "vector" then
      __LOG[#__LOG + 1] = "D " .. name .. "." .. tostring(k) .. " = vec"
    else
      __LOG[#__LOG + 1] = "D " .. name .. "." .. tostring(k) .. " = " .. __sv(v)
    end
  end
end
local function __dumpAll()
  __LOG[#__LOG + 1] = "U8META " .. table.concat(__BUFIDS and (function() local a = {} for i, b in ipairs(__BUFIDS) do a[i] = __sv(b) end return a end)() or {}, "|")
  __LOG[#__LOG + 1] = "U8CNT " .. tostring(__U8CNT)
  if __RLOG then
    __LOG[#__LOG + 1] = "RLOG-BEGIN " .. #__RLOG
    for i = 1, #__RLOG do __LOG[#__LOG + 1] = "R " .. __RLOG[i] end
    __LOG[#__LOG + 1] = "RLOG-END"
  end
  if __U8LOG then
    __LOG[#__LOG + 1] = "U8LOG-BEGIN " .. #__U8LOG
    for i = 1, #__U8LOG do __LOG[#__LOG + 1] = "U8 " .. __U8LOG[i] end
    __LOG[#__LOG + 1] = "U8LOG-END"
  end
  __LOG[#__LOG + 1] = "DUMP-BEGIN"
  __dumpTbl(__T, "T", 1, 4, { n = 400000 })
  __LOG[#__LOG + 1] = "DUMP-END"
  __LOG[#__LOG + 1] = "WLOG-BEGIN"
  for i = 1, #__WLOG do __LOG[#__LOG + 1] = __WLOG[i] end
  __LOG[#__LOG + 1] = "WLOG-END"
end
for k, v in pairs(__T) do
  if type(v) == "function" then
    if false then
    elseif k == 115 then
    elseif k == 115 then
      local origw = v
      __W32N = 0 __W32MIN = math.huge __W32MAX = -1
      __T[k] = function(buf, pos, val)
        __W32N += 1
        if pos < __W32MIN then __W32MIN = pos end
        if pos > __W32MAX then __W32MAX = pos end
        if __W32N % 2000000 == 0 then
          local m = "\\0W32 n=" .. __W32N .. " min=" .. __W32MIN .. " max=" .. __W32MAX .. " bufsz=" .. tostring(buffer.len and buffer.len(buf) or "?")
          print(m .. string.rep(" ", 4100 - (#m % 4100)))
        end
        return origw(buf, pos, val)
      end
    elseif k == 31 then
      local orig31 = v
      __T[k] = function(n, ...)
        local r = orig31(n, ...)
        if not __TRACEON and type(r) == "table" and rawget(__IDS, r) == nil then
          return __watchtbl(r, n)
        end
        return r
      end
    elseif type(k) == "number" and __BITHOT[k] then
      -- hot builtin: leave raw during run; wrap only for parse phase
      local orig = v
      __T[k] = function(...)
        __RUNCNT += 1
        if __TRACEON then
          if __RUNCNT % 150000 == 0 then
            local m = "\\0P " .. __RUNCNT .. " tr=" .. #__TRACE .. " u8=" .. __U8CNT
            print(m .. string.rep(" ", 4100 - #m))
          end
          return orig(...)
        end
        return __wrap(orig, tostring(k))(...)
      end
    elseif k == 72 then
      local orig = v
      local __BUFIDS_N = 0
      __T[k] = function(buf, pos)
        local r = orig(buf, pos)
        __U8CNT += 1
        __LASTU8 = pos
        if __TRACEON and __U8LOG and #__U8LOG < 120000 then
          local id = __BUFID[buf]
          if not id then __BUFIDS_N = (__BUFIDS_N or 0) + 1 __BUFID[buf] = "b" .. __BUFIDS_N end
          local line = (id or "?") .. "|" .. pos .. "=" .. r
          __U8LOG[#__U8LOG + 1] = line
          if #__U8LOG % 200 == 0 then
            print(table.concat(__U8LOG, ";", #__U8LOG - 199, #__U8LOG) .. string.rep(" ", 200))
          end
        end
        return r
      end
    elseif k == 45 or k == 15 or k == 10 or k == 87 or k == 103 or k == 97 or k == 123 then
      local origx = v
      __T[k] = function(a, b, ...)
        if __TRACEON and type(b) == "number" and b > 20000000 then
          error("HUGE-ALLOC slot" .. k .. "(" .. tostring(a):sub(1, 40) .. ", " .. b .. ")")
        end
        return origx(a, b, ...)
      end
    elseif k == 16 or k == 3 then
      -- buffer.create / buffer.fromstring: register every buffer for dumps
      local origb = v
      __T[k] = function(...)
        local r = origb(...)
        if type(r) == "userdata" or type(r) == "buffer" then
          __BUFREG_N = (__BUFREG_N or 0) + 1
          __BUFREG[r] = __BUFREG_N
        end
        return r
      end
    elseif type(k) == "number" then
      __T[k] = __wrapAPI(v, tostring(k))
    else
      __T[k] = __wrap(v, tostring(k))
    end
  end
end
__BUFREG = {}
__BUFREG_N = 0
__dumpBufs = function()
  local hexs = {"0","1","2","3","4","5","6","7","8","9","a","b","c","d","e","f"}
  for buf, id in pairs(__BUFREG) do
    local len = buffer.len(buf)
    print("\\0BUFREG " .. id .. " " .. len .. string.rep(" ", 4080))
    local chars = {}
    for i = 0, len - 1 do
      local v = buffer.readu8(buf, i)
      chars[#chars + 1] = hexs[(v // 16) + 1] .. hexs[(v % 16) + 1]
      if #chars == 200 then
        local line = table.concat(chars)
        print("\\0BX " .. line .. string.rep(" ", 4100 - (410 + #line)))
        chars = {}
      end
    end
    if #chars > 0 then
      local line = table.concat(chars)
      print("\\0BX " .. line .. string.rep(" ", 4100 - (410 + #line)))
    end
    print("\\0BUFEND " .. id .. string.rep(" ", 4080))
  end
end
local __lyok, __lyres
if __INDIRECT then
  local f = __T:${MAINFN}()
  if type(f) == "function" then __lyok, __lyres = pcall(function(...) return table.pack(f(...)) end)
  else __lyok, __lyres = false, "no fn returned" end
else
  __lyok, __lyres = pcall(function(...) return table.pack(__T:${MAINFN}(...)) end)
end
local __r = __lyok and __lyres or table.pack(nil, __lyres)
__LOG[#__LOG + 1] = "LYERR " .. tostring(__lyres)
print("\\0PHASE ly-done ret=" .. (type(__r[1]) or "?") .. string.rep(" ", 4060))
__TRACEON = true
__U8LOG = {}
__RLOG = nil
local __rr
if type(__r[1]) == "function" then
  print("\\0PHASE run-start" .. string.rep(" ", 4070))
  __rr = table.pack(pcall(__r[1]))
  print("\\0PHASE run-end " .. tostring(__rr[1]) .. string.rep(" ", 4060))
  __TRACE[#__TRACE + 1] = "RUNRET " .. (function() local a = {} for i = 1, __rr.n do a[i] = type(__rr[i]) == "string" and __fullstr(__rr[i]) or __sv(__rr[i]) end return table.concat(a, "|") end)()
end
__TRACEON = false
__dumpAll()
__LOG[#__LOG + 1] = "GLG-BEGIN"
for i = 1, #__GLG do __LOG[#__LOG + 1] = __GLG[i] end
__LOG[#__GLG and #__GLG or 0 + #__LOG] = "GLG-END"
__LOG[#__LOG + 1] = "TRACE-BEGIN"
for i = 1, #__TRACE do __LOG[#__LOG + 1] = __TRACE[i] end
__LOG[#__LOG + 1] = "TRACE-END"
__LOG[#__LOG + 1] = "LYRET " .. (function() local a = {} for i = 1, __r.n do a[i] = __sv(__r[i]) end return table.concat(a, "|") end)()
print("\\0DONE ok=true nlog=" .. #__LOG .. " nwlog=" .. #__WLOG)
for i = 1, #__LOG do print("\\0L " .. __LOG[i]) end
return table.unpack(__r, 1, __r.n)
`);

const datatypes = fs.readFileSync(path.join(ROOT, 'runtime', 'datatypes.luau'), 'latin1');
const h = [];
h.push('--!nocheck');
h.push('local __GE = getfenv()');
h.push('local __DT_SRC = ' + longBracket(datatypes));
h.push('pcall(function() local __DT = loadstring(__DT_SRC)() for k, v in __DT do if type(k) == "string" then __GE[k] = v end end end)');
h.push('if not __GE.Vector3 then __GE.Vector3 = { new = function(x, y, z) return vector.create(x or 0, y or 0, z or 0) end } end');
h.push('__GE.task = { spawn = function(f, ...) local a = table.pack(...) local co = coroutine.create(function() f(table.unpack(a, 1, a.n)) end) coroutine.resume(co) return co end, defer = function(f, ...) local a = table.pack(...) local co = coroutine.create(function() f(table.unpack(a, 1, a.n)) end) coroutine.resume(co) return co end, delay = function(d, f, ...) local a = table.pack(...) local co = coroutine.create(function() f(table.unpack(a, 1, a.n)) end) coroutine.resume(co) return co end, wait = function() if coroutine.isyieldable() then coroutine.yield() end return 0 end, cancel = function(co) if type(co) == "thread" then pcall(coroutine.close, co) end end }');
h.push('__GE.Instance = { new = function(cn) return setmetatable({}, {}) end }');
h.push('__GE.identifyexecutor = function() return "Wave" end');
h.push('__GE.Random = Random or { new = function(seed) return { NextNumber = function(self, a, b) if a then return (a + b) / 2 end return 0.5 end, NextInteger = function(self, a, b) return a end } end }');
const _mlIdx = process.argv.indexOf('--maxlog');
h.push('__MAXLOG = ' + (parseInt(_mlIdx >= 0 ? process.argv[_mlIdx + 1] : '4000000', 10) || 4000000));
const _wsIdx = process.argv.indexOf('--wstart');
h.push('__WSTART = ' + (_wsIdx >= 0 ? parseInt(process.argv[_wsIdx + 1], 10) : 'nil'));
const _wlIdx = process.argv.indexOf('--wlen');
h.push('__WLEN = ' + (_wlIdx >= 0 ? parseInt(process.argv[_wlIdx + 1], 10) : '4000'));
const _daIdx = process.argv.indexOf('--dumpat');
h.push('__DUMPAT = ' + (_daIdx >= 0 ? parseInt(process.argv[_daIdx + 1], 10) : 'nil'));
h.push('local __CHUNK = ' + longBracket(body + INSTR.join('\n')));
h.push('local __fn = loadstring(__CHUNK)');
h.push('local __GE2 = getfenv()');
h.push('__STUBS = {}');
h.push('local function __stubfn(name) return function() return true end end');
h.push('__STUBS.islclosure = function() return true end');
h.push('__STUBS.iscclosure = function() return true end');
h.push('__STUBS.is_l_closure = function() return true end');
h.push('__STUBS.is_c_closure = function() return true end');
h.push('__STUBS.checkcaller = function() return true end');
h.push('__STUBS.isexecutorfunction = function() return true end');
h.push('__STUBS.identifyexecutor = function() return "Wave" end');
h.push('__STUBS.getexecutorname = function() return "Wave" end');
h.push('__STUBS.hookfunction = function(old, new) return old end');
h.push('__STUBS.hookmetamethod = function() return function() end end');
h.push('__STUBS.newcclosure = function(f) return f end');
h.push('__STUBS.getcallingscript = function() return nil end');
h.push('__STUBS.getgenv = function() return __GE2 end');
h.push('__STUBS.getrenv = function() return __GE2 end');
h.push('__STUBS.setclipboard = function() end');
h.push('__STUBS.setrbxclipboard = function() end');
h.push('__STUBS.request = function() return { StatusCode = 200, Body = "{}", Success = true } end');
h.push('__STUBS.http_request = __STUBS.request');
h.push('__STUBS.httpget = function() return "{}" end');
h.push('__STUBS.gethttpproxy = function() return nil end');
h.push('__STUBS.writefile = function() end');
h.push('__STUBS.readfile = function() return "" end');
h.push('__STUBS.isfile = function() return false end');
h.push('__STUBS.listfiles = function() return {} end');
h.push('__STUBS.queue_on_teleport = function() end');
h.push('__STUBS.getfunctions = function() return {} end');
h.push('__STUBS.getloadedmodules = function() return {} end');
h.push('__STUBS.messagebox = function() end');
h.push('__STUBS.fireclickdetector = function() end');
h.push('__STUBS.firetouchinterest = function() end');
h.push('__STUBS.getconnections = function() return {} end');
h.push('__STUBS.crypt = { hash = function() return "" end, base64 = { encode = function() return "" end, decode = function() return "" end } }');
h.push('__STUBS.websocket = { connect = function() return nil end }');
h.push('__STUBS.cache = { replace = function() end, invalidate = function() end, iscached = function() return false end }');
h.push('__STUBS.debug = {');
h.push('  info = function() return {} end,');
h.push('  traceback = function() return "stack traceback:" end,');
h.push('  getinfo = function(f, what)');
h.push('    return { source = "=[C]", short_src = "[C]", what = "C", currentline = 0, nparams = 0, linedefined = 0, lastlinedefined = 0, isvararg = true, namewhat = "", name = "", func = f, nups = 0, nvals = 0, maxstack = 0 }');
h.push('  end,');
h.push('  getlocal = function() return nil end,');
h.push('  setlocal = function() return nil end,');
h.push('  getupvalue = function() return nil end,');
h.push('  setupvalue = function() return nil end,');
h.push('  getregistry = function() return {} end,');
h.push('  getconstants = function() return {} end,');
h.push('  getproto = function() return nil end,');
h.push('  getprotos = function() return {} end,');
h.push('  getstack = function() return nil end,');
h.push('  setstack = function() end,');
h.push('  getcallbacks = function() return {} end,');
h.push('};');
h.push('__STUBS.bit = bit32');
h.push('__STUBS.wait = function() end');
h.push('__STUBS.rgb = function() return Color3.new(0, 0, 0) end');
h.push('__GE2.getgenv = __STUBS.getgenv');
h.push('__GE2.islclosure = __STUBS.islclosure');
h.push('__GE2.iscclosure = __STUBS.iscclosure');
h.push('__GE2.checkcaller = __STUBS.checkcaller');
h.push('__GE2.identifyexecutor = __STUBS.identifyexecutor');
h.push('__GE2.getexecutorname = __STUBS.getexecutorname');
h.push('__GE2.hookfunction = __STUBS.hookfunction');
h.push('__GE2.hookmetamethod = __STUBS.hookmetamethod');
h.push('__GE2.newcclosure = __STUBS.newcclosure');
h.push('__GE2.getcallingscript = __STUBS.getcallingscript');
h.push('__GE2.getrenv = __STUBS.getrenv');
h.push('__GE2.setclipboard = __STUBS.setclipboard');
h.push('__GE2.setrbxclipboard = __STUBS.setrbxclipboard');
h.push('__GE2.request = __STUBS.request');
h.push('__GE2.http_request = __STUBS.http_request');
h.push('__GE2.httpget = __STUBS.httpget');
h.push('__GE2.writefile = __STUBS.writefile');
h.push('__GE2.readfile = __STUBS.readfile');
h.push('__GE2.isfile = __STUBS.isfile');
h.push('__GE2.listfiles = __STUBS.listfiles');
h.push('__GE2.queue_on_teleport = __STUBS.queue_on_teleport');
h.push('__GE2.crypt = __STUBS.crypt');
h.push('__GE2.websocket = __STUBS.websocket');
h.push('__GE2.cache = __STUBS.cache');
h.push('__GE2.wait = __STUBS.wait');
h.push('__GE2.rgb = __STUBS.rgb');
h.push('__GE2.is_l_closure = __STUBS.is_l_closure');
h.push('__GE2.is_c_closure = __STUBS.is_c_closure');
h.push('__GE2.isexecutorfunction = __STUBS.isexecutorfunction');
h.push('__GE2.gethttpproxy = __STUBS.gethttpproxy');
h.push('__GE2.getfunctions = __STUBS.getfunctions');
h.push('__GE2.getloadedmodules = __STUBS.getloadedmodules');
h.push('__GE2.messagebox = __STUBS.messagebox');
h.push('__GE2.fireclickdetector = __STUBS.fireclickdetector');
h.push('__GE2.firetouchinterest = __STUBS.firetouchinterest');
h.push('__GE2.getconnections = __STUBS.getconnections');
h.push('__GE2.debug = __STUBS.debug');
h.push('__GLG = {}');
h.push('__GREC = 0');
h.push('local __PROXYENV = setmetatable({}, {');
h.push('  __index = function(t, k)');
h.push('    local v = __GE2[k]');
h.push('    if v == nil then v = __STUBS[k] end');
h.push('    if v == nil and type(k) == "string" then');
h.push('      if #__GLG < 400 then __GLG[#__GLG + 1] = "G?" .. tostring(k) end');
h.push('      if type(k) == "string" and __GREC < 4000 then __GREC += 1 local _l = "G? " .. tostring(k) print(_l .. string.rep(" ", 4100 - (#_l % 4100))) end');
h.push('      v = __AUTOPROXY("g:" .. tostring(k))');
h.push('    elseif type(k) == "string" and type(v) == "function" then');
h.push('      local f = v');
h.push('      v = function(...) if type(k) == "string" and __GREC < 4000 then __GREC += 1 local a = {} for i = 1, math.min(select("#", ...), 3) do a[i] = __SVF((select(i, ...))) end local _l = "G> " .. k .. "|" .. table.concat(a, "|") print(_l .. string.rep(" ", 4100 - (#_l % 4100))) end return f(...) end');
h.push('    end');
h.push('    rawset(t, k, v)');
h.push('    return v');
h.push('  end,');
h.push('  __newindex = function(t, k, v) if #__GLG < 200000 then __GLG[#__GLG + 1] = "G=" .. tostring(k) .. "=" .. __SVF(v) end rawset(__GE2, k, v) end,');
h.push('})');
h.push('if setfenv then setfenv(__fn, __PROXYENV) end');
h.push('__SVF = function(v) local t = type(v) if t == "string" then return "\\x27" .. v:sub(1, 60) .. "\\x27" elseif t == "table" then return "tbl" elseif t == "function" then return "fn" else return tostring(v) end end');
h.push('__AUTOPROXY = function(path)');
h.push('  return setmetatable({}, {');
h.push('    __index = function(t, k) return __AUTOPROXY(path .. "." .. tostring(k)) end,');
h.push('    __call = function(t, ...) __GLG[#__GLG + 1] = "C!" .. path .. "(...)" return __AUTOPROXY(path .. "()") end,');
h.push('    __newindex = function(t, k, v) __GLG[#__GLG + 1] = "A " .. path .. "." .. tostring(k) end,');
h.push('  })');
h.push('end');
h.push('local __buf = buffer.create(' + (bufHex.length / 2) + ')');
if (bufHex) {
  h.push('local __hx = "' + bufHex + '"');
  h.push('for i = 1, #__hx, 2 do buffer.writeu8(__buf, (i - 1) / 2, tonumber(__hx:sub(i, i + 1), 16)) end');
}
h.push('print("\\0PHASE harness-start" .. string.rep(" ", 4080))');
h.push('local __ok, __err = pcall(__fn, __buf)');
h.push('if not __ok then print("\\0DONE ok=false err=" .. tostring(__err):sub(1, 300)) end');
const hpath = path.join(wd, 'trace_harness.luau');
fs.writeFileSync(hpath, h.join('\n'), 'latin1');
if (process.argv.includes('--gen-only')) { console.log('harness written:', hpath); process.exit(0); }

const t0 = Date.now();
const res = spawnSync(path.join(ROOT, 'bin', 'luau'), [hpath], { cwd: wd, timeout: 200000, maxBuffer: 1 << 30 });
const raw = res.stdout || Buffer.alloc(0);
const text = raw.toString('latin1');
const lines = text.split('\n');
const done = lines.find(l => l.startsWith('\0DONE'));
const outLog = [];
for (const l of lines) if (l.startsWith('\0L ')) outLog.push(l.slice(3));
const logPath = path.join(wd, 'payload_trace.log');
fs.writeFileSync(logPath, outLog.join('\n'), 'latin1');
console.log(`[${KEY}] exit=${res.status} ${((Date.now() - t0) / 1000).toFixed(1)}s ${(done || 'NO-DONE').slice(0, 200)}`);
if (res.stderr && res.stderr.length) console.log('stderr:', res.stderr.toString('latin1').slice(0, 300));
console.log(`trace lines: ${outLog.length} -> ${logPath}`);
