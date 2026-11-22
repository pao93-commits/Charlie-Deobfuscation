'use strict';
// native_run.js -- NATIVE payload execution: capture the VM chunk + bytecode
// buffer offline (hex-safe), then run the VM chunk under plain bin/luau with a
// logging stub executor env. Nothing is patched, so no anti-tamper fires; the
// payload runs at native speed and its API calls are logged.
// usage: node scripts/native_run.js <sampleKey> [--capture-only]
const path = require('path');
const fs = require('fs');
const { spawnSync } = require('child_process');
const ROOT = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';
const RES = '/home/z/my-project/Charlie-Deobfuscation/results';

const SAMPLES = {
  v151_2153b: ['samples/v15_1/sample_v151_2153b779fa7a87f2.lua', 'v15_1'],
  v151_390ea: ['samples/v15_1/sample_v151_390ea6acb88b8f9f.lua', 'v15_1'],
  v151_cf96: ['samples/v15_1/sample_v151_cf96f658de290478.lua', 'v15_1'],
  v151_e20f: ['samples/v15_1/sample_v151_e20f3887d419069f.lua', 'v15_1'],
  v150_son: ['samples/v15_0/sample_v150_son.lua', 'v15_0'],
  v150_dispatch: ['samples/v15_0/sample_v150_dispatch.lua', 'v15_0'],
  v147: ['samples/v14_7/sample_v147_a.lua', 'v14_7'],
  v148: ['samples/v14_8/sample_v148_a.lua', 'v14_8'],
  v149: ['samples/v14_9/sample_v149_a.lua', 'v14_9'],
  v152_1: ['samples/v15_2/sample_v152_1.lua', 'v15_2'],
  v152_2: ['samples/v15_2/sample_v152_2.lua', 'v15_2'],
  v152_3: ['samples/v15_2/sample_v152_3.lua', 'v15_2'],
  v152_4: ['samples/v15_2/sample_v152_4.lua', 'v15_2'],
  v152_5: ['samples/v15_2/sample_v152_5.lua', 'v15_2'],
  v152_6: ['samples/v15_2/sample_v152_6.lua', 'v15_2'],
};

const key = process.argv[2];
const captureOnly = process.argv.includes('--capture-only');
if (!SAMPLES[key]) { console.error('unknown key', key); process.exit(1); }
const [relFile] = SAMPLES[key];
const src = fs.readFileSync(path.join(ROOT, relFile), 'latin1');
const wd = path.join(RES, `native_${key}`);
fs.mkdirSync(wd, { recursive: true });
const log = (...a) => console.log(`[${key}]`, ...a);

function longBracket(s) {
  let maxRun = 0, run = 0;
  for (const c of s) { if (c === '=') { run++; maxRun = Math.max(maxRun, run); } else run = 0; }
  const eq = '='.repeat(maxRun + 1);
  return '[' + eq + '[' + s + ']' + eq + ']';
}

