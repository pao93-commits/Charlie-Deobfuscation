'use strict';
// lifter.js -- devirtualization engine: symbolic re-execution of the VM's own
// handler code over the runtime dump (fresh implementation; see DESIGN.md).
//
// Core idea (validated against three reference implementations): Luraph
// randomizes handler code per build, so semantics are DISCOVERED, never
// hardcoded. luasym executes handler ASTs with concrete dump data and symbolic
// registers, logging every branch decision; Stepper enumerates all paths of one
// virtual instruction by flipping decisions; Program walks the state graph
// (SCCP-style with register facts) and emits per-instruction IR.

const { parse, walk, parseLoc, childKeysOf } = require('./ast.js');
const { LTable, Buf } = require('./dump.js');
const { stateLocalNames } = require('./bindings.js');

// ---------------------------------------------------------------------------
// Known environment globals: standard Luau library + the Roblox surface these
// payloads touch. A bare reference to one of these (e.g. `t[5] = pcall` in VM
// setup, or `game.Players`) is REAL, recoverable state -- resolving it to
// {__builtin: name} keeps it concrete instead of an opaque symbol.
// ---------------------------------------------------------------------------
const KNOWN_GLOBALS = new Set([
  'pcall', 'xpcall', 'error', 'assert', 'type', 'typeof', 'tostring', 'tonumber',
  'rawget', 'rawset', 'rawequal', 'rawlen', 'setmetatable', 'getmetatable',
  'select', 'unpack', 'next', 'pairs', 'ipairs', 'print', 'warn',
  'math', 'string', 'table', 'bit32', 'buffer', 'utf8', 'os', 'coroutine', 'task',
  'game', 'workspace', 'script', 'Enum', 'tick', 'time', 'wait', 'spawn', 'delay',
  'require', 'collectgarbage', '_G', '_VERSION', 'shared', 'self',
  'getfenv', 'setfenv', 'newproxy',
  'Number', 'Vector2', 'Vector3', 'CFrame', 'Color3', 'Instance', 'Random', 'DateTime',
  // namespace roots that support dotted member access (string.byte, game.Join, ...)
  'Vector2int16', 'Region3', 'Ray', 'TweenInfo', 'PhysicalProperties', 'Faces', 'Axes',
]);
const NS_ROOTS = new Set([
  'string', 'math', 'table', 'bit32', 'buffer', 'utf8', 'os', 'coroutine', 'task',
  'game', 'workspace', 'script', 'Enum', 'Number', 'Vector2', 'Vector3', 'CFrame',
  'Color3', 'Instance', 'Random', 'DateTime', '_G',
]);

// ---------------------------------------------------------------------------
// Symbolic value model
// ---------------------------------------------------------------------------

let SYM_ID = 0;
// Constant-folding binary evaluation over raw VALUES (not AST nodes): shared
// by evalBinary and compound assignments. `fallback()` produces the symbolic
// result for operand pairs that cannot fold (And/Or short-circuit there).
function applyArith(op, a, b, fallback) {
  const bothConst = isConst(a) && isConst(b);
  if (op === 'And') return truthy(a) ? b : a;
  if (op === 'Or') return truthy(a) ? a : b;
  if (op === 'CompareNotEq' || op === 'CompareEq') {
    if (bothConst) return (op === 'CompareEq') === luaEq(a, b);
    return fallback();
  }
  if (['CompareLt', 'CompareLe', 'CompareGt', 'CompareGe'].includes(op)) {
    if (bothConst) {
      const [x, y] = [toNum(a), toNum(b)];
      switch (op) {
        case 'CompareLt': return x < y;
        case 'CompareLe': return x <= y;
        case 'CompareGt': return x > y;
        case 'CompareGe': return x >= y;
      }
    }
    return fallback();
  }
  if (bothConst && ['Add', 'Sub', 'Mul', 'Div', 'FloorDiv', 'Mod', 'Pow'].includes(op)) {
    const [x, y] = [toNum(a), toNum(b)];
    switch (op) {
      case 'Add': return x + y;
      case 'Sub': return x - y;
      case 'Mul': return x * y;
      case 'Div': return x / y;
      case 'FloorDiv': return Math.floor(x / y);
      case 'Mod': return ((x % y) + y) % y;
      case 'Pow': return Math.pow(x, y);
    }
  }
  if (op === 'Concat' && bothConst) return toStr(a) + toStr(b);
  return fallback();
}

class Sym {
  constructor(kind, info = '') { this.id = ++SYM_ID; this.kind = kind; this.info = info; }
  toString() { return `s${this.id}(${this.kind}${this.info ? ':' + this.info : ''})`; }
}
const symReg = (r) => new Sym('reg', String(r));
const symExpr = (text) => new Sym('expr', text);

// IR expression text helpers (readable Luau fragments)
const E = {
  num(n) { return String(n); },
  str(s) { return JSON.stringify(s); },
  name(n) { return /^[A-Za-z_][A-Za-z0-9_]*$/.test(n) ? n : `_${n}`; },
};

// ---------------------------------------------------------------------------
// luasym: symbolic interpreter over luau-ast JSON
// ---------------------------------------------------------------------------

class LuaSym {
  constructor({ dump, emit, decisions, facts, deadline }) {
    this.dump = dump;          // dump model (protos/tables/overrides)
    this.emit = emit || (() => {});   // IR statement sink
    this.decisions = decisions || []; // decision log [{id, cond, taken}]
    this.facts = facts || new Map();  // symbolic register -> constant fact
    this.scopes = [new Map()];        // lexical scopes: name -> value
    this.globals = new Map();
    this.irDeclared = new Set();      // names already emitted with `local`
    this.tableNames = new Map();      // synthetic table ref -> bound local name
    this.skipIR = new Set();          // VM state names: assignments are mechanics
    this.lastCall = null;             // {fnv, args} of the most recent call
    this.pathDepth = 0;
    this.steps = 0;
    this.maxSteps = 2_000_000;
    // wall-clock deadline for ONE symbolic execution: nil-slot semantics let
    // decode sweeps run their full length (70k+ iterations x 2M step cap),
    // which can wedge a single state for minutes. Checked every 256 steps.
    this.deadline = deadline || 0;
    this.errors = [];
  }

  pushScope() { this.scopes.push(new Map()); }
  popScope() { this.scopes.pop(); }
  getVar(name) {
    for (let i = this.scopes.length - 1; i >= 0; i--) {
      const v = this.scopes[i].get(name);
      if (v !== undefined) return v;
    }
    return this.globals.get(name);
  }
  setVar(name, v) {
    for (let i = this.scopes.length - 1; i >= 0; i--) {
      if (this.scopes[i].has(name)) { this.scopes[i].set(name, v); return; }
    }
    this.globals.set(name, v);
  }

  // decision point: log and (optionally) force the taken branch.
  decide(condNode, condValue, forced) {
    const id = this.decisions.length;
    this.decisions.push({ id, cond: condText(condNode), value: condValue, taken: forced !== undefined ? forced : truthy(condValue) });
    return forced !== undefined ? forced : truthy(condValue);
  }

