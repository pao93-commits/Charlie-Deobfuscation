#!/usr/bin/env python3
"""luaq_compact.py -- variable-compaction pass over the CFF-recovered Luaq output.

The deflattened/recovered file still carries the VM lifter's register style:
every intermediate value is parked in a temp local before it is used:

    env_read = env["table"]
    tmp30 = "pack"
    tmp29 = env_read[tmp30]
    wrap_tmp_10 = {tmp29}

This pass restores source-shaped code:

    wrap_tmp_10 = {env.table.pack}

and removes the now-dead helper stores, prunes never-referenced register
declarations (the whole dead P_root_* block), dotifies identifier-safe string
keys and re-parenthesizes from operator precedence.

Parser of record is bin/luau-ast (JSON AST); no regex rewriting of source.

Dataflow model (per function body, per straight-line block):
  * entries      a local's current RHS is tracked when the RHS is pure
                 (literals, local/global refs, index chains, unary/binary
                 ops, table constructors; never calls, varargs or function
                 literals) and does not reference the variable itself.
  * substitution happens only in executable read positions: expression
                 statements, RHS of assignments, call args, index keys,
                 if/while/for headers, return lists. It never happens in
                 write-target bases (assigning through a re-evaluated
                 constructor would write a fresh table) nor inside nested
                 function bodies (upvalues are read at call time).
  * single-use rule: a non-trivial entry (anything but a literal or a bare
                 name) is inlined only at its UNIQUE read in the def's live
                 range [def, next write of the variable], taken from a
                 positional pre-scan of the block. Trivial entries may be
                 inlined at every read.
  * freezing: a statement that contains a call, writes a table/global slot,
                 or is a compound statement freezes every live entry that
                 reads an index (value could change via __index/__newindex)
                 and every entry whose variable -- or a variable its
                 expression reads -- is captured by a nested closure
                 (the callee could reassign it through the upvalue).
                 Literal entries of uncaptured locals never freeze.
  * dependency invalidation: writing local X kills every live entry whose
                 expression reads X.
  * dead-store elimination: a single-target pure def whose every read was
                 substituted away -- and which is trivial or read at most
                 once -- is deleted when flow provably reaches the
                 variable's next write, a return, or the end of the function
                 body. Join points (end of if branches / loop bodies) keep
                 definitions, so no value is ever dropped that a later
                 iteration or merge could still read.
  * loops: the body is processed with the pre-loop state minus every
                 variable (and every entry depending on a variable) written
                 anywhere inside it; the same reduced set survives the loop.
  * branches: each branch runs on a clone of the entry state; after the if,
                 entries for variables written in any branch -- or depending
                 on such variables -- are dropped. Reads after the merge are
                 charged to the last pre-branch definition, which therefore
                 stays.

The whole pass iterates to a fixpoint; every iteration is independently
semantics-preserving. The output must re-parse under bin/luau-ast and run
identically to the input under bin/luau (luaq_validate_compact.py).

Usage:
    python3 scripts/luaq_compact.py work/luaq/recovered.luau work/luaq/compacted.luau
"""
import bisect
import copy
import json
import pathlib
import re
import subprocess
import sys
from collections import Counter

ROOT = pathlib.Path(__file__).resolve().parent.parent
LUAU_AST = ROOT / 'bin' / 'luau-ast'

KEYWORDS = {'and', 'break', 'do', 'else', 'elseif', 'end', 'false', 'for',
            'function', 'if', 'in', 'local', 'nil', 'not', 'or', 'repeat',
            'return', 'then', 'true', 'until', 'while'}

# node types that may appear bare in call-func / index-base position
# (a Group already prints as parens, so it satisfies suffix positions)
SUFFIX_OK = {'AstExprLocal', 'AstExprGlobal', 'AstExprIndexName',
             'AstExprIndexExpr', 'AstExprCall', 'AstExprGroup'}
# Group nodes over these inner types are dropped (parens are redundant)
GROUP_STRIP_OK = {'AstExprLocal', 'AstExprGlobal', 'AstExprIndexName',
                  'AstExprConstantNumber', 'AstExprConstantString',
                  'AstExprConstantBool', 'AstExprConstantNil'}


def local_id(lnode):
    return lnode['location']


def load_ast(path):
    raw = subprocess.run([str(LUAU_AST), str(path)], capture_output=True,
                         text=True, timeout=600)
    if raw.returncode != 0:
        sys.exit(f'luau-ast failed on {path}: {raw.stderr[:400]}')
    return json.loads(raw.stdout)


# ------------------------------------------------------------------ capture
def analyze_capture(root):
    """Set of local ids referenced from inside a nested function body."""
    captured = set()
    decl_func = {}          # local id -> id() of declaring function node

    def walk_body(block, func, declare_only=False):
        for st in block.get('body', []):
            walk_stat(st, func)

    def walk_stat(st, func):
        t = st['type']
        if t == 'AstStatLocal':
            for v in st['vars']:
                decl_func[local_id(v)] = func
            for v in st.get('values', []):
                walk_expr(v, func)
        elif t == 'AstStatLocalFunction':
            nf = id(st['func'])
            decl_func[local_id(st['name'])] = nf
            walk_function(st['func'], func)
        elif t == 'AstStatFunction':
            walk_expr_name(st['name'], func)
            walk_function(st['func'], func)
        elif t == 'AstStatAssign':
            for tgt in st['vars']:
                walk_expr(tgt, func)
            for v in st['values']:
                walk_expr(v, func)
        elif t == 'AstStatExpr':
            walk_expr(st['expr'], func)
        elif t == 'AstStatReturn':
            for v in st.get('list', []):
                walk_expr(v, func)
        elif t == 'AstStatIf':
            walk_expr(st['condition'], func)
            walk_body(st['thenbody'], func)
            if st.get('elsebody') is not None:
                eb = st['elsebody']
                if eb['type'] == 'AstStatBlock':
                    walk_body(eb, func)
                else:
                    walk_stat(eb, func)
        elif t == 'AstStatWhile':
            walk_expr(st['condition'], func)
            walk_body(st['body'], func)
        elif t == 'AstStatFor':
            # loop var is NOT in scope in the range expressions
            walk_expr(st['from'], func)
            walk_expr(st['to'], func)
            if st.get('step') is not None:
                walk_expr(st['step'], func)
            decl_func[local_id(st['var'])] = func
            walk_body(st['body'], func)
        elif t == 'AstStatBreak':
            pass

    def walk_expr_name(name, func):
        if name['type'] == 'AstExprIndexName':
            walk_expr(name['expr'], func)
        elif name['type'] == 'AstExprIndexExpr':
            walk_expr(name['expr'], func)
            walk_expr(name['index'], func)

    def walk_function(fn, _outer):
        nf = id(fn)
        for a in fn.get('args', []):
            decl_func[local_id(a)] = nf
        walk_body(fn['body'], nf)

    def walk_expr(e, func):
        if not isinstance(e, dict):
            return
        t = e['type']
        if t == 'AstExprLocal':
            if decl_func.get(local_id(e['local']), func) != func:
                captured.add(local_id(e['local']))
        elif t == 'AstExprFunction':
            walk_function(e, func)
        elif t == 'AstExprGroup':
            walk_expr(e['expr'], func)
        elif t == 'AstExprUnary':
            walk_expr(e['expr'], func)
        elif t == 'AstExprBinary':
            walk_expr(e['left'], func)
            walk_expr(e['right'], func)
        elif t == 'AstExprCall':
            walk_expr(e['func'], func)
            for a in e.get('args', []):
                walk_expr(a, func)
        elif t == 'AstExprIndexName':
            walk_expr(e['expr'], func)
        elif t == 'AstExprIndexExpr':
            walk_expr(e['expr'], func)
            walk_expr(e['index'], func)
        elif t == 'AstExprTable':
            for item in e.get('items', []):
                if item.get('key') is not None:
                    walk_expr(item['key'], func)
                walk_expr(item['value'], func)

    walk_body(root, None)
    return captured


