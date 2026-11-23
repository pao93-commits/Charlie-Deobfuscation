#!/usr/bin/env python3
"""l2_loopmap2.py -- re-extract the four vm38 dispatch-loop op maps by
enumerating all root-to-leaf paths of the dispatch if-tree and solving each
leaf's constraint set over opcodes 0..255.

The session-20 l2_loopmap.py extraction mis-assigned nodes: empty dispatch
branches (no-op opcodes) got the next non-empty branch's node.  Here each
leaf = (constraint list, statements); the satisfying opcode set is computed
exactly:
  |set| == 1  -> the leaf is that opcode's handler
  |set| == 0  -> dead branch (ignored)
  |set| >= 2  -> the leaf is a no-op range (empty-body fall-through) unless
                 the body is non-empty, in which case it is flagged

Usage: l2_loopmap2.py [--write]
"""
import json, shutil, sys

BASE = '/home/z/my-project/Charlie-Deobfuscation'
OPN = {'CompareGe': 'Ge', 'CompareLt': 'Lt', 'CompareEq': 'Eq',
       'CompareNe': 'Ne', 'CompareGt': 'Gt', 'CompareLe': 'Le'}
FLIP = {'Eq': 'Ne', 'Ne': 'Eq', 'Lt': 'Ge', 'Ge': 'Lt',
        'Gt': 'Le', 'Le': 'Gt'}


def load_fn_chain():
    a = json.load(open(f'{BASE}/work/l2/v151_99ba87_vm38_ast.json'))
    n0 = a['root']['body'][0]
    vals = n0.get('values')
    lst = vals.get('list', []) if isinstance(vals, dict) else (vals or [])
    outer = lst[0]
    outer_body = (outer.get('body') or {}).get('body') or []
    ret = outer_body[1]
    rvals = ret.get('list') or []
    if isinstance(rvals, dict):
        rvals = rvals.get('list', [])
    middle = rvals[0]
    mid_body = (middle.get('body') or {}).get('body') or []
    ret2 = mid_body[1]
    rvals2 = ret2.get('list') or []
    if isinstance(rvals2, dict):
        rvals2 = rvals2.get('list', [])
    inner = rvals2[0]
    return inner


def find_loops(inner_body):
    loops = []
    stack = list(inner_body)
    while stack:
        n = stack.pop(0)
        if not isinstance(n, dict):
            continue
        if n.get('type') == 'AstStatWhile':
            cond = n.get('condition') or {}
            if cond.get('type') == 'AstExprConstantBool' and cond.get('value'):
                wbody = n.get('body')
                body = wbody.get('body') if isinstance(wbody, dict) else (wbody or [])
                chain = None
                opvar = None
                for st in body:
                    if not isinstance(st, dict):
                        continue
                    if st.get('type') == 'AstStatLocal':
                        vs = st.get('vars') or []
                        vals = st.get('values')
                        vlist = vals.get('list') if isinstance(vals, dict) else (vals or [])
                        if vs and vlist and vlist[0].get('type') == 'AstExprIndexExpr':
                            expr = vlist[0]
                            ix = expr.get('index')
                            if isinstance(ix, dict) and ix.get('type') == 'AstExprLocal':
                                v0 = vs[0]
                                nm = (v0.get('local') or {}).get('name') if isinstance(v0, dict) else None
                                nm = nm or (v0.get('name') if isinstance(v0, dict) else None)
                                opvar = nm
                    elif st.get('type') == 'AstStatAssign' and opvar is None:
                        # loop3 form: `T = X[c]` (the opvar pre-declared outer)
                        vlist = st.get('vars') or []
                        vals2 = st.get('values')
                        rlist = vals2.get('list') if isinstance(vals2, dict) else (vals2 or [])
                        if vlist and rlist and rlist[0].get('type') == 'AstExprIndexExpr':
                            v0 = vlist[0]
                            nm = (v0.get('local') or {}).get('name') if isinstance(v0, dict) else None
                            nm = nm or (v0.get('name') if isinstance(v0, dict) else None)
                            opvar = nm
                    elif st.get('type') == 'AstStatIf' and chain is None:
                        chain = st
                loops.append((chain, opvar))
                continue
        for k, v in n.items():
            if k == 'location':
                continue
            if isinstance(v, dict):
                stack.append(v)
            elif isinstance(v, list):
                stack.extend(x for x in v if isinstance(x, dict))
    return loops


