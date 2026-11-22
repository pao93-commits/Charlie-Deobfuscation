#!/usr/bin/env python3
"""l2_sim2.py -- AST-evaluator-driven static simulator for the Luraph v15.1 L2
payload VM. Executes op bodies straight from the chunk AST (all loop variants).
usage: l2_sim2.py <key> [--maxsteps N] [--log FILE] [--dumpstate FILE]
"""
import json, re, sys, struct, binascii
sys.path.insert(0, '/home/z/my-project/Charlie-Deobfuscation/scripts')
from luau_eval import (Evaluator, Env, LuauTable, PyFn, ProtoClosure, Sym,
                       BreakEx, ReturnEx, call_value, b_tostring, truthy,
                       b_create, b_move, b_pack, b_unpack, b_concat, b_insert,
                       b_sub, b_byte, b_char, b_rep, b_format, b_tonumber,
                       length_of, band, bxor, bor, lshift, rshift, index_get)

KEY = sys.argv[1]
MAXSTEPS = 400000
LOGF = None; DUMPF = None
a2 = sys.argv[2:]
if '--maxsteps' in a2: MAXSTEPS = int(a2[a2.index('--maxsteps') + 1])
if '--log' in a2: LOGF = a2[a2.index('--log') + 1]
if '--dumpstate' in a2: DUMPF = a2[a2.index('--dumpstate') + 1]

BASE = '/home/z/my-project/Charlie-Deobfuscation'
disp = json.load(open(f'{BASE}/work/l2/{KEY}_dispatch.json'))

class OffsetsDict(dict):
    """l[6]: storage holds XOR-encrypted offsets; writes re-encrypt (toggle)."""
    KEY = 212796629
    def __setitem__(self, k, v):
        try:
            v = int(v) ^ self.KEY
        except (TypeError, ValueError):
            pass
        super().__setitem__(k, v)
    def load_raw(self, pairs):
        for k, v in pairs.items():
            dict.__setitem__(self, k, v)

class PyBuf:
    __slots__ = ('b',)
    def __init__(self, data): self.b = bytearray(data)
    def u8(self, p):
        p = int(p)
        if p < 0 or p >= len(self.b): raise RuntimeError(f'readu8 OOB {p}/{len(self.b)}')
        return self.b[p]
    def u32(self, p):
        p = int(p)
        if p < 0 or p + 4 > len(self.b): raise RuntimeError(f'readu32 OOB {p}/{len(self.b)}')
        return struct.unpack('<I', self.b[p:p + 4])[0]
    def i32(self, p): return struct.unpack('<i', self.b[p:p + 4])[0]
    def w8(self, p, v): self.b[p] = int(v) & 0xFF
    def w32(self, p, v): self.b[p:p + 4] = struct.pack('<I', int(v) & 0xFFFFFFFF)
    def wbits(self, buf, pos, size, v):
        for i in range(int(size)):
            bit = (int(v) >> i) & 1
            byte_i, off = int(pos) // 8, int(pos) % 8
            if bit: self.b[byte_i] |= (1 << off)
            else: self.b[byte_i] &= ~(1 << off) & 0xFF
    def len(self): return len(self.b)
    def tostring(self, i=1, j=None):
        if j is None: return bytes(self.b[int(i) - 1:]).decode('latin1')
        return bytes(self.b[int(i) - 1:int(j)]).decode('latin1')
    def fill(self, v, i=1, j=None):
        if j is None: j = len(self.b) + 1
        for p in range(int(i) - 1, int(j) - 1): self.b[p] = int(v) & 0xFF
    def readstring(self, buf, i, j):
        return bytes(self.b[int(i) - 1:int(j)]).decode('latin1')

