#!/usr/bin/env python3
"""l2_sim99.py -- l2_sim2-style driver adapted to v151_99ba87's vm38
interpreter (mode var K: 49->loop0, 146->loop1, 14->loop2, 117->loop3;
streams h=t197 (opcodes for loops 0-2), X=t199 (opcodes for loop 3);
pc starts at 1; registers = table.create(238)).

usage: python3 scripts/l2_sim99.py [--maxsteps N] [--log FILE]
"""
import json, os, re, sys, struct

sys.path.insert(0, '/home/z/my-project/Charlie-Deobfuscation/scripts')
from luau_eval import (Evaluator, Env, LuauTable, PyFn, Sym,
                       BreakEx, ReturnEx, truthy, index_get)

BASE = '/home/z/my-project/Charlie-Deobfuscation'
KEY = 'v151_99ba87'
MAXSTEPS = 200000
LOGF = None
a2 = sys.argv[1:]
if '--maxsteps' in a2:
    MAXSTEPS = int(a2[a2.index('--maxsteps') + 1])
if '--log' in a2:
    LOGF = a2[a2.index('--log') + 1]


class PyBuf:
    __slots__ = ('b',)

    def __init__(self, data):
        self.b = bytearray(data)

    def u8(self, p):
        p = int(p)
        if p < 0 or p >= len(self.b):
            raise RuntimeError(f'readu8 OOB {p}/{len(self.b)}')
        return self.b[p]

    def u32(self, p):
        p = int(p)
        if p < 0 or p + 4 > len(self.b):
            raise RuntimeError(f'readu32 OOB {p}/{len(self.b)}')
        return struct.unpack('<I', self.b[p:p + 4])[0]

    def w8(self, p, v):
        p = int(p)
        if p < 0:
            raise RuntimeError(f'writeu8 neg {p}')
        if p >= len(self.b):
            self.b.extend(bytes(p + 1 - len(self.b)))
        self.b[p] = int(v) & 0xFF

    def w32(self, p, v):
        p = int(p)
        if p < 0:
            raise RuntimeError(f'writeu32 neg {p}')
        if p + 4 > len(self.b):
            self.b.extend(bytes(p + 4 - len(self.b)))
        self.b[p:p + 4] = struct.pack('<I', int(v) & 0xFFFFFFFF)

    def len(self):
        return len(self.b)


def band(a, b):
    return int(a) & int(b) & 0xFFFFFFFF


def bxor(a, b):
    return int(a) ^ int(b) & 0xFFFFFFFF


def lshift(a, b):
    return (int(a) << (int(b) & 31)) & 0xFFFFFFFF


def rshift(a, b):
    return (int(a) >> (int(b) & 31)) & 0xFFFFFFFF


