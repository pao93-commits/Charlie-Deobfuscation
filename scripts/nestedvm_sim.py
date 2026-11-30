#!/usr/bin/env python3
"""nestedvm_sim.py -- Python simulator for the v15 nested payload VM.

Replays the VM's self-modifying decode exactly as the Luau VM does:
  * pristine operand arrays u,o,x,_ from the proto-entry PD dump
  * lazy slot decodes (op 28/65) with the T-derived key (body 28 math,
    verified 1:1 against recorded events)
  * bulk range decodes (op 68/18/72) with the verified rolling key
    (seed = bxor(x[J], band(bxor(T, band(rshift(T,29),7)), 0x1FFFFFFF));
     M' = band(bxor(M, lshift(M,13)), 0x1FFFFFFF); M = bxor(M, rshift(M,13));
     M = band(bxor(M, lshift(M,14)), 0x1FFFFFFF);
     u ^= (M>>21)&127  o ^= (M>>0)&127  x ^= (M>>7)&127  _ ^= (M>>14)&127)
  * string decoders (op 6/9/25) toggle u[o[J]] ^= 99715046 (self-inverse)
  * the 74 dispatch bodies as register semantics
  * CALLs: stubbed (boundary marker), constants propagate

Output: decoded instruction array + execution trace + coverage report.

Usage: nestedvm_sim.py <capdir> <stem> [--max-steps N]
"""
import json
import os
import sys

M32 = 0xFFFFFFFF
BULK_KEY = 99715046


def bx(*vs):
    r = 0
    for v in vs:
        r ^= v & M32
    return r


def band(a, b):
    return a & b & M32


def lsh(a, b):
    return (a << (b & 31)) & M32


def rsh(a, b):
    return (a % (1 << 32)) >> (b & 31)


def bulk_seed(xJ, T):
    return bx(xJ, band(bx(T, band(rsh(T, 29), 7)), 536870911))


def bulk_step(M):
    M = band(bx(M, lsh(M, 13)), 536870911)
    M = bx(M, rsh(M, 13))
    M = band(bx(M, lsh(M, 14)), 536870911)
    return M


def bulk_apply(u, o, x, z, start, count, seed):
    M = seed
    for i in range(count):
        f = start + i
        M = bulk_step(M)
        if not (1 <= f <= len(u)):
            break
        o[f-1] = bx(o[f-1], band(rsh(M, 0), 127))
        x[f-1] = bx(x[f-1], band(rsh(M, 7), 127))
        z[f-1] = bx(z[f-1], band(rsh(M, 14), 127))
        u[f-1] = bx(u[f-1], band(rsh(M, 21), 127))
    return M


def lazy_decode(u, o, x, z, J, T):
    """body 28 math on slot J (1-indexed)."""
    f_ = bx(T, band(rsh(T, 14), 262143), band(rsh(T, 28), 15))
    L = x[J-1]
    g = 7 if L < 16384 else (14 if L < 2097152 else 21)
    Z = band(L, (1 << g) - 1)
    ii = rsh(L, g)
    x[J-1] = bx(Z, 53, band(rsh(f_, 7), 127))
    o[J-1] = bx(o[J-1], 77, band(f_, 127))
    u[J-1] = bx(ii, 81, band(rsh(f_, 21), 127))
    z[J-1] = bx(z[J-1], 117, band(rsh(f_, 14), 127))



# Q-pool identities (positional binding in the [12] proto function):
# v=Q122=table.create b=Q67=? r=Q70=bit32.bxor X=Q51=bit32.band
# D=Q36=bit32.rshift S=Q17=bit32.lshift U=Q66=buffer.readu8
# l=Q22=buffer.writeu32 B=Q81=buffer.readu32 w=Q64=buffer.writeu8
# K=Q78=table.pack n=Q93=unpack Y=Q116=table.move I=Q39=select
# V=Q42=next m=Q73=coroutine.wrap c=Q118=bit32.bnot
Q_IDENT = {
    122: 'table.create', 70: 'bit32.bxor', 51: 'bit32.band',
    36: 'bit32.rshift', 17: 'bit32.lshift', 66: 'buffer.readu8',
    22: 'buffer.writeu32', 81: 'buffer.readu32', 64: 'buffer.writeu8',
    78: 'table.pack', 93: 'unpack', 116: 'table.move', 39: 'select',
    42: 'next', 73: 'coroutine.wrap', 118: 'bit32.bnot',
}