  // ---- expression evaluation ------------------------------------------------
  eval(node) {
    if (!node) return null;
    switch (node.type) {
      case 'AstExprConstantNil': return null;
      case 'AstExprConstantBool': return Boolean(node.value);
      case 'AstExprConstantNumber': return node.value;
      case 'AstExprConstantString': return decodeConstString(node.value);
      case 'AstExprLocal': {
        const v = this.getVar(node.name);
        if (v === undefined) return new Sym('upval', node.name);
        return v;
      }
      case 'AstExprGlobal': {
        const g = this.globals.get(node.global);
        if (g === undefined) {
          // known stdlib/Roblox globals stay concrete (render as their name)
          if (KNOWN_GLOBALS.has(node.global)) return { __builtin: node.global };
          return new Sym('global', node.global);
        }
        return g;
      }
      case 'AstExprIndexName': {
        const obj = this.eval(node.expr);
        return this.index(obj, node.index, node);
      }
      case 'AstExprIndexExpr': {
        const obj = this.eval(node.expr);
        const idx = this.eval(node.index);
        return this.index(obj, idx, node);
      }
      case 'AstExprCall': {
        const vals = this.evalCall(node);
        return vals && vals.length ? vals[0] : null;
      }
      case 'AstExprFunction': return { __luafn: node, env: this.scopes.slice() };
      case 'AstExprBinary': return this.evalBinary(node);
      case 'AstExprUnary': {
        const v = this.eval(node.expr);
        if (isConst(v)) {
          if (node.op === 'Not') return !truthy(v);
          if (node.op === 'Minus') return -toNum(v);
          if (node.op === 'Len') return v instanceof LTable ? (v.arr.size || 0) : (typeof v === 'string' ? v.length : 0);
        }
        return new Sym('unary', node.op + ' ' + exprText(node.expr));
      }
      case 'AstExprGroup': return this.eval(node.expr);
      case 'AstExprVarargs': return new Sym('vararg');
      case 'AstExprIfElse': {
        const c = this.eval(node.condition);
        return this.decide(node.condition, c) ? this.eval(node.trueExpr) : this.eval(node.falseExpr);
      }
      case 'AstExprTable': {
        const t = new LTable(-1);
        for (const item of node.items || []) {
          if (item.type === 'AstExprTableItem') {
            if (item.key) {
              const k = this.eval(item.key);
              const v = this.eval(item.value);
              if (k !== null && k !== undefined) t.set(k, v);
            } else {
              t.set(t.arr.size + 1, this.eval(item.value));
            }
          }
        }
        return t;
      }
      case 'AstExprTypeAssertion': return this.eval(node.expr);
      case 'AstExprError': return new Sym('error');
      default: return new Sym('unsupported', node.type);
    }
  }

  index(obj, key, node) {
    if (obj instanceof LTable) {
      // execute lazy decoder naturally: dump tables are concrete
      const v = obj.get(key);
      if (v !== undefined) {
        // {__globalRef} markers come from statically-evaluated handler tables
        // ([99]=game): resolve through the interpreter's captured globals
        if (v && typeof v === 'object' && v.__globalRef) {
          const g = this.globals.get(v.__globalRef);
          return g !== undefined ? g : new Sym('global', v.__globalRef);
        }
        return v;
      }
      // force-decoded constants from the oracle override (keyed "tableId:key")
      if (obj.id >= 0 && this.dump && this.dump.overrides) {
        const ov = this.dump.overrides.get(`${obj.id}:${typeof key === 'string' ? 's:' + key : key}`);
        if (ov !== undefined) return ov;
      }
      // absent slot: Lua semantics. A captured table snapshot reflects the
      // exact state at dump time -- a slot it does not contain IS nil (the
      // decoder writes it later; `if not U[23303]` reads real nil). Only a
      // TRUNCATED snapshot (entry cap hit) makes absence unknown -> symbolic.
      if (obj.truncated) return new Sym('nilindex', `${tableRef(obj)}[${exprKey(key)}]`);
      return null;
    }
    if (typeof obj === 'string') {
      if (key === 'len') return () => obj.length;
      return new Sym('strlib', key);
    }
    if (obj && typeof obj === 'object' && obj.__builtin && NS_ROOTS.has(obj.__builtin) && typeof key === 'string') {
      // dotted member of a known namespace: string.byte, bit32.bxor, game.Join...
      return { __builtin: obj.__builtin + '.' + key };
    }
    if (obj === null || obj === undefined) {
      this.errors.push(`nil index [${exprKey(key)}] at ${locOf(node)}`);
      return new Sym('nilindex', exprKey(key));
    }
    return new Sym('index', exprText(node));
  }

  evalBinary(node) {
    const a = this.eval(node.left);
    const b = this.eval(node.right);
    return applyArith(node.op, a, b, () => {
      if (node.op === 'And') return truthy(a) ? b : a;
      if (node.op === 'Or') return truthy(a) ? a : b;
      return new Sym(node.op.startsWith('Compare') ? 'cmp' : 'binop', exprText(node));
    });
  }

  evalCall(node) {
    this.lastCall = null;
    // method calls (`a:b(c)`) carry self via node.self; the receiver is the
    // first argument of the invoked function
    if (node.self && node.func && node.func.type === 'AstExprIndexName') {
      const recv = this.eval(node.func.expr);
      const fnv = this.index(recv, node.func.index, node.func);
      const args = [recv];
      for (const a of node.args || []) args.push(this.eval(a));
      const vals = this.callValue(fnv, args, node);
      this.lastCall = { fnv, args, mechanic: Boolean(fnv && (fnv.__luafn || fnv.__closure !== undefined)) };
      return vals;
    }
    const fnv = this.eval(node.func);
    const args = (node.args || []).map(a => this.eval(a));
    const vals = this.callValue(fnv, args, node);
    this.lastCall = { fnv, args, mechanic: Boolean(fnv && (fnv.__luafn || fnv.__closure !== undefined)) };
    return vals;
  }

  callValue(fnv, args, node) {
    if (typeof fnv === 'function') return fnv(args) || [null];
    if (fnv && fnv.__luafn) {
      const fnode = fnv.__luafn;
      this.pushScope();
      const params = (fnode.args || []).map(a => a.name);
      params.forEach((p, i) => this.scopes[this.scopes.length - 1].set(p, args[i] !== undefined ? args[i] : null));
      if (fnode.vararg) this.scopes[this.scopes.length - 1].set('...', args.slice(params.length));
      const rets = this.execBlock(fnode.body, { collectReturns: true });
      this.popScope();
      return rets || [null];
    }
    if (fnv && fnv.__builtin) {
      const b = tryBuiltin(fnv.__builtin, args);
      if (b) return b;
      return [new Sym('builtin', fnv.__builtin)];
    }
    if (fnv && fnv.__closure !== undefined) {
      // VM closure from dump: symbolic
      return [new Sym('vmcall', String(fnv.__closure))];
    }
    // builtins executed concretely where semantics are known
    // fmtVal renders tables/builtins/closures readably; String() would leak
    // "[object Object]" into unresolved texts (observed as `call:[object Object]`)
    const name = fnv instanceof Sym ? String(fnv.info ?? fmtVal(fnv)) : fmtVal(fnv);
    const builtin = tryBuiltin(name, args);
    if (builtin) return builtin;
    return [new Sym('call', name)];
  }

  // ---- statement execution ---------------------------------------------------
  execBlock(block, opts = {}) {
    const returns = [];
    if (block && Array.isArray(block.body)) {
      return this.execStmtList(block.body, returns, opts);
    }
    if (Array.isArray(block)) {
      return this.execStmtList(block, returns, opts);
    }
    // a bare statement node (e.g. an elseif chain passed as elseBody): execute
    // it as one statement instead of iterating its (block-typed) .body
    if (block && block.type && block.type !== 'AstStatBlock') {
      return this.execStmtList([block], returns, opts);
    }
    return opts.collectReturns ? returns : undefined;
  }

