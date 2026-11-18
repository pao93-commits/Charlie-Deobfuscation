'use strict';
// readable.js -- human-readable post-pass over lifted devirt IR.
//
// The raw lifted IR is a per-VM-instruction stream of handler-level
// statements (scratch local churn, register-file writes, calls, unresolved
// markers). Raw dumps read like noise; this pass reorganizes them:
//   1. group statements per VM instruction (__st stamps from liftClosure)
//   2. drop handler scratch defs no kept statement consumes
//   3. de-duplicate `local` declarations across the whole program
//   4. re-collapse runs of identical VM instructions (unrolled loop bodies)
//      with a varying-values summary (k-lists, step detection)
//   5. clean unresolved texts (strip sN(kind:...) wrappers, [object Object])
//   6. per-closure sections, legend, string summary, unresolved-shape footer
// Nothing here invents values: dropped lines are semantics-preserving only
// when no kept statement references them.

// ---------------------------------------------------------------------------
// fragment handling: lifter values are rendered Lua fragments marked \x01X:
// ---------------------------------------------------------------------------

function frag(v) {
  if (v === null || v === undefined) return 'nil';
  if (typeof v === 'string') return v.startsWith('\x01X:') ? v.slice(3) : JSON.stringify(v);
  if (typeof v === 'number' || typeof v === 'boolean') return String(v);
  return '<?>';
}

// ---------------------------------------------------------------------------
// unresolved text cleanup
// ---------------------------------------------------------------------------

const SYM_KINDS = '(?:binop|cmp|call|index|strlib|nilindex|unary|global|upval|reg|expr|vmcall|builtin|error|unsupported|vararg|nil)';

// <symbolic s12(cmp:j <= b)> -> (j <= b); nested parens inside the Sym text
// (call args) are handled by a matching scan, not a naive regex.
function stripSymbolic(text) {
  let out = '';
  let i = 0;
  while (i < text.length) {
    const at = text.indexOf('<symbolic s', i);
    if (at < 0) { out += text.slice(i); break; }
    out += text.slice(i, at);
    // scan to the closing '>' of the <symbolic ...> wrapper, balancing parens
    let depth = 0, j = at + '<symbolic '.length;
    for (; j < text.length; j++) {
      const c = text[j];
      if (c === '(') depth++;
      else if (c === ')') depth--;
      else if (c === '>' && depth <= 0) break;
    }
    let inner = text.slice(at + '<symbolic '.length, j);
    inner = inner.replace(/^s\d+\(/, '').replace(/\)$/, '');
    inner = inner.replace(new RegExp('^' + SYM_KINDS + ':'), '');
    if (inner === '[object Object]' || inner.length === 0) inner = '<?>';
    out += '(' + inner + ')';
    i = j + 1;
  }
  return out;
}

// a bracket index we can legally emit: integer or a JSON string literal
function validIndexKey(k) {
  return /^\d+$/.test(k) || /^"(?:[^"\\]|\\.)*"$/.test(k);
}

// an expression we can legally emit on the right-hand side / call position:
// constants, identifiers, dotted names, table ctors, calls of such
function validExprText(v) {
  if (v === 'nil' || v === 'true' || v === 'false') return true;
  if (/^[+-]?\d+(\.\d+)?$/.test(v)) return true;
  if (/^"(?:[^"\\]|\\.)*"$/.test(v)) return true;
  if (/^\{\}$/.test(v)) return true;
  if (/^[A-Za-z_][A-Za-z0-9_.]*$/.test(v)) return true;
  if (/^[A-Za-z_][A-Za-z0-9_.]*\(.*\)$/.test(v)) return true;
  return false;
}

// split `base[key]` target -> [base, key] or null
function splitIndexTarget(t) {
  const m = /^(\w+)\[([^\]]*)\]$/.exec(t);
  return m ? [m[1], m[2]] : null;
}

