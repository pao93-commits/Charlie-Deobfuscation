'use strict';
// diag_load.js -- minimal diagnostic: run a payload with a bare env, print the
// exact error and any loadstring calls. Used to find which env function each
// sample's loader needs.
const path = require('path');
const fs = require('fs');
const { spawnSync } = require('child_process');
const ROOT = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';
const RES = '/home/z/my-project/Charlie-Deobfuscation/results';

const SAMPLES = {
  v151_2153b: 'samples/v15_1/sample_v151_2153b779fa7a87f2.lua',
  v151_390ea: 'samples/v15_1/sample_v151_390ea6acb88b8f9f.lua',
  v151_cf96: 'samples/v15_1/sample_v151_cf96f658de290478.lua',
  v151_e20f: 'samples/v15_1/sample_v151_e20f3887d419069f.lua',
  v150_son: 'samples/v15_0/sample_v150_son.lua',
  v150_dispatch: 'samples/v15_0/sample_v150_dispatch.lua',
  v147: 'samples/v14_7/sample_v147_a.lua',
  v148: 'samples/v14_8/sample_v148_a.lua',
  v149: 'samples/v14_9/sample_v149_a.lua',
  v152_1: 'samples/v15_2/sample_v152_1.lua',
  v152_2: 'samples/v15_2/sample_v152_2.lua',
  v152_3: 'samples/v15_2/sample_v152_3.lua',
  v152_4: 'samples/v15_2/sample_v152_4.lua',
  v152_5: 'samples/v15_2/sample_v152_5.lua',
  v152_6: 'samples/v15_2/sample_v152_6.lua',
};

const key = process.argv[2];
if (!SAMPLES[key]) { console.error('unknown key'); process.exit(1); }
const src = fs.readFileSync(path.join(ROOT, SAMPLES[key]), 'latin1');
const wd = path.join(RES, 'decomp_all', key);
fs.mkdirSync(wd, { recursive: true });

function longBracket(s) {
  let maxRun = 0, run = 0;
  for (const c of s) { if (c === '=') { run++; maxRun = Math.max(maxRun, run); } else run = 0; }
  const eq = '='.repeat(maxRun + 1);
  return '[' + eq + '[' + s + ']' + eq + ']';
}

