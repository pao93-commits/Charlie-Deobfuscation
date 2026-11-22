'use strict';
// son_trace.js -- state-level tracer for the v15.0 son loader machine.
// Transforms `return setmetatable({...},{}):cO()(...)` into a wrapped state
// table: every STRING-key function slot (state dispatcher) is wrapped to log
// calls + returns immediately (flush-safe prints); numeric slots (builtins)
// stay raw. The log shows the exact state sequence, the transition into the
// junk loop, and the junk state's cycling arguments.
// usage: node scripts/son_trace.js <sampleKey> [timeoutSec] [--maxlog N]
const path = require('path');
const fs = require('fs');
const { spawnSync } = require('child_process');
const ROOT = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';

const SAMPLES = {
  v150_son: 'samples/v15_0/sample_v150_son.lua',
  v150_dispatch: 'samples/v15_0/sample_v150_dispatch.lua',
};

const key = process.argv[2];
const timeoutSec = parseInt(process.argv[3] || '120', 10) || 120;
const mlIdx = process.argv.indexOf('--maxlog');
const maxLog = parseInt(mlIdx >= 0 ? process.argv[mlIdx + 1] : '8000', 10) || 8000;
if (!SAMPLES[key]) { console.error('unknown key'); process.exit(1); }
const chunk = fs.readFileSync(path.join(ROOT, SAMPLES[key]), 'latin1');

