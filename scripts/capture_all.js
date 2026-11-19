'use strict';
// capture_all.js -- offline decompression capture for every corpus sample.
// Saves chunk_<n>.luau (the real VM implementation) + buf_<n>.bin (payload
// bytecode) + a capture report per sample into results/decomp_all/<key>/.
// usage: node scripts/capture_all.js [key ...]
const path = require('path');
const fs = require('fs');
const { spawnSync } = require('child_process');
const ROOT = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';
const RES = '/home/z/my-project/Charlie-Deobfuscation/results';
const OUT = path.join(RES, 'decomp_all');
fs.mkdirSync(OUT, { recursive: true });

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

function longBracket(s) {
  let maxRun = 0, run = 0;
  for (const c of s) { if (c === '=') { run++; maxRun = Math.max(maxRun, run); } else run = 0; }
  const eq = '='.repeat(maxRun + 1);
  return '[' + eq + '[' + s + ']' + eq + ']';
}

function captureOne(key, file) {
  const src = fs.readFileSync(file, 'latin1');
  const wd = path.join(OUT, key);
  fs.mkdirSync(wd, { recursive: true });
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
  h.push('__GE.Instance = { new = function(cn) return setmetatable({}, { __index = function(t, k) if k:sub(1, 2) == "Is" then return false end return function() return nil end end }) end }');
  h.push('__GE.islclosure = function() return true end');
  h.push('__GE.iscclosure = function() return true end');
  h.push('__GE.is_l_closure = function() return true end');
  h.push('__GE.is_c_closure = function() return true end');
  h.push('__GE.checkcaller = function() return true end');
  h.push('__GE.getexecutorname = function() return "Wave" end');
  h.push('__GE.getgenv = function() return __GE end');
  h.push('__GE.getrenv = function() return __GE end');
  h.push('__GE.hookfunction = function(old) return old end');
  h.push('__GE.newcclosure = function(f) return f end');
  h.push('__GE.getcallingscript = function() return nil end');
  h.push('__GE.hookmetamethod = function() return function() end end');
  h.push('__GE.request = function() return { StatusCode = 200, Body = "{}", Success = true } end');
  h.push('__GE.http_request = __GE.request');
  h.push('__GE.httpget = function() return "{}" end');
  h.push('__GE.game = setmetatable({}, { __index = function(t, k) return setmetatable({}, { __index = function(t2, k2) return function() return nil end end }) end })');
  h.push('__GE.workspace = __GE.game');
  h.push('__GE.script = { Name = "Script", GetActor = function() return nil end }');
  h.push('__GE.debug = { info = function() return {} end, traceback = function() return "" end, getinfo = function(f) return { source = "=[C]", short_src = "[C]", what = "C", currentline = 0, nparams = 0, linedefined = 0, lastlinedefined = 0, isvararg = true, namewhat = "", name = "", func = f, nups = 0 } end, getupvalue = function() return nil end, setupvalue = function() return nil end, getconstants = function() return {} end, getproto = function() return nil end, getprotos = function() return {} end, getstack = function() return nil end, getregistry = function() return {} end, setlocal = function() return nil end, setstack = function() end, getlocal = function() return nil end }');
  h.push('__GE.shared = {}');
  h.push('__GE._G = __GE');
  h.push('__GE.tick = function() return 0 end');
  h.push('__GE.time = function() return 0 end');
  h.push('__GE.elapsedTime = function() return 0 end');
  h.push('__GE.wait = function() end');
  h.push('__GE.settings = function() return {} end');
  h.push('__GE.Date = Date');
  h.push('__GE.version = "0.655.0.6550563";__GE.PlaceId = 0;__GE.GameId = 0;__GE.JobId = ""');
  h.push('__GE.identifyexecutor = function() return "Wave" end');
  h.push('__GE.Random = Random or { new = function(seed) return { NextNumber = function(self, a, b) if a then return (a + b) / 2 end return 0.5 end, NextInteger = function(self, a, b) return a end } end }');
  h.push('local __CAPTURE = {}');
  h.push('local __realLoadstring = loadstring');
  h.push('loadstring = function(src, name)');
  h.push('  __CAPTURE[#__CAPTURE + 1] = { src = src, name = name, bufs = {}, args = {} }');
  h.push('  local cap = __CAPTURE[#__CAPTURE]');
  h.push('  return function(...)');
  h.push('    local an = 0');
  h.push('    for i, v in table.pack(...) do');
  h.push('      an = an + 1');
  h.push('      if type(v) == "buffer" then cap.bufs[#cap.bufs + 1] = buffer.tostring(v) else cap.args[#cap.args + 1] = tostring(type(v)) .. ":" .. tostring(v):sub(1, 40) end');
  h.push('    end');
  h.push('    cap.nargs = an');
  h.push('    return nil');
  h.push('  end');
  h.push('end');
  h.push('local __PAYLOAD = ' + longBracket(src));
  h.push('local __loader = __realLoadstring(__PAYLOAD)');
  h.push('local __ZBUF = buffer.create(4096)');
  h.push('local __ok, __err = pcall(__loader, __ZBUF)');
  h.push(`print("\\0RES " .. tostring(__ok) .. " " .. tostring(__err):sub(1, 200))`);
  h.push('for i, c in __CAPTURE do');
  h.push(`  print("\\0CHUNK " .. i .. " " .. #c.src .. " " .. tostring(c.name) .. " nargs=" .. tostring(c.nargs))`);
  h.push('  print(c.src)');
  h.push('  for j, b in c.bufs do');
  h.push(`    print("\\0BUF " .. i .. "," .. j .. " " .. #b)`);
  h.push('    print(__hex(b))');
  h.push('  end');
  h.push('  for j, a in c.args do print("\\0ARG " .. i .. "," .. j .. " " .. a) end');
  h.push('end');
  const hpath = path.join(wd, 'capture.luau');
  fs.writeFileSync(hpath, h.join('\n'), 'latin1');
  const t0 = Date.now();
  const res = spawnSync(path.join(ROOT, 'bin', 'luau'), [hpath], { cwd: wd, timeout: 30000, maxBuffer: 1 << 30 });
  const took = ((Date.now() - t0) / 1000).toFixed(1);
  const stdout = (res.stdout ? res.stdout.toString('latin1') : '');
  const rep = { key, exit: res.status, killed: Boolean(res.signal), tookSec: took, result: null, chunks: [] };
  let cur = null, wantHex = null;
  for (const line of stdout.split('\n')) {
    const rm = /^\0RES (.*)$/.exec(line);
    if (rm) { rep.result = rm[1]; continue; }
    const cm = /^\0CHUNK (\d+) (\d+) (.*)$/.exec(line);
    if (cm) { cur = { idx: +cm[1], expectLen: +cm[2], name: cm[3], body: [], bufs: [], args: [] }; rep.chunks.push(cur); continue; }
    const bm = /^\0BUF (\d+),(\d+) (\d+)$/.exec(line);
    if (bm && cur) { wantHex = cur.bufs.length + 1; cur.bufs.push({ idx: +bm[2], expectLen: +bm[3] }); continue; }
    if (wantHex !== null && cur && cur.bufs.length === wantHex && cur.bufs[wantHex - 1].hexLen === undefined) {
      cur.bufs[wantHex - 1].hexLen = line.trim().length;
      cur.bufs[wantHex - 1].hex = line.trim();
      wantHex = null;
      continue;
    }
    const am = /^\0ARG (\d+),(\d+) (.*)$/.exec(line);
    if (am && cur) { cur.args.push(am[3]); continue; }
    if (cur) cur.body.push(line);
  }
  for (const c of rep.chunks) {
    c.source = c.body.join('\n');
    if (c.source.length > c.expectLen) c.source = c.source.slice(0, c.expectLen);
    fs.writeFileSync(path.join(wd, `chunk_${c.idx}.luau`), c.source, 'latin1');
    for (const b of c.bufs) {
      b.bytesLen = (b.hex || '').length / 2;
      if (b.hex) fs.writeFileSync(path.join(wd, `buf_${c.idx}_${b.idx}.bin`), Buffer.from(b.hex, 'hex'));
    }
    delete c.body;
  }
  fs.writeFileSync(path.join(wd, 'report.json'), JSON.stringify(rep, null, 1));
  const okChunks = rep.chunks.filter(c => c.source.length === c.expectLen).length;
  console.log(`${key.padEnd(15)} ${took}s exit=${res.status} chunks=${rep.chunks.length}(ok:${okChunks}) bufs=${rep.chunks.reduce((n, c) => n + c.bufs.filter(b => b.hex).length, 0)} result=${(rep.result || '').slice(0, 70)}`);
  return rep;
}

const keys = process.argv.slice(2).length ? process.argv.slice(2) : Object.keys(SAMPLES);
const all = {};
for (const k of keys) {
  try { all[k] = captureOne(k, path.join(ROOT, SAMPLES[k])); }
  catch (e) { console.log(`${k.padEnd(15)} ERROR ${e.message}`); }
}
fs.writeFileSync(path.join(OUT, 'summary.json'), JSON.stringify(all, null, 1));
console.log('summary ->', path.join(OUT, 'summary.json'));
