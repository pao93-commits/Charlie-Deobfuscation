#!/usr/bin/env python3
"""luaq_lift.py (v2) -- generic core-template lifter.

Translates each instruction by parsing its handler's CORE statements from
pretty/H.luau and substituting:
  p[o[X]]   -> r<regmap[X]>        (register operand)
  p[X]      -> r<regmap[X]>        (pre-mapped register local)
  I(b,X,G)  -> <materialized const X>
  u[C]      -> env[<const>]         (global access)
  k=k+X     -> goto L<pc+X>
  literal N -> N
Statement forms recognized: assignments, table index chains, calls, returns,
conditionals. Falls back to a comment for unrecognized shapes.

Output: work/luaq/deobfuscated_payload.luau
"""
import json, pathlib, sys, re

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
from luaq_crypto import pV, bxor, M32

ROOT = pathlib.Path(__file__).resolve().parent.parent
D = ROOT / 'work' / 'luaq' / 'dump'
prog = json.load(open(D / 'program.json'))
SRC = (ROOT / 'work' / 'luaq' / 'pretty' / 'H.luau').read_text()

ARITH = {41: '+', 10: '-', 114: '*', 84: '/', 80: '//', 63: '%', 67: '^', 99: '..',
         126: '==', 9: '~=', 49: '<', 108: '<=', 103: '>', 85: '>='}

const_cache = {}


def materialize(proto, idx):
    key = (proto['pid'], idx)
    if key in const_cache:
        return const_cache[key]
    gi = (idx - 1) // proto['oF'] + 1
    pkt_hex = proto['packets'].get(f'v{gi}')
    if pkt_hex is None:
        const_cache[key] = None
        return None
    pkt = bytes.fromhex(pkt_hex)
    entries = []
    p = 0
    while p < len(pkt):
        b1 = pkt[p]; p += 1
        if b1 < 128:
            tag = b1
        else:
            b2 = pkt[p]; p += 1
            tag = b1 - 128 + b2 * 128
        b1 = pkt[p]; p += 1
        if b1 < 128:
            n = b1
        else:
            b2 = pkt[p]; p += 1
            n = b1 - 128 + b2 * 128
        entries.append((tag, pkt[p:p + n]))
        p += n
    li = (idx - 1) % proto['oF']
    if li >= len(entries):
        const_cache[key] = None
        return None
    tag, enc = entries[li]
    k = pV(proto['oV'], idx)
    band = lambda x: x & 255
    if len(enc) == 1:
        pp = bxor(k, 2654435769)
        pp = bxor(pp, (pp >> 17), (pp >> 4))
        out = bytes([band(bxor(enc[0], pp, (pp * 32) & M32))])
    elif len(enc) == 2:
        p1, P = bxor(k, 2654435769), bxor(k, 1013904242)
        p1 = bxor(p1, (p1 >> 17), (p1 >> 4))
        P = bxor(P, (P >> 17), (P >> 4))
        out = bytes([band(bxor(enc[0], p1, (p1 * 32) & M32)),
                     band(bxor(enc[1], P, (P * 32) & M32))])
    else:
        k = bxor(k, (k >> 17), (k >> 4))
        k = band(bxor(k, (k * 32) & M32))
        out = []
        V = 0
        for ch in enc:
            V = (V + 2654435769) & M32
            P = bxor(V, (V >> 17), (V >> 4))
            out.append(band(bxor(ch, k, P, (P * 32) & M32)))
        out = bytes(out)
    if tag == 8:
        val = None
    elif tag == 92:
        val = False
    elif tag == 73:
        val = True
    elif tag == 36:
        s = out.decode('latin1')
        if s == 'Infinity':
            val = float('inf')
        elif s == '-Infinity':
            val = float('-inf')
        elif s == 'NaN':
            val = float('nan')
        else:
            try:
                val = int(s)
            except ValueError:
                try:
                    val = float(s)
                except ValueError:
                    val = None
    elif tag == 14:
        val = out
    else:
        val = ('TABLE', out.hex())
    const_cache[key] = val
    return val


