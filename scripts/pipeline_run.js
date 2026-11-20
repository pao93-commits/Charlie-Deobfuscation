'use strict';
// pipeline_run.js -- run the full devirt pipeline on one sample with custom
// budget + preset executor globals. Writes ir.json/protos.json/output to workDir.
// usage: node scripts/pipeline_run.js <sampleKey> [--tb N] [--runs N] [--preset "K=V;..."]
const path = require('path');
const fs = require('fs');
const LP = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';
const RES = '/home/z/my-project/Charlie-Deobfuscation/results';
const { deobfuscateFile } = require(LP + '/src/core/pipeline.js');

const SAMPLES = {
  v150_son: 'samples/v15_0/sample_v150_son.lua',
  v150_dispatch: 'samples/v15_0/sample_v150_dispatch.lua',
  v147: 'samples/v14_7/sample_v147_a.lua',
  v148: 'samples/v14_8/sample_v148_a.lua',
  v149: 'samples/v14_9/sample_v149_a.lua',
  v152_1: 'samples/v15_2/sample_v152_1.lua',
  v152_2: 'samples/v15_2/sample_v152_2.lua',
  v152_4: 'samples/v15_2/sample_v152_4.lua',
  v152_5: 'samples/v15_2/sample_v152_5.lua',
  v152_6: 'samples/v15_2/sample_v152_6.lua',
};

const args = process.argv.slice(2);
const key = args[0];
let tb = 400, runs = 2, preset = 'SCRIPT_KEY=PROBEKEY';
for (let i = 1; i < args.length; i++) {
  if (args[i] === '--tb') tb = parseInt(args[++i], 10);
  else if (args[i] === '--runs') runs = parseInt(args[++i], 10);
  else if (args[i] === '--preset') preset = args[++i];
  else if (args[i] === '--no-preset') preset = '';
}
if (!SAMPLES[key]) { console.error('unknown key'); process.exit(1); }

const workDir = path.join(RES, 'pipe_' + key);
fs.rmSync(workDir, { recursive: true, force: true });
fs.mkdirSync(workDir, { recursive: true });
const t0 = Date.now();
try {
  const { report, mode, output, protosJson } = deobfuscateFile(path.join(LP, SAMPLES[key]), {
    devirt: true, debug: false, timeBudget: tb, maxRuns: runs, workDir,
    presetGlobals: preset || undefined,
  });
  console.log(`[${key}] mode=${mode} took=${((Date.now() - t0) / 1000).toFixed(1)}s`);
  console.log('warnings:', (report.warnings || []).map(w => String(w).slice(0, 150)));
  console.log('errors:', (report.errors || []).map(e => String(e).slice(0, 150)));
  if (protosJson) fs.writeFileSync(path.join(workDir, 'protos.json'), protosJson);
  if (report.stages) {
    for (const [k, v] of Object.entries(report.stages)) console.log(`  stage ${k}: ${JSON.stringify(v).slice(0, 220)}`);
  }
  if (output) {
    const outPath = path.join(workDir, 'output.luau');
    fs.writeFileSync(outPath, output);
    console.log(`output: ${outPath} (${output.length}B)`);
    console.log(output.split('\n').slice(0, 25).join('\n'));
  } else console.log('no output');
} catch (e) {
  console.error('pipeline error:', e.message);
}
