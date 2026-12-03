#!/usr/bin/env node
'use strict';
// diag_replay.js -- build the deferred-entry replay source for a loader sample
// (quiet run -> chunk + buffer capture -> instrumented chunk + replay driver),
// run it directly and dump the raw protocol dynamics.
const fs = require('fs');
const path = require('path');
const { spawnSync } = require('child_process');
const { buildHarness, runHarness, luauPath, longBracket } = require('/home/z/my-project/luraph-deob-restored/src/core/runner.js');
const { instrument } = require('/home/z/my-project/luraph-deob-restored/src/core/instrument.js');

const src = fs.readFileSync(process.argv[2], 'latin1');
const profile = { dispatch: { whileTrue: true, repeatFalse: true } };

// 1. quiet capture
const quiet = runHarness({ source: src, cfg: { time_budget: 25, executor: 'Wave', compliance: true, devirt: true }, chunks: {}, mark: 'Q', workDir: fs.mkdtempSync('/tmp/lphrep-'), outPath: '/tmp/lphrep-q0.bin', timeoutMs: 20000 });
console.error('quiet: chunks', quiet.chunks.length, 'replay', quiet.replay ? `${quiet.replay.key} args=${JSON.stringify(quiet.replay.args && quiet.replay.args.args && quiet.replay.args.args.map(a => ({ t: a.t, len: a.len })))}` : 'none');
if (!quiet.replay || !quiet.chunks.length) { console.error('NO CAPTURE'); process.exit(1); }
const key = quiet.replay.key;
const raw = quiet.chunks.find(c => c.key === key);
if (!raw) { console.error('chunk missing for', key); process.exit(1); }
const ci = instrument(raw.source, profile, { tag: 'chunk:' + key });
console.error('chunk instrument ok=', ci.ok, 'dispatchers=', ci.dispatchers.length);
const instChunk = ci.ok ? ci.patched : raw.source;
const bufArg = quiet.replay.args.args.find(a => a.t === 'buffer' && a.hex && a.len > 512);
const replaySource = 'local __VMHEX = ' + JSON.stringify(bufArg.hex) + '\n'
  + 'local __VMBIN = (__VMHEX:gsub("(..)", function(c) return string.char(tonumber(c, 16)) end))\n'
  + 'local __VMBUF = buffer.fromstring(__VMBIN)\n'
  + 'local __VMCHUNK = loadstring(' + longBracket(instChunk) + ', "=vmchunk")\n'
  + 'if not __VMCHUNK then error("replay: VM chunk failed to compile", 0) end\n'
  + 'return __VMCHUNK(__VMBUF)\n';
fs.writeFileSync('/tmp/devirt/replay_source.luau', replaySource, 'latin1');

// 2. replay harness
const cfg = { time_budget: 30, spin: 24, spin_stall: 200000, executor: 'Wave', compliance: true, devirt: true };
const workDir = fs.mkdtempSync('/tmp/lphrep2-');
const harness = buildHarness({ source: replaySource, cfg, chunks: {}, mark: 'REP', mode: 'run' });
const hpath = path.join(workDir, 'harness_REP.luau');
fs.writeFileSync(hpath, harness, 'latin1');
const res = spawnSync(luauPath(), [hpath], { cwd: workDir, env: { ...process.env, LPH_DEOB_OUT: path.join(workDir, 'rep.bin') }, timeout: 100000, maxBuffer: 1024 * 1024 * 1024 });
const out = res.stdout ? res.stdout.toString('latin1') : '';
fs.writeFileSync('/tmp/devirt/replay_raw.txt', out.replace(/\0/g, '\n'), 'latin1');
const lines = out.split('\0').map(l => l.trim()).filter(Boolean);
const kinds = {};
for (const l of lines) { const m = l.match(/^[A-Z0-9]+-([A-Z]+)/); if (m) kinds[m[1]] = (kinds[m[1]] || 0) + 1; }
console.error('replay exit', res.status, 'killed', Boolean(res.signal), 'kinds:', JSON.stringify(kinds));
const hbs = lines.filter(l => l.includes('-HB '));
if (hbs.length) { console.error('first HB:', hbs[0].slice(0, 160)); console.error('last HB:', hbs[hbs.length - 1].slice(0, 160)); }
for (const l of lines) {
  if (/-PROTOS|-STALL |-STALLTB|-DONE|-RETURN|-RUNERR|-TRIGGER|-FAIL/.test(l)) console.log('KEY:', l.slice(0, 240));
}
console.error('workDir', workDir);
