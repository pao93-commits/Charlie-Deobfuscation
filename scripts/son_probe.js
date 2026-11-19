'use strict';
// son_probe.js -- instrumented loader-run diagnosis for a sample that stalls:
//  1. global-env __index logger (rawget-walk parent chain, no recursion)
//  2. datatypes installed via __realLoadstring BEFORE the shim
//  3. executor-style debug library (getinfo/getlocal/getupvalue/...) with
//     member-access logging
//  4. missing globals -> logging proxies (log member reads/calls, return
//     sub-proxies) so probes never hard-crash; we see exactly what is probed
//  5. bit32.bxor heartbeat: runaway count = tamper junk loop (user hint);
//     every diagnostic print carries an 8KB filler so output survives SIGTERM
// usage: node scripts/son_probe.js <sampleKey> [timeoutSec]
const path = require('path');
const fs = require('fs');
const { spawnSync } = require('child_process');
const ROOT = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';
const { instrument } = require(ROOT + '/src/core/instrument.js');
const { detect, resolveProfile } = require(ROOT + '/src/core/detect.js');
const profiles = require(ROOT + '/src/core/profile.js');

const SAMPLES = {
  v150_son: 'samples/v15_0/sample_v150_son.lua',
  v150_dispatch: 'samples/v15_0/sample_v150_dispatch.lua',
  v147: 'samples/v14_7/sample_v147_a.lua',
  v148: 'samples/v14_8/sample_v148_a.lua',
  v149: 'samples/v14_9/sample_v149_a.lua',
  v152_1: 'samples/v15_2/sample_v152_1.lua',
  v152_2: 'samples/v15_2/sample_v152_2.lua',
  v152_4: 'samples/v15_2/sample_v152_4.lua',
  v152_5: 'samples/v15_2/sample_v152_5.lua',
  v152_6: 'samples/v15_2/sample_v152_6.lua',
};

function longBracket(s) {
  let maxRun = 0, run = 0;
  for (const c of s) { if (c === '=') { run++; maxRun = Math.max(maxRun, run); } else run = 0; }
  const eq = '='.repeat(maxRun + 1);
  return '[' + eq + '[' + s + ']' + eq + ']';
}

const key = process.argv[2];
const timeoutSec = parseInt(process.argv[3] || '150', 10);
if (!SAMPLES[key]) { console.error('unknown key'); process.exit(1); }
let src = fs.readFileSync(path.join(ROOT, SAMPLES[key]), 'latin1');

// optional: per-loop iteration counters (LOOPCOUNT=1) -- tag every loop body
// with a table-op counter; the heartbeat then shows which loop explodes
let loopTags = [];
if (process.env.LOOPCOUNT) {
  const { parse, walk, lineOffsets, offsetAt, parseLoc } = require(ROOT + '/src/core/ast.js');
  const { applyEdits } = require(ROOT + '/src/core/ast.js');
  const parsed = parse(src);
  if (parsed.json) {
    const loopTypes = new Set(['AstStatWhile', 'AstStatRepeat', 'AstStatFor', 'AstStatForIn']);
    const edits = [];
    let id = 0;
    for (const { node } of walk(parsed.json.root, n => loopTypes.has(n.type))) {
      id += 1;
      const loc = parseLoc(node.location);
      const bodyLoc = node.body && parseLoc(node.body.location);
      if (!bodyLoc) continue;
      const at = offsetAt(src, lineOffsets(src), bodyLoc.begin.line, bodyLoc.begin.column);
      edits.push({ pos: at, len: 0, text: `__LC[${id}]=(__LC[${id}] or 0)+1;` });
      loopTags.push({ id, kind: node.type.replace('AstStat', ''), line: loc.begin.line, col: loc.begin.column });
    }
    src = applyEdits(src, edits);
    console.log(`loop counters: ${loopTags.length} loops tagged`);
  } else console.log('LOOPCOUNT parse failed');
}