# --------------------------------------------------------------- expr info
def expr_info(e):
    """(pure, deps, freeze, trivial) for a fully-substituted RHS tree.

    `freeze` marks expressions whose re-evaluation at a later use site is
    only guaranteed identical while no side effect has intervened:
    index reads, table constructors (a fresh table is not the mutated
    original), global reads (env-table slots), operators that can hit
    metamethods or table state (Len/Minus/any Binary). Literal-only
    arithmetic and `not` are transparent and never freeze.
    """
    t = e['type']
    if t == 'AstExprLocal':
        return True, {local_id(e['local'])}, False, True
    if t in ('AstExprConstantNumber', 'AstExprConstantString',
             'AstExprConstantBool', 'AstExprConstantNil'):
        return True, set(), False, True
    if t == 'AstExprGlobal':
        return True, set(), True, True
    if t in ('AstExprVarargs', 'AstExprCall', 'AstExprFunction'):
        return False, set(), False, False
    if t == 'AstExprGroup':
        return expr_info(e['expr'])
    if t == 'AstExprUnary':
        p, d, fz, tr = expr_info(e['expr'])
        if e['op'] in ('Len', 'Minus'):
            fz = True
        return p, d, fz, tr
    if t == 'AstExprBinary':
        p1, d1, f1, _ = expr_info(e['left'])
        p2, d2, f2, _ = expr_info(e['right'])
        return p1 and p2, d1 | d2, True, False
    if t in ('AstExprIndexName', 'AstExprIndexExpr'):
        p, d, fz, tr = expr_info(e['expr'])
        if t == 'AstExprIndexExpr':
            p2, d2, f2, _ = expr_info(e['index'])
            p, d, fz = p and p2, d | d2, fz or f2
        return p, d, True, False
    if t == 'AstExprTable':
        pure, deps, freeze = True, set(), True
        for item in e.get('items', []):
            if item.get('key') is not None:
                p, d, f, _ = expr_info(item['key'])
                pure, deps = pure and p, deps | d
            p, d, f, _ = expr_info(item['value'])
            pure, deps = pure and p, deps | d
        return pure, deps, freeze, False
    raise AssertionError(f'unhandled expr {t}')


# ------------------------------------------------------------------ prescan
class Scan:
    __slots__ = ('reads', 'writes', 'call', 'twrite')

    def __init__(self):
        self.reads = Counter()   # local id -> occurrences (deep, incl. nested fn bodies)
        self.writes = set()      # local ids directly written (deep, excl. nested fn bodies)
        self.call = False        # executable call in this statement (excl. nested fn bodies)
        self.twrite = False      # table/global slot write


def scan_stmt(st):
    s = Scan()

    def wexpr(e, in_fn):
        t = e['type']
        if t == 'AstExprLocal':
            s.reads[local_id(e['local'])] += 1
        elif t == 'AstExprFunction':
            wblock(e['body'], True)
        elif t == 'AstExprGroup':
            wexpr(e['expr'], in_fn)
        elif t == 'AstExprUnary':
            wexpr(e['expr'], in_fn)
        elif t == 'AstExprBinary':
            wexpr(e['left'], in_fn)
            wexpr(e['right'], in_fn)
        elif t == 'AstExprCall':
            if not in_fn:
                s.call = True
            wexpr(e['func'], in_fn)
            for a in e.get('args', []):
                wexpr(a, in_fn)
        elif t == 'AstExprIndexName':
            wexpr(e['expr'], in_fn)
        elif t == 'AstExprIndexExpr':
            wexpr(e['expr'], in_fn)
            wexpr(e['index'], in_fn)
        elif t == 'AstExprTable':
            for item in e.get('items', []):
                if item.get('key') is not None:
                    wexpr(item['key'], in_fn)
                wexpr(item['value'], in_fn)

    def wblock(block, in_fn):
        for sub in block.get('body', []):
            wstat(sub, in_fn)

    def wstat(sub, in_fn):
        t = sub['type']
        if t == 'AstStatLocal':
            if not in_fn:
                for v in sub['vars']:
                    s.writes.add(local_id(v))
            for v in sub.get('values', []):
                wexpr(v, in_fn)
        elif t == 'AstStatAssign':
            for tgt in sub['vars']:
                tt = tgt['type']
                if tt == 'AstExprLocal':
                    if not in_fn:
                        s.writes.add(local_id(tgt['local']))
                elif tt in ('AstExprIndexName', 'AstExprIndexExpr'):
                    if not in_fn:
                        s.twrite = True
                    wexpr(tgt, in_fn)
                elif tt == 'AstExprGlobal':
                    if not in_fn:
                        s.twrite = True
            for v in sub['values']:
                wexpr(v, in_fn)
        elif t == 'AstStatExpr':
            wexpr(sub['expr'], in_fn)
        elif t == 'AstStatReturn':
            for v in sub.get('list', []):
                wexpr(v, in_fn)
        elif t == 'AstStatIf':
            wexpr(sub['condition'], in_fn)
            wblock(sub['thenbody'], in_fn)
            eb = sub.get('elsebody')
            if eb is not None:
                if eb['type'] == 'AstStatBlock':
                    wblock(eb, in_fn)
                else:
                    wstat(eb, in_fn)
        elif t == 'AstStatWhile':
            wexpr(sub['condition'], in_fn)
            wblock(sub['body'], in_fn)
        elif t == 'AstStatFor':
            wexpr(sub['from'], in_fn)
            wexpr(sub['to'], in_fn)
            if sub.get('step') is not None:
                wexpr(sub['step'], in_fn)
            if not in_fn:
                s.writes.add(local_id(sub['var']))
            wblock(sub['body'], in_fn)
        elif t == 'AstStatLocalFunction':
            if not in_fn:
                s.writes.add(local_id(sub['name']))
            wexpr(sub['func'], in_fn)
        elif t == 'AstStatFunction':
            if not in_fn:
                s.twrite = True
            wexpr(sub['name'], in_fn)
            wexpr(sub['func'], in_fn)
        elif t == 'AstStatBreak':
            pass

    wstat(st, False)
    return s