def parse_cond(cond, var):
    """Return (op, value) with op in {Ge,Lt,Eq,Ne,Gt,Le} or None."""
    if not isinstance(cond, dict):
        return None
    t = cond.get('type')
    if t == 'AstExprUnary' and cond.get('op') == 'Not':
        inner = parse_cond(cond.get('expr'), var)
        if inner:
            op, v = inner
            return (FLIP.get(op, op), v)
        return None
    if t != 'AstExprBinary':
        return None
    op = OPN.get(cond.get('op'), cond.get('op'))
    left, right = cond.get('left'), cond.get('right')
    lv = (left.get('local') or {}).get('name') if isinstance(left, dict) and left.get('type') == 'AstExprLocal' else None
    rv = (right.get('local') or {}).get('name') if isinstance(right, dict) and right.get('type') == 'AstExprLocal' else None
    if lv == var and isinstance(right, dict) and right.get('type') == 'AstExprConstantNumber':
        return (op, right.get('value'))
    if rv == var and isinstance(left, dict) and left.get('type') == 'AstExprConstantNumber':
        return (FLIP.get(op, op), left.get('value'))
    return None


def sat(constraints, v):
    for op, val in constraints:
        if op == 'Eq' and v != val:
            return False
        if op == 'Ne' and v == val:
            return False
        if op == 'Lt' and not v < val:
            return False
        if op == 'Le' and not v <= val:
            return False
        if op == 'Gt' and not v > val:
            return False
        if op == 'Ge' and not v >= val:
            return False
    return True


def stmts_of(x):
    if x is None:
        return []
    if isinstance(x, list):
        return x
    body = x.get('body')
    if isinstance(body, dict):
        return body.get('body', [])
    if isinstance(body, list):
        return body
    return []


def unwrap_branch(tb, constraints, leaves, depth, maxdepth, prefix=None):
    """Handle a branch body: recurse into a single nested if (directly or
    inside a block); handle the shadow-local + trailing-if pattern;
    otherwise record it as a leaf."""
    prefix = prefix or []
    tb_ifs = [x for x in tb if isinstance(x, dict) and x.get('type') == 'AstStatIf']
    if len(tb) == 1 and len(tb_ifs) == 1:
        collect_leaves(tb_ifs[0], constraints, leaves, depth + 1, maxdepth, prefix)
        return
    blocks = [x for x in tb if isinstance(x, dict) and x.get('type') == 'AstStatBlock']
    if len(tb) == 1 and len(blocks) == 1:
        inner = blocks[0].get('body')
        inner_stmts = inner.get('body') if isinstance(inner, dict) else inner
        inner_stmts = inner_stmts or []
        inner_ifs = [x for x in inner_stmts
                     if isinstance(x, dict) and x.get('type') == 'AstStatIf']
        if len(inner_stmts) == 1 and len(inner_ifs) == 1:
            collect_leaves(inner_ifs[0], constraints, leaves, depth + 1, maxdepth, prefix)
            return
    # shadow-local prefix + trailing dispatch if: `local Z = c; if ... end`
    if tb and len(tb_ifs) == 1 and tb_ifs[0] is tb[-1]:
        head = tb[:-1]
        if all(is_shadow_local(x) for x in head):
            collect_leaves(tb_ifs[0], constraints, leaves, depth + 1, maxdepth,
                           prefix + head)
            return
    leaves.append((constraints, prefix + tb))


def is_shadow_local(st):
    """`local X = c` -- the program-counter shadow declaration."""
    if not isinstance(st, dict) or st.get('type') != 'AstStatLocal':
        return False
    vs = st.get('vars') or []
    vals = st.get('values')
    vlist = vals.get('list') if isinstance(vals, dict) else (vals or [])
    if len(vs) != 1 or len(vlist) != 1:
        return False
    v0 = vlist[0]
    if v0.get('type') != 'AstExprLocal':
        return False
    return (v0.get('local') or {}).get('name') == 'c'


