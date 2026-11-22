'use strict';
// run_decomp.js -- standalone UNPATCHED loader run: overrides the global
// loadstring with a capture shim, evaluates the original payload source, and
// lets the loader's decompressor state machine run to completion. Prints the
// captured VM chunk sources to stdout.
// usage: node scripts/run_decomp.js <sampleKey> [outFile]
const path = require('path');
const fs = require('fs');
const { spawnSync } = require('child_process');
const ROOT = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';
const OUT = '/home/z/my-project/Charlie-Deobfuscation/results';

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

function longBracket(s) {
  let maxRun = 0, run = 0;
  for (const c of s) { if (c === '=') { run++; maxRun = Math.max(maxRun, run); } else run = 0; }
  const eq = '='.repeat(maxRun + 1);
  return '[' + eq + '[' + s + ']' + eq + ']';
}

const wd = path.join(OUT, `decomp_${key}`);
fs.mkdirSync(wd, { recursive: true });

// env modes, tried in order until one yields captured chunks (same matrix as
// devirt_decomp.js: bare / datatypes / datatypes_min / gate)
function envPreamble(mode) {
  const h = [];
  h.push('--!nocheck');
  if (mode === 'bare') return h;
  h.push(`-- [env:${mode}] canonical prelude`);
  h.push(fs.readFileSync('/home/z/my-project/Charlie-Deobfuscation/scripts/roblox_env.luau', 'latin1'));
  if (mode === 'gate') {
    h.push(fs.readFileSync('/home/z/my-project/Charlie-Deobfuscation/scripts/roblox_env_extras.luau', 'latin1'));
  } else if (mode === 'datatypes_min') {
    h.push(fs.readFileSync('/home/z/my-project/Charlie-Deobfuscation/scripts/roblox_env_min.luau', 'latin1'));
  }
  h.push('-- [env] end prelude');
  return h;
}

const ENV_MODES = ['bare', 'datatypes', 'datatypes_min', 'gate'];
let usedMode = null, hpath = null, res = null, stdout = '';
for (const mode of ENV_MODES) {
  const h = envPreamble(mode);
  h.push('local __CAPTURE = {}');
  h.push('local __realLoadstring = loadstring');
  h.push('local __fnCount = 0');
  h.push('loadstring = function(src, name)');
  h.push('  __CAPTURE[#__CAPTURE + 1] = { src = src, name = name }');
  h.push('  __fnCount = __fnCount + 1');
  h.push('  return function() return nil end');
  h.push('end');
  h.push('local __PAYLOAD = ' + longBracket(src));
  h.push('local __loader = __realLoadstring(__PAYLOAD)');
  h.push('local __ok, __err = pcall(__loader)');
  h.push(`print("RESULT " .. tostring(__ok) .. " " .. tostring(__err):sub(1, 200))`);
  h.push(`print("CAPTURED " .. #__CAPTURE)`);
  h.push('for i, c in __CAPTURE do');
  h.push('  print("CHUNK " .. i .. " LEN " .. #c.src .. " NAME " .. tostring(c.name))');
  h.push('end');
  // dump chunks as raw text after a marker (Node splits on the marker)
  h.push(`print("\\0CHUNK-DATA")`);
  h.push('for i, c in __CAPTURE do');
  h.push(`  print("\\0CHUNK-START " .. i .. " " .. #c.src)`);
  h.push('  print(c.src)');
  h.push(`  print("\\0CHUNK-END")`);
  h.push('end');
  h.push(`print("\\0CAPTURE-DONE")`);
  h.push('error("__LPH_CAPTURE_DONE__")');
  hpath = path.join(wd, `decomp_harness_${mode}.luau`);
  fs.writeFileSync(hpath, h.join('\n'), 'latin1');
  const t0 = Date.now();
  res = spawnSync(path.join(ROOT, 'bin', 'luau'), [hpath], { cwd: wd, timeout: 240000, maxBuffer: 1024 * 1024 * 1024 });
  stdout = (res.stdout ? res.stdout.toString('latin1') : '');
  const captured = /CAPTURED (\d+)/.exec(stdout);
  console.log(`[${key}] capture[${mode}]: exit=${res.status} ${((Date.now() - t0) / 1000).toFixed(1)}s captured=${captured ? captured[1] : '?'}`);
  if (captured && parseInt(captured[1], 10) > 0) { usedMode = mode; break; }
  if (res.status !== 0 && res.status !== null) continue;
  if (captured) break;
}
if (!usedMode) { console.error('no env mode captured chunks'); process.exit(2); }
const mode = usedMode;

const t0 = Date.now();
console.log(`exit=${res.status} killed=${Boolean(res.signal)} ${((Date.now() - t0) / 1000).toFixed(1)}s`);
const stderr = (res.stderr ? res.stderr.toString('latin1') : '').slice(0, 2000);
// split protocol lines from chunk data
const head = [];
let chunks = [];
let cur = null;
let state = 'head';
for (const line of stdout.split('\n')) {
  if (state === 'head') {
    if (line.startsWith('\0CHUNK-DATA')) { state = 'chunks'; continue; }
    head.push(line);
    continue;
  }
  const sm = /^\0CHUNK-START (\d+) (\d+)$/.exec(line);
  if (sm) { cur = { idx: +sm[1], len: +sm[2], body: [] }; chunks.push(cur); continue; }
  if (line === '\0CHUNK-END') { cur = null; continue; }
  if (cur) cur.body.push(line);
}
console.log('--- protocol head:');
for (const l of head.slice(0, 12)) console.log('  ', l);
if (stderr) console.log('--- stderr:', stderr);
for (const c of chunks) {
  const body = c.body.join('\n');
  console.log(`chunk ${c.idx}: captured ${body.length} bytes (expected ${c.len})`);
  const f = path.join(wd, `chunk_${c.idx}.luau`);
  fs.writeFileSync(f, body, 'latin1');
  console.log(`  saved -> ${f}`);
  console.log(`  head: ${JSON.stringify(body.slice(0, 150))}`);
}