// instrument the payload: spin patches at dispatch heads + entry hooks, so the
// watchdog reports the exact dispatch site (s) and last closure entry (e)
let sites = {};
if (!process.env.CLEAN) try {
  for (const v of Object.values(require(ROOT + '/src/core/detect.js').VERSION_IDS)) { try { profiles.register(require(ROOT + '/src/versions/' + v + '.js')); } catch (e) {} }
  const det = detect(src);
  let profile = { dispatch: { whileTrue: true, repeatFalse: true } };
  try { const pid = resolveProfile(det); if (pid) profile = profiles.get(pid); } catch (e) {}
  const inst = instrument(src, profile, { tag: 'probe' });
  if (inst.ok) {
    src = inst.patched;
    sites = inst.sites || {};
    console.log(`instrumented: ${inst.edits} edits, ${Object.keys(sites).length} sites`);
  } else console.log('instrument failed:', inst.errors);
} catch (e) { console.log('instrument error:', e.message); }

const wd = path.join('/home/z/my-project/Charlie-Deobfuscation/results', 'probe_' + key);
fs.mkdirSync(wd, { recursive: true });
// CLEAN=1 -> the payload runs with zero hot-path wrappers (no bit32 wrap, no
// spin instrumentation): Luraph derives decryption keys from stack depth, so
// any wrapper frame corrupts the decode and trips the anti-tamper junk loop.
const CLEAN = Boolean(process.env.CLEAN);