def call_helper(idx, args):
    """Execute a known Q helper on concrete args; None if not computable."""
    name = Q_IDENT.get(idx)
    if name == 'bit32.bxor':
        if all(isinstance(a, int) for a in args):
            return bx(*args)
    if name == 'bit32.band':
        if all(isinstance(a, int) for a in args):
            r = M32
            for a in args:
                r = band(r, a)
            return r
    if name == 'bit32.rshift':
        if all(isinstance(a, int) for a in args) and len(args) == 2:
            return rsh(args[0], args[1])
    if name == 'bit32.lshift':
        if all(isinstance(a, int) for a in args) and len(args) == 2:
            return lsh(args[0], args[1])
    if name == 'bit32.bnot':
        if all(isinstance(a, int) for a in args) and len(args) == 1:
            return bx(args[0], M32)
    return None


class Sim:
    def __init__(self, p1, T):
        self.u = list(p1["u"])
        self.o = list(p1["o"])
        self.x = list(p1["x"])
        self.z = list(p1["_"])
        self.T = T
        self.Q = p1.get("Q", {})
        self.regs = {}
        self.trace = []
        self.bulk_runs = []
        self.string_toggles = []
        self.lazy_decodes = []
        self.boundaries = []
        self.steps = 0

    def fetch(self, J):
        if J < 1 or J > len(self.u):
            return None
        return self.u[J-1]

    def slot(self, J):
        return (self.u[J-1], self.o[J-1], self.x[J-1], self.z[J-1])

    def step(self, J):
        """execute the instruction at slot J (post-decode). Returns next J
        (int) or ('return', ...) / ('boundary', reason)."""
        op, a, b, c = self.slot(J)
        self.steps += 1
        self.trace.append((J, op, a, b, c))
        R = self.regs
        if op in (6, 9, 25):
            # string decoder: mutates N[6] (string descriptor table), not the
            # instruction arrays -- verified by full-trace replay (0/91 mism)
            return J + 1, None
        if op in (18, 64, 68):
            seed = bulk_seed(b, self.T)
            self.bulk_runs.append((J, a, b, c, seed))
            bulk_apply(self.u, self.o, self.x, self.z, a + 1, c, seed)
            self.u[J-1] = 44
            return J, None
        if op == 28:
            lazy_decode(self.u, self.o, self.x, self.z, J, self.T)
            self.lazy_decodes.append(J)
            return J, None
        if op == 65:
            # body 62: variant lazy decode
            f_ = bx(self.T, band(rsh(self.T, 14), 262143),
                    band(rsh(self.T, 28), 15))
            L = self.z[J-1]
            g = 7 if L < 2097152 else 14
            Z = band(L, (1 << g) - 1)
            ii = rsh(L, g)
            self.x[J-1] = bx(b, 90, band(rsh(f_, 7), 127))
            self.z[J-1] = bx(Z, 17, band(rsh(f_, 14), 127))
            self.u[J-1] = bx(ii, 89, band(rsh(f_, 21), 127))
            self.o[J-1] = bx(a, 116, band(f_, 127))
            self.lazy_decodes.append(J)
            return J, None
        if op == 0:
            return J + 1, None
        if op == 1:
            return None, ('return', J)
        if op == 45:
            R[b] = R.get(c, 'r%d' % c)
            return J + 1, None
        if op == 69:
            R[c] = b
            return J + 1, None
        if op >= 76:
            v = self.Q.get(str(b))
            R[c] = ('Q', b, v)
            return J + 1, None
        if op == 36:
            # move-pair: t[_]=t[o],t[x]
            R[c], R[c + 1] = R.get(a), R.get(b)
            return J + 1, None
        if op == 35:
            R[c] = ('add', a, R.get(b))
            return J + 1, None
        if op == 12:
            R[a] = ('add', R.get(b), R.get(c))
            return J + 1, None
        if op == 55:
            R[b] = ('add', R.get(c), a)
            return J + 1, None
        if op == 47:
            R[c] = ('sub', R.get(b), a)
            return J + 1, None
        if op == 16:
            R[b] = ('sub', R.get(a), R.get(c))
            return J + 1, None
        if op == 58:
            # raw-exact: t[x] = bxor(t[_], o)   (BXORI)
            R[b] = ('bxor', R.get(c), a)
            return J + 1, None
        if op == 60:
            # raw-exact: t[_] = x * t[o]   (MULI)
            R[c] = ('mul', b, R.get(a))
            return J + 1, None
        if op == 70:
            R[a] = ('mul', R.get(c), b)
            return J + 1, None
        if op == 11:
            R[c] = ('idiv', R.get(b), a)
            return J + 1, None
        if op == 77:
            R[b] = ('idiv', R.get(c), R.get(a))
            return J + 1, None
        if op == 31:
            R[b] = ('mod', R.get(c), a)
            return J + 1, None
        if op == 41:
            R[b] = ('mod', R.get(c), R.get(a))
            return J + 1, None
        if op == 17:
            R[c] = ('lsh', R.get(a), b)
            return J + 1, None
        if op == 22:
            R[b] = ('band', R.get(c), a)
            return J + 1, None
        if op == 50:
            R[c] = ('band', R.get(a), R.get(b))
            return J + 1, None
        if op == 30:
            R[b] = ('bxor', R.get(a), R.get(c))
            return J + 1, None
        if op == 49:
            R[c] = ('floor32', R.get(b))
            return J + 1, None
        if op == 15:
            R[a], R[a+1] = c, R.get(b)
            return J + 1, None
        if op == 36 - 1:  # op 35 handled above; 36 = move-pair? no
            pass
        if op == 36:
            pass
        if op == 13:
            # CALL multi: f=b(func reg), M=c(top), R=a(ret start)
            fn = R.get(b)
            if isinstance(fn, tuple) and fn[0] == 'Q':
                qidx = fn[1]
                args = [R.get(i) for i in range(b + 1, c + 1)]
                res = call_helper(qidx, args)
                if res is not None:
                    R[a] = res
                    return J + 1, None
            self.boundaries.append((J, 'call', a, b, c))
            return J + 1, None
        if op == 24:
            # t[x] = t[_](t[o])
            fn = R.get(c)
            arg = R.get(a)
            if isinstance(fn, tuple) and fn[0] == 'Q':
                res = call_helper(fn[1], [arg])
                if res is not None:
                    R[b] = res
                    return J + 1, None
            self.boundaries.append((J, 'call1', b, c, a))
            R[b] = ('call_result',)
            return J + 1, None
        if op == 39:
            # f=x; t[f] = t[f](t[f+1], t[f+2])
            fn = R.get(b)
            if isinstance(fn, tuple) and fn[0] == 'Q':
                res = call_helper(fn[1], [R.get(b + 1), R.get(b + 2)])
                if res is not None:
                    R[b] = res
                    return J + 1, None
            self.boundaries.append((J, 'call2', b, None, None))
            R[b] = ('call_result',)
            return J + 1, None
        if op == 29:
            # raw-exact: t[x](t[o])  1 arg 0 ret
            self.boundaries.append((J, 'call1', b, a, None))
            return J + 1, None
        if op == 43:
            # raw-exact: varargs -> registers starting x[J]
            return J + 1, None
        if op == 44:
            return J + 1, None
        if op == 59:
            # raw-exact: t[_][t[o]] = t[x]   SETTABLE
            return J + 1, None
        if op == 61:
            # raw-exact: t[_]()  0 args
            self.boundaries.append((J, 'call0', c, None, None))
            return J + 1, None
        if op == 62:
            # raw-exact: t[x] = t[o] < t[_]   LT
            l_ = R.get(a)
            r_ = R.get(c)
            if isinstance(l_, (int, float)) and isinstance(r_, (int, float)):
                R[b] = l_ < r_
                return J + 1, None
            return None, ('boundary', 'lt r%d/r%d' % (a, c))
        if op == 66:
            R[c] = ('pack', b, a)
            return J + 1, None
        if op == 42:
            return J + 1, None
        if op == 48:
            self.regs['__T'] = R.get(b)
            return J + 1, None
        if op == 4:
            R[a] = R.get('__T')
            return J + 1, None
        if op == 26:
            self.regs['__Q_'] = R.get(c)
            return J + 1, None
        if op in (60, 63):
            R[a] = R.get('__Q_')
            return J + 1, None
        if op == 2:
            R[a] = ('gettable', R.get(b), c)
            return J + 1, None
        if op == 10:
            R[a] = ('eq', R.get(c), b)
            return J + 1, None
        if op == 20:
            R[c] = ('ne', R.get(b), a)
            return J + 1, None
        if op == 27:
            # raw-exact: s=_[J]; J=o[J]+1; break -- break EXITS the dispatch
            # while-loop = the call-return mechanism (trace: 91 fetches end
            # at slot 66 op-27; the middle closure returns to its caller)
            return None, ('return', J)
        if op == 53:
            # trace-verified: jumps to o[J]+1 (trampoline pattern)
            return a + 1, None
        if op == 19:
            tgt = R.get(c)
            if isinstance(tgt, int):
                return tgt, None
            self.boundaries.append((J, 'indirect-jump', c, tgt, None))
            return None, ('boundary', 'indirect jump via r%d' % c)
        if op == 67:
            # trace-verified: J = t[_[J]] + 1 (trampoline at o[J]+1 of op53)
            tgt = R.get(c)
            if isinstance(tgt, int):
                return tgt + 1, None
            self.boundaries.append((J, 'indirect-jump', c, tgt, None))
            return None, ('boundary', 'indirect jump via r%d' % c)
        if op == 7:
            cond = R.get(b)
            if isinstance(cond, bool):
                return (a if cond else c), None
            return None, ('boundary', 'test r%d' % b)
        if op == 23:
            cond = R.get(a)
            if isinstance(cond, bool):
                return (c if cond else b), None
            return None, ('boundary', 'test r%d' % a)
        if op == 14:
            v = R.get(c)
            if isinstance(v, (int, float)):
                return (J if v < b else a), None
            return None, ('boundary', 'lt r%d' % c)
        if op == 37:
            v = R.get(a)
            if isinstance(v, (int, float)):
                return (J if b < v else c), None
            return None, ('boundary', 'lt r%d' % a)
        if op == 38:
            v = R.get(b)
            if isinstance(v, (int, float)):
                return (J if v <= c else a), None
            return None, ('boundary', 'le r%d' % b)
        if op == 39 + 1:
            v = R.get(b)
            if isinstance(v, (int, float)):
                return (J if v <= c else a), None
            return None, ('boundary', 'le r%d' % b)
        if op == 40:
            v = R.get(b)
            if v is not None and not isinstance(v, tuple):
                return (c if v != a else J), None
            return None, ('boundary', 'ne r%d' % b)
        if op == 51:
            l_ = R.get(b)
            r_ = R.get(a)
            if isinstance(l_, (int, float)) and isinstance(r_, (int, float)):
                return (c if l_ != r_ else J), None
            return None, ('boundary', 'ne r%d/r%d' % (b, a))
        if op == 46:
            # FORLOOP: y+=C; cond -> r[c]=y, J=b else J=a
            y = R.get('__y')
            C = R.get('__C')
            if isinstance(y, (int, float)) and isinstance(C, (int, float)):
                y = y + C
                R['__y'] = y
                go = y >= R.get('__q', 0) if C <= 0 else y <= R.get('__q', 0)
                if go:
                    R[c] = y
                    return b, None
                return a, None
            return None, ('boundary', 'forloop state')
        if op == 54:
            return J + 1, None
        if op == 70:
            f_ = c
            R['__C'] = R.get(f_ + 2, 0) + 0
            R['__q'] = R.get(f_ + 1, 0) + 0
            R['__y'] = R.get(f_, 0) - R.get('__C')
            return a, None
        if op == 43:
            return J + 1, None
        if op == 3:
            R[b] = ('mul', R.get(a), R.get(c))
            return J + 1, None
        if op == 32:
            R[a] = ('band?', R.get(c), R.get(b))
            return J + 1, None
        if op == 33:
            R[a] = ('bxor?', R.get(c), R.get(b))
            return J + 1, None
        if op == 56:
            return None, ('return', J)
        if op == 61:
            R[c] = ('add', R.get(a), 0)
            return J + 1, None
        if op == 8:
            return J + 1, None
        if op == 5 or op == 21 or op == 34 or op == 71 or op == 56:
            return None, ('boundary', 'A-pool op %d (A empty)' % op)
        if op == 29 or op == 30 or op == 57 or op == 63 - 1:
            return None, ('boundary', 'artifact op %d' % op)
        self.boundaries.append((J, 'unhandled-op', op, a, b, c))
        return None, ('boundary', 'unhandled op %d' % op)

    def run(self, entry, max_steps=200000):
        J = entry
        while self.steps < max_steps:
            op = self.fetch(J)
            if op is None:
                return ('oob', J)
            if op in (28, 65):
                nxt, why = self.step(J)   # decode then re-fetch same slot
                if why:
                    return why
                continue
            nxt, why = self.step(J)
            if why:
                return why
            if nxt is None:
                return ('done', J)
            J = nxt
        return ('maxsteps', J)


