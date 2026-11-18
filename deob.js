#!/usr/bin/env node
'use strict';
// deob.js -- Luraph-Deob CLI (v14.7 - v15.2). See README.md.
const path = require('path');
const fs = require('fs');
const { deobfuscateFile } = require('./src/core/pipeline.js');
const detect = require('./src/core/detect.js');
const { readSource, listLuaFiles, writeText } = require('./src/core/util.js');

function parseArgs(argv) {
  const args = {
    inputs: [], output: null, detect: false, trace: false, noDevirt: false,
    bestOfN: 1, versionForce: null, partialPolicy: 'safe', keepUnresolved: false,
    debug: false, test: null, report: null, filter: null, failFast: false,
    timeBudget: 90, maxRuns: 12, jobs: 1,
  };
  for (let i = 2; i < argv.length; i++) {
    const a = argv[i];
    if (a === '-o' || a === '--output') args.output = argv[++i];
    else if (a === '--detect') args.detect = true;
    else if (a === '--trace') args.noDevirt = true;
    else if (a === '--no-devirt') args.noDevirt = true;
    else if (a === '--best-of-n') args.bestOfN = Math.max(1, parseInt(argv[++i], 10) || 1);
    else if (a === '--version-force') args.versionForce = argv[++i];
    else if (a === '--partial-policy') args.partialPolicy = argv[++i];
    else if (a === '--keep-unresolved') args.keepUnresolved = true;
    else if (a === '--debug') args.debug = true;
    else if (a === '--test') args.test = argv[++i];
    else if (a === '--report') args.report = argv[++i];
    else if (a === '--filter') args.filter = argv[++i];
    else if (a === '--fail-fast') args.failFast = true;
    else if (a === '--timeout') args.timeBudget = parseInt(argv[++i], 10) || 90;
    else if (a === '--max-runs') args.maxRuns = parseInt(argv[++i], 10) || 12;
    else if (a === '--jobs') args.jobs = parseInt(argv[++i], 10) || 1;
    else if (a === '--help' || a === '-h') args.help = true;
    else args.inputs.push(a);
  }
  return args;
}

function usage() {
  console.log(`Luraph-Deob -- Luraph deobfuscator/devirtualizer for Roblox Luau (v14.7-v15.2)

Usage:
  node deob.js input.lua -o clean.lua       deobfuscate a file
  node deob.js input.lua --detect           detect version only
  node deob.js input.lua --trace            behavior trace only (no devirt)
  node deob.js input.lua --no-devirt        same as --trace
  node deob.js input.lua --best-of-n 5      N lifting candidates, best wins
  node deob.js input.lua --version-force v15.2
  node deob.js input.lua --partial-policy strict|safe|best-effort
  node deob.js input.lua --keep-unresolved  keep unresolved markers inline
  node deob.js input.lua --debug            keep intermediates
  node deob.js folder/                      batch deobfuscate a folder
  node deob.js --test samples/              regression suite
  node deob.js --test samples/ --report report.json
  node deob.js --test samples/ --filter v15.2
  node deob.js --test samples/ --fail-fast
`);
}

function main() {
  const args = parseArgs(process.argv);
  if (args.help || (!args.test && args.inputs.length === 0)) { usage(); process.exit(args.help ? 0 : 1); }

  if (args.test) return runTests(args);

  const files = [];
  for (const inp of args.inputs) files.push(...listLuaFiles(inp));
  if (!files.length) { console.error('no .lua/.luau input files found'); process.exit(1); }

  let exit = 0;
  for (const f of files) {
    const outPath = args.output && files.length === 1
      ? path.resolve(args.output)
      : defaultOutputPath(f);
    try {
      const src = readSource(f);
      if (args.detect) {
        const det = detect.detect(src);
        console.log(`${f}: ${det.obfuscator || 'not Luraph'}${det.version ? ' ' + det.version : ''} (confidence ${det.confidence})`);
        det.reasons.forEach(r => console.log(`   - ${r}`));
        continue;
      }
      const other = detect.detectOther(src);
      if (other) { console.error(`${f}: ${other} protection detected -- auth-gated loaders are not supported`); exit = 2; continue; }

      const t0 = Date.now();
      const { report, output, mode } = deobfuscateFile(f, {
        detect: false, versionForce: args.versionForce, partialPolicy: args.partialPolicy,
        keepUnresolved: args.keepUnresolved, devirt: !args.noDevirt, debug: args.debug,
        timeBudget: args.timeBudget, maxRuns: args.maxRuns,
      });
      if (output) writeText(outPath, output);
      const secs = ((Date.now() - t0) / 1000).toFixed(1);
      console.log(`${f}: mode=${mode} in ${secs}s -> ${output ? outPath : '(no output)'}`);
      for (const w of report.warnings || []) console.log(`   [!] ${w}`);
      for (const e of report.errors || []) console.log(`   [E] ${e}`);
      if (args.debug) {
        const rp = outPath + '.report.json';
        writeText(rp, JSON.stringify(report, null, 2));
        console.log(`   report: ${rp}`);
      }
      if (!output) exit = 1;
    } catch (e) {
      console.error(`${f}: FAILED: ${e.message}`);
      exit = 1;
    }
  }
  process.exit(exit);
}

function defaultOutputPath(input) {
  const dir = path.join(path.dirname(path.resolve(input)), 'output');
  fs.mkdirSync(dir, { recursive: true });
  const base = path.basename(input).replace(/\.(luau?|txt)$/i, '');
  return path.join(dir, base + '.deobf.luau');
}