const h = [];
h.push('--!nocheck');
h.push('local __t0 = os.clock()');
h.push('local __seen = {}');
h.push('local __missCount = 0');
h.push('local __rget, __ttype, __tostr, __print, __fmt, __clock = rawget, type, tostring, print, string.format, os.clock');
h.push('local __filler = string.rep("x", 8192)');
h.push('local function __log(m) __print("[LOG] " .. m .. "\\n" .. __filler) end');
h.push('local __GE = getfenv()');
h.push('local __omt = getmetatable(__GE)');
h.push('local __parent = __omt and __omt.__index or nil');
h.push('local function __safeLookup(k)');
h.push('  local __t = __parent');
h.push('  local __depth = 0');
h.push('  while __ttype(__t) == "table" and __depth < 8 do');
h.push('    local __v = __rget(__t, k)');
h.push('    if __v ~= nil then return __v end');
h.push('    local __mt2 = getmetatable(__t)');
h.push('    __t = __mt2 and __mt2.__index or nil');
h.push('    if __ttype(__t) == "function" then return nil end');
h.push('    __depth += 1');
h.push('  end');
h.push('  return nil');
h.push('end');
h.push('local __realLoadstring = loadstring');
h.push('local __realDebug = debug');
h.push('local __realBit32 = bit32');
h.push('local __realBxor = __realBit32.bxor');
h.push('local __realVector = vector');
h.push('if PROBE_DT_MARKER then end');
if (process.env.PROBE_DT) {
  const datatypes = fs.readFileSync(path.join(ROOT, 'runtime', 'datatypes.luau'), 'latin1');
  h.push('local __DTok, __DTres = pcall(function() local __DT = __realLoadstring(' + longBracket(datatypes) + ')() local n = 0 for k, v in __DT do if __ttype(k) == "string" then __GE[k] = v n += 1 end end return n end)');
  h.push('__log("[DT] ok=" .. __tostr(__DTok) .. " err=" .. __tostr(__DTres):sub(1, 100))');
}
h.push('__GE.Vector3 = __GE.Vector3 or { new = function(x, y, z) return __realVector.create(x or 0, y or 0, z or 0) end }');
h.push('__GE.Vector2 = __GE.Vector2 or { new = function(x, y) return __realVector.create(x or 0, y or 0, 0) end }');
h.push('__GE.task = __GE.task or { cancel = function() end, defer = function(f, ...) if __ttype(f) == "function" then return f(...) end end, spawn = function(f, ...) if __ttype(f) == "function" then return f(...) end end, wait = function() end, delay = function(d, f) if __ttype(f) == "function" then return f() end end }');
h.push('__GE.Instance = __GE.Instance or { new = function(cn) return setmetatable({ Name = cn, ClassName = cn }, {}) end }');
h.push('__GE.Enum = __GE.Enum or { Humanoid = {}, Material = {}, CameraType = {} }');
h.push('__GE.islclosure = __GE.islclosure or function(f) return __ttype(f) == "function" end');
h.push('__GE.iscclosure = __GE.iscclosure or function(f) return false end');
h.push('__GE.is_l_closure = __GE.is_l_closure or function(f) return __ttype(f) == "function" end');
h.push('__GE.is_c_closure = __GE.is_c_closure or function(f) return false end');
h.push('__GE.checkcaller = __GE.checkcaller or function() return true end');
h.push('__GE.identifyexecutor = __GE.identifyexecutor or function() return "Wave" end');
h.push('__GE.getexecutorname = __GE.getexecutorname or function() return "Wave" end');
h.push('__GE.getgenv = __GE.getgenv or function() return __GE end');
h.push('__GE.getgenv().SCRIPT_KEY = "PROBEKEY"');
h.push('__GE.game = __GE.game or setmetatable({}, { __index = function(t, k) return setmetatable({}, { __index = function() return function() return nil end end }) end })');
h.push('__GE.workspace = __GE.workspace or __GE.game');
h.push('__GE.script = __GE.script or { Name = "Script", ClassName = "Script" }');
h.push('__GE.hookfunction = __GE.hookfunction or function(old) return old end');
h.push('__GE.newcclosure = __GE.newcclosure or function(f) return f end');
h.push('__GE.request = __GE.request or function() return { StatusCode = 200, Body = "{}", Success = true } end');
h.push('__GE.http_request = __GE.http_request or __GE.request');
h.push('__GE.Random = __GE.Random or { new = function(seed) return { NextNumber = function(self, a, b) if a then return (a + b) / 2 end return 0.5 end, NextInteger = function(self, a, b) return a end } end }');
h.push('local __dbgMT = {');
h.push('  getinfo = function(f, what)');
h.push('    local info = { source = "=Script", short_src = "Script", what = "Lua", name = "main", currentline = 1, linedefined = 0, lastlinedefined = 0, nups = 0, nparams = 0, isvararg = false, func = __ttype(f) == "function" and f or nil, ftransfer = 0, ntransfer = 0 }');
h.push('    return info');
h.push('  end,');
h.push('  getlocal = function(f, n) return nil end,');
h.push('  setlocal = function(f, n, v) return nil end,');
h.push('  getupvalue = function(f, n) return nil end,');
h.push('  setupvalue = function(f, n, v) return nil end,');
h.push('  getregistry = function() return {} end,');
h.push('  sethook = function() end,');
h.push('  gethook = function() return nil end,');
h.push('  info = __realDebug and __realDebug.info or function() return 0 end,');
h.push('  traceback = __realDebug and __realDebug.traceback or function() return "stack traceback:" end,');
h.push('  profile = { begin = function() end, end2 = function() end },');
h.push('}');
h.push('local __debugSeen = {}');
h.push('__GE.debug = setmetatable(__dbgMT, { __index = function(t, k)');
h.push('  if not __debugSeen[k] then __debugSeen[k] = true __log("[DEBUG-INDEX] " .. __tostr(k) .. " t=" .. __fmt("%.2f", __clock() - __t0)) end');
h.push('  return __rget(__dbgMT, k)');
h.push('end })');
h.push('local __missingProxySeen = {}');
h.push('local function __makeProxy(name)');
h.push('  local sub = {}');
h.push('  local function access(k)');
h.push('    local mk = name .. "." .. __tostr(k)');
h.push('    if not __missingProxySeen[mk] then __missingProxySeen[mk] = true __log("[PROXY] " .. mk .. " t=" .. __fmt("%.2f", __clock() - __t0)) end');
h.push('    return sub');
h.push('  end');
h.push('  setmetatable(sub, { __index = access, __call = function(_, ...) local mk = name .. "()" if not __missingProxySeen[mk] then __missingProxySeen[mk] = true __log("[PROXY-CALL] " .. mk .. " t=" .. __fmt("%.2f", __clock() - __t0)) end return sub end, __tostring = function() return name end })');
h.push('  return sub');
h.push('end');
h.push('setmetatable(__GE, { __index = function(t, k)');
h.push('  __missCount += 1');
h.push('  local v = __safeLookup(k)');
h.push('  if v ~= nil then return v end');
h.push('  if not __seen[k] then __seen[k] = true __log("[GLOBAL-MISS] " .. __tostr(k) .. " -> proxy t=" .. __fmt("%.2f", __clock() - __t0)) end');
h.push('  return __makeProxy(__tostr(k))');
h.push('end })');
if (!CLEAN) {
h.push('local __bxorCount = 0');
h.push('local __callSite = {}');
h.push('local __opCount = {}');
h.push('local __ring = {}');
h.push('local __ringN = 0');
h.push('local __dbgInfo = __realDebug and __realDebug.info');
h.push('local function __wrapOp(opname, fn)');
h.push('  return function(...)');
h.push('    local __c = __opCount[opname]');
h.push('    __opCount[opname] = (__c and __c + 1) or 1');
h.push('    if opname == "bxor" then __bxorCount += 1 end');
h.push('    __ringN += 1');
h.push('    if __ringN % 53 == 0 then');
h.push('      local __a, __b = ...');
h.push('      local __ok, __src, __line = pcall(__dbgInfo, 3, "sl")');
h.push('      __ring[#__ring + 1] = opname .. "(" .. __tostr(__a):sub(1, 30) .. "," .. __tostr(__b):sub(1, 16) .. ")@" .. __tostr(__line)');
h.push('      if #__ring > 30 then table.remove(__ring, 1) end');
h.push('    end');
h.push('    if opname == "bxor" then');
h.push('      if __bxorCount % 250000 == 0 then');
h.push('        local __ok, __src, __line = pcall(__dbgInfo, 3, "sl")');
h.push('        if __ok and __src then local __ck = __tostr(__src) .. ":" .. __tostr(__line) if #__callSite < 64 or __callSite[__ck] then __callSite[__ck] = (__callSite[__ck] or 0) + 250000 end end');
h.push('      end');
h.push('      if __bxorCount % 50000000 == 0 then');
h.push('        local __oc = {}');
h.push('        for __k, __v in __opCount do __oc[#__oc + 1] = __k .. "=" .. __v end');
h.push('        table.sort(__oc)');
h.push('        local __s = ""');
h.push('        for i = 1, math.min(#__oc, 12) do __s = __s .. " " .. __oc[i] end');
h.push('        local __r = ""');
h.push('        for i = math.max(1, #__ring - 14), #__ring do __r = __r .. " ; " .. __ring[i] end');
h.push('        __log("[BXOR] n=" .. __bxorCount .. " t=" .. __fmt("%.2f", __clock() - __t0) .. __s .. " RING:" .. __r)');
h.push('      end');
h.push('      if __bxorCount > 100000000000 then error("[TRIPWIRE] runaway") end');
h.push('    end');
h.push('    return fn(...)');
h.push('  end');
h.push('end');
h.push('local __bit32 = setmetatable({}, { __index = function(t, k)');
h.push('  local __f = __realBit32[k]');
h.push('  if __ttype(__f) == "function" then return __wrapOp(k, __f) end');
h.push('  return __f');
h.push('end })');
h.push('__GE.bit32 = __bit32');
}
if (!CLEAN) {
h.push('__PID = { n = 0 }');
h.push('__ENT = { n = 0 }');
h.push('__PLAST = {}');
h.push('__SKIPP = {}');
h.push('__PA = { n = 0 }');
h.push('__LC = {}');
h.push('__SPIN = { n = 0, step = 5000000, s = 0, e = 0, f = function()');
h.push('  __log("[SPIN] s=" .. __tostr(__SPIN.s) .. " e=" .. __tostr(__SPIN.e) .. " n=" .. __tostr(__SPIN.n) .. " bxor=" .. __tostr(__bxorCount) .. " t=" .. __fmt("%.2f", __clock() - __t0))');
h.push('end }');
}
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
h.push('      if __ttype(v) == "buffer" then cap.bufs[#cap.bufs + 1] = buffer.tostring(v) end');
h.push('    end');
h.push('    return nil');
h.push('  end');
h.push('end');
h.push('__GE.loadstring = loadstring');
h.push('local __PAYLOAD = ' + longBracket(src));
h.push('local __loader = __realLoadstring(__PAYLOAD)');
h.push('local __ok, __err = pcall(__loader)');
if (CLEAN) {
h.push(`print("[RES] ok=" .. tostring(__ok) .. " err=" .. tostring(__err):sub(1, 200) .. " miss=" .. tostring(__missCount) .. " t=" .. string.format("%.2f", os.clock() - __t0) .. string.rep(" ", 4000))`);
} else {
h.push(`__log("[RES] ok=" .. __tostr(__ok) .. " err=" .. __tostr(__err):sub(1, 200) .. " bxor=" .. __bxorCount .. " miss=" .. __missCount .. " t=" .. __fmt("%.2f", __clock() - __t0))`);
}
h.push('for i, c in __CAPTURE do');
h.push(`  print("\\0BUFS " .. i .. " " .. #c.bufs .. string.rep(" ", 4000))`);
h.push('end');
h.push('__log("[DONE] t=" .. __fmt("%.2f", __clock() - __t0))');

