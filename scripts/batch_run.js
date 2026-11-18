#!/usr/bin/env node
'use strict';
// Resumable per-sample batch driver. Runs deobfuscateFile on each sample,
// appends one JSON line per sample to results/matrix.jsonl (status matrix).
// usage: node batch_run.js <sample1> [sample2 ...] [--tb N] [--runs N] [--tag TAG]
const fs = require('fs');
const path = require('path');
const LP = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';
const { deobfuscateFile } = require(LP + '/src/core/pipeline.js');

const args = process.argv.slice(2);
let tb = 45, runs = 6, tag = '';
const samples = [];
for (let i = 0; i < args.length; i++) {
  if (args[i] === '--tb') tb = parseInt(args[++i], 10);
  else if (args[i] === '--runs') runs = parseInt(args[++i], 10);
  else if (args[i] === '--tag') tag = args[++i];
  else samples.push(args[i]);
}

const OUT = '/home/z/my-project/Charlie-Deobfuscation/results/matrix.jsonl';
fs.mkdirSync(path.dirname(OUT), { recursive: true });

for (const sample of samples) {
  const name = path.basename(sample);
  const workDir = '/home/z/my-project/Charlie-Deobfuscation/results/work_' + name.replace(/\W+/g, '_');
  fs.rmSync(workDir, { recursive: true, force: true });
  fs.mkdirSync(workDir, { recursive: true });
  const t0 = Date.now();
  const rec = { sample: name, tag, tb, runs, t0: new Date().toISOString() };
  try {
    const { report, mode, output, protosJson } = deobfuscateFile(sample, {
      devirt: true, debug: false, timeBudget: tb, maxRuns: runs, workDir,
    });
    rec.mode = mode;
    rec.took = ((Date.now() - t0) / 1000).toFixed(1);
    rec.warnings = (report.warnings || []).map(w => String(w).slice(0, 200));
    rec.errors = (report.errors || []).map(e => String(e).slice(0, 200));
    if (protosJson) fs.writeFileSync(path.join(workDir, 'protos.json'), protosJson);
    if (report.stages) {
      const s = report.stages;
      rec.compileOk = !!(s.compile && s.compile.ok);
      if (s.devirt) {
        rec.devirt = {
          irStatements: s.devirt.irStatements,
          real: s.devirt.realStatements,
          concretePct: s.devirt.concretePct !== undefined ? s.devirt.concretePct : null,
          states: s.devirt.states !== undefined ? s.devirt.states : null,
          closures: s.devirt.closures !== undefined ? s.devirt.closures : null,
        };
      }
      if (s.behavior) rec.behavior = { equivalent: s.behavior.equivalent, sigOk: !!s.behavior.signatureOk };
      if (s.trace) rec.traceCalls = s.trace.calls !== undefined ? s.trace.calls : null;
    }
    if (output) {
      const outPath = path.join('/home/z/my-project/Charlie-Deobfuscation/results', 'out_' + name.replace(/\.lua$/, '') + '.luau');
      fs.writeFileSync(outPath, output);
      rec.outputFile = outPath;
      rec.outBytes = output.length;
    }
    // status classification (same rule as the regression suite)
    if (output) {
      const eq = rec.behavior ? rec.behavior.equivalent : null;
      if (rec.compileOk && (eq === true || eq === null || eq === undefined)) rec.status = 'pass';
      else if (rec.compileOk) rec.status = 'soft-fail';
      else rec.status = 'fail';
    } else rec.status = 'trace-only';
  } catch (e) {
    rec.mode = 'error';
    rec.error = String(e.message).slice(0, 300);
    rec.took = ((Date.now() - t0) / 1000).toFixed(1);
    rec.status = 'fail';
  }
  fs.appendFileSync(OUT, JSON.stringify(rec) + '\n');
  console.log(`[${rec.status.toUpperCase().padEnd(10)}] ${name} mode=${rec.mode} ${rec.took}s ir=${rec.devirt ? rec.devirt.irStatements + ' real=' + rec.devirt.real : '-'}`);
}
