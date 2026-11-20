'use strict';
// probe_loader_env.js -- run a sample's loader with a probe env that reports
// every global read that resolves to nil (finds the missing env feature).
// usage: node scripts/probe_loader_env.js <sampleRelPath>
const path = require('path');
const fs = require('fs');
const { spawnSync } = require('child_process');
const ROOT = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';
const file = process.argv[2];
if (!file) { console.error('usage: probe_loader_env.js <rel path>'); process.exit(1); }
const src = fs.readFileSync(path.join(ROOT, file), 'latin1');
const datatypes = fs.readFileSync(path.join(ROOT, 'runtime', 'datatypes.luau'), 'latin1');

function longBracket(s) {
  let maxRun = 0, run = 0;
  for (const c of s) { if (c === '=') { run++; maxRun = Math.max(maxRun, run); } else run = 0; }
  return '[' + '='.repeat(maxRun + 1) + '[' + s + ']' + '='.repeat(maxRun + 1) + ']';
}

const h = [];
h.push('--!nocheck');
h.push('local __GE = getfenv()');
h.push('local __DT_SRC = ' + longBracket(datatypes));
h.push('local __DT = loadstring(__DT_SRC)()');
h.push('pcall(function() for k, v in __DT do if type(k) == "string" then __GE[k] = v end end end)');
h.push('if not __GE.Vector3 then __GE.Vector3 = { new = function(x, y, z) return vector.create(x or 0, y or 0, z or 0) end } end');
h.push('__GE.task = { cancel = function() end, defer = function(f, ...) if type(f) == "function" then return f(...) end end, spawn = function(f, ...) if type(f) == "function" then return f(...) end end, wait = function() end, delay = function(d, f) if type(f) == "function" then return f() end end }');
h.push('local __PAYLOAD = ' + longBracket(src));
h.push('local __loader = loadstring(__PAYLOAD)');
h.push('local __PE = setmetatable({}, { __index = function(t, k) local v = __GE[k] if v == nil then print("[NIL] " .. tostring(k)) end return v end })');
h.push('setfenv(__loader, __PE)');
h.push('local __ok, __err = pcall(__loader)');
h.push('print("[RES] " .. tostring(__ok) .. " " .. tostring(__err):sub(1, 200))');
fs.writeFileSync('/tmp/probe_env.luau', h.join('\n'), 'latin1');
const res = spawnSync(path.join(ROOT, 'bin', 'luau'), ['/tmp/probe_env.luau'], { timeout: 25000, maxBuffer: 1 << 26 });
const out = (res.stdout ? res.stdout.toString('latin1') : '');
const lines = out.split('\n').filter(l => l.startsWith('[NIL]') || l.startsWith('[RES]'));
const seen = new Set();
for (const l of lines) {
  if (l.startsWith('[NIL]')) { const k = l.slice(6); if (!seen.has(k)) { seen.add(k); console.log(l); } }
  else console.log(l);
}
if (!lines.length) console.log('(no output — loader spun or timed out)', res.status, res.signal);
