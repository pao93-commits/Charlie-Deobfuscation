#!/usr/bin/env python3
"""v152_lift2.py -- devirtualize the v15.2 PROGRAM VM executed prefix.

Inputs (all ground-truth artifacts of this session):
  <stem>_progtrace.txt   per-step (N, pc, op, m, D, Q, f) of the program VM
  <stem>_opsemB0.json    f=97 mode op -> handler text (loop0)
  <stem>_opsemB1.json    f=46 mode op -> handler text (loop1)
  <stem>_consts.jsonl    materialized pool constants (S=m-pool tid5,
                         E=D-pool tid4, J=Q-pool tid9; byte-verified)

Output: <stem>_lifted2.lua -- the executed prefix as readable Lua with
real constants inlined, jumps annotated, self-decryptors documented.
"""
import json
import os
import re
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT = os.path.join(REPO, 'work', 'trackb', 'v152')

# pool identity (byte-verified via __OFF matching): tid -> pool name
POOL_OF_TID = {}   # filled from consts + OFF lines at runtime


def parse_consts(path):
    consts = {}   # tid -> {pc -> pyval}
    for ln in open(path):
        if not ln.startswith('__C '):
            continue
        p = ln.rstrip('\n').split(' ')
        tid, pc, typ = p[1], int(p[2]), p[4]
        if typ.startswith('s') and typ[1:].isdigit():
            try:
                v = bytes.fromhex(''.join(p[5:])).decode('latin-1')
            except Exception:
                continue
        elif typ == 'n':
            try:
                v = float(' '.join(p[5:]))
                if v == int(v):
                    v = int(v)
            except Exception:
                continue
        elif typ == 'b':
            v = (' '.join(p[5:])) == 'true'
        else:
            v = '<%s>' % typ   # table/buffer/function marker
        consts.setdefault(tid, {})[pc] = v
    return consts


def pool_names_from_raw(rawpath, consts, steps):
    """tid -> 'S'|'E'|'J' via the __OFF lines matched against the TRACE's own
    runtime operands (m/D/Q per pc). S=m-pool, E=D-pool, J=Q-pool."""
    tr_m = {pc: m for (_, pc, _, m, D, Q, f) in steps}
    tr_D = {pc: D for (_, pc, _, m, D, Q, f) in steps}
    tr_Q = {pc: Q for (_, pc, _, m, D, Q, f) in steps}
    offs = {}
    for ln in open(rawpath, errors='replace'):
        if ln.startswith('__OFF '):
            p = ln.split(' ')
            offs.setdefault(p[1], {})[int(p[2])] = float(p[3])
    names = {}
    for tid, kv in offs.items():
        mh = sum(1 for k, v in kv.items() if tr_m.get(k) == v)
        dh = sum(1 for k, v in kv.items() if tr_D.get(k) == v)
        qh = sum(1 for k, v in kv.items() if tr_Q.get(k) == v)
        best = max(('S', mh), ('E', dh), ('J', qh), key=lambda t: t[1])
        names[tid] = best[0]
    return names


def lua_repr(v):
    if isinstance(v, str):
        # printable-safe single-line
        s = v.replace('\\', '\\\\').replace('"', '\\"')
        s = s.replace('\n', '\\n').replace('\r', '\\r').replace('\t', '\\t')
        return '"%s"' % s
    if isinstance(v, bool):
        return 'true' if v else 'false'
    if isinstance(v, float):
        return repr(v)
    return str(v)


class Lift:
    def __init__(self, consts, pool_of):
        self.consts = consts      # pool name -> {pc: value}
        self.pool_of = pool_of    # tid -> pool name
        self.regs = {}            # symbolic register values
        self.lines = []

    def C(self, pool, pc):
        """Pool constant at slot pc, or None."""
        return self.consts.get(pool, {}).get(pc)

    def emit(self, pc, mode, op, txt):
        self.lines.append((pc, mode, op, txt))

    def run(self, steps):
        for (n, pc, op, m, D, Q, f) in steps:
            mode = '97' if f == 97 else '46'
            try:
                handler = DISPATCH[(mode, op)]
            except KeyError:
                self.emit(pc, mode, op,
                          '-- UNTRANSCRIBED op %d (m=%d D=%d Q=%d)' % (op, m, D, Q))
                continue
            handler(self, pc, mode, op, m, D, Q)


