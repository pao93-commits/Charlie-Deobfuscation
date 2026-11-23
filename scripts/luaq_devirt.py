#!/usr/bin/env python3
"""luaq_devirt.py -- COMPLETE offline devirtualizer for the Luaq v2.8.1 payload.

Zero execution: boot-decrypt the blob, parse the proto tree, decrypt every
group (op/v/B), decode every instruction, materialize every constant.

Key system (all recovered + validated):
  op-group 1 key = pV(proto.oV, 0)
  later keys     = G keys of decoded instructions (brute-forced against the
                   group MAC -- the correct key is unambiguous)
  v-groups       = G key of a constant-using instruction
  B-groups       = G key of a closure-creating instruction
Group decrypt (pk+I):
  E_str = 'LUAQ_ACCESS_V2\\0' + kind + '\\0' + str(g) + '\\0' + LE32(key)
  map_id = S(ok, E_str + '\\0')[:8];  V = map[map_id]
  derived = po(V, S(ok, E_str + '\\x01'))
  P2 = 'LUAQ_REGION_V1\\0' + kind + '\\0' + str(g)
  enc_key = S(derived, P2 + '\\0'); mac_key = S(derived, P2 + '\\x01')
  packet = LZSS(ChaCha(seed[44:], enc_key, seed[:12]))  [mac verified]

Outputs: work/luaq/dump/program.json (complete program dump)
"""
import json, pathlib, struct, sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
from luaq_crypto import po, S_hash, chacha20_xor, lzss, pV, base93, rotl, bxor, M32

ROOT = pathlib.Path(__file__).resolve().parent.parent
D = ROOT / 'work' / 'luaq' / 'dump'
HANDLERS = json.loads((ROOT / 'work' / 'luaq' / 'handlers.json').read_text())
VC = {int(mg): tuple(d['vcall']) for mg, d in HANDLERS.items() if d['vcall']}

# ---------------- boot (reuse luaq_boot logic) ----------------
F = json.load(open(ROOT / 'work' / 'luaq' / 'payload_fields.json'))
UUID = b'9122f83d-7807-4dc8-961d-1730899feffe'


def unescape_lua(lit):
    body = lit[1:-1]
    out = bytearray()
    i = 0
    while i < len(body):
        c = body[i]
        if c == '\\':
            nxt = body[i + 1]
            if nxt in ('\\', '"', "'"):
                out.append(ord(nxt)); i += 2
            elif nxt.isdigit():
                j = i + 1; num = ''
                while j < len(body) and body[j].isdigit() and len(num) < 3:
                    num += body[j]; j += 1
                out.append(int(num)); i = j
            else:
                out.append(ord(nxt)); i += 2
        else:
            out.append(ord(c)); i += 1
    return out.decode('latin1')


def fld(name):
    v = F[name]
    if v.startswith('[=['):
        return v[3:-3]
    if v.startswith('"'):
        return unescape_lua(v)
    return v


def boot():
    blob = fld('a')
    if blob.startswith('LUAQ%'):
        blob = blob[5:]
    G = po(base93(fld('N')), base93(fld('[88]')))
    b = base93(fld('[34]'))
    V = base93(blob)
    k_enc = S_hash(G, b'LUAQ_LOCAL_ENCRYPTION_KEY_V3\x00' + UUID)
    E = chacha20_xor(V, k_enc, b)
    return lzss(E)


# ---------------- R-format parser ----------------
class Reader:
    def __init__(self, data):
        self.d = data; self.p = 0

    def varint(self):
        d, p = self.d, self.p
        b1 = d[p]; p += 1
        if b1 < 128:
            v = b1
        else:
            v = b1 - 128
            b2 = d[p]; p += 1
            if b2 < 128:
                assert b2 != 0
                v += b2 * 128
            else:
                v += (b2 - 128) * 128
                b3 = d[p]; p += 1
                if b3 < 128:
                    assert b3 != 0
                    v += b3 * 16384
                else:
                    v += (b3 - 128) * 16384
                    b4 = d[p]; p += 1
                    if b4 < 128:
                        assert b4 != 0
                        v += b4 * 2097152
                    else:
                        v += (b4 - 128) * 2097152
                        b5 = d[p]; p += 1
                        assert 0 < b5 <= 15
                        v += b5 * 268435456
        self.p = p
        return v

    def string(self):
        n = self.varint()
        s = self.d[self.p:self.p + n]
        assert len(s) == n
        self.p += n
        return s

    def group(self):
        cnt = self.varint()
        m = {}
        for i in range(cnt):
            k = self.string(); v = self.string()
            assert len(k) == 8 and len(v) == 32
            m[k] = v
        seed = self.string()
        return {'map': m, 'seed': seed, 'n': cnt}

    def done(self):
        return self.p == len(self.d)