function cleanUnresolved(text) {
  let t = String(text || '');
  // SetIndex conversion dumps -> readable index assignment
  const si = /^\{"op":"SetIndex","obj":"(.*?)","key":"(.*?)","value":"(.*?)"/.exec(t)
    // truncated JSON (120-char cut): value runs to end of text
    || /^\{"op":"SetIndex","obj":"(.*?)","key":"(.*?)","value":"(.*)$/.exec(t);
  if (si) {
    const un = (x) => String(x).replace(/^s\d+\((?:(?:builtin|binop|cmp|call|index|global):)?/, '').replace(/\)$/, '').replace(/\[object Object\]/g, '<?>');
    const unwrapped = un(si[2]);
    const key = (si[2] === '<?>' || si[2] === '[object Object]' || unwrapped === '<?>') ? '<key?>' : unwrapped;
    return { kind: 'note', text: `${un(si[1])}[${key}] = ${un(si[3])} (symbolic index)` };
  }
  t = stripSymbolic(t);
  // stray sN(kind:...) wrappers (e.g. `set index s98467(index:L[5])`)
  t = t.replace(/\bs\d+\((?:(?:builtin|binop|cmp|call|index|global|strlib|nilindex|unary|upval|reg|expr|vmcall|vararg|error|unsupported):)?([^()]*)\)/g, '$1');
  t = t.replace(/<symbolic (\w+)>/g, '<$1?>');
  t = t.replace(/<symbolic>/g, '<?>');
  // nested case: <symbolic <value>> (fmtVal fallback inside a symbolic wrap)
  t = t.replace(/<symbolic <value>>/g, '<?>');
  t = t.replace(/<symbolic[^>]*>/g, '<?>');
  t = t.replace(/\[object Object\]/g, '<?>');
  // rendered-fragment markers inside texts: strip to the fragment text
  t = t.replace(/\x01X:/g, '').replace(/\x01/g, '');
  // captured-table register writes become first-class assignments
  const reg = /^set (\w+\[[^\]]*\]) = (.*?) \(vm register\/state\)$/.exec(t);
  if (reg) return { kind: 'regwrite', target: reg[1], value: reg[2] };
  t = t.replace(/^set (\w+(?:\[[^\]]*\])?) = /, '$1 = ');
  t = t.replace(/^call /, '');
  t = t.replace(/\(vm register\/state\)/g, '');
  t = t.replace(/\s+/g, ' ').trim();
  if (t.length > 160) t = t.slice(0, 157) + '...';
  return { kind: 'note', text: t };
}

// ---------------------------------------------------------------------------
// per-group reduction
// ---------------------------------------------------------------------------

// which names does a kept statement's text reference (word tokens)?
function refsOfText(s) {
  const names = new Set();
  const scan = (t) => {
    if (typeof t !== 'string') return;
    for (const m of t.matchAll(/[A-Za-z_][A-Za-z0-9_]*/g)) names.add(m[0]);
  };
  if (s.op === 'Call') { scan(s.fn); for (const a of s.args || []) scan(a); }
  else if (s.op === 'Return') for (const v of s.values || []) scan(v);
  else scan(s.text);
  if (s.op === 'Set' && typeof s.target === 'string' && s.target.includes('[')) {
    scan(s.target.slice(0, s.target.indexOf('[')));
  }
  return names;
}

// reduce one group -> kept statements with normalized shapes
// returns { kept: [...], dropped: n, total: n }
function reduceGroup(stmts) {
  // classify
  const plain = [];   // candidate scratch defs
  const kept = [];    // table writes, calls, returns, unresolved, others
  for (const s of stmts) {
    if (!s || typeof s !== 'object') continue;
    if (s.op === 'Set' && typeof s.target === 'string' && !s.target.includes('[')) plain.push(s);
    else kept.push(s);
  }
  // reference closure over kept statements
  const needed = new Set();
  for (const s of kept) for (const n of refsOfText(s)) needed.add(n);
  // scratch defs consumed by kept statements (or by other scratch defs kept
  // below -- but scratch values are literal fragments, so one level suffices;
  // include scratch targets that are also USED as bracket bases by kept writes)
  const usedScratch = [];
  const seenTargets = new Set();
  for (const s of plain) {
    if (!needed.has(s.target)) continue;
    // multiple defs of one scratch target: drop pure `= nil` initializers
    // when a real def of the same target exists in this group
    const val = frag(s.value);
    if (val === 'nil' && plain.some(o => o !== s && o.target === s.target && frag(o.value) !== 'nil')) continue;
    // drop consecutive same-value redefs (local C = true; C = true)
    const prev = usedScratch[usedScratch.length - 1];
    if (prev && prev.target === s.target && frag(prev.value) === val) continue;
    usedScratch.push(s);
    seenTargets.add(s.target);
  }
  const all = [...usedScratch, ...kept].sort((a, b) => (a.__i || 0) - (b.__i || 0));
  return { kept: all, dropped: stmts.length - all.length, total: stmts.length };
}

