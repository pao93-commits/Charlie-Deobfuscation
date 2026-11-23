#!/usr/bin/env python3
"""l2_sim99.py (v3) -- v151_99ba87 payload-VM simulator with REENTRANT proto
instances (the wall-break).

v2 matched the native oracle for 1768 steps then died calling the stubbed
`materialized-closure#117`.  Session-24 ground truth (slot38 VMCALL hook in
make_payload99_runner.py --ftrace) proved:

  * every op75 `v[c](nil,nil,L)` factory call triggers a LIVE slot38 call:
    __VM(U, nil, c, s, h, m, t15, 49, X, A, G, N, nil, v, k, O) where
    c = register count, s = start pc, h/X/G/N = the proto's raw opcode and
    operand streams, A/v/O/m = fresh {0=ref} decoder wrappers over those
    streams, k = the SHARED header table.
  * slot38 returns the middle closure; the factory calls it and returns the
    inner closure = the materialized payload closure (its 4 dispatch loops
    are the SAME instrumented code, so nested steps appear in the native PT
    trace with a global step counter).
  * the root VM's dumped streams match the session-19 dispatch.json
    exactly (0 diffs over 52k values), so the per-proto dumps are
    authoritative initial stream state (self-modifying afterwards).
  * L0 op17 = table.move({...}, 1, X[c], N[c], a): the vm38 CALL convention
    copies the caller's arguments (varargs) into the callee's registers.
    The simulator therefore binds `...` as a LIST (the evaluator's table
    constructor expands lists for `{...}` items).

v3 binds op75's decoded `function` values to REAL per-proto VM instances
(streams from work/l2/99ba87_protos.json, wrappers as ref-pinned
ReplayWrappers, upvalue cells from the WR `t:` descriptor rows) and runs
op48/op91/op34 calls of those instances through a REENTRANT dispatch loop
sharing the global step counter and the native PT oracle.
"""
import json, os, re, struct, sys, binascii

sys.path.insert(0, '/home/z/my-project/Charlie-Deobfuscation/scripts')
from luau_eval import (Evaluator, Env, LuauTable, PyFn, Sym, ProtoClosure,
                       BreakEx, ReturnEx, truthy, index_get, index_set,
                       band, bxor, lshift, rshift)

BASE = '/home/z/my-project/Charlie-Deobfuscation'
KEY = 'v151_99ba87'
M32 = 0xFFFFFFFF


def collect_decls(nodes):
    """Names declared via AstStatLocal anywhere in a handler's statement tree.
    Branch-local declarations shadow the interpreter's locals and die at the
    branch end; the sim must not merge their writes back into the shared
    interpreter scope."""
    out = set()
    stack = list(nodes)
    while stack:
        st = stack.pop()
        if not isinstance(st, dict):
            continue
        if st.get('type') == 'AstStatLocal':
            for v in st.get('vars', []) or []:
                if isinstance(v, dict) and v.get('name'):
                    out.add(v['name'])
        if st.get('type') == 'AstStatLocalFunction':
            nm = st.get('name')
            if isinstance(nm, dict):
                out.add(nm.get('name'))
        if st.get('type') == 'AstStatFor':
            for v in st.get('vars', []) or []:
                if isinstance(v, dict) and v.get('name'):
                    out.add(v['name'])
        if st.get('type') == 'AstStatForIn':
            for v in st.get('vars', []) or []:
                if isinstance(v, dict) and v.get('name'):
                    out.add(v['name'])
        for k2 in ('body', 'elseBody'):
            b = st.get(k2)
            if isinstance(b, dict):
                stack.extend(b.get('body', []) or [])
            elif isinstance(b, list):
                stack.extend(b)
    return out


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
        if p >= len(self.b):
            self.b.extend(bytes(p + 1 - len(self.b)))
        self.b[p] = int(v) & 0xFF

    def w32(self, p, v):
        p = int(p)
        if p + 4 > len(self.b):
            self.b.extend(bytes(p + 4 - len(self.b)))
        self.b[p:p + 4] = struct.pack('<I', int(v) & M32)

    def len(self):
        return len(self.b)


def load_streams():
    d = json.load(open(f'{BASE}/work/l2/{KEY}_dispatch.json'))
    t = d['tables']
    def nums(gid):
        out = {}
        for kk, vv in t.get(gid, {}).get('entries', {}).items():
            if '.n' in kk:
                try:
                    out[int(kk.split('.n')[1])] = int(vv)
                except Exception:
                    pass
        return out
    h = nums('t197')      # opcodes loops 0-2
    X = nums('t199')      # opcodes loop 3
    N = nums('t202')
    G = nums('t204')
    offsets = nums('t193')
    blob = None
    for kk, vv in t.get('THDR', {}).get('entries', {}).items():
        if kk.endswith('.n5') and str(vv).startswith('buf'):
            blob = PyBuf(binascii.unhexlify(str(vv)[3:]))
    return h, X, N, G, offsets, blob


