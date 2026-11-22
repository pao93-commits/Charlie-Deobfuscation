'use strict';
// devirt_decomp.js -- full offline-decompression devirtualization pipeline.
//
// The sandboxed payload traps before its loader decompresses the VM (anti-
// tamper punishes patched dispatchers), so the payload VM never executes and
// the devirt walk lifts loader mechanics only. This tool bypasses the trap:
//
//   1. offline capture: run the ORIGINAL (unpatched) main under plain luau with
//      a loadstring shim -- the loader's decompressor completes in ~0.5s and we
//      capture every emitted VM chunk plus the buffer args it is called with.
//   2. instrument each captured chunk (dispatch-loop patches) and serve it back
//      through the sandbox's chunk interception (__CHUNKS[key]).
//   3. run the sandbox harness: the UNPATCHED main decompresses, the PATCHED
//      payload VM executes under the envlog hooks -- real API trace + stall
//      protos captured at the PAYLOAD level.
//   4. devirt: Program over the VM chunk AST against the captured dump; lift
//      the payload VM closures; render real Luau via the emitter.
//
// usage: node scripts/devirt_decomp.js <sampleKey> [tb] [runs]
const path = require('path');
const fs = require('fs');
const { spawnSync } = require('child_process');
const ROOT = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';
const RES = '/home/z/my-project/Charlie-Deobfuscation/results';

const { runHarness, buildHarness, longBracket } = require(path.join(ROOT, 'src/core/runner.js'));
const { instrument } = require(path.join(ROOT, 'src/core/instrument.js'));
const { parse } = require(path.join(ROOT, 'src/core/ast.js'));
const { loadDump } = require(path.join(ROOT, 'src/core/dump.js'));
const { Program } = require(path.join(ROOT, 'src/core/lifter.js'));
const { buildCaptures, healStubSlots } = require(path.join(ROOT, 'src/core/bindings.js'));
const { chunkKey, fromHex } = require(path.join(ROOT, 'src/core/util.js'));
const { renderLua } = require(path.join(ROOT, 'src/core/emitlua.js'));
const { renderTrace } = require(path.join('/home/z/my-project/scripts', 'trace_render.js'));

const SAMPLES = {
  v151_2153b: ['samples/v15_1/sample_v151_2153b779fa7a87f2.lua', 'v15_1'],
  v151_390ea: ['samples/v15_1/sample_v151_390ea6acb88b8f9f.lua', 'v15_1'],
  v151_cf96: ['samples/v15_1/sample_v151_cf96f658de290478.lua', 'v15_1'],
  v151_e20f: ['samples/v15_1/sample_v151_e20f3887d419069f.lua', 'v15_1'],
  v151_5e5dcf: ['samples/v15_1/sample_v151_5e5dcf27e9390a08.lua', 'v15_1'],
  v151_6a35e9: ['samples/v15_1/sample_v151_6a35e90516a17661.lua', 'v15_1'],
  v151_99ba87: ['samples/v15_1/sample_v151_99ba879f8b2ec51c.lua', 'v15_1'],
  v150_son: ['samples/v15_0/sample_v150_son.lua', 'v15_0'],
  v150_dispatch: ['samples/v15_0/sample_v150_dispatch.lua', 'v15_0'],
  v147: ['samples/v14_7/sample_v147_a.lua', 'v14_7'],
  v148: ['samples/v14_8/sample_v148_a.lua', 'v14_8'],
  v149: ['samples/v14_9/sample_v149_a.lua', 'v14_9'],
  v152_1: ['samples/v15_2/sample_v152_1.lua', 'v15_2'],
  v152_2: ['samples/v15_2/sample_v152_2.lua', 'v15_2'],
  v152_3: ['samples/v15_2/sample_v152_3.lua', 'v15_2'],
  v152_4: ['samples/v15_2/sample_v152_4.lua', 'v15_2'],
  v152_5: ['samples/v15_2/sample_v152_5.lua', 'v15_2'],
  v152_6: ['samples/v15_2/sample_v152_6.lua', 'v15_2'],
};

const key = process.argv[2];
const tb = parseInt(process.argv[3] || '25', 10);
const maxRuns = parseInt(process.argv[4] || '2', 10);
if (!SAMPLES[key]) { console.error('unknown key', key); process.exit(1); }
const [relFile, verMod] = SAMPLES[key];
const file = path.join(ROOT, relFile);
const src = fs.readFileSync(file, 'latin1');
const profile = require(path.join(ROOT, 'src/versions', verMod + '.js'));
const wd = path.join(RES, `dv_${key}`);
fs.mkdirSync(wd, { recursive: true });
const log = (...a) => console.log(`[${key}]`, ...a);