  execStmtList(stmts, returns, opts) {
    for (const st of stmts) {
      this.steps++;
      if (this.steps > this.maxSteps) { this.errors.push('step limit'); return opts.collectReturns ? returns : undefined; }
      if ((this.steps & 255) === 0 && this.deadline && Date.now() > this.deadline) {
        this.errors.push('state step deadline');
        return opts.collectReturns ? returns : undefined;
      }
      this.curLoc = locOf(st);   // diagnostic anchor for unresolved emits
      const r = this.execStmt(st, opts);
      if (r && r.__return) { returns.push(...r.values); return returns; }
      if (r && r.__break) return opts.collectReturns ? returns : r;
    }
    return opts.collectReturns ? returns : undefined;
  }

  execStmt(st, opts = {}) {
    switch (st.type) {
      case 'AstStatLocal': {
        // multi-return expansion: `local a, b, c = f()` binds every return
        // value (the VM's state setup does exactly this with 13+ locals)
        const vars = st.vars || st.variables || [];
        const values = [];
        for (const v of st.values || []) {
          if (v.type === 'AstExprCall') values.push(...this.evalCall(v));
          else values.push(this.eval(v));
        }
        vars.forEach((v, i) => {
          this.assign({ type: 'AstExprLocal', name: v.name, local: v }, values[i] !== undefined ? values[i] : null);
        });
        return undefined;
      }
      case 'AstStatAssign': {
        const targets = st.vars || st.variables || [];
        const values = [];
        for (const v of st.values || []) {
          if (v.type === 'AstExprCall') values.push(...this.evalCall(v));
          else values.push(this.eval(v));
        }
        targets.forEach((target, i) => {
          this.assign(target, values[i] !== undefined ? values[i] : null);
        });
        return undefined;
      }
      case 'AstStatCompoundAssign': {
        const cur = this.eval(st.variable);
        const rhs = this.eval(st.value);
        // apply the arithmetic DIRECTLY on the values -- wrapping them in
        // pseudo-AST nodes makes eval() fall through to its default branch
        // and return a Sym, losing every concrete pc value (e += 1 -> Sym)
        const combined = applyArith(compoundOp(st.op), cur, rhs, () => new Sym('binop', exprText(st.variable) + ' ' + compoundOp(st.op) + ' ' + exprText(st.value)));
        this.assign(st.variable, combined);
        return undefined;
      }
      case 'AstStatExpr': {
        const call = st.expr;
        if (call.type === 'AstExprCall') {
          this.evalCall(call);
          // IR: statement-level calls to KNOWN functions with readable args
          // are payload-level operations (print(...), bit32.bxor(...), ...).
          // VM-internal closures (__luafn/__closure) are mechanics: skipped.
          const lc = this.lastCall;
          if (lc && lc.fnv && lc.fnv.__builtin) {
            const args = [];
            let ok = true;
            for (const a of lc.args) { const t = irValueText(a); if (t === null) { ok = false; break; } args.push(t); }
            if (ok) this.emit({ op: 'Call', fn: lc.fnv.__builtin, args });
            else this.emit({ op: 'Unresolved', text: `call ${lc.fnv.__builtin}(<symbolic args>)`, guard: false });
          } else if (lc && !lc.mechanic && (lc.fnv instanceof Sym || lc.fnv === null || lc.fnv === undefined)) {
            this.emit({ op: 'Unresolved', text: `call ${exprText(call.func)}(...)`, guard: false });
          }
        } else {
          this.eval(call);
        }
        return undefined;
      }
      case 'AstStatIf': {
        const c = this.eval(st.condition);
        const taken = this.decide(st.condition, c);
        if (taken) this.execBlock(st.body, opts);
        else if (st.elseBody) this.execBlock(st.elseBody, opts);
        return undefined;
      }
      case 'AstStatWhile': {
        // execute bounded iterations (handlers are loop-free or bounded);
        // opts.loopGuard raises the bound for parent-scope materialization
        // (decode sweeps iterate over the whole bytecode buffer)
        let guard = 0;
        const loopCap = opts.loopGuard || 64;
        while (guard++ < loopCap) {
          const c = this.eval(st.condition);
          if (!this.decide(st.condition, c)) break;
          const r = this.execBlock(st.body, opts);
          if (r && r.__break) break;
          // __continue falls through to the next iteration
        }
        return undefined;
      }
      case 'AstStatRepeat': {
        let guard = 0;
        const loopCap = opts.loopGuard || 64;
        do {
          const r = this.execBlock(st.body, opts);
          if (r && r.__break) break;
          const c = this.eval(st.condition);
          if (this.decide(st.condition, c)) break;
        } while (++guard < loopCap);
        return undefined;
      }
      case 'AstStatNumericFor': {
        const start = toNum(this.eval(st.start));
        const end = toNum(this.eval(st.end));
        const step = st.step ? toNum(this.eval(st.step)) : 1;
        this.pushScope();
        let n = 0;
        const loopCap = opts.forGuard || 64;
        for (let i = start; step > 0 ? i <= end : i >= end; i += step) {
          if (n++ >= loopCap) break;   // decode sweeps can be 70k+; cap guards runaway symbolic ends
          this.scopes[this.scopes.length - 1].set(st.var.name, i);
          const r = this.execBlock(st.body, opts);
          if (r && r.__break) break;
        }
        this.popScope();
        return undefined;
      }
      case 'AstStatGenericFor': {
        // real execution: `for v in f, s, ctl do` calls f(s, ctl) each round
        // (the decode sweeps use this idiom over the bytecode buffer). With
        // forGuard raised this materializes the decoded instruction tables.
        const itv = this.eval(st.exprs && st.exprs[0]);
        const stv = this.eval(st.exprs && st.exprs[1]);
        const ctl0 = (st.exprs && st.exprs[2]) ? this.eval(st.exprs[2]) : null;
        if (itv instanceof Sym || itv === null || itv === undefined) {
          this.emit({ op: 'GenericFor', exprs: (st.exprs || []).map(x => fmtVal(x)) });
          return undefined;
        }
        const names = (st.vars || []).map(v => v.name);
        let ctl = ctl0;
        let guard = 0;
        const loopCap = opts.forGuard || 64;
        this.pushScope();
        while (guard++ < loopCap) {
          const rets = this.callValue(itv, [stv, ctl]) || [];
          if (rets[0] === null || rets[0] === undefined) break;
          ctl = rets[0];
          names.forEach((nm, i) => this.scopes[this.scopes.length - 1].set(nm, rets[i] !== undefined ? rets[i] : null));
          const r = this.execBlock(st.body, opts);
          if (r && r.__break) break;
        }
        this.popScope();
        return undefined;
      }
      case 'AstStatReturn': {
        const values = (st.values || []).map(v => this.eval(v));
        return { __return: true, values };
      }
      case 'AstStatBreak': return { __break: true };
      case 'AstStatContinue': return { __continue: true };
      case 'AstStatDo': this.execBlock(st.body, opts); return undefined;
      case 'AstStatFunction':
      case 'AstStatLocalFunction': {
        const fnv = { __luafn: st.func, env: this.scopes.slice() };
        const name = st.type === 'AstStatLocalFunction' ? st.name.name : pathName(st.name);
        if (st.type === 'AstStatLocalFunction') this.scopes[this.scopes.length - 1].set(name, fnv);
        else this.setVar(pathName(st.name), fnv);
        return undefined;
      }
      default:
        this.errors.push(`unsupported stmt ${st.type} at ${locOf(st)}`);
        return undefined;
    }
  }

