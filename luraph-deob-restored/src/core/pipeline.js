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
const { runHarness, longBracket } = require('./runner.js');
const { loadDump, LTable, decodeValue } = require('./dump.js');
const { Program } = require('./lifter.js');
const { buildCaptures } = require('./bindings.js');
const backend = require('./backend.js');
const { parse } = require('./ast.js');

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
  const det = detect.detect(src);
  let profileId;
  try { profileId = detect.resolveProfile(det, o.versionForce); } catch (e) { profileId = null; report.errors.push(String(e.message || e)); }
  report.stages.detect = { detection: det, profile: profileId };
  if (o.detect) return { report, output: null, mode: 'detect' };

  const profile = profileId ? profiles.get(profileId) : null;
  report.stages.profile = profile ? { id: profile.id, label: profile.label } : null;

  // ---- stage 2: instrument --------------------------------------------------
  let inst = { ok: false, patched: src, dispatchers: [], entries: [], makers: [] };
  try {
    inst = instrument(src, profile || { dispatch: { whileTrue: true, repeatFalse: true } }, { tag: 'main' });
    report.stages.instrument = { dispatchers: inst.dispatchers.length, entries: inst.entries.length, makers: inst.makers.length, ok: inst.ok };
  } catch (e) {
    report.errors.push(`instrument: ${e.message}`);
    report.stages.instrument = { ok: false };
  }
  // progtrace variant: 20000-snapshot cap so the executed PROGRAM trace (which
  // starts after the instrumented boot) lands in run1's dump in full
  let progInst = inst;
  try {
    const pi = instrument(src, profile || { dispatch: { whileTrue: true, repeatFalse: true } }, { tag: 'main', stateCap: 20000 });
    if (pi.ok) progInst = pi;
  } catch { /* fall back to the default instrumentation */ }

  // ---- stage 3: sandboxed runs (traps + chunks + dump) ----------------------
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
  const answeredReqs = new Set();
  const overrides = new Map();   // "tableId:key" -> force-decoded value
  const constantsStage = { rounds: 0, decoded: 0, requests: 0 };
  // patch-budget escalation ladder: rung 0 is the instrument's adaptive
  // default (proven per payload scale), then widening overrides. A trap loop
  // cut by the budget produces a run with NO observable progress (no protos,
  // no stall dump, no chunks -- the dark loop spins unpatched AND unwatched).
  const PATCH_LADDER = [null, 300000, 1200000];
  let patchLevel = 0;
  // ---- stage 2.5: quiet capture-first run ------------------------------------
  // The loader family (v15.x Family A) decodes its string tables and
  // loadstrings the program-VM chunk during boot. Quiet (<1s real work) that
  // boot is trivial; under dispatch instrumentation it costs hundreds of
  // thousands of watchdog ticks and can outrun the run budget before the VM
  // chunk ever loads -- and the payload VM itself then runs UNPATCHED (nothing
  // substituted its loadstring target) and vanishes into an unobservable loop
  // (measured: sample_v152_3 froze at n=360973 twice, stdout silent, killed
  // externally). Running the payload UNPATCHED first harvests the byte-exact
  // VM chunk via the harness's loadstring intercept; the main loop then
  // substitutes the INSTRUMENTED chunk on every rerun, so the program VM runs
  // watched from its first dispatch.
  // NOTE: a quiet (unpatched) run never self-terminates -- the budget timecheck
  // fires from spin patches only -- so the backstop timeout IS the budget. The
  // capture lands in the first ~1s; 20s covers slow machines.
  const quiet = runHarness({ source: src, cfg: { time_budget: 25, executor: o.executor || 'Wave', compliance: true, devirt: true }, chunks: {}, mark: 'RUN0', workDir, outPath: path.join(workDir, 'out0.bin'), timeoutMs: 20000 });
  report.stages.run0 = summarize(quiet);
  if (quiet.chunks.length) report.warnings.push(`quiet capture-first run: ${quiet.chunks.length} chunk(s) harvested (total ${quiet.chunks.reduce((a, c) => a + c.source.length, 0)} bytes)`);
  else if (!quiet.done) report.warnings.push(`quiet capture-first run harvested no chunks (done=${Boolean(quiet.done)}, runerr=${quiet.runerr || 'none'})`);
  for (const c of quiet.chunks) {
    if (!chunkRaw[c.key] && !c.source.includes('Qh.s=')) {
      chunkRaw[c.key] = c.source;
      try {
        const ci = instrument(c.source, profile || { dispatch: { whileTrue: true, repeatFalse: true } }, { tag: 'chunk:' + c.key });
        chunks[c.key] = ci.ok ? ci.patched : c.source;
        report.warnings.push(`chunk harvested (quiet): ${c.key} (${c.source.length} bytes, dispatchers=${ci.dispatchers.length})`);
      } catch (e) {
        chunks[c.key] = c.source;
        report.warnings.push(`chunk instrument failed (quiet): ${c.key}: ${e.message}`);
      }
    }
  }
  // ---- stage 2.6: deferred-entry replay source --------------------------------
  // If the quiet run recorded the VM chunk's first-call arguments (the loader's
  // serialized program data), later runs bootstrap the INSTRUMENTED chunk
  // directly with the replayed buffer: the loader and its expensive instrumented
  // decode are bypassed entirely and the VM is watched from dispatch 0.
  let replaySource = null;
  let replayKey = null;
  if (quiet.replay && quiet.replay.key && chunkRaw[quiet.replay.key]) {
    const argList = (quiet.replay.args && Array.isArray(quiet.replay.args.args)) ? quiet.replay.args.args : null;
    if (argList) {
      const bufArg = argList.find(a => a && a.t === 'buffer' && a.hex && a.len > 512) || null;
      if (bufArg) {
        const instChunk = chunks[quiet.replay.key] || chunkRaw[quiet.replay.key];
        if (instChunk) {
          replayKey = quiet.replay.key;
          replaySource = '-- deferred-entry replay: instrumented VM chunk bootstrapped directly\n'
            + '-- (loader decode bypassed; the serialized program data was captured\n'
            + `-- from the loader's first call on chunk ${replayKey})\n`
            + `local __VMHEX = ${JSON.stringify(bufArg.hex)}\n`
            + 'local __VMBIN = (__VMHEX:gsub("(..)", function(c) return string.char(tonumber(c, 16)) end))\n'
            + 'local __VMBUF = buffer.fromstring(__VMBIN)\n'
            + `local __VMCHUNK = loadstring(${longBracket(instChunk)}, "=vmchunk")\n`
            + 'if not __VMCHUNK then error("replay: VM chunk failed to compile", 0) end\n'
            + 'return __VMCHUNK(__VMBUF)\n';
          report.warnings.push(`deferred-entry replay armed: chunk ${replayKey} instrumented + program buffer replayed (${bufArg.len} bytes${bufArg.trunc ? `, TRUNCATED by ${bufArg.trunc}` : ''})`);
        }
      }
    }
  }
  try {
    for (let run = 1; run <= o.maxRuns; run++) {
      const useDeep = deepTrapRun;
      const cfg = {
        // Oracle rounds only need the VM boot (captures register early); the
        // payload's program phase burns the full budget for nothing there
        // (measured: fetched3 = 30s wasted per round). Short payload phase for
        // oracle rounds; the decoders get their own force_budget in the harness.
        time_budget: useDeep ? Math.min(o.timeBudget, 15) : (forceReqs.length ? Math.min(o.timeBudget, 10) : (run === 1 && !replaySource ? Math.max(o.timeBudget, 120) : o.timeBudget)),
        state_cap: run === 1 && !replaySource ? 20000 : nil2undef(),
        spin: 24,
        spin_stall: useDeep ? Math.min(o.spinStall, 20000) : o.spinStall,
        skip_pids: [...trapPids].join(','),
        force_req: forceReqs.map(r => r.req).join(';'),
        executor: o.executor || 'Wave',
        probe_trace: Boolean(o.debug && useDeep),
      };
      const runSource = replaySource && !useDeep ? replaySource
        : useDeep ? (deepInst && deepInst.ok ? deepInst.patched : (inst.ok ? inst.patched : src))
        : (run === 1 && progInst.ok ? progInst.patched : (inst.ok ? inst.patched : src));
      last = runHarness({ source: runSource, cfg, chunks, mark: `RUN${run}`, workDir, outPath: path.join(workDir, `out${run}.bin`), timeoutMs: (o.timeBudget + 30) * 1000 });
      report.stages[`run${run}`] = summarize(last);

      // dark-run escalation: the run was killed EXTERNALLY (no self-termination
      // protocol line: no stall, no done, no return, no error) after making
      // observable progress. That shape = the payload entered an UNPATCHED loop
      // (dispatch pattern the instrument did not cover) -- the watchdog can only
      // fire from patch sites, so the process hangs until the runner timeout.
      // Widening the patch budget patches more loop shapes and reruns.
      if (!useDeep && last.killed && !last.stall && !last.done && !last.ret && !last.runerr
        && (last.protos || last.chunks.length || last.stmts > 0)
        && patchLevel < PATCH_LADDER.length - 1) {
        patchLevel += 1;
        const budget = PATCH_LADDER[patchLevel];
        const baseDispatch = (profile && profile.dispatch) || { whileTrue: true, repeatFalse: true };
        const widerProfile = { ...(profile || { dispatch: baseDispatch }), dispatch: budget === null ? baseDispatch : { ...baseDispatch, patchBudget: budget } };
        try {
          const inst2 = instrument(src, widerProfile, { tag: 'main' });
          if (inst2.ok) {
            inst = inst2;
            report.warnings.push(`dark run (external kill after progress): patch budget escalated to ${budget === null ? 'auto' : budget} dispatch sites, rerunning`);
            continue;
          }
        } catch (e) { report.errors.push(`dark escalation: ${e.message}`); }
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
        // arm/continue the constant oracle (r:<seq>,<field>,<keys> requests
        // execute Luraph's own lazy decoders inside the sandbox). Multi-round:
        // each answered round materializes slots and the refreshed dump exposes
        // deeper lazy tables; rounds continue until no unanswered request
        // remains (measured: fetched3 armed 400, round 1 answered, round 2+ empty).
        const answeredCalls = (() => { try { return last.force ? (JSON.parse(last.force).calls || 0) : 0; } catch { return 0; } })();
        if (!answeredCalls) {
          const all = buildForceRequests(protosJson);
          const fresh = all.filter(r => !answeredReqs.has(r.req));
          if (fresh.length) {
            forceReqs = fresh;
            constantsStage.requests = all.length;
            report.warnings.push(`constant oracle ${constantsStage.rounds === 0 ? 'armed' : 're-armed'} with ${fresh.length} unanswered force requests (of ${all.length})`);
            continue; // rerun with the oracle
          }
        }
      }
      // oracle results: map FORCE results back to table:key overrides
      if (last.force && forceReqs.length) {
        const { decoded: applied, answered } = applyForceResults(last.force, forceReqs, overrides);
        for (const rq of answered) answeredReqs.add(rq);
        constantsStage.rounds++;
        constantsStage.decoded += applied;
        if (applied) report.warnings.push(`constant oracle round ${constantsStage.rounds}: decoded ${applied}/${forceReqs.length} slots (total ${constantsStage.decoded})`);
        // continue rounds from the refreshed dump (post-decode captures)
        const all = buildForceRequests(protosJson);
        const fresh = all.filter(r => !answeredReqs.has(r.req));
        if (fresh.length && constantsStage.rounds < 6) {
          forceReqs = fresh;
          continue;
        }
        forceReqs = [];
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
        if (!chunkRaw[c.key] && !c.source.includes('Qh.s=')) {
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
      // diagnostic run (once) to attribute the silent stall, else stop
      if (!last.chunks.length && !last.stmts && !(last.triggers && last.triggers.length) && !last.protos && !last.ret) {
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
      if (!last.chunks.length && !forceReqs.length) break;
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
  report.stages.constants = constantsStage;

  // ---- stage 5: devirtualization (Best-of-N over the knob matrix) ------------
  let output = null;
  let mode = 'trace';
  if (o.devirt && protosJson && inst.ok) {
    try {
      const dump = loadDump(protosJson, overrides);
      // Parse the ORIGINAL source, not the instrumented one: instrumentation
      // can inflate the text 50x (spin patches), the hooks are irrelevant to
      // the VM closures, and the original AST keeps maker-tag offsets aligned.
      // With a deferred-entry replay the VM lives in the harvested CHUNK, not
      // in main -- parse the raw chunk so the lifter sees the VM closures.
      const ast = parse(replayKey ? chunkRaw[replayKey] : src, workDir);
      if (ast.json && dump.ok) {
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
          let ir = [], states = 0, unresolved = 0;
          const unresolvedList = [];
          let prefixStatements = 0;
          const claimedSites = new Set();
          for (const vm of closures) {
            // PREFERRED: trace-grounded executed-prefix lift (concrete states
            // from the q-snapshots). The symbolic-graph walk expands the whole
            // dispatch tree (the interpreter's own shadow); the executed prefix
            // is the program. Fall back to the graph walk when the dump has no
            // usable snapshot trace.
            const pre = program.liftExecutedPrefix(vm, { maxSteps: 20000, timeBudgetMs: knobs.iters ? 40000 : 30000, claimed: claimedSites });
            if (pre.ir.length >= 2 && pre.site !== null && pre.site !== undefined) {
              claimedSites.add(pre.site);
              for (const s of pre.ir) ir.push(s);
              states += pre.states;
              unresolved += pre.unresolved;
              for (const u of pre.unresolvedList.slice(0, 4)) unresolvedList.push(u);
              prefixStatements += pre.ir.length;
              continue;
            }
            // When trace mode is active (at least one closure lifted its
            // executed prefix), closures WITHOUT a snapshot trace contribute
            // NOTHING: their graph walk expands the interpreter's dispatch
            // shadow (measured: 13 trace-less closures flooded 6000+ symbolic
            // IR statements and the gate rejected the whole output).
            if (prefixStatements === 0) {
              const caps = buildCaptures(dump, ast.json, vm);
              const lifted = program.liftClosure(vm, { args: [], captures: caps }, { iters: knobs.iters, timeBudgetMs: Math.max(10000, 60000 / Math.max(1, closures.length)) });
              // NOTE: lifted.ir can reach 6-digit lengths (the VM dispatch closure's
              // state walk); a spread push overflows the JS arg limit -> RangeError
              // 'Maximum call stack size exceeded' (measured on the v152_3 replay:
              // closure 8 emitted 275,862 IR statements). Push in chunks.
              for (let si = 0; si < lifted.ir.length; si++) ir.push(lifted.ir[si]);
              states += lifted.states;
              unresolved += lifted.unresolved;
              for (const u of lifted.unresolvedList.slice(0, 4)) unresolvedList.push(u);
            }
          }
          // score: recovered statements first, then fewer unresolved regions
          const score = ir.length * 2 - unresolved * 10;
          const cand = { knobs, vmClosures: closures.length, ir, states, unresolved, unresolvedList, score, prefixStatements };
          if (!best || cand.score > best.score) best = cand;
        }
        report.stages.devirt = {
          vmClosures: best.vmClosures,
          executedPrefixStatements: best.prefixStatements || 0,
          liftedStates: best.states,
          irStatements: best.ir.length,
          realStatements: best.ir.filter(s => s && (s.op === 'Set' || s.op === 'Call' || s.op === 'Return')).length,
          unresolved: best.unresolved,
          unresolvedList: best.unresolvedList.slice(0, 20),
          bestOfN: o.bestOfN > 1 ? { candidates: knobMatrix.length, winner: best.knobs } : null,
        };
        if (best.ir.length > 0) {
          output = renderLifted(best.ir, report, o);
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
    const cc = spawnSync(path.join(__dirname, '..', '..', 'bin', process.platform === 'win32' ? 'luau-compile.exe' : 'luau-compile'), ['--binary', cp], { timeout: 60000 });
    compileOk = cc.status === 0;
    if (!compileOk) report.warnings.push(`compile check failed: ${(cc.stderr || '').toString('latin1').slice(0, 300)}`);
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
        // BREADTH-FIRST small keys: the VM's handler/constant lookups use small
        // indices ([4],[6],[90]...) -- 32 keys per table blew the 400-request cap
        // depth-first, leaving the hot handler slots unmaterialized (measured:
        // 'call c[4][c[6]](...)' unresolved chains). Keys 1..8 per table first.
        for (let k = 1; k <= 8; k++) reqs.push({ req: `r:${seq},${field}${path},${k}`, tableId: t.id, key: String(k) });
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
    return reqs.slice(0, 1500);
  } catch { return []; }
}

// Map FORCE results (index-aligned with the request list) onto overrides.
// Returns { decoded, answered } -- answered lists the request strings whose
// slot actually decoded; errored slots stay UNANSWERED so the next oracle
// round retries them (measured: fetched3 rounds 128+112+32, 96 slots errored
// in round 3 and were never retried when everything was marked answered).
function applyForceResults(forceJson, reqs, overrides) {
  const answered = [];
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
          // key form must match the lifter's lookup: numeric keys plain,
          // string keys with the s: prefix (buildForceRequests encodes the
          // original key form in the request's last segment)
          const seg = reqs[i].req.split(',').pop();
          const keyPart = seg.startsWith('s:') ? `s:${reqs[i].key}` : reqs[i].key;
          overrides.set(`${reqs[i].tableId}:${keyPart}`, v);
          answered.push(reqs[i].req);
          decoded++;
        }
      } catch { /* keep other slots */ }
    }
  } catch { /* malformed force line */ }
  return { decoded, answered };
}

function nil2undef() { return undefined; }

function summarize(run) {
  if (!run) return null;
  return {
    exitCode: run.exitCode, killed: run.killed, stmts: run.stmts,
    chunks: run.chunks.length, triggers: run.triggers.length,
    unscrambled: run.unscrambled, runerr: run.runerr, runtb: run.runtb,
    stall: run.stall || null, stalltb: run.stalltb || null,
    fails: run.fails, payloadOut: run.payloadOut.slice(0, 20),
    protos: run.protos ? run.protos.length : null,
    force: run.force ? run.force.length : null,
    replay: run.replay && run.replay.key ? run.replay.key : null,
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

function renderLifted(ir, report, o) {
  try {
    const stmts = [];
    for (const s of ir) {
      if (!s || typeof s !== 'object') continue;
      // real statements pass through to the backend emitter unchanged
      if (s.op === 'Set' || s.op === 'Call' || s.op === 'Return' || s.op === 'Unresolved') {
        stmts.push(s);
      } else if (s.op === 'GenericFor') {
        stmts.push({ op: 'Unresolved', text: 'generic-for iteration (unresolved)', guard: false });
      } else if (s.op === 'SetIndex') {
        stmts.push({ op: 'Unresolved', text: `set index ${s.key} (symbolic)`, guard: false });
      } else {
        stmts.push({ op: 'Unresolved', text: JSON.stringify(s).slice(0, 120), guard: false });
      }
    }
    if (!stmts.length) return null;
    const header = '-- Devirtualized by Luraph-Deob (experimental lifter)\n';
    const body = backend.renderProgram(stmts);
    return header + body + '\n';
  } catch (e) {
    report.warnings.push(`render: ${e.message}`);
    return null;
  }
}

// Tidied behavior trace: real executed API interactions with proto attribution.
function renderTrace(run) {
  if (!run) return '-- no trace captured\n';
  const lines = [];
  lines.push('-- Behavior trace recovered by Luraph-Deob');
  lines.push('-- (devirtualization did not complete for this sample; below is the');
  lines.push('--  sandboxed execution trace: every Roblox API interaction, in order)');
  lines.push('--');
  if (run.runerr) lines.push(`-- script error: ${run.runerr}`);
  if (run.ret) lines.push(`-- returns: ${run.ret}`);
  if (run.unscrambled) lines.push(`-- LPH_CRASH proto scrambles restored: ${run.unscrambled}`);
  if (run.triggers && run.triggers.length) lines.push(`-- anti-tamper traps attributed to pids: ${run.triggers.join(', ')}`);
  lines.push('');
  const trace = (run.trace || '').split('\n').filter(Boolean);
  lines.push(...trace.map(t => {
    const m = /^--@\d+ ([^|]*)\|(.*)$/.exec(t);
    if (m) return `-- [pid ${m[1].trim() || '?'}] ${m[2]}`;
    return t;
  }));
  if (run.strings && run.strings.length) {
    lines.push('');
    lines.push('-- recovered strings:');
    for (const s of run.strings.slice(0, 200)) lines.push(`-- "${s}"`);
  }
  if (run.urls && run.urls.length) {
    lines.push('');
    lines.push('-- http requests:');
    for (const u of run.urls) lines.push(`-- ${u}`);
  }
  if (run.remotes && run.remotes.length) {
    lines.push('');
    lines.push('-- remote calls:');
    for (const r of run.remotes) lines.push(`-- ${r}`);
  }
  return lines.join('\n') + '\n';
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