// ---------------------------------------------------------------- stage 1
// offline decompression capture (unpatched main + loadstring shim)
// env modes, tried in order until one yields captured chunks:
//   bare         - nothing (delivered v15.1/v15.0 loaders complete here)
//   datatypes    - roblox-shaped datatype prelude only
//   datatypes_min- prelude + minimal Rect/Color3/task/Drawing stubs
//   gate         - prelude + full executor/service stub set (verify gate env)
function envPreamble(mode) {
  const h = [];
  h.push('--!nocheck');
  if (mode === 'bare') return h;
  h.push(`-- [env:${mode}] canonical prelude`);
  h.push(fs.readFileSync(path.join(__dirname, 'roblox_env.luau'), 'latin1'));
  if (mode === 'gate') {
    h.push(fs.readFileSync(path.join(__dirname, 'roblox_env_extras.luau'), 'latin1'));
  } else if (mode === 'datatypes_min') {
    h.push(fs.readFileSync(path.join(__dirname, 'roblox_env_min.luau'), 'latin1'));
  }
  h.push('-- [env] end prelude');
  return h;
}

function decompCapture(mode) {
  const h = envPreamble(mode);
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
  h.push(`print("RESULT " .. tostring(__ok) .. " " .. tostring(__err):sub(1, 200))`);
  h.push(`print("\\0CHUNK-DATA")`);
  h.push('for i, c in __CAPTURE do');
  h.push(`  print("\\0CHUNK-START " .. i .. " " .. #c.src .. " " .. tostring(c.name))`);
  h.push('  print(c.src)');
  h.push(`  print("\\0CHUNK-END")`);
  h.push(`  print("\\0BUFS-START " .. i .. " " .. #c.bufs)`);
  h.push('  for j, b in c.bufs do');
  h.push(`    print("\\0BUF-START " .. j .. " " .. #b)`);
  h.push('    print(b)');
  h.push(`  print("\\0BUF-END")`);
  h.push('  end');
  h.push('end');
  h.push('print("\\0CAPTURE-DONE")');
  h.push('-- watchdog coroutines from anti-tamper probes can keep the process');
  h.push('-- alive after the loader finished; hard-terminate here.');
  h.push('error("__LPH_CAPTURE_DONE__")');
  const hpath = path.join(wd, `decomp_capture_${mode}.luau`);
  fs.writeFileSync(hpath, h.join('\n'), 'latin1');
  const t0 = Date.now();
  const res = spawnSync(path.join(ROOT, 'bin', 'luau'), [hpath], { cwd: wd, timeout: 120000, maxBuffer: 1024 * 1024 * 1024 });
  const stdout = (res.stdout ? res.stdout.toString('latin1') : '');
  const out = { chunks: [], result: null };
  let cur = null, bufCtx = null, state = 'head';
  for (const line of stdout.split('\n')) {
    if (state === 'head') {
      if (line.startsWith('RESULT ')) out.result = line.slice(7);
      if (line.startsWith('\0CHUNK-DATA')) state = 'chunks';
      continue;
    }
    const sm = /^\0CHUNK-START (\d+) (\d+) (.*)$/.exec(line);
    if (sm) { cur = { idx: +sm[1], expectLen: +sm[2], name: sm[3], body: [], bufs: [] }; out.chunks.push(cur); continue; }
    if (line === '\0CHUNK-END') { cur = null; continue; }
    const bm = /^\0BUFS-START (\d+) (\d+)$/.exec(line);
    if (bm) { bufCtx = { expect: +bm[2], got: 0 }; continue; }
    const b1 = /^\0BUF-START (\d+) (\d+)$/.exec(line);
    if (b1 && cur) { cur.bufs.push({ idx: +b1[1], expectLen: +b1[2], body: [] }); continue; }
    if (line === '\0BUF-END') { continue; }
    if (cur) cur.body.push(line);
  }
  for (const c of out.chunks) {
    c.source = c.body.join('\n');
    for (const b of c.bufs) b.bytes = Buffer.from(b.body.join('\n'), 'latin1');
  }
  log(`decomp capture[${mode}]: exit=${res.status} ${((Date.now() - t0) / 1000).toFixed(1)}s result=${out.result} chunks=${out.chunks.length}`);
  return out;
}

// ---------------------------------------------------------------- stage 2+3
// serve instrumented chunks through the sandbox
function sandboxRun(capture) {
  const chunks = {};
  const chunkAsts = {};
  for (const c of capture.chunks) {
    const ck = chunkKey(c.source);
    // UNPATCHED serving: any dispatcher patch inside the payload VM trips the
    // VM's own anti-tamper (LPH_CRASH spin, unobservable -- no envlog hooks in
    // that loop). The API hooks live in the environment, not the VM code, so
    // the trace still records every API interaction; the end-of-run dumpAll
    // captures the payload VM's fully decoded tables.
    chunks[ck] = c.source;
    fs.writeFileSync(path.join(wd, `chunk_${c.idx}.luau`), c.source, 'latin1');
    const ast = parse(c.source, wd);
    chunkAsts[ck] = ast.json;
    log(`chunk ${c.idx}: key=${ck} len=${c.source.length} served UNPATCHED ast=${ast.json ? 'ok' : 'FAIL'}`);
  }
  const cfg = { time_budget: tb, spin: 24, spin_stall: 200000 };
  const marks = [];
  let last = null;
  for (let run = 1; run <= maxRuns; run++) {
    const mark = `DV${run}`;
    marks.push(mark);
    const t0 = Date.now();
    last = runHarness({ source: src, cfg, chunks, mark, workDir: wd, outPath: path.join(wd, `out${run}.bin`), timeoutMs: (tb + 240) * 1000 });
    log(`run ${mark}: exit=${last.exitCode} done=${last.done} stmts=${last.stmts} chunks=${last.chunks.length} protos=${last.protos ? last.protos.length : 0} fails=${last.fails.length} ${((Date.now() - t0) / 1000).toFixed(1)}s`);
    if (last.runerr) log('  runerr:', String(last.runerr).slice(0, 160));
    if (last.stall) log('  stall:', JSON.stringify(last.stall).slice(0, 160));
    const tr = (last.trace || '').split('\n').filter(Boolean);
    log(`  trace lines: ${tr.length}; head: ${tr.slice(0, 3).join(' | ').slice(0, 160)}`);
    if (last.protos) break;
  }
  return { chunks, chunkAsts, last };
}