  assign(target, value) {
    if (target.type === 'AstExprLocal') {
      this.setVar(target.name, value);
      // remember synthetic tables' local names so later index writes render
      // against the real local (obj[k] = v stays valid Luau)
      if (value instanceof LTable && value.id < 0) this.tableNames.set(tableRef(value), target.name);
      // IR: concrete local assignments are payload-level sets -- unless the
      // name is a VM state local/param (VM mechanics, suppressed via skipIR)
      if (!this.skipIR || !this.skipIR.has(target.name)) {
        const txt = irValueText(value);
        if (txt !== null) {
          const declare = !this.irDeclared.has(target.name);
          this.irDeclared.add(target.name);
          this.emit({ op: 'Set', target: target.name, value: txt, declare });
        } else {
          this.emit({ op: 'Unresolved', text: `set ${target.name} = <symbolic ${fmtVal(value)}>`, guard: false });
        }
      }
    } else if (target.type === 'AstExprIndexName' || target.type === 'AstExprIndexExpr') {
      const obj = this.eval(target.expr);
      const key = target.type === 'AstExprIndexName' ? target.index : this.eval(target.index);
      if (obj instanceof LTable) {
        obj.set(key, value);
        const txt = irValueText(value);
        if (obj.id < 0) {
          // table the payload created during lifting: emit a real write using
          // the local name it was bound to (else its synthetic ref). A symbolic
          // key has no Lua syntax -- keep the write visible as a comment only.
          const name = this.tableNames.get(tableRef(obj)) || tableRef(obj);
          const keyOk = !(key instanceof Sym) && key !== null && key !== undefined;
          if (txt !== null && keyOk) this.emit({ op: 'Set', target: `${name}[${fmtKey(key)}]`, value: txt, declare: false });
          else this.emit({ op: 'Unresolved', text: `set ${name}[${keyOk ? fmtKey(key) : '<symbolic key>'}] = ${txt !== null ? txt.slice(3) : '<symbolic>'}`, guard: false });
        } else {
          // captured dump table (VM register arrays / state): the write is a
          // register move -- explicit comment, never guessed syntax
          this.emit({ op: 'Unresolved', text: `set ${tableRef(obj)}[${fmtKey(key)}] = ${txt !== null ? txt : '<symbolic>'} (vm register/state)`, guard: false });
        }
      } else {
        this.emit({ op: 'SetIndex', obj: fmtVal(obj), key: fmtKey(key), value: fmtVal(value) });
      }
    } else if (target.type === 'AstExprGlobal') {
      this.globals.set(target.global, value);
      const txt = irValueText(value);
      if (txt !== null && (!this.skipIR || !this.skipIR.has(target.global))) {
        const declare = !this.irDeclared.has(target.global);
        this.irDeclared.add(target.global);
        this.emit({ op: 'Set', target: target.global, value: txt, declare });
      }
    }
  }
}

function compoundOp(op) {
  return { '+=': 'Add', '-=': 'Sub', '*=': 'Mul', '/=': 'Div', '%=': 'Mod', '^=': 'Pow', '..=': 'Concat' }[op] || 'Add';
}

