'use strict';
// instrument.js -- AST-based hook injection into obfuscated sources (and harvested
// chunks). Three edit families:
//   1. dispatch-head spin patch: progress/watchdog counter at every dispatch loop head
//   2. entry hooks: first statement of VM closures (pid attribution + skip support)
//   3. maker hooks: capture protos + enclosing locals at closure-maker binding sites
// Hooks are table-operations only (no calls, no locals): Luraph mixes stack-overflow
// probe depth into decryption keys, so the Lua stack shape must not change.

const { parse, lineOffsets, offsetAt, applyEdits, walk, parseLoc, childKeysOf } = require('./ast.js');

// ---- structural analysis ---------------------------------------------------

function isTruthyTrue(node) {
  if (!node) return true; // `while` without cond is not valid Luau; treat as true
  if (node.type === 'AstExprConstantNumber') return node.value !== 0;
  if (node.type === 'AstExprConstantString') return true;
  if (node.type === 'AstExprConstantNil') return false;
  return null; // symbolic
}

// Find dispatch loops: while(true), repeat..until(false), numeric-for and
// generic-for heads. One-shot repeat idioms (`repeat ... until true`, Luraph's
// `x % 2^32` NaN-guard normalization) are excluded entirely: they execute once,
// sit INSIDE handler bodies, and a spin check there would perturb
// handler-internal stack probes. Numeric/generic-fors are included because v15
// handlers use them (`for i=1,N do F=...end` decoders, `for k in T,N,nil do`
// table sweeps); a corrupted operand otherwise spins forever with zero
// observable progress (the "dark loop").
function findDispatchLoops(root, profile) {
  const out = [];
  const d = profile.dispatch || {};
  const stats = walk(root, n =>
    n.type === 'AstStatWhile' || n.type === 'AstStatRepeat' || n.type === 'AstStatFor' || n.type === 'AstStatForIn');
  for (const { node } of stats) {
    if (node.type === 'AstStatWhile' && d.whileTrue !== false) {
      const t = isTruthyTrue(node.condition);
      if (t === true || t === null) out.push({ node, kind: 'while', body: node.body });
      else if (t === false) out.push({ node, kind: 'while-dead', body: node.body });
    } else if (node.type === 'AstStatRepeat' && d.repeatFalse !== false) {
      const t = isTruthyTrue(node.condition);
      if (t === true) continue; // until true = one-shot idiom, not a dispatch loop
      out.push({ node, kind: 'repeat', body: node.body });
    } else if (node.type === 'AstStatFor') {
      out.push({ node, kind: 'for', body: node.body });
    } else if (node.type === 'AstStatForIn') {
      out.push({ node, kind: 'forin', body: node.body });
    }
  }
  // Patch budget: v15.2 payloads embed >1M decoder for-in sweeps; patching
  // every loop head is O(N^2) and bloats the source ~100x (which itself
  // perturbs stack-depth keys). Rank loops by dispatch-likelihood -- while and
  // repeat heads first (the VM shapes), then bigger bodies (nested VM
  // structure) -- and keep only the top `budget`. Unpatched loops still run
  // normally; stall detection stays live at the VM-shaped sites.
  const budget = (profile && profile.dispatch && profile.dispatch.patchBudget) || 60000;
  if (out.length > budget) {
    // O(1) weight: statement count of the loop body (nested VM structure has
    // many statements; decoder sweeps are one-liners). No per-loop subtree
    // walk -- that would be O(N^2) on v15.2's 1.5M loops.
    const rank = (l) => (l.kind === 'while' ? 2e9 : l.kind === 'repeat' ? 1e9 : 0) +
      ((l.body && l.body.body) ? l.body.body.length : 0);
    out.sort((a, b) => rank(b) - rank(a));
    out.length = budget;
  }
  return out;
}

