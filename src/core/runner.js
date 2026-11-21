'use strict';
// runner.js -- builds the Luau harness file, spawns bin/luau, parses the \0 protocol.
const { spawnSync } = require('child_process');
const path = require('path');
const fs = require('fs');
const { writeText, fromHex } = require('./util.js');

const ROOT = path.join(__dirname, '..', '..');
const RUNTIME = path.join(ROOT, 'runtime');

function luauPath() {
  const p = path.join(ROOT, 'bin', process.platform === 'win32' ? 'luau.exe' : 'luau');
  if (!fs.existsSync(p)) throw new Error(`bin/luau not found at ${p}`);
  return p;
}

// ---- harness assembly ------------------------------------------------------

// Luau long-bracket string with the highest possible level so the payload can
// never terminate it (payload contains ]] in string constants).
function longBracket(src) {
  // safe long-bracket level: eq length = (max consecutive '=' anywhere) + 1,
  // so the payload can never contain the closing ']eq]' sequence.
  let maxRun = 0;
  let run = 0;
  for (let i = 0; i < src.length; i++) {
    if (src[i] === '=') { run++; maxRun = Math.max(maxRun, run); } else run = 0;
  }
  const eq = '='.repeat(maxRun + 1);
  return '[' + eq + '[' + src + ']' + eq + ']';
}

// Lua table literal from a JS object with string keys (values: strings or numbers).
function luaTableLit(obj) {
  const parts = [];
  for (const k of Object.keys(obj).sort()) {
    const v = obj[k];
    const key = /^[A-Za-z_][A-Za-z0-9_]*$/.test(k) ? k : `[${JSON.stringify(k)}]`;
    if (typeof v === 'number') parts.push(`${key}=${v}`);
    else if (typeof v === 'boolean') parts.push(`${key}=${v ? 'true' : 'false'}`);
    else parts.push(`${key}=${JSON.stringify(String(v)).replace(/[\u0000-\u001f]/g, c => '\\u' + c.charCodeAt(0).toString(16).padStart(4, '0'))}`);
  }
  return '{' + parts.join(',') + '}';
}

// Luau literal for the Path2D replay records (cfg.p2d = { records: [...] }).
// Record shape (from envlog \0MARK-P2D lines): [method, key, [[kind, value], ...]]
// with only strings/numbers/arrays inside -- JSON.stringify is a valid Luau
// string literal for these (pure ASCII, no control characters).
function luaP2DLit(p2d) {
  const records = (p2d && Array.isArray(p2d.records)) ? p2d.records : [];
  const lit = (v) => {
    if (typeof v === 'number') {
      if (!Number.isFinite(v)) return '0';
      // preserve negative zero (String(-0) === '0' would lose the sign)
      if (v === 0) return Object.is(v, -0) ? '-0' : '0';
      return String(v);
    }
    if (typeof v === 'string') return JSON.stringify(v);
    if (typeof v === 'boolean') return v ? 'true' : 'false';
    if (v === null || v === undefined) return 'nil';
    if (Array.isArray(v)) return '{' + v.map(lit).join(',') + '}';
    return 'nil';
  };
  return '{records={' + records.map(lit).join(',') + '}}';
}

// Chunk table: { [key]: source }
function luaChunksTable(chunks) {
  const parts = [];
  for (const k of Object.keys(chunks || {}).sort()) {
    parts.push(`[${JSON.stringify(k)}]=${longBracket(chunks[k])}`);
  }
  return '{' + parts.join(',') + '}';
}

const RUN_MARK_DEFAULT = 'LPHDEOB1';