// concrete builtin semantics for the arithmetic/bit32/buffer/string core the VM uses
function tryBuiltin(name, args) {
  const num = (i) => toNum(args[i]);
  // never concretize symbolic arguments: a guessed operand would fabricate a
  // value the payload never computed (partial-recovery policy)
  for (const a of args) if (a instanceof Sym) return null;
  if (name === 'print' || name === 'warn') return [null];
  if (name.startsWith('bit32.')) {
    const f = name.slice(6);
    const u = (x) => x >>> 0;
    switch (f) {
      case 'bxor': return [u(args.reduce((a, b) => a ^ b, 0))];
      case 'band': return [u(args.reduce((a, b) => a & b, 0xFFFFFFFF))];
      case 'bor': return [u(args.reduce((a, b) => a | b, 0))];
      case 'bnot': return [~num(0) >>> 0];
      case 'lshift': return [u(num(0) << num(1))];
      case 'rshift': return [u(num(0)) >>> num(1)];
      case 'arshift': {
        let x = num(0) | 0, n = num(1);
        return [(x >> n) >>> 0];
      }
      case 'lrotate': { const n = num(1) & 31; return [((num(0) << n) | (num(0) >>> (32 - n))) >>> 0]; }
      case 'rrotate': { const n = num(1) & 31; return [((num(0) >>> n) | (num(0) << (32 - n))) >>> 0]; }
      case 'extract': { const v = u(num(0)); const w = num(2) ?? 1; const sh = num(1) ?? 0; return [(v >>> sh) & ((1 << w) - 1)]; }
      case 'replace': { const v = u(num(0)); const w = u(num(1) ?? 0); const sh = num(2) ?? 0; const wd = num(3) ?? 32; const mask = (((1 << wd) - 1) << sh) >>> 0; return [(v & ~mask >>> 0) | ((w << sh) & mask)].map(x => x >>> 0); }
      case 'countlz': { const v = u(num(0)); let c = 32; for (let i = 31; i >= 0; i--) if ((v >>> i) & 1) { c = 31 - i; break; } return [c]; }
      case 'countrz': { const v = u(num(0)); let c = 32; for (let i = 0; i < 32; i++) if ((v >>> i) & 1) { c = i; break; } return [c]; }
      case 'byteswap': { const v = u(num(0)); return [((v & 0xFF) << 24) | ((v & 0xFF00) << 8) | ((v >>> 8) & 0xFF00) | ((v >>> 24) & 0xFF)]; }
      default: return null;
    }
  }
  if (name === 'math.floor') return [Math.floor(num(0))];
  if (name === 'math.ceil') return [Math.ceil(num(0))];
  if (name === 'math.abs') return [Math.abs(num(0))];
  if (name === 'math.max') return [Math.max(...args.map(toNum))];
  if (name === 'math.min') return [Math.min(...args.map(toNum))];
  if (name === 'math.sqrt') return [Math.sqrt(num(0))];
  if (name === 'table.pack') {
    const t = new LTable(-1);
    t.set('n', args.length);
    args.forEach((a, i) => t.set(i + 1, a === undefined ? null : a));
    return [t];
  }
  if (name === 'table.unpack' || name === 'unpack') {
    const t = args[0];
    if (t instanceof LTable) {
      const n = typeof t.get('n') === 'number' ? t.get('n') : (t.arr.size || 0);
      const out = [];
      for (let i = 1; i <= n; i++) out.push(t.get(i) !== undefined ? t.get(i) : null);
      return out;
    }
    return [null];
  }
  if (name === 'tostring') return [toStr(args[0])];
  if (name === 'tonumber') { const n = Number(args[0]); return [Number.isFinite(n) ? n : null]; }
  if (name === 'setmetatable') return [args[0]];  // payload metatables tracked via LTable
  if (name === 'getmetatable') return [null];
  if (name === 'pcall') return [true, args[0]];
  if (name === 'typeof') return [typeof args[0] === 'table' ? 'table' : typeof args[0]];
  if (name === 'type') return [Array.isArray(args[0]) ? 'table' : typeof args[0]];
  if (name === 'table.create') return [new LTable(-1)];
  if (name === 'table.insert') return [null];
  if (name === 'select') return [args[0] === '#' ? args.length - 1 : args[num(0)]];
  if (name === 'string.byte') {
    const s = String(args[0] ?? '');
    const i = num(1) ?? 1, j = num(2) ?? i;
    const out = [];
    for (let k = i; k <= j && k <= s.length; k++) out.push(s.charCodeAt(k - 1));
    return out.length ? out : [null];
  }
  if (name === 'string.char') return [args.map(a => String.fromCharCode(toNum(a))).join('')];
  if (name === 'string.sub') {
    const s = String(args[0] ?? '');
    let i = num(1) ?? 1, j = num(2) ?? -1;
    if (i < 0) i = s.length + i + 1;
    if (j < 0) j = s.length + j + 1;
    return [s.slice(i - 1, j)];
  }
  if (name === 'string.format') {
    // minimal concrete %-formatting (%d %i %s %x %X %%); unknown specifiers
    // keep the raw template rather than guessing
    const fmt = String(args[0] ?? '');
    let ai = 1;
    let out = '';
    for (let i = 0; i < fmt.length; i++) {
      const c = fmt[i];
      if (c !== '%' || i + 1 >= fmt.length) { out += c; continue; }
      const spec = fmt[i + 1];
      if (spec === '%') { out += '%'; i++; continue; }
      if (spec === 'd' || spec === 'i' || spec === 's' || spec === 'x' || spec === 'X') {
        const v = args[ai++];
        if (v === undefined || v instanceof Sym) return [fmt];
        if (spec === 'd' || spec === 'i') out += String(Math.trunc(toNum(v)));
        else if (spec === 's') out += toStr(v);
        else { const hx = (Math.trunc(toNum(v)) >>> 0).toString(16); out += spec === 'X' ? hx.toUpperCase() : hx; }
        i++;
        continue;
      }
      out += c;
    }
    return [out];
  }
  if (name === 'string.rep') return [String(args[0]).repeat(Math.min(1e5, num(1) || 0))];
  if (name === 'buffer.fromstring') {
    const s = String(args[0] ?? '');
    const bytes = Buffer.alloc(s.length);
    for (let i = 0; i < s.length; i++) bytes[i] = s.charCodeAt(i) & 0xff;
    return [new Buf(-1, bytes)];
  }
  if (name === 'table.concat') {
    const t = args[0];
    if (t instanceof LTable) {
      const sep = typeof args[1] === 'string' ? args[1] : '';
      const n = typeof t.get('n') === 'number' ? t.get('n') : t.arr.size;
      let out = '';
      for (let i = 1; i <= n; i++) { const v = t.get(i); if (typeof v === 'string') out += (i > 1 ? sep : '') + v; }
      return [out];
    }
    return [null];
  }
  // buffer library: real semantics over captured/created Bufs -- the VM reads
  // its bytecode through these, so concrete bytes are what makes the lift
  // concrete. Symbolic buffers (Sym) are refused by the guard above.
  if (name.startsWith('buffer.')) {
    const op = name.slice(7);
    const buf = args[0];
    if (!(buf instanceof Buf)) return null;
    const B = buf.bytes;
    const off = Math.trunc(num(1) || 0);
    // readers (Luau buffer integers are little-endian)
    if (op === 'len') return [buf.length];
    if (op === 'readu8') return [B[off] || 0];
    if (op === 'readi8') { const v = B[off] || 0; return [v >= 128 ? v - 256 : v]; }
    if (op === 'readu16') return [(B[off] || 0) | ((B[off + 1] || 0) << 8)];
    if (op === 'readi16') { const v = (B[off] || 0) | ((B[off + 1] || 0) << 8); return [v >= 32768 ? v - 65536 : v]; }
    if (op === 'readu32') return [((B[off] || 0) | ((B[off + 1] || 0) << 8) | ((B[off + 2] || 0) << 16) | ((B[off + 3] || 0) << 24)) >>> 0];
    if (op === 'readi32') { const v = (B[off] || 0) | ((B[off + 1] || 0) << 8) | ((B[off + 2] || 0) << 16) | ((B[off + 3] || 0) << 24); return [v | 0]; }
    if (op === 'readf32') { const b = Buffer.alloc(4); for (let i = 0; i < 4; i++) b[i] = B[off + i] || 0; return [b.readFloatLE(0)]; }
    if (op === 'readf64') { const b = Buffer.alloc(8); for (let i = 0; i < 8; i++) b[i] = B[off + i] || 0; return [b.readDoubleLE(0)]; }
    if (op === 'readstring') {
      const n = Math.trunc(num(2) || 0);
      if (n < 0 || off + n > B.length) return [null];
      return [B.slice(off, off + n).toString('latin1')];
    }
    // writers (in-place; Buf.bytes is a mutable Buffer)
    const wr = (bytesArr) => { for (let i = 0; i < bytesArr.length; i++) B[off + i] = bytesArr[i] & 0xff; return [null]; };
    if (op === 'writeu8') return wr([num(2)]);
    if (op === 'writei8') return wr([(num(2) | 0) & 0xff]);
    if (op === 'writeu16') { const v = (num(2) || 0) >>> 0; return wr([v & 0xff, (v >> 8) & 0xff]); }
    if (op === 'writei16') { const v = (num(2) || 0) & 0xffff; return wr([v & 0xff, (v >> 8) & 0xff]); }
    if (op === 'writeu32' || op === 'writei32') { const v = (num(2) || 0) >>> 0; return wr([v & 0xff, (v >> 8) & 0xff, (v >> 16) & 0xff, (v >> 24) & 0xff]); }
    if (op === 'writef32') { const b = Buffer.alloc(4); b.writeFloatLE(num(2) || 0, 0); return wr([...b]); }
    if (op === 'writef64') { const b = Buffer.alloc(8); b.writeDoubleLE(num(2) || 0, 0); return wr([...b]); }
    if (op === 'writestring') { const s = String(args[2] ?? ''); for (let i = 0; i < s.length; i++) B[off + i] = s.charCodeAt(i) & 0xff; return [null]; }
    if (op === 'tostring') return [B.toString('latin1')];
    if (op === 'create') return [new Buf(-1, Buffer.alloc(Math.min(1 << 20, Math.trunc(num(0) || 0))))];
    if (op === 'fill') { const v = Math.trunc(num(1) || 0) & 0xff; const n = Math.trunc(num(2) || (buf.length - off)); for (let i = 0; i < n && off + i < B.length; i++) B[off + i] = v; return [null]; }
    if (op === 'copy') {
      const src = args[1];
      if (!(src instanceof Buf)) return null;
      const so = Math.trunc(num(2) || 0);
      const n = Math.trunc(num(3) ?? (src.length - so));
      for (let i = 0; i < n && so + i < src.bytes.length && off + i < B.length; i++) B[off + i] = src.bytes[so + i];
      return [null];
    }
    return [null]; // unknown buffer op: explicit null, never guessed
  }
  return null;
}

// ---------------------------------------------------------------------------
// value helpers
// ---------------------------------------------------------------------------