// Enclosing function chain for each AST node (map node -> [fn, fn, ...] innermost last).
function enclosingFunctions(root) {
  const map = new Map();
  const stack = [];
  const rec = (n) => {
    if (!n || typeof n !== 'object') return;
    if (Array.isArray(n)) { n.forEach(rec); return; }
    if (n.type === 'AstExprFunction') stack.push(n);
    map.set(n, [...stack]);
    for (const k of Object.keys(n)) {
      const v = n[k];
      if (v && typeof v === 'object') {
        if (Array.isArray(v)) v.forEach(rec);
        else rec(v);
      }
    }
    if (n.type === 'AstExprFunction') stack.pop();
  };
  rec(root);
  return map;
}

// A "VM closure" candidate: function containing a dispatch loop. Returns {fn, param}.
// The hook key is the FIRST parameter (v15.x VM closures are `function(self,
// ...)`: the handler/state table comes first and is always passed; later
// params are frequently nil at entry, which would make `__PA[nil]` writes
// raise "table index is nil").
function vmClosureFor(loopNode, encFnMap) {
  const chain = encFnMap.get(loopNode) || [];
  for (let i = chain.length - 1; i >= 0; i--) {
    const fn = chain[i];
    const param = (fn.args && fn.args[0] && fn.args[0].name) || null;
    if (param) return { fn, param, depth: chain.length - 1 - i };
  }
  return null;
}

// Free variables (upvalue candidates) of a function: locals referenced that are
// declared OUTSIDE the function. Returns unique names.
function freeVariables(fn) {
  const inner = new Set();
  walk(fn, n => {
    if (n.type === 'AstStatLocal' || n.type === 'AstStatLocalFunction') {
      for (const v of n.vars || n.variables || []) if (v.name) inner.add(v.name);
    }
  });
  const frees = [];
  const seen = new Set();
  walk(fn, (n, parent, key) => {
    if (n.type === 'AstExprLocal' && n.name && !inner.has(n.name) && !seen.has(n.name)) {
      // parameter shadowing: skip names that are the fn's own args
      seen.add(n.name);
      frees.push(n.name);
    }
  });
  return frees;
}

// ---- hook text -------------------------------------------------------------

// Site tracking: each dispatch site / entry site tags itself into __SPIN.s /
// __SPIN.e right before the watchdog may fire. spinWatch logs the tags in its
// heartbeat, so a run that vanishes into a loop shape we cannot patch (tail-call
// ping-pong, self-referential __index chains) still reports the LAST active
// dispatch site and the LAST entered closure -- enough to extract and analyze
// the exact function that went dark. Site ids are allocated by instrument() and
// registered in SITE_NAMES (exported via instrument's `sites` result field).
let SITE_SEQ = 0;
const SITE_NAMES = {};
function nextSite(name) {
  SITE_SEQ += 1;
  SITE_NAMES[SITE_SEQ] = name;
  return SITE_SEQ;
}

function spinPatchText(siteId) {
  // All harness state lives in the getgenv() table (NOT the chunk env): the
  // anti-tamper environment scan walks getfenv() tables and crashes on
  // tool-specific global names (__PA/__SPIN/__PID/... were literally in its
  // blacklist hash table). getgenv is a function value, so its return table is
  // never scanned.
  return `local __ZG=getgenv and getgenv();if __ZG and __ZG.ZSPIN then __ZG.ZSPIN.s=${siteId};__ZG.ZSPIN.n=__ZG.ZSPIN.n+1;if __ZG.ZSPIN.f and __ZG.ZSPIN.n>=__ZG.ZSPIN.step then __ZG.ZSPIN.f()end;end;`;
}