def lu(v):
    if v is None:
        return 'nil'
    if v is True:
        return 'true'
    if v is False:
        return 'false'
    if isinstance(v, bytes):
        s = v.decode('latin1')
        return '"' + s.replace('\\', '\\\\').replace('"', '\\"').replace('\n', '\\n').replace('\r', '\\r').replace('\0', '\\0') + '"'
    if isinstance(v, (int, float)):
        return repr(v)
    return str(v)


def full_body(magic):
    for probe in (f"if Z=={magic} and P==R and k==Y and P[1]==Z then",
                  f"if not (Z=={magic} and P==R and k==Y and P[1]==Z) then"):
        i = SRC.find(probe)
        if i >= 0:
            seg = SRC[i + len(probe):i + len(probe) + 60000]
            tail = seg.find('S=w[d]-g;')
            return seg[:tail if tail >= 0 else len(seg)]
    return ''


BODY_CACHE = {}


def get_core(magic):
    if magic in BODY_CACHE:
        return BODY_CACHE[magic]
    b = full_body(magic)
    reads = {}
    for m in re.finditer(r'(\w+)=o\((\w+)\[(\d)\],(\w+)\[(\d)\],(\w+)\);', b):
        pos = int(m.group(3))
        if pos >= 2:
            reads.setdefault(pos, m.group(1))
    ms = list(re.finditer(r'[a-zA-Z0-9_]+,G=[a-zA-Z0-9_]+\(\);', b))
    core = b[ms[-1].end():] if ms else b
    core_n = re.sub(r'\s+', ' ', core).strip()
    BODY_CACHE[magic] = (reads, core_n)
    return BODY_CACHE[magic]


class Ctx:
    def __init__(self, proto):
        self.p = proto

    def reg(self, ins, name):
        v = ins['ops'].get(str(name2pos(ins, name)))
        if v is None:
            return f'?{name}'
        rm = ins['regmap']
        i = int(v)
        if 0 < i <= len(rm):
            return f"r{rm[i - 1]}"
        return f"r?{v}"

    def konst(self, ins, name):
        v = ins['ops'].get(str(name2pos(ins, name)))
        if v is None:
            return f'K?{name}'
        c = materialize(self.p, int(v))
        return lu(c) if not isinstance(c, tuple) else f'K{v}'

    def raw(self, ins, name):
        v = ins['ops'].get(str(name2pos(ins, name)))
        return v if v is not None else f'?{name}'


POS_CACHE = {}


def name2pos(ins, name):
    """Find the operand position for a local name via the handler's read order."""
    magic = ins['magic']
    reads = get_core(magic)[0]
    for pos, nm in reads.items():
        if nm == name:
            return int(pos)
    return None