function buildHarness({ source, cfg = {}, chunks = {}, mark = RUN_MARK_DEFAULT, mode = 'run' }) {
  const robloxApi = fs.readFileSync(path.join(RUNTIME, 'roblox_api.luau'), 'latin1');
  const datatypes = fs.readFileSync(path.join(RUNTIME, 'datatypes.luau'), 'latin1');
  const unicode = fs.readFileSync(path.join(RUNTIME, 'unicode_data.luau'), 'latin1');
  const envlog = fs.readFileSync(path.join(RUNTIME, 'envlog.luau'), 'latin1');

  // base keys + every extra cfg key (force_req / skip_pids / spin_stall /
  // executor / probe_trace / ...). Only string/number/boolean values are
  // embeddable in the table literal; the sandbox parses the string ones.
  const cfgLit = luaTableLit({
    time_budget: cfg.time_budget ?? 90,
    decode_limit: cfg.decode_limit ?? 12,
    spin: cfg.spin ?? 24,
    max_stmts: cfg.max_stmts ?? 250000,
    devirt: cfg.devirt ?? true,
    game_id: cfg.game_id ?? '3317771874',
    place_id: cfg.place_id ?? '8912665946',
    creator_id: cfg.creator_id ?? '1',
    job_id: cfg.job_id ?? 'e215b1c7-4cf2-4f4a-9a1f-3d3f4b1f2b0d',
    spin_stall: cfg.spin_stall ?? 200000,
    skip_pids: cfg.skip_pids ?? '',
    force_req: cfg.force_req ?? '',
    executor: cfg.executor ?? 'Wave',
    probe_trace: cfg.probe_trace ?? false,
    ...(Object.fromEntries(Object.entries(cfg).filter(([, v]) => ['string', 'number', 'boolean'].includes(typeof v)))),
  });

  const h = [];
  h.push('--!nocheck');
  h.push(`-- Luraph-Deob generated harness (nonce ${mark}); mode=${mode}. Do not edit.`);
  // raw stdlib + escape hatches kept out of the shield env
  h.push(`local __RAW = { loadstring = loadstring, setfenv = setfenv, getfenv = getfenv, collectgarbage = collectgarbage, stdlib = table.clone(_G) }`);
  h.push(`local __UNICODE = (function() ${unicode} end)()`);
  h.push(`local __ROBLOX = (function() ${robloxApi} end)()`);
  h.push(`__ROBLOX.datatypes = (function() ${datatypes} end)()`);
  h.push(`local __CFG = ${cfgLit}`);
  h.push(`local __P2D = ${luaP2DLit(cfg.p2d)}`);
  h.push(`local __CHUNKS = ${luaChunksTable(chunks)}`);
  h.push(`local __RUN = function(...) ${envlog} end`);
  // shield env: stdlib only (no loadstring/getfenv/setfenv/_G) so the payload
  // cannot climb into harness frames; the harness function gets its own env.
  h.push(`local __SHIELD = table.clone(__RAW.stdlib)`);
  h.push(`__SHIELD.loadstring = nil; __SHIELD.getfenv = nil; __SHIELD.setfenv = nil; __SHIELD.require = nil; __SHIELD._G = nil`);
  h.push(`setfenv(__RUN, __SHIELD)`);
  if (mode === 'run') {
    h.push(`local R = __RUN(${JSON.stringify(mark)}, ${longBracket(source)}, __CFG, __P2D, __CHUNKS, __UNICODE, __ROBLOX, __RAW)`);
    h.push(`local OUT, TRACE = R.run()`);
    h.push(`local printOut = print`);
    h.push(`printOut(OUT)`);
    h.push(`printOut("\\0${mark}-TRACE\\n")`);
    h.push(`for _, line in TRACE do printOut(line) end`);
    h.push(`printOut("\\0${mark}-END-TRACE\\n")`);
    h.push(`print("HARNESS-DONE")`);
  } else if (mode === 'serve') {
    h.push(`local R = __RUN(${JSON.stringify(mark)}, ${longBracket(source)}, __CFG, __P2D, __CHUNKS, __UNICODE, __ROBLOX, __RAW)`);
    h.push(`_G.__H = R`);
    h.push(`print("HARNESS-READY")`);
  }
  return h.join('\n');
}

// ---- protocol parsing ------------------------------------------------------

