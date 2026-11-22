'use strict';
// capture_bufs2.js -- capture L2 chunk text + buffer args from a level-1 sample.
// loadstring shim records chunk sources + hex-encoded buffer args; the captured
// chunk is NOT executed (shim returns nil immediately after capture).
// usage: node scripts/capture_bufs2.js <sample-file> <outdir> [mode]
// modes: bare | gate | datatypes_min (default bare)
const fs = require('fs');
const path = require('path');
const { spawnSync } = require('path' === 'x' ? '' : 'child_process');

const ROOT = '/home/z/my-project/Charlie-Deobfuscation';
const SAMPLE = process.argv[2];
const OUTDIR = path.resolve(process.argv[3]);
const MODE = process.argv[4] || 'bare';
if (!SAMPLE || !OUTDIR) { console.error('usage: capture_bufs2.js <sample> <outdir> [mode]'); process.exit(1); }

function longBracket(s) {
  let maxRun = 0, run = 0;
  for (const c of s) { if (c === '=') { run++; maxRun = Math.max(maxRun, run); } else run = 0; }
  const eq = '='.repeat(maxRun + 1);
  return '[' + eq + '[' + s + ']' + eq + ']';
}

const sample = fs.readFileSync(SAMPLE, 'latin1');
const h = [];
h.push('--!nocheck');
h.push('local __CAPTURE = {}');
h.push('local __realLoadstring = loadstring');
h.push('local __HX = {} for i = 0, 255 do __HX[i] = string.format("%02x", i) end');
h.push('local function __hexenc(s) local n = #s local acc = table.create(n) for i = 1, n do acc[i] = __HX[string.byte(s, i)] end return table.concat(acc) end');
h.push('loadstring = function(src, name)');
h.push('  __CAPTURE[#__CAPTURE + 1] = { src = src, name = name, bufs = {} }');
h.push('  local cap = __CAPTURE[#__CAPTURE]');
h.push('  print("\\0CHUNK-START " .. #__CAPTURE .. " " .. #src .. " " .. tostring(name))');
h.push('  print(src)');
h.push('  print("\\0CHUNK-END")');
h.push('  return function(...)');
h.push('    local pc = table.pack(...)');
h.push('    for i = 1, pc.n do');
h.push('      if type(pc[i]) == "buffer" then');
h.push('        local hx = __hexenc(buffer.tostring(pc[i]))');
h.push('        cap.bufs[#cap.bufs + 1] = hx');
h.push('        print("\\0BUF-START " .. #cap.bufs .. " " .. (#hx / 2))');
h.push('        print(hx)');
h.push('        print("\\0BUF-END")');
h.push('      end');
h.push('    end');
h.push('    return nil');
h.push('  end');
h.push('end');
h.push('local __PAYLOAD = ' + longBracket(sample));
// env mode preludes
if (MODE === 'gate') {
  const envLuau = fs.readFileSync(path.join(ROOT, 'scripts', 'roblox_env.luau'), 'latin1');
  const extras = fs.readFileSync(path.join(ROOT, 'scripts', 'roblox_env_extras.luau'), 'latin1');
  h.push('local __ENV_SRC = ' + longBracket(envLuau + '\n' + extras));
  h.push('pcall(function() local __E = __realLoadstring(__ENV_SRC)() end)');
} else if (MODE === 'minimal') {
  h.push('local __E = getfenv()');
  h.push('__E.Instance = { new = function(cn) return setmetatable({}, { __index = function() return function() end end, __newindex = function() end }) end }');
  h.push('__E.game = setmetatable({}, { __index = function(self, k) return setmetatable({}, { __index = function() return function() end end }) end, __newindex = function() end })');
  h.push('__E.workspace = setmetatable({}, { __index = function() return setmetatable({}, { __index = function() return function() end end }) end })');
  h.push('__E.task = { cancel = function() end, defer = function(f, ...) if type(f) == "function" then return f(...) end end, spawn = function(f, ...) if type(f) == "function" then return f(...) end end, wait = function() end, delay = function(d, f) if type(f) == "function" then return f() end end }');
  h.push('__E.islclosure = function() return true end');
  h.push('__E.iscclosure = function() return true end');
  h.push('__E.checkcaller = function() return true end');
  h.push('__E.hookfunction = function(f) return f end');
  h.push('__E.getgenv = function() return getfenv() end');
  h.push('__E.identifyexecutor = function() return "Wave" end');
  h.push('__E.getgc = function() return {} end');
  h.push('__E.getreg = function() return {} end');
} else if (MODE === 'dt2') {
  const envLuau = fs.readFileSync(path.join(ROOT, 'runtime', 'datatypes.luau'), 'latin1');
  h.push('local __ENV_SRC = ' + longBracket(envLuau));
  h.push('local __E = getfenv()');
  h.push('pcall(function() local __DT = __realLoadstring(__ENV_SRC)() for k, v in __DT do if type(k) == "string" then __E[k] = v end end end)');
  h.push('__E.task = { cancel = function() end, defer = function(f, ...) if type(f) == "function" then return f(...) end end, spawn = function(f, ...) if type(f) == "function" then return f(...) end end, wait = function() end, delay = function(d, f) if type(f) == "function" then return f() end end }');
  h.push('__E.islclosure = function() return true end');
  h.push('__E.iscclosure = function() return true end');
  h.push('__E.is_l_closure = function() return true end');
  h.push('__E.is_c_closure = function() return true end');
  h.push('__E.checkcaller = function() return true end');
  h.push('__E.hookfunction = function(f) return f end');
  h.push('__E.hookmetamethod = function() return function() end end');
  h.push('__E.getgc = function() return {} end');
  h.push('__E.getreg = function() return {} end');
  h.push('__E.getgenv = function() return getfenv() end');
  h.push('__E.identifyexecutor = function() return "Wave" end');
  h.push('__E.setclipboard = function() end');
  h.push('__E.request = function() return {} end');
  h.push('__E.weatherstatus = function() return "clear" end');
} else if (MODE === 'datatypes_min') {
  const envLuau = fs.readFileSync(path.join(ROOT, 'runtime', 'datatypes.luau'), 'latin1');
  h.push('local __ENV_SRC = ' + longBracket(envLuau));
  h.push('pcall(function() local __E = __realLoadstring(__ENV_SRC)() for k, v in __E do if type(k) == "string" then getfenv()[k] = v end end end)');
}
h.push('local __loader = __realLoadstring(__PAYLOAD)');
h.push('local __ok, __err = pcall(__loader)');
h.push('print("RESULT " .. tostring(__ok) .. " " .. tostring(__err):sub(1, 200))');
h.push('print("\\0CHUNK-DATA")');
h.push('for i, c in __CAPTURE do');
h.push('  print("\\0CHUNK-START " .. i .. " " .. #c.src .. " " .. tostring(c.name))');
h.push('  print(c.src)');
h.push('  print("\\0CHUNK-END")');
h.push('  print("\\0BUFS-START " .. i .. " " .. #c.bufs)');
h.push('  for j, b in c.bufs do');
h.push('    print("\\0BUF-START " .. j .. " " .. (#b / 2))');
h.push('    print(b)');
h.push('    print("\\0BUF-END")');
h.push('  end');
h.push('  print("\\0BUFS-END")');
h.push('end');
h.push('print("\\0CAPTURE-DONE")');
h.push('error("__LPH_CAPTURE_DONE__")');