function truthy(v) { return v !== null && v !== undefined && v !== false && !(v instanceof Sym && v.kind === 'nil'); }
function isConst(v) { return typeof v === 'number' || typeof v === 'string' || typeof v === 'boolean' || v === null || v === undefined; }
function toNum(v) { if (typeof v === 'number') return v; if (typeof v === 'string') { const n = Number(v); return Number.isFinite(n) ? n : 0; } if (typeof v === 'boolean') return v ? 1 : 0; return 0; }
function toStr(v) { if (typeof v === 'string') return v; if (typeof v === 'number') return fmtNum(v); if (v === null || v === undefined) return 'nil'; if (typeof v === 'boolean') return v ? 'true' : 'false'; if (v instanceof LTable) return 'table: 0x' + (v.id >>> 0).toString(16); return '<sym>'; }
function luaEq(a, b) { return a === b; }
function fmtNum(n) {
  if (Number.isInteger(n) && Math.abs(n) < 2^53) return String(n);
  return String(n);
}
function fmtVal(v) {
  if (isConst(v)) return typeof v === 'string' ? JSON.stringify(v) : String(v);
  if (v instanceof LTable) return tableRef(v);
  if (v instanceof Sym) return v.toString();
  if (v && v.__luafn) return '<function>';
  if (v && v.__builtin) return v.__builtin;
  if (v && v.__closure !== undefined) return `luraph_closure_${v.__closure}`;
  return '<value>';
}
// IR value text: concrete values render as Luau literals/references; anything
// symbolic returns null (caller emits an explicit Unresolved marker instead of
// guessing). Synthetic tables (created during lifting, id < 0) render as {}
// because their constructor produced them empty.
function irValueText(v) {
  // Every return is a rendered Lua FRAGMENT (number text, quoted string,
  // nil, builtin name, empty-table ctor) marked with \x01X: so renderExpr
  // emits it verbatim instead of quoting it as a string literal.
  let txt;
  if (v === null || v === undefined) txt = 'nil';
  else if (typeof v === 'number') txt = fmtNum(v);
  else if (typeof v === 'string') txt = JSON.stringify(v);
  else if (typeof v === 'boolean') txt = String(v);
  else if (v instanceof LTable && v.id < 0) txt = '{}';
  else if (v && v.__builtin) {
    // only valid dotted Lua identifiers render; markers like `unknown:z`
    // (non-evaluable handler-table entries) stay symbolic instead of
    // emitting syntax the compiler rejects
    if (!/^[A-Za-z_][A-Za-z0-9_.]*$/.test(v.__builtin)) return null;
    txt = v.__builtin;
  }
  else if (v && v.__globalRef) {
    if (!/^[A-Za-z_][A-Za-z0-9_]*$/.test(String(v.__globalRef))) return null;
    txt = v.__globalRef;
  }
  else return null;
  return '\x01X:' + txt;
}
function fmtKey(k) { return typeof k === 'string' ? JSON.stringify(k) : String(k); }
function exprKey(k) { return fmtKey(k); }
function tableRef(t) { return `__t${t.id < 0 ? 'x' + Math.abs(t.id) : t.id}`; }
function decodeConstString(v) { return typeof v === 'string' ? v : String(v); }
function locOf(node) { return node && node.location ? String(node.location) : '?'; }
function pathName(n) {
  // AstStatFunction name is an index/global expr: `.index` (t.f), `.global` (g), or `.name` (AstLocal)
  if (!n) return 'fn';
  return n.index || n.global || n.name || 'fn';
}
function exprText(node) {
  // compact readable rendering for symbolic placeholders
  try { return render(node); } catch { return '<expr>'; }
  function render(n) {
    if (!n) return 'nil';
    switch (n.type) {
      case 'AstExprLocal': return n.name;
      case 'AstExprGlobal': return n.global;
      case 'AstExprConstantNumber': return String(n.value);
      case 'AstExprConstantString': return JSON.stringify(decodeConstString(n.value));
      case 'AstExprConstantNil': return 'nil';
      case 'AstExprConstantBool': return n.value ? 'true' : 'false';
      case 'AstExprIndexName': return `${render(n.expr)}.${n.index}`;
      case 'AstExprIndexExpr': return `${render(n.expr)}[${render(n.index)}]`;
      case 'AstExprCall': return `${render(n.func)}(${(n.args || []).map(render).join(', ')})`;
      case 'AstExprBinary': {
        const op = { Add: '+', Sub: '-', Mul: '*', Div: '/', FloorDiv: '//', Mod: '%', Pow: '^', Concat: '..', CompareEq: '==', CompareNotEq: '~=', CompareLt: '<', CompareLe: '<=', CompareGt: '>', CompareGe: '>=', And: 'and', Or: 'or' }[n.op] || n.op;
        return `${render(n.left)} ${op} ${render(n.right)}`;
      }
      case 'AstExprUnary': return `${n.op === 'Not' ? 'not ' : n.op === 'Minus' ? '-' : '#'}${render(n.expr)}`;
      case 'AstExprGroup': return `(${render(n.expr)})`;
      case 'AstExprVararg': return '...';
      default: return `<${n.type}>`;
    }
  }
}
function condText(node) { return exprText(node); }

// ---------------------------------------------------------------------------
// Stepper: execute ONE virtual instruction of the VM with path enumeration
// ---------------------------------------------------------------------------

class Stepper {
  constructor({ sourceAst, vmClosure, dump, profile }) {
    this.ast = sourceAst;
    this.vm = vmClosure;       // { node: AstExprFunction, dispatchLoops: [...] }
    this.dump = dump;
    this.profile = profile;
    this.ir = [];              // collected per-instruction IR
    // the VM's state variables (top-level locals before the dispatch loop):
    // these are VM mechanics -- never emitted as payload IR
    this.stateLocals = stateLocalNames(vmClosure.node);
  }

  // Execute the VM closure body once, symbolically, from a fresh state with
  // concrete dump data bound to captured names. `registerState` maps the VM's
  // state variables (pc/mode/regs) to values.
  stepOnce(state, forced = {}) {
    const decisions = [];
    const ir = [];
    const interp = new LuaSym({
      dump: this.dump,
      decisions,
      emit: (s) => ir.push(s),
      deadline: Date.now() + 20000,   // one state's symbolic exec: bounded slice
    });
    // names whose assignments are VM mechanics (state + params): suppressed
    // from IR so the emitted stream is payload-level operations only
    interp.skipIR = new Set([...this.stateLocals, ...(this.vm.node.args || []).map(a => a.name)]);
    // bind VM closure parameters
    const params = (this.vm.node.args || []).map(a => a.name);
    interp.pushScope();
    params.forEach((p, i) => interp.scopes[0].set(p, state.args[i] !== undefined ? state.args[i] : null));
    // bind pre-captured enclosing locals (concrete dump values)
    for (const [k, v] of Object.entries(state.captures || {})) interp.scopes[0].set(k, v);
    let res;
    if (state.locals && Object.keys(state.locals).length) {
      // continuation state: the state locals are already materialized (their
      // values come from the previous iteration's handler); skip the prologue
      // and run exactly one dispatch iteration
      for (const [k, v] of Object.entries(state.locals)) interp.scopes[0].set(k, v);
      res = this.runLoopOnce(interp, forced);
    } else {
      // initial state: run the prologue (state setup), then one iteration
      const body = this.vm.node.body;
      res = this.runDispatchSlice(interp, body, state, forced);
    }
    // collect the successor values of the state locals for state propagation
    const locals = {};
    const root = interp.scopes[0];
    for (const n of this.stateLocals) {
      const v = root.get(n);
      if (v !== undefined) locals[n] = v;
    }
    // a return inside the dispatch loop IS a payload-level return
    if (res && res.returns && res.returns.length) {
      ir.push({ op: 'Return', values: res.returns.map(fmtVal) });
    }
    interp.popScope();
    return { decisions, ir, res, locals, errors: interp.errors };
  }

