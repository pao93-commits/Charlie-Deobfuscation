'use strict';
// capture_matrix.js -- try capturing each sample's VM chunk under different
// environment strategies; the per-build anti-tamper accepts different envs.
// usage: node scripts/capture_matrix.js [key ...]
const path = require('path');
const fs = require('fs');
const { spawnSync } = require('child_process');
const ROOT = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';
const RES = '/home/z/my-project/Charlie-Deobfuscation/results';
const OUT = path.join(RES, 'decomp_all');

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

// env strategies
const STRATS = {
  bare: [],
  dt: ['DT'],
  dt_min: ['DT', 'MIN'],
  dt_roblox: ['DT', 'ROBLOX'],
  dt_ex: ['DT', 'ROBLOX', 'EXEC'],
};

function buildHarness(src, strat) {
  const datatypes = fs.readFileSync(path.join(ROOT, 'runtime', 'datatypes.luau'), 'latin1');
  const h = [];
  h.push('--!nocheck');
  h.push('local __hexf = function(s) local t = table.create(#s) for i = 1, #s do t[i] = string.format("%02x", string.byte(s, i)) end return table.concat(t) end');
  h.push('local __GE = getfenv()');
  if (strat.includes('DT')) {
    h.push('local __DT_SRC = ' + longBracket(datatypes));
    h.push('local __dtok, __dtres = pcall(function() local __DT = loadstring(__DT_SRC)() local n = 0 for k, v in __DT do if type(k) == "string" then __GE[k] = v n += 1 end end return n end)');
    h.push('__GE.Vector3 = __GE.Vector3 or { new = function(x, y, z) return vector.create(x or 0, y or 0, z or 0) end }');
    h.push('__GE.Vector2 = __GE.Vector2 or { new = function(x, y) return vector.create(x or 0, y or 0, 0) end }');
  }
  if (strat.includes('MIN')) {
    h.push('__GE.task = { cancel = function() end, defer = function(f, ...) if type(f) == "function" then return f(...) end end, spawn = function(f, ...) if type(f) == "function" then return f(...) end end, wait = function() end, delay = function(d, f) if type(f) == "function" then return f() end end }');
    h.push('__GE.Instance = { new = function(cn) return setmetatable({}, {}) end }');
    h.push('__GE.identifyexecutor = function() return "Wave" end');
    h.push('__GE.Random = Random or { new = function(seed) return { NextNumber = function(self, a, b) if a then return (a + b) / 2 end return 0.5 end, NextInteger = function(self, a, b) return a end } end }');
  }
  if (strat.includes('ROBLOX')) {
    h.push('__GE.task = { cancel = function() end, defer = function(f, ...) if type(f) == "function" then return f(...) end end, spawn = function(f, ...) if type(f) == "function" then return f(...) end end, wait = function() end, delay = function(d, f) if type(f) == "function" then return f() end end }');
    h.push('__GE.Instance = { new = function(cn) return setmetatable({}, {}) end }');
    h.push('__GE.game = setmetatable({}, { __index = function(t, k) return setmetatable({}, { __index = function() return function() return nil end end }) end })');
    h.push('__GE.workspace = __GE.game');
    h.push('__GE.script = { Name = "Script" }');
    h.push('__GE.Enum = { Humanoid = {}, Material = {}, CameraType = {} }');
    h.push('__GE.Random = Random or { new = function(seed) return { NextNumber = function(self, a, b) if a then return (a + b) / 2 end return 0.5 end, NextInteger = function(self, a, b) return a end } end }');
  }
  if (strat.includes('EXEC')) {
    h.push('__GE.islclosure = function(f) return type(f) == "function" end');
    h.push('__GE.iscclosure = function(f) return false end');
    h.push('__GE.is_l_closure = function(f) return type(f) == "function" end');
    h.push('__GE.is_c_closure = function(f) return false end');
    h.push('__GE.checkcaller = function() return true end');
    h.push('__GE.identifyexecutor = function() return "Wave" end');
    h.push('__GE.getexecutorname = function() return "Wave" end');
    h.push('__GE.getgenv = function() return __GE end');
    h.push('__GE.hookfunction = function(old) return old end');
    h.push('__GE.newcclosure = function(f) return f end');
    h.push('__GE.request = function() return { StatusCode = 200, Body = "{}", Success = true } end');
    h.push('__GE.http_request = __GE.request');
  }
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
  h.push('    print(__hexf(b))');
  h.push('  end');
  h.push('end');
  return h.join('\n');
}

const keys = process.argv.slice(2).filter(a => !a.startsWith('--')).length ? process.argv.slice(2).filter(a => !a.startsWith('--')) : Object.keys(SAMPLES);
const toIdx = process.argv.indexOf('--timeout');
const runTimeout = parseInt(toIdx >= 0 ? process.argv[toIdx + 1] : '30000', 10) || 30000;
console.log(`capture timeout: ${runTimeout}ms`);
for (const key of keys) {
  const file = path.join(ROOT, SAMPLES[key]);
  const src = fs.readFileSync(file, 'latin1');
  const wd = path.join(OUT, key);
  fs.mkdirSync(wd, { recursive: true });
  let done = false;
  for (const [name, strat] of Object.entries(STRATS)) {
    const hpath = path.join(wd, `cap_${name}.luau`);
    fs.writeFileSync(hpath, buildHarness(src, strat), 'latin1');
    const res = spawnSync(path.join(ROOT, 'bin', 'luau'), [hpath], { cwd: wd, timeout: runTimeout, maxBuffer: 1 << 30 });
    const text = (res.stdout || Buffer.alloc(0)).toString('latin1');
    const chunks = [];
    let cur = null, hexNext = false;
    for (const line of text.split('\n')) {
      const cm = /^\0CHUNK (\d+) (\d+)$/.exec(line);
      if (cm) { cur = { idx: +cm[1], len: +cm[2], body: [], bufs: [] }; chunks.push(cur); continue; }
      const bm = /^\0BUF (\d+),(\d+) (\d+)$/.exec(line);
      if (bm && cur) { cur.bufs.push({ idx: +bm[2], hex: null }); continue; }
      if (cur && cur.bufs.length && cur.bufs[cur.bufs.length - 1].hex === null) { cur.bufs[cur.bufs.length - 1].hex = line.trim(); continue; }
      if (cur && !cur.bufs.length) cur.body.push(line);
    }
    if (chunks.length && chunks[0].bufs.length && chunks[0].bufs[0].hex) {
      const c = chunks[0];
      fs.writeFileSync(path.join(wd, 'chunk_1.luau'), c.body.join('\n').slice(0, c.len), 'latin1');
      fs.writeFileSync(path.join(wd, 'buf_1_1.bin'), Buffer.from(c.bufs[0].hex, 'hex'));
      console.log(`[${key}] strategy=${name} CAPTURED chunk=${c.len}B buf=${c.bufs[0].hex.length / 2}B`);
      done = true;
      break;
    } else {
      const resLine = text.split('\n').find(l => l.startsWith('\0RES'));
      console.log(`[${key}] strategy=${name} exit=${res.status} ${resLine ? resLine.slice(5, 90) : 'no-result'}`);
    }
  }
  if (!done) console.log(`[${key}] NO STRATEGY CAPTURED`);
}