// ---- stage 1: capture chunks + buffer args (hex-safe protocol) -------------
function capture() {
  const datatypes = fs.readFileSync(path.join(ROOT, 'runtime', 'datatypes.luau'), 'latin1');
  const h = [];
  h.push('--!nocheck');
  h.push('local function __hex(s)');
  h.push('  local t = table.create(#s)');
  h.push('  for i = 1, #s do t[i] = string.format("%02x", string.byte(s, i)) end');
  h.push('  return table.concat(t)');
  h.push('end');
  h.push('local __GE = getfenv()');
  h.push('local __DT_SRC = ' + longBracket(datatypes));
  h.push('local __DT = loadstring(__DT_SRC)()');
  h.push('pcall(function() for k, v in __DT do if type(k) == "string" then __GE[k] = v end end end)');
  h.push('if not __GE.Vector3 then __GE.Vector3 = { new = function(x, y, z) return vector.create(x or 0, y or 0, z or 0) end } end');
  h.push('__GE.task = { cancel = function() end, defer = function(f, ...) if type(f) == "function" then return f(...) end end, spawn = function(f, ...) if type(f) == "function" then return f(...) end end, wait = function() end, delay = function(d, f) if type(f) == "function" then return f() end end }');
  h.push('local __CAPTURE = {}');
  h.push('local __realLoadstring = loadstring');
  h.push('loadstring = function(src, name)');
  h.push('  __CAPTURE[#__CAPTURE + 1] = { src = src, name = name, bufs = {} }');
  h.push('  local cap = __CAPTURE[#__CAPTURE]');
  h.push('  return function(...)');
  h.push('    for i, v in table.pack(...) do');
  h.push('      if type(v) == "buffer" then cap.bufs[#cap.bufs + 1] = buffer.tostring(v) end');
  h.push('    end');
  h.push('    return nil');
  h.push('  end');
  h.push('end');
  h.push('local __PAYLOAD = ' + longBracket(src));
  h.push('local __loader = __realLoadstring(__PAYLOAD)');
  h.push('local __ok, __err = pcall(__loader)');
  h.push(`print("\\0RES " .. tostring(__ok) .. " " .. tostring(__err):sub(1, 120))`);
  h.push('for i, c in __CAPTURE do');
  h.push(`  print("\\0CHUNK " .. i .. " " .. #c.src)`);
  h.push('  print(c.src)');
  h.push('  for j, b in c.bufs do');
  h.push(`    print("\\0BUF " .. i .. "," .. j .. " " .. #b)`);
  h.push('    print(__hex(b))');
  h.push('  end');
  h.push('end');
  const hpath = path.join(wd, 'capture.luau');
  fs.writeFileSync(hpath, h.join('\n'), 'latin1');
  const t0 = Date.now();
  const res = spawnSync(path.join(ROOT, 'bin', 'luau'), [hpath], { cwd: wd, timeout: 35000, maxBuffer: 1 << 30 });
  const stdout = (res.stdout ? res.stdout.toString('latin1') : '');
  const out = { result: null, chunks: [] };
  let cur = null, hexNext = null;
  for (const line of stdout.split('\n')) {
    if (line.startsWith('\0RES ')) { out.result = line.slice(5); continue; }
    const cm = /^\0CHUNK (\d+) (\d+)$/.exec(line);
    if (cm) { cur = { idx: +cm[1], expectLen: +cm[2], body: [], bufs: [] }; out.chunks.push(cur); continue; }
    const bm = /^\0BUF (\d+),(\d+) (\d+)$/.exec(line);
    if (bm && cur) { cur.bufs.push({ idx: +bm[2], expectLen: +bm[3], hex: null }); continue; }
    if (cur && cur.bufs.length && cur.bufs[cur.bufs.length - 1].hex === null) {
      cur.bufs[cur.bufs.length - 1].hex = line.trim();
      continue;
    }
    if (cur && !cur.bufs.length) cur.body.push(line);
    else if (cur && cur.bufs.length && cur.bufs[cur.bufs.length - 1].hex !== null) {
      // more chunk body lines after buffers
      cur.body.push(line);
    }
  }
  for (const c of out.chunks) {
    c.source = c.body.join('\n');
    if (c.source.length > c.expectLen) c.source = c.source.slice(0, c.expectLen);
    for (const b of c.bufs) b.bytes = Buffer.from(b.hex || '', 'hex');
  }
  log(`capture: exit=${res.status} ${((Date.now() - t0) / 1000).toFixed(1)}s result=${out.result}`);
  for (const c of out.chunks) {
    log(`  chunk ${c.idx}: src=${c.source.length}B (expected ${c.expectLen}) bufs=${c.bufs.map(b => `${b.bytes.length}B (exp ${b.expectLen})`).join(',') || 'none'}`);
    fs.writeFileSync(path.join(wd, `chunk_${c.idx}.luau`), c.source, 'latin1');
    for (const b of c.bufs) fs.writeFileSync(path.join(wd, `buf_${c.idx}_${b.idx}.bin`), b.bytes);
  }
  return out;
}