def expr_has_call(e):
    if not isinstance(e, dict):
        return False
    if e.get('type') == 'AstExprCall':
        return True
    if e.get('type') == 'AstExprFunction':
        return False
    for k in ('expr', 'left', 'right', 'func', 'index'):
        if isinstance(e.get(k), dict) and expr_has_call(e[k]):
            return True
    for a in e.get('args', []):
        if expr_has_call(a):
            return True
    for item in e.get('items', []):
        if isinstance(item, dict):
            if isinstance(item.get('key'), dict) and expr_has_call(item['key']):
                return True
            if expr_has_call(item['value']):
                return True
    return False


# ------------------------------------------------------------------- state
class Entry:
    __slots__ = ('var', 'expr', 'deps', 'rec', 'frozen', 'freeze', 'trivial')

    def __init__(self, var, expr, deps, rec, freeze, trivial):
        self.var, self.expr, self.deps = var, expr, deps
        self.rec, self.frozen = rec, False
        self.freeze, self.trivial = freeze, trivial

    def clone(self):
        e = Entry(self.var, self.expr, self.deps, self.rec,
                  self.freeze, self.trivial)
        e.frozen = self.frozen
        return e


class Rec:
    __slots__ = ('stmt', 'var', 'idx', 'uses', 'subs', 'pure', 'trivial',
                 'shape', 'finalized', 'removable')

    def __init__(self, stmt, var, idx, pure, trivial, shape):
        self.stmt, self.var, self.idx = stmt, var, idx
        self.uses, self.subs = 0, 0
        self.pure, self.trivial, self.shape = pure, trivial, shape
        self.finalized, self.removable = False, False


