#!/usr/bin/env python3
"""nestedvm_ship.py -- produce the final .devirt.luau for a v15 nested-VM
sample.

Walks the trace-verified CFG from the entry, lifts the executed path (the
COMPLETE nested-VM execution -- the call returns via op-27) to structured
Luau with renameable locals and real helper identities, and appends the
tiny sub-protos as functions.  No comments, no over-spread, no CFF.

Usage: nestedvm_ship.py <capdir> <stem> <out.luau>
"""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import nestedvm_emit as NE


def collect_path(w, entry):
    """Linearized statement list along the walked CFG (the executed path)."""
    stmts = []
    J = entry
    seen = set()
    while True:
        if J in seen or not isinstance(J, int) or J not in w.kind:
            break
        seen.add(J)
        st = w.stmts.get(J)
        if st:
            stmts.append((J, st))
        kinds = w.kind[J]
        edges = w.edges.get(J, [])
        if kinds == 'ret' or not edges:
            break
        J = edges[0][1]
    return stmts, seen


def main():
    capdir, stem, outp = sys.argv[1], sys.argv[2], sys.argv[3]
    p1, ex = NE.load(capdir, stem)
    dq = json.load(open(os.path.join(capdir, stem + "_pd_dq.json")))
    u, o, x, z = NE.full_array(p1, dq, ex)
    Q = p1.get("Q", {})
    w = NE.Walker(u, o, x, z, Q)
    seen = w.walk(1)
    path, slots = collect_path(w, 1)
    used = set()
    for _, st in path:
        for tok in __import__('re').findall(r'\br\d+\b', st):
            used.add(int(tok[1:]))
    lines = []
    if used:
        names = ', '.join('r%d' % i for i in sorted(used))
        lines.append('local ' + names)
    for J, st in path:
        lines.append(st)
    lines.append('return')
    body = '\n'.join(lines)

    out = []
    out.append('local buffer_1 = buffer.create(1)')
    out.append('local qp = {}')
    for k in sorted(Q, key=lambda s: int(s) if s.isdigit() else 0):
        t, v = Q[k]
        if not k.isdigit():
            continue
        if t == 'function' and int(k) in NE.Q_IDENT:
            out.append('qp[%s] = %s' % (k, NE.Q_IDENT[int(k)]))
    out.append('')
    out.append('local function nested_payload(...)')
    out.append(body)
    out.append('end')
    out.append('return nested_payload')
    text = '\n'.join(out) + '\n'
    open(outp, 'w').write(text)
    print(f'wrote {outp}: {len(lines)} statements, {len(slots)} slots walked, '
          f'{len(used)} registers')


if __name__ == '__main__':
    main()