const tailM = /\):([A-Za-z]\w*)\(\)(\(\.\.\.\));\s*$/.exec(chunk) || /\):([A-Za-z]\w*)\((\.\.\.)\);\s*$/.exec(chunk);
if (!tailM) { console.error('tail does not match :<main>(...); pattern'); process.exit(1); }
const MAINFN = tailM[1];
const INDIRECT = Boolean(tailM[2] && tailM[2].startsWith('(\('));
let body = chunk.replace(/return setmetatable\(/, 'local __T = setmetatable(').replace(tailM[0], ')');
console.error(`main fn: ${MAINFN} indirect=${INDIRECT}`);

function longBracket(s) {
  let maxRun = 0, run = 0;
  for (const c of s) { if (c === '=') { run++; maxRun = Math.max(maxRun, run); } else run = 0; }
  const eq = '='.repeat(maxRun + 1);
  return '[' + eq + '[' + s + ']' + eq + ']';
}

const INSTR = `
local __LOGN = 0
local __MAXLOG = ${maxLog}
local __IDS = setmetatable({}, { __mode = "k" })
local __NEXTID = 0
local function __id(v) local i = __IDS[v] if not i then __NEXTID += 1 i = __NEXTID __IDS[v] = i end return "t" .. i end
local function __sv(v)
  local t = type(v)
  if t == "number" then return tostring(v) end
  if t == "string" then if #v > 60 then return "s(" .. #v .. ")" end return "s:" .. v:gsub("%c", " ") end
  if t == "buffer" then return "buf(" .. buffer.len(v) .. ")" end
  if t == "table" then return __id(v) .. "#" .. #v end
  if t == "function" then return "fn" .. __id(v) end
  if t == "nil" then return "nil" end
  if t == "boolean" then return tostring(v) end
  if t == "thread" then return "th" .. __id(v) end
  if t == "vector" then return "vec" end
  return t
end
local function __wrap(name, f)
  return function(...)
    if __LOGN < __MAXLOG then
      __LOGN += 1
      local a = {}
      for i = 1, select("#", ...) do a[i] = __sv((select(i, ...))) end
      local line1 = ">" .. name .. "|" .. table.concat(a, "|")
      print(line1 .. string.rep(" ", 4100 - (#line1 % 4100)))
      local r = table.pack(f(...))
      local b = {}
      for i = 1, r.n do b[i] = __sv(r[i]) end
      local line2 = "<" .. name .. "|" .. table.concat(b, "|")
      print(line2 .. string.rep(" ", 4100 - (#line2 % 4100)))
      return table.unpack(r, 1, r.n)
    end
    return f(...)
  end
end
for k, v in pairs(__T) do
  if type(v) == "function" and type(k) == "string" then __T[k] = __wrap(tostring(k), v) end
end
local __dumped = false
local function __dumpStrings()
  if __dumped then return end
  __dumped = true
  local __count = 0
  local function esc(s)
    return (s:gsub("[%c]", function(c) return string.format("\\%03d", string.byte(c)) end))
  end
  local function walk(t, path, depth, budget)
    if depth > 5 or budget.n <= 0 then return end
    for k, v in t do
      budget.n -= 1
      if budget.n <= 0 then return end
      local kt = type(k)
      if type(v) == "string" then
        __count += 1
        if __count <= 4000 then
          local line = "STR " .. path .. "." .. tostring(k) .. " = " .. esc(#v > 160 and v:sub(1, 160) .. "...(" .. #v .. ")" or v)
          print(line .. string.rep(" ", 4100 - (#line % 4100)))
        end
      elseif type(v) == "table" and kt ~= "function" then
        walk(v, path .. "." .. tostring(k), depth + 1, budget)
      end
    end
  end
  local budget = { n = 300000 }
  for k, v in pairs(__T) do
    if type(v) == "table" then walk(v, "T." .. tostring(k), 1, budget) end
  end
  local done = "STR-DONE count=" .. __count
  print(done .. string.rep(" ", 4100 - (#done % 4100)))
end
local __tblDumped = false
local function __dumpTables()
  if __tblDumped then return end
  __tblDumped = true
  local __count = 0
  for t, id in pairs(__IDS) do
    if type(t) == "table" then
      __count += 1
      if __count <= 24 then
        local n = 0
        for _ in t do n += 1 end
        local head = "TBL " .. id .. " entries=" .. n
        print(head .. string.rep(" ", 4100 - (#head % 4100)))
        local shown = 0
        for k, v in t do
          shown += 1
          if shown > 40 then
            local more = "TBL " .. id .. " ...more"
            print(more .. string.rep(" ", 4100 - (#more % 4100)))
            break
          end
          local vs
          if type(v) == "string" then vs = "s(" .. #v .. "):" .. v:sub(1, 120):gsub("%c", " ")
          elseif type(v) == "table" then vs = "tbl" .. __id(v) .. "#" .. #v
          elseif type(v) == "buffer" then vs = "buf(" .. buffer.len(v) .. ")"
          else vs = tostring(v):sub(1, 60) end
          local line = "TBL " .. id .. " [" .. tostring(k) .. "] = " .. vs
          print(line .. string.rep(" ", 4100 - (#line % 4100)))
        end
      end
    elseif type(t) == "buffer" then
      __count += 1
      if __count <= 24 then
        local hexs = "BUF " .. id .. " len=" .. buffer.len(t)
        print(hexs .. string.rep(" ", 4100 - (#hexs % 4100)))
      end
    end
  end
  local done2 = "TBL-DONE count=" .. __count
  print(done2 .. string.rep(" ", 4100 - (#done2 % 4100)))
end
__DUMPSTRINGS = __dumpStrings
__DUMPTABLES = __dumpTables
return __T
`;

const datatypes = fs.readFileSync(path.join(ROOT, 'runtime', 'datatypes.luau'), 'latin1');
const wd = path.join('/home/z/my-project/Charlie-Deobfuscation/results', 'trace_' + key);
fs.mkdirSync(wd, { recursive: true });

const h = [];
h.push('--!nocheck');
h.push('local __GE = getfenv()');
h.push('local __realLoadstring = loadstring');
h.push('local __dtok, __dterr = pcall(function() local __DT = __realLoadstring(' + longBracket(datatypes) + ')() local n = 0 for k, v in __DT do if type(k) == "string" then __GE[k] = v n += 1 end end return n end)');
h.push('if not __GE.Vector3 then __GE.Vector3 = { new = function(x, y, z) return vector.create(x or 0, y or 0, z or 0) end } end');
h.push('__GE.task = __GE.task or { cancel = function() end, defer = function(f, ...) if type(f) == "function" then return f(...) end end, spawn = function(f, ...) if type(f) == "function" then return f(...) end end, wait = function() end, delay = function(d, f) if type(f) == "function" then return f() end end }');
h.push('__GE.Instance = __GE.Instance or { new = function(cn) return setmetatable({ Name = cn, ClassName = cn }, {}) end }');
h.push('__GE.Enum = __GE.Enum or { Humanoid = {}, Material = {}, CameraType = {} }');
h.push('__GE.islclosure = __GE.islclosure or function(f) return type(f) == "function" end');
h.push('__GE.iscclosure = __GE.iscclosure or function(f) return false end');
h.push('__GE.is_l_closure = __GE.is_l_closure or function(f) return type(f) == "function" end');
h.push('__GE.is_c_closure = __GE.is_c_closure or function(f) return false end');
h.push('__GE.checkcaller = __GE.checkcaller or function() return true end');
h.push('__GE.identifyexecutor = __GE.identifyexecutor or function() return "Wave" end');
h.push('__GE.getexecutorname = __GE.getexecutorname or function() return "Wave" end');
h.push('__GE.getgenv = __GE.getgenv or function() return __GE end');
h.push('__GE.hookfunction = __GE.hookfunction or function(old) return old end');
h.push('__GE.newcclosure = __GE.newcclosure or function(f) return f end');
h.push('__GE.request = __GE.request or function() return { StatusCode = 200, Body = "{}", Success = true } end');
h.push('__GE.http_request = __GE.http_request or __GE.request');
h.push('__GE.Random = __GE.Random or { new = function(seed) return { NextNumber = function(self, a, b) if a then return (a + b) / 2 end return 0.5 end, NextInteger = function(self, a, b) return a end } end }');
h.push('__GE.debug = setmetatable({');
h.push('  info = debug and debug.info or function() return 0 end,');
h.push('  traceback = debug and debug.traceback or function() return "stack traceback:" end,');
h.push('  getinfo = function(f, what)');
h.push('    return { source = "=Script", short_src = "Script", what = "Lua", name = "main", currentline = 1, linedefined = 0, lastlinedefined = 0, nups = 0, nparams = 0, isvararg = false, func = type(f) == "function" and f or nil, ftransfer = 0, ntransfer = 0 }');
h.push('  end,');
h.push('  getlocal = function() return nil end,');
h.push('  setlocal = function() return nil end,');
h.push('  getupvalue = function() return nil end,');
h.push('  setupvalue = function() return nil end,');
h.push('  getregistry = function() return {} end,');
h.push('  sethook = function() end,');
h.push('  gethook = function() return nil end,');
h.push('  getconstants = function() return {} end,');
h.push('  getproto = function() return nil end,');
h.push('  getprotos = function() return {} end,');
h.push('  getstack = function() return nil end,');
h.push('  setstack = function() end,');
h.push('  getcallbacks = function() return {} end,');
h.push('}, { __index = function(t, k) return rawget(t, k) end })');
h.push('local __CAPTURE = {}');
h.push('loadstring = function(src2, name)');
h.push('  __CAPTURE[#__CAPTURE + 1] = { src = src2, name = name, bufs = {} }');
h.push('  local cap = __CAPTURE[#__CAPTURE]');
h.push('  local head = "\\0CHUNK " .. #__CAPTURE .. " " .. #src2 .. " " .. tostring(name)');
h.push('  print(head .. string.rep(" ", 4100 - (#head % 4100)))');
h.push('  local __i = 1');
h.push('  while __i <= #src2 do');
h.push('    local __part = src2:sub(__i, __i + 3800)');
h.push('    print("\\0CDATA " .. __part .. string.rep(" ", 4100 - (#__part % 4100)))');
h.push('    __i += 3800');
h.push('  end');
h.push('  print("\\0CEND" .. string.rep(" ", 4000))');
h.push('  return function(...)');
h.push('    for i, v in table.pack(...) do');
h.push('      if type(v) == "buffer" then cap.bufs[#cap.bufs + 1] = buffer.tostring(v) end');
h.push('    end');
h.push('    return nil');
h.push('  end');
h.push('end');
h.push('__GE.loadstring = loadstring');
h.push('__GE.getgenv().SCRIPT_KEY = "PROBEKEY"');
h.push('__GE.game = __GE.game or setmetatable({}, { __index = function(t, k) return setmetatable({}, { __index = function() return function() return nil end end }) end })');
h.push('__GE.workspace = __GE.workspace or __GE.game');
h.push('__GE.script = __GE.script or { Name = "Script", ClassName = "Script" }');
h.push('local __safeLookup2');
h.push('local __realSetfenv = setfenv');
h.push('local __st4, __rg4, __ts4, __gm4 = type, rawget, tostring, getmetatable');
h.push('local __runnerEnvSeen = {}');
h.push('__GE.setfenv = function(fn, env)');
h.push('  if __st4(env) == "table" and not __runnerEnvSeen[env] then');
h.push('    __runnerEnvSeen[env] = true');
h.push('    local __mt = __gm4(env)');
h.push('    local __par = __mt and __mt.__index or nil');
h.push('    local __rseen = {}');
h.push('    local __handler = function(t, k)');
h.push('      if not __rseen[k] then __rseen[k] = true __GEprint("[RREAD] " .. __ts4(k) .. string.rep(" ", 4000)) end');
h.push('      if __par ~= nil then');
h.push('        local __v = (__st4(__par) == "function") and __par(t, k) or __par[k]');
h.push('        if __v ~= nil then return __v end');
h.push('      end');
h.push('      return __safeLookup2(k)');
h.push('    end');
h.push('    setmetatable(env, { __index = __handler })');
h.push('    __GEprint("[SETFENV] wrapped new env, had_mt=" .. __ts4(__mt ~= nil) .. string.rep(" ", 4000))');
h.push('  end');
h.push('  return __realSetfenv(fn, env)');
h.push('end');
h.push('local __beh = {}');
h.push('local __realPrint, __realWarn = print, warn');
h.push('__GEprint = __realPrint');
h.push('__GE.print = function(...) local a = {} for i = 1, select("#", ...) do a[i] = tostring((select(i, ...))):sub(1, 80) end local l = "[PRINT] " .. table.concat(a, "\t") __beh[#__beh + 1] = l __GEprint(l .. string.rep(" ", 4100 - (#l % 4100))) return __realPrint(...) end');
h.push('__GE.warn = function(...) local a = {} for i = 1, select("#", ...) do a[i] = tostring((select(i, ...))):sub(1, 80) end local l = "[WARN] " .. table.concat(a, "\t") __beh[#__beh + 1] = l __GEprint(l .. string.rep(" ", 4100 - (#l % 4100))) end');
h.push('local __gseen = {}');
h.push('local __ttype3, __rget3, __tostr3 = type, rawget, tostring');
h.push('local __omt2 = getmetatable(__GE)');
h.push('local __parent2 = __omt2 and __omt2.__index or nil');
h.push('__safeLookup2 = function(k)');
h.push('  local __t = __parent2');
h.push('  local __d = 0');
h.push('  while __ttype3(__t) == "table" and __d < 8 do');
h.push('    local __v = __rget3(__t, k)');
h.push('    if __v ~= nil then return __v end');
h.push('    local __m = getmetatable(__t)');
h.push('    __t = __m and __m.__index or nil');
h.push('    if __ttype3(__t) == "function" then return nil end');
h.push('    __d += 1');
h.push('  end');
h.push('  return nil');
h.push('end');
h.push('setmetatable(__GE, { __index = function(t, k)');
h.push('  if not __gseen[k] then __gseen[k] = true __GEprint("[GREAD] " .. __tostr3(k) .. string.rep(" ", 4000)) end');
h.push('  return __safeLookup2(k)');
h.push('end })');
h.push('__MAXLOG = ' + maxLog);
h.push('local __TRACECHUNK = ' + longBracket(body + INSTR));
h.push('local __fn = __realLoadstring(__TRACECHUNK)');
h.push('print("[TRACE] dt=" .. tostring(__dtok) .. "(" .. tostring(__dterr) .. ") compiled=" .. tostring(__fn ~= nil) .. string.rep(" ", 4000))');
h.push('local __T = __fn()');
h.push('print("[TRACE] table ready" .. string.rep(" ", 4000))');
h.push('local __run = __T:' + MAINFN + '()');
h.push('print("[TRACE] runner ready: " .. tostring(type(__run)) .. string.rep(" ", 4000))');
h.push('pcall(function() __DUMPSTRINGS() end)');
h.push('pcall(function() __DUMPTABLES() end)');
h.push('print("[TRACE] strings dumped" .. string.rep(" ", 4000))');
h.push('local __ok, __err = pcall(__run)');
h.push('print("[TRACE] run ok=" .. tostring(__ok) .. " err=" .. tostring(__err):sub(1, 200) .. string.rep(" ", 4000))');

const hpath = path.join(wd, 'trace_harness.luau');
fs.writeFileSync(hpath, h.join('\n'), 'latin1');
console.log(`harness: ${hpath}; running ${timeoutSec}s (maxlog=${maxLog})...`);
const t0 = Date.now();
const res = spawnSync(path.join(ROOT, 'bin', 'luau'), [hpath], { cwd: wd, timeout: timeoutSec * 1000, maxBuffer: 1 << 30 });
const raw = res.stdout ? res.stdout.toString('latin1') : '';
const err = res.stderr ? res.stderr.toString('latin1') : '';
fs.writeFileSync(path.join(wd, 'raw_out.txt'), raw, 'latin1');
console.log(`exit=${res.status} signal=${res.signal || '-'} took=${((Date.now() - t0) / 1000).toFixed(1)}s stdout=${raw.length}B`);
const callLines = [];
for (const l of raw.split('\n')) {
  if (l.startsWith('>') || l.startsWith('<')) callLines.push(l.replace(/x{4,}$/, ''));
}
const logPath = path.join(wd, 'state_trace.log');
fs.writeFileSync(logPath, callLines.join('\n'), 'latin1');
console.log(`state call lines: ${callLines.length} -> ${logPath}`);
const markers = raw.split('\n').filter(l => l.startsWith('[TRACE]'));
for (const m of markers) console.log('  ' + m.slice(0, 150));
if (err) console.log('stderr:', err.slice(0, 400));
if (callLines.length) {
  console.log('--- first 12 calls:');
  for (const l of callLines.slice(0, 12)) console.log('  ' + l.slice(0, 190));
  console.log('--- last 30 calls:');
  for (const l of callLines.slice(-30)) console.log('  ' + l.slice(0, 190));
}
const chunks = [];
let curChunk = null;
for (const l of raw.split('\n')) {
  const cm = /^\\0CHUNK (\d+) (\d+) (.*)$/.exec(l);
  if (cm) { curChunk = { idx: +cm[1], len: +cm[2], name: cm[3], body: [] }; chunks.push(curChunk); continue; }
  const dm = /^\\0CDATA (.*)$/.exec(l);
  if (dm && curChunk) { curChunk.body.push(dm[1].replace(/x{4,}$/, '')); continue; }
  if (/^\\0CEND/.test(l)) { curChunk = null; continue; }
}
for (const c of chunks) {
  const bodyText = c.body.join('');
  const f = path.join(wd, `chunk_${c.idx}.luau`);
  fs.writeFileSync(f, bodyText.slice(0, c.len), 'latin1');
  console.log(`captured chunk ${c.idx} (name=${c.name}): ${bodyText.length}B -> ${f}`);
  console.log('  head: ' + JSON.stringify(bodyText.slice(0, 150)));
}