class BlockSim:
    """Processes one straight-line block (or a whole function body)."""

    def __init__(self, captured, removed):
        self.captured = captured      # set of captured local ids
        self.removed = removed        # set of id(stmt) marked for deletion
        self.stats = Counter()

    # ---- helpers -------------------------------------------------------
    def freeze_side_effects(self, state):
        for ent in state.values():
            if ent.freeze or ent.var in self.captured or \
                    any(d in self.captured for d in ent.deps):
                ent.frozen = True

    def dep_kill(self, state, written):
        for vid in list(state.keys()):
            if state[vid].deps & written:
                del state[vid]

    def finalize(self, rec, removable_here):
        if rec is None or rec.finalized:
            return
        rec.finalized = True
        rec.removable = (removable_here and rec.shape and rec.pure
                         and rec.uses == rec.subs
                         and (rec.trivial or rec.uses <= 1))
        if rec.removable:
            self.removed.add(id(rec.stmt))
            self.stats['removed_defs'] += 1

    # ---- expression rewrite --------------------------------------------
    def subst_expr(self, e, idx, state, current_rec, suffix_pos=False):
        """Returns the (possibly replaced) node for expression `e`."""
        t = e['type']
        if t == 'AstExprLocal':
            vid = local_id(e['local'])
            rec = current_rec.get(vid)
            if rec is not None:
                rec.uses += 1
            ent = state.get(vid)
            if ent is not None and not ent.frozen:
                if ent.trivial or self._only_read(vid, idx, ent):
                    if rec is not None:
                        rec.subs += 1
                    self.stats['substitutions'] += 1
                    return copy.deepcopy(ent.expr)
            return e
        if t == 'AstExprFunction':
            self._count_function_uses(e, current_rec)
            self.run_function_body(e)
            return e
        if t == 'AstExprGroup':
            # the Group itself satisfies suffix positions; do not re-wrap
            e['expr'] = self.subst_expr(e['expr'], idx, state, current_rec,
                                        False)
            return e
        if t == 'AstExprUnary':
            e['expr'] = self.subst_expr(e['expr'], idx, state, current_rec)
            return e
        if t == 'AstExprBinary':
            e['left'] = self.subst_expr(e['left'], idx, state, current_rec)
            e['right'] = self.subst_expr(e['right'], idx, state, current_rec)
            return e
        if t == 'AstExprCall':
            e['func'] = self.subst_expr(e['func'], idx, state, current_rec,
                                        True)
            e['args'] = [self.subst_expr(a, idx, state, current_rec)
                         for a in e.get('args', [])]
            return e
        if t == 'AstExprIndexName':
            e['expr'] = self.subst_expr(e['expr'], idx, state, current_rec,
                                        True)
            return e
        if t == 'AstExprIndexExpr':
            e['expr'] = self.subst_expr(e['expr'], idx, state, current_rec,
                                        True)
            e['index'] = self.subst_expr(e['index'], idx, state, current_rec)
            return e
        if t == 'AstExprTable':
            for item in e.get('items', []):
                if item.get('key') is not None:
                    item['key'] = self.subst_expr(item['key'], idx, state,
                                                  current_rec)
                item['value'] = self.subst_expr(item['value'], idx, state,
                                                current_rec)
            return e
        return e    # literals, globals, varargs

    def _count_read(self, e, current_rec):
        """Count local reads in `e` as unsubstituted uses (write-target
        bases: the table/cell must stay alive, so its def cannot be
        removed even when every other use was inlined)."""
        def w(x):
            if not isinstance(x, dict):
                return
            t = x['type']
            if t == 'AstExprLocal':
                rec = current_rec.get(local_id(x['local']))
                if rec is not None:
                    rec.uses += 1
                return
            if t == 'AstExprFunction':
                return
            for k in ('expr', 'left', 'right', 'func', 'index'):
                if isinstance(x.get(k), dict):
                    w(x[k])
            for a in x.get('args', []):
                w(a)
            for item in x.get('items', []):
                if isinstance(item, dict):
                    if isinstance(item.get('key'), dict):
                        w(item['key'])
                    w(item['value'])
        w(e)

    def _count_function_uses(self, fn, current_rec):
        """Every outer-local ref inside a nested body is an unsubstituted
        use charged to the record currently live for that variable."""
        def wexpr(e):
            t = e['type']
            if t == 'AstExprLocal':
                rec = current_rec.get(local_id(e['local']))
                if rec is not None:
                    rec.uses += 1
            elif t == 'AstExprFunction':
                return  # deeper nesting handled when that body runs
            elif t == 'AstExprGroup':
                wexpr(e['expr'])
            elif t == 'AstExprUnary':
                wexpr(e['expr'])
            elif t == 'AstExprBinary':
                wexpr(e['left']); wexpr(e['right'])
            elif t == 'AstExprCall':
                wexpr(e['func'])
                for a in e.get('args', []):
                    wexpr(a)
            elif t == 'AstExprIndexName':
                wexpr(e['expr'])
            elif t == 'AstExprIndexExpr':
                wexpr(e['expr']); wexpr(e['index'])
            elif t == 'AstExprTable':
                for item in e.get('items', []):
                    if item.get('key') is not None:
                        wexpr(item['key'])
                    wexpr(item['value'])

        def wstat(st):
            t = st['type']
            if t == 'AstStatLocal':
                for v in st.get('values', []):
                    wexpr(v)
            elif t == 'AstStatAssign':
                for tgt in st['vars']:
                    if tgt['type'] != 'AstExprLocal':
                        wexpr(tgt)
                for v in st['values']:
                    wexpr(v)
            elif t == 'AstStatExpr':
                wexpr(st['expr'])
            elif t == 'AstStatReturn':
                for v in st.get('list', []):
                    wexpr(v)
            elif t == 'AstStatIf':
                wexpr(st['condition'])
                wblock(st['thenbody'])
                eb = st.get('elsebody')
                if eb is not None:
                    if eb['type'] == 'AstStatBlock':
                        wblock(eb)
                    else:
                        wstat(eb)
            elif t == 'AstStatWhile':
                wexpr(st['condition'])
                wblock(st['body'])
            elif t == 'AstStatFor':
                wexpr(st['from']); wexpr(st['to'])
                if st.get('step') is not None:
                    wexpr(st['step'])
                wblock(st['body'])
            elif t in ('AstStatLocalFunction', 'AstStatFunction'):
                wexpr(st['func'])

        def wblock(b):
            for st in b.get('body', []):
                wstat(st)

        wblock(fn['body'])

    # ---- block driver ----------------------------------------------------
    def run_function_body(self, fn):
        self.process_block(fn['body'], {}, {}, function_end=True)

    def process_block(self, block, state, current_rec, function_end):
        body = block.get('body', [])
        scans = [scan_stmt(st) for st in body]

        def only_read_factory():
            # positional next-write map per variable for this block
            next_write = {}
            writes_at = {}
            for i, sc in enumerate(scans):
                for vid in sc.writes:
                    writes_at.setdefault(vid, []).append(i)
            for vid, ws in writes_at.items():
                nw = []
                for i, w in enumerate(ws):
                    nw.append(ws[i + 1] if i + 1 < len(ws) else None)
                next_write[vid] = (ws, nw)

            def only_read(vid, idx, ent):
                if vid not in next_write:
                    # never written again: reads to end of block
                    total = sum(sc.reads[vid] for sc in scans[ent.rec.idx:])
                    return total <= 1
                ws, _ = next_write[vid]
                import bisect
                j = bisect.bisect_right(ws, ent.rec.idx)
                end = ws[j] if j < len(ws) else len(scans)
                total = sum(sc.reads[vid] for sc in scans[ent.rec.idx:end + 1])
                return total <= 1
            return only_read

        saved_only_read = getattr(self, '_only_read', None)
        self._only_read = only_read_factory()

        records = []

        def make_rec(stmt, var, idx, expr):
            pure, deps, freeze, trivial = expr_info(expr)
            shape = False
            if not pure or vid_self(var, deps):
                current_rec[var] = None
                state.pop(var, None)
                return
            st_type = stmt['type']
            if st_type == 'AstStatLocal' and len(stmt['vars']) == 1 \
                    and len(stmt.get('values', [])) == 1:
                shape = True
            elif st_type == 'AstStatAssign' and len(stmt['vars']) == 1 \
                    and len(stmt['values']) == 1:
                shape = True
            rec = Rec(stmt, var, idx, pure, trivial, shape)
            records.append(rec)
            current_rec[var] = rec
            state[var] = Entry(var, expr, deps, rec, freeze, trivial)

        def vid_self(var, deps):
            return var in deps

        def nil_entry(var):
            state[var] = Entry(var, {'type': 'AstExprConstantNil'},
                               frozenset(), None, False, True)

        def kill_var(var):
            """A write to `var`: finalize the same-block record, drop the
            entry, and dep-kill everything that read `var`."""
            rec = current_rec.get(var)
            if rec is not None and id(rec.stmt) in body_set:
                self.finalize(rec, True)
            current_rec[var] = None
            state.pop(var, None)
            for vid in list(state.keys()):
                if var in state[vid].deps:
                    del state[vid]

        body_set = set(map(id, body))

        for idx, st in enumerate(body):
            sc = scans[idx]
            t = st['type']

            if t == 'AstStatIf':
                cond_call = expr_has_call(st['condition'])
                st['condition'] = self.subst_expr(st['condition'], idx,
                                                  state, current_rec)
                killed = set(sc.writes)
                reduced = self._reduce(state, killed)
                if cond_call:
                    # the condition's calls run before either branch
                    self.freeze_side_effects(state)
                # branches get UNFROZEN clones when the condition is pure:
                # each branch executes at most once, starting from this
                # point, and its own statements freeze entries as needed
                then_state = {k: v.clone() for k, v in reduced.items()}
                self._branch(st['thenbody'], then_state, dict(current_rec))
                eb = st.get('elsebody')
                if eb is not None:
                    else_state = {k: v.clone() for k, v in reduced.items()}
                    self._branch_else(eb, else_state, dict(current_rec))
                state = self._reduce(state, killed)
                self.freeze_side_effects(state)
                continue

            if t == 'AstStatWhile':
                killed = set(sc.writes)
                post = self._reduce(state, killed)
                # the header re-evaluates every iteration and the body may
                # mutate tables between iterations: only non-freezing
                # entries (literals, name refs with unwritten deps) may
                # fold into it. Freeze first, then substitute.
                self.freeze_side_effects(post)
                st['condition'] = self.subst_expr(st['condition'], idx,
                                                  post, current_rec)
                # loop bodies run N times: a table write anywhere in the
                # body can stale an index entry even at earlier positions
                # on the next iteration, so bodies always get frozen state
                self._branch(st['body'], {k: v.clone() for k, v in
                                          post.items()}, dict(current_rec))
                state = post
                continue

            if t == 'AstStatFor':
                killed = set(sc.writes)
                post = self._reduce(state, killed)
                # from/to/step evaluate exactly once, before iteration 1
                st['from'] = self.subst_expr(st['from'], idx, post,
                                             current_rec)
                st['to'] = self.subst_expr(st['to'], idx, post, current_rec)
                if st.get('step') is not None:
                    st['step'] = self.subst_expr(st['step'], idx, post,
                                                 current_rec)
                # the body iterates over a mutating loop state: frozen
                self.freeze_side_effects(post)
                self._branch(st['body'], {k: v.clone() for k, v in
                                          post.items()}, dict(current_rec))
                state = post
                continue

            if t == 'AstStatReturn':
                st['list'] = [self.subst_expr(v, idx, state, current_rec)
                              for v in st.get('list', [])]
                for rec in records:
                    self.finalize(rec, True)
                self.freeze_side_effects(state)
                continue

            if t == 'AstStatBreak':
                self.freeze_side_effects(state)
                continue

            if t == 'AstStatExpr':
                st['expr'] = self.subst_expr(st['expr'], idx, state,
                                             current_rec)
            elif t == 'AstStatLocal':
                for i, v in enumerate(st.get('values', [])):
                    st['values'][i] = self.subst_expr(v, idx, state,
                                                      current_rec)
                # nested function literals inside the values were already
                # processed by subst_expr
            elif t == 'AstStatAssign':
                for i, tgt in enumerate(st['vars']):
                    if tgt['type'] == 'AstExprIndexExpr':
                        # the base is a read of its locals and, under the
                        # entry invariant (unfrozen + deps intact), may be
                        # substituted with the same rules as any read: a
                        # trivial entry always, a non-trivial one only when
                        # this is its unique read (the def then disappears,
                        # so a constructor base is evaluated once, and a
                        # plain-table write to a discarded fresh table is
                        # unobservable)
                        st['vars'][i]['expr'] = self.subst_expr(
                            tgt['expr'], idx, state, current_rec)
                        st['vars'][i]['index'] = self.subst_expr(
                            tgt['index'], idx, state, current_rec)
                    elif tgt['type'] == 'AstExprIndexName':
                        st['vars'][i]['expr'] = self.subst_expr(
                            tgt['expr'], idx, state, current_rec)
                for i, v in enumerate(st['values']):
                    st['values'][i] = self.subst_expr(v, idx, state,
                                                      current_rec)
            elif t == 'AstStatLocalFunction':
                st['func'] = st['func']  # processed below via make/kill
                self._count_function_uses(st['func'], current_rec)
                self.run_function_body(st['func'])
            elif t == 'AstStatFunction':
                self._count_function_uses(st['func'], current_rec)
                self.run_function_body(st['func'])

            # ---- side-effect freeze ----
            if sc.call or sc.twrite:
                self.freeze_side_effects(state)

            # ---- writes ----
            if t == 'AstStatLocal':
                vids = [local_id(v) for v in st['vars']]
                vals = st.get('values', [])
                for vid in vids:
                    kill_var(vid)
                if not vals:
                    for vid in vids:
                        nil_entry(vid)
                else:
                    all_pure = all(expr_info(v)[0] for v in vals)
                    if all_pure:
                        for i, vid in enumerate(vids):
                            if i < len(vals):
                                make_rec(st, vid, idx, vals[i])
                            else:
                                nil_entry(vid)
                    else:
                        for vid in vids:
                            current_rec[vid] = None
            elif t == 'AstStatAssign':
                local_tgts = [local_id(t2['local']) for t2 in st['vars']
                              if t2['type'] == 'AstExprLocal']
                for vid in local_tgts:
                    kill_var(vid)
                vals = st['values']
                all_pure = all(expr_info(v)[0] for v in vals)
                if local_tgts and all_pure:
                    for i, vid in enumerate(local_tgts):
                        pos = _target_pos(st['vars'], vid)
                        if pos < len(vals):
                            make_rec(st, vid, idx, vals[pos])
                        else:
                            nil_entry(vid)
                else:
                    for vid in local_tgts:
                        current_rec[vid] = None
            elif t == 'AstStatLocalFunction':
                kill_var(local_id(st['name']))

        for rec in records:
            self.finalize(rec, function_end)
        self._only_read = saved_only_read

    def _reduce(self, state, killed):
        out = {}
        for vid, ent in state.items():
            if vid in killed:
                continue
            if ent.deps & killed:
                continue
            out[vid] = ent
        return out

    def _branch(self, block, state, current_rec):
        self.process_block(block, state, current_rec, function_end=False)

    def _branch_else(self, node, state, current_rec):
        if node['type'] == 'AstStatBlock':
            self._branch(node, state, current_rec)
        else:
            # elseif chain: run it as a single-statement block on the
            # branch state (the nested If is dispatched to the If handler)
            wrap = {'type': 'AstStatBlock', 'body': [node]}
            self.process_block(wrap, state, current_rec, function_end=False)


