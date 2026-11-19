'use strict';
// native_run2.js -- native payload execution with identity-tracked auto-proxies.
// Every proxy gets a stable id; every read/call/write on any proxy is logged,
// giving a complete semantic trace of the script's observable behavior.
// usage: node scripts/native_run2.js <sampleKey>
const path = require('path');
const fs = require('fs');
const { spawnSync } = require('child_process');
const ROOT = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';
const RES = '/home/z/my-project/Charlie-Deobfuscation/results';
const CAP = path.join(RES, 'decomp_all');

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
if (!SAMPLES[key]) { console.error('unknown key'); process.exit(1); }
const [relFile] = SAMPLES[key];
const src = fs.readFileSync(path.join(ROOT, relFile), 'latin1');
const wd = path.join(CAP, key);
fs.mkdirSync(wd, { recursive: true });
const log = (...a) => console.log(`[${key}]`, ...a);

function longBracket(s) {
  let maxRun = 0, run = 0;
  for (const c of s) { if (c === '=') { run++; maxRun = Math.max(maxRun, run); } else run = 0; }
  const eq = '='.repeat(maxRun + 1);
  return '[' + eq + '[' + s + ']' + eq + ']';
}

const chunkPath = path.join(wd, 'chunk_1.luau');
const bufPath = path.join(wd, 'buf_1_1.bin');
const hasChunk = fs.existsSync(chunkPath) && fs.existsSync(bufPath);

// capture chunk if missing
if (!hasChunk) {
  log('no chunk on disk; capturing...');
  const cap = fs.readFileSync(path.join(RES, 'decomp_all', key, 'capture.luau'), 'latin1');
  const res = spawnSync(path.join(ROOT, 'bin', 'luau'), [path.join(RES, 'decomp_all', key, 'capture.luau')], { cwd: wd, timeout: 40000, maxBuffer: 1 << 30 });
  log('capture exit=', res.status);
}

if (!fs.existsSync(chunkPath) || !fs.existsSync(bufPath)) {
  log('NO chunk/buffer for', key, '- cannot run native');
  process.exit(0);
}