def collect_leaves(node, constraints, leaves, depth=0, maxdepth=200, prefix=None):
    """Enumerate root-to-leaf paths: leaves = (constraints, stmts).
    `prefix` = shadow-local statements prepended to each leaf body."""
    if depth > maxdepth:
        return
    prefix = prefix or []
    if isinstance(node, dict) and node.get('type') == 'AstStatBlock':
        stmts = stmts_of(node)
        unwrap_branch(stmts, constraints, leaves, depth, maxdepth, prefix)
        return
    if not isinstance(node, dict) or node.get('type') != 'AstStatIf':
        leaves.append((list(constraints), prefix + stmts_of(node)))
        return
    cond = parse_cond(node.get('condition'), CUR_VAR[0])
    if cond is None:
        leaves.append((list(constraints), prefix + stmts_of(node)))
        return
    op, val = cond
    thenbody = node.get('thenbody')
    tb = stmts_of(thenbody)
    elsebody = node.get('elsebody')
    # then branch: constraint holds -- recurse through nested if/block
    unwrap_branch(tb, constraints + [(op, val)], leaves, depth + 1, maxdepth, prefix)
    # else branch: constraint negated
    neg = (FLIP.get(op, op), val)
    if elsebody is not None:
        collect_leaves(elsebody, constraints + [neg], leaves, depth + 1, maxdepth, prefix)
    else:
        leaves.append((constraints + [neg], list(prefix)))


CUR_VAR = ['s']


def extract():
    inner = load_fn_chain()
    inner_body = (inner.get('body') or {}).get('body') or []
    loops = find_loops(inner_body)
    print(f'dispatch loops found: {len(loops)}')
    maps = []
    for i, (chain, opvar) in enumerate(loops):
        CUR_VAR[0] = opvar or 's'
        leaves = []
        collect_leaves(chain, [], leaves)
        out = {}
        shared = 0
        dead = 0
        for constraints, stmts in leaves:
            s = [v for v in range(0, 256) if sat(constraints, v)]
            if not s:
                dead += 1
                continue
            if len(s) == 1:
                if stmts:
                    out.setdefault(s[0], []).extend(stmts)
                else:
                    out.setdefault(s[0], [])
            else:
                # a multi-op leaf = the vm38's SHARED handler branch (the
                # compiler merged identical opcodes); the statements apply
                # to every opcode in the satisfying set
                if stmts:
                    shared += 1
                for v in s:
                    out.setdefault(v, []).extend(stmts)
        n_real = sum(1 for v, stmts in out.items() if stmts)
        print(f'  loop{i}: opvar={opvar} leaves={len(leaves)} ops={len(out)} '
              f'handlers={n_real} shared-branches={shared} dead={dead}')
        maps.append(out)
    return maps


def main():
    write = '--write' in sys.argv
    maps = extract()
    if not write:
        for L in range(4):
            old = json.load(open(f'{BASE}/work/l2/v151_99ba87_loop{L}_ops.json'))
            oldn = old['nodes']
            new = {str(k): v for k, v in maps[L].items() if v}
            changed = []
            for op in sorted(set(list(oldn.keys()) + list(new.keys())),
                             key=lambda x: int(x)):
                o = oldn.get(op)
                n = new.get(op)
                if bool(o) != bool(n):
                    changed.append((op, 'handler->noop' if o else 'noop->handler'))
            print(f'loop{L}: {len(changed)} opcode semantics differ')
            for op, kind in changed[:20]:
                print(f'   op{op}: {kind}')
        return
    for L in range(4):
        path = f'{BASE}/work/l2/v151_99ba87_loop{L}_ops.json'
        bak = path + '.orig'
        try:
            shutil.copyfile(path, bak)
        except Exception:
            pass
        old = json.load(open(path))
        new = {str(k): v for k, v in maps[L].items() if v}
        json.dump({'nodes': new, 'shadows': old.get('shadows')},
                  open(path, 'w'))
        print(f'loop{L}: wrote {len(new)} entries '
              f'({sum(1 for v in new.values() if v)} handlers, '
              f'{len(old.get("nodes", {}))} before); backup {bak}')


if __name__ == '__main__':
    main()