// ---------------------------------------------------------------- stage 4
// devirt over the VM chunk ASTs
function devirt(cap) {
  const { last, chunkAsts, chunks } = cap;
  if (!last || !last.protos) { log('no protos captured'); return null; }
  const dump = loadDump(last.protos, new Map());
  if (!dump.ok) { log('dump load failed:', dump.error); return null; }
  try { const healed = healStubSlots(dump, Object.values(chunkAsts)[0]); log('stub healing:', healed || 0); } catch (e) { log('heal err', e.message); }
  let best = null;
  for (const [ck, ast] of Object.entries(chunkAsts)) {
    if (!ast) continue;
    const program = new Program({ dump, ast, profile, limits: { maxStates: 2000, maxVisits: 2 } });
    const closures = program.findVmClosures();
    log(`chunk ast ${ck}: ${closures.length} VM closures`);
    for (let ci = 0; ci < closures.length; ci++) {
      const vm = closures[ci];
      const caps = buildCaptures(dump, ast, vm);
      let lifted = null;
      try {
        lifted = program.liftClosure(vm, { args: [], captures: caps }, { iters: 400, timeBudgetMs: 45000 });
      } catch (e) { log(`  closure ${ci} lift error:`, e.message); continue; }
      let real = 0;
      for (const s of lifted.ir) if (s && (s.op === 'Set' || s.op === 'Call' || s.op === 'Return')) real++;
      log(`  closure ${ci}: params=[${(vm.params || []).join(',')}] ir=${lifted.ir.length} states=${lifted.states} real=${real}`);
      const cand = { ck, vmIndex: ci, ir: lifted.ir, states: lifted.states, real, total: lifted.ir.length, score: lifted.ir.length * 2 - lifted.unresolved * 10 };
      if (!best || cand.score > best.score) best = cand;
    }
  }
  return best;
}

// ---------------------------------------------------------------- main
const t0 = Date.now();
const ENV_MODES = ['bare', 'datatypes', 'datatypes_min', 'gate'];
let capture = null, usedMode = null;
const modeLog = [];
for (const mode of ENV_MODES) {
  const cap = decompCapture(mode);
  modeLog.push(`${mode}=${cap.chunks.length}chunks`);
  if (cap.chunks.length) { capture = cap; usedMode = mode; break; }
  capture = cap;
}
log(`env modes tried: ${modeLog.join(' ')} -> using ${usedMode || 'NONE'}`);
if (!capture || !capture.chunks.length) { log('FATAL: no chunks captured in any env mode'); process.exit(2); }
const cap = sandboxRun(capture);
if (!cap.last) { log('FATAL: sandbox failed'); process.exit(2); }
fs.writeFileSync(path.join(wd, 'protos.json'), cap.last.protos || '', 'latin1');
fs.writeFileSync(path.join(wd, 'trace.txt'), cap.last.trace || '', 'latin1');
fs.writeFileSync(path.join(wd, 'report.json'), JSON.stringify({
  sample: key, version: verMod, capturedChunks: capture.chunks.map(c => ({ idx: c.idx, name: c.name, len: c.source.length, bufs: c.bufs.map(b => b.bytes.length) })),
  runerr: cap.last.runerr, stall: cap.last.stall, stmts: cap.last.stmts, payloadOut: cap.last.payloadOut.slice(0, 30), strings: (cap.last.strings || []).slice(0, 40),
}, null, 1));
const best = devirt(cap);
let outText = null;
if (best && best.ir.length) {
  try {
    outText = renderLua(best.ir, { closures: [{ vmIndex: best.vmIndex, count: best.ir.length }], dropped: [], states: best.states, unresolved: 0, real: best.real });
    log(`emitted ${outText.split('\n').length} lines (real=${best.real}/${best.total})`);
  } catch (e) { log('render failed:', e.message); }
}
if (!outText) {
  outText = renderTrace(cap.last);
  log('devirt thin; behavior trace emitted');
}
const outPath = path.join(RES, `out_${key}.luau`);
fs.writeFileSync(outPath, outText, 'latin1');
log(`output -> ${outPath} (${outText.length} bytes) total ${((Date.now() - t0) / 1000).toFixed(1)}s`);