class Sim:
    def __init__(self):
        self.output = []
        self.env = Env(self)
        self.ev = Evaluator(self)
        self.trace = []
        self.visits = {}
        self.steps = 0

    def build(self):
        t = disp['tables']
        # stream tables by size: S(>z>a>K by count)
        cands = []
        for tid, tb in t.items():
            es = tb['entries']
            cnt = sum(1 for kk in es if re.match(r'^T\d+\.n\d+$', kk) and re.fullmatch(r'-?\d+', es[kk]))
            if cnt > 1000:
                cands.append((tid, cnt, {int(kk.split('.n')[1]): int(v) for kk, v in es.items()
                                          if re.match(r'^T\d+\.n\d+$', kk) and re.fullmatch(r'-?\d+', v)}))
        srt = sorted(cands, key=lambda x: -x[1])
        self.Sn = srt[0][2]; self.zn = srt[1][2]; self.an = srt[2][2]; self.Kn = srt[3][2]
        # header
        t4es = None
        for tid, tb in t.items():
            es = tb['entries']
            if any(kk.endswith('.n5') and es[kk].startswith('buf') for kk in es):
                t4es = es; break
        b5 = [v for kk, v in t4es.items() if re.match(r'^T\d+\.n5$', kk)][0]
        blob = PyBuf(binascii.unhexlify(b5.split(':', 2)[2]))
        offsets = OffsetsDict()
        raw_pairs = {}
        for kk, v in t4es.items():
            m = re.match(r'^T\d+\.n6\.n(\d+)$', kk)
            if m and re.fullmatch(r'-?\d+', v): raw_pairs[int(m.group(1))] = int(v)
        # The L2C snapshot (first-fetch live state) proves offsets reach the
        # interpreter with MIXED polarity exactly as captured; sites handle
        # both (XOR-read sites hit encrypted entries, direct-read sites hit
        # plaintext). Load RAW -- no normalization.
        offsets.load_raw(raw_pairs)
        # NOTE: the dispatch blob IS the interpreter blob (native window probes
        # match it byte-exactly at op83 decrypt sites). The L2C hexdump had an
        # off-by-one chunk bug and must not be used.
        self.blob = blob
        self.offsets = offsets
        hdr_parts = disp['hdr'].split('|')[1:]
        nums = [int(x) for x in hdr_parts if re.fullmatch(r'\d+', x)]
        self.hdr_nums = nums
        # machine slots from chunk AST
        self.slots = {}
        self.slot_closures = {}
        self.machine_methods = {}
        self.load_slots()
        self.build_scope()

    def load_slots(self):
        import os
        astp = f'{BASE}/work/l2/{KEY}_chunk_ast.json'
        if not os.path.exists(astp):
            astp = f'{BASE}/work/l2/{KEY.split("_")[-1]}_chunk_ast.json'
        root = json.load(open(astp))
        # find setmetatable(A, B) calls; the machine table = first arg
        calls = []

        def walk(n):
            if isinstance(n, dict):
                if n.get('type') == 'AstExprCall':
                    f = n.get('func')
                    if f and f.get('type') == 'AstExprGlobal' and (f.get('global') or f.get('name')) == 'setmetatable':
                        args = n.get('args') or []
                        if args and args[0].get('type') == 'AstExprTable':
                            calls.append(args[0])
                for kk2, vv in n.items():
                    if kk2 == 'location': continue
                    if isinstance(vv, dict): walk(vv)
                    elif isinstance(vv, list):
                        for x in vv:
                            if isinstance(x, dict): walk(x)
            elif isinstance(n, list):
                for x in n:
                    if isinstance(x, dict): walk(x)
        walk(root)
        assert calls, 'no setmetatable call found'
        api = calls[0]
        for item in api.get('items', []):
            kk, v = item.get('key'), item.get('value')
            if kk and kk.get('type') == 'AstExprConstantNumber' and v is not None:
                num = int(kk['value'])
                if v.get('type') == 'AstExprIndexName':
                    glob = v['expr'].get('global') or v['expr'].get('name')
                    idx = v['index']
                    nm = idx['name'] if isinstance(idx, dict) else idx
                    if glob: self.slots[num] = (glob + '.' + nm)
                elif v.get('type') == 'AstExprGlobal':
                    self.slots[num] = v.get('global') or v.get('name')
                elif v.get('type') == 'AstExprFunction':
                    self.slots[num] = '<closure>'
                    self.slot_closures[num] = v
                elif v.get('type') == 'AstExprConstantNumber':
                    self.slots[num] = ('#num', v.get('value'))
        print(f'API slots resolved: {len(self.slots)} from setmetatable arg (calls found: {len(calls)})')

    def build_scope(self):
        ev = self.ev
        sc = {}
        # builtins used through slots
        B = self.env.h
        lib_table = LuauTable()
        for nm, f in [('create', lambda n=None: LuauTable() if not isinstance(n, (int, float)) else b_create(n)),
                      ('move', b_move), ('pack', b_pack), ('unpack', b_unpack),
                      ('concat', b_concat), ('insert', b_insert), ('clear', lambda t: t.h.clear()),
                      ('getn', length_of)]:
            lib_table.h[nm] = PyFn(f, 'table.' + nm)
        lib_buffer = LuauTable()
        for nm, f in [('readu8', lambda b, p: b.u8(int(p))), ('readu16', lambda b, p: struct.unpack('<H', b.b[int(p):int(p) + 2])[0]),
                      ('readu32', lambda b, p: b.u32(int(p))), ('readi8', lambda b, p: struct.unpack('<b', b.b[int(p):int(p) + 1])[0]),
                      ('readi16', lambda b, p: struct.unpack('<h', b.b[int(p):int(p) + 2])[0]),
                      ('readi32', lambda b, p: b.i32(int(p))),
                      ('readf32', lambda b, p: struct.unpack('<f', b.b[int(p):int(p) + 4])[0]),
                      ('readf64', lambda b, p: struct.unpack('<d', b.b[int(p):int(p) + 8])[0]),
                      ('writeu8', lambda b, p, v: b.w8(p, v)), ('writeu16', lambda b, p, v: b.b.__setitem__(slice(int(p), int(p) + 2), struct.pack('<H', int(v) & 0xFFFF))),
                      ('writeu32', lambda b, p, v: b.w32(p, v)), ('writei8', lambda b, p, v: b.b.__setitem__(int(p), struct.pack('<b', int(v)))),
                      ('writei16', lambda b, p, v: b.b.__setitem__(slice(int(p), int(p) + 2), struct.pack('<h', int(v)))),
                      ('writei32', lambda b, p, v: b.b.__setitem__(slice(int(p), int(p) + 4), struct.pack('<i', int(v)))),
                      ('writef32', lambda b, p, v: b.b.__setitem__(slice(int(p), int(p) + 4), struct.pack('<f', float(v)))),
                      ('writef64', lambda b, p, v: b.b.__setitem__(slice(int(p), int(p) + 8), struct.pack('<d', float(v)))),
                      ('len', lambda b: b.len()), ('tostring', lambda b, i=1, j=None: b.tostring(i, j)),
                      ('fill', lambda b, v, i=1, j=None: b.fill(v, i, j)),
                      ('copy', lambda src, dst, ds, ss, se: dst.b.__setitem__(slice(int(ds) - 1, int(ds) - 1 + (int(se) - int(ss) + 1)), src.b[int(ss) - 1:int(se)])),
                      ('create', lambda n: PyBuf(bytes(int(n)))), ('fromstring', lambda s: PyBuf(s.encode('latin1'))),
                      ('readstring', lambda b, i, j: b.readstring(b, i, j)),
                      ('writestring', lambda b, p, s: b.b.__setitem__(slice(int(p) - 1, int(p) - 1 + len(s.encode('latin1'))), s.encode('latin1'))),
                      ('readbits', lambda b, p, w: b.b[int(p) // 8]),
                      ('writebits', lambda b, p, w, v: b.wbits(b, p, w, v))]:
            lib_buffer.h[nm] = PyFn(f, 'buffer.' + nm)
        lib_string = LuauTable()
        for nm, f in [('sub', b_sub), ('byte', b_byte), ('char', b_char), ('rep', b_rep),
                      ('format', b_format),
                      ('len', lambda s: len(str(s))), ('lower', lambda s: str(s).lower()),
                      ('upper', lambda s: str(s).upper()),
                      ('gmatch', lambda s, p: []), ('gsub', lambda s, p, r: [str(s), 0]),
                      ('match', lambda s, p: None), ('find', lambda s, p: None),
                      ('split', lambda s, p: [str(s)]), ('unpack', b_unpack),
                      ('pack', lambda f, *a: '')]:
            lib_string.h[nm] = PyFn(f, 'string.' + nm)
        lib_coro = LuauTable()
        lib_coro.h['wrap'] = PyFn(lambda f: PyFn(lambda *a: [], 'coro-wrap'), 'coroutine.wrap')
        lib_coro.h['yield'] = PyFn(lambda *a: [], 'coroutine.yield')
        lib_coro.h['close'] = PyFn(lambda t: None, 'coroutine.close')
        lib_coro.h['isyieldable'] = PyFn(lambda: False, 'coroutine.isyieldable')
        lib_coro.h['running'] = PyFn(lambda: ['main'], 'coroutine.running')
        lib_coro.h['status'] = PyFn(lambda t: 'suspended', 'coroutine.status')
        lib_coro.h['resume'] = PyFn(lambda t, *a: [True], 'coroutine.resume')
        lib_coro.h['create'] = PyFn(lambda f: PyFn(lambda *a: [], 'coro-main'), 'coroutine.create')
        lib_math = LuauTable()
        for nm, f in [('floor', lambda x: float(int(x // 1))), ('ceil', lambda x: float(-((-x) // 1) if False else int(x // 1 + (1 if x != int(x) and x > 0 else 0)))),
                      ('abs', lambda x: abs(x)), ('sqrt', lambda x: x ** 0.5), ('max', max), ('min', min),
                      ('random', lambda a=None, b=None: 0.5), ('pi', 3.141592653589793),
                      ('huge', float('inf')), ('fmod', lambda a, b: a - int(a / b) * b),
                      ('sin', lambda x: 0.0), ('cos', lambda x: 1.0)]:
            lib_math.h[nm] = f if not callable(f) else PyFn(f, 'math.' + nm)
        lib_os = LuauTable()
        lib_os.h['time'] = PyFn(lambda *a: 0.0, 'os.time')
        lib_os.h['clock'] = PyFn(lambda *a: 0.0, 'os.clock')
        lib_os.h['date'] = PyFn(lambda *a: '', 'os.date')

        self.env.set_lib('table', lib_table)
        self.env.set_lib('buffer', lib_buffer)
        self.env.set_lib('string', lib_string)
        self.env.set_lib('bit32', self.ev.bit32_table())
        self.env.set_lib('coroutine', lib_coro)
        self.env.set_lib('math', lib_math)
        self.env.set_lib('os', lib_os)

        def glob_idx(name):
            if name == 'table': return lib_table
            if name == 'buffer': return lib_buffer
            if name == 'string': return lib_string
            if name == 'bit32': return self.ev.bit32_table()
            if name == 'coroutine': return lib_coro
            if name == 'math': return lib_math
            if name == 'os': return lib_os
            v = B.get(name)
            if v is not None: return v
            return Sym('global:' + str(name))

        # machine table r: numeric slots + methods
        r = LuauTable()
        for num, nm in self.slots.items():
            if nm == '<closure>':
                r.h[num] = Sym('slot-closure')
            elif isinstance(nm, str) and '.' in nm:
                gl, member = nm.split('.', 1)
                g = glob_idx(gl)
                mv = index_get(g, member, ev) if not isinstance(g, Sym) else None
                if mv is None and g is not None and isinstance(g, LuauTable):
                    mv = g.h.get(member)
                r.h[num] = mv if mv is not None else Sym('slot:' + gl + '.' + member)
            elif nm:
                r.h[num] = glob_idx(nm)
        r.h['wy'] = Sym('machine.wy')
        for num, fnode in self.slot_closures.items():
            def make_sc(num=num, fnode=fnode):
                def fn(*args):
                    return self.call_slot_closure(num, fnode, args)
                return PyFn(fn, f'slot{num}')
            r.h[num] = make_sc()
        self.r = r

        # header x/l: t4 = {4:false, 5:blob, 6:offsets, 7:lazy}
        hdr = LuauTable()
        hdr.h[4] = False
        hdr.h[5] = self.blob
        hdr.h[6] = self.offsets
        lazy = LuauTable()
        lazy.mt = LuauTable()
        lazy.mt.h['__index'] = Sym('lazy-materializer')
        hdr.h[7] = lazy
        self.hdr = hdr
        self.lazy = lazy

        # interpreter scope
        # Only K/S/z/a are real interpreter streams. The vm28 params g/u/X/P
        # are LAZY tables created by the ly deserializer (stateful __index);
        # run() binds them from the L2X capture. (The earlier X->S etc.
        # aliases were wrong and caused the op27/op54 divergence.)
        self.stream_names = {'K': self.Kn, 'S': self.Sn, 'z': self.zn, 'a': self.an}
        self.sc = sc
        self.lazy_params = {}

    def call_slot_closure(self, num, fnode, args):
        ev = self.ev
        pnames = [a.get('local', {}).get('name') or a.get('name') for a in (fnode.get('args') or [])]
        sc = {'r': self.r, 'k': self.sc['k'], 'Y': self.env, '...': []}
        for nm, st in self.stream_names.items():
            sc[nm] = st
        for nm, d in getattr(self, 'lazy_params', {}).items():
            sc[nm] = d
        for i, nm in enumerate(pnames):
            sc[nm] = args[i] if i < len(args) else None
        try:
            ev.exec_block(fnode.get('body', {}).get('body', []), sc)
            return []
        except ReturnEx as rx:
            return rx.vals

    def run(self, loopsel, startpc, regcnt, extra_bindings=None):
        sc = self.sc
        ev = self.ev
        sc.update({
            'k': (self.k_reg if hasattr(self, 'k_reg') else {}), 'G': 3801618951, 'O': 2657633538, 'o': 1493721340,
            'w': 3751027613, 'D': None, 'i': None, 'm': None, 'C': None, 'B': None,
            'r': self.r, 'x': self.hdr, 'l': self.hdr, 'Y': self.env,
            'n': PyFn(lambda n=None: (LuauTable() if not isinstance(n, (int, float)) else b_create(n)), 'table.create'),
            'p': PyFn(b_move, 'table.move'), 'W': PyFn(b_pack, 'table.pack'),
            't': PyFn(lambda *a: rshift(a[0], a[1]), 'rshift'),
            'e': PyFn(lambda *a: band(*a), 'band'),
            'y': PyFn(lambda *a: bxor(*a), 'bxor'),
            'f': PyFn(lambda *a: lshift(a[0], a[1]), 'lshift'),
            'v': PyFn(lambda b, p: b.u8(int(p)), 'readu8'),
            'h': PyFn(lambda b, p, v2: b.w32(int(p), v2), 'writeu32'),
            'E': PyFn(lambda b, p: b.u32(int(p)), 'readu32'),
            'U': PyFn(lambda b, p, v2: b.w8(int(p), v2), 'writeu8'),
            'A': PyFn(lambda t2, i=1, j=None: b_unpack(t2, i, j), 'unpack'),
            'd': PyFn(lambda i2, *a2: (list(a2[int(i2) - 1:]) if int(i2) != 0 else a2), 'select'),
            'V': PyFn(b_tonumber, 'tonumber'),
            'j': Sym('machine.wy'),
            'Q': PyFn(lambda f, e2=None: None, 'setfenv'),
            'q': PyFn(lambda f: PyFn(lambda *a2: [], 'coro'), 'coroutine.wrap'),
            '...': [],
            'length_of': length_of,
        })
        if extra_bindings:
            sc.update(extra_bindings)
        for nm, st in self.stream_names.items():
            sc[nm] = st
        # lazy vm28 params (X/P/g/u) from the native L2X capture
        import os
        lz = {}
        for cand in (f'{BASE}/work/l2/{KEY}_lazy.json', f'{BASE}/work/l2/{KEY.split("_")[-1]}_lazy.json'):
            if os.path.exists(cand):
                lz = json.load(open(cand)); break
        self.lazy_params = {}
        for nm in ('X', 'P', 'g', 'u'):
            d = {}
            for kk, vv in lz.get(nm, {}).items():
                d[int(kk) if re.fullmatch(r'-?\d+', str(kk)) else kk] = vv
            self.lazy_params[nm] = d
            sc[nm] = d
        self.alias_restore = {'d': sc.get('d'), 'u': sc.get('u')}
        k = sc['k']
        # loop op maps
        loops = {}
        for li in range(4):
            try:
                loops[li] = json.load(open(f'{BASE}/work/l2/{KEY}_loop{li}_ops.json'))
            except FileNotFoundError:
                pass
        pc = startpc
        D = loopsel
        self.steps = 0
        halt = None
        try:
            while self.steps < MAXSTEPS:
                self.steps += 1
                if D == 239 or D == 0:
                    loop, opvar, opcode_stream = 0, 'rt', self.Kn
                elif D == 33:
                    loop, opvar, opcode_stream = 1, 'T', self.an
                elif D == 55:
                    loop, opvar, opcode_stream = 2, 'T', self.zn
                elif D == 172:
                    loop, opvar, opcode_stream = 3, 'Y', self.zn
                else:
                    loop, opvar, opcode_stream = 0, 'rt', self.Kn
                mp = loops.get(loop)
                if mp is None:
                    halt = f'no op map for loop {loop} (D={D})'; break
                op = self.Kn.get(pc) if loop == 0 else opcode_stream.get(pc)
                if op is None:
                    halt = f'pc={pc} opcode nil (loop {loop})'; break
                op = int(op)
                nodes = mp.get('nodes', {}).get(str(op))
                if nodes is None:
                    halt = f'pc={pc} op={op} has no AST nodes (loop {loop})'; break
                self.visits[pc] = self.visits.get(pc, 0) + 1
                if self.visits[pc] > 3000:
                    halt = f'junk-cycle pc={pc}'; break
                sc['Z'] = pc
                sc[opvar] = op
                sc['rt'] = op if loop == 0 else sc.get('rt')
                # apply pc-shadowing locals for this op's range
                for nm2, lo2, hi2 in mp.get('shadows', []):
                    if lo2 <= op <= hi2:
                        sc[nm2] = pc
                    else:
                        sc[nm2] = self.alias_restore.get(nm2, sc.get(nm2))
                self.trace.append((pc, loop, op))
                if hasattr(self, 'winlog'):
                    self.winlog.append((self.steps, pc, op,
                                        self.Kn.get(pc), self.an.get(pc), self.zn.get(pc),
                                        self.Sn.get(pc), self.offsets.get(self.Kn.get(pc))))
                try:
                    ev.exec_block(nodes, sc)
                except BreakEx:
                    # loop switch (op7): D already updated in scope; pc set by op
                    nD = sc.get('D')
                    if nD != D:
                        D = nD
                    pc = sc['Z']
                    continue
                except ReturnEx:
                    halt = f'return at pc={pc} (loop {loop})'
                    break
                newZ = sc['Z']
                if newZ is None:
                    halt = f'Z set to None at pc={pc} op={op} (loop {loop})'
                    break
                pc = newZ + 1
        except Exception as e:
            halt = f'error: {e} at pc={pc} op={op} (loop {loop})'
        self.halt = halt
        self.pc = pc
        self.D = D
        return halt

    def run_closure(self, pclos, *args):
        raise NotImplementedError('proto closures not wired yet')


if __name__ == '__main__':
    sim = Sim()
    sim.build()
    # 2153b constants
    loopsel, startpc, regcnt = 239, 13139, 196
    if KEY == 'v151_2153b':
        pass
    halt = sim.run(loopsel, startpc, regcnt)
    print(f'steps={sim.steps} pc={sim.pc} D={sim.D} halt={halt}')
    from collections import Counter
    opc = Counter(t[2] for t in sim.trace)
    print('opcode histogram:', dict(sorted(opc.items())))
    loopc = Counter(t[1] for t in sim.trace)
    print('loop usage:', dict(loopc))
    print('sim output lines:', len(sim.output))
    for s in sim.output[:20]: print('  OUT:', s[:100])
    if LOGF:
        with open(LOGF, 'w') as f:
            for t2 in sim.trace:
                f.write(f'{t2[0]} L{t2[1]} op{t2[2]}\n')
        print('trace written', LOGF)
    if DUMPF:
        json.dump({'k': {kk: repr(vv) for kk, vv in sim.sc['k'].items()},
                   'G': sim.sc['G'], 'O': sim.sc['O'], 'o': sim.sc['o'], 'w': sim.sc['w'],
                   'pc': sim.pc, 'D': sim.D, 'halt': halt,
                   'blob': sim.blob.b.hex()[:2000] + '...',
                   'output': sim.output},
                  open(DUMPF, 'w'))
        print('state written', DUMPF)