def load_machine_ast():
    a = json.load(open(f'{BASE}/work/l2/{KEY}_chunk_ast.json'))
    tbl = a['root']['body'][0]['list'][0]['func']['func']['expr']['args'][0]
    items = []
    for it in tbl['items']:
        k = it.get('key')
        if k is None:
            items.append(('<arr>', it.get('value')))
            continue
        kt = k.get('type')
        if kt == 'AstExprConstantNumber':
            key = int(k.get('value'))
        elif kt == 'AstExprConstantString':
            key = k.get('value')
        else:
            key = ('?', kt)
        items.append((key, it.get('value')))
    return items


def load_protos(path=None):
    path = path or f'{BASE}/work/l2/99ba87_protos.json'
    d = json.load(open(path))
    return d['calls'], d.get('factories', [])


def dump_dict(vals):
    """CSV dump values -> {index: value} dict (1-based)."""
    out = {}
    for i, v in enumerate(vals, 1):
        if v in ('?', ''):
            continue
        try:
            f = float(v)
            out[i] = int(f) if f.is_integer() else f
        except Exception:
            out[i] = v
    return out


def load_wr_capture(path):
    """Parse the runner's WR rows: ordered native wrapper-decoder reads.
    Row: WR <seq> step=<step> ref=<addr> i=<idx> -> <n:NUM | s:LEN:h:HEX |
    t:COUNT:h:CSV | type>"""
    import re as _re
    rows = []
    pat = _re.compile(
        r'WR (\d+) step=(\d+) ref=(table: 0x[0-9a-f]+) i=(-?\d+) -> (.*)$')
    with open(path, encoding='latin1') as fh:
        for line in fh:
            if line.startswith('\x00'):
                line = line[1:]
            line = line.rstrip('\n')
            m = pat.match(line)
            if not m:
                continue
            seq, step, ref, idx, val = (int(m.group(1)), int(m.group(2)),
                                        m.group(3), int(m.group(4)), m.group(5))
            if _re.match(r'^-?\d+(\.\d+)?([eE][+-]?\d+)?$', val):
                value = float(val)
                if value.is_integer() and abs(value) < 2 ** 53:
                    value = int(value)
            elif val.startswith('s:'):
                parts = val[2:].split(':', 2)
                ln = int(parts[0])
                assert parts[1] == 'h', f'bad WR string format {val[:40]}'
                hexs = parts[2]
                value = bytes.fromhex(hexs).decode('latin1')
                assert len(value) == ln, \
                    f'WR string length mismatch seq={seq}: {len(value)} != {ln}'
            elif val.startswith('t:'):
                # t:<count>:h:<csv> -- upvalue descriptor arrays and other
                # raw tables (numeric entries)
                parts = val[2:].split(':', 2)
                assert parts[1] == 'h', f'bad WR table format {val[:40]}'
                value = LuauTable()
                if parts[2]:
                    for ti, tv in enumerate(parts[2].split(','), 1):
                        if tv in ('', '?'):
                            continue
                        try:
                            fv = float(tv)
                            value.h[ti] = int(fv) if fv.is_integer() else fv
                        except Exception:
                            value.h[ti] = tv
            elif val.startswith('b:'):
                # b:1 / b:0 -- the decoder returned a real boolean
                value = (val == 'b:1')
            elif val in ('function', 'table', 'nil', 'boolean'):
                if val == 'function':
                    # placeholder; Sim99 binds real per-proto factories later
                    def _factory(*a, _seq=seq):
                        return [Sym('materialized-closure#%d' % _seq)]
                    value = PyFn(_factory, 'proto-factory#%d' % seq)
                elif val == 'table':
                    value = LuauTable()
                else:
                    value = Sym('decoded-' + val)
            else:
                value = ('?', val)
            rows.append({'seq': seq, 'step': step, 'ref': ref,
                         'idx': idx, 'value': value})
    return rows