def load(capdir, stem):
    protos = json.load(open(os.path.join(capdir, stem + "_pd_protos.json")))
    df = json.load(open(os.path.join(capdir, stem + "_pd_df.json")))
    seen = {}
    order = []
    for p in protos:
        if "u" not in p or len(p["u"]) < 20:
            continue
        k = (p["idx"], p["Z"], len(p.get("u", [])))
        if k not in seen:
            seen[k] = p
            order.append(k)
    p1 = seen[order[0]]
    ex = []
    for i in range(0, len(df), 5):
        ex.append(tuple(df[i:i+5]))
    return p1, ex


def main():
    capdir, stem = sys.argv[1], sys.argv[2]
    max_steps = int(sys.argv[3]) if len(sys.argv) > 3 else 200000
    p1, ex = load(capdir, stem)
    T = 3394738213
    sim = Sim(p1, T)
    # validation: replay the executed trace ops
    entry = ex[0][0]
    print(f'entry slot: {entry}, executed rows: {len(ex)}')
    # first: replay the executed prefix step-by-step and compare ops
    mism = 0
    sim2 = Sim(p1, T)
    for (J, op, a, b, c) in ex:
        cur = sim2.fetch(J)
        if op in (28, 65):
            if cur != op:
                mism += 1
            else:
                lazy_decode(sim2.u, sim2.o, sim2.x, sim2.z, J, T)
            continue
        if cur != op:
            mism += 1
            if mism <= 5:
                print(f'  op mismatch at J={J}: sim={cur} trace={op}')
            continue
        if (sim2.o[J-1], sim2.x[J-1], sim2.z[J-1]) != (a, b, c):
            mism += 1
            continue
        if op in (18, 64, 68):
            seed = bulk_seed(sim2.x[J-1], T)
            bulk_apply(sim2.u, sim2.o, sim2.x, sim2.z, sim2.o[J-1] + 1,
                       sim2.z[J-1], seed)
            sim2.u[J-1] = 44
    print(f'trace mismatches: {mism}/{len(ex)}')
    # full run
    why, at = sim.run(entry, max_steps)
    print(f'full sim stop: {why} at slot {at}; steps={sim.steps}')
    print(f'bulk runs: {len(sim.bulk_runs)}  string toggles: '
          f'{len(sim.string_toggles)}  lazy decodes: {len(sim.lazy_decodes)}')
    print(f'boundaries: {len(sim.boundaries)}')
    for bd in sim.boundaries[:10]:
        print('  ', bd)
    # decoded array stats
    from collections import Counter
    h = Counter(v for v in sim.u if isinstance(v, int) and 0 <= v <= 127)
    print('decoded op histogram (top 15):', h.most_common(15))
    good = sum(1 for v in sim.u if isinstance(v, int) and 0 <= v <= 127)
    print(f'plausible slots: {good}/{len(sim.u)}')


if __name__ == '__main__':
    main()