// shape signature for loop-collapse comparison (literals wildcarded)
function shapeOf(s) {
  switch (s.op) {
    case 'Set': {
      if (String(s.target).includes('[')) return 'W ' + String(s.target).replace(/\[[^\]]*\]/g, '[*]');
      return 'S ' + s.target;
    }
    case 'Call': return 'C ' + s.fn;
    case 'Return': return 'R';
    default: {
      const cu = cleanUnresolved(s.text || JSON.stringify(s).slice(0, 120));
      if (cu.kind === 'regwrite') return 'W ' + cu.target.replace(/\[[^\]]*\]/g, '[*]');
      return 'U ' + (cu.text || '').replace(/\d+/g, '#').replace(/"(?:[^"\\]|\\.)*"/g, 'S');
    }
  }
}

function groupSig(kept) { return kept.map(shapeOf).join('\n'); }

// arithmetic list description: 5,10,15,...,500 (step 5, 101 values)
function seqDesc(nums) {
  if (!nums.length) return null;
  if (nums.length === 1) return String(nums[0]);
  const step = nums[1] - nums[0];
  let arith = nums.length > 2;
  for (let i = 1; i < nums.length && arith; i++) if (nums[i] - nums[i - 1] !== step) arith = false;
  if (arith && step !== 0) {
    return `${nums.slice(0, 4).join(',')},...,${nums[nums.length - 1]} (step ${step}, ${nums.length} values)`;
  }
  const head = nums.slice(0, 4).join(',');
  return nums.length > 5 ? `${head},... (${nums.length} values)` : nums.join(',');
}

// literals that vary across a run, per statement slot (shape equality is
// already guaranteed by the pattern match; misaligned/missing slots are
// skipped instead of flagged)
function varyingDesc(template, runGroups, slot) {
  const keys = [], vals = [];
  for (const g of runGroups) {
    const s = g[slot];
    if (!s) continue;
    if (s.op === 'Set' && String(s.target).includes('[')) {
      const m = /\[([^\]]*)\]$/.exec(s.target);
      const k = m ? Number(m[1]) : NaN;
      if (Number.isFinite(k)) keys.push(k);
      vals.push(frag(s.value));
    } else if (s.op === 'Set') vals.push(frag(s.value));
  }
  const parts = [];
  if (keys.length && new Set(keys).size > 1) parts.push(`index: ${seqDesc(keys)}`);
  if (vals.length && new Set(vals).size > 1) {
    const nums = vals.map(Number).filter(Number.isFinite);
    const allNum = nums.length === vals.length;
    parts.push(`value: ${allNum ? seqDesc(nums) : vals.slice(0, 4).join(', ') + (vals.length > 4 ? ',...' : '')}`);
  }
  return parts.length ? parts.join('; ') : null;
}

// ---------------------------------------------------------------------------
// main
// ---------------------------------------------------------------------------

const MAX_LINES = 60000;