def fmt_reg(r):
    return 'r%d' % r


# ---------------- per-op emitters (semantics byte-verified) --------------

def _selfdecrypt(l, pc, mode, op, m, D, Q, note):
    l.emit(pc, mode, op, '-- %s (in-stream decryptor; operands: m=%d D=%d Q=%d)'
           % (note, m, D, Q))


def _f_switch(l, pc, mode, op, m, D, Q):
    l.emit(pc, mode, op, '-- VM mode switch: f = D[w] (%d) -> enter loop; next pc = m[w]+1 (%d)'
           % (D, m + 1))


def _move_DQ(l, pc, mode, op, m, D, Q):
    # U[D[w]] = U[Q[w]]
    l.regs[D] = l.regs.get(Q, 'r%d' % Q)
    l.emit(pc, mode, op, '%s = %s' % (fmt_reg(D), fmt_reg(Q)))


def _move_mQ(l, pc, mode, op, m, D, Q):
    # U[Q[w]] = U[m[w]]
    l.regs[Q] = l.regs.get(m, 'r%d' % m)
    l.emit(pc, mode, op, '%s = %s' % (fmt_reg(Q), fmt_reg(m)))


def _load_imm_Q(l, pc, mode, op, m, D, Q):
    # U[Q[w]] = m[w]
    l.regs[Q] = m
    l.emit(pc, mode, op, '%s = %d' % (fmt_reg(Q), m))


def _load_imm_m(l, pc, mode, op, m, D, Q):
    # U[m[w]] = Q[w]
    l.regs[m] = Q
    l.emit(pc, mode, op, '%s = %d' % (fmt_reg(m), Q))


def _load2_reg(l, pc, mode, op, m, D, Q):
    # K=D[w]; U[K],U[K+1] = U[Q[w]], U[m[w]]    (f97 op33)
    l.regs[D] = l.regs.get(Q, 'r%d' % Q)
    l.regs[D + 1] = l.regs.get(m, 'r%d' % m)
    l.emit(pc, mode, op, '%s, %s = %s, %s'
           % (fmt_reg(D), fmt_reg(D + 1), fmt_reg(Q), fmt_reg(m)))


def _load2_reg_110(l, pc, mode, op, m, D, Q):
    # K=Q[w]; U[K],U[K+1] = U[m[w]], U[D[w]]    (f46 op110)
    l.regs[Q] = l.regs.get(m, 'r%d' % m)
    l.regs[Q + 1] = l.regs.get(D, 'r%d' % D)
    l.emit(pc, mode, op, '%s, %s = %s, %s'
           % (fmt_reg(Q), fmt_reg(Q + 1), fmt_reg(m), fmt_reg(D)))


def _bxor_consts(l, pc, mode, op, m, D, Q):
    # U[Q[w]] = l(E[w], S[w])  -- bxor of two POOL constants
    ev = l.C('E', pc)
    sv = l.C('S', pc)
    if isinstance(ev, int) and isinstance(sv, int):
        val = (ev ^ sv) & 0xFFFFFFFF
        l.regs[Q] = val
        l.emit(pc, mode, op, '%s = %d -- bxor(E[%d]=%s, S[%d]=%s) = 0x%08X'
               % (fmt_reg(Q), val, pc, ev, pc, sv, val))
    else:
        l.emit(pc, mode, op, '%s = bxor(E[%d], S[%d]) -- consts %r, %r'
               % (fmt_reg(Q), pc, pc, ev, sv))


def _loadlib_task(l, pc, mode, op, m, D, Q):
    # U[m[w]] = task
    l.regs[m] = '<task lib>'
    l.emit(pc, mode, op, '%s = task  -- Roblox task library' % fmt_reg(m))


def _jle_imm(l, pc, mode, op, m, D, Q):
    # w = if U[m[w]] <= D[w] then w else Q[w]
    rv = l.regs.get(m)
    if isinstance(rv, int):
        tgt = pc if rv <= D else Q
        l.emit(pc, mode, op, '-- if %s (= %d) <= %d then pc=%d else pc=%d  ==> %s'
               % (fmt_reg(m), rv, D, pc, Q,
                  ('fall through' if tgt == pc else 'jump to %d' % tgt)))
    else:
        l.emit(pc, mode, op, '-- if %s <= %d then pc=%d else pc=%d'
               % (fmt_reg(m), D, pc, Q))


