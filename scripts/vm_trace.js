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
if (!KEY) { console.error('usage: vm_trace.js <key>'); process.exit(1); }
const wd = path.join(CAP, KEY);
const chunkPath = path.join(wd, 'chunk_1.luau');
const bufPath = path.join(wd, 'buf_1_1.bin');
if (!fs.existsSync(chunkPath)) { console.error('missing', chunkPath); process.exit(1); }
const chunk = fs.readFileSync(chunkPath, 'latin1');
const bufHex = fs.existsSync(bufPath) ? fs.readFileSync(bufPath).toString('hex') : '';

function longBracket(s) {
  let maxRun = 0, run = 0;
  for (const c of s) { if (c === '=') { run++; maxRun = Math.max(maxRun, run); } else run = 0; }
  const eq = '='.repeat(maxRun + 1);
  return '[' + eq + '[' + s + ']' + eq + ']';
}

let tailM = /\):([A-Za-z]\w*)\((\.\.\.)\);\s*$/.exec(chunk);
let tailShape = 'A';
if (!tailM) { tailM = /\):([A-Za-z]\w*)\(\)\((\.\.\.)\);\s*$/.exec(chunk); tailShape = 'B'; }
if (!tailM) { console.error('chunk tail does not match :<main>(...); or :<main>()(...); pattern'); process.exit(1); }
const MAINFN = tailM[1];
let body = chunk.replace(/(?:^|\n)return setmetatable\(/, '\nlocal __T = setmetatable(').replace(tailM[0], ')');
console.error(`main fn: ${MAINFN} tail=${tailShape}`);

// --l2log: inject dispatch probes into the 4 interpreter loops of the L2
// payload VM (after each opcode fetch), so the native run logs (loop,pc,op).
const L2PROBES = [
  ['while true do local rt=K[Z];', 0, 'rt'],
  ['while true do local T=a[Z];', 1, 'T'],
  ['while true do local T=z[Z];', 2, 'T'],
  ['while true do Y=z[Z];', 3, 'Y'],
];
const L2LOG = process.argv.includes('--l2log');
if (L2LOG) {
  for (const [anchor, loop, varname] of L2PROBES) {
    const fetch = anchor.slice('while true do '.length);
    const inj = 'while true do ' + fetch + 'if __L2L then __L2L(' + loop + ',Z,' + varname + ') end;';
    const parts = body.split(anchor);
    if (parts.length !== 2) { console.error('l2log anchor bad (' + (parts.length - 1) + '): ' + anchor); process.exit(1); }
    body = parts.join(inj);
  }
  console.error('l2log: 4 dispatch probes injected');
}
const L2CAP = process.argv.includes('--l2cap');
if (L2CAP) {
  const anchor = 'while true do local rt=K[Z];';
  const fetch = 'local rt=K[Z];';
  const inj = 'while true do ' + fetch +
    'if __L2L then __L2L(0,Z,rt) end;' +
    'if __L2C then __L2C(K,a,z,S,l,k,I,T,Z,X,P,g,u) end;';
  const parts = body.split(anchor);
  if (parts.length !== 2) { console.error('l2cap anchor bad'); process.exit(1); }
  body = parts.join(inj);
  console.error('l2cap: first-fetch state probe injected');
}
const L2WIN = process.argv.includes('--l2win');
if (L2WIN) {
  const sites = [
    ['while true do local rt=K[Z];', 'rt'],
    ['while true do local T=a[Z];', 'T'],
    ['while true do local T=z[Z];', 'T'],
    ['while true do Y=z[Z];', 'Y'],
  ];
  for (const [anchor, varname] of sites) {
    const parts = body.split(anchor);
    if (parts.length !== 2) { console.error('l2win anchor bad: ' + anchor); process.exit(1); }
    const fetch = anchor.slice('while true do '.length);
    body = parts.join('while true do ' + fetch + 'if __L2W then __L2W(Z,' + varname + ',K,a,z,S,l,k,X,P,g,u) end;');
  }
  console.error('l2win: window probes injected at 4 fetch sites');
}

const INSTR = [];
INSTR.push(`
if __SLOTLOG then
  local __SLOG = {}
  __GSLOG = __SLOG
  local __done = 0
  local function __scanslots()
    if __done > 0 then return end
    __done += 1
    local __cnt = 0
    for k, v in pairs(__T) do
      __cnt += 1
      if type(k) == "number" then
        local nm = type(v)
        if type(v) == "function" or type(v) == "table" then
          for kk, vv in pairs(__T) do
            if vv == v and type(kk) == "string" then nm = kk; break; end
          end
        end
        __SLOG[#__SLOG + 1] = k .. "=" .. nm
      end
    end
    __SLOG[#__SLOG + 1] = "TOTAL " .. __cnt .. " typemap=" .. type(__T)
  end
  __SCANSLOTS = __scanslots
end
`);

INSTR.push(`
local __LOG = {} local __IDS = setmetatable({}, { __mode = "k" }) local __NEXTID = 0 local __MAXLOG = __MAXLOG or 4000000 local __QUIETL = __QUIET
local __TRACEON = false
local __U8LOG = nil
local __TRACE = {}
local __GLG = {}
local __U8CNT = 0
local __RUNCNT = 0
local function __id(v) local i = __IDS[v] if not i then __NEXTID += 1 i = __NEXTID __IDS[v] = i end return "t" .. i end
local __fullstr = function(v) return string.format("%q", v) end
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
local __CAPD = __CAPDISPATCH == true
local __DISP = {}
local __CAPN = 0
local HX = {}
for _i = 0, 255 do HX[_i] = string.format("%02x", _i) end
local function __hexstr(s)
  local n = #s
  if n == 0 then return "s0:" end
  if n > 4194304 then return "s(" .. n .. "):TOOBIG" end
  local acc = table.create(n)
  local i = 1
  while i <= n do
    local j = i + 4095
    if j > n then j = n end
    local vals = table.pack(string.byte(s, i, j))
    for c = 1, vals.n do acc[i + c - 1] = HX[vals[c]] end
    i = j + 1
  end
  return "s" .. n .. ":" .. table.concat(acc)
end
local function __dk(k)
  local t = type(k)
  if t == "number" then return "n" .. tostring(k) end
  if t == "string" then return "s" .. tostring(#k) .. ":" .. k end
  if t == "boolean" then return "b" .. tostring(k) end
  return t
end
local function __dval(v)
  local t = type(v)
  if t == "number" then return tostring(v) end
  if t == "nil" then return "~" end
  if t == "boolean" then return tostring(v) end
  if t == "string" then return __hexstr(v) end
  if t == "buffer" then return "buf(" .. buffer.len(v) .. ")" end
  if t == "table" then return "t" .. __id(v) .. "#" .. tostring(#v) end
  if t == "function" or t == "thread" then return t .. ":f" .. __id(v) end
  return t
end
local __DSEEN = {}
local function __demit(prefix, v, depth, budget)
  local t = type(v)
  if t == "table" then
    if depth >= 3 then __DISP[#__DISP + 1] = "DK " .. prefix .. "=tdeep" return end
    if __DSEEN[v] then __DISP[#__DISP + 1] = "DK " .. prefix .. "=t" .. __id(v) .. "#" .. tostring(#v) .. "(rec)" return end
    __DSEEN[v] = true
    local mtv = getmetatable(v)
    if type(mtv) == "table" then
      __DISP[#__DISP + 1] = "DK " .. prefix .. "=__MT=table"
      if budget.n > 0 then __demit(prefix .. ".__MT", mtv, depth + 1, budget) end
    end
    local cnt = 0
    for k, vv in pairs(v) do
      cnt += 1
      if cnt > 200000 or budget.n <= 0 then __DISP[#__DISP + 1] = "DK " .. prefix .. "=TRUNC" break end
      if type(vv) == "table" then
        __demit(prefix .. "." .. __dk(k), vv, depth + 1, budget)
      elseif type(vv) == "buffer" then
        local ln = buffer.len(vv)
        if ln <= 4194304 then
          __DISP[#__DISP + 1] = "DK " .. prefix .. "." .. __dk(k) .. "=buf" .. ln .. ":" .. __hexstr(buffer.tostring(vv))
          budget.n -= (ln // 512) + 1
        else
          __DISP[#__DISP + 1] = "DK " .. prefix .. "." .. __dk(k) .. "=buf(" .. ln .. "):TOOBIG"
        end
      else
        __DISP[#__DISP + 1] = "DK " .. prefix .. "." .. __dk(k) .. "=" .. __dval(vv)
        budget.n -= 1
      end
    end
    __DSEEN[v] = nil
  elseif t == "buffer" then
    local ln = buffer.len(v)
    if ln <= 4194304 then
      __DISP[#__DISP + 1] = "DK " .. prefix .. "=buf" .. ln .. ":" .. __hexstr(buffer.tostring(v))
      budget.n -= (ln // 512) + 1
    else
      __DISP[#__DISP + 1] = "DK " .. prefix .. "=buf(" .. ln .. "):TOOBIG"
    end
  else
    __DISP[#__DISP + 1] = "DK " .. prefix .. "=" .. __dval(v)
  end
end
local function __capdump(name, ...)
  if not __CAPD or __CAPN > 96 then return end
  local nargs = select("#", ...)
  local ntab = 0
  for i = 1, nargs do
    if type(select(i, ...)) == "table" then ntab += 1 end
  end
  local trig = ntab >= 4
  if not trig then
    for i = 1, nargs do
      local v = select(i, ...)
      if type(v) == "table" then
        local c = 0
        for _ in pairs(v) do c += 1 if c > 1200 then break end end
        if c >= 1000 then trig = true break end
      end
    end
  end
  if not trig then return end
  local _capstart = #__DISP + 1
  __CAPN += 1
  if __CAPN > 96 then __DISP[#__DISP + 1] = "DCOFF" return end
  local hdr = {}
  for i = 1, nargs do hdr[i] = __sv((select(i, ...))) end
  __DISP[#__DISP + 1] = "DC> " .. name .. "|" .. table.concat(hdr, "|")
  local budget = { n = 1200000 }
  for k in pairs(__DSEEN) do __DSEEN[k] = nil end
  for i = 1, nargs do
    local v = select(i, ...)
    local t = type(v)
    if t == "table" then
      if v == __T then
        __DISP[#__DISP + 1] = "DT " .. i .. " MACHINE-TABLE skipped"
        continue
      end
      local cnt = 0
      for _ in pairs(v) do cnt += 1 if cnt > 500000 then break end end
      __DISP[#__DISP + 1] = "DT " .. i .. " " .. __id(v) .. " #" .. tostring(#v) .. " pairs=" .. cnt
      if cnt <= 500000 then
        __demit("T" .. i, v, 0, budget)
        -- decoded sweep: normal-index reads fire __index metamethods
        local okd = pcall(function()
          local hi = #v
          if hi > 300000 then hi = 300000 end
          for kk = 0, hi do
            local dv = v[kk]
            __DISP[#__DISP + 1] = "DQ " .. i .. " " .. kk .. "=" .. __dval(dv)
            budget.n -= 1
            if budget.n <= 0 then break end
          end
        end)
        if not okd then __DISP[#__DISP + 1] = "DQ " .. i .. " ERRORED" end
      end
    elseif t == "buffer" then
      local ln = buffer.len(v)
      if ln <= 4194304 then
        __DISP[#__DISP + 1] = "DB " .. i .. " len=" .. ln .. " " .. __hexstr(buffer.tostring(v))
        budget.n -= (ln // 512) + 1
      else
        __DISP[#__DISP + 1] = "DB " .. i .. " len=" .. ln .. " TOOBIG"
      end
    elseif t == "string" then
      __DISP[#__DISP + 1] = "DS " .. i .. " " .. __hexstr(v)
    else
      __DISP[#__DISP + 1] = "DV " .. i .. " " .. __sv(v)
    end
  end
  __DISP[#__DISP + 1] = "DC< " .. name
  -- immediate dump (runs may be killed by timeout before the final dump)
  for _di = _capstart, #__DISP do
    print("\\0DCL " .. __DISP[_di] .. string.rep(" ", 200 - (#__DISP[_di] % 200)))
  end
end
local __WLOG = {}
local __RUNMODE = false
local function __mkwatch(n)
  local t = table.create(n)
  __IDS[t] = __NEXTID + 1 __NEXTID += 1
  __WLOG[#__WLOG + 1] = "C " .. __IDS[t] .. "|" .. tostring(n)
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
local __BITHOT = { [9]=1,[32]=1,[48]=1,[74]=1,[78]=1,[89]=1,[98]=1,[115]=1,[117]=1,[127]=1,[51]=1,[120]=1,[84]=1 }
local __BUFID = {}
local __BUFIDS = {}
local __RCNT = {}
__RLOG = nil
local __SKIPLOG = { [6]=1,[7]=1,[38]=1,[43]=1,[85]=1,[114]=1,[51]=1,[120]=1,[84]=1,[21]=1,[36]=1,[26]=1,[77]=1,[40]=1,[80]=1,[24]=1,[88]=1,[3]=1,[93]=1,[118]=1,[119]=1,[106]=1,[45]=1,[10]=1,[15]=1,[87]=1,[103]=1,[97]=1,[123]=1,[59]=1,[76]=1,[82]=1 }
local __APICNT = 0
local function __wrapAPI(f, name)
  return function(...)
    __APICNT += 1
    if __APICNT % 100000 == 0 then
      print("\\0P apicnt=" .. __APICNT .. " slot=" .. tostring(name) .. " t=" .. os.clock())
    end
    if __CAPD then __capdump(name, ...) end
    if __TRACEON then
      __RUNCNT += 1
      local nk = tonumber(name)
      if not __SKIPLOG[nk] and #__TRACE < 400000 then
        local a = {}
        for i = 1, select("#", ...) do a[i] = __sv((select(i, ...))) end
        local line1 = ">A " .. name .. "|" .. table.concat(a, "|")
        __TRACE[#__TRACE + 1] = line1
        if not __QUIETL then print(line1 .. string.rep(" ", 4100 - (#line1 % 4100))) end
        local r = table.pack(f(...))
        local b = {}
        for i = 1, r.n do b[i] = __sv(r[i]) end
        local line2 = "<A " .. name .. "|" .. table.concat(b, "|")
        __TRACE[#__TRACE + 1] = line2
        if not __QUIETL then print(line2 .. string.rep(" ", 4100 - (#line2 % 4100))) end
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
  if __GSLOG and __SCANSLOTS then
    __SCANSLOTS()
    __LOG[#__LOG + 1] = "SLOG-BEGIN " .. #__GSLOG
    for i = 1, #__GSLOG do __LOG[#__LOG + 1] = "SL " .. __GSLOG[i] end
    __LOG[#__LOG + 1] = "SLOG-END"
  end
  __LOG[#__LOG + 1] = "DISP-BEGIN " .. #__DISP
  for i = 1, #__DISP do __LOG[#__LOG + 1] = __DISP[i] end
  __LOG[#__LOG + 1] = "DISP-END"
  __LOG[#__LOG + 1] = "DUMP-BEGIN"
  __dumpTbl(__T, "T", 1, 4, { n = 400000 })
  __LOG[#__LOG + 1] = "DUMP-END"
  __LOG[#__LOG + 1] = "WLOG-BEGIN"
  for i = 1, #__WLOG do __LOG[#__LOG + 1] = __WLOG[i] end
  __LOG[#__LOG + 1] = "WLOG-END"
end
for k, v in pairs(__T) do
  if type(v) == "function" then
    if k == 31 then
      local orig31 = v
      __T[k] = function(n)
        if __TRACEON then return orig31(n) end
        return __mkwatch(n)
      end
    elseif type(k) == "number" and __BITHOT[k] then
      -- hot builtin: leave raw during run; wrap only for parse phase
      local orig = v
      __T[k] = function(...)
        __RUNCNT += 1
        if __TRACEON then
          if __RUNCNT % 150000 == 0 then
            local m = "\\0P " .. __RUNCNT .. " tr=" .. #__TRACE .. " u8=" .. __U8CNT
            if not __QUIETL then print(m .. string.rep(" ", 4100 - #m)) end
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
        if __TRACEON and __U8LOG and #__U8LOG < 4000000 then
          local id = __BUFID[buf]
          if not id then __BUFIDS_N = (__BUFIDS_N or 0) + 1 __BUFID[buf] = "b" .. __BUFIDS_N end
          local line = (id or "?") .. "|" .. pos .. "=" .. r
          __U8LOG[#__U8LOG + 1] = line
          if not __QUIETL and #__U8LOG % 200 == 0 then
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
    elseif type(k) == "number" then
      __T[k] = __wrapAPI(v, tostring(k))
    else
      __T[k] = __wrap(v, tostring(k))
    end
  end
end
__TRACEON = __LYTRACE and true or false
__U8LOG = __LYTRACE and {} or nil
__RLOG = nil
local __hf = __T:${MAINFN}(${tailShape === 'B' ? '' : '...'})${tailShape === 'B' ? '' : ''}
local __r = table.pack(${tailShape === 'B' ? '__hf(...)' : '__hf'})
print("\\0PHASE ly-done ret=" .. (type(__r[1]) or "?") .. string.rep(" ", 4060))
__CAPD = false
__TRACEON = true
if not __U8LOG then __U8LOG = {} end
local __rr
if __DUMPONLY then
  print("\\0PHASE dump-only skipping payload run" .. string.rep(" ", 4020))
elseif type(__r[1]) == "function" then
  print("\\0PHASE run-start" .. string.rep(" ", 4070))
  __rr = table.pack(pcall(__r[1]))
  print("\\0PHASE run-end " .. tostring(__rr[1]) .. string.rep(" ", 4060))
  __TRACE[#__TRACE + 1] = "RUNRET " .. (function() local a = {} for i = 1, __rr.n do a[i] = type(__rr[i]) == "string" and __fullstr(__rr[i]) or __sv(__rr[i]) end return table.concat(a, "|") end)()
end
__TRACEON = false
if __L2OPS and #__L2OPS > 0 then
  __LOG[#__LOG + 1] = "OPS " .. (__L2BASE + 1) .. " " .. table.concat(__L2OPS, ",", 1, #__L2OPS)
end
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
h.push('__GE.task = { cancel = function() end, defer = function(f, ...) if type(f) == "function" then return f(...) end end, spawn = function(f, ...) if type(f) == "function" then return f(...) end end, wait = function() end, delay = function(d, f) if type(f) == "function" then return f() end end }');
h.push('__GE.Instance = { new = function(cn) return setmetatable({}, {}) end }');
h.push('__GE.identifyexecutor = function() return "Wave" end');
h.push('__GE.Random = Random or { new = function(seed) return { NextNumber = function(self, a, b) if a then return (a + b) / 2 end return 0.5 end, NextInteger = function(self, a, b) return a end } end }');
const _mlIdx = process.argv.indexOf('--maxlog');
h.push('__MAXLOG = ' + ((parseInt(_mlIdx >= 0 ? process.argv[_mlIdx + 1] : '4000000', 10) || 4000000)));
h.push('local __CHUNK = ' + longBracket(body + INSTR.join('\n')));
h.push('local __fn = loadstring(__CHUNK)');
h.push('local __GE2 = getfenv()');
h.push('__STUBS = {}');
h.push('-- install executor stubs as REAL globals (payload probes read them directly)');
h.push('__GE.islclosure = function() return true end');
h.push('__GE.iscclosure = function() return true end');
h.push('__GE.is_l_closure = function() return true end');
h.push('__GE.is_c_closure = function() return true end');
h.push('__GE.checkcaller = function() return true end');
h.push('__GE.isexecutorfunction = function() return true end');
h.push('__GE.getexecutorname = function() return "Wave" end');
h.push('__GE.hookfunction = function(old, new) return new end');
h.push('__GE.hookmetamethod = function() return function() end end');
h.push('__GE.newcclosure = function(f) return f end');
h.push('__GE.getcallingscript = function() return nil end');
h.push('__GE.getgenv = function() return __GE end');
h.push('__GE.getrenv = function() return __GE end');
h.push('__GE.getrawmetatable = function(o) return getmetatable(o) end');
h.push('__GE.setrawmetatable = function() end');
h.push('__GE.setreadonly = function() end');
h.push('__GE.getreadonly = function() return false end');
h.push('__GE.setclipboard = function() end');
h.push('__GE.setrbxclipboard = function() end');
h.push('__GE.request = function() return { StatusCode = 200, Body = "{}", Success = true } end');
h.push('__GE.http_request = __GE.request');
h.push('__GE.httpget = function() return "{}" end');
h.push('__GE.gethttpproxy = function() return nil end');
h.push('__GE.writefile = function() end');
h.push('__GE.readfile = function() return "" end');
h.push('__GE.isfile = function() return false end');
h.push('__GE.listfiles = function() return {} end');
h.push('__GE.queue_on_teleport = function() end');
h.push('__GE.getfunctions = function() return {} end');
h.push('__GE.getloadedmodules = function() return {} end');
h.push('__GE.messagebox = function() end');
h.push('__GE.fireclickdetector = function() end');
h.push('__GE.firetouchinterest = function() end');
h.push('__GE.getconnections = function() return {} end');
h.push('__GE.crypt = { hash = function() return "" end, base64 = { encode = function() return "" end, decode = function() return "" end } }');
h.push('__GE.websocket = { connect = function() return nil end }');
h.push('__GE.cache = { replace = function() end, invalidate = function() end, iscached = function() return false end }');
h.push('__GE.getreg = function() return {} end');
h.push('__GE.getgc = function() return {} end');
h.push('__GE.getsenv = function() return {} end');
h.push('__GE.loadstring = loadstring');
h.push('__GE.bit = bit32');
h.push('__GE.rgb = function() return Color3.new(0, 0, 0) end');
h.push('__GE.wait = function() end');
h.push('__GE.tick = function() return 0 end');
h.push('__GE.shared = {}');
h.push('__GE.debug = setmetatable({}, { __index = function(_, k)');
h.push('  local defs = {');
h.push('    info = function() return {} end,');
h.push('    traceback = function() return "stack traceback:" end,');
h.push('    getinfo = function(f, what) return { source = "=[C]", short_src = "[C]", what = "C", currentline = 0, nparams = 0, linedefined = 0, lastlinedefined = 0, isvararg = true, namewhat = "", name = "", func = f, nups = 0, nvals = 0, maxstack = 0 } end,');
h.push('    getlocal = function() return nil end,');
h.push('    setlocal = function() return nil end,');
h.push('    getupvalue = function() return nil end,');
h.push('    setupvalue = function() return nil end,');
h.push('    getregistry = function() return {} end,');
h.push('    getconstants = function() return {} end,');
h.push('    getproto = function() return nil end,');
h.push('    getprotos = function() return {} end,');
h.push('    getstack = function() return nil end,');
h.push('    setstack = function() end,');
h.push('    getcallbacks = function() return {} end,');
h.push('  };');
h.push('  return defs[k]');
h.push('end })');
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
if (L2LOG) {
  h.push('__GE2.__L2OPS = {}');
  h.push('__GE2.__L2BASE = 0');
  h.push('__GE2.__L2L = function(l, p, o) if __L2DONE then return end local n = #__L2OPS + 1 __L2OPS[n] = l * 1099511627776 + p * 16777216 + o if n >= 500000 then print("\\0OPS " .. (__L2BASE + 1) .. " " .. table.concat(__L2OPS, ",", 1, n)) __L2BASE = __L2BASE + n __L2OPS = {} if __L2BASE >= 2000000 then __L2DONE = true end end end');
  h.push('__STUBS.__L2L = __GE2.__L2L');
}
if (L2CAP) {
  h.push('__GE2.__HX = (function() local t = {} for i = 0, 255 do t[i] = string.format("%02x", i) end return t end)()');
  h.push('__GE2.__L2H = function(b) local n = buffer.len(b) local HX = __HX local acc = table.create(n) local i = 1 while i <= n do local j = i + 4095 if j > n then j = n end local vals = table.pack(string.byte(buffer.tostring(b, i, j), 1, j - i + 1)) for c = 1, vals.n do acc[i + c - 1] = HX[vals[c]] end i = j + 1 end return table.concat(acc) end');
  h.push('__GE2.__L2D = function(t) local mx = 0 for kk in pairs(t) do if type(kk) == "number" and kk > mx then mx = kk end end local acc = table.create(mx + 1) for kk = 0, mx do acc[kk + 1] = tostring(t[kk]) end return "n" .. mx .. ":" .. table.concat(acc, ",") end');
  h.push('__GE2.__L2CDONE = false');
  h.push('__GE2.__L2C = function(K, a, z, S, l, k, I, T, Z, X, P, g, u) if __L2CDONE then return end __L2CDONE = true print("\\0L2C I=" .. tostring(I) .. " T=" .. tostring(T) .. " Z0=" .. tostring(Z)) print("\\0L2C K=" .. __L2D(K)) print("\\0L2C a=" .. __L2D(a)) print("\\0L2C z=" .. __L2D(z)) print("\\0L2C S=" .. __L2D(S)) print("\\0L2C l6=" .. __L2D(l[6])) print("\\0L2C l7=" .. __L2D(type(l[7]) == "table" and l[7] or {})) print("\\0L2C k=" .. __L2D(k)) print("\\0L2C blob=" .. __L2H(l[5])) for _pi, _pt in ipairs({{"X", X}, {"P", P}, {"g", g}, {"u", u}}) do local _nm, _tb = _pt[1], _pt[2] local _mt = getmetatable(_tb) local _ix = _mt and _mt.__index or nil print("\\0L2C par " .. _nm .. " type=" .. type(_tb) .. " mt=" .. tostring(_mt ~= nil) .. " ix=" .. type(_ix)) if _ix then for _ui = 1, 24 do local ok2, un, uv = pcall(__lph_getupvalue, _ix, _ui) if not ok2 or un == nil then break end print("\\0L2C up " .. _nm .. " " .. _ui .. " n=" .. tostring(un) .. " v=" .. __SV2(uv)) end end local _cached = {} for _ck, _cv in pairs(_tb) do _cached[#_cached + 1] = tostring(_ck) .. "=" .. __SV2(_cv) end print("\\0L2C cach " .. _nm .. " " .. table.concat(_cached, "; ")) if _mt and type(_ix) == "function" then local _orig = _ix _mt.__index = function(t, k) local v = _orig(t, k) local nm2 = (t == X and "X") or (t == P and "P") or (t == g and "g") or (t == u and "u") or "?" print("\\0L2X " .. nm2 .. "[" .. tostring(k) .. "]=" .. __SV2(v)) return v end end end end');
  h.push('__STUBS.__L2C = __GE2.__L2C');
}
if (L2WIN) {
  h.push('__GE2.__L2WN = 0');
  h.push('__GE2.__L2WMAX = 4000');
  h.push('__GE2.__L2W = function(Z, op, K, a, z, S, l, k, X, P, g, u) if __L2WN >= __L2WMAX then return end __L2WN += 1 local kk = K[Z] local _e = "\\0L2W " .. __L2WN .. " pc=" .. Z .. " op=" .. op .. " K=" .. tostring(kk) .. " a=" .. tostring(a[Z]) .. " z=" .. tostring(z[Z]) .. " S=" .. tostring(S[Z]) .. " ok=" .. tostring(l[6][kk]) .. " kK=" .. tostring(k[kk]) .. " kA=" .. tostring(k[a[Z]]) if op == 83 then local dd = bit32.bxor(l[6][kk], 212796629) _e = _e .. " d=" .. tostring(dd) local HX = __HX local acc = {} for i = 0, 23 do local pp = dd + 1 + i if pp >= 0 and pp < buffer.len(l[5]) then acc[#acc + 1] = HX[buffer.readu8(l[5], pp)] end end _e = _e .. " b=" .. table.concat(acc) end print(_e) end');
  h.push('__STUBS.__L2W = __GE2.__L2W');
}
  h.push("__GE2.__SV2 = function(v) local t = type(v) if t == 'number' or t == 'string' or t == 'boolean' then return t .. ':' .. tostring(v) elseif t == 'nil' then return 'nil' else return t end end");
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
h.push('local __PROXYENV = setmetatable({}, {');
h.push('  __index = function(t, k)');
h.push('    local v = __GE2[k]');
h.push('    if v == nil then v = __STUBS[k] end');
h.push('    if v == nil and type(k) == "string" then');
h.push('      if #__GLG < 400 then __GLG[#__GLG + 1] = "G?" .. tostring(k) local _l = "G? " .. tostring(k) print(_l .. string.rep(" ", 4100 - (#_l % 4100))) end');
h.push('      v = __AUTOPROXY("g:" .. tostring(k))');
h.push('    elseif type(k) == "string" and type(v) == "function" then');
h.push('      local f = v');
h.push('      v = function(...) if __TRACEON and #__GLG < 400 then local a = {} for i = 1, select("#", ...) do a[i] = __SVF((select(i, ...))) end local _l = "G> " .. k .. "|" .. table.concat(a, "|") __GLG[#__GLG + 1] = _l print(_l .. string.rep(" ", 4100 - (#_l % 4100))) end return f(...) end');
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
h.push('__DUMPONLY = ' + (process.argv.includes('--dump-only') ? 'true' : 'false'));
h.push('__CAPDISPATCH = ' + (process.argv.includes('--cap-dispatch') ? 'true' : 'false'));
h.push('__SLOTLOG = ' + (process.argv.includes('--slotlog') ? 'true' : 'false'));
h.push('__LYTRACE = ' + (process.argv.includes('--trace-ly') ? 'true' : 'false'));
h.push('__QUIET = ' + (process.argv.includes('--quiet') ? 'true' : 'false'));
h.push('print("\\0PHASE harness-start" .. string.rep(" ", 4080))');
h.push('__GLG = {}');
h.push('local __PROXY = setmetatable({}, {');
h.push('  __index = function(t, k)');
h.push('    local v = __GE[k]');
h.push('    if v == nil and type(k) == "string" then');
h.push('      if #__GLG < 3000 then __GLG[#__GLG + 1] = "G? " .. tostring(k) end');
h.push('      v = __STUBS[k]');
h.push('      if v == nil then v = nil end');
h.push('    end');
h.push('    rawset(t, k, v)');
h.push('    return v');
h.push('  end,');
h.push('  __newindex = function(t, k, v)');
h.push('    if #__GLG < 3000 then __GLG[#__GLG + 1] = "G= " .. tostring(k) .. " = " .. type(v) end');
h.push('    rawset(t, k, v)');
h.push('  end,');
h.push('})');
h.push("if setfenv then setfenv(__fn, __PROXY) end");
h.push('local __ok, __err = pcall(__fn, __buf)');
h.push('if not __ok then print("\\0DONE ok=false err=" .. tostring(__err):sub(1, 300)) end');
const hpath = path.join(wd, 'trace_harness.luau');
fs.writeFileSync(hpath, h.join('\n'), 'latin1');
if (process.argv.includes('--gen-only')) { console.log('harness written:', hpath); process.exit(0); }

const t0 = Date.now();
const rawOut = path.join(wd, 'vm_raw_out.txt');
const res = spawnSync('/bin/sh', ['-c', '"' + path.join(ROOT, 'bin', 'luau') + '" "' + hpath + '" > "' + rawOut + '" 2>&1'], { cwd: wd, timeout: (parseInt(process.argv[process.argv.indexOf('--to') + 1] || '540000', 10) || 540000), maxBuffer: 1 << 24 });
// stream-parse raw output (can exceed 512MB): find DONE line, stream \0L lines to log
let done = null;
{
  const scan = fs.readFileSync(rawOut); // buffer scan, no giant string
  const needle = Buffer.from('\x00DONE');
  let idx = scan.indexOf(needle);
  if (idx >= 0) {
    let end = idx;
    while (end < scan.length && scan[end] !== 10) end++;
    done = scan.slice(idx, end).toString('latin1');
  }
}
const logPath = path.join(wd, 'vm_trace.log');
{
  const readFd = fs.openSync(rawOut, 'r');
  const writeFd = fs.openSync(logPath, 'w');
  const buf = Buffer.alloc(1 << 22);
  let carry = '';
  let n;
  while ((n = fs.readSync(readFd, buf, 0, buf.length, null)) > 0) {
    const text = carry + buf.toString('latin1', 0, n);
    const parts = text.split('\n');
    carry = parts.pop();
    let out = '';
    for (const l of parts) {
      if (l.startsWith('\x00L ')) out += l.slice(3) + '\n';
      else if (l.startsWith('\x00DCL ')) out += l.slice(5) + '\n';
      else if (l.startsWith('\x00L2C ')) out += l.slice(5) + '\n';
      else if (l.startsWith('\x00L2W ')) out += l.slice(5) + '\n';
      else if (l.startsWith('\x00L2X ')) out += l.slice(5) + '\n';
    }
    if (out) fs.writeSync(writeFd, out);
  }
  if (carry.startsWith('\x00L ')) fs.writeSync(writeFd, carry.slice(3) + '\n');
  else if (carry.startsWith('\x00DCL ')) fs.writeSync(writeFd, carry.slice(5) + '\n');
  else if (carry.startsWith('\x00L2C ')) fs.writeSync(writeFd, carry.slice(5) + '\n');
  else if (carry.startsWith('\x00L2W ')) fs.writeSync(writeFd, carry.slice(5) + '\n');
  else if (carry.startsWith('\x00L2X ')) fs.writeSync(writeFd, carry.slice(5) + '\n');
  fs.closeSync(readFd);
  fs.closeSync(writeFd);
}
console.log(`[${KEY}] exit=${res.status} ${((Date.now() - t0) / 1000).toFixed(1)}s ${(done || 'NO-DONE').slice(0, 200)}`);
if (res.stderr && res.stderr.length) console.log('stderr:', res.stderr.toString('latin1').slice(0, 300));
console.log(`trace log -> ${logPath}`);
