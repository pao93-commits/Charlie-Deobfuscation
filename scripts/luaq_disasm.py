#!/usr/bin/env python3
"""luaq_disasm.py -- annotated disassembler for the Luaq v2.8.1 payload.

Takes work/luaq/dump/program.json (the complete offline decode) and emits an
annotated, readable listing of every instruction with:
  - a semantic opcode name (from the handler-core cluster map)
  - register operands resolved through the per-instruction regmap
  - constants materialized inline (the whitening chain, validated)

Output: work/luaq/dump/disasm.txt
"""
import json, pathlib, sys, struct

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
from luaq_crypto import pV, bxor, M32

ROOT = pathlib.Path(__file__).resolve().parent.parent
D = ROOT / 'work' / 'luaq' / 'dump'
prog = json.load(open(D / 'program.json'))

# ---------------- opcode semantic table ----------------
# (name, roles for each operand in read order)
# roles: R = register (regmap), K = constant index, N = raw number, J = jump disp
OPS = {
    # MOVE family
    20031: ('MOVE', 'RR'), 36681: ('MOVE', 'RR'), 33714: ('MOVE', 'RR'),
    59993: ('MOVE+TEST', 'RRRJ'), 34953: ('MOVE+TEST', 'RRRJ'),
    # LOADK / GETGLOBAL
    21539: ('LOADK', 'KR'), 21873: ('LOADK', 'KR'), 48661: ('LOADK', 'KR'),
    2731: ('GETGLOBAL', 'KR'), 3453: ('GETGLOBAL', 'KR'), 14369: ('GETGLOBAL', 'KR'),
    # GETTABLE
    45670: ('GETTABLE', 'RRR'), 55408: ('GETTABLE', 'RRR'), 36932: ('GETTABLE', 'RRR'),
    20364: ('GETTABLE-K', 'RRK'), 23726: ('GETTABLE-K', 'RRK'), 60649: ('GETTABLE-K', 'RRK'),
    10863: ('GETTABLE-R', 'RRR'), 22020: ('GETTABLE-R', 'RRR'), 29016: ('GETTABLE-R', 'RRR'),
    # SETTABLE
    13000: ('SETTABLE', 'RRR'), 7697: ('SETTABLE', 'RRR'),
    7251: ('SETTABLE-K', 'RRK'), 60649 if False else 0: None,
    7438: ('SETTABLE-K', 'RRK'), 51566: ('SETTABLE-K', 'RRK'),
    350: ('SETTABLE-K1', 'RRK'),
    # NEWTABLE
    24744: ('NEWTABLE', 'R'), 54352: ('NEWTABLE', 'R'), 30363: ('NEWTABLE', 'R'),
    58672: ('NEWTABLE-1', 'RR'), 62038: ('NEWTABLE-1', 'RR'), 58909: ('NEWTABLE-1', 'RR'),
    26915: ('NEWTABLE-N', 'N R?'), 40286: ('NEWTABLE-N', 'N R?'),
    # ARITH (sub-table in operand 1)
    1085: ('ARITH', 'N R R R'), 40304: ('ARITH', 'N R R R'), 54396: ('ARITH', 'N R R R'),
    27006: ('ARITH', 'N R R R'),
    19055: ('ADD', 'RR'), 59193: ('ADD', 'RR'), 6763: ('ADD', 'RR'),
    # UNOP (sub-table)
    42735: ('UNOP', 'N R R'), 43724: ('UNOP', 'N R R'), 49735: ('UNOP', 'N R R'),
    # JUMP / TEST
    772: ('JMP', 'R'), 44716: ('JMP', 'R'), 54061: ('JMP', 'R'),
    38032: ('TEST+JMP', 'RJ'), 39668: ('TEST+JMP', 'RJ'), 64112: ('TEST+JMP', 'RJ'),
    15370: ('NOT+JMP', 'RJ'), 51114: ('NOT+JMP', 'RJ'), 62427: ('NOT+JMP', 'RJ'),
    15569: ('FORCHECK', 'R'), 37669: ('FORCHECK', 'R'), 54016: ('FORCHECK', 'R'),
    19941: ('FORLOOP', 'R R'), 28332: ('FORLOOP', 'R R'), 56223: ('FORLOOP', 'R R'),
    27808: ('FORPREP', 'RRRJ'), 49027: ('FORPREP', 'RRRJ'),
    39660: ('MOVE+TEST2', 'RRRJ'),
    # CALL / RETURN
    2372: ('CALL', 'complex'), 58675: ('CALL', 'complex'), 11309: ('CALL', 'complex'),
    28963: ('CALL', 'complex'), 55572: ('CALL', 'complex'), 56240: ('CALL', 'complex'),
    61001: ('CALL', 'complex'), 55777: ('CALL', 'complex'), 55945: ('CALL', 'complex'),
    55964: ('CALL', 'complex'), 56716: ('CALL', 'complex'), 42716: ('CALL', 'complex'),
    12254: ('CALL', 'complex'), 37314: ('CALL', 'complex'), 9768: ('CALL', 'complex'),
    47303: ('CALL', 'complex'), 26148: ('CALL', 'complex'), 31700: ('CALL', 'complex'),
    5177: ('CALL-N', 'complex'), 50462: ('CALL-N', 'complex'), 47020: ('CALL-N', 'complex'),
    10502: ('CALL-N2', 'complex'),
    5154: ('CALL1', 'RRR'), 14274: ('CALL1', 'RRR'), 34517: ('CALL1', 'RRR'),
    18196: ('CALL0', 'RR'), 60816: ('CALL0', 'RR'), 10966: ('CALL0', 'RR'),
    39745: ('RETURN', 'complex'), 61702: ('RETURN', 'complex'), 64581: ('RETURN', 'complex'),
    52585: ('RETURN1', 'R'), 6803: ('RETURN-TAIL', 'RR'), 48814: ('RETURN-TAIL', 'RR'),
    59574: ('RETURN-N', 'complex'), 61948: ('RETURN-N2', 'complex'), 61973: ('RETURN-N3', 'complex'),
    28894: ('SETMETA', 'complex'),
    15139: ('YIELD', 'F'), 20007: ('YIELD', 'F'), 42334: ('YIELD', 'F'),
    36185: ('CLOSURE-CHAIN', 'complex'),
    20959: ('COMPOUND1', 'complex'),
    60425: ('ITERCALL', 'complex'),
    38971: ('LOADNIL?', 'R'), 49774: ('LOADNIL?', 'R'),
    64581 if False else 0: None,
}