const h = [];
h.push('--!nocheck');
h.push('local __realPrint = print');
h.push('local __GE = getfenv()');
// log every global READ of a missing name via a metatable on a fresh env
h.push('local __MISS = {}');
h.push('local __LOGENV = __GE');
h.push('local __DT_SRC = ' + longBracket(fs.readFileSync(path.join(ROOT, 'runtime', 'datatypes.luau'), 'latin1')));
h.push('local __dtok, __dtres = pcall(function() local __DT = loadstring(__DT_SRC)() local n = 0 for k, v in __DT do if type(k) == "string" then __GE[k] = v n = n + 1 end end return n end)');
h.push('__realPrint("\\0DT " .. tostring(__dtok) .. " n=" .. tostring(__dtres) .. " UDim=" .. tostring(type(__GE.UDim)) .. " UDim2=" .. tostring(type(__GE.UDim2)) .. " Vector3=" .. tostring(type(__GE.Vector3)))');
h.push('__GE.task = { cancel = function() end, defer = function(f, ...) if type(f) == "function" then return f(...) end end, spawn = function(f, ...) if type(f) == "function" then return f(...) end end, wait = function() end, delay = function(d, f) if type(f) == "function" then return f() end end }');
h.push('if not __GE.Vector3 then __GE.Vector3 = { new = function(x, y, z) return vector.create(x or 0, y or 0, z or 0) end } end');
h.push('if not __GE.Vector2 then __GE.Vector2 = { new = function(x, y) return vector.create(x or 0, y or 0, 0) end } end');
h.push('if not __GE.CFrame then __GE.CFrame = { new = function(x, y, z) return { Position = vector.create(x or 0, y or 0, z or 0) } end } end');
h.push('if not __GE.Path2DControlPoint then __GE.Path2DControlPoint = { new = function(...) return { Position = vector.create(0, 0, 0) } end } end');
h.push('if not __GE.Vector3int16 then __GE.Vector3int16 = { new = function(x, y, z) return vector.create(x or 0, y or 0, z or 0) end } end');
h.push('__GE.Instance = { new = function(cn) return setmetatable({}, {}) end }');
h.push('__GE.game = setmetatable({}, { __index = function(t, k) return setmetatable({}, { __index = function() return function() return nil end end }) end })');
h.push('__GE.workspace = __GE.game');
h.push('__GE.script = { Name = "Script" }');
h.push('__GE.identifyexecutor = function() return "Wave" end');
h.push('__GE.Enum = { Humanoid = {}, Material = {}, CameraType = {} }');
h.push('-- EXEC-STUB-DISABLED __GE.islclosure = function() return true end');
h.push('-- EXEC-STUB-DISABLED __GE.iscclosure = function() return true end');
h.push('-- EXEC-STUB-DISABLED __GE.is_l_closure = function() return true end');
h.push('-- EXEC-STUB-DISABLED __GE.is_c_closure = function() return true end');
h.push('-- EXEC-STUB-DISABLED __GE.checkcaller = function() return true end');
h.push('-- EXEC-STUB-DISABLED __GE.getexecutorname = function() return "Wave" end');
h.push('-- EXEC-STUB-DISABLED __GE.getgenv = function() return __GE end');
h.push('-- EXEC-STUB-DISABLED __GE.getrenv = function() return __GE end');
h.push('-- EXEC-STUB-DISABLED __GE.hookfunction = function(old) return old end');
h.push('-- EXEC-STUB-DISABLED __GE.newcclosure = function(f) return f end');
h.push('-- EXEC-STUB-DISABLED __GE.hookmetamethod = function() return function() end end');
h.push('-- EXEC-STUB-DISABLED __GE.request = function() return { StatusCode = 200, Body = "{}", Success = true } end');
h.push('-- EXEC-STUB-DISABLED __GE.http_request = __GE.request');
h.push('-- EXEC-STUB-DISABLED __GE.writefile = function() end');
h.push('-- EXEC-STUB-DISABLED __GE.readfile = function() return "" end');
h.push('-- EXEC-STUB-DISABLED __GE.isfile = function() return false end');
h.push('-- EXEC-STUB-DISABLED __GE.queue_on_teleport = function() end');
h.push('-- EXEC-STUB-DISABLED __GE.setclipboard = function() end');
h.push('-- EXEC-STUB-DISABLED __GE.debug = {}');
h.push('local __CAP = {}');
h.push('local __realLoad = loadstring');
h.push('__GE.loadstring = function(src, name)');
h.push('  __realPrint("\\0LS " .. #src .. " " .. tostring(name))');
h.push('  __CAP[#__CAP + 1] = src');
h.push('  return function(...) __realPrint("\\0CALL args=" .. select("#", ...)) return nil end');
h.push('end');
h.push('local __PAYLOAD = ' + longBracket(src));
h.push('local __fn = __realLoad(__PAYLOAD)');
h.push('if setfenv then setfenv(__fn, __LOGENV) end');
h.push('local __ok, __err = pcall(__fn)');
h.push('__realPrint("\\0RES ok=" .. tostring(__ok) .. " err=" .. tostring(__err):sub(1, 200))');
h.push('if #__MISS > 0 then __realPrint("\\0MISSN " .. #__MISS) end');
h.push('for i, m in ipairs(__MISS) do if __GE[m] == nil then __realPrint("\\0NILREAD " .. i .. " " .. tostring(m)) end end');
const hpath = path.join(wd, 'diag_load.luau');
fs.writeFileSync(hpath, h.join('\n'), 'latin1');

const res = spawnSync(path.join(ROOT, 'bin', 'luau'), [hpath], { cwd: wd, timeout: 45000, maxBuffer: 1 << 28 });
const text = (res.stdout || Buffer.alloc(0)).toString('latin1');
for (const l of text.split('\n')) {
  if (l.startsWith('\0')) console.log(l.slice(1).slice(0, 250));
}
if (res.stderr && res.stderr.length) console.log('stderr:', res.stderr.toString('latin1').slice(0, 200));
console.log(`[${key}] exit=${res.status}`);
