#!/usr/bin/env node
'use strict';
// Stage-visible single run of one sample: prints timestamps as stages complete.
const LP = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';
const { deobfuscateFile } = require(LP + '/src/core/pipeline.js');
const sample = process.argv[2];
const tb = parseInt(process.argv[3] || '15', 10);
const t0 = Date.now();
const tick = setInterval(() => require("fs").appendFileSync("/tmp/v152_4_trace.log", `  [${((Date.now() - t0) / 1000).toFixed(0)}s] alive\n`), 30000);
try {
  const { report, mode, output } = deobfuscateFile(sample, {
    devirt: true, debug: true, timeBudget: tb, maxRuns: parseInt(process.argv[4] || "3", 10),
    workDir: '/tmp/work_v152_4_dbg',
  });
  clearInterval(tick);
  console.log(`\nDONE mode=${mode} took=${((Date.now() - t0) / 1000).toFixed(1)}s`);
  for (const w of report.warnings || []) console.log('WARN:', String(w).slice(0, 200));
  for (const e of report.errors || []) console.log('ERR:', String(e).slice(0, 200));
  const st = report.stages || {};
  for (const k of Object.keys(st)) console.log('stage', k, JSON.stringify(st[k]).slice(0, 200));
} catch (e) {
  clearInterval(tick);
  console.log('EXCEPTION', e.message);
}
process.exit(0);