function entryHookText(keyExpr, siteTag, siteId) {
  const k = `(${keyExpr} or "${siteTag}")`;
  return `local __ZG=getgenv and getgenv();if __ZG and __ZG.ZSPIN then __ZG.ZSPIN.e=${siteId};`
    + `if not __ZG.ZPID[${k}] then __ZG.ZPID.n=__ZG.ZPID.n+1;__ZG.ZPID[${k}]=__ZG.ZPID.n;end;`
    + `__ZG.ZENT.n=__ZG.ZENT.n+1;__ZG.ZENT[__ZG.ZENT.n%64]=__ZG.ZPID[${k}];__ZG.ZPLAST[__ZG.ZPID[${k}]]=__ZG.ZENT.n;`
    + `if __ZG.ZSKIPP[__ZG.ZPID[${k}]] then return end;end;`;
}

// State hook: inserted at the END of the VM closure's top-level local
// declarations (right before the dispatch loop), it snapshots the decoded VM
// state (pc/mode/regs/instruction-table refs) into the proto record. This is
// what the lifter needs: the entry hook runs BEFORE `local ... = r:Qy()`, so
// the state locals do not exist yet at body start; the state hook runs after
// they are bound. Table-ops only: a counter + field writes, no calls, no
// locals. Up to 8 entries PER SITE are kept -- the counter is per hook site
// (`q<siteId*100+entry>_<name>`), because one proto record is shared by many
// hook sites (every dispatch loop of every closure keyed on the same handler
// table) and a single global counter would evict later closures' snapshots
// before they ever fire.
function stateHookText(protoExpr, localNames, siteId = 1) {
  if (!localNames.length) return '';
  const key = `(${protoExpr})`;
  const ctr = `qn${siteId}`;
  const sets = localNames.map(n => `getgenv().ZPA[${key}]['q${siteId * 100}'..getgenv().ZPA[${key}].${ctr}..'_${n}']=${n};`).join('');
  return `if getgenv().ZPA[${key}] then `
    + `getgenv().ZPA[${key}].${ctr}=(getgenv().ZPA[${key}].${ctr} or 0)+1;`
    + `if getgenv().ZPA[${key}].${ctr}<=8 then ${sets} end;`
    + `end;`;
}

// One-shot TAIL hook for VM dispatch loops: fires exactly once (first loop
// exit/iteration end -- i.e. AFTER the loop's first iteration decoded its
// tables), then goes dormant with a single boolean check. A counter-driven
// tail hook in a decode workhorse function costs table ops on every one of
// its millions of iterations and burns the run's time budget before the VM
// even starts (measured: son's capture died at TIME_BUDGET with it).
function tailHookText(protoExpr, localNames, siteId = 1) {
  if (!localNames.length) return '';
  const key = `(${protoExpr})`;
  const ctr = `qn${siteId}`;
  const sets = localNames.map(n => `getgenv().ZPA[${key}]['q${siteId * 100}'..getgenv().ZPA[${key}].${ctr}..'_${n}']=${n};`).join('');
  return `if getgenv().ZPA[${key}] and not getgenv().ZSPIN.t${siteId} then getgenv().ZSPIN.t${siteId}=true;`
    + `getgenv().ZPA[${key}].${ctr}=(getgenv().ZPA[${key}].${ctr} or 0)+1;`
    + `if getgenv().ZPA[${key}].${ctr}<=8 then ${sets} end; end;`;
}

// Collect the names of top-level locals declared in a function body before the
// given statement (the dispatch loop): the VM state variables. luau-ast emits
// AstStatLocal variable lists under `vars`.
function stateLocalsBefore(fnBody, beforeStmt) {
  const names = [];
  for (const st of (fnBody && fnBody.body) || []) {
    if (st === beforeStmt) break;
    if (st.type === 'AstStatLocal') {
      for (const v of st.vars || st.variables || []) if (v.name) names.push(v.name);
    }
  }
  return names;
}
function makerHookText(protoExpr, tag, caps) {
  const capParts = (caps || []).map(c => `getgenv().ZPA[${protoExpr}].${c}=${c};`).join('');
  return `if ${protoExpr}~=nil and not getgenv().ZPA[${protoExpr}] then `
    + `getgenv().ZPA.n=getgenv().ZPA.n+1;getgenv().ZPA[${protoExpr}]={__seq=getgenv().ZPA.n,__maker="${tag}"};`
    + capParts + `end;`;
}

