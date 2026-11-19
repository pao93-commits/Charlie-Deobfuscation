'use strict';
// pipeline.js -- full deobfuscation pipeline for one input file (see DESIGN.md).
// detect -> instrument -> sandboxed trace runs (trap handling + chunk harvesting)
// -> proto dump -> constant-decryption rounds -> devirtualization attempt
// -> emit -> compile check -> behavioral comparison -> report.

const path = require('path');
const fs = require('fs');
const os = require('os');
const { readSource, writeText, chunkKey } = require('./util.js');
const detect = require('./detect.js');
const profiles = require('./profile.js');
const { instrument } = require('./instrument.js');
const { runHarness } = require('./runner.js');
const { loadDump, LTable, decodeValue } = require('./dump.js');
const { Program } = require('./lifter.js');
const { buildCaptures, healStubSlots } = require('./bindings.js');
const backend = require('./backend.js');
const { renderLua } = require('./emitlua.js');
const { parse } = require('./ast.js');

// stage tracing for wedged-run diagnosis (PIPELINE_TRACE=1 -> stderr checkpoints)
const _T0 = Date.now();
function trc(label) {
  if (process.env.PIPELINE_TRACE) process.stderr.write(`[trc +${((Date.now() - _T0) / 1000).toFixed(1)}s] ${label}\n`);
}

// Load all version profiles.
for (const v of ['v14_7', 'v14_8', 'v14_9', 'v15_0', 'v15_1', 'v15_2']) {
  profiles.register(require(`../versions/${v}.js`));
}

const DEFAULTS = {
  maxRuns: 12,
  timeBudget: 90,
  bestOfN: 1,
  partialPolicy: 'safe',   // strict | safe | best-effort
  keepUnresolved: false,
  debug: false,
  devirt: true,
  spinStall: 200000,
};