function parseProtocol(stdout, mark) {
  const res = {
    done: false, ready: false, runerr: null, ret: null,
    chunks: [], triggers: [], allocTriggers: [], unscrambled: 0,
    protos: null, force: null, fetch: null, runtb: null,
    strings: [], urls: [], remotes: [], traceLines: [],
    payloadOut: [], stmts: 0, fails: [], stall: null, stalltb: null,
    p2d: [], p2dFail: 0,
  };
  const lines = stdout.split('\n');
  let inStrings = false;
  const P = `\0${mark}-`;
  for (let i = 0; i < lines.length; i++) {
    let line = lines[i];
    if (line === P + 'TRACE') { res._inTrace = true; continue; }
    if (line === P + 'END-TRACE') { res._inTrace = false; continue; }
    if (res._inTrace) {
      if (line.startsWith('--@')) res.stmts++;
      res.traceLines.push(line);
      continue;
    }
    if (line.startsWith(P)) {
      const rest = line.slice(P.length);
      const sp = rest.indexOf(' ');
      const kind = sp < 0 ? rest : rest.slice(0, sp);
      const arg = sp < 0 ? '' : rest.slice(sp + 1);
      switch (kind) {
        case 'BEGIN': res.started = true; break;
        case 'END': res.done = true; break;
        case 'HB': break;
        case 'CHUNK': {
          const hex = lines[++i] || '';
          res.chunks.push({ key: arg, hex });
          break;
        }
        case 'TRIGGER': res.triggers.push(arg); break;
        case 'ALLOCTRIGGER': res.allocTriggers.push(arg.split(' ')); break;
        case 'UNSCRAMBLED': res.unscrambled = parseInt(arg, 10) || 0; break;
        case 'PROTOS': {
          if (!res.protos) res.protosFirst = arg;
          res.protos = arg;
          break;
        }
        case 'FORCE': res.force = arg; break;
        case 'FETCH': res.fetch = arg; break;
        case 'RETURN': res.ret = arg; break;
        case 'RUNERR': res.runerr = JSON.parse('"' + arg + '"'); break;
        case 'RUNTB': res.runtb = JSON.parse('"' + arg + '"'); break;
        case 'STALL': {
          // watchdog stall: the VM entered a loop with zero observable progress
          // (anti-tamper punishment path / unpatchable spin). s/e = instrument
          // site ids of the last active dispatch site / entered closure.
          res.stall = {};
          for (const kv of arg.split(/\s+/)) {
            const m = /^(\w+)=(.*)$/.exec(kv);
            if (m) res.stall[m[1]] = Number.isFinite(+m[2]) ? +m[2] : m[2];
          }
          break;
        }
        case 'STALLTB': res.stalltb = JSON.parse('"' + arg + '"'); break;
        case 'LS': res.loadstrings = (res.loadstrings || 0) + 1; break;
        case 'CO': res.coroCalls = (res.coroCalls || 0) + 1; break;
        case 'PT': res.probeCalls = (res.probeCalls || 0) + 1; break;
        case 'ENVLOG-STRINGS': inStrings = true; break;
        case 'END-STRINGS': inStrings = false; break;
        case 'P2D': {
          // Path2D record: [method, key, [[kind, value], ...]]
          try { res.p2d.push(JSON.parse(arg)); } catch (e) { res.p2dFail++; }
          break;
        }
        case 'FAIL': res.fails.push(arg); break;
        default: break;
      }
      continue;
    }
    if (inStrings) {
      if (line.trim()) res.strings.push(line.trim());
      continue;
    }
    if (line.startsWith('HARNESS-DONE')) res.done = true;
    if (line.startsWith('HARNESS-READY')) res.ready = true;
    if (line.startsWith('--@')) { res.stmts++; continue; }
    if (line.startsWith('-- URLs requested:')) { res._urls = true; continue; }
    if (line.startsWith('-- remotes:')) { res._urls = false; res._rem = true; continue; }
    if (res._urls && line.startsWith('-- ')) { res.urls.push(line.slice(3)); continue; }
    if (res._rem && line.startsWith('-- ')) { res.remotes.push(line.slice(3)); continue; }
    res.payloadOut.push(line);
  }
  res.payloadOut = res.payloadOut.filter(l => l.trim().length);
  return res;
}

// ---- one-shot run ----------------------------------------------------------

function runHarness({ source, cfg, chunks, mark, workDir, outPath, timeoutMs }) {
  const harness = buildHarness({ source, cfg, chunks, mark, mode: 'run' });
  const hpath = path.join(workDir, `harness_${mark}.luau`);
  writeText(hpath, harness);
  const env = { ...process.env, LPH_DEOB_OUT: outPath };
  const res = spawnSync(luauPath(), [hpath], {
    cwd: workDir,
    env,
    timeout: timeoutMs ?? 180000,
    maxBuffer: 1024 * 1024 * 1024,
  });
  let stdout = '';
  try { stdout = res.stdout ? res.stdout.toString('latin1') : ''; } catch {}
  const parsed = parseProtocol(stdout, mark || RUN_MARK_DEFAULT);
  parsed.exitCode = res.status;
  parsed.killed = Boolean(res.signal);
  let stderr = '';
  try { stderr = res.stderr ? res.stderr.toString('latin1') : ''; } catch {}
  parsed.stderr = stderr.slice(0, 20000);
  parsed.trace = parsed.traceLines.join('\n');
  parsed.traceLines = undefined;
  parsed._urls = undefined; parsed._rem = undefined; parsed._inTrace = undefined;
  // decode chunk hex -> source
  parsed.chunks = parsed.chunks.map(c => ({ key: c.key, source: fromHex(c.hex.replace(/\s+/g, '')) }));
  return parsed;
}

module.exports = { buildHarness, runHarness, parseProtocol, longBracket, RUN_MARK_DEFAULT, luauPath };