def main():
    disp = json.load(open(f'{BASE}/work/l2/{KEY}_dispatch.json'))
    t = disp['tables']
    # streams by count
    cands = []
    for tid, tb in t.items():
        es = tb['entries']
        cnt = sum(1 for kk in es if re.match(r'^[Tt]\w*\.n\d+$', kk) and re.fullmatch(r'-?\d+', es[kk]))
        if cnt > 1000:
            cands.append((tid, cnt, {int(kk.split('.n')[1]): int(v) for kk, v in es.items()
                                     if re.match(r'^[Tt]\w*\.n\d+$', kk) and re.fullmatch(r'-?\d+', v)}))
    cands.sort(key=lambda x: -x[1])
    bytid = {tid: nums for tid, _, nums in cands}
    # log-id -> graph-id mapping from the kept registry (t0 table)
    t0 = t.get('t0', {}).get('entries', {})
    kept = {}
    for kk, vv in t0.items():
        kk = kk.replace('t0.', '').strip()
        vv = vv.strip()
        m = re.match(r'kept(\d+)$', kk)
        if m and vv.startswith('REF:'):
            kept[int(m.group(1))] = vv[4:]
        elif m and re.fullmatch(r't\d+', vv):
            kept[int(m.group(1))] = vv
    print('kept map:', kept)
    # slot38 arg bindings (log ids): h=5, m=6, X=7, A=12, G=13, N=11, v=8, k=3, O=14
    def K(nm, logid):
        gid = kept.get(logid)
        return bytid.get(gid, {})

    # raw streams (from converter T-blocks)
    def stream_of(gid):
        return bytid.get(gid, {})

    # resolve wrappers: a table whose only content is {0: REF:tX} passes
    # through to tX's numeric stream
    raw_entries = {tid: tb.get('entries', {}) for tid, tb in t.items()}
    all_tables = {}
    for tid, tb in t.items():
        nums = {}
        for kk, vv in tb.get('entries', {}).items():
            if re.match(r'^[Tt]\w*\.n\d+$', kk) and re.fullmatch(r'-?\d+', vv):
                nums[int(kk.split('.n')[1])] = int(vv)
        all_tables[tid] = nums

    def unwrap(gid):
        cur = gid
        for _ in range(5):
            es = raw_entries.get(cur, {})
            key0 = cur + '.n0'
            v0 = es.get(key0, es.get('t' + key0[1:] + '.n0', '') if False else '')
            if not v0:
                # keys may be stored with the original prefix; scan
                for ek, ev2 in es.items():
                    if ek.endswith('.n0') or ek.endswith('.0'):
                        v0 = ev2
                        break
            v0 = v0.strip()
            if re.fullmatch(r't\d+', v0):
                cur = v0
                continue
            break
        return all_tables.get(cur, {})

    h_s = unwrap(kept.get(5, ''))     # t197 raw
    m_s = h_s                          # t198 wrapper{0=t197}
    X_s = unwrap(kept.get(7, ''))     # t199 raw
    A_s = unwrap(kept.get(12, ''))    # t203 wrapper{0=t202}
    G_s = unwrap(kept.get(13, ''))    # t204 raw
    N_s = unwrap(kept.get(11, ''))    # t202 raw
    v_s = unwrap(kept.get(8, ''))     # t200 wrapper{0=t199}
    O_s = unwrap(kept.get(14, ''))    # t205 wrapper{0=t204}
    print('stream sizes:', {k: len(v) for k, v in
                            [('h', h_s), ('m', m_s), ('X', X_s), ('A', A_s),
                             ('G', G_s), ('N', N_s), ('v', v_s), ('O', O_s)]})
    # header table k = t194: {4: t193 offsets, 5: t195, 6: false, 7: blob}
    # offsets: from the header table's [4] REF (THDR.n4)
    offs_gid = None
    for kk, vv in t.get('THDR', {}).get('entries', {}).items():
        if kk.endswith('.n4') and vv.startswith('REF:'):
            offs_gid = vv[4:]
    offsets = all_tables.get(offs_gid, {}) if offs_gid else bytid.get(kept.get(1, ''), {})
    blob = None
    import binascii
    # find t194's [7] buffer from the converter THDR (kept as n5) or re-scan
    for kk, vv in t.get('THDR', {}).get('entries', {}).items():
        if kk.endswith('.n5') and vv.startswith('buf'):
            blob = PyBuf(binascii.unhexlify(vv[3:]))
    print('offsets:', len(offsets), 'blob:', len(blob.b) if blob else None)

    env = Env(None)
    ev = Evaluator(None)

    # header table k: {4: offsets, 5: lazy protos, 6: false, 7: blob}
    k_hdr = LuauTable()
    k_hdr.h[4] = offsets          # raw encrypted offsets (ops decrypt with 223337262)
    k_hdr.h[5] = Sym('lazy-protos')
    k_hdr.h[6] = False
    k_hdr.h[7] = blob

    # wrapper streams as plain dicts (values already raw per the DQ sweep)
    def wdict(d):
        return dict(d)

    # registers
    a_reg = LuauTable()
    # machine table fields (U.xxx / U[N])
    U = LuauTable()
    for nm in ('A', 'C', 'D', 'E', 'H', 'I', 'J', 'K', 'L', 'M', 'N', 'O',
               'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z', '_',
               'a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'k', 'l', 'm',
               'n', 'o', 'p', 'q', 'r', 's', 't', 'u', 'v', 'w', 'x', 'y', 'z'):
        U.h[nm] = Sym('U.' + nm)
    U.h['ES'] = Sym('U.ES')
    U.h['F'] = blob

    def s_unpack(t2, i=1, j=None):
        # unpack(t, i, j) -> list
        i = int(i if i is not None else 1)
        j = int(j) if j is not None else None
        out = []
        n = 1
        while True:
            v = t2.h.get(n)
            if v is None and (j is None or n > j):
                break
            if j is not None and n > j:
                break
            out.append(v)
            if j is None and v is None:
                break
            n += 1
        return out

    def s_pack(*args):
        t2 = LuauTable()
        for i, vv in enumerate(args):
            t2.h[i + 1] = vv
        t2.h['n'] = len(args)
        return t2

    def s_move(a1, f, e2, t22, a2=None):
        f, e2, t22 = int(f), int(e2), int(t22)
        d = a2 if a2 is not None else a1
        i = 0
        while f + i <= e2:
            d.h[t22 + i] = a1.h.get(f + i)
            i += 1
        return d

    # lazy upvalue env H: cells materialized as {4=name?,5=ENV,6=0}
    class LazyUpvals(LuauTable):
        pass

    H = LuauTable()
    Hmt = LuauTable()
    Hmt.h['__index'] = PyFn(lambda t2, kk: _mkcell(kk), 'H-index')
    H.mt = Hmt

    ENV = LuauTable()  # the VM env (globals)
    ENVmt = LuauTable()
    ENVmt.h['__index'] = PyFn(lambda t2, kk: Sym('global:' + str(kk)), 'ENV-index')
    ENV.mt = ENVmt

    def _mkcell(kk):
        c = LuauTable()
        c.h[4] = kk       # variable slot (name/index; refined later)
        c.h[5] = ENV      # enclosing env table
        c.h[6] = 0
        return c

    sc = {
        'a': a_reg, 'c': 1, 'Z': 1,
        'h': h_s, 'm': m_s, 'X': X_s, 'A': A_s, 'G': G_s, 'N': N_s,
        'v': v_s, 'O': O_s,
        'f': 49, 's': 1,
        'y': 623362456, 'e': 1214077504, 'B': 1492159306, 'j': 557501614,
        'w': None, 'Q': None, 'i': None, 'd': None, 'g': None, 'V': None,
        'I': None, 'q': None, 'R': None, 'C': None, 'p': None, '_': None,
        'b': None, 'P': None,
        'S': PyFn(band, 'band'), 'F': PyFn(rshift, 'rshift'),
        'J': PyFn(lshift, 'lshift'), 'D': PyFn(bxor, 'bxor'),
        'z': PyFn(lambda n=None: LuauTable(), 'table.create'),
        'K': 49,
        'M': PyFn(s_pack, 'table.pack'),
        '__alias_Z': PyFn(lambda i, *a2: list(a2[int(i) - 1:]) if not isinstance(i, str) else a2, 'select'),
        '__alias_f': 49,
        '...': (),
        'E': PyFn(s_unpack, 'unpack'),
        'l': PyFn(lambda b, p: b.u8(int(p)), 'readu8'),
        'n': PyFn(lambda b, p, v2: b.w32(int(p), v2), 'writeu32'),
        'x': PyFn(lambda b, p: b.u32(int(p)), 'readu32'),
        'u': PyFn(lambda b, p, v2: b.w8(int(p), v2), 'writeu8'),
        'L': PyFn(lambda f: PyFn(lambda *a2: [], 'coro'), 'coroutine.wrap'),
        'W': PyFn(lambda t2, k2=None: None, 'next'),
        'o': PyFn(lambda f, e2=None: None, 'setfenv'),
        't': PyFn(s_move, 'table.move'),
        'r': Sym('U.ES'),
        'U': U,
        'H': H, 'k': k_hdr,
        'T': None,
        'UE': None,
        'Y': None,
        'k_reg': {},
        'blob': blob,
        'select': PyFn(lambda i, *a2: list(a2[int(i) - 1:]), 'select'),
        'tonumber': PyFn(lambda x: float(x) if isinstance(x, (int, float, str)) and str(x).replace('.', '', 1).lstrip('-').isdigit() else None, 'tonumber'),
    }

    # loop op maps
    loops = {}
    for li in range(4):
        try:
            loops[li] = json.load(open(f'{BASE}/work/l2/{KEY}_loop{li}_ops.json'))
        except FileNotFoundError:
            pass

    MODE_LOOP = {49: (0, 'UE', h_s), 146: (1, 's', h_s),
                 14: (2, 's', h_s), 117: (3, 'T', X_s)}

    mode = 49
    pc = 1
    steps = 0
    halt = None
    trace = []
    visits = {}
    try:
        while steps < MAXSTEPS:
            steps += 1
            if mode not in MODE_LOOP:
                halt = f'unknown mode {mode} at pc={pc}'
                break
            loop, opvar, stream = MODE_LOOP[mode]
            mp = loops.get(loop)
            if mp is None:
                halt = f'no op map for loop {loop}'
                break
            op = stream.get(pc)
            if op is None:
                halt = f'pc={pc} opcode nil (loop {loop}, stream len {len(stream)})'
                break
            op = int(op)
            nodes = mp.get('nodes', {}).get(str(op))
            if nodes is None:
                halt = f'pc={pc} op={op} has no AST nodes (loop {loop})'
                break
            visits[pc] = visits.get(pc, 0) + 1
            if visits[pc] > 3000:
                halt = f'junk-cycle pc={pc}'
                break
            sc['c'] = pc
            sc[opvar] = op
            # apply pc-shadow locals for this op's range (e.g. local Z=c)
            select_fn = sc.get('__alias_Z')
            f_alias = sc.get('__alias_f')
            shadowed = False
            for nm2, lo2, hi2, sv2 in (mp.get('shadows') or []):
                if lo2 <= op <= hi2:
                    sc[nm2] = pc if sv2 == 'c' else sc.get(sv2)
                    shadowed = True
                else:
                    if nm2 == 'Z' and select_fn is not None:
                        sc['Z'] = select_fn
                    if nm2 == 'f' and f_alias is not None:
                        sc['f'] = f_alias
            trace.append((pc, loop, op))
            try:
                ev.exec_block(nodes, sc)
            except BreakEx:
                newK = sc.get('K')
                newpc = sc.get('c')
                if newK != mode and newK in MODE_LOOP:
                    mode = newK
                elif newK != mode:
                    halt = f'mode switch to unknown K={newK} at pc={pc}'
                    break
                pc = newpc if newpc is not None else pc
                continue
            except ReturnEx:
                halt = f'return at pc={pc} (loop {loop})'
                break
            # 99ba87's pc var is `c`; the loop tail is `c=c+1` (not part of
            # the op bodies), so: jump ops set c -> follow it; plain ops
            # leave c unchanged -> advance by one.
            newc = sc.get('c')
            if newc is None:
                halt = f'c None at pc={pc} op={op}'
                break
            pc = newc if newc != pc else pc + 1
    except Exception as ex:
        halt = f'error: {ex} at pc={pc} (loop {loop}, op {op})'
        if os.environ.get('SIM99_TB'):
            import traceback
            traceback.print_exc()
    print(f'steps={steps} pc={pc} mode={mode} halt={halt}')
    from collections import Counter
    print('op histogram:', dict(sorted(Counter(t2[2] for t2 in trace).items())))
    print('loop usage:', dict(Counter(t2[1] for t2 in trace)))
    if LOGF:
        with open(LOGF, 'w') as f2:
            for t3 in trace:
                f2.write(f'{t3[0]} L{t3[1]} op{t3[2]}\n')
        print('trace written', LOGF)


if __name__ == '__main__':
    main()