def _jump_reg_m(l, pc, mode, op, m, D, Q):
    # w = U[m[w]]  (computed jump)
    rv = l.regs.get(m)
    if isinstance(rv, int):
        l.emit(pc, mode, op, '-- computed jump: pc = %s (= %d)' % (fmt_reg(m), rv))
    else:
        l.emit(pc, mode, op, '-- computed jump: pc = %s' % fmt_reg(m))


def _jump_reg_D(l, pc, mode, op, m, D, Q):
    # w = U[D[w]]  (computed jump, f97 op60)
    rv = l.regs.get(D)
    if isinstance(rv, int):
        l.emit(pc, mode, op, '-- computed jump: pc = %s (= %d)' % (fmt_reg(D), rv))
    else:
        l.emit(pc, mode, op, '-- computed jump: pc = %s' % fmt_reg(D))


def _jump_D(l, pc, mode, op, m, D, Q):
    l.emit(pc, mode, op, '-- jump to pc %d' % D)


def _jump_Q(l, pc, mode, op, m, D, Q):
    l.emit(pc, mode, op, '-- jump to pc %d' % Q)


def _getfield(l, pc, mode, op, m, D, Q):
    # U[D[w]] = U[m[w]][J[w]]  -- field access with POOL-constant key
    jv = l.C('J', pc)
    base = l.regs.get(m, fmt_reg(m))
    if isinstance(jv, str):
        l.regs[D] = '%s.%s' % (base, jv)
        l.emit(pc, mode, op, '%s = %s.%s' % (fmt_reg(D), base, jv))
    else:
        l.regs[D] = '%s[%s]' % (base, lua_repr(jv))
        l.emit(pc, mode, op, '%s = %s[%s]'
               % (fmt_reg(D), base, lua_repr(jv)))


def _machstore(l, pc, mode, op, m, D, Q):
    # T[E[w]] = J[w]  -- machine-table slot store
    ev = l.C('E', pc)
    jv = l.C('J', pc)
    l.emit(pc, mode, op, 'machine[%s] = %s'
           % (lua_repr(ev), lua_repr(jv)))


def _gettable_reg(l, pc, mode, op, m, D, Q):
    # (f97 op70-class variants) -- keep generic
    l.emit(pc, mode, op, '-- table access (m=%d D=%d Q=%d)' % (m, D, Q))


DISPATCH = {
    ('97', 6): lambda l, pc, mo, op, m, D, Q: _selfdecrypt(
        l, pc, mo, op, m, D, Q, 'constant-pool data decryptor (u[5] region, key Q^mix)'),
    ('97', 33): _load2_reg,
    ('97', 50): lambda l, pc, mo, op, m, D, Q: _f_switch(l, pc, mo, op, m, D, Q),
    ('97', 54): _move_DQ,
    ('97', 59): lambda l, pc, mo, op, m, D, Q: _selfdecrypt(
        l, pc, mo, op, m, D, Q, 'stream self-decryptor (TI-key variant)'),
    ('97', 60): _jump_reg_D,
    ('97', 62): lambda l, pc, mo, op, m, D, Q: _selfdecrypt(
        l, pc, mo, op, m, D, Q, 'instruction self-rewriter (re-executes slot)'),
    ('97', 70): lambda l, pc, mo, op, m, D, Q: _selfdecrypt(
        l, pc, mo, op, m, D, Q, 'constant-pool data decryptor (u[5] region, key m^mix)'),
    ('97', 74): _load_imm_Q,
    ('97', 86): _jump_Q,
    ('46', 2): lambda l, pc, mo, op, m, D, Q: _selfdecrypt(
        l, pc, mo, op, m, D, Q, 'stream self-decryptor (D-key, count m, from Q+1)'),
    ('46', 11): lambda l, pc, mo, op, m, D, Q: _selfdecrypt(
        l, pc, mo, op, m, D, Q, 'instruction self-rewriter (re-executes slot)'),
    ('46', 54): lambda l, pc, mo, op, m, D, Q: _f_switch(l, pc, mo, op, m, D, Q),
    ('46', 59): lambda l, pc, mo, op, m, D, Q: _selfdecrypt(
        l, pc, mo, op, m, D, Q, 'stream self-decryptor (m^TI-key, count Q, from D+1)'),
    ('46', 71): _bxor_consts,
    ('46', 77): _move_mQ,
    ('46', 78): _loadlib_task,
    ('46', 92): _jle_imm,
    ('46', 97): _jump_reg_m,
    ('46', 100): _machstore,
    ('46', 110): _load2_reg_110,
    ('46', 131): lambda l, pc, mo, op, m, D, Q: _selfdecrypt(
        l, pc, mo, op, m, D, Q, 'constant-record decoder (u[5] at Q[w], key D[w])'),
    ('46', 140): _jump_D,
    ('46', 141): _load_imm_m,
    ('46', 161): _getfield,
}