  // Run exactly one iteration of the VM closure's dispatch loop (no prologue).
  runLoopOnce(interp, forced) {
    // memoize the loop scan: the v15.x giant dispatch body costs ~60s per walk
    // and this runs once per STATE
    if (!this._loopsCache) {
      const loops = [];
      walk(this.vm.node.body, n => { if (n.type === 'AstStatWhile' || n.type === 'AstStatRepeat') loops.push(n); });
      this._loopsCache = loops;
    }
    const loops = this._loopsCache;
    if (!loops.length) return { done: true };
    const loop = loops[0];
    if (loop.type === 'AstStatWhile') {
      const c = interp.eval(loop.condition);
      if (!interp.decide(loop.condition, c, forced.cond)) return { done: true };
      const rets = interp.execBlock(loop.body, { collectReturns: true });
      return { done: false, returns: (rets && rets.length) ? rets : null };
    }
    const rets = interp.execBlock(loop.body, { collectReturns: true });
    const c = interp.eval(loop.condition);
    return { done: interp.decide(loop.condition, c), returns: (rets && rets.length) ? rets : null };
  }

  runDispatchSlice(interp, fnBody, state, forced) {
    // Find the dispatch loop inside the body and run ONE iteration.
    if (!this._sliceLoopsCache) {
      const loops = [];
      walk(fnBody, n => { if (n.type === 'AstStatWhile' || n.type === 'AstStatRepeat') loops.push(n); });
      this._sliceLoopsCache = loops;
    }
    const loops = this._sliceLoopsCache;
    if (!loops.length) return { done: true };
    const loop = loops[0];
    // execute statements before the loop (prologue) once per state
    const body = fnBody.body || [];
    let prologue = true;
    for (const st of body) {
      if (st === loop) { prologue = false; continue; }
      if (prologue) interp.execStmt(st);
    }
    return this.runLoopOnce(interp, forced);
  }
}

// ---------------------------------------------------------------------------
// Program: state-graph walk (SCCP with register facts) + IR collection
// ---------------------------------------------------------------------------

class Program {
  constructor({ dump, ast, profile, limits = {} }) {
    this.dump = dump;
    this.ast = ast;
    this.profile = profile;
    this.maxStates = limits.maxStates || 2000;
    this.maxVisits = limits.maxVisits || 2;
  }

  // Find VM closures (functions containing dispatch loops).
  // One walk, lazy chains: only loop nodes get their enclosing chain recorded
  // (the previous version built a chain array + Map entry for EVERY node --
  // minutes on v15.x payloads with multi-million-node ASTs).
  findVmClosures() {
    const loopChains = new Map();
    const stack = [];
    const rec = (n) => {
      if (!n || typeof n !== 'object') return;
      if (Array.isArray(n)) { n.forEach(rec); return; }
      if (n.type === 'AstExprFunction') stack.push(n);
      if (n.type === 'AstStatWhile' || n.type === 'AstStatRepeat') loopChains.set(n, stack.slice());
      for (const k of childKeysOf(n)) {
        const v = n[k];
        if (v && typeof v === 'object') { if (Array.isArray(v)) v.forEach(rec); else rec(v); }
      }
      if (n.type === 'AstExprFunction') stack.pop();
    };
    rec(this.ast.root);
    const closures = [];
    const byFn = new Map();
    for (const [node, chain] of loopChains) {
      const fn = chain[chain.length - 1];
      if (!fn) continue;
      if (!byFn.has(fn)) { byFn.set(fn, { node: fn, dispatchLoops: [], params: (fn.args || []).map(a => a.name) }); closures.push(byFn.get(fn)); }
      byFn.get(fn).dispatchLoops.push(node);
    }
    return closures;
  }

  // Synthetic handler table for a VM-outer closure's self/first param. The
  // closure usually sits directly inside the big handler-table constructor;
  // when it does not (v15.0's parent runs outside `setmetatable({...})`),
  // fall back to the largest function-valued table constructor in the file --
  // that is the handler table the VM was entered with (cached per Program).
  syntheticHandlerTable(fnNode) {
    const { findHandlerTable, buildHandlerTable } = require('./bindings.js');
    const found = findHandlerTable(this.ast.root, fnNode);
    if (found) return buildHandlerTable(found.tableNode);
    if (!this._bigTableNode) {
      let best = null, bestFns = 0;
      walk(this.ast.root, (n) => {
        if (n.type !== 'AstExprTable') return;
        let fns = 0;
        for (const item of n.items || []) {
          const v = item && item.value;
          if (v && (v.type === 'AstExprFunction' || (v.type === 'AstExprIndexName' || v.type === 'AstExprIndexBracket'))) fns++;
        }
        if (fns > bestFns) { best = n; bestFns = fns; }
      });
      this._bigTableNode = best;
    }
    return this._bigTableNode ? buildHandlerTable(this._bigTableNode) : null;
  }

  // Enclosing-function chain per FUNCTION node (innermost last), cached. Only
  // function nodes get chains (not every node): v15.x ASTs have millions of
  // nodes but only thousands of functions.
  enclosingChain(node) {
    if (!this._encCache) {
      this._encCache = new Map();
      const stack = [];
      const rec = (n) => {
        if (!n || typeof n !== 'object') return;
        if (Array.isArray(n)) { n.forEach(rec); return; }
        if (n.type === 'AstExprFunction') {
          stack.push(n);
          this._encCache.set(n, stack.slice());
        }
        for (const k of childKeysOf(n)) {
          const v = n[k];
          if (v && typeof v === 'object') { if (Array.isArray(v)) v.forEach(rec); else rec(v); }
        }
        if (n.type === 'AstExprFunction') stack.pop();
      };
      rec(this.ast.root);
    }
    return this._encCache.get(node) || [];
  }