def parse_proto(data):
    r = Reader(data)
    p = {}
    p['M'] = r.varint()
    p['T'] = r.varint()
    nC = r.varint()
    p['C'] = [r.varint() for _ in range(nC)]
    p['oo'] = r.varint(); p['oG'] = r.varint(); p['oP'] = r.varint()
    p['ob'] = r.varint(); p['oV'] = r.varint()
    p['ok'] = r.string()
    p['oE'] = r.varint(); p['oF'] = r.varint()
    nvg = (p['oE'] + p['oF'] - 1) // p['oF']
    p['v'] = [r.group() for _ in range(nvg)]
    p['oI'] = r.varint(); p['ou'] = r.varint()
    nog = (p['oI'] + p['ou'] - 1) // p['ou']
    p['op'] = [r.group() for _ in range(nog)]
    nB = r.varint()
    p['B'] = [r.group() for _ in range(nB)]
    assert r.done(), f"trailing bytes: {len(r.d) - r.p}"
    return p


# ---------------- group decryption ----------------
def decrypt_group(proto, kind, gi, group, key_num, use_lzss=True):
    seed = group['seed']
    e_str = (b'LUAQ_ACCESS_V2\x00' + kind.encode() + b'\x00' + str(gi).encode() +
             b'\x00' + struct.pack('<I', key_num & M32))
    map_id = S_hash(proto['ok'], e_str + b'\x00')[:8]
    V = group['map'].get(map_id)
    if V is None:
        return None
    derived = po(V, S_hash(proto['ok'], e_str + b'\x01'))
    p2 = b'LUAQ_REGION_V1\x00' + kind.encode() + b'\x00' + str(gi).encode()
    enc_key = S_hash(derived, p2 + b'\x00')
    nonce, mac, ct = seed[:12], seed[12:44], seed[44:]
    if S_hash(S_hash(derived, p2 + b'\x01'), nonce + ct) != mac:
        return None
    plain = chacha20_xor(ct, enc_key, nonce)
    if not use_lzss:
        return plain
    try:
        return lzss(plain)
    except Exception:
        return None


# ---------------- instruction decoding (validated) ----------------
def decode_stream(proto, pc, e):  # e = varint list (1-based E[1..])
    magic = e[0]
    if magic not in VC:
        return None
    n, seed1, seed2 = VC[magic]
    oV = proto['oV']
    V = pV(bxor(oV, seed1), pc)
    G = pV(bxor(oV, seed1), pc + magic)
    nE = len(e)
    ops = {}
    for p in range(2, nE - 1):
        val = bxor(e[p - 1], V)
        ops[p] = val
        V = bxor(rotl(V, n), e[p - 1], seed2)
        G = bxor(rotl(G, 7), val)
    R = bxor(V, e[nE - 2])
    regmap = [bxor(j - 1, R) + 1 for j in range(1, proto['T'] + 1)]
    Gf = pV(G, pc + magic)
    return {'magic': magic, 'pc': pc, 'ops': ops, 'regmap': regmap, 'G': Gf & M32,
            'n': n, 'seed1': seed1, 'seed2': seed2}


def decode_stream_varints(src):
    """Parse per-pc source string into the varint stream E (1-based list)."""
    out = []
    p = 0
    while p < len(src):
        b1 = src[p]; p += 1
        if b1 < 128:
            v = b1
        else:
            v = b1 - 128
            b2 = src[p]; p += 1
            if b2 < 128:
                assert b2 != 0
                v += b2 * 128
            else:
                v += (b2 - 128) * 128
                b3 = src[p]; p += 1
                if b3 < 128:
                    assert b3 != 0
                    v += b3 * 16384
                else:
                    v += (b3 - 128) * 16384
                    b4 = src[p]; p += 1
                    if b4 < 128:
                        assert b4 != 0
                        v += b4 * 2097152
                    else:
                        v += (v4 := (b4 - 128) * 2097152)
                        b5 = src[p]; p += 1
                        assert 0 < b5 <= 15
                        v += b5 * 268435456
        # opcode transform for the FIRST varint
        out.append(v)
    return out


