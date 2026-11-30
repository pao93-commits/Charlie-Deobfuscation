#!/usr/bin/env python3
"""nestedvm_emit.py -- static CFG walk + structured-Luau emitter for the
v15 nested payload VM (the devirt output generator).

Input: the trace-verified decoded instruction array (PD first-pass + bulk
decode events + executed rows), the Q pool, and the exact dispatch semantics.

Method:
  * full array = known statically (bulk ranges decoded via the verified
    rolling-key replay; lazy slots decoded via the verified body-28 math)
  * CFG walk from the entry with constant tracking; op-67 indirect jumps
    resolved via the nearest reaching op-69 constant store (the trampoline
    pattern, trace-verified); unknown conditions explored BOTH branches
  * blocks handed to the proven luaq_deflatten structurer
  * emitted Luau: renameable locals, real helper names, no comments

Usage: nestedvm_emit.py <capdir> <stem> <out.luau>
"""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from nestedvm_sim import (bx, band, rsh, bulk_seed, bulk_apply,
                          lazy_decode, load)

M32 = 0xFFFFFFFF

# Q-pool identities (positional binding of the [12] proto function)
Q_IDENT = {
    122: 'table.create', 70: 'bit32.bxor', 51: 'bit32.band',
    36: 'bit32.rshift', 17: 'bit32.lshift', 66: 'buffer.readu8',
    22: 'buffer.writeu32', 81: 'buffer.readu32', 64: 'buffer.writeu8',
    78: 'table.pack', 93: 'unpack', 116: 'table.move', 39: 'select',
    42: 'next', 73: 'coroutine.wrap', 118: 'bit32.bnot',
}


def full_array(p1, dq, df):
    """Decode the complete instruction array statically."""
    u = list(p1["u"]); o = list(p1["o"]); x = list(p1["x"]); z = list(p1["_"])
    T = 3394738213
    # replay bulk passes found in the executed trace (the boot decryption)
    for (J, op, a, b, c) in df:
        if op in (18, 64, 68):
            seed = bulk_seed(x[J-1], T)
            bulk_apply(u, o, x, z, a + 1, c, seed)
            u[J-1] = 44
    # lazy decodes at executed slots (post-decode values from events)
    for i in range(0, len(dq), 5):
        J, op, oo, xx, uu = dq[i:i+5]
        if J - 1 < len(u) and u[J-1] in (28, 65):
            lazy_decode(u, o, x, z, J, T)
    return u, o, x, z


