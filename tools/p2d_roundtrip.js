'use strict';
// p2d_roundtrip.js -- integration smoke for the gated Path2D replay cache:
// 1. record run (p2d_record) collects records;
// 2. replay run with MUTATED records must return the mutated values
//    (proves replay short-circuits the local model);
// 3. replay run with the original records must reproduce the record run's
//    printed output exactly.
const path = require('path');
const fs = require('fs');
const os = require('os');
const { runHarness } = require('/home/z/my-project/Charlie-Deobfuscation/luraph-deob/src/core/runner.js');

const payload = `
local p = Instance.new("Path2D")
local a = Path2DControlPoint.new(UDim2.new(0, 10, 0, 10), UDim2.new(0, 0, 0, 0), UDim2.new(0, 40, 0, 0))
local b = Path2DControlPoint.new(UDim2.new(0, 100, 0, 60), UDim2.new(0, -30, 0, 0), UDim2.new(0, 0, 0, 0))
p:SetControlPoints({a, b})
print("len", p:GetLength())
local u = p:GetPositionOnCurve(0.5)
print("pos", u.X.Scale, u.X.Offset, u.Y.Scale, u.Y.Offset)
print("max", p:GetMaxControlPoints())
local cps = p:GetControlPoints()
print("cps", #cps, cps[1] ~= nil)
local r = p:GetBoundingRect()
print("rect", r.Min.X, r.Min.Y, r.Max.X, r.Max.Y)
local t = p:GetTangentOnCurve(0.25)
print("tan", t.X.Scale, t.X.Offset, t.Y.Scale, t.Y.Offset)
`;

function drive(cfg, mark) {
  const wd = fs.mkdtempSync(path.join(os.tmpdir(), 'p2drt-'));
  const res = runHarness({
    source: payload, cfg, chunks: {}, mark,
    workDir: wd, outPath: path.join(wd, 'out.bin'), timeoutMs: 90000,
  });
  fs.rmSync(wd, { recursive: true, force: true });
  return res;
}

const mark = 'P2DRT1';
console.log('== phase 1: record');
const rec = drive({ time_budget: 30, p2d_record: true }, mark);
console.log('records:', rec.p2d.length, 'parseFail:', rec.p2dFail, 'done:', rec.done, 'runerr:', rec.runerr);
console.log('out1:', JSON.stringify(rec.payloadOut));
if (rec.p2d.length === 0) { console.log('FAIL: no records collected'); process.exit(1); }

console.log('== phase 2: replay with mutated records (expect +1 on numbers)');
const deep = (v, f) => Array.isArray(v) ? v.map(x => deep(x, f)) : (typeof v === 'number' ? f(v) : v);
const mut = rec.p2d.map(r => deep(r, n => n + 1));
const rep2 = drive({ time_budget: 30, p2d: { records: mut } }, mark);
console.log('out2:', JSON.stringify(rep2.payloadOut), 'parseFail:', rep2.p2dFail, 'runerr:', rep2.runerr);

console.log('== phase 3: replay with original records (expect out3 == out1)');
const rep3 = drive({ time_budget: 30, p2d: { records: rec.p2d } }, mark);
console.log('out3:', JSON.stringify(rep3.payloadOut), 'parseFail:', rep3.p2dFail, 'runerr:', rep3.runerr);

const j = JSON.stringify;
const ok3 = j(rep3.payloadOut) === j(rec.payloadOut);
const ok2 = j(rep2.payloadOut) !== j(rec.payloadOut);
console.log(ok3 && ok2 ? 'ROUNDTRIP-OK' : 'ROUNDTRIP-FAIL');
process.exit(ok3 && ok2 ? 0 : 1);
