'use strict';
// arg_probe.js -- call a payload's loader with different argument shapes to
// find what its entry point expects (nil / buffer / string / source-as-buffer).
const path = require('path');
const fs = require('fs');
const { spawnSync } = require('child_process');
const ROOT = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';

const SAMPLES = {
  v152_1: 'samples/v15_2/sample_v152_1.lua',
  v152_2: 'samples/v15_2/sample_v152_2.lua',
  v152_4: 'samples/v15_2/sample_v152_4.lua',
  v152_5: 'samples/v15_2/sample_v152_5.lua',
  v152_6: 'samples/v15_2/sample_v152_6.lua',
  v151_390ea: 'samples/v15_1/sample_v151_390ea6acb88b8f9f.lua',
  v151_cf96: 'samples/v15_1/sample_v151_cf96f658de290478.lua',
  v151_e20f: 'samples/v15_1/sample_v151_e20f3887d419069f.lua',
  v150_dispatch: 'samples/v15_0/sample_v150_dispatch.lua',
  v147: 'samples/v14_7/sample_v147_a.lua',
  v148: 'samples/v14_8/sample_v148_a.lua',
  v149: 'samples/v14_9/sample_v149_a.lua',
};

const key = process.argv[2];
const src = fs.readFileSync(path.join(ROOT, SAMPLES[key]), 'latin1');
const wd = `/tmp/argprobe_${key}`;
fs.mkdirSync(wd, { recursive: true });

function longBracket(s) {
  let maxRun = 0, run = 0;
  for (const c of s) { if (c === '=') { run++; maxRun = Math.max(maxRun, run); } else run = 0; }
  const eq = '='.repeat(maxRun + 1);
  return '[' + eq + '[' + s + ']' + eq + ']';
}

const datatypes = fs.readFileSync(path.join(ROOT, 'runtime', 'datatypes.luau'), 'latin1');
const h = [];
h.push('--!nocheck');
h.push('local __GE = getfenv()');
h.push('local __DT_SRC = ' + longBracket(datatypes));
h.push('pcall(function() local __DT = loadstring(__DT_SRC)() for k, v in __DT do if type(k) == "string" then __GE[k] = v end end end)');
h.push('if not __GE.Vector3 then __GE.Vector3 = { new = function(x, y, z) return vector.create(x or 0, y or 0, z or 0) end } end');
h.push('__GE.task = { wait = function() end, defer = function(f, ...) if type(f) == "function" then return f(...) end end, spawn = function(f, ...) if type(f) == "function" then return f(...) end end }');
h.push('__GE.Instance = { new = function(cn) return setmetatable({}, {}) end }');
h.push('__GE.game = setmetatable({}, { __index = function(t, k) return setmetatable({}, { __index = function() return function() return nil end end }) end })');
h.push('__GE.workspace = __GE.game');
h.push('__GE.script = { Name = "Script" }');
h.push('__GE.identifyexecutor = function() return "Wave" end');
h.push('local __SRC = ' + longBracket(src));
h.push('local __BUF = buffer.create(#__SRC)');
h.push('for i = 1, #__SRC do buffer.writeu8(__BUF, i - 1, string.byte(__SRC, i)) end');
h.push('local __fn = loadstring(__SRC)');
const argVariants = [
  ['none', 'local r = table.pack(pcall(__fn))'],
  ['srcstr', 'local r = table.pack(pcall(__fn, __SRC))'],
  ['srcbuf', 'local r = table.pack(pcall(__fn, __BUF))'],
  ['emptybuf', 'local r = table.pack(pcall(__fn, buffer.create(0)))'],
  ['zeros4k', 'local r = table.pack(pcall(__fn, buffer.create(4096)))'],
  ['zeros64k', 'local r = table.pack(pcall(__fn, buffer.create(65536)))'],
  ['scriptstr', 'local r = table.pack(pcall(__fn, "Script"))'],
];
for (const [name, code] of argVariants) {
  const hh = h.concat([code, `print("\\0A ${name} " .. tostring(r[1]) .. " " .. tostring(r[2]):sub(1, 100))`]);
  const hpath = path.join(wd, `argprobe_${name}.luau`);
  fs.writeFileSync(hpath, hh.join('\n'), 'latin1');
  const res = spawnSync(path.join(ROOT, 'bin', 'luau'), [hpath], { cwd: wd, timeout: 40000, maxBuffer: 1 << 28 });
  const text = (res.stdout || '').toString('latin1');
  const line = text.split('\n').find(l => l.startsWith('\0A '));
  console.log(`[${key}] ${name}: exit=${res.status} ${line ? line.slice(3) : (res.status === null ? 'TIMEOUT-loop' : 'no-result')}`);
}