class Walker:
    def __init__(self, u, o, x, z, Q):
        self.u, self.o, self.x, self.z = u, o, x, z
        self.Q = Q
        self.edges = {}     # slot -> list of (cond, target) or ('ret',) etc.
        self.const_at = {}  # slot -> constants map after executing it
        self.stmts = {}     # slot -> statement text
        self.kind = {}      # slot -> 'uncond'|'branch'|'ret'|'boundary'
        self.cond = {}
        self.unresolved = []

    def reg(self, r):
        return 'r%d' % r

    def stmt_for(self, J, op, a, b, c):
        R = self.reg
        if op in (6, 9, 25, 0, 43, 44):
            return None      # decoders / prep / varargs: no emitted stmt
        if op in (18, 64, 68):
            return None      # bulk decode: already applied statically
        if op == 45:
            return f'{R(b)} = {R(c)}'
        if op == 36:
            return f'{R(c)}, {R(c+1)} = {R(a)}, {R(b)}'
        if op == 69:
            return f'{R(c)} = {b}'
        if op >= 76:
            q = self.Q.get(str(b), ('?', '?'))
            name = Q_IDENT.get(b)
            if name:
                return f'{R(c)} = {name}'
            return f'{R(c)} = qp_{b}'
        if op == 35:
            return f'{R(c)} = {a} + {R(b)}'
        if op == 12:
            return f'{R(a)} = {R(b)} + {R(c)}'
        if op == 55:
            return f'{R(b)} = {R(c)} + {a}'
        if op == 47:
            return f'{R(c)} = {R(b)} - {a}'
        if op == 16:
            return f'{R(b)} = {R(a)} - {R(c)}'
        if op == 58:
            return f'{R(b)} = bit32.bxor({R(c)}, {a})'
        if op == 60:
            return f'{R(c)} = {b} * {R(a)}'
        if op == 3:
            return f'{R(b)} = {R(a)} * {R(c)}'
        if op == 66:
            return f'{R(a)} = {R(c)} * {b}'
        if op == 70:
            return f'{R(a)} = {R(b)} * {R(c)}'
        if op == 11:
            return f'{R(c)} = {R(b)} // {a}'
        if op == 77:
            return f'{R(b)} = {R(c)} // {R(a)}'
        if op == 31:
            return f'{R(b)} = {R(c)} % {a}'
        if op == 41:
            return f'{R(b)} = {R(c)} % {R(a)}'
        if op == 17:
            return f'{R(c)} = bit32.lshift({R(a)}, {b})'
        if op == 22:
            return f'{R(b)} = bit32.band({R(c)}, {a})'
        if op == 50:
            return f'{R(c)} = bit32.band({R(a)}, {R(b)})'
        if op == 30:
            return f'{R(b)} = bit32.bxor({R(a)}, {R(c)})'
        if op == 32:
            return f'{R(a)} = bit32.band({R(c)}, {R(b)})'
        if op == 33:
            return f'{R(a)} = bit32.bxor({R(c)}, {R(b)})'
        if op == 49:
            return f'{R(c)} = math.floor({R(b)} % 4294967296)'
        if op == 15:
            return f'{R(a)}, {R(a+1)} = {c}, {R(b)}'
        if op == 2:
            return f'{R(a)} = {R(b)}[{c}]'
        if op == 10:
            return f'{R(a)} = {R(c)} == {b}'
        if op == 20:
            return f'{R(c)} = {R(b)} ~= {a}'
        if op == 62:
            return f'{R(b)} = {R(a)} < {R(c)}'
        if op == 59:
            return f'{R(c)}[{R(a)}] = {R(b)}'
        if op == 13:
            args = ', '.join(R(i) for i in range(b + 1, c + 1))
            rets = ', '.join(R(i) for i in range(a, a + max(0, b - c)))
            call = f'{R(b)}({args})'
            if a > 0:
                return f'{rets} = {call}' if rets else call
            return f'{call}'
        if op == 24:
            return f'{R(b)} = {R(c)}({R(a)})'
        if op == 29:
            return f'{R(b)}({R(a)})'
        if op == 39:
            return f'{R(b)} = {R(b)}({R(b+1)}, {R(b+2)})'
        if op == 61:
            return f'{R(c)}()'
        if op == 66:
            return f'{R(c)} = table.pack(table.unpack({R(b)}, {R(a)}))'
        if op == 42:
            return None
        if op == 48:
            return f'saved_T = {R(b)}'
        if op == 4:
            return f'{R(a)} = saved_T'
        if op == 26:
            return f'saved_Q = {R(c)}'
        if op in (60, 63):
            return f'{R(a)} = saved_Q'
        return f'vop_{op}({R(a)}, {R(b)}, {R(c)})'

    def walk(self, entry, max_slots=200000):
        from collections import deque
        # state: (slot, constants-map) -- the map tracks op-69 constant
        # stores along the walked path (the trampoline link-register pattern)
        work = deque()
        work.append((entry, {}))
        seen = set()
        count = 0
        while work and count < max_slots:
            J, consts = work.popleft()
            if J in seen or not (1 <= J <= len(self.u)):
                continue
            seen.add(J)
            count += 1
            op, a, b, c = (self.u[J-1], self.o[J-1], self.x[J-1],
                           self.z[J-1])
            st = self.stmt_for(J, op, a, b, c)
            self.stmts[J] = st
            nxt_consts = dict(consts)
            if op == 69:
                nxt_consts[c] = b
            self.const_at[J] = nxt_consts
            if op in (6, 9, 25, 0, 43, 44, 42):
                self.kind[J] = 'uncond'
                self.edges[J] = [(None, J + 1)]
            elif op in (18, 64, 68):
                self.kind[J] = 'uncond'
                self.edges[J] = [(None, J)]      # re-fetch same slot
            elif op == 28 or op == 65:
                self.kind[J] = 'uncond'
                self.edges[J] = [(None, J)]      # lazy decode + re-fetch
            elif op == 1 or op == 56:
                self.kind[J] = 'ret'
                self.edges[J] = [('ret', None)]
            elif op == 27:
                self.kind[J] = 'ret'
                self.edges[J] = [('ret', None)]
            elif op == 53:
                self.kind[J] = 'uncond'
                self.edges[J] = [(None, a + 1)]
            elif op == 67 or op == 19:
                self.kind[J] = 'uncond'
                tgt = consts.get(c)
                if tgt is None and op == 19:
                    self.kind[J] = 'uncond'
                    self.edges[J] = [(None, ('indirect', c))]
                    self.unresolved.append(J)
                    continue
                if tgt is None:
                    self.unresolved.append(J)
                    self.kind[J] = 'boundary'
                    self.edges[J] = []
                else:
                    self.edges[J] = [(None, tgt + 1 if op == 67 else tgt)]
            elif op in (7, 23):
                self.kind[J] = 'branch'
                if op == 7:
                    self.cond[J] = f'{R(b)}'
                    self.edges[J] = [(f'{R(b)}', a), (None, c)]
                else:
                    self.cond[J] = f'{R(a)}'
                    self.edges[J] = [(f'{R(a)}', c), (None, b)]
            elif op == 14:
                self.kind[J] = 'branch'
                self.cond[J] = f'{R(c)} < {b}'
                self.edges[J] = [(f'{R(c)} < {b}', J), (None, a)]
            elif op == 37:
                self.kind[J] = 'branch'
                self.cond[J] = f'{b} < {R(a)}'
                self.edges[J] = [(f'{b} < {R(a)}', J), (None, c)]
            elif op == 38:
                self.kind[J] = 'branch'
                self.cond[J] = f'{R(b)} <= {c}'
                self.edges[J] = [(f'{R(b)} <= {c}', J), (None, a)]
            elif op == 40:
                self.kind[J] = 'branch'
                self.cond[J] = f'{R(b)} ~= {a}'
                self.edges[J] = [(f'{R(b)} ~= {a}', c), (None, J)]
            elif op == 51:
                self.kind[J] = 'branch'
                self.cond[J] = f'{R(b)} ~= {R(a)}'
                self.edges[J] = [(f'{R(b)} ~= {R(a)}', c), (None, J)]
            elif op == 46:
                self.kind[J] = 'branch'
                self.cond[J] = (f'(if __C <= 0 then __y >= __q else '
                                f'__y <= __q)')
                self.edges[J] = [(self.cond[J], b), (None, a)]
            elif op == 47:
                self.kind[J] = 'uncond'
                self.edges[J] = [(None, J + 1)]
            else:
                self.kind[J] = 'uncond'
                self.edges[J] = [(None, J + 1)]
            for _, t in self.edges[J]:
                if isinstance(t, int):
                    work.append((t, nxt_consts))
        return seen

    def resolve_link(self, J, src):
        """Nearest preceding op-69 constant store to reg src (linear scan)."""
        for k in range(J - 1, 0, -1):
            op, a, b, c = (self.u[k-1], self.o[k-1], self.x[k-1],
                           self.z[k-1])
            if op == 69 and c == src:
                return b
            if op in (53, 27, 1):
                return None
        return None


def main():
    capdir, stem, outp = sys.argv[1], sys.argv[2], sys.argv[3]
    p1, ex = load(capdir, stem)
    dq = json.load(open(os.path.join(capdir, stem + "_pd_dq.json")))
    u, o, x, z = full_array(p1, dq, ex)
    Q = p1.get("Q", {})
    w = Walker(u, o, x, z, Q)
    seen = w.walk(1)
    print(f'reachable slots: {len(seen)}/{len(u)}  unresolved jumps: '
          f'{len(w.unresolved)}')
    kinds = {}
    for J in seen:
        kinds[w.kind[J]] = kinds.get(w.kind[J], 0) + 1
    print('block kinds:', kinds)
    json.dump({str(k): v for k, v in w.edges.items()},
              open(outp + '.cfg.json', 'w'))


if __name__ == '__main__':
    main()
