'use strict';
// dbg_trace_nil.js -- diagnostic: wrap buffer.readu8 in the sandbox envlog to log
// nil-buffer calls with per-level function names; log getfenv/getmetatable calls.
const path = require('path');
const fs = require('fs');
const os = require('os');
const { spawnSync } = require('child_process');
const { buildHarness, longBracket } = require('/home/z/my-project/Charlie-Deobfuscation/luraph-deob/src/core/runner.js');
const { writeText } = require('/home/z/my-project/Charlie-Deobfuscation/luraph-deob/src/core/util.js');

// local copy of luaTableLit (runner doesn't export it)
function luaTableLit(obj) {
  const parts = [];
  for (const k of Object.keys(obj).sort()) {
    const v = obj[k];
    const key = /^[A-Za-z_][A-Za-z0-9_]*$/.test(k) ? k : `[${JSON.stringify(k)}]`;
    if (typeof v === 'number') parts.push(`${key}=${v}`);
    else if (typeof v === 'boolean') parts.push(`${key}=${v ? 'true' : 'false'}`);
    else parts.push(`${key}=${JSON.stringify(String(v))}`);
  }
  return '{' + parts.join(',') + '}';
}

const ROOT = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob';
const samplePath = process.argv[2];
const budget = parseInt(process.argv[3] || '25', 10);
const useInstrument = process.argv[4] === 'inst';
let src = fs.readFileSync(samplePath, 'latin1');

if (useInstrument) {
  const profiles = require(path.join(ROOT, 'src/core/profile.js'));
  profiles.register(require(path.join(ROOT, 'src/versions/v15_2.js')));
  const { instrument } = require(path.join(ROOT, 'src/core/instrument.js'));
  const inst = instrument(src, profiles.get('v15_2'), { tag: 'diag' });
  console.log('instrumented: dispatchers=%d entries=%d ok=%s', inst.dispatchers.length, inst.entries.length, inst.ok);
  src = inst.patched;
}

// patch envlog: instrument bufferLib.readu8 + env probes
let envlog = fs.readFileSync(path.join(ROOT, 'runtime', 'envlog.luau'), 'latin1');
const patch = `
        if __CFG.env_debug then
                local __B = std.buffer
                bufferLib.readu8 = function(b, off)
                        if b == nil then
                                local tb = { "NILBUF-READU8 off=" .. tostring(off) }
                                for lvl = 2, 16 do
                                        local f = 0
                                        local fn, loc = debug.info(lvl, "fn")
                                        if fn == nil and loc == nil then break end
                                        tb[#tb + 1] = "  L" .. lvl .. " fn=" .. tostring(fn) .. " loc=" .. tostring(loc)
                                end
                                rawPrint("\\0" .. MARK .. "-NILBUF " .. escJSON(table.concat(tb, "\\n")) .. "\\n")
                                error("NILBUF-READU8-STOP", 0)
                        end
                        return __B.readu8(b, off)
                end
                bufferLib.fromstring = function(s)
                        if s == nil then
                                rawPrint("\\0" .. MARK .. "-NILBUF fromstring(nil)\\n")
                        end
                        return __B.fromstring(s)
                end
                bufferLib.create = function(n)
                        if n == nil then
                                rawPrint("\\0" .. MARK .. "-NILBUF create(nil)\\n")
                        end
                        return __B.create(n)
                end
                local __GETENV = std.getfenv
                ENV.getfenv = function(f)
                        rawPrint("\\0" .. MARK .. "-GETFENV-CALL arg=" .. tostring(f) .. "\\n")
                        return __GETENV(f)
                end
                local __GETMT = std.getmetatable
                ENV.getmetatable = function(v)
                        rawPrint("\\0" .. MARK .. "-GETMT-CALL " .. std.type(v) .. "\\n")
                        return __GETMT(v)
                end
                local __PCALL = std.pcall
                ENV.pcall = function(f, ...)
                        local rs = table.pack(__PCALL(f, ...))
                        rawPrint("\\0" .. MARK .. "-PCALL fn=" .. std.type(f) .. " ok=" .. tostring(rs[1]) .. " msg=" .. escJSON(std.tostring(rs[2])):sub(1, 200) .. "\\n")
                        return unpack(rs, 1, rs.n)
                end
                local __XPCALL = std.xpcall
                ENV.xpcall = function(f, h, ...)
                        local rs = table.pack(__XPCALL(f, h, ...))
                        rawPrint("\\0" .. MARK .. "-XPCALL fn=" .. std.type(f) .. " ok=" .. tostring(rs[1]) .. " msg=" .. escJSON(std.tostring(rs[2])):sub(1, 200) .. "\\n")
                        return unpack(rs, 1, rs.n)
                end
                local __ERROR = std.error
                ENV.error = function(msg, lvl)
                        rawPrint("\\0" .. MARK .. "-ERROR-CALL " .. escJSON(std.tostring(msg)):sub(1, 200) .. "\\n")
                        return __ERROR(msg, lvl)
                end
                local __SELECT = std.select
                ENV.select = function(i, ...)
                        rawPrint("\\0" .. MARK .. "-SELECT-CALL " .. std.tostring(i) .. " nargs=" .. std.tostring(select("#", ...)) .. "\\n")
                        return __SELECT(i, ...)
                end
                local __TOFENV = std.typeof
                ENV.typeof = function(v)
                        rawPrint("\\0" .. MARK .. "-TYPEOF-CALL " .. std.type(v) .. "\\n")
                        return __TOFENV(v)
                end
        end
`;
const anchor = `ENV.buffer = bufferLib`;
if (!envlog.includes(anchor)) { console.error('anchor not found'); process.exit(1); }
envlog = envlog.replace(anchor, anchor + '\n' + patch);