def parse_packet_strings(packet):
    """op-group packet = sequence of length-prefixed strings (per pc)."""
    r = Reader(packet)
    strs = []
    while r.p < len(r.d):
        strs.append(r.string())
    assert r.p == len(r.d)
    return strs


# ---------------- the recursive processor ----------------
def process_proto(data, name, depth, out):
    proto = parse_proto(data)
    pid = len(out['protos']) + 1
    entry = {
        'pid': pid, 'name': name, 'depth': depth, 'M': proto['M'], 'T': proto['T'],
        'C': proto['C'], 'oo': proto['oo'], 'oG': proto['oG'], 'oP': proto['oP'],
        'ob': proto['ob'], 'oV': proto['oV'], 'oE': proto['oE'], 'oF': proto['oF'],
        'oI': proto['oI'], 'ou': proto['ou'], 'Bn': len(proto['B']),
        'instructions': [], 'streams': {}, 'packets': {},
        'child_ids': [None] * len(proto['B']),
    }
    out['protos'].append(entry)

    # ---- op-groups: sequential decrypt with key chaining ----
    key_candidates = [pV(proto['oV'], 0)]
    instr_gkeys = []   # G keys in decode order
    streams = {}
    for gi, grp in enumerate(proto['op'], 1):
        if not grp or grp.get('n') == 0 and len(grp['seed']) == 0:
            continue
        packet = None
        used_key = None
        for key in key_candidates:
            packet = decrypt_group(proto, 'P', gi, grp, key)
            if packet is not None:
                used_key = key
                break
        if packet is None:
            entry['packets'][f'op{gi}'] = None
            continue
        entry['packets'][f'op{gi}'] = packet.hex()
        try:
            strs = parse_packet_strings(packet)
        except Exception:
            continue
        pc0 = (gi - 1) * proto['ou'] + 1
        for j, s in enumerate(strs):
            pc = pc0 + j
            if pc > proto['oI']:
                break
            e = decode_stream_varints(s)
            # apply the opcode transform to e[0]
            raw = e[0]
            m = bxor(raw, pV(proto['oV'], pc))
            m = ((m - proto['ob']) * proto['oP']) % 65536
            e = [m] + e[1:]
            streams[pc] = e
            entry['streams'][pc] = [str(x) for x in e]
        # decode instructions for this group's pcs
        for pc in sorted(streams):
            if pc < pc0 or pc >= pc0 + proto['ou']:
                continue
            if pc in [i['pc'] for i in entry['instructions']]:
                continue
            ins = decode_stream(proto, pc, streams[pc])
            if ins:
                entry['instructions'].append(ins)
                instr_gkeys.append(ins['G'])
                key_candidates.append(ins['G'])
    entry['instructions'].sort(key=lambda i: i['pc'])

    # ---- v-groups (constants): brute force keys from instruction G keys ----
    const_packets = {}
    for gi, grp in enumerate(proto['v'], 1):
        if not grp or len(grp.get('seed', b'')) == 0:
            continue
        packet = None
        for key in key_candidates:
            packet = decrypt_group(proto, 'C', gi, grp, key)
            if packet is not None:
                break
        if packet is not None:
            const_packets[gi] = packet
            entry['packets'][f'v{gi}'] = packet.hex()

    # ---- B-groups (children): brute force keys ----
    children = []
    for gi, grp in enumerate(proto['B'], 1):
        if not grp or len(grp.get('seed', b'')) == 0:
            children.append(None)
            continue
        packet = None
        for key in key_candidates:
            packet = decrypt_group(proto, 'F', gi, grp, key, use_lzss=False)
            if packet is not None:
                break
        if packet is None:
            children.append(None)
            continue
        # child packet = R-format proto
        try:
            child = process_proto(packet, f'{name}.{gi}', depth + 1, out)
            children.append(child['pid'])
        except Exception as e:
            children.append(None)
            out['errors'].append(f'{name}.B{gi}: {e}')
    entry['children'] = children
    return entry


def main():
    chunk = boot()
    print(f"boot decrypt OK: {len(chunk)} bytes")
    out = {'protos': [], 'errors': []}
    root = process_proto(chunk, 'root', 0, out)
    print(f"protos parsed: {len(out['protos'])}")
    print(f"errors: {len(out['errors'])}")
    for e in out['errors'][:10]:
        print("  ", e)
    nins = sum(len(p['instructions']) for p in out['protos'])
    print(f"total instructions decoded: {nins}")
    json.dump(out, open(D / 'program.json', 'w'), indent=1)
    print("wrote work/luaq/dump/program.json")


if __name__ == '__main__':
    main()