def materialize(proto_pid, const_idx, const_cache, proto):
    """The constant whitening chain (validated: pcall/xpcall/type/...)."""
    key = (proto_pid, const_idx)
    if key in const_cache:
        return const_cache[key]
    gi = (const_idx - 1) // proto['oF'] + 1
    pkt_hex = proto['packets'].get(f'v{gi}')
    if pkt_hex is None:
        const_cache[key] = None
        return None
    pkt = bytes.fromhex(pkt_hex)
    # parse entries (tag, string) pairs -- the group holds oF constants
    entries = []
    p = 0
    while p < len(pkt):
        b1 = pkt[p]; p += 1
        if b1 < 128:
            tag = b1
        else:
            b2 = pkt[p]; p += 1
            assert b2 < 128 and b2 != 0
            tag = b1 - 128 + b2 * 128
        b1 = pkt[p]; p += 1
        if b1 < 128:
            n = b1
        else:
            b2 = pkt[p]; p += 1
            assert b2 < 128 and b2 != 0
            n = b1 - 128 + b2 * 128
        entries.append((tag, pkt[p:p + n]))
        p += n
    local_idx = (const_idx - 1) % proto['oF']
    if local_idx >= len(entries):
        const_cache[key] = None
        return None
    tag, enc = entries[local_idx]
    oV = proto['oV']
    F = const_idx
    k = pV(oV, F)

    def band(x):
        return x & 255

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
    # type tags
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
            val = float(s) if s.strip() else None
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
        val = ('TABLE-CONST', out.hex())
    const_cache[key] = val
    return val


def fmt_const(v):
    if v is None:
        return 'nil'
    if v is False:
        return 'false'
    if v is True:
        return 'true'
    if isinstance(v, bytes):
        return repr(v.decode('latin1'))
    if isinstance(v, float):
        return repr(v)
    if isinstance(v, tuple):
        return str(v)
    return repr(v)


def reg(i, ins):
    rm = ins['regmap']
    return f"r{rm[i - 1]}" if isinstance(rm, list) and 0 < i <= len(rm) else f"raw{i}"


def main():
    out_lines = []
    const_cache = {}
    for proto in prog['protos']:
        out_lines.append(f"\n=== proto {proto['name']} (pid {proto['pid']}) "
                         f"T={proto['T']} oI={proto['oI']} oE={proto['oE']} "
                         f"children={proto.get('children')}")
        for ins in sorted(proto['instructions'], key=lambda x: x['pc']):
            mg = ins['magic']
            name, roles = OPS.get(mg, (f'OP{mg}', ''))
            ops = ins['ops']
            olist = sorted(ops.items(), key=lambda kv: int(kv[0]))
            vals = [v for _, v in olist]
            args = []
            if isinstance(roles, str) and roles and ' ' not in roles and len(roles) > 1:
                roles = ' '.join(c for c in roles)
            role_list = roles.split() if isinstance(roles, str) else list(roles or [])
            for idx, (role, v) in enumerate(zip(role_list, vals)):
                v = int(v)
                if role == 'R':
                    args.append(reg(v, ins))
                elif role == 'K':
                    c = materialize(proto['pid'], v, const_cache, proto)
                    args.append(fmt_const(c) if c is not None else f'K{v}')
                elif role == 'J':
                    tgt = ins['pc'] + v
                    args.append(f'->{tgt}')
                else:
                    args.append(str(v))
            argtxt = ', '.join(args) if args else ' '.join(str(v) for _, v in olist)
            out_lines.append(f"  {ins['pc']:5d}  {name:14s} {argtxt}")
    txt = '\n'.join(out_lines)
    (D / 'disasm.txt').write_text(txt)
    print(f"wrote disasm.txt ({len(out_lines)} lines)")


if __name__ == '__main__':
    main()