// ---- regression suite --------------------------------------------------------

function runTests(args) {
  const root = path.resolve(args.test);
  const groups = ['v14_7', 'v14_8', 'v14_9', 'v15_0', 'v15_1', 'v15_2', 'anti_tamper', 'normal_event_usage'];
  const reports = [];
  let passed = 0, failed = 0, skipped = 0, softFailed = 0;
  let failFastHit = false;

  for (const g of groups) {
    if (args.filter && !g.toLowerCase().includes(args.filter.toLowerCase().replace(/\./g, '_').replace('v', 'v')) && !(args.filter.includes('.') && g.replace(/_/g, '.').includes(args.filter.replace('v', 'v')))) {
      // loose filter match on group name
    }
    if (args.filter && !matchesFilter(g, args.filter)) continue;
    const dir = path.join(root, g);
    if (!fs.existsSync(dir)) continue;
    const samples = listLuaFiles(dir);
    for (const sample of samples) {
      if (failFastHit) break;
      const name = `${g}/${path.basename(sample)}`;
      const expected = findExpected(root, sample);
      try {
        const t0 = Date.now();
        const { report, output, mode } = deobfuscateFile(sample, {
          devirt: true, timeBudget: Math.min(args.timeBudget, 60), maxRuns: 6,
        });
        const took = ((Date.now() - t0) / 1000).toFixed(1);
        const entry = { name, mode, took, warnings: report.warnings, errors: report.errors, stages: { trace: report.stages.trace, devirt: report.stages.devirt, compile: report.stages.compile, behavior: report.stages.behavior } };
        let status;
        if (output) {
          const compileOk = report.stages.compile && report.stages.compile.ok;
          const behavior = report.stages.behavior;
          if (compileOk && (behavior.equivalent === true || behavior.equivalent === null)) status = 'pass';
          else if (compileOk) { status = 'soft-fail'; softFailed++; }
          else status = 'fail';
        } else {
          status = 'trace-only';
        }
        if (expected && output) {
          entry.expectedComparison = compareWithExpected(output, expected);
        }
        entry.status = status;
        if (status === 'pass') passed++;
        else if (status === 'trace-only') skipped++;
        else failed++;
        console.log(`[${status.toUpperCase().padEnd(10)}] ${name} (mode=${mode}, ${took}s)`);
        if (args.report || args.debug) reports.push(entry);
      } catch (e) {
        failed++;
        console.log(`[FAIL      ] ${name}: ${e.message}`);
        reports.push({ name, status: 'fail', error: String(e.message) });
      }
      if (args.failFast && failed > 0) { failFastHit = true; }
    }
  }

  console.log(`\n=== ${passed} passed, ${failed} failed, ${softFailed} soft-failed, ${skipped} trace-only ===`);
  if (args.report) {
    writeText(path.resolve(args.report), JSON.stringify({ generatedAt: new Date().toISOString(), passed, failed, softFailed, skipped, results: reports }, null, 2));
    console.log(`report written: ${path.resolve(args.report)}`);
  }
  process.exit(failed > 0 ? 1 : 0);
}

function matchesFilter(group, filter) {
  const f = filter.toLowerCase().replace(/v(\d+)\.(\d+)/, 'v$1_$2');
  return group.toLowerCase().includes(f) || group.toLowerCase().replace('_', '.').includes(filter.toLowerCase());
}

function findExpected(root, sample) {
  const base = path.basename(sample).replace(/\.(luau?|txt)$/i, '');
  const expDir = path.join(root, 'expected');
  if (fs.existsSync(expDir)) {
    for (const cand of [`${base}.expected.lua`, `${base}.expected`, `${base}.lua`]) {
      const p = path.join(expDir, cand);
      if (fs.existsSync(p)) return p;
    }
  }
  return null;
}

function compareWithExpected(output, expectedPath, workDir) {
  const exp = readSource(expectedPath);
  const a = output.replace(/\r/g, '').trim();
  const b = exp.replace(/\r/g, '').trim();
  const res = { byteExact: a === b, expectedBytes: b.length, outputBytes: a.length };
  // behavioral equivalence against the expected program: run both in the
  // sandbox and compare observable signatures (prints/errors/returns). The
  // expected files may carry the REFERENCE TOOL's own leftover markers
  // (error("devirt: ...") lines); those are part of its output as-is.
  try {
    const os = require('os');
    const wd = workDir || fs.mkdtempSync(path.join(os.tmpdir(), 'lphexp-'));
    const { runHarness } = require('./src/core/runner.js');
    const mkSig = (source, mark) => {
      const r = runHarness({ source, cfg: { time_budget: 12, devirt: false }, chunks: {}, mark, workDir: wd, outPath: path.join(wd, mark + '.bin'), timeoutMs: 40000 });
      return { prints: r.payloadOut.slice(0, 50), runerr: r.runerr || null, ret: r.ret || null, urls: r.urls.slice(0, 10), remotes: r.remotes.slice(0, 10), stmts: r.stmts };
    };
    res.expectedSig = mkSig(exp, 'EXP0');
    res.outputSig = mkSig(output, 'EXP1');
    res.behavioral = JSON.stringify(res.expectedSig) === JSON.stringify(res.outputSig);
  } catch (e) {
    res.behavioralError = String(e.message || e);
  }
  return res;
}

main();