// ---- stage 2: native payload run with logging stub env ---------------------
function nativeRun(cap) {
  const c = cap.chunks[0];
  if (!c) return null;
  const bufFile = path.join(wd, `buf_${c.idx}_1.bin`);
  const hasBuf = c.bufs.length && fs.existsSync(bufFile);
  // full Roblox datatype library from the project runtime (Rect, UDim, CFrame...)
  const datatypes = fs.readFileSync(path.join(ROOT, 'runtime', 'datatypes.luau'), 'latin1');
  const h = [];
  h.push('--!nocheck');
  h.push('local __realPrint = print');
  h.push('local __LOG = {}');
  h.push('local function __lg(s) if #__LOG < 20000 then __LOG[#__LOG + 1] = s; __realPrint("\\0LG " .. s .. string.rep(" ", 4096 - (#s % 4096))) end end');
  h.push('local __GT = {}');
  h.push('getgenv = function() return __GT end');
  h.push('local __GE = getfenv()');
  h.push('local __DT_SRC = ' + longBracket(datatypes));
  h.push('local __DT = loadstring(__DT_SRC)()');
  h.push('local __dtok, __dterr = pcall(function() for k, v in __DT do if type(k) == "string" then __GE[k] = v end end end)');
  h.push('__realPrint("\\0DT " .. tostring(__dtok) .. " " .. tostring(__dterr):sub(1,120) .. " Rect=" .. tostring(type(Rect)) .. " UDim=" .. tostring(type(UDim)))');
  h.push('if not __GE.Vector3 then __GE.Vector3 = { new = function(x, y, z) return vector.create(x or 0, y or 0, z or 0) end } end');
  h.push('__GE.task = { cancel = function() end, defer = function(f, ...) if type(f) == "function" then return f(...) end end, spawn = function(f, ...) if type(f) == "function" then return f(...) end end, wait = function() end, delay = function(d, f) if type(f) == "function" then return f() end end }');
  h.push('local function __autoproxy(path)');
  h.push('  return setmetatable({}, {');
  h.push('    __index = function(t, k) return __autoproxy(path .. "." .. tostring(k)) end,');
  h.push('    __call = function(t, ...) __lg(path .. "(...)") return __autoproxy(path .. "()") end,');
  h.push('    __newindex = function(t, k, v) __lg(path .. "." .. tostring(k) .. " = " .. tostring(v)) end');
  h.push('  })');
  h.push('end');
  h.push('__GE.Instance = { new = function(cn)');
  h.push('  __lg("local __inst" .. (function() __IN = (__IN or 0) + 1 return __IN end)() .. " = Instance.new(\\"" .. tostring(cn) .. "\\")")');
  h.push('  local __props = { Name = tostring(cn) }');
  h.push('  local __id = "i" .. tostring(math.floor(math.random() * 1e9))');
  h.push('  local function __default(k)');
  h.push('    if k == "Name" then return tostring(cn) end');
  h.push('    if type(k) == "string" then');
  h.push('      if k:sub(-6) == "Color3" or k:sub(-5) == "Color" then return Color3.new(0, 0, 0) end');
  h.push('      if k:sub(-5) == "UDim2" or k == "Size" or k == "Position" then return UDim2.new(0, 0, 0, 0) end');
  h.push('      if k:sub(-4) == "UDim" then return UDim.new(0, 0) end');
  h.push('      if k:sub(-6) == "Vector2" then return Vector2.new(0, 0) end');
  h.push('      if k:sub(-6) == "Vector3" then return Vector3.new(0, 0, 0) end');
  h.push('      if k:sub(-5) == "CFrame" then return CFrame.new() end');
  h.push('      if k:sub(-5) == "boolean" or k == "Visible" or k == "Enabled" or k == "Active" or k == "Selectable" then return false end');
  h.push('      if k == "Transparency" or k == "Opacity" or k:sub(-7) == "Percent" then return 0 end');
  h.push('      if k:sub(-6) == "number" or k == "ZIndex" or k == "Thickness" or k == "Weight" then return 0 end');
  h.push('    end');
  h.push('    return nil');
  h.push('  end');
  h.push('  return setmetatable({}, {');
  h.push('    __index = function(t, k)');
  h.push('      local v = __props[k]');
  h.push('      if v == nil then v = __default(k) end');
  h.push('      if type(k) ~= "string" then return nil end');
  h.push('      if k:sub(1, 2) == "Is" or k:sub(-4) == "gger" or k:sub(-6) == "Touched" then return nil end');
  h.push('      if v == nil then');
  h.push('        return function(...) __lg("__inst." .. tostring(k) .. "(" .. tostring(cn) .. ") called") return __autoproxy("__inst." .. tostring(k)) end');
  h.push('      end');
  h.push('      return v');
  h.push('    end,');
  h.push('    __newindex = function(t, k, v)');
  h.push('      __props[k] = v');
  h.push('      __lg("__inst." .. tostring(k) .. " = " .. (type(v) == "string" and "\\"" .. v .. "\\"" or tostring(v)))');
  h.push('    end');
  h.push('  })');
  h.push('end }');
  h.push('__GE.Enum = { Humanoid = {}, Material = {}, CameraType = {} }');
  h.push('__GE.game = setmetatable({}, { __index = function(t, k) return __autoproxy("game." .. tostring(k)) end })');
  h.push('__GE.workspace = __GE.game');
  h.push('__GE.script = { Name = "Script" }');
  h.push('__GE.identifyexecutor = function() return "Wave" end');
  h.push('__GE.Random = Random or { new = function(seed) return { NextNumber = function(self, a, b) if a then return (a + b) / 2 end return 0.5 end, NextInteger = function(self, a, b) return a end } end }');
  h.push('local __cap = ' + longBracket(c.source));
  h.push('local __chunkFn = loadstring(__cap)');
  h.push('if __chunkFn then setfenv(__chunkFn, __GE) end');
  h.push(hasBuf
    ? 'local __bufHex = ' + JSON.stringify(fs.readFileSync(bufFile).toString('hex')) + ';'
    : 'local __bufHex = ""');
  h.push('local function __fromHex(hx)');
  h.push('  local buf = buffer.create(#hx / 2)');
  h.push('  for i = 1, #hx, 2 do buffer.writeu8(buf, (i - 1) / 2, tonumber(string.sub(hx, i, i + 1), 16)) end');
  h.push('  return buf');
  h.push('end');
  h.push('local __buf = __fromHex(__bufHex)');
  h.push('local __r1, __r2 = __chunkFn(__buf)');
  h.push('__realPrint("\\0STAGE1 " .. tostring(__r1) .. " " .. tostring(__r2):sub(1,80))');
  h.push('local __ok, __err');
  h.push('if type(__r1) == "function" then __ok, __err = pcall(__r1) else __ok, __err = false, "no fn returned" end');
  h.push('__realPrint("\\0NAT-RES " .. tostring(__ok) .. " " .. tostring(__err):sub(1, 300))');
  h.push('__realPrint("\\0NAT-LOG " .. #__LOG)');
  h.push('for i, s in __LOG do __realPrint("\\0LG " .. s) end');
  const hpath = path.join(wd, 'native.luau');
  fs.writeFileSync(hpath, h.join('\n'), 'latin1');
  const t0 = Date.now();
  const res = spawnSync(path.join(ROOT, 'bin', 'luau'), [hpath], { cwd: wd, timeout: 120000, maxBuffer: 1 << 30 });
  const raw = res.stdout || Buffer.alloc(0);
  const stdout = raw.slice(0, 8 << 20).toString('latin1') + '\n[MIDDLE-SKIPPED ' + raw.length + ' bytes]\n' + raw.slice(Math.max(0, raw.length - (8 << 20))).toString('latin1');
  const stderr = (res.stderr ? res.stderr.toString('latin1') : '').slice(0, 500);
  const lines = stdout.split('\n');
  const logLines = [];
  let natRes = null, natLogN = 0;
  for (const line of lines) {
    if (line.startsWith('\0NAT-RES ')) { natRes = line.slice(9); continue; }
    if (line.startsWith('\0NAT-LOG ')) { natLogN = parseInt(line.slice(9), 10) || 0; continue; }
    if (line.startsWith('\0LG ')) { logLines.push(line.slice(4)); continue; }
  }
  log(`native run: exit=${res.status} ${((Date.now() - t0) / 1000).toFixed(1)}s stdout=${raw.length}B`);
  log(`  result: ${natRes}`);
  log(`  log entries: ${logLines.length} (declared ${natLogN})`);
  for (const l of logLines.slice(0, 25)) log('   ', l.slice(0, 160));
  if (stderr) log('  stderr:', stderr);
  fs.writeFileSync(path.join(wd, 'native_log.txt'), logLines.join('\n'), 'latin1');
  return { natRes, logLines };
}

const cap = capture();
if (!captureOnly && cap.chunks.length) nativeRun(cap);