def _target_pos(vars_list, vid):
    for i, t in enumerate(vars_list):
        if t['type'] == 'AstExprLocal' and local_id(t['local']) == vid:
            return i
    return -1


# ------------------------------------------------------------------ passes
def sweep_rhs_pure(e):
    """Purity for dead-store candidacy: pure expressions plus a bare `...`
    (reading varargs has no side effects; a dead `X = ...` is removable)."""
    if e['type'] == 'AstExprVarargs':
        return True
    return expr_info(e)[0]


def dead_store_sweep(root):
    """Final sweep: remove single-target pure defs whose variable has zero
    reads in the whole tree. Covers defs finalized at join points (branch
    bodies), where the positional use accounting must stay conservative but
    every use has actually been inlined away. Write-target bases count as
    reads (the cell/table must stay alive), and closure-body references
    count as reads (upvalues are read at call time)."""
    read_count = Counter()
    candidates = []          # (stmt, local id)

    def visit_block(block):
        for st in block.get('body', []):
            read_count.update(scan_stmt(st).reads)
            visit_stmt(st)
            t = st['type']
            if t == 'AstStatAssign' and len(st['vars']) == 1 \
                    and len(st['values']) == 1 \
                    and st['vars'][0]['type'] == 'AstExprLocal' \
                    and sweep_rhs_pure(st['values'][0]):
                candidates.append((st, local_id(st['vars'][0]['local'])))
            elif t == 'AstStatLocal' and len(st['vars']) == 1 \
                    and len(st.get('values', [])) == 1 \
                    and sweep_rhs_pure(st['values'][0]):
                candidates.append((st, local_id(st['vars'][0])))

    def visit_stmt(st):
        t = st['type']
        if t == 'AstStatIf':
            visit_block(st['thenbody'])
            eb = st.get('elsebody')
            if eb is not None:
                if eb['type'] == 'AstStatBlock':
                    visit_block(eb)
                else:
                    visit_stmt(eb)
        elif t in ('AstStatWhile', 'AstStatFor'):
            visit_block(st['body'])
        elif t in ('AstStatLocalFunction', 'AstStatFunction'):
            visit_block(st['func']['body'])

    visit_block(root)

    dead = {id(st) for st, vid in candidates if read_count[vid] == 0}
    if not dead:
        return 0

    def apply(b):
        b['body'] = [st for st in b.get('body', []) if id(st) not in dead]
        for st in b['body']:
            t = st['type']
            if t == 'AstStatIf':
                apply(st['thenbody'])
                eb = st.get('elsebody')
                if eb is not None:
                    if eb['type'] == 'AstStatBlock':
                        apply(eb)
                    else:
                        apply_if(eb)
            elif t in ('AstStatWhile', 'AstStatFor'):
                apply(st['body'])
            elif t in ('AstStatLocalFunction', 'AstStatFunction'):
                apply(st['func']['body'])

    def apply_if(st):
        apply(st['thenbody'])
        eb = st.get('elsebody')
        if eb is not None:
            if eb['type'] == 'AstStatBlock':
                apply(eb)
            else:
                apply_if(eb)

    apply(root)
    return len(dead)


