#!/usr/bin/env node
/** l2_native_trace.js -- minimal native runner for an instrumented L2 chunk.
 * Loads the chunk with __L2L dispatch logging enabled, runs the payload with
 * the sample buffer, dumps the (loop,pc,op) sequence.
 * usage: node l2_native_trace.js <chunkLog.luau> <buf.bin> <outOps.txt> <timeoutMs>
 */
const fs = require('fs');
const path = require('path');
const { spawnSync } = require('child_process');

const ROOT = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';
const chunkPath = path.resolve(process.argv[2]);
const bufPath = path.resolve(process.argv[3]);
const outPath = path.resolve(process.argv[4]);
const timeoutMs = parseInt(process.argv[5] || '60000', 10);

const chunk = fs.readFileSync(chunkPath, 'latin1');
const buf = fs.readFileSync(bufPath);
const hex = buf.toString('hex');

const wd = fs.mkdtempSync('/tmp/l2nt_');
const hpath = path.join(wd, 'h.luau');
const h = [];
h.push('--!nocheck');
h.push('__OPS = {}');
h.push('__L2L = function(l, p, o) __OPS[#__OPS + 1] = l * 1073741824 + p * 128 + o end');
h.push('__GE = getfenv()');
h.push('__GE.islclosure = function() return true end');
h.push('__GE.iscclosure = function() return true end');
h.push('__GE.is_l_closure = function() return true end');
h.push('__GE.is_c_closure = function() return true end');
h.push('__GE.checkcaller = function() return true end');
h.push('__GE.isexecutorfunction = function() return true end');
h.push('__GE.getexecutorname = function() return "Wave" end');
h.push('__GE.hookfunction = __GE.hookfunction or function(f, g) return g end');
h.push('__GE.hookmetamethod = __GE.hookmetamethod or function() return function() end end');
h.push(`local __CHUNK = [===[${chunk}]===]`);
h.push(`local __hx = "${hex}"`);
h.push(`local __buf = buffer.create(${buf.length})`);
h.push('for i = 1, #__hx, 2 do buffer.writeu8(__buf, (i - 1) / 2, tonumber(__hx:sub(i, i + 1), 16)) end');
h.push('local __fn = loadstring(__CHUNK)');
h.push('if not __fn then print("\\0ERR loadstring nil") return end');
h.push('print("\\0PHASE load-ok")');
h.push('local __ok, __err = pcall(__fn, __buf)');
h.push('print("\\0PHASE chunk-done " .. tostring(__ok) .. " " .. tostring(__err):sub(1, 600))');
h.push('print("\\0OPS n=" .. #__OPS)');
h.push('local __step = 200000');
h.push('for i = 1, #__OPS, __step do print("\\0OPS " .. i .. " " .. table.concat(__OPS, ",", i, math.min(i + __step - 1, #__OPS))) end');
fs.writeFileSync(hpath, h.join('\n'), 'latin1');

const rawOut = outPath + '.raw';
const res = spawnSync('/bin/sh', ['-c', `"` + path.join(ROOT, 'bin', 'luau') + `" "` + hpath + `" > "` + rawOut + `" 2>&1`], { cwd: wd, timeout: timeoutMs, maxBuffer: 1 << 26 });
console.error('exit', res.status, 'signal', res.signal || '');

// stream-parse raw output for \0OPS lines
const raw = fs.readFileSync(rawOut);
let pos = 0, n = 0, seqStart = -1;
const outs = [];
const needle = Buffer.from('\0OPS ');
while (true) {
  const idx = raw.indexOf(needle, pos);
  if (idx < 0) break;
  const eol = raw.indexOf(10, idx);
  const line = raw.slice(idx + 5, eol < 0 ? raw.length : eol).toString('latin1');
  pos = eol < 0 ? raw.length : eol + 1;
  if (line.startsWith('n=')) { n = parseInt(line.slice(2), 10); console.error('ops total', n); continue; }
  const sp = line.indexOf(' ');
  if (sp < 0) continue;
  outs.push([parseInt(line.slice(0, sp), 10), line.slice(sp + 1)]);
}
// order by declared start index; first chunk without index guard
outs.sort((a, b) => a[0] - b[0]);
let txt = '';
for (const [, s] of outs) txt += s + '\n';
const ops = [];
for (const line of txt.split('\n')) {
  if (!line) continue;
  for (const tok of line.split(',')) {
    const v = Number(tok);
    if (Number.isFinite(v)) ops.push(v);
  }
}
fs.writeFileSync(outPath, ops.map(v => {
  const o = v % 128, p = Math.floor(v / 128) % 8388608, l = Math.floor(v / 1073741824);
  return l + ' ' + p + ' ' + o;
}).join('\n') + '\n');
console.error('decoded', ops.length, 'entries ->', outPath);
// report phase lines
const ph = raw.toString('latin1').split('\n').filter(s => s.includes('\0PHASE') || s.includes('\0ERR'));
for (const s of ph.slice(0, 6)) console.error('PHASE:', s.trim().slice(0, 120));