function deobfuscateFile(inputPath, opts = {}) {
  const o = { ...DEFAULTS, ...opts };
  const src = readSource(inputPath);
  const workDir = o.workDir || fs.mkdtempSync(path.join(os.tmpdir(), 'lphdeob-'));
  const report = {
    input: inputPath,
    startedAt: new Date().toISOString(),
    stages: {},
    warnings: [],
    errors: [],
  };

  // ---- stage 1: detect -----------------------------------------------------
trc('stage1 detect begin');
  const det = detect.detect(src);
  let profileId;
  try { profileId = detect.resolveProfile(det, o.versionForce); } catch (e) { profileId = null; report.errors.push(String(e.message || e)); }
  report.stages.detect = { detection: det, profile: profileId };
  if (o.detect) return { report, output: null, mode: 'detect' };

  const profile = profileId ? profiles.get(profileId) : null;
  report.stages.profile = profile ? { id: profile.id, label: profile.label } : null;

  // ---- stage 2: instrument --------------------------------------------------
trc('stage2 instrument begin');
  let inst = { ok: false, patched: src, dispatchers: [], entries: [], makers: [] };
  try {
    inst = instrument(src, profile || { dispatch: { whileTrue: true, repeatFalse: true } }, { tag: 'main' });
    report.stages.instrument = { dispatchers: inst.dispatchers.length, entries: inst.entries.length, makers: inst.makers.length, ok: inst.ok };
  } catch (e) {
    report.errors.push(`instrument: ${e.message}`);
    report.stages.instrument = { ok: false };
  }

  // ---- stage 3: sandboxed runs (traps + chunks + dump) ----------------------
trc('stage3 runs begin');
  const chunks = {};          // key -> instrumented chunk source
  const chunkRaw = {};        // key -> raw chunk source
  let last = null;
  let protosJson = null;
  const trapPids = new Set();
  // Two-tier strategy: normal instrumentation first (harvest integrity -- deep
  // hooks perturb stack-depth decryption keys). If a run learns nothing and the
  // run stalls silently (anti-tamper trap loop), one diagnostic run with deep
  // hooks (watchdog at EVERY function entry) attributes the trap exactly.
  let deepInst = null;
  let deepTrapRun = false;
  let forceReqs = [];
  let varargTried = Boolean(o.chunkVarargAlways);   // chunk-vararg emulation attempted once (or forced on)
  const overrides = new Map();   // "tableId:key" -> force-decoded value
  const constantsStage = { rounds: 0, decoded: 0, requests: 0 };
  // patch-budget escalation ladder: rung 0 is the instrument's adaptive
  // default (proven per payload scale), then widening overrides. A trap loop
  // cut by the budget produces a run with NO observable progress (no protos,
  // no stall dump, no chunks -- the dark loop spins unpatched AND unwatched).
  const PATCH_LADDER = [null, 300000, 1200000];
  let patchLevel = 0;
  try {
    for (let run = 1; run <= o.maxRuns; run++) {
      const useDeep = deepTrapRun;
      const cfg = {
        time_budget: useDeep ? Math.min(o.timeBudget, 15) : o.timeBudget,
        spin: 24,
        spin_stall: useDeep ? Math.min(o.spinStall, 20000) : o.spinStall,
        skip_pids: [...trapPids].join(','),
        force_req: forceReqs.map(r => r.req).join(';'),
        executor: o.executor || 'Wave',
        probe_trace: Boolean(o.debug && useDeep),
        ...(o.presetGlobals ? { preset_globals: o.presetGlobals } : {}),
        ...(varargTried ? { chunk_vararg_hex: Buffer.alloc(4096, 0).toString('hex') } : {}),
      };
      const runSource = useDeep ? (deepInst && deepInst.ok ? deepInst.patched : (inst.ok ? inst.patched : src)) : (inst.ok ? inst.patched : src);
      last = runHarness({ source: runSource, cfg, chunks, mark: `RUN${run}`, workDir, outPath: path.join(workDir, `out${run}.bin`), timeoutMs: (o.timeBudget + 30) * 1000 });
      report.stages[`run${run}`] = summarize(last);

      // env-probe crash emulation: a payload variant that reads its bytecode
      // buffer from the chunk varargs crashes with readu8(nil) before the
      // anti-tamper trap can take over (a post-crash dump still fires but its
      // VM state is the nil-buffer prelude -- useless for concretization).
      // The loader's real caller supplies that buffer; the sandbox emulates
      // it with a zero-filled buffer as the first vararg and reruns.
      if (!useDeep && !varargTried && !last.stall
        && /buffer expected, got nil/.test(last.runerr || '')) {
        varargTried = true;
        report.warnings.push('env-probe crash: payload reads its bytecode buffer from the chunk varargs; retrying with an emulated zero-filled buffer (4096 bytes) as the first chunk vararg');
        continue;
      }

      // zero-progress escalation (before deep hooks: widening the patch budget
      // keeps harvest integrity, deep hooks do not)
      if (!useDeep && !last.protos && !last.stall && !last.chunks.length && !last.done
        && patchLevel < PATCH_LADDER.length - 1) {
        patchLevel += 1;
        const budget = PATCH_LADDER[patchLevel];
        const baseDispatch = (profile && profile.dispatch) || { whileTrue: true, repeatFalse: true };
        const widerProfile = { ...(profile || { dispatch: baseDispatch }), dispatch: budget === null ? baseDispatch : { ...baseDispatch, patchBudget: budget } };
        try {
          const inst2 = instrument(src, widerProfile, { tag: 'main' });
          if (inst2.ok) {
            inst = inst2;
            report.warnings.push(`zero-progress run: patch budget escalated to ${budget === null ? 'auto' : budget} dispatch sites (patched source ${(inst2.patched.length / 1e6).toFixed(1)} MB), rerunning`);
            continue;
          }
        } catch (e) { report.errors.push(`escalation: ${e.message}`); }
      }

      // capture the proto dump FIRST: milestone dumps fire even on runs that
      // later stall in the anti-tamper trap, and the devirtualizer needs them
      // -- a trap must not discard captured state.
      if (last.protos) {
        protosJson = last.protos;
        // arm the constant oracle once we have captures (r:<seq>,<field>,<keys>
        // requests execute Luraph's own lazy decoders inside the sandbox)
        if (!forceReqs.length && last.force === null) {
          const reqs = buildForceRequests(protosJson);
          if (reqs.length) {
            forceReqs = reqs;
            constantsStage.requests = reqs.length;
            report.warnings.push(`constant oracle armed with ${reqs.length} force requests (lazy decoder slots under captured VM state)`);
            continue; // rerun with the oracle
          }
        }
      }
      // oracle results: map FORCE results back to table:key overrides
      if (last.force && forceReqs.length) {
        const applied = applyForceResults(last.force, forceReqs, overrides);
        constantsStage.rounds++;
        constantsStage.decoded += applied;
        if (applied) report.warnings.push(`constant oracle decoded ${applied}/${forceReqs.length} slots (overrides merged into the lifter dump)`);
      }

      // anti-tamper trap: the watchdog stalled with zero observable progress.
      // This is the LPH_CRASH punishment path (an infinite virtual loop with no
      // env contact); rerunning cannot progress. Attribute by instrument site
      // and stop -- per policy the behavior trace stays explicit about it.
      if (last.stall && !last.chunks.length) {
        const siteNames = (useDeep && deepInst ? deepInst.sites : inst.sites) || {};
        report.stages.trapDetected = {
          kind: 'watchdog-stall',
          deepHooks: useDeep,
          site: siteNames[last.stall.s] || String(last.stall.s),
          entrySite: siteNames[last.stall.e] || String(last.stall.e),
          spinCalls: last.stall.n,
          stmts: last.stall.stmts,
        };
        report.warnings.push(`anti-tamper trap: VM entered an unobservable infinite loop after ${last.stall.n} dispatches (last dispatch site ${siteNames[last.stall.s] || last.stall.s}, last closure ${siteNames[last.stall.e] || last.stall.e}); no further sandbox progress possible`);
        if (o.debug) report.stages.trapDetected.stallTraceback = (last.stalltb || '').slice(0, 2000);
        break;
      }

      for (const c of last.chunks) {
        if (!chunkRaw[c.key]) {
          chunkRaw[c.key] = c.source;
          const ci = instrument(c.source, profile || { dispatch: { whileTrue: true, repeatFalse: true } }, { tag: 'chunk:' + c.key });
          chunks[c.key] = ci.ok ? ci.patched : c.source;
          report.warnings.push(`chunk harvested: ${c.key} (${c.source.length} bytes, dispatchers=${ci.dispatchers.length})`);
          continue; // rerun with the instrumented chunk
        }
      }
      if (last.triggers && last.triggers.length) {
        let progressed = false;
        for (const t of last.triggers) {
          const pid = parseInt(t, 10);
          if (!trapPids.has(pid)) { trapPids.add(pid); progressed = true; }
        }
        if (!progressed) break; // same traps again: stop rerunning
        continue;
      }
      // zero progress and nothing harvested: fall back to the deep-hook
      // diagnostic run (once) to attribute the silent stall, else stop.
      // protos alone do not count as progress: milestone dumps can fire while
      // the payload is already stuck (the runner phase emits no statements).
      if (!last.chunks.length && !last.stmts && !(last.triggers && last.triggers.length) && !last.ret) {
        if (useDeep) {
          report.warnings.push('deep-hook diagnostic run made no progress either -- stopping the run loop');
          break;
        }
        if (inst.ok) {
          try {
            deepInst = instrument(src, profile || { dispatch: { whileTrue: true, repeatFalse: true } }, { tag: 'main', deepHooks: true });
            // deep-instrument harvested chunks too: the trap may live in a
            // payload VM loaded via loadstring, not in the main source
            const prof = profile || { dispatch: { whileTrue: true, repeatFalse: true } };
            for (const key of Object.keys(chunkRaw)) {
              const ci = instrument(chunkRaw[key], prof, { tag: 'chunk:' + key, deepHooks: true });
              chunks[key] = ci.ok ? ci.patched : chunkRaw[key];
            }
            deepTrapRun = true;
            report.warnings.push('no sandbox progress on the instrumented run: retrying once with deep hooks to attribute the silent stall');
            continue;
          } catch (e) {
            report.warnings.push(`deep-hook re-instrumentation failed: ${e.message}`);
          }
        }
        report.warnings.push('run made no progress (no chunks, no statements, no traps, no return) -- stopping the run loop');
        break;
      }
      if (!last.chunks.length) break;
    }
  } catch (e) {
    report.errors.push(`run: ${e.message}`);
  }
  report.stages.trace = {
    stmts: last ? last.stmts : 0,
    chunks: Object.keys(chunkRaw).length,
    triggers: trapPids.size,
    unscrambled: last ? last.unscrambled : 0,
    runerr: last ? last.runerr : null,
    payloadOut: last ? last.payloadOut.slice(0, 50) : [],
    strings: last ? last.strings.length : 0,
  };

  // ---- stage 4: constant-decryption rounds (oracle armed inside the run loop)
trc('stage4 oracle done');
  report.stages.constants = constantsStage;

  // ---- stage 5: devirtualization (Best-of-N over the knob matrix) ------------
trc('stage5 devirt begin');
  let output = null;
  let mode = 'trace';
  if (o.devirt && protosJson && inst.ok) {
    try {
      const dump = loadDump(protosJson, overrides);
      // Reuse the instrument stage's AST of the ORIGINAL source: the instrument
      // parses `source` (pre-patch) and returns it (inst.ast). Re-parsing here
      // doubles the pipeline's AST cost (two ~80s walks on multi-million-node
      // v15.x ASTs), which alone can push a sample past the run's wall clock.
      trc('ast reuse from instrument');
      const ast = { json: inst.ast || null };
      if (ast.json && dump.ok) {
        // heal {"lf":0} function stubs in captured tables from the payload's
        // own AST constructors ([90]=buffer.readu8 etc.) before capture binding
        trc('heal begin');
        try { const healed = healStubSlots(dump, ast.json); if (healed) report.warnings.push(`stub-slot healing: ${healed} lf:0 slots resolved from source constructors`); } catch { /* diagnostics only */ }
        trc('heal done');
        // Best-of-N: N knob variants, best candidate wins. Correctness gates
        // (compile check + quality gates) run on the winner only. The state
        // walk is pc-sensitive: maxVisits bounds revisits of one state (trap
        // loops), maxStates bounds the graph size.
        const knobMatrix = o.bestOfN > 1 ? [
          { iters: 400, maxVisits: 2 },
          { iters: 800, maxVisits: 3 },
          { iters: 200, maxVisits: 1 },
          { iters: 1200, maxVisits: 4 },
          { iters: 600, maxVisits: 2 },
        ].slice(0, o.bestOfN) : [{ iters: 400, maxVisits: 2 }];
        let best = null;
        for (const knobs of knobMatrix) {
          const program = new Program({ dump, ast: ast.json, profile, limits: { maxStates: knobs.maxStates || 2000, maxVisits: knobs.maxVisits } });
          const closures = program.findVmClosures();
          trc(`findVmClosures done: ${closures.length} closures`);
          const perClosure = [];
          let states = 0, unresolved = 0;
          const unresolvedList = [];
          for (let ci = 0; ci < closures.length; ci++) {
            trc(`lift closure ${ci}/${closures.length} begin`);
            const vm = closures[ci];
            const tCap0 = Date.now();
            const caps = buildCaptures(dump, ast.json, vm);
            trc(`lift closure ${ci} buildCaptures done +${((Date.now() - tCap0) / 1000).toFixed(1)}s`);
            const tLift0 = Date.now();
            const lifted = program.liftClosure(vm, { args: [], captures: caps }, { iters: knobs.iters, timeBudgetMs: Math.max(10000, 60000 / Math.max(1, closures.length)) });
            trc(`lift closure ${ci} liftClosure done +${((Date.now() - tLift0) / 1000).toFixed(1)}s ir=${lifted.ir.length} states=${lifted.states}`);
            let real = 0;
            for (const s of lifted.ir) if (s && (s.op === 'Set' || s.op === 'Call' || s.op === 'Return')) real++;
            perClosure.push({ vmIndex: ci, ir: lifted.ir, states: lifted.states, unresolved: lifted.unresolved, real, total: lifted.ir.length });
            states += lifted.states;
            unresolved += lifted.unresolved;
            unresolvedList.push(...lifted.unresolvedList.slice(0, 4));
            trc(`lift closure ${ci} done ir=${lifted.ir.length} states=${lifted.states}`);
          }
          trc(`all lifts done; partition begin`);
          // Partial-recovery partition: a closure whose lifted IR is dominated
          // by symbolic placeholders contributes noise, not recovery. Keep the
          // closures that pass the same 25% real-ratio the output gate uses
          // (plus trivially small ones); DROP the rest and REPORT them. This
          // is honest partial recovery: what was recovered is emitted, what
          // was not is named -- instead of the noise dragging the whole output
          // back to a comment-only trace.
          const kept = [];
          const dropped = [];
          for (const pc of perClosure) {
            const ratio = pc.total > 0 ? pc.real / pc.total : 1;
            if (pc.total <= 20 || ratio >= 0.25) kept.push(pc);
            else dropped.push({ vmIndex: pc.vmIndex, ir: pc.total, real: pc.real, ratio: Math.round(ratio * 1000) / 1000 });
          }
          const ir = [];
          for (const pc of kept) { for (const s of pc.ir) ir.push(s); }
          let keptReal = 0;
          for (const s of ir) if (s && (s.op === 'Set' || s.op === 'Call' || s.op === 'Return')) keptReal++;
          // score: recovered statements first, then fewer unresolved regions
          const score = ir.length * 2 - unresolved * 10;
          const cand = { knobs, vmClosures: closures.length, ir, kept, dropped, keptReal, states, unresolved, unresolvedList, score };
          if (!best || cand.score > best.score) best = cand;
        }
        if (best.dropped && best.dropped.length) {
          report.warnings.push(`partial recovery: ${best.dropped.length}/${best.vmClosures} VM closure(s) dropped from output -- register/state not concretized from the dump (VM mechanics stay symbolic)`);
          report.warnings.push(`dropped closures (vmIndex: ir/real): ${best.dropped.map(d => `#${d.vmIndex}: ${d.ir}/${d.real}`).join(', ').slice(0, 300)}`);
        }
        report.stages.devirt = {
          vmClosures: best.vmClosures,
          liftedStates: best.states,
          irStatements: best.ir.length,
          realStatements: best.keptReal !== undefined ? best.keptReal : best.ir.reduce((n, s) => n + (s && (s.op === 'Set' || s.op === 'Call' || s.op === 'Return') ? 1 : 0), 0),
          unresolved: best.unresolved,
          unresolvedList: best.unresolvedList.slice(0, 20),
          droppedClosures: best.dropped || [],
          bestOfN: o.bestOfN > 1 ? { candidates: knobMatrix.length, winner: best.knobs } : null,
        };
        trc('partition done; render begin');
        // Meaningfulness floor: when closures were dropped as symbolic noise,
        // the kept fragments must still constitute a real recovery (>= 100
        // concrete statements) -- otherwise the honest output is the behavior
        // trace, not a 7-line husk. When nothing was dropped, the ordinary
        // quality gates decide.
        const meaningful = best.dropped.length === 0 || best.keptReal >= 100;
        if (!meaningful) report.warnings.push(`kept fragments too small for a devirtualized output (${best.keptReal} concrete statements across ${best.kept.length} closures); behavior trace emitted instead`);
        if (best.ir.length > 0 && meaningful) {
          // persist the winning IR for offline re-rendering (renderer iteration
          // without re-lifting); best effort -- diagnostics only
          if (o.saveIR !== false && workDir) {
            try {
              fs.writeFileSync(path.join(workDir, 'ir.json'), JSON.stringify({
                closures: best.kept.map(pc => ({ vmIndex: pc.vmIndex, count: pc.ir.length, states: pc.states, real: pc.real, total: pc.total })),
                dropped: best.dropped || [],
                states: best.states,
                unresolved: best.unresolved,
                ir: best.ir,
              }));
            } catch (se) { report.warnings.push(`saveIR: ${se.message}`); }
          }
          output = renderLifted(best.ir, report, o, best);
          mode = output ? 'devirt' : 'trace';
        }
      } else {
        report.errors.push('devirt: AST parse or dump load failed');
      }
    } catch (e) {
      report.errors.push(`devirt: ${e.message}`);
    }
  }

  // partial policy gates
  if (mode === 'devirt' && output) {
    const nilCalls = (output.match(/\(nil\)\(/g) || []).length;
    const unresolvedGuards = (output.match(/\[unresolved\]/g) || []).length;
    const lines = output.split('\n').length || 1;
    if (nilCalls >= 50 || nilCalls >= lines * 0.01) {
      report.warnings.push(`output rejected by quality gate: ${nilCalls} (nil) calls`);
      output = null;
      mode = 'trace';
    }
    // unresolved density: an output that is mostly [unresolved] comments is not
    // a usable recovery -- per policy fall back to the behavior trace instead
    // of presenting symbolic noise as devirtualized code
    const dev = report.stages.devirt;
    if (output && dev && typeof dev.realStatements === 'number' && dev.irStatements > 0) {
      const real = dev.realStatements;
      if (real === 0 || real < dev.irStatements * 0.25) {
        report.warnings.push(`output rejected by quality gate: only ${real}/${dev.irStatements} lifted statements are concrete (registers/pc-cell state not yet concretized from the dump)`);
        output = null;
        mode = 'trace';
      }
    }
    if (o.partialPolicy === 'strict' && unresolvedGuards > 0) {
      report.warnings.push('strict policy: partial graph rejected');
      output = null;
      mode = 'trace';
    }
  }

  // ---- stage 6: fallback = tidied behavior trace ----------------------------
  if (!output) {
    output = renderTrace(last);
    report.warnings.push('devirtualization incomplete: behavior trace emitted (--no-devirt equivalent)');
  }
  if (o.keepUnresolved) {
    report.warnings.push('unresolved regions kept inline (marked with -- [unresolved])');
  }

  // ---- stage 7: compile validation ------------------------------------------
  let compileOk = false;
  try {
    const cp = path.join(workDir, 'check.lua');
    writeText(cp, output);
    const { spawnSync } = require('child_process');
    // large devirtualized outputs (4 MB, 240k statements) need far more than
    // 60s under luau-compile; scale the budget with output size (10s per
    // 100 KB, capped at 5 min)
    const compileTimeout = Math.max(60000, Math.min(300000, Math.ceil(output.length / 100000) * 10000));
    const cc = spawnSync(path.join(__dirname, '..', '..', 'bin', process.platform === 'win32' ? 'luau-compile.exe' : 'luau-compile'), ['--binary', cp], { timeout: compileTimeout, maxBuffer: 256 * 1024 * 1024 });
    compileOk = cc.status === 0 && !cc.error;
    if (!compileOk) {
      const why = cc.error ? `spawn: ${cc.error.message}` : `exit=${cc.status}${cc.signal ? ' signal=' + cc.signal : ''}`;
      report.warnings.push(`compile check failed: ${why} ${(cc.stderr || '').toString('latin1').slice(0, 300)}`);
    }
  } catch (e) {
    report.warnings.push(`compile check error: ${e.message}`);
  }
  report.stages.compile = { ok: compileOk };

  // ---- stage 8: behavioral comparison ----------------------------------------
  // Only meaningful for devirtualized output (the behavior-trace fallback is
  // comments; running it compares nothing). Short budget: the ORIGINAL sample
  // may itself hold in an anti-tamper loop, which the timeout then ends.
  let behavior = { attempted: false, equivalent: null, original: null, output: null };
  if (mode === 'devirt' && output) {
    behavior = compareBehavior(src, output, o, workDir);
  } else if (o.debug) {
    behavior = compareBehavior(src, null, o, workDir);
  }
  report.stages.behavior = behavior;

  report.finishedAt = new Date().toISOString();
  report.mode = mode;
  return { report, output, mode, chunks: chunkRaw, protosJson };
}

// Build oracle requests for lazy-decoder tables reachable from the captured
// VM state: for every proto record, walk its q-capture fields and request the
// first 32 slots of every metatable-with-__index (Luraph's lazy constants).
function buildForceRequests(protosJson) {
  try {
    const dump = loadDump(protosJson);
    if (!dump.ok) return [];
    const reqs = [];
    const seen = new Set();
    const visit = (t, path, seq, field, depth) => {
      if (!t || !(t instanceof LTable) || depth > 3) return;
      if (t.mtf && !seen.has(t.id)) {
        seen.add(t.id);
        for (let k = 1; k <= 32; k++) reqs.push({ req: `r:${seq},${field}${path},${k}`, tableId: t.id, key: String(k) });
      }
      if (path.length < 8) {
        for (const [k, v] of t.arr.entries()) {
          if (v instanceof LTable) visit(v, `${path},${k}`, seq, field, depth + 1);
        }
        for (const [k, v] of t.kv.entries()) {
          if (v instanceof LTable) visit(v, `${path},s:${k}`, seq, field, depth + 1);
        }
      }
    };
    for (const [seq, meta] of Object.entries(dump.protoMeta || {})) {
      const caps = meta && meta.captures;
      if (!(caps instanceof LTable)) continue;
      for (const [k, v] of caps.kv.entries()) {
        if (/^q\d+_/.test(k) && v instanceof LTable) visit(v, '', seq, k, 0);
      }
    }
    return reqs.slice(0, 400);
  } catch { return []; }
}

// Map FORCE results (index-aligned with the request list) onto overrides.
function applyForceResults(forceJson, reqs, overrides) {
  let decoded = 0;
  try {
    const parsed = typeof forceJson === 'string' ? JSON.parse(forceJson) : forceJson;
    const results = parsed && parsed.results || {};
    const ctx = { tables: {} };
    for (let i = 0; i < reqs.length; i++) {
      const node = results[String(i)];
      if (node === undefined || node === null) continue;
      try {
        const v = decodeValue(node, ctx);
        if (v !== null && v !== undefined) {
          overrides.set(`${reqs[i].tableId}:${reqs[i].key}`, v);
          decoded++;
        }
      } catch { /* keep other slots */ }
    }
  } catch { /* malformed force line */ }
  return decoded;
}

function summarize(run) {
  if (!run) return null;
  return {
    exitCode: run.exitCode, killed: run.killed, stmts: run.stmts,
    chunks: run.chunks.length, triggers: run.triggers.length,
    unscrambled: run.unscrambled, runerr: run.runerr, runtb: run.runtb,
    stall: run.stall || null, stalltb: run.stalltb || null,
    fails: run.fails, payloadOut: run.payloadOut.slice(0, 20),
  };
}

// Collect capture values for a VM closure from the dump's proto records.
function collectCaptures(dump, vmClosure) {
  const caps = {};
  const params = vmClosure.params || [];
  for (const [, t] of Object.entries(dump.tables || {})) {
    if (t && t.mtf) continue; // skip lazy decoder metatables
  }
  // first proto record's concrete tables feed the VM's parameters by position
  const seqs = Object.keys(dump.protos || {}).map(Number).sort((a, b) => a - b);
  for (let i = 0; i < params.length && i < seqs.length; i++) {
    const rec = dump.protos[seqs[i]];
    if (rec) caps[params[i]] = rec;
  }
  return caps;
}

function renderLifted(ir, report, o, best) {
  try {
    const stmts = [];
    for (const s of ir) {
      if (!s || typeof s !== 'object') continue;
      // real statements pass through to the emitter unchanged (SetIndex and
      // GenericFor carry structure the emitter converts into real syntax)
      if (s.op === 'Set' || s.op === 'Call' || s.op === 'Return' || s.op === 'Unresolved' || s.op === 'SetIndex' || s.op === 'GenericFor') {
        stmts.push(s);
      } else {
        stmts.push({ op: 'Unresolved', text: JSON.stringify(s).slice(0, 120), guard: false, __st: s.__st });
      }
    }
    if (!stmts.length) return null;
    // real-code emitter: converts the IR into valid, runnable Luau (symbolic
    // markers unwrapped, loops re-rolled, mechanics omitted); falls back to
    // the flat renderer on failure
    try {
      const meta = best ? {
        closures: (best.kept || []).map(pc => ({ vmIndex: pc.vmIndex, count: pc.ir.length })),
        dropped: best.dropped || [],
        states: best.states,
        unresolved: best.unresolved,
        real: stmts.filter(s => s.op === 'Set' || s.op === 'Call' || s.op === 'Return').length,
      } : null;
      if (meta) return renderLua(stmts, meta);
    } catch (re) {
      report.warnings.push(`real-code render failed, flat fallback: ${re.message}`);
    }
    const body = backend.renderProgram(stmts);
    return body + '\n';
  } catch (e) {
    report.warnings.push(`render: ${e.message}`);
    return null;
  }
}

// Tidied behavior trace: real executed API interactions as real Lua statements.
function renderTrace(run) {
  // Real-code fallback: devirt did not complete, so emit the sandbox-observed
  // behavior as real Lua statements (never comments, never placeholders).
  const lines = [];
  if (run) {
    for (const t of (run.trace || '').split('\n')) {
      const m = /^--@\d+ ([^|]*)\|(.*)$/.exec(t);
      const stmt = traceStmtToLua(m ? m[2] : t);
      if (stmt) lines.push(stmt);
    }
    for (const s of run.strings || []) {
      lines.push(`print(${JSON.stringify(String(s))})`);
    }
  }
  if (!lines.length) lines.push('do end');
  return lines.join('\n') + '\n';
}

// one recorded API interaction -> one real Lua statement (or null)
function traceStmtToLua(d) {
  const t = String(d || '').trim();
  if (!t || t.startsWith('--')) return null;
  const lit = (x) => {
    if (/^".*"$/.test(x)) return x;
    if (/^-?\d+(\.\d+)?$/.test(x)) return x;
    if (/^(true|false|nil)$/.test(x)) return x;
    if (/^[A-Za-z_][A-Za-z0-9_.]*$/.test(x)) return x;
    return null;
  };
  let m = /^Instance\.new\((.+)\)$/.exec(t);
  if (m) { const a = lit(m[1].trim()); return a ? `__o = Instance.new(${a})` : null; }
  m = /^\.([A-Za-z_]\w*) = (.*)$/.exec(t);
  if (m) { const v = lit(m[2].trim()); return v ? `__o.${m[1]} = ${v}` : null; }
  m = /^\.([A-Za-z_]\w*)\((.*)\)$/.exec(t);
  if (m) { const a = m[2].trim(); return a === '' ? `__o.${m[1]}()` : (lit(a) ? `__o.${m[1]}(${a})` : null); }
  m = /^:([A-Za-z_][\w.]*):([A-Za-z_]\w*)\((.*)\)$/.exec(t);
  if (m) { const a = m[3].trim() === '<fn>' ? '__cb' : (lit(m[3].trim()) || null); return a ? `__o.${m[1]}:${m[2]}(${a})` : null; }
  m = /^:([A-Za-z_]\w*)\((.*)\)$/.exec(t);
  if (m) { const a = m[2].trim(); return a === '' ? `__o:${m[1]}()` : (lit(a) ? `__o:${m[1]}(${a})` : null); }
  m = /^(print|warn|error)\((.*)\)$/.exec(t);
  if (m) { const a = m[2].trim(); return a === '' || lit(a) ? `${m[1]}(${a})` : null; }
  return null;
}

// Behavioral equivalence: run original and output in the sandbox; compare
// observable behavior (prints, errors, returns, remotes, urls).
function compareBehavior(src, output, o, workDir) {
  const res = { attempted: false, equivalent: null, original: null, output: null };
  try {
    const origRun = runHarness({ source: src, cfg: { time_budget: Math.min(o.timeBudget, 20), devirt: false }, chunks: {}, mark: 'CMP0', workDir, outPath: path.join(workDir, 'cmp0.bin'), timeoutMs: (Math.min(o.timeBudget, 20) + 25) * 1000 });
    const origSig = behaviorSig(origRun);
    res.original = origSig;
    res.attempted = true;
    if (output) {
      const outRun = runHarness({ source: output, cfg: { time_budget: Math.min(o.timeBudget, 20), devirt: false }, chunks: {}, mark: 'CMP1', workDir, outPath: path.join(workDir, 'cmp1.bin'), timeoutMs: (Math.min(o.timeBudget, 20) + 25) * 1000 });
      const outSig = behaviorSig(outRun);
      res.output = outSig;
      res.equivalent = JSON.stringify(origSig) === JSON.stringify(outSig);
    }
  } catch (e) {
    res.error = String(e.message || e);
  }
  return res;
}

function behaviorSig(run) {
  if (!run) return null;
  return {
    prints: run.payloadOut.slice(0, 100),
    runerr: run.runerr || null,
    ret: run.ret || null,
    urls: run.urls.slice(0, 30),
    remotes: run.remotes.slice(0, 30),
    stmts: run.stmts,
  };
}

module.exports = { deobfuscateFile, DEFAULTS };
