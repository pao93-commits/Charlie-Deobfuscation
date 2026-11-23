#!/usr/bin/env python3
"""luaq_reconstruct.py -- structure the lifted register-level IR into clean
Lua source.

Input : work/luaq/dump/lifted_ir.json (per-instruction statements)
Output: work/luaq/restructured.luau

Structure passes:
 1. entry binding: each proto's C param-map -> `r{c1}, r{c2} = ...`
 2. loop recovery: backward goto edges -> `while true do ... end`
    (the back-edge goto removed; loops nest naturally)
 3. closure#N -> the child function reference (semantic name)
 4. pack/unpack fusion: single-use `rA = table.pack(f(...))` feeding
    `g(table.unpack(rA, 1, rA.n))` -> `g(f(...))`
 5. register liveness trim: unused leading registers stay (cheap), dead
    `local` declarations keep (correctness first)
"""
import json, pathlib, re, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
from luaq_structure2 import structure_function

ROOT = pathlib.Path(__file__).resolve().parent.parent
D = ROOT / 'work' / 'luaq' / 'dump'
IR = json.load(open(D / 'lifted_ir.json'))
prog = json.load(open(D / 'program.json'))
protos = {p['pid']: p for p in prog['protos']}
by_name = {p['name']: p for p in prog['protos']}

IND = '    '


def resolve_closures(lines, proto):
    """closure#N -> the N-th child function's name."""
    out = []
    for ln in lines:
        def _sub(m):
            c = child_of(proto, int(m.group(1)))
            if c is None:
                return m.group(0)
            return fname(c)
        out.append(re.sub(r'closure#(\d+)', _sub, ln))
    return out


def child_of(proto, n):
    kids = proto.get('children') or []
    if 1 <= n <= len(kids):
        cid = kids[n - 1]
        return protos.get(cid) if cid else None
    return None


def fname(p):
    return 'P_' + p['name'].replace('.', '_')


def structure(pr):
    """Emit one proto body with loops from back-edges."""
    ins = sorted(pr['ins'], key=lambda x: x['pc'])
    lines = []
    back = {}
    for i in ins:
        for s in i['stmts']:
            m = re.fullmatch(r'goto L(\d+)', s.strip())
            if m:
                t = int(m.group(1))
                if t <= i['pc']:
                    back.setdefault(t, i['pc'])
    # map: pc -> open/close loop decisions
    closes = {}
    for h, src in back.items():
        closes.setdefault(src, []).append(h)
    open_cnt = 0
    for i in ins:
        pc = i['pc']
        if pc in back and pc <= back[pc]:
            lines.append('    while true do')
            open_cnt += 1
        if i['stmts']:
            lines.append(f'    ::L{pc}::')
            for s in i['stmts']:
                sm = re.fullmatch(r'goto L(\d+)', s.strip())
                if sm and int(sm.group(1)) <= pc:
                    continue          # back edge: implicit loop repeat
                lines.append('    ' + s)
        if pc in closes:
            for _ in closes[pc]:
                if open_cnt:
                    lines.append('    end')
                    open_cnt -= 1
    while open_cnt:
        lines.append('    end')
        open_cnt -= 1
    return lines


def fuse_packs(lines):
    """Fuse single-use `rA = table.pack(CALL)` feeding
    `f(table.unpack(rA, 1, rA.n))` -> `f(CALL)` (multi-return relay)."""
    out = list(lines)
    changed = True
    while changed:
        changed = False
        for idx, ln in enumerate(out):
            m = re.match(r'\s*r(\d+) = table\.pack\((.*)\)\s*$', ln)
            if not m:
                continue
            reg, expr = m.group(1), m.group(2)
            # the pack expression must be a call (multi-return semantics)
            if not re.search(r'\w+\(.*\)', expr):
                continue
            uses = [j for j, l2 in enumerate(out)
                    if j != idx and re.search(rf'\br{reg}\b', l2)]
            if len(uses) != 1:
                continue
            target = out[uses[0]]
            pat = rf'table\.unpack\(r{reg}, 1, r{reg}\.n\)'
            if not re.search(pat, target):
                continue
            out[uses[0]] = re.sub(pat, expr, target)
            del out[idx]
            changed = True
            break
    return out


def main():
    out = []
    # prelude: the runtime helpers the reconstruction references
    out.append('local function kit_s(x)')
    out.append('    assert(x ~= nil)')
    out.append('    return x')
    out.append('end')
    out.append('local function kit_j(t, a, b, i, v)')
    out.append('    t[i] = v')
    out.append('    return t')
    out.append('end')
    out.append('local varargs')
    from luaq_lift import materialize, lu
    # forward declarations: protos reference children defined later in
    # the file (the VM resolves them at runtime via closure descriptors)
    allnames = [fname(p) for p in prog['protos']]
    for i in range(0, len(allnames), 8):
        out.append('local ' + ', '.join(allnames[i:i + 8]))
    for pr in IR:
        p = by_name[pr['name']]
        name = fname(p)
        out.append(f'function {name}(env, ...)')
        if p['T'] > 0:
            out.append(IND + 'local ' + ', '.join(
                f'r{i}' for i in range(1, p['T'] + 1)))
        # wrapped-constant cells this proto writes: K{n} starts as the
        # materialized initial constant, boxed in a one-slot table
        for cell in pr.get('cells') or []:
            v = materialize(p, cell)
            out.append(IND + f'local K{cell} = {{{lu(v)}}}')
        # entry binding: the proto's C param map (the VM adds 1 to each
        # parsed value -- P.C[o] = b()+1 -- so register = c + 1)
        cmap = p.get('C') or []
        if cmap:
            out.append(IND + ', '.join(f'r{c + 1}' for c in cmap)
                       + ' = ...')
        # flat body: one label line per pc + the lifted statements
        flat = []
        for i in sorted(pr['ins'], key=lambda x: x['pc']):
            flat.append(f'::L{i["pc"]}::')
            for s in i['stmts']:
                flat.extend(s.split('\n'))
        flat = fuse_packs(flat)
        body = structure_function(flat)
        body = resolve_closures(body, p)
        out.extend(body)
        out.append('end')
        out.append('')
    src = '\n'.join(out) + '\n'
    (ROOT / 'work' / 'luaq' / 'restructured.luau').write_text(src)
    print(f'wrote restructured.luau: {len(src)} bytes, '
          f'{len(IR)} protos, {src.count(chr(10))} lines')


if __name__ == '__main__':
    main()