// rebuild harness manually (same as buildHarness but with patched envlog)
const robloxApi = fs.readFileSync(path.join(ROOT, 'runtime', 'roblox_api.luau'), 'latin1');
const datatypes = fs.readFileSync(path.join(ROOT, 'runtime', 'datatypes.luau'), 'latin1');
const unicode = fs.readFileSync(path.join(ROOT, 'runtime', 'unicode_data.luau'), 'latin1');
const cfgLit = luaTableLit({ time_budget: budget, spin: 24, spin_stall: 40000, devirt: true, env_debug: true });
const h = [];
h.push('--!nocheck');
h.push(`local __RAW = { loadstring = loadstring, setfenv = setfenv, getfenv = getfenv, collectgarbage = collectgarbage, stdlib = table.clone(_G) }`);
h.push(`local __UNICODE = (function() ${unicode} end)()`);
h.push(`local __ROBLOX = (function() ${robloxApi} end)()`);
h.push(`__ROBLOX.datatypes = (function() ${datatypes} end)()`);
h.push(`local __CFG = ${cfgLit}`);
h.push(`local __P2D = {}`);
h.push(`local __CHUNKS = {}`);
h.push(`local __RUN = function(...) ${envlog} end`);
h.push(`local __SHIELD = table.clone(__RAW.stdlib)`);
h.push(`__SHIELD.loadstring = nil; __SHIELD.getfenv = nil; __SHIELD.setfenv = nil; __SHIELD.require = nil; __SHIELD._G = nil`);
h.push(`setfenv(__RUN, __SHIELD)`);
h.push(`local R = __RUN("DIAG", ${longBracket(src)}, __CFG, __P2D, __CHUNKS, __UNICODE, __ROBLOX, __RAW)`);
h.push(`local OUT, TRACE = R.run()`);
h.push(`print(OUT)`);
h.push(`print("HARNESS-DONE")`);

const wd = fs.mkdtempSync(path.join(os.tmpdir(), 'lphdiag-'));
const hpath = path.join(wd, 'diag.luau');
writeText(hpath, h.join('\n'));
const res = spawnSync(path.join(ROOT, 'bin', 'luau'), [hpath], { cwd: wd, timeout: (budget + 40) * 1000, maxBuffer: 1024 * 1024 * 1024 });
let stdout = res.stdout ? res.stdout.toString('latin1') : '';
console.log('exit=', res.status, 'signal=', res.signal);
const lines = stdout.split('\n');
let shown = 0;
for (const l of lines) {
  if (l.includes('NILBUF') || l.includes('GETFENV-CALL') || l.includes('GETMT-CALL') || l.includes('RUNERR') || l.includes('STALL') || l.includes('FAIL') || l.includes('HARNESS-DONE') || l.includes('RETURN')) {
    console.log(l.slice(0, 2000));
    shown++;
    if (shown > 60) { console.log('...(truncated)'); break; }
  }
}
console.log('workdir:', wd);