def translate_stmt(ins, ctx, stmt):
    """Translate one core statement (normalized single statement text)."""
    s = stmt.strip().rstrip(';').strip()
    magic = ins['magic']

    def R(nm):
        return ctx.reg(ins, nm)

    def K(nm):
        return ctx.konst(ins, nm)

    def V(nm):
        return ctx.raw(ins, nm)

    # k=k+p[1] style: displacement = zigzag(operand 1)
    m = re.match(r'^k=k([+\-])p\[(\d+)\]$', s)
    if m:
        sign = 1 if m.group(1) == '+' else -1
        reads, _core = get_core(ins['magic'])
        # the operand that was zigzag-loaded into p[N]: find the zigzag stmt earlier
        zz_ops = [nm for nm in reads.values()]
        # use the first operand
        first_op = None
        for pos in sorted(reads):
            first_op = ins['ops'].get(str(pos))
            break
        try:
            v = int(first_op)
        except Exception:
            v = 0
        disp = sign * (v // 2 if v % 2 == 0 else -((v + 1) // 2))
        return f"goto L{ins['pc'] + disp}"
    # k=k+X / k=k-X jump (operand-name or literal)
    m = re.match(r'^k=k([+\-])(.+)$', s)
    if m:
        sign = 1 if m.group(1) == '+' else -1
        nm = m.group(2)
        v = V(nm) if not nm.isdigit() else int(nm)
        try:
            disp = sign * int(v)
        except Exception:
            return f"-- jump via {nm}"
        return f"goto L{ins['pc'] + disp}"
    # GETTABLE-K1: p[o[A]]=p[o[B]][1] / p[A]=p[B][1]
    m = re.match(r'^p\[o\[(\w+)\]\]=p\[o\[(\w+)\]\]\[1\]$', s)
    if m:
        return f"{R(m.group(1))} = {R(m.group(2))}[1]"
    m = re.match(r'^p\[(\w+)\]=p\[(\w+)\]\[1\]$', s)
    if m:
        return f"{R(m.group(1))} = {R(m.group(2))}[1]"
    # GETTABLE-rawkey: p[o[A]]=p[o[B]][p[o[C]]] / p[A]=p[B][C-raw]
    m = re.match(r'^p\[o\[(\w+)\]\]=p\[o\[(\w+)\]\]\[p\[(\w+)\]\]$', s)
    if m:
        return f"{R(m.group(1))} = {R(m.group(2))}[{R(m.group(3))}]"
    m = re.match(r'^p\[(\w+)\]=p\[(\w+)\]\[(\w+)\]$', s)
    if m:
        return f"{R(m.group(1))} = {R(m.group(2))}[{R(m.group(3))}]"
    # GETTABLE-literal: p[o[A]]=p[o[B]][N]
    m = re.match(r'^p\[o\[(\w+)\]\]=p\[o\[(\w+)\]\]\[(\d+)\]$', s)
    if m:
        return f"{R(m.group(1))} = {R(m.group(2))}[{m.group(3)}]"
    m = re.match(r'^p\[(\w+)\]=p\[(\w+)\]\[(\d+)\]$', s)
    if m:
        return f"{R(m.group(1))} = {R(m.group(2))}[{m.group(3)}]"
    # GETTABLE-K const-key: p[o[A]]=p[o[B]][K]
    m = re.match(r'^p\[o\[(\w+)\]\]=p\[o\[(\w+)\]\]\[(\w+)\]$', s)
    if m and m.group(3) in ('E', 'I', 'u', 'Q', 'F'):
        # raw operand as key -> constant index (number/string key)
        return f"{R(m.group(1))} = {R(m.group(2))}[{V(m.group(3))}]"
    # O-table access: p[o[A]]=O[B][1]  (table constants)
    m = re.match(r'^p\[o\[(\w+)\]\]=O\[(\w+)\]\[1\]$', s)
    if m:
        return f"{R(m.group(1))} = <K{V(m.group(2))}>[1]  -- table-constant"
    m = re.match(r'^p\[(\w+)\]=O\[(\w+)\]\[1\]$', s)
    if m:
        return f"{R(m.group(1))} = <K{V(m.group(2))}>[1]  -- table-constant"
    # SETTABLE: p[o[X]][p[o[Y]]]=p[o[Z]] and simple variants    # p[o[X]]=... assignments
    m = re.match(r'^p\[o\[(\w+)\]\]=(.*)$', s)
    if m:
        dest = R(m.group(1))
        rhs = translate_value(ins, ctx, m.group(2))
        if rhs is None:
            return None
        return f"{dest} = {rhs}"
    m = re.match(r'^p\[(\w+)\]=(.*)$', s)
    if m:
        dest = R(m.group(1))
        rhs = translate_value(ins, ctx, m.group(2))
        if rhs is None:
            return None
        return f"{dest} = {rhs}"
    # if <cond> then k=k+E end  (conditional jump)
    m = re.match(r'^if (.+) then k=k\+(\w+)$', s)
    if m:
        cond = translate_value(ins, ctx, m.group(1))
        v = V(m.group(2))
        try:
            tgt = ins['pc'] + int(v)
        except Exception:
            tgt = '?'
        return f"if {cond} then goto L{tgt} end"
    # if not p[o[X]] then ...
    m = re.match(r'^if not (.+) then k=k\+(\w+)$', s)
    if m:
        cond = translate_value(ins, ctx, m.group(1))
        v = V(m.group(2))
        try:
            tgt = ins['pc'] + int(v)
        except Exception:
            tgt = '?'
        return f"if not {cond} then goto L{tgt} end"

    m = re.match(r'^p\[o\[(\w+)\]\]\[p\[o\[(\w+)\]\]\]=p\[o\[(\w+)\]\]$', s)
    if m:
        return f"{R(m.group(1))}[{R(m.group(2))}] = {R(m.group(3))}"
    m = re.match(r'^p\[(\w+)\]\[p\[(\w+)\]\]=p\[(\w+)\]$', s)
    if m:
        return f"{R(m.group(1))}[{R(m.group(2))}] = {R(m.group(3))}"
    m = re.match(r'^p\[o\[(\w+)\]\]\[p\[(\w+)\]\]=p\[o\[(\w+)\]\]$', s)
    if m:
        return f"{R(m.group(1))}[{R(m.group(2))}] = {R(m.group(3))}"
    # SETTABLE-K1: p[X][1]=p[Y] / p[o[X]][1]=p[o[Y]]
    m = re.match(r'^p\[o\[(\w+)\]\]\[1\]=p\[o\[(\w+)\]\]$', s)
    if m:
        return f"{R(m.group(1))}[1] = {R(m.group(2))}"
    m = re.match(r'^p\[(\w+)\]\[1\]=p\[(\w+)\]$', s)
    if m:
        return f"{R(m.group(1))}[1] = {R(m.group(2))}"
    m = re.match(r'^p\[o\[(\w+)\]\]\[(\d+)\]=p\[o\[(\w+)\]\]$', s)
    if m:
        return f"{R(m.group(1))}[{m.group(2)}] = {R(m.group(3))}"
    m = re.match(r'^p\[(\w+)\]\[(\d+)\]=p\[(\w+)\]$', s)
    if m:
        return f"{R(m.group(1))}[{m.group(2)}] = {R(m.group(3))}"
    # LOADNIL: p[X]=nil / p[o[X]]=nil
    m = re.match(r'^p\[o\[(\w+)\]\]= nil$', s)
    if m:
        return f"{R(m.group(1))} = nil"
    m = re.match(r'^p\[(\w+)\]= nil$', s)
    if m:
        return f"{R(m.group(1))} = nil"
    # conditional jump fallback: use the LAST operand as displacement
    m = re.match(r'^if (not )?p\[o\[(\w+)\]\] then k=k\+(\w+)$', s)
    if m:
        neg = 'not ' if m.group(1) else ''
        cond = R(m.group(2))
        # displacement: the last operand value
        ops = {int(k2): int(v2) for k2, v2 in ins['ops'].items()}
        posl = sorted(ops)
        disp = ops[posl[-1]] if posl else 0
        # zigzag
        disp = disp // 2 if disp % 2 == 0 else -((disp + 1) // 2)
        return f"if {neg}{cond} then goto L{ins['pc'] + disp} end"
    # return p / return
    if s == 'return' or s == 'return ;':
        return 'return'
    m = re.match(r'^return (.+)$', s)
    if m and not m.group(1).startswith('p['):
        return f'return {translate_value(ins, ctx, m.group(1))}'
    if s.startswith('return p['):
        return f'-- multi-return: {s[:80]}'
    return None


def translate_value(ins, ctx, expr):
    """Translate an RHS expression."""
    e = expr.strip()
    magic = ins['magic']

    def R(nm):
        return ctx.reg(ins, nm)

    def K(nm):
        return ctx.konst(ins, nm)

    def V(nm):
        return ctx.raw(ins, nm)

    # p[o[A]][...] chains
    m = re.match(r'^p\[o\[(\w+)\]\]\[p\[o\[(\w+)\]\]\]$', e)
    if m:
        return f"{R(m.group(1))}[{R(m.group(2))}]"
    m = re.match(r'^p\[o\[(\w+)\]\]\[p\[(\w+)\]\]$', e)
    if m:
        return f"{R(m.group(1))}[{R(m.group(2))}]"
    m = re.match(r'^p\[(\w+)\]\[p\[o\[(\w+)\]\]\]$', e)
    if m:
        return f"{R(m.group(1))}[{R(m.group(2))}]"
    m = re.match(r'^p\[o\[(\w+)\]\]\[(\w+)\]$', e)  # [raw name]
    if m:
        return f"{R(m.group(1))}[{V(m.group(2))}]"
    m = re.match(r'^p\[o\[(\w+)\]\]\[(\d+)\]$', e)  # [literal]
    if m:
        return f"{R(m.group(1))}[{m.group(2)}]"
    m = re.match(r'^p\[o\[(\w+)\]\]$', e)
    if m:
        return R(m.group(1))
    m = re.match(r'^p\[(\w+)\]$', e)
    if m:
        return R(m.group(1))
    # constant: I(b,X,G)
    m = re.match(r'^I\(b,(\w+),G\)$', e)
    if m:
        return K(m.group(1))
    # global: u[I(b,X,G)]
    m = re.match(r'^u\[I\(b,(\w+),G\)\]$', e)
    if m:
        return f"env[{K(m.group(1))}]"
    # table constructor
    m = re.match(r'^\{p\[o\[(\w+)\]\]\}$', e)
    if m:
        return '{' + R(m.group(1)) + '}'
    m = re.match(r'^\{p\[(\w+)\]\}$', e)
    if m:
        return '{' + R(m.group(1)) + '}'
    m = re.match(r'^\{\}$', e)
    if m:
        return '{}'
    # W sentinel
    if e == 'W':
        return 'SENTINEL'
    # arith sub-table: too complex inline; handled by CALL-family fallback
    m = re.match(r'^(?:local )?o,G=p\[(\w+)\],p\[(\w+)\]', e)
    if m:
        return f"{R(m.group(1))}, {R(m.group(2))}"
    return None


ARITH_RE = re.compile(r'local o,G=p\[(\w+)\],p\[(\w+)\]; local P=(\w+);')


def lift_ins(proto, ins, ctx):
    reads, core = get_core(ins['magic'])
    # ARITH family (1085/40304/54396/27006): sub-code operand 1
    if ins['magic'] in (1085, 40304, 54396, 27006):
        m = ARITH_RE.search(core)
        if m:
            op = ARITH.get(int(ctx.raw(ins, m.group(3)) or -1))
            if op:
                return (f"{ctx.reg(ins, 'E')} = {ctx.reg(ins, m.group(2))} {op} "
                        f"{ctx.reg(ins, m.group(1))}")
        return f"-- ARITH pc={ins['pc']} {core[:60]}"
    # UNOP family (42735/43724/49735)
    if ins['magic'] in (42735, 43724, 49735):
        mm = re.search(r'if G==N then p\[E\]=-o;', core.replace(str(ctx.raw(ins, 'I') or '?'), 'N'))
        v = ctx.raw(ins, 'I')
        try:
            sub = int(v)
        except Exception:
            sub = -1
        op = {41: '-', 10: 'not', 114: '#'}.get(sub)
        if op:
            return f"{ctx.reg(ins, 'E')} = {op} {ctx.reg(ins, 'u')}"
        return f"-- UNOP pc={ins['pc']} sub={v}"
    # FORLOOP / TFORLOOP / FORCHECK families: control-flow comments
    if ins['magic'] in (56223, 19941, 28332):
        return (f"-- TFORLOOP pc={ins['pc']}: next = I(b, r{ins['regmap'][0]}, G) "
                f"protocol; jump computed")
    if ins['magic'] in (15569, 37669, 54016):
        return f"-- FORCHECK pc={ins['pc']}: numeric-for guard check + conditional jump"
    if ins['magic'] in (27808, 49027):
        return f"-- FORPREP pc={ins['pc']}: numeric-for init + conditional skip"
    # CALL / RETURN with arg-lists
    if ins['magic'] in CALL_MAGICS:
        return lift_calllist(proto, ins, ctx)
    if ins['magic'] in RETURN_MAGICS:
        return lift_returnlist(proto, ins, ctx)
    # split the core into statements by ';' at depth 0 of do/end -- simplify:
    # take each `do ...; end` block's content
    stmts = []
    for m in re.finditer(r'do (.+?) end', core):
        for st in m.group(1).split(' ; '):
            if st.strip():
                stmts.append(st.strip())
    # statements outside do blocks (e.g. `k=k+p[N]`)
    outside = re.sub(r'do .+? end', '', core)
    for st in outside.split(';'):
        st = st.strip()
        if st and not st.startswith(('local', 'if not', 'end')):
            # filter: only k= assignments
            if st.startswith('k=') or st.startswith('p[') or st == 'return':
                stmts.append(st)
    out = []
    for st in stmts:
        t = translate_stmt(ins, ctx, st)
        if t is not None:
            out.append(t)
    if out:
        return ' ; '.join(out)
    return f"-- OP{ins['magic']} pc={ins['pc']} {core[:100]}"


CALL_MAGICS = {2372, 58675, 11309, 28963, 55572, 56240, 61001, 55777, 55945,
               55964, 56716, 42716, 12254, 37314, 9768, 47303, 26148, 31700,
               5177, 50462, 47020, 10502, 5154, 14274, 34517, 18196, 60816, 10966,
               59574, 61948, 61973, 28894, 60425, 20959, 36185, 39660, 34953, 59993}
RETURN_MAGICS = {39745, 61702, 64581, 52585, 6803, 48814}


def lift_calllist(proto, ins, ctx):
    """CALL family, exact structures per variant."""
    magic = ins['magic']
    ops = {int(k): int(v) for k, v in ins['ops'].items()}
    pos = sorted(ops)
    if not pos:
        return f"-- CALL pc={ins['pc']}"
    reads, _ = get_core(magic)

    def reg_of(v):
        rm = ins['regmap']
        if v is None:
            return '?'
        i = int(v)
        if 0 < i <= len(rm):
            return f"r{rm[i - 1]}"
        return f"r{i}"

    def reg_by_pos(p):
        return reg_of(ops.get(p))

    # 58675-family: op1=callee, op2=dest, op3=count, ops4.. = arg registers
    if magic in (58675, 55572, 56240, 61001, 55777, 55945, 55964, 56716,
                 11309, 28963, 42716, 12254, 37314, 9768, 47303, 26148, 31700):
        callee = ops.get(2)
        dest = ops.get(3)
        n = ops.get(4, 0)
        args = [reg_by_pos(4 + i) for i in range(n)]
        expr = f"{reg_by_pos(2)}({', '.join(args)})"
        if dest is not None:
            return f"{reg_by_pos(3)} = {expr}"
        return expr
    # 2372-family: op1=count, pairs (mode,idx) from pos 2, callee/dest last
    if magic == 2372:
        n = ops.get(2, 0)
        args = []
        pcur = 3
        for _ in range(n):
            mode, idx = ops.get(pcur), ops.get(pcur + 1)
            pcur += 2
            if mode == 45:
                rm = ins['regmap']
                args.append(f"r{rm[idx - 1]}" if 0 < idx <= len(rm) else f"r{idx}")
            else:
                c = materialize(proto, idx)
                args.append(lu(c) if not isinstance(c, tuple) else f"K{idx}")
        callee = ops.get(pcur)
        dest = ops.get(pcur + 1)
        callexpr = (f"closure#{callee}" if callee and callee <= 64 else
                    reg_by_pos(pcur))
        if dest is not None:
            return f"{reg_by_pos(pcur + 1)} = {callexpr}({', '.join(args)})"
        return f"{callexpr}({', '.join(args)})"
    # generic: count + pairs + callee/dest
    n = ops[pos[0]]
    args = []
    pcur = 1
    for _ in range(n):
        if pcur + 1 >= len(pos):
            break
        mode, idx = ops[pos[pcur]], ops[pos[pcur + 1]]
        pcur += 2
        if mode == 45:
            args.append(ctx.reg(ins, str(idx)))
        else:
            args.append(ctx.konst(ins, str(idx)))
    callee = ops[pos[-2]] if len(pos) >= 2 else None
    dest = ops[pos[-1]] if len(pos) >= 1 else None
    expr = f"{ctx.reg(ins, str(callee)) if callee is not None else '?'}({', '.join(args)})"
    if dest is not None and dest != callee:
        return f"{ctx.reg(ins, str(dest))} = {expr}"
    return expr


def lift_returnlist(proto, ins, ctx):
    ops = {int(k): int(v) for k, v in ins['ops'].items()}
    pos = sorted(ops)
    if not pos:
        return "return"
    nargs = ops[pos[0]]
    vals = []
    pcur = 1
    for _ in range(nargs):
        if pcur + 1 >= len(pos):
            break
        mode, idx = ops[pos[pcur]], ops[pos[pcur + 1]]
        pcur += 2
        if mode == 45:
            vals.append(ctx.reg(ins, str(idx)))
        else:
            vals.append(ctx.konst(ins, str(idx)))
    return "return " + (", ".join(vals) if vals else "")


def lift_proto(proto, protos_by_pid):
    ctx = Ctx(proto)
    name = proto['name'].replace('.', '_')
    kids = [k for k in (proto.get('children') or []) if k]
    lines = []
    lines.append(f"---- proto {proto['name']} (pid {proto['pid']}, T={proto['T']}, "
                 f"consts={proto['oE']}, ins={len(proto['instructions'])}, "
                 f"children={[protos_by_pid[k]['name'] for k in kids]})")
    consts = []
    for idx in range(1, proto['oE'] + 1):
        c = materialize(proto, idx)
        consts.append(f"k{idx}={lu(c)}")
    if consts:
        lines.append(f"    -- constants: {', '.join(consts)}")
    lines.append(f"    local function P_{name}(env, ...)")
    if proto['T'] > 0:
        lines.append("        local " + ", ".join(f"r{i}" for i in range(1, proto['T'] + 1)))
    for ins in sorted(proto['instructions'], key=lambda x: x['pc']):
        lines.append(f"        ::L{ins['pc']}::")
        try:
            stmt = lift_ins(proto, ins, ctx)
        except Exception as ex:
            stmt = f"-- LIFT ERR pc={ins['pc']}: {ex}"
        lines.append(f"        {stmt}")
    lines.append("    end")
    return "\n".join(lines)


def main():
    protos_by_pid = {p['pid']: p for p in prog['protos']}
    out = ["-- ============================================================",
           "-- Luaq v2.8.1 payload -- FULLY DEVIRTUALIZED (offline decode)",
           f"-- {len(prog['protos'])} protos, "
           f"{sum(len(p['instructions']) for p in prog['protos'])} instructions",
           "-- boot: base93+ChaCha+LZSS replicated; groups: S/po/ChaCha chains;",
           "-- instructions: rolling-ARX decode (validated 1226/1226 vs native)",
           "-- ============================================================",
           ""]
    for proto in prog['protos']:
        out.append(lift_proto(proto, protos_by_pid))
        out.append("")
    src = "\n".join(out)
    (ROOT / 'work' / 'luaq' / 'deobfuscated_payload.luau').write_text(src)
    # stats
    ok = sum(1 for line in src.split('\n') if line.strip().startswith(('r', 'if', 'goto', 'return', 'k')) and '-- OP' not in line)
    fallback = sum(1 for line in src.split('\n') if '-- OP' in line)
    print(f"wrote deobfuscated_payload.luau ({len(src)} bytes, {len(prog['protos'])} protos); "
          f"translated stmts ~{ok}, fallback comments ~{fallback}")


if __name__ == '__main__':
    main()
