'use strict';
// devirt_resume.js -- resumable per-closure lift stage for a dv_<key> workdir.
// Loads wd/protos.json (written by devirt_decomp sandbox stage) + the captured
// chunk AST, lifts each VM closure with a budget, and checkpoints each result
// to wd/lift_<ci>.json so the work survives short-lived driver sessions.
//
// usage: node scripts/devirt_resume.js <key> [--budget N] [--max N] [--render]
const path = require('path');
const fs = require('fs');
const ROOT = '/home/z/my-project/Charlie-Deobfuscation';
const LP = path.join(ROOT, 'luraph-deob');
const RES = path.join(ROOT, 'results');

const { parse } = require(path.join(LP, 'src/core/ast.js'));
const { loadDump } = require(path.join(LP, 'src/core/dump.js'));
const { Program } = require(path.join(LP, 'src/core/lifter.js'));
const { buildCaptures, healStubSlots } = require(path.join(LP, 'src/core/bindings.js'));
const { renderLua } = require(path.join(LP, 'src/core/emitlua.js'));

const VERSIONS = {
  v151_2153b: 'v15_1', v151_390ea: 'v15_1', v151_cf96: 'v15_1', v151_e20f: 'v15_1',
  v151_5e5dcf: 'v15_1', v151_6a35e9: 'v15_1', v151_99ba87: 'v15_1',
  v152_1: 'v15_2', v152_2: 'v15_2', v152_3: 'v15_2', v152_4: 'v15_2', v152_5: 'v15_2', v152_6: 'v15_2',
  v147: 'v14_7', v148: 'v14_8', v149: 'v14_9', v150_son: 'v15_0', v150_dispatch: 'v15_0',
};

const key = process.argv[2];
const args = process.argv.slice(3);
let budgetMs = 30000, maxClosures = -1, doRender = false;
for (let i = 0; i < args.length; i++) {
  if (args[i] === '--budget') budgetMs = parseInt(args[++i], 10);
  else if (args[i] === '--max') maxClosures = parseInt(args[++i], 10);
  else if (args[i] === '--render') doRender = true;
}
if (!key || !VERSIONS[key]) { console.error('unknown key', key); process.exit(1); }
const wd = path.join(RES, 'dv_' + key);
const protosPath = path.join(wd, 'protos.json');
if (!fs.existsSync(protosPath)) { console.error('no protos.json in', wd); process.exit(1); }

const profile = require(path.join(LP, 'src/versions', VERSIONS[key] + '.js'));
const dump = loadDump(fs.readFileSync(protosPath, 'latin1'), new Map());
if (!dump.ok) { console.error('dump load failed:', dump.error); process.exit(1); }
try { const healed = healStubSlots(dump, null); if (healed) console.log('stub healing:', healed); } catch (e) { console.log('heal err', e.message); }

// rebuild the chunk AST from the capture dir (decomp_capture_<mode>.luau holds
// the payload; the chunk source was logged by devirt_decomp). Prefer the saved
// chunk file if present.
let chunkSrcPath = path.join(wd, 'chunk_1.luau');
if (!fs.existsSync(chunkSrcPath)) {
  // fall back: extract from the newest decomp_capture_*.luau is NOT possible
  // (the chunk came via stdout). devirt_decomp saves it since 2026-11-22.
  console.error('no chunk_1.luau; rerun devirt_decomp to save chunk sources');
  process.exit(1);
}
const chunkSrc = fs.readFileSync(chunkSrcPath, 'latin1');
const ast = parse(chunkSrc, wd);
if (!ast.json) { console.error('chunk parse failed:', ast.errors); process.exit(1); }

const program = new Program({ dump, ast: ast.json, profile, limits: { maxStates: 2000, maxVisits: 2 } });
const closures = program.findVmClosures();
console.log(`[${key}] ${closures.length} VM closures`);

const results = [];
let done = 0;
for (let ci = 0; ci < closures.length; ci++) {
  if (maxClosures >= 0 && done >= maxClosures) { console.log(`budget: stopping after ${done} closures`); break; }
  const outPath = path.join(wd, `lift_${ci}.json`);
  if (fs.existsSync(outPath)) {
    const j = JSON.parse(fs.readFileSync(outPath, 'utf8'));
    results[ci] = j;
    console.log(`closure ${ci}: cached ir=${j.ir.length} states=${j.states} real=${j.real} score=${j.score}`);
    continue;
  }
  const vm = closures[ci];
  const caps = buildCaptures(dump, ast.json, vm);
  let lifted = null;
  try {
    lifted = program.liftClosure(vm, { args: [], captures: caps }, { iters: 400, timeBudgetMs: budgetMs });
  } catch (e) { console.log(`closure ${ci}: lift error ${e.message}`); continue; }
  let real = 0;
  for (const s of lifted.ir) if (s && (s.op === 'Set' || s.op === 'Call' || s.op === 'Return')) real++;
  const rec = { ck: 'chunk1', vmIndex: ci, ir: lifted.ir, states: lifted.states, real, total: lifted.ir.length,
    score: lifted.ir.length * 2 - lifted.unresolved * 10, unresolved: lifted.unresolved };
  fs.writeFileSync(outPath, JSON.stringify(rec));
  results[ci] = rec;
  console.log(`closure ${ci}: params=[${(vm.params || []).join(',')}] ir=${lifted.ir.length} states=${lifted.states} real=${real} unresolved=${lifted.unresolved}`);
  done++;
}

if (doRender) {
  let best = null;
  for (const r of results) if (r && (!best || r.score > best.score)) best = r;
  if (best && best.ir.length) {
    const outText = renderLua(best.ir, { closures: [{ vmIndex: best.vmIndex, count: best.ir.length }], dropped: [], states: best.states, unresolved: best.unresolved || 0, real: best.real });
    const outPath = path.join(RES, `out_${key}.luau`);
    fs.writeFileSync(outPath, outText, 'latin1');
    console.log(`rendered best (closure ${best.vmIndex}) -> ${outPath} (${outText.length}B, real=${best.real}/${best.total})`);
  } else console.log('no lift to render');
}