def prune_decls(root):
    """Drop never-referenced names from no-value local declarations."""
    pruned = 0
    referenced = set()

    def collect(node):
        if isinstance(node, dict):
            t = node.get('type')
            if t == 'AstStatLocal' and not node.get('values'):
                # decl list itself does not count as a reference
                for v in node.get('values', []):
                    pass
                for k, v in node.items():
                    if k != 'vars':
                        collect(v)
                return
            if t == 'AstLocal':
                referenced.add(local_id(node))
                return
            for v in node.values():
                collect(v)
        elif isinstance(node, list):
            for v in node:
                collect(v)

    collect(root)

    def wblock(b):
        nonlocal pruned
        new_body = []
        for st in b.get('body', []):
            t = st['type']
            if t == 'AstStatLocal':
                if not st.get('values'):
                    keep = [v for v in st['vars']
                            if local_id(v) in referenced]
                    pruned += len(st['vars']) - len(keep)
                    if keep:
                        st['vars'] = keep
                        new_body.append(st)
                    # all names dead -> drop the statement entirely
                else:
                    # trailing names only (arity of the value list matters)
                    vars_, vals = st['vars'], st['values']
                    while vars_ and local_id(vars_[-1]) not in referenced:
                        vars_.pop()
                        pruned += 1
                    if len(vals) > len(vars_):
                        st['values'] = vals[:len(vars_)]
                    if vars_:
                        new_body.append(st)
            else:
                wstat(st)
                new_body.append(st)
        b['body'] = new_body

    def wstat(st):
        t = st['type']
        if t == 'AstStatIf':
            wblock(st['thenbody'])
            eb = st.get('elsebody')
            if eb is not None:
                if eb['type'] == 'AstStatBlock':
                    wblock(eb)
                else:
                    wstat(eb)
        elif t in ('AstStatWhile', 'AstStatFor'):
            wblock(st['body'])
        elif t in ('AstStatLocalFunction', 'AstStatFunction'):
            wblock(st['func']['body'])

    wblock(root)
    return pruned


def strip_groups(root):
    def wexpr(e):
        if not isinstance(e, dict):
            return e
        t = e.get('type')
        if t == 'AstExprGroup':
            inner = wexpr(e['expr'])
            if inner['type'] in GROUP_STRIP_OK:
                return inner
            e['expr'] = inner
            return e
        if t in ('AstExprFunction',):
            wblock(e['body'])
            return e
        for k in ('expr', 'left', 'right', 'func', 'index'):
            if isinstance(e.get(k), dict):
                e[k] = wexpr(e[k])
        if isinstance(e.get('args'), list):
            e['args'] = [wexpr(a) for a in e['args']]
        if isinstance(e.get('items'), list):
            for item in e['items']:
                if isinstance(item, dict):
                    if isinstance(item.get('key'), dict):
                        item['key'] = wexpr(item['key'])
                    item['value'] = wexpr(item['value'])
        return e

    def wstat(st):
        t = st['type']
        if t == 'AstStatExpr':
            st['expr'] = wexpr(st['expr'])
        elif t == 'AstStatReturn':
            st['list'] = [wexpr(v) for v in st.get('list', [])]
        elif t == 'AstStatLocal':
            st['values'] = [wexpr(v) for v in st.get('values', [])]
        elif t == 'AstStatAssign':
            st['values'] = [wexpr(v) for v in st['values']]
            for i, tgt in enumerate(st['vars']):
                if tgt['type'] == 'AstExprIndexExpr':
                    st['vars'][i] = wexpr(tgt)
        elif t == 'AstStatIf':
            st['condition'] = wexpr(st['condition'])
            wblock(st['thenbody'])
            eb = st.get('elsebody')
            if eb is not None:
                if eb['type'] == 'AstStatBlock':
                    wblock(eb)
                else:
                    wstat(eb)
        elif t in ('AstStatWhile',):
            st['condition'] = wexpr(st['condition'])
            wblock(st['body'])
        elif t == 'AstStatFor':
            st['from'] = wexpr(st['from'])
            st['to'] = wexpr(st['to'])
            if st.get('step') is not None:
                st['step'] = wexpr(st['step'])
            wblock(st['body'])
        elif t in ('AstStatLocalFunction', 'AstStatFunction'):
            wblock(st['func']['body'])

    def wblock(b):
        for st in b.get('body', []):
            wstat(st)

    wblock(root)


def dotify_keys(root):
    """t["key"] -> t.key where key is an identifier-safe non-keyword."""
    import re
    ident = re.compile(r'^[A-Za-z_][A-Za-z0-9_]*$')

    def wnode(node):
        if isinstance(node, dict):
            if node.get('type') == 'AstExprIndexExpr':
                wnode(node['expr'])
                wnode(node['index'])
                k = node['index']
                if k['type'] == 'AstExprConstantString' \
                        and ident.match(k['value']) \
                        and k['value'] not in KEYWORDS:
                    return {'type': 'AstExprIndexName',
                            'expr': node['expr'],
                            'index': k['value'],
                            'op': '.'}
                return node
            for kk, vv in node.items():
                if isinstance(vv, dict):
                    node[kk] = wnode(vv)
                elif isinstance(vv, list):
                    node[kk] = [wnode(x) if isinstance(x, dict) else x
                                for x in vv]
            return node
        return node

    def wroot(node):
        if isinstance(node, dict):
            if node.get('type') == 'AstExprIndexExpr':
                node = wnode(node)
            for kk, vv in node.items():
                if isinstance(vv, dict):
                    node[kk] = wroot(vv)
                elif isinstance(vv, list):
                    node[kk] = [wroot(x) if isinstance(x, dict) else x
                                for x in vv]
        return node

    return wroot(root)


