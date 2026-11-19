'use strict';
// smoke_run.js -- sandbox smoke test: run a plain (non-obfuscated) Luau payload
// through the harness and print the parsed protocol results.
const path = require('path');
const fs = require('fs');
const os = require('os');
const { runHarness } = require('/home/z/my-project/Charlie-Deobfuscation/luraph-deob/src/core/runner.js');

const payload = process.argv[2] || `
local Folder = Instance.new("Folder")
Folder.Name = "Probe"
Folder.Parent = workspace
local gui = Instance.new("ScreenGui")
gui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
print("hello from sandbox", game.PlaceId, typeof(gui))
local t = {}
for i = 1, 3 do t[i] = i * i end
print(table.concat(t, ","))
game:GetService("RunService").Heartbeat:Connect(function() end)
print("done")
`;

const mark = 'SMOKE1';
const workDir = fs.mkdtempSync(path.join(os.tmpdir(), 'lphsmoke-'));
const outPath = path.join(workDir, 'out.bin');
const src = payload.trim().startsWith('local') || payload.trim().startsWith('print')
  ? payload : 'return function()\n' + payload + '\nend';

const res = runHarness({ source: payload, cfg: { time_budget: 20 }, chunks: {}, mark, workDir, outPath, timeoutMs: 60000 });
console.log('exitCode:', res.exitCode, 'started:', res.started, 'done:', res.done);
console.log('runerr:', res.runerr);
console.log('ret:', res.ret);
console.log('payloadOut:', JSON.stringify(res.payloadOut));
console.log('stmts:', res.stmts, 'unscrambled:', res.unscrambled);
console.log('fails:', res.fails);
console.log('stderr:', res.stderr.slice(0, 1000));
console.log('--- first trace lines ---');
console.log((res.trace || '').split('\n').slice(0, 12).join('\n'));
console.log('--- protos? ---', res.protos ? res.protos.slice(0, 120) : null);
fs.rmSync(workDir, { recursive: true, force: true });
