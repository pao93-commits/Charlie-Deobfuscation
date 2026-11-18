'use strict';
// debug_bisect.js -- bisect which hook family breaks the chunk replay:
//   variant "spin": chunk with ONLY spin patches (no entry/maker hooks)
//   variant "entry": chunk with ONLY entry/maker hooks (no spin patches)
//   variant "both":  full instrumentation (default)
// Uses spin=1 so ANY hot patched loop produces an instant heartbeat + timecheck.
const path = require('path');
const fs = require('fs');
const os = require('os');
const { runHarness } = require('/home/z/my-project/download/luraph-deob/src/core/runner.js');
const { instrument, spinPatchText, entryHookText, makerHookText } = require('/home/z/my-project/download/luraph-deob/src/core/instrument.js');
const { parse, lineOffsets, offsetAt, applyEdits, parseLoc } = require('/home/z/my-project/download/luraph-deob/src/core/ast.js');
const profile = require('/home/z/my-project/download/luraph-deob/src/versions/v15_1.js');

const samplePath = process.argv[2] || '/home/z/my-project/download/luraph-deob/samples/v15_1/sample_v151_2153b779fa7a87f2.lua';
const variant = process.argv[3] || 'spin';
const src = fs.readFileSync(samplePath, 'latin1');
const wd = fs.mkdtempSync(path.join(os.tmpdir(), 'lphbi-'));
const chunks = {};

const inst = instrument(src, profile, { tag: 'main' });

// run 1: harvest chunk (main fully instrumented as validated)
const cfg = { time_budget: 12, spin: 24, spin_stall: 100000 };
let res = runHarness({ source: inst.patched, cfg, chunks, mark: 'B1', workDir: wd, outPath: path.join(wd, 'o1.bin'), timeoutMs: 40000 });
if (!res.chunks.length) { console.log('no chunk harvested!'); process.exit(1); }
const c = res.chunks[0];
console.log('chunk', c.key, 'len', c.source.length);

// build variant-instrumented chunk
const ci = instrument(c.source, profile, { tag: 'chunk:' + c.key });
let chunkSrc = c.source;
if (variant === 'spin') {
  // apply ONLY the spin edits
  const { json } = parse(c.source, wd);
  const offs = lineOffsets(c.source);
  const edits = [];
  for (const d of ci.dispatchers) {
    if (!d.spin) continue;
    edits.push({ pos: d.at, len: 0, text: spinPatchText() });
  }
  chunkSrc = edits.length ? applyEdits(c.source, edits) : c.source;
  console.log('spin-only: edits', edits.length);
} else if (variant === 'entry') {
  const { json } = parse(c.source, wd);
  const offs = lineOffsets(c.source);
  const encFn = require('/home/z/my-project/download/luraph-deob/src/core/instrument.js').enclosingFunctions ?
    require('/home/z/my-project/download/luraph-deob/src/core/instrument.js').enclosingFunctions(json.root) : null;
  // reuse instrument's entries/makers positions
  const edits = [];
  for (let i = 0; i < ci.entries.length; i++) {
    const e = ci.entries[i], m = ci.makers[i];
    edits.push({ pos: e.at, len: 0, text: entryHookText(e.keyExpr, m.tag) + makerHookText(e.keyExpr, m.tag, []) });
  }
  chunkSrc = edits.length ? applyEdits(c.source, edits) : c.source;
  console.log('entry-only: edits', edits.length);
} else {
  chunkSrc = ci.patched;
  console.log('both: dispatchers', ci.dispatchers.length, 'entries', ci.entries.length);
}
fs.writeFileSync(path.join(wd, `chunk_${variant}.luau`), chunkSrc, 'latin1');
chunks[c.key] = chunkSrc;

// run 2: replay with variant chunk; spin=1 => any hot patched loop beats fast
const cfg2 = { time_budget: 10, spin: 1, spin_stall: 100000 };
res = runHarness({ source: inst.patched, cfg: cfg2, chunks, mark: 'B2', workDir: wd, outPath: path.join(wd, 'o2.bin'), timeoutMs: 30000 });
console.log(`run2[${variant}]: exit=${res.exitCode} killed=${res.killed} stmts=${res.stmts} runerr=${res.runerr}`);
console.log('fails:', res.fails);
console.log('trace head:', (res.trace || '').split('\n').filter(Boolean).slice(0, 6).join(' | ').slice(0, 400));
console.log('protos:', res.protos ? res.protos.length : 0);
console.log('workdir:', wd);