// ---- stage 2: identity-traced native run -----------------------------------
const chunk = fs.readFileSync(chunkPath, 'latin1');
const bufHex = fs.readFileSync(bufPath).toString('hex');
const datatypes = fs.readFileSync(path.join(ROOT, 'runtime', 'datatypes.luau'), 'latin1');
const h = [];
h.push('--!nocheck');
h.push('local __realPrint = print');
h.push('local __LOG = {}');
h.push('local function lg(s) if #__LOG < 60000 then __LOG[#__LOG + 1] = s __realPrint(s .. string.rep(" ", 4200 - (#s % 4200))) end end');
h.push('local __GT = {}');
h.push('local __GE = getfenv()');
h.push('getgenv = function() return __GT end');
h.push('local __DT_SRC = ' + longBracket(datatypes));
h.push('pcall(function() local __DT = loadstring(__DT_SRC)() for k, v in __DT do if type(k) == "string" then getfenv()[k] = v end end end)');
h.push('if not getfenv().Vector3 then getfenv().Vector3 = { new = function(x, y, z) return vector.create(x or 0, y or 0, z or 0) end } end');
h.push('local __PID = 0');
h.push('local __PNAMES = {}');
h.push('local function __proxy(path)');
h.push('  __PID += 1');
h.push('  local id = __PID');
h.push('  __PNAMES[id] = path');
h.push('  lg("PROXY " .. id .. " = " .. path)');
h.push('  return setmetatable({ __id = id }, {');
h.push('    __index = function(t, k) lg("READ " .. id .. "." .. tostring(k) .. " (" .. path .. ")") return __proxy(path .. "." .. tostring(k)) end,');
h.push('    __newindex = function(t, k, v) local vs = type(v) == "table" and v.__id and ("proxy" .. v.__id) or tostring(v) lg("WRITE " .. id .. "." .. tostring(k) .. " = " .. vs) rawset(t, tostring(k) .. "_v", v) end,');
h.push('    __call = function(t, ...) local a = {} for i = 1, select("#", ...) do local v = select(i, ...) a[i] = type(v) == "table" and v.__id and ("proxy" .. v.__id) or tostring(v) end lg("CALL " .. id .. " (" .. path .. ")(" .. table.concat(a, ", ") .. ")") return __proxy(path .. "()") end,');
h.push('  })');
h.push('end');
h.push('__GE.Instance = { new = function(cn) lg("INSTANCE " .. tostring(cn)) return __proxy("Instance.new(\\"" .. tostring(cn) .. "\\")") end }');
h.push('__GE.Enum = setmetatable({}, { __index = function(t, k) return setmetatable({}, { __index = function(t2, k2) lg("ENUM " .. tostring(k) .. "." .. tostring(k2)) return "Enum." .. tostring(k) .. "." .. tostring(k2) end }) end })');
h.push('__GE.game = __proxy("game")');
h.push('__GE.workspace = __proxy("workspace")');
h.push('__GE.script = __proxy("script")');
h.push('__GE.task = { cancel = function() end, defer = function(f, ...) if type(f) == "function" then return f(...) end end, spawn = function(f, ...) if type(f) == "function" then return f(...) end end, wait = function() end, delay = function(d, f) if type(f) == "function" then return f() end end }');
h.push('__GE.identifyexecutor = function() return "Wave" end');
h.push('__GE.Random = Random or { new = function(seed) return { NextNumber = function(self, a, b) if a then return (a + b) / 2 end return 0.5 end, NextInteger = function(self, a, b) return a end } end }');
h.push('__GE.warn = function(...) local a = {} for i = 1, select("#", ...) do a[i] = tostring(select(i, ...)) end lg("WARN " .. table.concat(a, " ")) end');
h.push('local __cap = ' + longBracket(chunk));
h.push('local __chunkFn = loadstring(__cap)');
h.push('if setfenv then setfenv(__chunkFn, getfenv()) end');
h.push('local __buf = buffer.create(' + (bufHex.length / 2) + ')');
h.push('local __hx = "' + bufHex + '"');
h.push('for i = 1, #__hx, 2 do buffer.writeu8(__buf, (i - 1) / 2, tonumber(__hx:sub(i, i + 1), 16)) end');
h.push('local __r1, __r2 = __chunkFn(__buf)');
h.push('lg("CHUNKRET " .. tostring(__r1) .. " " .. tostring(__r2))');
h.push('local __ok, __err');
h.push('if type(__r1) == "function" then __ok, __err = pcall(__r1) else __ok, __err = false, "no fn returned" end');
h.push('lg("RUNRES " .. tostring(__ok) .. " " .. tostring(__err):sub(1, 150))');
h.push('__realPrint("\\0LOG " .. #__LOG)');
h.push('for i = 1, #__LOG do __realPrint("\\0L " .. __LOG[i]) end');
const hpath = path.join(wd, 'native2.luau');
fs.writeFileSync(hpath, h.join('\n'), 'latin1');

const t0 = Date.now();
const res = spawnSync(path.join(ROOT, 'bin', 'luau'), [hpath], { cwd: wd, timeout: 150000, maxBuffer: 1 << 30 });
const text = (res.stdout || Buffer.alloc(0)).toString('latin1');
const lines = text.split('\n');
let declared = 0;
const out = [];
for (const l of lines) {
  if (l.startsWith('\0LOG ')) { declared = parseInt(l.slice(5), 10) || 0; continue; }
  if (l.startsWith('\0L ')) out.push(l.slice(3));
}
fs.writeFileSync(path.join(wd, 'native2_log.txt'), out.join('\n'), 'latin1');
log(`native2: exit=${res.status} ${((Date.now() - t0) / 1000).toFixed(1)}s entries=${out.length}/${declared}`);
for (const l of out.slice(0, 30)) log('  ', l.slice(0, 140));