# ------------------------------------------------------------------ printer
BINOP = {
    'Or': (1, 'l'), 'And': (2, 'l'),
    'CompareEq': (3, 'n'), 'CompareNe': (3, 'n'), 'CompareLt': (3, 'n'),
    'CompareLe': (3, 'n'), 'CompareGt': (3, 'n'), 'CompareGe': (3, 'n'),
    'Concat': (9, 'r'),
    'Add': (10, 'l'), 'Sub': (10, 'l'),
    'Mul': (11, 'l'), 'Div': (11, 'l'), 'FloorDiv': (11, 'l'),
    'Mod': (11, 'l'),
    'Pow': (14, 'r'),
}
BINOP_TEXT = {'Or': 'or', 'And': 'and', 'CompareEq': '==', 'CompareNe': '~=',
              'CompareLt': '<', 'CompareLe': '<=', 'CompareGt': '>',
              'CompareGe': '>=', 'Concat': '..', 'Add': '+', 'Sub': '-',
              'Mul': '*', 'Div': '/', 'FloorDiv': '//', 'Mod': '%',
              'Pow': '^'}
UNOP_TEXT = {'Not': 'not', 'Len': '#', 'Minus': '-'}
UNARY_PREC = 12
_IDENT = re.compile(r'^[A-Za-z_][A-Za-z0-9_]*$')


def fmt_number(v):
    if isinstance(v, int):
        return str(v)
    if v != v or v in (float('inf'), float('-inf')):
        return '1e999' if v > 0 else '-1e999'
    if v.is_integer() and abs(v) < 1e16:
        return str(int(v))
    return repr(v)


def fmt_string(s):
    out = ['"']
    for ch in s:
        o = ord(ch)
        if ch == '"':
            out.append('\\"')
        elif ch == '\\':
            out.append('\\\\')
        elif ch == '\n':
            out.append('\\n')
        elif ch == '\r':
            out.append('\\r')
        elif ch == '\t':
            out.append('\\t')
        elif o < 0x20 or o == 0x7f:
            out.append('\\%03d' % o)
        else:
            out.append(ch)
    out.append('"')
    # lone surrogates cannot round-trip through UTF-8; escape them
    try:
        ''.join(out).encode('utf-8')
        return ''.join(out)
    except UnicodeEncodeError:
        return '"' + ''.join(
            ch if ord(ch) >= 0x20 and ord(ch) != 0x7f and ord(ch) < 0x80
            and ch != '"' and ch != '\\' else
            ('\\%03d' % ord(ch) if ord(ch) < 0x80 else _escape_utf8(ch))
            for ch in s) + '"'


def _escape_utf8(ch):
    b = ch.encode('utf-8', 'surrogatepass')
    return ''.join('\\%03d' % x for x in b)


def print_expr(e, min_prec=0, depth=0):
    t = e['type']
    if t == 'AstExprConstantNumber':
        s = fmt_number(e['value'])
    elif t == 'AstExprConstantString':
        s = fmt_string(e['value'])
    elif t == 'AstExprConstantBool':
        s = 'true' if e['value'] else 'false'
    elif t == 'AstExprConstantNil':
        s = 'nil'
    elif t == 'AstExprLocal':
        s = e['local']['name']
    elif t == 'AstExprGlobal':
        s = e['global']
    elif t == 'AstExprVarargs':
        s = '...'
    elif t == 'AstExprGroup':
        s = '(' + print_expr(e['expr'], 0, depth) + ')'
    elif t == 'AstExprUnary':
        op = UNOP_TEXT[e['op']]
        operand = print_expr(e['expr'], UNARY_PREC, depth)
        if op == '-' and operand.startswith('-'):
            operand = ' ' + operand
        s = op + ' ' + operand if op == 'not' else op + operand
    elif t == 'AstExprBinary':
        p, assoc = BINOP[e['op']]
        op = ' ' + BINOP_TEXT[e['op']] + ' '
        if assoc == 'l':
            l, r = p, p + 1
        elif assoc == 'r':
            l, r = p + 1, p
        else:
            l, r = p + 1, p + 1
        s = print_expr(e['left'], l, depth) + op \
            + print_expr(e['right'], r, depth)
    elif t == 'AstExprCall':
        if e.get('self'):
            base = print_expr(e['func']['expr'], 0, depth)
            name = e['func']['index']
            s = f'{base}:{name}(' + ', '.join(
                print_expr(a, 0, depth) for a in e['args']) + ')'
        else:
            f = e['func']
            fs = print_expr(f, 0, depth)
            if f['type'] not in SUFFIX_OK:
                fs = '(' + fs + ')'
            s = fs + '(' + ', '.join(print_expr(a, 0, depth)
                                     for a in e['args']) + ')'
    elif t == 'AstExprIndexName':
        base = print_expr(e['expr'], 0, depth)
        if e['expr']['type'] not in SUFFIX_OK:
            base = '(' + base + ')'
        s = f'{base}.{e["index"]}'
    elif t == 'AstExprIndexExpr':
        base = print_expr(e['expr'], 0, depth)
        if e['expr']['type'] not in SUFFIX_OK:
            base = '(' + base + ')'
        s = f'{base}[{print_expr(e["index"], 0, depth)}]'
    elif t == 'AstExprTable':
        parts = []
        for item in e.get('items', []):
            k = item.get('key')
            if item.get('kind') == 'record' or (
                    k is not None and k['type'] == 'AstExprConstantString'
                    and _IDENT.match(k['value'])
                    and k['value'] not in KEYWORDS):
                parts.append(f'{k["value"]} = '
                             f'{print_expr(item["value"], 0, depth)}')
            elif k is None:
                parts.append(print_expr(item['value'], 0, depth))
            else:
                parts.append(f'[{print_expr(k, 0, depth)}] = '
                             f'{print_expr(item["value"], 0, depth)}')
        s = '{' + ', '.join(parts) + '}'
    elif t == 'AstExprFunction':
        args = [a['name'] for a in e.get('args', [])]
        if e.get('vararg'):
            args.append('...')
        head = 'function(' + ', '.join(args) + ')'
        body = print_block(e['body'], depth + 1)
        s = head
        if body:
            s += '\n' + '\n'.join(body) + '\n' + '    ' * depth + 'end'
        else:
            s += ' end'
    else:
        raise AssertionError(f'printer: unhandled expr {t}')

    my_prec = BINOP[e['op']][0] if t == 'AstExprBinary' else (
        UNARY_PREC if t == 'AstExprUnary' else 99)
    if my_prec < min_prec:
        return '(' + s + ')'
    return s


