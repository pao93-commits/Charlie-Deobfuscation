#!/usr/bin/env python3
"""luaq_decode.py -- offline instruction decoder for the Luaq v2.8.1 VM.

Validates the fully-recovered decoder semantics (V(500) in H) against the
native dumps, then emits a complete IR listing for every decoded instruction:

  stream E (varint array from the op-group packets)
    E[1] = raw opcode varint  -> magic = ((bxor(raw, pV(oV, pc)) - ob) * oP) % 65536
    E[2..#E-3] = operand varints, whitened with rolling ARX keys
    E[#E-1] = regmap selector, E[#E] = checksum

  operand decode (per handler constants n, seed1, seed2):
    V0 = pV(bxor(oV, seed1), pc)
    G0 = pV(bxor(oV, seed1), pc + E[1])
    V, G = V0, G0
    for each operand position p = 2, 3, ...:
        val = bxor(E[p], V)
        V = bxor(rotl(V, n), E[p], seed2)
        G = bxor(rotl(G, 7), val)
    regmap selector R = bxor(V, E[#E-1]); regmap[j] = bxor(j-1, R) + 1
    Gfinal = pV(G, pc + E[1])  (approx -- validated against dump)

Inputs: work/luaq/dump/{protos,streams,instructions,packets}.json + handlers.json
Output: work/luaq/decoded_ir.json  (validated listing)
"""
import json, pathlib, sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
D = ROOT / 'work' / 'luaq' / 'dump'

M32 = 0xFFFFFFFF


def rotl(x, n):
    n %= 32
    if n == 0:
        return x & M32
    return ((x << n) | (x >> (32 - n))) & M32


def bxor(*args):
    r = 0
    for a in args:
        r ^= (a & M32)
    return r


def pV(p, o):
    o = (o * 31161 + ((o << 16) & M32) * 40503) & M32
    p = p ^ o
    p = p ^ ((p << 13) & M32)
    p = p ^ (p >> 17)
    return p ^ ((p << 5) & M32)


# load inputs
protos = {int(p['pid']): p for p in json.load(open(D / 'protos.json'))}
streams = json.load(open(D / 'streams.json'))
instrs = json.load(open(D / 'instructions.json'))
handlers = json.load(open(ROOT / 'work' / 'luaq' / 'handlers.json'))
# magic -> (n, seed1, seed2)
VC = {}
for mg, d in handlers.items():
    if d['vcall']:
        VC[int(mg)] = tuple(d['vcall'])

# group streams by (pid, pc)
S = {}
for s in streams:
    S[(int(s['pid']), int(s['pc']))] = [int(x) if not x.startswith('"') else x for x in s['e']]

# group instructions the same way
I = {}
for i in instrs:
    I[(int(i['pid']), int(i['pc']))] = i

print(f"streams: {len(S)}, instructions: {len(I)}, protos: {len(protos)}, handlers with V: {len(VC)}")

ok, bad, skip = 0, 0, 0
ir = []
for (pid, pc), E in sorted(S.items()):
    if isinstance(E[0], str):
        continue  # non-numeric stream element (shouldn't happen)
    P = protos.get(pid)
    if not P:
        skip += 1
        continue
    oV = int(P['oV'])
    oP = int(P['oP'])
    ob = int(P['ob'])
    T = int(P['T'])
    # NOTE: streams.json 'e' arrays are the POST-TRANSFORM stream E[1..]
    # (V(387) already replaced E[1] with the transformed opcode magic).
    # For validation we take the magic directly; for a true offline decode from
    # the raw varint source the transform is:
    #   magic = ((bxor(raw_varint, pV(oV, pc)) - ob) * oP) % 65536
    magic = int(E[0])
    if magic not in VC:
        skip += 1
        continue
    n, seed1, seed2 = VC[magic]
    # rolling keys
    V = pV(bxor(oV, seed1), pc)
    G = pV(bxor(oV, seed1), pc + magic)
    nE = len(E)
    ops = {}
    for p in range(2, nE - 1):  # Lua positions 2..#E-2 (0-based e[1..nE-3])
        val = bxor(int(E[p - 1]), V)
        ops[p] = val
        V = bxor(rotl(V, n), int(E[p - 1]), seed2)
        G = bxor(rotl(G, 7), val)
    # finalizer: G = pV(G, pc + E[1])
    Gf = pV(G, pc + magic)
    # regmap
    R = bxor(V, int(E[nE - 2]))
    regmap = [bxor(j - 1, R) + 1 for j in range(1, T + 1)]
    # compare with the native dump
    di = I.get((pid, pc))
    match = None
    if di is not None:
        m_ok = int(di['m']) == magic or int(di['m']) == int(E[0])
        ops_ok = all(str(ops.get(int(k))) == str(v) for k, v in di['ops'].items())
        rm_ok = [str(x) for x in regmap] == [str(x) for x in di['rm']]
        g_ok = (int(di['g']) & M32) == (Gf & M32)
        match = m_ok and ops_ok and rm_ok and g_ok
        if match:
            ok += 1
        else:
            bad += 1
            if bad <= 5:
                print(f"MISMATCH pid={pid} pc={pc}: magic {magic} vs {di['m']}, "
                      f"ops_ok={ops_ok} rm_ok={rm_ok} g_ok={g_ok}")
                print(f"   mine ops={ {k: ops[k] for k in sorted(ops)} }")
                print(f"   dump ops={di['ops']}")
                print(f"   mine rm={regmap[:8]} dump rm={di['rm'][:8]}")
    ir.append({
        'pid': pid, 'pc': pc, 'magic': magic, 'n': n,
        'seed1': seed1, 'seed2': seed2,
        'ops': {str(k): ops[k] for k in sorted(ops)},
        'regmap': regmap, 'G': Gf & M32, 'T': T, 'E': [str(x) for x in E],
        'match': match,
    })

print(f"validated: ok={ok} bad={bad} skip={skip} of {len(S)}")
json.dump(ir, open(ROOT / 'work' / 'luaq' / 'decoded_ir.json', 'w'))
print("wrote work/luaq/decoded_ir.json")