def ensure_opsem(stem):
    """Per-sample op semantics (loop0 = f97, loop1 = f46) via the interval-set
    tree walk; builds <stem>_opsemB{0,1}.json if missing."""
    p0 = os.path.join(OUT, stem + '_opsemB0.json')
    p1 = os.path.join(OUT, stem + '_opsemB1.json')
    if os.path.exists(p0) and os.path.exists(p1):
        return
    sys.path.insert(0, os.path.join(REPO, 'scripts'))
    import v152_capture as VC  # noqa: E402
    from v152_disasm import tree_set, while_loops_var  # noqa: E402
    from v152_ops_ast import stats_of  # noqa: E402
    WORK = os.environ.get('V15XWORK', os.path.join(REPO, 'work', 'v152'))
    chunk = os.path.join(WORK, 'deob_out', stem + '_deob_chunk.lua')
    src = open(chunk, 'rb').read().decode('latin-1')
    root = VC.load_ast(chunk)
    loops = while_loops_var(src, root, 'x')
    for li, lp in enumerate(loops[:2]):
        blk = lp.get('body')
        body = blk.get('body') if isinstance(blk, dict) else (blk or [])
        opmap = {}
        for st in (body or [])[1:]:
            if st.get('type') == 'AstStatIf':
                for ranges, text in tree_set(src, st, [(0, 1 << 30)], 'x'):
                    for a, b in ranges:
                        for op in range(a, min(b, 400) + 1):
                            opmap.setdefault(op, text)
        json.dump({str(k): v for k, v in sorted(opmap.items())},
                  open(os.path.join(OUT, stem + '_opsemB%d.json' % li), 'w'))
        print('opsemB%d: %d ops' % (li, len(opmap)))


def main():
    stem = sys.argv[1] if len(sys.argv) > 1 else 'bde0c0e312f47bbc'
    ensure_opsem(stem)
    tpath = os.path.join(OUT, stem + '_progtrace.txt')
    cpath = os.path.join(OUT, stem + '_consts.jsonl')
    rawpath = os.path.join(OUT, stem + '_constdrive_raw.txt')
    steps = []
    for ln in open(tpath):
        p = ln.split(' ')
        if len(p) >= 7 and p[0] == '__PS':
            steps.append((int(p[1]), int(p[2]), int(p[3]), int(p[4]),
                          int(p[5]), int(p[6]), int(p[7])))
    consts = parse_consts(cpath)
    pool_of = pool_names_from_raw(rawpath, consts, steps)
    consts_named = {}
    for tid, kv in consts.items():
        nm = pool_of.get(tid, '?')
        consts_named.setdefault(nm, {}).update(kv)
    print('pool tids:', pool_of, ' const slots:', {k: len(v) for k, v in consts_named.items()})

    l = Lift(consts_named, pool_of)
    l.run(steps)
    outp = os.path.join(OUT, stem + '_lifted2.lua')
    with open(outp, 'w') as fo:
        fo.write('-- devirtualized executed prefix of %s (v15.2 program VM)\n' % stem)
        fo.write('-- %d executed steps; modes: f=97 (loop0) / f=46 (loop1)\n' % len(steps))
        fo.write('-- honest stop: task.cancel env boundary (anti-tamper; LESSONS 24)\n\n')
        pc_prev = None
        for pc, mode, op, txt in l.lines:
            fo.write('[%s pc=%d op=%d] %s\n' % (mode, pc, op, txt))
    print('wrote', outp, '(%d statements)' % len(l.lines))


if __name__ == '__main__':
    main()