h.join('\n').replace('if PROBE_DT_MARKER then end\n', '');

const hpath = path.join(wd, 'probe.luau');
fs.writeFileSync(hpath, h.join('\n').replace('if PROBE_DT_MARKER then end\n', ''), 'latin1');
console.log(`harness: ${hpath} (${h.join('\n').length}B); running ${timeoutSec}s...`);
const t0 = Date.now();
const res = spawnSync(path.join(ROOT, 'bin', 'luau'), [hpath], { cwd: wd, timeout: timeoutSec * 1000, maxBuffer: 1 << 30 });
const out = (res.stdout ? res.stdout.toString('latin1') : '');
const err = (res.stderr ? res.stderr.toString('latin1') : '');
console.log(`exit=${res.status} signal=${res.signal || '-'} took=${((Date.now() - t0) / 1000).toFixed(1)}s stdout=${out.length}B`);
const lines = out.split('\n').filter(l => l.startsWith('[LOG]') || l.startsWith('['));
for (const l of lines.slice(0, 80)) console.log('  ' + l.slice(0, 200));
const nChunks = (out.match(/\0CHUNK /g) || []).length;
console.log(`chunks captured: ${nChunks}`);
const spinSites = new Set();
for (const l of lines) {
  const m = /s=(\d+) e=(\d+)/.exec(l);
  if (m) { spinSites.add(m[1]); spinSites.add(m[2]); }
}
for (const id of spinSites) console.log(`site ${id}: ${sites[id] || '?'}`);
if (loopTags.length) {
  console.log('loop tag map:');
  for (const t of loopTags) console.log(`  L${t.id} ${t.kind} @${t.line}:${t.col}`);
}
if (nChunks) {
  const chunks = [];
  let curChunk = null;
  for (const l of out.split('\n')) {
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
    console.log(`saved chunk ${c.idx} (name=${c.name}) -> ${f} (${bodyText.length}B) head=${JSON.stringify(bodyText.slice(0, 120))}`);
  }
}
if (err) console.log('stderr:', err.slice(0, 500));
