'use strict';
// dbg_dump_inspect.js -- run one instrumented sandbox pass, parse the PROTOS
// dump, and show what the capture records hold per VM closure.
const path = require('path');
const fs = require('fs');
const os = require('os');
const profiles = require('/home/z/my-project/Charlie-Deobfuscation/luraph-deob/src/core/profile.js');
profiles.register(require('/home/z/my-project/Charlie-Deobfuscation/luraph-deob/src/versions/v15_2.js'));
const { instrument } = require('/home/z/my-project/Charlie-Deobfuscation/luraph-deob/src/core/instrument.js');
const { runHarness } = require('/home/z/my-project/Charlie-Deobfuscation/luraph-deob/src/core/runner.js');
const { loadDump } = require('/home/z/my-project/Charlie-Deobfuscation/luraph-deob/src/core/dump.js');
const { parse } = require('/home/z/my-project/Charlie-Deobfuscation/luraph-deob/src/core/ast.js');
const { Program } = require('/home/z/my-project/Charlie-Deobfuscation/luraph-deob/src/core/lifter.js');
const { buildCaptures, stateLocalNames, freeNames } = require('/home/z/my-project/Charlie-Deobfuscation/luraph-deob/src/core/bindings.js');

const samplePath = process.argv[2] || 'samples/v15_2/sample_v152_1.lua';
const budget = parseInt(process.argv[3] || '30', 10);
const src = fs.readFileSync(samplePath, 'latin1');
const prof = profiles.get('v15_2');
const inst = instrument(src, prof, { tag: 'inspect' });
const wd = fs.mkdtempSync(path.join(os.tmpdir(), 'lphinspect-'));
const res = runHarness({ source: inst.patched, cfg: { time_budget: budget, spin: 24, spin_stall: 40000, devirt: true }, chunks: {}, mark: 'INS', workDir: wd, outPath: path.join(wd, 'o.bin'), timeoutMs: (budget + 40) * 1000 });
console.log('exit=', res.exitCode, 'stmts=', res.stmts, 'runerr=', res.runerr, 'stall=', JSON.stringify(res.stall));
console.log('protos size:', res.protos ? res.protos.length : 0);
if (!res.protos) process.exit(0);

const dump = loadDump(res.protos);
console.log('dump ok=', dump.ok, 'proto records=', Object.keys(dump.protos || {}).length, 'tables=', Object.keys(dump.tables || {}).length);

const ast = parse(src, wd);
const program = new Program({ dump, ast: ast.json, profile: prof });
const closures = program.findVmClosures();
console.log('vm closures:', closures.length);

for (let ci = 0; ci < Math.min(closures.length, 6); ci++) {
  const vm = closures[ci];
  const stateNames = stateLocalNames(vm.node);
  const free = freeNames(vm.node, vm.params);
  const caps = buildCaptures(dump, ast.json, vm);
  const bound = Object.keys(caps);
  const missing = [...stateNames, ...free].filter(n => !(n in caps));
  const capSummary = {};
  for (const [k, v] of Object.entries(caps)) {
    const t = typeof v;
    if (v === null) capSummary[k] = 'null';
    else if (t === 'number' || t === 'string' || t === 'boolean') capSummary[k] = JSON.stringify(v).slice(0, 30);
    else if (v && v.__luafn) capSummary[k] = '<luafn>';
    else if (v && v.__closure !== undefined) capSummary[k] = `<closure ${v.__closure}>`;
    else if (v && v.arr && v.kv) capSummary[k] = `table(id=${v.id}, arr=${v.arr.size}, kv=${v.kv.size})`;
    else capSummary[k] = t;
  }
  console.log(`--- closure ${ci}: params=[${vm.params}] stateLocals=[${stateNames.join(',')}] free=[${free.join(',')}]`);
  console.log('    bound:', JSON.stringify(capSummary));
  console.log('    missing:', missing.join(','));
}