class ReplayWrapper:
    """Stands in for a native {0=ref} wrapper table. Reads replay the
    captured native decoder outputs, matched by (step, idx) with the
    wrapper<->native-ref mapping auto-learned on unambiguous reads
    (cross-wrapper elimination; optional ref-prefix pin for per-proto
    wrappers).  The native decoder MEMOIZES decoded values into the wrapper
    table itself (rawset F[D]=t), so once an index is decoded its value is
    permanent -- the sim keeps the same per-(wrapper, index) cache."""
    __slots__ = ('name', 'state', 'learned_ref', 'want_ref', 'cache')

    def __init__(self, name, state, want_ref=None):
        self.name = name
        self.state = state
        self.learned_ref = None
        self.want_ref = want_ref
        self.cache = {}
        state.setdefault('wrappers', []).append(self)

    def read(self, idx):
        key = int(idx)
        if key in self.cache:
            return self.cache[key]
        st = self.state
        step = st['step']
        others = [w.learned_ref for w in st.get('wrappers', [])
                  if w is not self and w.learned_ref]
        cand = [r for r in st['rows']
                if r['step'] == step and r['idx'] == key
                and r['ref'] not in others
                and (self.learned_ref is None or r['ref'] == self.learned_ref)]
        if self.want_ref is not None and self.learned_ref is None:
            pinned = [r for r in cand
                      if r['ref'].split('0x', 1)[-1].startswith(self.want_ref)]
            if pinned:
                cand = pinned
        if not cand:
            avail = [r for r in st['rows'] if r['step'] == step]
            raise RuntimeError(
                f'wrapper {self.name}: no native read at step={step} i={idx} '
                f'(native reads at this step: '
                f'{[(r["ref"][-6:], r["idx"]) for r in avail]})')
        if len(cand) > 1 and self.learned_ref is None:
            pinned = None
            if self.want_ref is not None:
                pinned = [r for r in cand
                          if r['ref'].split('0x', 1)[-1].startswith(self.want_ref)]
            if pinned and len(pinned) == 1:
                cand = pinned
            else:
                raise RuntimeError(
                    f'wrapper {self.name}: ambiguous read at step={step} i={idx} '
                    f'({len(cand)} candidates)')
        r = cand[0]
        if self.learned_ref is None:
            self.learned_ref = r['ref']
            print(f'[wrap] {self.name} -> native ref ...{r["ref"][-6:]}'
                  f' (seq {r["seq"]})')
        st['cursor'] = max(st['cursor'], r['seq'])
        self.cache[key] = r['value']
        return r['value']