const hpath = path.join(OUTDIR, `capture_${MODE}.luau`);
fs.writeFileSync(hpath, h.join('\n'), 'latin1');
const outp = path.join(OUTDIR, `cap_${MODE}_out.txt`);
const res = spawnSync('/bin/sh', ['-c', '"' + path.join(ROOT, 'luraph-deob', 'bin', 'luau') + '" "' + hpath + '" > "' + outp + '" 2>&1'], { cwd: OUTDIR, timeout: 120000, maxBuffer: 1 << 26 });
console.log(`[${path.basename(SAMPLE)} mode=${MODE}] exit=${res.status} err=${res.error ? res.error.message : '-'}`);
if (res.stderr && res.stderr.length) console.log('stderr:', res.stderr.toString('latin1').slice(0, 300));
// parse
const out = fs.readFileSync(outp, 'utf8');
const chunks = [];
let ci = 0;
while (true) {
  const s = out.indexOf('\x00CHUNK-START ', ci);
  if (s < 0) break;
  const lineEnd = out.indexOf('\n', s);
  const meta = out.slice(s, lineEnd).split(' ');
  const clen = parseInt(meta[2], 10);
  const src = out.slice(lineEnd + 1, lineEnd + 1 + clen);
  chunks.push({ idx: meta[1], name: meta[3], src });
  const e = out.indexOf('\x00CHUNK-END', lineEnd);
  ci = e + 10;
  // bufs for this chunk
  const bs = out.indexOf('\x00BUFS-START ', lineEnd);
  const be = out.indexOf('\x00BUFS-END', bs);
  if (bs >= 0 && be >= 0) {
    const bsec = out.slice(bs, be);
    chunks[chunks.length - 1].bufs = [];
    let bi = 0;
    while (true) {
      const b1 = bsec.indexOf('\x00BUF-START ', bi);
      if (b1 < 0) break;
      const l1 = bsec.indexOf('\n', b1);
      const bm = bsec.slice(b1, l1).split(' ');
      const hex = bsec.slice(l1 + 1, l1 + 1 + parseInt(bm[2], 10) * 2);
      chunks[chunks.length - 1].bufs.push(hex);
      bi = bsec.indexOf('\x00BUF-END', l1) + 8;
    }
  }
}
console.log('RESULT line:', (out.match(/RESULT [^\n]*/) || ['?'])[0].slice(0, 120));
console.log('chunks captured:', chunks.length);
chunks.forEach((c, i) => {
  const cp = path.join(OUTDIR, `cb_chunk_${MODE}_${c.idx}.luau`);
  fs.writeFileSync(cp, c.src, 'latin1');
  console.log(`  chunk ${c.idx}: ${c.src.length}B name=${c.name} -> ${cp}`);
  (c.bufs || []).forEach((hx, j) => {
    const bp = path.join(OUTDIR, `cb_buf_${MODE}_${c.idx}_${j + 1}.bin`);
    fs.writeFileSync(bp, Buffer.from(hx, 'hex'));
    console.log(`    buf ${j + 1}: ${hx.length / 2}B -> ${bp}`);
  });
});
if (/CAPTURE-DONE/.test(out)) console.log('capture complete');