// Dispatch-head recognition (v15.x shapes, all verified against real builds):
//   A. op fetch from a local array by a local index: `local op=K[Z];if op<31 ...`
//      (the original validated rule; also covers buffer reads kept for parity)
//   B. binary dispatch tree with the opcode already in a local: `while i do
//      if C<=17 then ...` (this was the silent-spin gap: the main VM loop never
//      got a watchdog and replayed runs spun forever with no trace output)
//   C. derived-state dispatch: `local c,s,_=i<=5;if c ...` or
//      `local It,Kt,at,lt,Ct;if V<=93 ...` (decls/assignments, no calls, then if)
// Any head whose values contain a CALL is refused (decoder/decompressor loops
// call string.byte / decompress helpers; patching those corrupts stack-depth
// decryption keys), as is anything that does not match the shapes above.
function exprHasCall(node) {
  let has = false;
  walk(node, n => { if (n.type === 'AstExprCall' || n.type === 'AstExprMethodCall') has = true; });
  return has;
}

function isLocalCond(node) {
  if (!node) return false;
  if (node.type === 'AstExprLocal') return true;
  if (node.type === 'AstExprBinary' && node.op.startsWith('Compare')) {
    return (node.left && node.left.type === 'AstExprLocal') || (node.right && node.right.type === 'AstExprLocal');
  }
  if (node.type === 'AstExprUnary' && node.op === 'Not') return isLocalCond(node.expr);
  return false;
}

function isOpFetchHead(body) {
  const stmts = (body && body.body) || [];
  const first = stmts[0];
  if (!first) return false;
  // A: binary dispatch tree on a local condition
  if (first.type === 'AstStatIf') return isLocalCond(first.condition);
  if (first.type === 'AstStatExpr') return false;
  const values = first.values || [];
  const nextIsIf = Boolean(stmts[1] && stmts[1].type === 'AstStatIf');
  if (values.some(exprHasCall)) return false; // decoder/decompressor head: never patch
  if (first.type === 'AstStatLocal') {
    // A: index fetch head (validated rule)
    for (const v of values) {
      if (v.type === 'AstExprIndexExpr') {
        const obj = v.expr;
        const idx = v.index;
        if (obj && (obj.type === 'AstExprLocal' || obj.type === 'AstExprIndexName' || obj.type === 'AstExprIndexExpr')
          && idx && idx.type === 'AstExprLocal') return true;
      }
    }
    // C: derived-state dispatch needs an if right after
    if (!nextIsIf) return false;
    if (!values.length) return true; // `local It,Kt,at,lt,Ct;if V<=93 ...`
    return values.every(v => isLocalCond(v) || v.type === 'AstExprBinary');
  }
  if (first.type === 'AstStatAssign') {
    if (!nextIsIf) return false;
    return true; // plain assignment then if = derived dispatch
  }
  return false;
}

// ---- main instrumentation --------------------------------------------------