function renderReadable(ir, meta = {}) {
  // 1. split per closure (meta.closures = [{vmIndex, count}] in kept order)
  const sections = [];
  if (meta.closures && meta.closures.length) {
    let off = 0;
    for (const c of meta.closures) {
      sections.push({ vmIndex: c.vmIndex, ir: ir.slice(off, off + c.count) });
      off += c.count;
    }
    if (off < ir.length) sections.push({ vmIndex: '?', ir: ir.slice(off) });
  } else {
    sections.push({ vmIndex: '?', ir });
  }

  const outLines = [];
  const declared = new Set();
  let truncated = false;

  // collect string literals used (for the header summary)
  const stringsUsed = new Set();
  const scanStrings = (s) => {
    const texts = [];
    if (s.op === 'Set') texts.push(frag(s.value));
    else if (s.op === 'Call') { for (const a of s.args || []) texts.push(frag(a)); }
    else if (s.op === 'Return') { for (const v of s.values || []) texts.push(frag(v)); }
    else texts.push(String(s.text || ''));
    for (const t of texts) for (const m of t.matchAll(/"(?:[^"\\\n]|\\.)*"/g)) stringsUsed.add(m[0]);
  };

  const emitStmt = (s) => {
    if (s.op === 'Set') {
      const v = frag(s.value);
      const tgt = String(s.target);
      const idx = tgt.includes('[') ? splitIndexTarget(tgt) : null;
      if ((idx && !validIndexKey(idx[1])) || !validExprText(v)) {
        outLines.push(`-- ? ${tgt} = ${v} (unrenderable value/index)`);
      } else if (idx) {
        outLines.push(`${tgt} = ${v}`);
      } else {
        const base = tgt;
        if (!declared.has(base)) { declared.add(base); outLines.push(`local ${base} = ${v}`); }
        else outLines.push(`${base} = ${v}`);
      }
    } else if (s.op === 'Call') {
      const fn = String(s.fn || '');
      const args = (s.args || []).map(frag);
      if (/^[A-Za-z_][A-Za-z0-9_.]*$/.test(fn) && args.every(validExprText)) {
        outLines.push(`${fn}(${args.join(', ')})`);
      } else {
        outLines.push(`-- ? ${fn}(${args.join(', ')}) (unresolved callee/args)`);
      }
    } else if (s.op === 'Return') {
      outLines.push(`-- returns: ${(s.values || []).map(frag).join(', ')}`);
    } else {
      const cu = cleanUnresolved(s.text || JSON.stringify(s).slice(0, 120));
      if (cu.kind === 'regwrite') {
        const idx = splitIndexTarget(cu.target);
        if (idx && validIndexKey(idx[1]) && validExprText(cu.value)) outLines.push(`${cu.target} = ${cu.value}`);
        else outLines.push(`-- ? ${cu.target} = ${cu.value}`);
      }
      else outLines.push(`-- ? ${cu.text}`);
    }
  };

  for (const sec of sections) {
    // 2. group by __st
    const groups = [];
    let curSt = undefined, cur = [];
    for (const s of sec.ir) {
      if (!s || typeof s !== 'object') continue;
      scanStrings(s);
      s.__i = cur.length; // ordering key within the group
      if (s.__st !== curSt) {
        if (cur.length) groups.push({ st: curSt, stmts: cur });
        curSt = s.__st; cur = [];
      }
      cur.push(s);
    }
    if (cur.length) groups.push({ st: curSt, stmts: cur });

    outLines.push('');
    outLines.push('-- ' + '='.repeat(66));
    const stCount = groups.filter(g => g.st !== undefined).length;
    outLines.push(`-- VM closure #${sec.vmIndex} -- ${stCount} virtual instruction(s) walked`);
    outLines.push('-- ' + '='.repeat(66));
    if (!groups.length) {
      outLines.push('--   (no statements recovered from this closure)');
      continue;
    }

    // 3. reduce groups, then collapse repeated SEQUENCES (a loop body is a
    // run of distinct VM instructions that repeats, not one repeated instr)
    // empty reduced groups are dropped first (they only break patterns)
    const reds = [];
    for (const g of groups) {
      const r = reduceGroup(g.stmts);
      if (r.kept.length) reds.push({ st: g.st, kept: r.kept });
    }
    const sigs = reds.map(r => groupSig(r.kept));
    let gi = 0;
    while (gi < reds.length) {
      if (truncated) break;
      // try to find a repeat period p (1..64) starting at gi: the maximal run
      // of groups matching the pattern sigs[gi..gi+p-1]
      let bestP = 0, bestM = 0;
      for (let p = 1; p <= 64 && gi + p < reds.length; p++) {
        if (sigs[gi + p] !== sigs[gi]) continue;
        // extend: count matching groups
        let m = 0;
        while (gi + p + m < reds.length && sigs[gi + m] === sigs[gi + p + m]) m++;
        const periods = Math.floor((p + m) / p);
        if (periods >= 2 && (p + m) > bestM) { bestP = p; bestM = p + m; }
      }
      if (bestP && bestM >= bestP) {
        // pattern = groups [gi..gi+bestP-1]; repeats = (bestM/bestP) periods
        const periods = Math.floor(bestM / bestP);
        const patGroups = [];
        for (let k = 0; k < bestP; k++) patGroups.push(reds[gi + k]);
        const from = patGroups[0].st, to = patGroups[bestP - 1].st;
        outLines.push(`-- [pattern: ${bestP} instrs${from !== undefined && to !== undefined ? ` ${from}..${to}` : ''}] x${periods} repeats:`);
        for (const pg of patGroups) {
          outLines.push(`-- [instr ${pg.st}]`);
          for (const s of pg.kept) emitStmt(s);
        }
        // varying values across repeats, per flattened pattern slot
        const template = [];
        for (const pg of patGroups) template.push(...pg.kept);
        const reps = [];
        for (let r = 0; r < periods; r++) {
          const flat = [];
          for (let k = 0; k < bestP; k++) {
            const idx = gi + r * bestP + k;
            if (idx < reds.length) flat.push(...reds[idx].kept);
          }
          reps.push(flat);
        }
        const notes = [];
        for (let slot = 0; slot < template.length && notes.length < 6; slot++) {
          const vd = varyingDesc(template, reps, slot);
          if (vd) notes.push(vd);
        }
        if (notes.length) outLines.push(`--   varying across repeats: ${notes.join(' | ')}`);
        gi += bestM;
      } else {
        outLines.push(`-- [instr ${reds[gi].st}]`);
        for (const s of reds[gi].kept) emitStmt(s);
        gi++;
      }
      if (outLines.length > MAX_LINES) { truncated = true; }
    }
    if (truncated) {
      outLines.push(`-- [output truncated at ${MAX_LINES} lines; remaining ${sections.indexOf(sec) < sections.length - 1 ? 'closures and' : ''} instructions suppressed]`);
      break;
    }
  }

  // 4. header
  const head = [];
  const st = meta.states !== undefined ? meta.states : null;
  head.push(`-- virtual instructions walked: ${st ?? '?'} | concrete statements: ${meta.real ?? '?'} | unresolved regions: ${meta.unresolved ?? '?'}`);
  if (meta.dropped && meta.dropped.length) {
    head.push(`-- dropped as symbolic noise: closures ${meta.dropped.map(d => `#${d.vmIndex}(${d.ir}/${d.real})`).join(', ')}`);
  }
  head.push('--');
  head.push('-- legend:');
  head.push('--   __tN   table captured from the VM dump (register file / state cells)');
  head.push('--   __txN  table created at runtime during lifting');
  head.push('--   -- ?   unresolved expression (operands stayed symbolic in the dump)');
  head.push('--   identical consecutive VM instructions are collapsed with a');
  head.push('--   varying-values summary (loop bodies the walk unrolled)');
  if (stringsUsed.size) {
    head.push('--');
    const strs = [...stringsUsed].slice(0, 40);
    head.push(`-- strings used (${stringsUsed.size}${stringsUsed.size > 40 ? ' shown 40' : ''}): ${strs.join(' ')}`);
  }
  head.push('');

  // 5. footer: unresolved shapes (what remains unknown)
  const shapes = new Map();
  for (const s of ir) {
    if (s && s.op === 'Unresolved' && typeof s.text === 'string') {
      const cu = cleanUnresolved(s.text);
      const disp = cu.kind === 'regwrite' ? `${cu.target} = ${cu.value}` : (cu.text || s.text);
      const key = disp.replace(/\d+/g, '#');
      shapes.set(key, (shapes.get(key) || 0) + 1);
    }
  }
  const foot = [];
  if (shapes.size) {
    foot.push('');
    foot.push('-- unresolved shapes (top):');
    const top = [...shapes.entries()].sort((a, b) => b[1] - a[1]).slice(0, 8);
    for (const [k, n] of top) foot.push(`--   x${n}  ${k}`);
  }

  return head.join('\n') + '\n' + outLines.join('\n') + '\n' + foot.join('\n') + '\n';
}

module.exports = { renderReadable, cleanUnresolved, frag };