class Sim99:
    MODE_LOOP = {49: (0, 'UE', 'h'), 146: (1, 's', 'h'),
                 14: (2, 's', 'h'), 117: (3, 'T', 'X')}

    def __init__(self, wrpath, diffpath, maxsteps, protopath=None):
        self.maxsteps = maxsteps
        self.wr_state = {'rows': load_wr_capture(wrpath), 'step': 0, 'cursor': 0}
        print(f'wr capture: {len(self.wr_state["rows"])} native reads loaded')
        self.calls, _ = load_protos(protopath)
        print(f'protos loaded: {len(self.calls)} slot38 calls '
              f'(root + {len(self.calls) - 1} factories)')
        self.h_s, self.X_s, self.N_s, self.G_s, self.offsets, self.blob = load_streams()
        items = load_machine_ast()
        self.ev = Evaluator(None)
        env = self.ev.env if hasattr(self.ev, 'env') else Env(None)
        self.env = env
        self.steps = 0
        self.mism = 0
        self.trace = []
        self.halt = None
        self.depth = 0
        self.decl_cache = {}
        self.build_env_libs()
        self.build_scope(items)
        self.bind_factories()
        self.load_oracle(diffpath)
        self.loops = {}
        for li in range(4):
            self.loops[li] = json.load(
                open(f'{BASE}/work/l2/{KEY}_loop%d_ops.json' % li))

    # ---- environment libraries -------------------------------------------
    def build_env_libs(self):
        ev, env = self.ev, self.env

        def b_move(a1, f, e2, t22, a2=None):
            f, e2, t22 = int(f), int(e2), int(t22)
            d = a2 if a2 is not None else a1
            i = 0
            while f + i <= e2:
                d.h[int(t22) + i] = a1.h.get(int(f) + i)
                i += 1
            return d

        def b_unpack(t2, i=1, j=None):
            i = int(i if i is not None else 1)
            out = []
            n = i
            while True:
                v = t2.h.get(n)
                if v is None and (j is None or n > int(j)):
                    break
                if j is not None and n > int(j):
                    break
                out.append(v)
                if j is None and v is None:
                    break
                n += 1
            return out

        def b_pack(*args):
            t2 = LuauTable()
            for i, vv in enumerate(args):
                t2.h[i + 1] = vv
            t2.h['n'] = len(args)
            return t2

        def table_create(n=None, v=None):
            t2 = LuauTable()
            if isinstance(n, (int, float)) and n and n > 0:
                t2.h['n'] = int(n)
            return t2

        def b_next(t2, k2=None):
            # real `next`: iterate the hash part in a stable order
            if not isinstance(t2, LuauTable):
                return [None, None]
            ks = sorted([x for x in t2.h if x is not None],
                        key=lambda x: (0, x) if isinstance(x, (int, float))
                        else (1, str(x)))
            if k2 is None:
                idx = 0
            else:
                try:
                    idx = ks.index(k2) + 1
                except ValueError:
                    return [None, None]
            if idx >= len(ks):
                return [None, None]
            return [ks[idx], t2.h[ks[idx]]]

        lib_table = LuauTable()
        for nm, f in [('create', table_create), ('move', b_move), ('pack', b_pack),
                      ('unpack', b_unpack), ('clear', lambda t: t.h.clear()),
                      ('insert', lambda t, p, v=None: t.h.__setitem__(int(p) if p else len(t.h) + 1, v if v is not None else p)),
                      ('concat', lambda t, s=',': ','.join(str(t.h.get(i)) for i in range(1, (t.h.get('n') or 0) + 1))),
                      ('getn', lambda t: t.h.get('n') or 0)]:
            lib_table.h[nm] = PyFn(f, 'table.' + nm)
        lib_buffer = LuauTable()
        for nm, f in [('readu8', lambda b, p: b.u8(int(p))), ('readu32', lambda b, p: b.u32(int(p))),
                      ('writeu8', lambda b, p, v: b.w8(int(p), v)), ('writeu32', lambda b, p, v: b.w32(int(p), v)),
                      ('len', lambda b: b.len()), ('create', lambda n: PyBuf(bytes(int(n)))),
                      ('fromstring', lambda s: PyBuf(str(s).encode('latin1'))),
                      ('tostring', lambda b, i=1, j=None: bytes(b.b[int(i) - 1:(int(j) if j else len(b.b))]).decode('latin1')),
                      ('fill', lambda b, v, i=1, j=None: b.b.__setitem__(slice(int(i) - 1, int(j) if j else len(b.b)), bytes([int(v) & 0xFF]) * ((int(j) if j else len(b.b)) - int(i) + 1))),
                      ('copy', lambda src, dst, ds, ss, se: dst.b.__setitem__(slice(int(ds) - 1, int(ds) - 1 + (int(se) - int(ss) + 1)), src.b[int(ss) - 1:int(se)])),
                      ('readi8', lambda b, p: struct.unpack('<b', b.b[int(p):int(p) + 1])[0]),
                      ('readi16', lambda b, p: struct.unpack('<h', b.b[int(p):int(p) + 2])[0]),
                      ('readi32', lambda b, p: struct.unpack('<i', b.b[int(p):int(p) + 4])[0]),
                      ('readu16', lambda b, p: struct.unpack('<H', b.b[int(p):int(p) + 2])[0]),
                      ('readf32', lambda b, p: struct.unpack('<f', b.b[int(p):int(p) + 4])[0]),
                      ('readf64', lambda b, p: struct.unpack('<d', b.b[int(p):int(p) + 8])[0]),
                      ('writei8', lambda b, p, v: b.b.__setitem__(int(p), struct.pack('<b', int(v)))),
                      ('writei16', lambda b, p, v: b.b.__setitem__(slice(int(p), int(p) + 2), struct.pack('<h', int(v)))),
                      ('writei32', lambda b, p, v: b.b.__setitem__(slice(int(p), int(p) + 4), struct.pack('<i', int(v)))),
                      ('writeu16', lambda b, p, v: b.b.__setitem__(slice(int(p), int(p) + 2), struct.pack('<H', int(v)) & 0xFFFF)),
                      ('writef32', lambda b, p, v: b.b.__setitem__(slice(int(p), int(p) + 4), struct.pack('<f', float(v)))),
                      ('writef64', lambda b, p, v: b.b.__setitem__(slice(int(p), int(p) + 8), struct.pack('<d', float(v)))),
                      ('readstring', lambda b, i, j: bytes(b.b[int(i) - 1:int(j)]).decode('latin1')),
                      ('writestring', lambda b, p, s: b.b.__setitem__(slice(int(p) - 1, int(p) - 1 + len(str(s))), str(s).encode('latin1')))]:
            lib_buffer.h[nm] = PyFn(f, 'buffer.' + nm)
        lib_string = LuauTable()
        for nm, f in [('sub', lambda s, i, j=None: str(s)[int(i) - 1:(int(j) if j else len(str(s)))]),
                      ('byte', lambda s, i=1: ord(str(s)[int(i) - 1])),
                      ('char', lambda *a: ''.join(chr(int(x) & 0xFF) for x in a)),
                      ('rep', lambda s, n: str(s) * int(n)),
                      ('len', lambda s: len(str(s))),
                      ('format', lambda f2, *a: f2.replace('%d', str(a[0]) if a else '') if a else f2),
                      ('find', lambda s, p: None), ('gmatch', lambda s, p: []),
                      ('match', lambda s, p: None), ('gsub', lambda s, p, r: [str(s), 0]),
                      ('unpack', b_unpack), ('upper', lambda s: str(s).upper()),
                      ('lower', lambda s: str(s).lower()), ('reverse', lambda s: str(s)[::-1])]:
            lib_string.h[nm] = PyFn(f, 'string.' + nm)
        lib_coro = LuauTable()
        lib_coro.h['wrap'] = PyFn(lambda f: PyFn(lambda *a: [], 'coro-wrap'), 'coroutine.wrap')
        lib_coro.h['yield'] = PyFn(lambda *a: [], 'coroutine.yield')
        lib_coro.h['close'] = PyFn(lambda t: None, 'coroutine.close')
        lib_coro.h['create'] = PyFn(lambda f: PyFn(lambda *a: [], 'coro-main'), 'coroutine.create')
        lib_coro.h['resume'] = PyFn(lambda t, *a: [True], 'coroutine.resume')
        lib_coro.h['status'] = PyFn(lambda t: 'suspended', 'coroutine.status')
        lib_coro.h['running'] = PyFn(lambda *a: ['main'], 'coroutine.running')
        lib_coro.h['isyieldable'] = PyFn(lambda: False, 'coroutine.isyieldable')
        lib_math = LuauTable()
        for nm, f in [('floor', lambda x: float(int(x // 1))), ('ceil', lambda x: float(-((-x) // 1))),
                      ('abs', abs), ('sqrt', lambda x: x ** 0.5), ('max', max), ('min', min),
                      ('huge', float('inf')), ('pi', 3.141592653589793),
                      ('fmod', lambda a, b: a - int(a / b) * b), ('random', lambda a=None, b=None: 0.5)]:
            lib_math.h[nm] = f if not callable(f) else PyFn(f, 'math.' + nm)
        # log-only task stub (mirrors the runner's: payload calls task.cancel
        # at step 330 in the canonical env; the stub keeps the VM alive)
        task_stub = LuauTable()
        task_stub.mt = LuauTable()
        task_stub.mt.h['__index'] = PyFn(
            lambda t, k2: PyFn(lambda *a2: None, 'task.' + str(k2)), 'task-index')
        task_stub.h['cancel'] = PyFn(lambda *a2: None, 'task.cancel')
        task_stub.h['defer'] = PyFn(lambda *a2: 0, 'task.defer')
        task_stub.h['spawn'] = PyFn(lambda *a2: None, 'task.spawn')
        task_stub.h['wait'] = PyFn(lambda *a2: 0, 'task.wait')
        task_stub.h['delay'] = PyFn(lambda *a2: 0, 'task.delay')
        env.set_lib('table', lib_table)
        env.set_lib('buffer', lib_buffer)
        env.set_lib('string', lib_string)
        env.set_lib('bit32', ev.bit32_table())
        env.set_lib('coroutine', lib_coro)
        env.set_lib('math', lib_math)
        env.h['task'] = task_stub
        # debug-library stub (payload asserts debug availability on Luau)
        debug_stub = LuauTable()
        debug_stub.h['info'] = PyFn(
            lambda lvl, what=None: ['?', '?', '?'][: (len(str(what or '')) and 3) or 1],
            'debug.info')
        debug_stub.h['traceback'] = PyFn(lambda msg=None: str(msg or ''), 'debug.traceback')
        debug_stub.h['getinfo'] = PyFn(lambda f, what=None: {}, 'debug.getinfo')
        env.h['debug'] = debug_stub
        self.task_stub = task_stub

        def dt_stub(nm):
            def ctor(*a):
                t2 = LuauTable()
                for i, vv in enumerate(a):
                    t2.h[i + 1] = vv
                t2.h['__dt'] = nm
                return t2
            return PyFn(ctor, nm)

        lib_dt = LuauTable()
        for nm in ('Vector2', 'Vector3', 'Color3', 'UDim', 'UDim2', 'Rect', 'vector'):
            sub = LuauTable()
            sub.h['new'] = dt_stub(nm)
            sub.h['create'] = dt_stub(nm)
            lib_dt.h[nm] = sub

        # the runner's global prelude (the payload reads these via T[A[c]]):
        # Instance/game stubs + the datatype constructors as GLOBALS.
        # The runner's Instance stub: setmetatable({}, {__index -> fn -> nil})
        def mt_stub():
            t2 = LuauTable()
            t2.mt = LuauTable()
            t2.mt.h['__index'] = PyFn(
                lambda t, k: PyFn(lambda *a: None, 'stub-index'), 'stub-mt')
            return t2
        env.h['Instance'] = mt_stub()
        env.h['game'] = mt_stub()
        for nm in ('Vector2', 'Vector3', 'Color3', 'UDim', 'UDim2', 'Rect'):
            env.h[nm] = lib_dt.h[nm]

        def glob_idx(name):
            for libname, lib in (('table', lib_table), ('buffer', lib_buffer),
                                 ('string', lib_string), ('bit32', None),
                                 ('coroutine', lib_coro), ('math', lib_math)):
                if name == libname:
                    return lib if lib is not None else ev.bit32_table()
            if name in ('Vector2', 'Vector3', 'Color3', 'UDim', 'UDim2', 'Rect', 'vector'):
                return lib_dt.h[name]
            if name == 'task':
                tk = LuauTable()
                for nm2 in ('cancel', 'defer', 'spawn', 'wait', 'delay'):
                    tk.h[nm2] = PyFn(lambda *a, _n=nm2: (None) if _n not in ('wait', 'defer', 'delay') else 0, 'task.' + nm2)
                return tk
            if name == 'Instance':
                ik = LuauTable()
                ik.h['new'] = PyFn(lambda *a: LuauTable(), 'Instance.new')
                return ik
            if name == 'game':
                gk = LuauTable()
                gk.mt = LuauTable()
                gk.mt.h['__index'] = PyFn(lambda t, k2: LuauTable(), 'game-index')
                return gk
            v = env.h.get(name)
            if v is not None:
                return v
            return Sym('global:' + str(name))

        self.glob_idx = glob_idx
        self.b_move = b_move
        self.b_unpack = b_unpack
        self.b_pack = b_pack
        self.table_create = table_create
        self.b_next = b_next

    # ---- machine table + root scope --------------------------------------
    def build_scope(self, items):
        ev, env, glob_idx = self.ev, self.env, self.glob_idx
        U = LuauTable()
        self.U = U
        closures = {}
        for key, val in items:
            if isinstance(key, int):
                if not isinstance(val, dict):
                    continue
                vt = val.get('type')
                if vt == 'AstExprFunction':
                    U.h[key] = Sym('closure:%d' % key)
                    closures[key] = val
                elif vt == 'AstExprIndexName':
                    e = val.get('expr', {})
                    en = e.get('global') or e.get('name')
                    idx = val.get('index')
                    g = glob_idx(en) if en else None
                    mv = index_get(g, idx, ev) if g is not None else None
                    U.h[key] = mv if mv is not None else Sym('slot:%s.%s' % (en, idx))
                elif vt == 'AstExprGlobal':
                    U.h[key] = glob_idx(val.get('global') or val.get('name'))
                elif vt == 'AstExprGroup':
                    inner = val.get('expr')
                    U.h[key] = ev.eval(inner, {}) if inner is not None else None
            elif isinstance(key, str):
                if not isinstance(val, dict):
                    continue
                vt = val.get('type')
                if vt == 'AstExprFunction':
                    U.h[key] = Sym('closure:' + key)
                    closures[key] = val
                elif vt == 'AstExprTable':
                    t2 = LuauTable()
                    for it2 in val.get('items', []):
                        k2 = it2.get('key')
                        v2 = it2.get('value')
                        if isinstance(v2, dict) and v2.get('type') == 'AstExprConstantNumber':
                            kk2 = int(k2.get('value')) if isinstance(k2, dict) and k2.get('type') == 'AstExprConstantNumber' else len(t2.h) + 1
                            t2.h[kk2] = v2.get('value')
                    U.h[key] = t2

        a_reg = LuauTable()
        k_hdr = LuauTable()
        k_hdr.h[4] = self.offsets
        lazy = LuauTable()
        lazy.h[5] = Sym('lazy-protos')
        k_hdr.h[5] = lazy
        k_hdr.h[6] = False
        k_hdr.h[7] = self.blob
        self.k_hdr = k_hdr

        sc = {
            'a': a_reg, 'c': 1, 'K': 49,
            'h': self.h_s, 'X': self.X_s, 'G': self.G_s, 'N': self.N_s,
            'A': ReplayWrapper('A', self.wr_state), 'O': ReplayWrapper('O', self.wr_state),
            'v': ReplayWrapper('v', self.wr_state), 'm': ReplayWrapper('m', self.wr_state),
            'k': k_hdr, 'U': U, 'H': U,
            'task': self.task_stub,
            'S': band, 'F': rshift, 'J': lshift, 'D': bxor,
            'z': self.table_create, 'M': self.b_pack, 'E': self.b_unpack, 't': self.b_move,
            'l': lambda b, p: b.u8(int(p)), 'n': lambda b, p, v2: b.w32(int(p), v2),
            'x': lambda b, p: b.u32(int(p)), 'u': lambda b, p, v2: b.w8(int(p), v2),
            'o': PyFn(lambda f, e2=None: None, 'setfenv'),
            'L': PyFn(lambda f: PyFn(lambda *a2: [], 'coro'), 'coroutine.wrap'),
            'W': PyFn(self.b_next, 'next'),
            'r': Sym('U.ES'),
            'Z': PyFn(lambda i, *a2: list(a2[int(i) - 1:]) if not isinstance(i, str) else list(a2), 'select'),
            'f': 49,
            'y': 623362456, 'e': 1214077504, 'B': 1492159306, 'j': 557501614,
            'w': None, 'Q': None, 'i': None, 'd': None, 'g': None, 'V': None,
            'I': None, 'q': None, 'R': None, 'Y': None, 'C': None, 'p': None,
            '_': None, 'b': None, 'P': None,
            '...': (),
            'T': env,
            'select': PyFn(lambda i, *a2: list(a2[int(i) - 1:]), 'select'),
            'typeof': PyFn(lambda v: type(v).__name__, 'typeof'),
            'tonumber': PyFn(lambda x: float(x) if isinstance(x, (int, float)) else None, 'tonumber'),
            'tostring': PyFn(lambda x: str(x), 'tostring'),
            'pcall': PyFn(lambda f, *a2: [True], 'pcall'),
            'error': PyFn(lambda *a2: (_ for _ in ()).throw(RuntimeError(str(a2[0])[:80])), 'error'),
        }
        self.sc = sc

        # closure caller: execute a machine-table closure AST with the machine scope
        def call_closure(num, fnode, args):
            pnames = [x.get('local', {}).get('name') or x.get('name') for x in (fnode.get('args') or [])]
            csc = dict(sc)
            csc['...'] = list(args[len(pnames):])
            for i2, nm in enumerate(pnames):
                csc[nm] = args[i2] if i2 < len(args) else None
            try:
                ev.exec_block(fnode.get('body', {}).get('body', []), csc)
                return []
            except ReturnEx as rx:
                return rx.vals

        for num, fnode in closures.items():
            nm = str(num)

            def mk(num=num, fnode=fnode):
                def fn(*args):
                    return call_closure(num, fnode, args)
                return PyFn(fn, 'closure%d' % num if isinstance(num, int) else 'closure_' + nm)

            U.h[num] = mk()
        sc['r'] = U.h.get('ES', Sym('U.ES'))

    # ---- op75 factory binding --------------------------------------------
    def bind_factories(self):
        """Bind each WR `function` row (in native seq order) to a real
        per-proto factory: row k (0-based) -> calls[k+1] (calls[0] = root)."""
        k = 0
        for row in self.wr_state['rows']:
            if isinstance(row['value'], PyFn) and \
                    row['value'].name.startswith('proto-factory#'):
                if k + 1 >= len(self.calls):
                    raise RuntimeError('more function rows than protos')
                row['value'] = self.make_factory(k)
                k += 1
        print(f'factories bound: {k} (protos 2..{k + 1})')

    def make_factory(self, k):
        proto_def = self.calls[k + 1]
        calln = proto_def['calln']

        def factory(*args):
            return self.materialize(proto_def, args)

        return PyFn(factory, 'factory->call%d' % calln)

    def materialize(self, proto_def, args):
        calln = proto_def['calln']
        L = args[2] if len(args) > 2 else None
        st = proto_def['streams']
        sc = dict(self.sc)
        sc['h'] = dump_dict(st['a5']['vals'])
        sc['X'] = dump_dict(st['a9']['vals'])
        sc['G'] = dump_dict(st['a11']['vals'])
        sc['N'] = dump_dict(st['a12']['vals'])
        sc['m'] = ReplayWrapper('m<p%d>' % calln, self.wr_state,
                                want_ref=st['a6'].get('wrap_ref'))
        sc['A'] = ReplayWrapper('A<p%d>' % calln, self.wr_state,
                                want_ref=st['a10'].get('wrap_ref'))
        sc['v'] = ReplayWrapper('v<p%d>' % calln, self.wr_state,
                                want_ref=st['a14'].get('wrap_ref'))
        sc['O'] = ReplayWrapper('O<p%d>' % calln, self.wr_state,
                                want_ref=st['a16'].get('wrap_ref'))
        sc['a'] = LuauTable()
        sc['c'] = int(float(proto_def['args'][3]))
        sc['K'] = 49
        sc['f'] = 49
        sc['H'] = L if L is not None else self.U
        sc['...'] = ()
        sc['T'] = self.env
        name = 'proto%d(s=%s)' % (calln, proto_def['args'][3])
        print(f'[proto] materialized {name} '
              f'H={"L-cells" if L is not None else "U"} '
              f'hlen={len(sc["h"])}')
        # NOTE: `sc` = the instance TEMPLATE. Each CALL of this closure must
        # get a FRESH vm state (fresh registers a, pc=s, mode=49) while the
        # streams, wrappers, k header and upvalue cells stay shared (they are
        # the closure's upvalues, mutated in place across calls).
        sc['__start_pc'] = sc['c']
        return ProtoClosure({'template': sc, 'name': name, 'calln': calln}, self)

    # ---- native oracle ----------------------------------------------------
    def load_oracle(self, diffpath):
        self.oracle = None
        if not diffpath:
            return
        import gzip
        op = gzip.open if diffpath.endswith('.gz') else open
        with op(diffpath, 'rt') as f2:
            oracle = []
            for line in f2:
                if line.startswith('\0PT ') or line.startswith('PT '):
                    parts = line.strip().lstrip('\0').split(' ')
                    row = (parts[2], int(parts[3]), int(parts[4]),
                           parts[5], parts[6], parts[7])
                    if len(parts) >= 10:
                        # 9-column format: + G/N/X at pc+1 (double-write ops)
                        row = row + (parts[8], parts[9], parts[10])
                    oracle.append(row)
        self.oracle = oracle
        print(f'oracle rows: {len(oracle)} '
              f'({"9-col" if oracle and len(oracle[0]) == 9 else "6-col"})')

    # ---- reentrant dispatch ------------------------------------------------
    def run_closure(self, closure, *args):
        inst = closure.proto
        # fresh vm state per call (the closure's code re-initializes its
        # locals); streams/wrappers/k/H stay shared via the template copy
        sc = dict(inst['template'])
        sc['a'] = LuauTable()
        sc['c'] = inst['template'].get('__start_pc', 1)
        sc['K'] = 49
        sc['f'] = 49
        self.depth += 1
        # list (not tuple): the evaluator's table constructor expands lists
        # for `{...}` items (L0 op17 moves the call args into registers)
        sc['...'] = list(args)
        vals, how = self.run_dispatch(sc, inst['name'])
        self.depth -= 1
        return vals

    def run_dispatch(self, sc, name):
        ev = self.ev
        wr_state = self.wr_state
        MODE_LOOP = self.MODE_LOOP
        while self.steps < self.maxsteps:
            mode = sc.get('K')
            if mode not in MODE_LOOP:
                return [], (f'[{name}] K={mode} matches no loop -- dispatcher '
                            f'exit at pc={sc.get("c")}')
            loop, opvar, skey = MODE_LOOP[mode]
            stream = sc.get(skey)
            pc = sc.get('c')
            if stream is None:
                return [], f'[{name}] stream {skey} missing'
            op = stream.get(pc)
            if op is None:
                return [], f'[{name}] pc={pc} opcode nil (loop {loop})'
            op = int(op)
            nodes = self.loops[loop].get('nodes', {}).get(str(op))
            if nodes is None:
                nodes = []
            self.steps += 1
            wr_state['step'] = self.steps
            sc[opvar] = op
            for nm2, lo2, hi2, sv2 in (self.loops[loop].get('shadows') or []):
                if lo2 <= op <= hi2:
                    sc[nm2] = pc if sv2 == 'c' else sc.get(sv2)
            if self.oracle is not None and self.steps <= len(self.oracle):
                o = self.oracle[self.steps - 1]

                def fmt(v):
                    return 'nil' if v is None else str(v)
                Gt, Nt, Xt = sc.get('G'), sc.get('N'), sc.get('X')
                got = ('L%d' % loop, pc, op,
                       fmt(Gt.get(pc)) if Gt is not None else 'nil',
                       fmt(Nt.get(pc)) if Nt is not None else 'nil',
                       fmt(Xt.get(pc)) if Xt is not None else 'nil')
                if len(o) == 9:
                    got = got + (
                        fmt(Gt.get(pc + 1)) if Gt is not None else 'nil',
                        fmt(Nt.get(pc + 1)) if Nt is not None else 'nil',
                        fmt(Xt.get(pc + 1)) if Xt is not None else 'nil')
                if got != o:
                    self.mism += 1
                    if self.mism <= 8:
                        print(f'MISMATCH step {self.steps} [{name}]: '
                              f'sim {got} vs native {o}')
            self.trace.append((name, loop, pc, op))
            decl = self.decl_cache.get(id(nodes))
            if decl is None:
                decl = collect_decls(nodes) if nodes else set()
                self.decl_cache[id(nodes)] = decl
            csc = dict(sc)
            ctl = None
            try:
                ev.exec_block(nodes, csc)
            except (BreakEx, ReturnEx) as ex2:
                ctl = ex2
            for nm, vv in csc.items():
                if nm not in decl and sc.get(nm) is not vv:
                    sc[nm] = vv
            if isinstance(ctl, BreakEx):
                newK = sc.get('K')
                pc2 = sc.get('c')
                if pc2 is None:
                    return [], f'[{name}] c None after break at pc={pc}'
                if newK in MODE_LOOP:
                    continue
                return [], (f'[{name}] K={newK} no loop -- dispatcher exit '
                            f'at c={pc2}')
            if isinstance(ctl, ReturnEx):
                return list(ctl.vals or []), f'[{name}] return at pc={pc}'
            newc = sc.get('c')
            if newc is None:
                return [], f'[{name}] c None at pc={pc} op={op}'
            sc['c'] = int(newc) + 1
        return [], 'maxsteps'

    # ---- main --------------------------------------------------------------
    def main(self):
        sc = self.sc
        try:
            vals, self.halt = self.run_dispatch(sc, 'root')
        except Exception as ex:
            self.halt = f'error: {ex}'
            print('last trace rows:', self.trace[-4:])
            if os.environ.get('SIM99_TB'):
                import traceback
                traceback.print_exc()
        print(f'steps={self.steps} halt={self.halt} mismatches={self.mism}')
        from collections import Counter
        print('loop usage:', dict(Counter(t2[1] for t2 in self.trace)))
        insts = Counter(t2[0] for t2 in self.trace)
        print('instances:', insts.most_common(6))
        return self.trace


def main():
    maxsteps = 2000
    diffpath = None
    wrpath = f'{BASE}/results/ptrace_99ba87/wr_capture.txt'
    protopath = None
    av = sys.argv[1:]
    if '--maxsteps' in av:
        maxsteps = int(av[av.index('--maxsteps') + 1])
    if '--diff' in av:
        diffpath = av[av.index('--diff') + 1]
    if '--wrlog' in av:
        wrpath = av[av.index('--wrlog') + 1]
    if '--protos' in av:
        protopath = av[av.index('--protos') + 1]
    sim = Sim99(wrpath, diffpath, maxsteps, protopath)
    sim.main()


if __name__ == '__main__':
    main()