// Single-traversal scan: collects dispatch-loop candidates AND their enclosing
// function chains in ONE walk. v15.2 payloads embed >1.5M loops; two full
// walks (loops + enclosing-functions over every node) cost ~100s combined.
// Chains are stored only for loop nodes -- that is all vmClosureFor needs.
// This walk ALSO performs the normalizeAst field-aliasing (parse runs with
// normalize:false): one traversal instead of two on multi-million-node ASTs.
function scanAst(root, profile) {
  const loopChains = new Map();   // loop node -> enclosing fn chain (innermost last)
  const loops = [];
  const stack = [];
  const d = (profile && profile.dispatch) || {};
  const rec = (n) => {
    if (!n || typeof n !== 'object') return;
    if (Array.isArray(n)) { n.forEach(rec); return; }
    // normalizeAst aliasing (kept from ast.js; parse ran with normalize:false)
    const t0 = n.type;
    if (t0 === 'AstExprLocal' && n.name === undefined && n.local && n.local.name !== undefined) n.name = n.local.name;
    else if (t0 === 'AstStatIf') {
      if (n.body === undefined && n.thenbody) n.body = n.thenbody;
      if (n.elseBody === undefined && n.elsebody !== undefined) n.elseBody = n.elsebody;
    } else if (t0 === 'AstStatReturn' && n.values === undefined && n.list) n.values = n.list;
    else if (t0 === 'AstStatCompoundAssign' && n.variable === undefined && n.var) n.variable = n.var;
    else if (t0 === 'AstStatForIn' && n.exprs === undefined && n.values) n.exprs = n.values;
    else if (t0 === 'AstStatFor') {
      if (n.start === undefined && n.from) n.start = n.from;
      if (n.end === undefined && n.to) n.end = n.to;
    }
    const isFn = n.type === 'AstExprFunction';
    if (isFn) stack.push(n);
    let isLoop = false;
    if (n.type === 'AstStatWhile' && d.whileTrue !== false) {
      const t = isTruthyTrue(n.condition);
      if (t === true || t === null) { loops.push({ node: n, kind: 'while', body: n.body }); isLoop = true; }
      else if (t === false) { loops.push({ node: n, kind: 'while-dead', body: n.body }); isLoop = true; }
    } else if (n.type === 'AstStatRepeat' && d.repeatFalse !== false) {
      const t = isTruthyTrue(n.condition);
      if (t !== true) { loops.push({ node: n, kind: 'repeat', body: n.body }); isLoop = true; }
    } else if (n.type === 'AstStatFor') {
      loops.push({ node: n, kind: 'for', body: n.body }); isLoop = true;
    } else if (n.type === 'AstStatForIn') {
      loops.push({ node: n, kind: 'forin', body: n.body }); isLoop = true;
    }
    if (isLoop) loopChains.set(n, stack.slice());
    for (const k of childKeysOf(n)) {
      const v = n[k];
      if (v && typeof v === 'object') rec(v);
    }
    if (isFn) stack.pop();
  };
  rec(root);
  // Patch budget, adaptive to the payload's loop count (operating points
  // measured on the real corpus):
  //   <= 60k loops  -> patch ALL (son: 26k; cutting any blinds the watchdog --
  //                    dispatch volume then runs in unpatched loops: no spin
  //                    calls, no timecheck, no milestones, no stall dumps)
  //   <= 200k loops -> 60000 (fixture: 155k loops captures fine at 60000)
  //   >  200k loops -> 8000 (v15.2: 1.5M loops; the VM whiles survive the
  //                    ranking, and the proven capture ran at 8000)
  // While/repeat heads always outrank for/forin sweeps in the cap.
  const total = loops.length;
  const budget = (d && d.patchBudget) || (total <= 60000 ? Math.max(4000, total) : total <= 200000 ? 60000 : 8000);
  if (loops.length > budget) {
    const rank = (l) => (l.kind === 'while' ? 2e9 : l.kind === 'repeat' ? 1e9 : 0) +
      ((l.body && l.body.body) ? l.body.body.length : 0);
    loops.sort((a, b) => rank(b) - rank(a));
    loops.length = budget;
  }
  return { loops, loopChains };
}