  // Materialize a VM closure's upvalues by EXECUTING its enclosing function
  // chain in the interpreter. v15.0/v15.2 dispatch closures read the decoded
  // instruction/opcode/handler tables (j, M, C, L...) as upvalues; those tables
  // are BUILT at runtime by the decode phase -- never present in the state
  // snapshots. Running the enclosing body (decode sweeps over the captured
  // bytecode buffer) materializes them concretely. Nothing is guessed: names
  // that stay symbolic after the run simply remain unbound.
  // Loop caps: for/forin sweeps run with a high cap (whole-buffer decodes),
  // while/repeat with a low cap (the VM dispatch `while true` must not run).
  materializeUpvalues(vmClosure, caps = {}) {
    const { freeNamesCached } = require('./bindings.js');
    const need = freeNamesCached(vmClosure.node).filter(n => {
      const v = caps[n];
      return v === undefined || v === null || v instanceof Sym || (v && v.__closure !== undefined && !v.__luafn);
    });
    if (!need.length) return caps;
    const merged = { ...caps };
    // Nearest ancestors only + short wall-clock slices: the v15.x wrapper chain
    // nests 5-9 deep around a giant body; executing all of them at length
    // burned ~3 minutes PER LIFT before the cache and this cap landed.
    const chain = this.enclosingChain(vmClosure.node).filter(fn => fn !== vmClosure.node).slice(-4);
    const want = new Set(need);
    // Ancestor execution cache: 20 closures share the same giant enclosing
    // chain (the v15.x wrapper fn); re-running its decode-prologue per closure
    // burned minutes. Keyed by ancestor + param-binding signature (values may
    // be dump objects -- identity via a WeakRef-like map on the node).
    if (!this._ancCache) this._ancCache = new Map();
    for (const anc of [...chain].reverse()) {
      // which of the missing names does THIS ancestor declare?
      const declared = new Set();
      for (const st of (anc.body && anc.body.body) || []) {
        if (st.type === 'AstStatLocal') for (const v of st.vars || []) if (v && v.name) declared.add(v.name);
        if (st.type === 'AstStatLocalFunction' && st.name) declared.add(st.name.name);
      }
      const here = [...want].filter(n => declared.has(n));
      if (!here.length) continue;
      // bind the ancestor's params: the first param of a VM-outer closure is
      // the handler table -- bind the synthetic table when the ancestor sits
      // inside one; other params fall back to captured values or null
      const params = (anc.args || []).map(a => a.name);
      const paramSig = params.map((p) => {
        const v = merged[p];
        return (v === undefined) ? '?' : (v instanceof LTable ? `T${v.id}` : (v && typeof v === 'object' ? 'o' : String(v)));
      }).join('|');
      let entries = this._ancCache.get(anc);
      if (!entries) { entries = []; this._ancCache.set(anc, entries); }
      let entry = entries.find(e => e.sig === paramSig);
      if (!entry) {
        const interp = new LuaSym({ dump: this.dump, emit: () => {}, decisions: [] });
        interp.pushScope();
        params.forEach((p, i) => {
          let v = merged[p];
          if (v === undefined && i === 0) {
            v = this.syntheticHandlerTable(anc);
          }
          interp.scopes[0].set(p, v !== undefined ? v : null);
        });
        for (const [k, v] of Object.entries(merged)) {
          if (!params.includes(k)) interp.scopes[0].set(k, v);
        }
        try {
          // wall-clock bounded: ancestor bodies include decode sweeps whose
          // loops are capped but whose sheer size can burn minutes otherwise
          interp.deadline = Date.now() + 8000;
          interp.execBlock(anc.body, { loopGuard: 16, forGuard: 250000 });
        } catch (e) {
          // decode paths can reference sandbox-absent APIs; keep whatever
          // materialized before the error
        }
        entry = { sig: paramSig, root: interp.scopes[0] };
        entries.push(entry);
      }
      const root = entry.root;
      let got = 0;
      for (const n of here) {
        const v = root.get(n);
        if (v !== undefined && v !== null && !(v instanceof Sym)) { merged[n] = v; want.delete(n); got++; }
      }
      if (!want.size) break;
    }
    return merged;
  }

  // Walk the dispatch loop of a VM closure from an initial state, emitting IR.
  // States are keyed on (args, captures, dynamic state locals) so the same
  // handler code reached with a different virtual pc stays distinct. Each step
  // reads the successor values of the state locals out of the interpreter and
  // queues them, so the walk follows the VM's real control flow (the trap loop
  // revisits one state and is cut by maxVisits instead of running forever).
  liftClosure(vmClosure, initialState, opts = {}) {
    // materialize the closure's upvalues (decoded instruction/opcode/handler
    // tables) by executing the enclosing chain -- see materializeUpvalues
    const materialized = this.materializeUpvalues(vmClosure, initialState.captures || {});
    if (materialized !== initialState.captures) {
      initialState = { ...initialState, captures: materialized };
    }
    const stepper = new Stepper({ sourceAst: this.ast, vmClosure, dump: this.dump, profile: this.profile });
    const ir = [];
    const seen = new Map();
    const queue = [initialState];
    const t0 = Date.now();
    let states = 0;
    let unresolved = 0;
    const unresolvedList = [];
    // Reachable-table write tracking: the virtual pc lives in TABLE CELLS
    // handlers update through writes. Tables mutate in place, so the next
    // step reads the new value naturally, but stateKey (table identity) would
    // collide and the walk would be cut by maxVisits after 1-2 instructions.
    // Collect the per-step write deltas into synthetic locals so the
    // successor state's key reflects the new pc-cell contents.
    const reachableTables = (state) => {
      const out = new Set();
      const consider = (v, depth) => {
        if (!v || depth > 2) return;
        if (v instanceof LTable) {
          if (out.has(v)) return;
          out.add(v);
          if (v.arr.size + v.kv.size <= 512) {
            for (const x of v.arr.values()) consider(x, depth + 1);
            for (const x of v.kv.values()) consider(x, depth + 1);
          }
        } else if (v instanceof Buf) { /* leaf */ }
      };
      for (const v of Object.values(state.args || [])) consider(v, 0);
      for (const v of Object.values(state.captures || {})) consider(v, 0);
      for (const v of Object.values(state.locals || {})) consider(v, 0);
      return [...out];
    };
    while (queue.length && states < this.maxStates) {
      // wall-clock guard: one closure's lift must never wedge the pipeline
      if (opts.timeBudgetMs && (states & 15) === 0 && Date.now() - t0 > opts.timeBudgetMs) {
        unresolvedList.push(`lift time budget exceeded after ${states} states`);
        break;
      }
      const state = queue.shift();
      const key = stateKey(state);
      const visits = (seen.get(key) || 0) + 1;
      seen.set(key, visits);
      if (visits > this.maxVisits) continue;
      states++;
      const cursors = new Map();
      for (const t of reachableTables(state)) cursors.set(t, (t.writes || []).length);
      const r = stepper.stepOnce(state, {});
      // stamp each statement with the VM-instruction (state) it came from so
      // the renderer can group per-instruction and re-collapse unrolled loops
      for (const s of r.ir) if (s && typeof s === 'object') s.__st = states;
      ir.push(...r.ir);
      if (r.errors.length) { unresolved++; unresolvedList.push(...r.errors.slice(0, 3)); }
      if (r.res && r.res.returns && r.res.returns.length) continue; // path ended (Return IR pushed)
      if (r.res && r.res.done) continue;
      const locals = r.locals && Object.keys(r.locals).length ? { ...r.locals } : {};
      // fold cell-write deltas into the successor state (pc-sensitive keys)
      const cells = [];
      for (const [t, cur] of cursors) {
        const w = t.writes || [];
        for (let i = cur; i < w.length && cells.length < 32; i++) {
          cells.push([`__cell_t${t.id}_${String(w[i][0])}`, w[i][1]]);
        }
        if (cells.length >= 32) break;
      }
      for (const [name, v] of cells) locals[name] = v;
      if (Object.keys(locals).length) queue.push({ args: state.args, captures: state.captures, locals });
    }
    return { ir, states, unresolved, unresolvedList };
  }
}

function stateKey(state) {
  const parts = [];
  for (const a of state.args || []) parts.push(valKey(a));
  for (const [, v] of Object.entries(state.captures || {})) parts.push(valKey(v));
  // dynamic state locals (pc/regs/...): pc-sensitivity of the state graph
  if (state.locals) {
    for (const k of Object.keys(state.locals).sort()) parts.push(k + '=' + valKey(state.locals[k]));
  }
  return parts.join('|');
}
function valKey(v) {
  if (isConst(v)) return JSON.stringify(v);
  if (v instanceof LTable) return `t${v.id}`;
  if (v instanceof Buf) return `b${v.id}`;
  if (v instanceof Sym) return v.toString();
  if (v && v.__luafn) return `fn${v.__luafn.location}`;
  return '?';
}

module.exports = { LuaSym, Stepper, Program, Sym, symReg, symExpr, tryBuiltin, truthy, isConst, toNum, toStr, fmtVal, exprText, stateKey };