def print_block(block, depth):
    lines = []
    ind = '    ' * depth
    for st in block.get('body', []):
        text = print_stmt(st, depth)
        # a statement opening with '(' is ambiguous after a previous
        # statement (Luau: "this looks like an argument list"); attach the
        # disambiguating ';' to the previous statement -- a block-leading
        # '(' after then/do/else/function is unambiguous and needs nothing
        if text.startswith('(') and lines:
            lines[-1] = lines[-1] + ';'
        lines.append(ind + text)
    return lines


def print_stmt(st, depth):
    t = st['type']
    end_ind = '    ' * depth
    if t == 'AstStatLocal':
        names = ', '.join(v['name'] for v in st['vars'])
        if st.get('values'):
            return f'local {names} = ' + ', '.join(
                print_expr(v, 0, depth) for v in st['values'])
        return f'local {names}'
    if t == 'AstStatAssign':
        tgts = ', '.join(print_expr(v, 0, depth) for v in st['vars'])
        return tgts + ' = ' + ', '.join(print_expr(v, 0, depth)
                                        for v in st['values'])
    if t == 'AstStatExpr':
        return print_expr(st['expr'], 0, depth)
    if t == 'AstStatReturn':
        if st.get('list'):
            return 'return ' + ', '.join(print_expr(v, 0, depth)
                                         for v in st['list'])
        return 'return'
    if t == 'AstStatBreak':
        return 'break'
    if t == 'AstStatIf':
        out = ['if ' + print_expr(st['condition'], 0, depth) + ' then']
        out += print_block(st['thenbody'], depth + 1)
        eb = st.get('elsebody')
        while eb is not None:
            if eb['type'] == 'AstStatIf':
                out.append(end_ind + 'elseif '
                           + print_expr(eb['condition'], 0, depth)
                           + ' then')
                out += print_block(eb['thenbody'], depth + 1)
                eb = eb.get('elsebody')
            else:
                out.append(end_ind + 'else')
                out += print_block(eb, depth + 1)
                eb = None
        out.append(end_ind + 'end')
        return '\n'.join(out)
    if t == 'AstStatWhile':
        out = ['while ' + print_expr(st['condition'], 0, depth) + ' do']
        out += print_block(st['body'], depth + 1)
        out.append(end_ind + 'end')
        return '\n'.join(out)
    if t == 'AstStatFor':
        head = (f'for {st["var"]["name"]} = '
                f'{print_expr(st["from"], 0, depth)}, '
                f'{print_expr(st["to"], 0, depth)}')
        if st.get('step') is not None:
            head += ', ' + print_expr(st['step'], 0, depth)
        out = [head + ' do']
        out += print_block(st['body'], depth + 1)
        out.append(end_ind + 'end')
        return '\n'.join(out)
    if t == 'AstStatLocalFunction':
        fn = st['func']
        args = [a['name'] for a in fn.get('args', [])]
        if fn.get('vararg'):
            args.append('...')
        out = [f'local function {st["name"]["name"]}('
               + ', '.join(args) + ')']
        out += print_block(fn['body'], depth + 1)
        out.append(end_ind + 'end')
        return '\n'.join(out)
    if t == 'AstStatFunction':
        fn = st['func']
        args = [a['name'] for a in fn.get('args', [])]
        if fn.get('vararg'):
            args.append('...')
        name = st['name']
        if name['type'] == 'AstExprGlobal':
            ns = name['global']
        elif name['type'] == 'AstExprIndexName':
            base = print_expr(name['expr'], 0, depth)
            if name['expr']['type'] not in SUFFIX_OK:
                base = '(' + base + ')'
            ns = f'{base}.{name["index"]}'
        else:
            ns = print_expr(name, 0, depth)
        out = [f'function {ns}(' + ', '.join(args) + ')']
        out += print_block(fn['body'], depth + 1)
        out.append(end_ind + 'end')
        return '\n'.join(out)
    if t == 'AstStatBlock':
        return '\n'.join(print_block(st, depth))
    raise AssertionError(f'printer: unhandled stat {t}')


def render(root):
    body = print_block(root, 0)
    return '\n'.join(body) + '\n'


# -------------------------------------------------------------------- main
def main():
    src = pathlib.Path(sys.argv[1] if len(sys.argv) > 1
                       else ROOT / 'work/luaq/recovered.luau')
    dst = pathlib.Path(sys.argv[2] if len(sys.argv) > 2
                       else ROOT / 'work/luaq/compacted.luau')

    ast = load_ast(src)
    root = ast['root']

    total = Counter()
    for it in range(8):
        captured = analyze_capture(root)
        removed = set()
        sim = BlockSim(captured, removed)
        sim.process_block(root, {}, {}, function_end=True)

        # apply statement removals
        def apply(b):
            b['body'] = [st for st in b.get('body', [])
                         if id(st) not in removed]
            for st in b['body']:
                t = st['type']
                if t == 'AstStatIf':
                    apply(st['thenbody'])
                    eb = st.get('elsebody')
                    if eb is not None:
                        if eb['type'] == 'AstStatBlock':
                            apply(eb)
                        else:
                            apply_if(eb)
                elif t in ('AstStatWhile', 'AstStatFor'):
                    apply(st['body'])
                elif t in ('AstStatLocalFunction', 'AstStatFunction'):
                    apply(st['func']['body'])

        def apply_if(st):
            # elseif chains are nested Ifs; their blocks need filtering too
            apply(st['thenbody'])
            eb = st.get('elsebody')
            if eb is not None:
                if eb['type'] == 'AstStatBlock':
                    apply(eb)
                else:
                    apply_if(eb)

        apply(root)
        swept = dead_store_sweep(root)
        pruned = prune_decls(root)
        total['substitutions'] += sim.stats['substitutions']
        total['removed_defs'] += sim.stats['removed_defs']
        total['swept_dead_stores'] = total.get('swept_dead_stores', 0) + swept
        total['pruned_names'] += pruned
        print(f'[iter {it}] substitutions={sim.stats["substitutions"]} '
              f'removed_defs={sim.stats["removed_defs"]} swept={swept} '
              f'pruned={pruned}')
        if sim.stats['substitutions'] == 0 and sim.stats['removed_defs'] == 0 \
                and swept == 0 and pruned == 0:
            break

    strip_groups(root)
    root = dotify_keys(root)

    out = render(root)
    dst.write_text(out, encoding='utf-8')
    print(f'wrote {dst} ({out.count(chr(10))} lines, {len(out)} bytes) '
          f'from {src}')
    print(f'total: {dict(total)}')


if __name__ == '__main__':
    main()
