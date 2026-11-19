'use strict';
// run_decomp2.js -- like run_decomp but the loadstring shim's returned function
// RECORDS the varargs the loader passes to the loaded VM chunk (types + hex
// dump of buffers/strings) so we can reconstruct the real VM call.
// usage: node scripts/run_decomp2.js <sampleKey>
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

const h = [];
h.push('--!nocheck');
h.push('local __CAPTURE = {}');
h.push('local __realLoadstring = loadstring');
h.push('loadstring = function(src, name)');
h.push('  __CAPTURE[#__CAPTURE + 1] = { src = src, name = name, calls = {} }');
h.push('  local cap = __CAPTURE[#__CAPTURE]');
h.push('  return function(...)');
h.push('    local desc = {}');
h.push('    for i, v in table.pack(...) do');
h.push('      local t = type(v)');
h.push('      if t == "string" then desc[i] = "string(" .. #v .. ") " .. v:sub(1, 60):gsub("[^%w%p ]", "?")');
h.push('      elseif t == "table" then');
h.push('        local n = 0; for _ in pairs(v) do n = n + 1 end');
h.push('        local keys = {}');
h.push('        for k, vv in pairs(v) do');
h.push('          keys[#keys+1] = tostring(k) .. "=" .. type(vv) .. (type(vv) == "string" and "(" .. #vv .. ")" or "")');
h.push('          if #keys > 24 then break end');
h.push('        end');
h.push('        desc[i] = "table(" .. n .. ") {" .. table.concat(keys, ",") .. "}"');
h.push("      elseif t == 'userdata' then desc[i] = 'userdata'");
h.push('      else desc[i] = t .. "(" .. tostring(v) .. ")" end');
h.push('    end');
h.push('    cap.calls[#cap.calls + 1] = table.concat(desc, " | ")');
h.push('    return nil');
h.push('  end');
h.push('end');
h.push('local __PAYLOAD = ' + longBracket(src));
h.push('local __loader = __realLoadstring(__PAYLOAD)');
h.push('local __ok, __err = pcall(__loader)');
h.push(`print("RESULT " .. tostring(__ok) .. " " .. tostring(__err):sub(1, 300))`);
h.push(`print("CAPTURED " .. #__CAPTURE)`);
h.push('for i, c in __CAPTURE do');
h.push('  print("CHUNK " .. i .. " LEN " .. #c.src .. " NAME " .. tostring(c.name) .. " CALLS " .. #c.calls)');
h.push('  for j, d in c.calls do print("  CALL " .. j .. ": " .. d:sub(1, 600)) end');
h.push('end');
h.push(`print("\\0CHUNK-DATA")`);
h.push('for i, c in __CAPTURE do');
h.push(`  print("\\0CHUNK-START " .. i .. " " .. #c.src)`);
h.push('  print(c.src)');
h.push(`  print("\\0CHUNK-END")`);
h.push('end');

const hpath = path.join(wd, 'decomp_harness2.luau');
fs.writeFileSync(hpath, h.join('\n'), 'latin1');

const t0 = Date.now();
const res = spawnSync(path.join(ROOT, 'bin', 'luau'), [hpath], { cwd: wd, timeout: 240000, maxBuffer: 1024 * 1024 * 1024 });
console.log(`exit=${res.status} ${((Date.now() - t0) / 1000).toFixed(1)}s`);
const stdout = (res.stdout ? res.stdout.toString('latin1') : '');
const stderr = (res.stderr ? res.stderr.toString('latin1') : '').slice(0, 1500);
let state = 'head';
let cur = null;
const head = [];
const chunks = [];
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
for (const l of head) console.log('  ', l);
if (stderr) console.log('stderr:', stderr);
for (const c of chunks) {
  const body = c.body.join('\n');
  fs.writeFileSync(path.join(wd, `chunk_${c.idx}.luau`), body, 'latin1');
  console.log(`chunk ${c.idx}: ${body.length} bytes saved`);
}
