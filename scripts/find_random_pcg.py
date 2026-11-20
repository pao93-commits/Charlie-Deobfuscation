#!/usr/bin/env python3
"""Find the exact Roblox Random.new(seed) PCG32 seeding variant.

Oracle (devforum): Random.new(123):NextNumber() ->
  0.5576342002772471, 0.56777438777716, 0.932357652636514
PCG32 XSH-RR 64/32 (LCG mul/inc standard).
Brute-force seeding variants x NextNumber composition variants.
"""
M64 = (1 << 64) - 1
MUL = 6364136223846793005
INC = 1442695040888963407

ORACLE = [0.5576342002772471, 0.56777438777716, 0.932357652636514]


def pcg32_next(state_inc):
    """standard pcg32_random_r: returns (u32out, (state, inc))"""
    state, inc = state_inc
    old = state
    state = (old * MUL + inc) & M64
    xorshifted = (((old >> 18) ^ old) >> 27) & 0xFFFFFFFF
    rot = (old >> 59) & 31
    out = ((xorshifted >> rot) | (xorshifted << ((-rot) & 31))) & 0xFFFFFFFF
    return out, (state, inc)


def seed_variant(name, seed):
    """yield candidate initial (state, inc) for a seed"""
    # A: state=0, inc=INC; state+=seed after one warm step  (pcg32_srandom_r seq=0)
    st, inc = 0, INC
    out, (st, inc) = pcg32_next((st, inc))
    st = (st + seed) & M64
    yield name + ":A(warm1,+seed)", (st, inc)
    # B: state=0, inc=INC; state+=seed, no warm
    st2 = seed & M64
    yield name + ":B(+seed,no warm)", (st2, INC)
    # C: state=seed, inc=INC
    yield name + ":C(state=seed)", (seed & M64, INC)
    # D: inc=(seed<<1)|1, state=0, one warm step, +seed  (leaked-source style)
    inc2 = ((seed << 1) | 1) & M64
    st3, _ = pcg32_next((0, inc2))
    st3 = (st3 + seed) & M64
    yield name + ":D(inc=seed<<1|1,warm,+seed)", (st3, inc2)
    # E: inc=(seed<<1)|1, state=seed
    yield name + ":E(inc=seed<<1|1,state=seed)", (seed & M64, inc2)
    # F: state=0, inc=INC, state+=seed, then warm one step
    stf = (0 + seed) & M64
    _, (stf, incf) = pcg32_next((stf, INC))
    yield name + ":F(+seed,warm1)", (stf, INC)
    # G: state=seed^INC etc
    yield name + ":G(state=seed^INC)", ((seed ^ INC) & M64, INC)


def number_variants(draws):
    """given stream generator returning u32s, yield NextNumber candidates"""
    rl = next(draws); rh = next(draws)
    # r1: random_real.c: ldexp(rl,-32) + ldexp(rh,-64)
    yield "r1 ldexp(rl,-32)+ldexp(rh,-64)", rl / 2.0**32 + rh / 2.0**64
    # r2: rh/2^32 + rl/2^64 (order swapped)
    yield "r2 ldexp(rh,-32)+ldexp(rl,-64)", rh / 2.0**32 + rl / 2.0**64
    # r3: single u32 / 2^32
    yield "r3 rl/2^32", rl / 2.0**32
    # r4: (rl<<32|rh)/2^64
    yield "r4 ((rl<<32)|rh)/2^64", ((rl << 32) | rh) / 2.0**64
    # r5: ((rh<<32)|rl)/2^64
    yield "r5 ((rh<<32)|rl)/2^64", ((rh << 32) | rl) / 2.0**64
    # r6: ldexp(rl,-32)+ldexp(rh,-64) then floor to 52 bits? same as r1 numerically


def main():
    seed = 123
    for name, init in seed_variant("s", seed):
        si = init
        stream = []
        for _ in range(8):
            out, si = pcg32_next(si)
            stream.append(out)
        for vname, val in number_variants(iter(stream)):
            ok = abs(val - ORACLE[0]) < 1e-15
            if ok:
                print("MATCH", name, vname, repr(val))
                # verify full oracle triple
                si2 = init
                st2 = []
                for _ in range(6):
                    o, si2 = pcg32_next(si2)
                    st2.append(o)
                nums = [st2[0] / 2.0**32 + st2[1] / 2.0**64, st2[2] / 2.0**32 + st2[3] / 2.0**64, st2[4] / 2.0**32 + st2[5] / 2.0**64]
                print("  triple:", [repr(x) for x in nums])
                print("  oracle:", [repr(x) for x in ORACLE])
                print("  match:", all(abs(a - b) < 1e-15 for a, b in zip(nums, ORACLE)))
    # also print first draws of each variant for eyeballing
    for name, init in seed_variant("s", seed):
        si = init
        d = []
        for _ in range(4):
            out, si = pcg32_next(si)
            d.append(out)
        print(name, "first draws:", [hex(x) for x in d])


if __name__ == "__main__":
    main()
