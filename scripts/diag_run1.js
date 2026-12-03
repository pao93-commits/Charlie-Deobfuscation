#!/usr/bin/env node
'use strict';
// diag_run1.js -- replicate pipeline run1 for a sample and dump the RAW
// harness protocol stream so the spin-phase dynamics are visible (does pidn
// grow? does the site move? is the stall a legit-decode false positive or a
// real tamper spin?).
const fs = require('fs');
const path = require('path');
const { spawnSync } = require('child_process');
const { buildHarness, luauPath } = require('/home/z/my-project/luraph-deob-restored/src/core/runner.js');
const { instrument } = require('/home/z/my-project/luraph-deob-restored/src/core/instrument.js');

const src = fs.readFileSync(process.argv[2], 'latin1');

const profile = { dispatch: { whileTrue: true, repeatFalse: true } };
let inst = { ok: false, patched: src };
try { inst = instrument(src, profile, { tag: 'main' }); } catch (e) { console.error('instrument fail', e.message); }
const runSource = inst.ok ? inst.patched : src;
console.error('instrument ok=', inst.ok, 'patched len=', runSource.length);

const cfg = { time_budget: 270, spin: 24, spin_stall: 200000, executor: 'Wave', compliance: true, devirt: true };
const workDir = fs.mkdtempSync('/tmp/lphdiag-');
const harness = buildHarness({ source: runSource, cfg, chunks: {}, mark: 'DIAG', mode: 'run' });
const hpath = path.join(workDir, 'harness_DIAG.luau');
fs.writeFileSync(hpath, harness, 'latin1');
const outPath = path.join(workDir, 'diag.bin');
const res = spawnSync(luauPath(), [hpath], { cwd: workDir, env: { ...process.env, LPH_DEOB_OUT: outPath }, timeout: 300000, maxBuffer: 1024 * 1024 * 1024 });
const out = res.stdout ? res.stdout.toString('latin1') : '';
fs.writeFileSync(process.argv[3] || '/tmp/devirt/diag_raw.txt', out.replace(/\0/g, '\n'), 'latin1');
// dynamics: parse HB lines
const hbs = out.split('\0').filter(l => l.includes('-HB '));
console.error('exit', res.status, 'killed', Boolean(res.signal), 'stdout bytes', out.length, 'HB lines', hbs.length);
const pick = [];
if (hbs.length > 40) { pick.push(...hbs.slice(0, 10), '...', ...hbs.slice(-30)); } else { pick.push(...hbs); }
for (const l of pick) console.log(l.trim().slice(0, 220));
const stall = out.split('\0').filter(l => l.includes('-STALL') || l.includes('-FAIL') || l.includes('-DONE') || l.includes('-PROTOS'));
for (const l of stall.slice(0, 6)) console.log('KEY:', l.trim().slice(0, 300));
console.error('workDir', workDir);