function instrument(source, profile, opts = {}) {
  // normalize:false: scanAst's combined walk performs the field aliasing, so
  // multi-million-node v15.x ASTs are traversed once, not twice
  const { json, errors } = parse(source, opts.tmpDir, { normalize: false });
  if (!json) return { ok: false, errors, patched: source, dispatchers: [], entries: [], makers: [] };
  const offs = lineOffsets(source);
  const { loops, loopChains } = scanAst(json.root, profile);
  const edits = [];
  const dispatchers = [];
  const entries = [];
  const makers = [];
  const seenEntry = new Set();

  // Deep-hook mode (DIAGNOSTIC ONLY): tag every function entry so loop-free
  // spins (tail-call ping-pong, metamethod chains) drive the watchdog too.
  // Wrappers add transient frames, which stack-depth decryption keys are
  // sensitive to -- never enable for harvest runs.
  const deepFnSites = [];
  if (opts.deepHooks) {
    for (const { node } of walk(json.root, n => n.type === 'AstExprFunction' || n.type === 'AstStatLocalFunction' || (n.type === 'AstStatFunction'))) {
      const fn = node.type === 'AstExprFunction' ? node : node.func;
      if (!fn || !fn.body || !fn.body.location) continue;
      const fLoc = parseLoc(fn.body.location);
      if (!fLoc) continue;
      const at = offsetAt(source, offs, fLoc.begin.line, fLoc.begin.column);
      deepFnSites.push(at);
    }
    for (const at of new Set(deepFnSites)) {
      const siteId = nextSite(`fn@${opts.tag || ''}@${at}`);
      edits.push({ pos: at, len: 0, text: spinPatchText(siteId) });
    }
  }

  for (const loop of loops) {
    const loc = parseLoc(loop.node.location);
    if (!loc) continue;
    const bodyStart = offsetAt(source, offs, loc.begin.line, loc.begin.column);
    // numeric-for / generic-for heads are always dispatched (decode handlers,
    // table sweeps); while/repeat need one of the recognized dispatch-head
    // shapes (see isOpFetchHead)
    const isDispatchHead = (loop.kind === 'for' || loop.kind === 'forin') ? true : isOpFetchHead(loop.body);
    dispatchers.push({ at: bodyStart, kind: loop.kind, spin: isDispatchHead });
    // spin patch ONLY at op-fetch dispatch heads (see isOpFetchHead)
    if (isDispatchHead && opts.spinPatches !== false) {
      const siteId = nextSite(`disp@${opts.tag || ''}@${bodyStart}(${loop.kind})`);
      edits.push({ pos: bodyStart, len: 0, text: spinPatchText(siteId) });
    }

    // entry hook: first statement of the innermost enclosing named-param function
    const vmc = vmClosureFor(loop.node, loopChains);
    if (vmc && vmc.fn.body && vmc.fn.body.location) {
      const fnLoc = parseLoc(vmc.fn.body.location);
      if (fnLoc) {
        const stmtAt = offsetAt(source, offs, fnLoc.begin.line, fnLoc.begin.column);
        const key = `${stmtAt}`;
        if (!seenEntry.has(key)) {
          seenEntry.add(key);
          const tag = `disp@${opts.tag || ''}@${stmtAt}`;
          const siteId = nextSite(`entry@${opts.tag || ''}@${stmtAt}`);
          entries.push({ at: stmtAt, keyExpr: vmc.param, siteId });
          makers.push({ at: stmtAt, tag });
          // composite edit: entry hook + maker hook in one insertion
          edits.push({ pos: stmtAt, len: 0, text: entryHookText(vmc.param, tag, siteId) + makerHookText(vmc.param, tag, []) });
        }
        // state hook: right before this dispatch loop, snapshot the top-level
        // VM state locals (decoded pc/regs/instruction tables) into __PA --
        // AND at the loop TAIL: the first head firing happens BEFORE the
        // loop's first iteration, so tables the loop builds (the decoded
        // instruction/opcode tables) are still nil there; the tail firing
        // captures them decoded. Same per-site counter: entries 1..8 span
        // head+tail firings, and the binder's per-name merge takes the first
        // non-nil value (the tail's).
        if (!seenEntry.has(key + ':state') && opts.stateHooks !== false) {
          seenEntry.add(key + ':state');
          const loopLoc = parseLoc(loop.node.location);
          if (loopLoc) {
            const loopAt = offsetAt(source, offs, loopLoc.begin.line, loopLoc.begin.column);
            const localNames = stateLocalsBefore(vmc.fn.body, loop.node);
            // Also snapshot the closure's FREE variables (upvalues): v14.x/v15.0
            // dispatchers read the register/state tables through upvalues set
            // by the CALLER, so locals-only capture records hold scalars only
            // and the lift stays symbolic. The binder already merges capture
            // fields per name including free variables.
            const seenNames = new Set(localNames);
            const upNames = [];
            for (const u of freeVariables(vmc.fn)) {
              if (!seenNames.has(u) && /^[A-Za-z_]\w*$/.test(u)) { seenNames.add(u); upNames.push(u); }
              if (localNames.length + upNames.length >= 48) break;
            }
            const names = localNames.concat(upNames);
            if (names.length) {
              // per-site counter id so each hook site keeps its own snapshots
              const stateSiteId = nextSite(`state@${opts.tag || ''}@${stmtAt}`);
              edits.push({ pos: loopAt, len: 0, text: stateHookText(vmc.param, names, stateSiteId) });
              entries.push({ at: stmtAt, keyExpr: vmc.param, stateHook: true, locals: names, siteId: stateSiteId });
              // tail hook: end of the loop body block (before its `end`) --
              // ONLY for `while true` / `repeat ... until false` dispatch
              // slices (the VM shapes). Decode workhorse whiles run millions
              // of iterations; even a one-shot hook's dormant check there
              // measurably delays the decode past the run's time budget.
              // Tail hooks fire for while/repeat TRUE-form slices AND numeric
              // `for` dispatchers (v14.7/v14.8 build their register/state
              // tables inside for-loops; without the tail firing those tables
              // never reach the capture record and the lift stays symbolic).
              // The hook is one-shot (per-site sentinel), so decode workhorse
              // cost stays bounded to one extra table-op per patched site.
              const condTrue = loop.node.condition && (loop.node.condition.type === 'AstExprConstantBool'
                ? Boolean(loop.node.condition.value)
                : (loop.node.condition.type === 'AstExprUnary' && loop.node.condition.op === 'Not' && loop.node.condition.expr && loop.node.condition.expr.type === 'AstExprConstantNil'));
              const tailEligible = (loop.kind === 'while' && condTrue)
                || (loop.kind === 'repeat' && !condTrue)
                || (loop.kind === 'for');
              if (tailEligible && opts.tailHooks !== false) {
                const bodyLoc = loop.node.body && parseLoc(loop.node.body.location);
                // A `return` must stay the last statement of its block: if the
                // body ends with one, insert the hook BEFORE the return instead
                // of after it (inserting after broke compile on v15.2 minified
                // dispatchers whose bodies end in `return false,false;`).
                const bodyStmts = (loop.node.body && loop.node.body.body) || [];
                const lastStmt = bodyStmts[bodyStmts.length - 1];
                let tailAt = null;
                if (lastStmt && lastStmt.type === 'AstStatReturn' && parseLoc(lastStmt.location)) {
                  const retLoc = parseLoc(lastStmt.location);
                  tailAt = offsetAt(source, offs, retLoc.begin.line, retLoc.begin.column);
                } else if (bodyLoc && bodyLoc.end) {
                  tailAt = offsetAt(source, offs, bodyLoc.end.line, bodyLoc.end.column);
                }
                if (tailAt !== null) {
                  edits.push({ pos: tailAt, len: 0, text: tailHookText(vmc.param, names, stateSiteId) });
                }
              }
            }
          }
        }
      }
    }
  }

  const patched = edits.length ? applyEdits(source, edits) : source;
  return { ok: true, errors: [], patched, dispatchers, entries, makers, edits: edits.length, ast: json, sites: { ...SITE_NAMES } };
}

module.exports = { instrument, findDispatchLoops, enclosingFunctions, freeVariables, spinPatchText, entryHookText, makerHookText, stateHookText, stateLocalsBefore };
