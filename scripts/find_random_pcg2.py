#!/usr/bin/env python3
"""Match Roblox Random.new(seed) against the Luau VM pcg32 (INC=105).

Oracle: Random.new(123):NextNumber() ->
  0.5576342002772471, 0.56777438777716, 0.932357652636514
"""
M64 = (1 << 64) - 1
MUL = 6364136223846793005
ORACLE = [0.5576342002772471, 0.56777438777716, 0.932357652636514]


def rnd(state):
    old = state
    state = (old * MUL + 105) & M64
    x = (((old >> 18) ^ old) & M64) >> 27
    x &= 0xFFFFFFFF
    rot = (old >> 59) & 31
    out = ((x >> rot) | (x << ((-rot) & 31))) & 0xFFFFFFFF
    return out, state


def seedfn(seed):
    st = 0
    _, st = rnd(st)
    st = (st + seed) & M64
    _, st = rnd(st)
    return st


def num(a, b):
    # a=rl, b=rh per luau: ldexp(rl | (rh<<32), -64)
    return ((b << 32) | a) / 2.0**64


cands = {}
for seedfn_name, sf in [("pcg32_seed(105)", lambda s: seedfn(s)),
                        ("state=seed", lambda s: s & M64),
                        ("state=0,warm1", lambda s: rnd(0)[1]),
                        ("state=seed,warm1", lambda s: rnd(s & M64)[1])]:
    st = sf(123)
    draws = []
    for _ in range(8):
        o, st = rnd(st)
        draws.append(o)
    comps = {
        "luau ((rh<<32)|rl)/2^64": [num(draws[0], draws[1]), num(draws[2], draws[3]), num(draws[4], draws[5])],
        "swap rl/rh": [num(draws[1], draws[0]), num(draws[3], draws[2]), num(draws[5], draws[4])],
        "rl/2^32+rh/2^64": [draws[0] / 2.0**32 + draws[1] / 2.0**64, draws[2] / 2.0**32 + draws[3] / 2.0**64, draws[4] / 2.0**32 + draws[5] / 2.0**64],
        "single/2^32": [draws[0] / 2.0**32, draws[1] / 2.0**32, draws[2] / 2.0**32],
    }
    for cname, vals in comps.items():
        if all(abs(a - b) < 1e-14 for a, b in zip(vals, ORACLE)):
            print("MATCH:", seedfn_name, cname, [repr(v) for v in vals])

# eyeball: pcg32_seed(105) composition
st = seedfn(123)
d0, st = rnd(st)
d1, st = rnd(st)
print("pcg32_seed(105): rl=%08x rh=%08x -> %.16f vs oracle %.16f" % (d0, d1, num(d0, d1), ORACLE[0]))
st2 = 123 & M64
d0, st2 = rnd(st2)
d1, st2 = rnd(st2)
print("state=seed:      rl=%08x rh=%08x -> %.16f" % (d0, d1, num(d0, d1)))
