#!/usr/bin/env python3
"""m74_stage.py -- stage the m74 program stream for the lift:
1. Cross-check the anti-tamper reconstruction's magic constants against the
   instruction stream (varint-encoded operands).
2. Per-proto instruction ranges from the offsets table + opcode histogram.
"""
import json, struct

STREAM = '/home/z/my-project/work/m74/prog_stream.bin'

# magic constants from upload/sample.functions.lua.txt (the v15.2 anti-tamper)
MAGIC = [155143485, 163765964, 359035596, 31681090, 104699705, 474145437,
         267353760, 516868645, 86536559, 292564901, 464812286, 320371886,
         165228401, 494170237, 339026752, 3464190393, 3705733664, 463920505,
         4538033, 3404656174, 241243583, 577049, 212430385, 1006039, 744579,
         32062771, 450929, 45066095, 876745, 202368335, 59493, 9803481,
         1029811, 17017523, 59693, 174592967, 983755, 253780767, 44061,
         51848037, 144101, 245390531, 384485, 147565221, 859101, 162122441,
         704495, 209532761, 268435456, 10746]

OFFSETS = {1:102307,2:1868,3:107320,4:2250,5:95655,6:144653,7:27374,8:80255,9:109101,
10:115294,11:108893,12:95469,13:107338,14:109175,15:114670,16:94451,17:114889,18:114700,
19:102336,20:20000,21:415571865,22:95712,23:1841,24:27344,25:20136,26:83201,27:94389,
28:2201,29:116652,30:415541707,31:1846,32:80238,33:115059,34:116803,35:27431,36:94418,
37:94140,38:94178,39:94398,40:115249}

def num(b, p):
    a = b[p]
    if a < 128:
        return a, p + 1
    a -= 128
    c = b[p + 1]
    if c < 128:
        return a + c * 128, p + 2
    c -= 128
    d = b[p + 2]
    if d < 128:
        return a * 128 + c + d * 16384, p + 3
    return a + c * 128 + (d - 128) * 16384 + b[p + 3] * 2097152, p + 4

def encode_varint(v):
    # inverse of num()'s 4-byte form (and 1/2/3-byte forms)
    if v < 128:
        return bytes([v])
    # try 2-byte: a + c*128, a in [0,127], c in [0,127] -> max 16383
    if v < 16384:
        a = v % 128
        c = v // 128
        return bytes([a + 128, c])
    if v < 2097152:
        # 3-byte: a*128 + c + d*16384, a,c in [0,127], d in [0,127]
        d = v // 16384
        rem = v - d * 16384
        a = rem // 128
        c = rem - a * 128
        return bytes([a + 128, c + 128, d])
    # 4-byte: a + c*128 + (d-128)*16384 + e*2097152, a,c,d-1 in [0,127], e in [0,255]
    e = min(255, v // 2097152)
    rem = v - e * 2097152
    if rem < 0:
        e -= 1
        rem = v - e * 2097152
    d = 128 + rem // 16384
    rem2 = rem - (d - 128) * 16384
    c = 128 + rem2 // 128
    a = rem2 % 128
    return bytes([a + 128, c, d, e])

def roundtrip_check():
    b = open(STREAM, 'rb').read()
    for v in (0, 5, 127, 128, 1000, 10746, 65536, 155143485, 359035596, 536870911):
        enc = encode_varint(v)
        dec, _ = num(enc, 0)
        assert dec == v, (v, dec)
    print('varint roundtrip: ok')

def magic_search():
    b = open(STREAM, 'rb').read()
    hits = {}
    for v in MAGIC:
        cnt = 0
        for enc in (encode_varint(v) if v <= 536870911 else b'',
                    struct.pack('<I', v) if v < 4294967296 else b''):
            if not enc:
                continue
            pos = 0
            while True:
                i = b.find(enc, pos)
                if i < 0:
                    break
                cnt += 1
                pos = i + 1
        hits[v] = cnt
    found = {v: c for v, c in hits.items() if c > 0}
    print('magic constants found in stream (as varint operands):')
    for v, c in sorted(found.items(), key=lambda kv: -kv[1]):
        print('  %12d x%d' % (v, c))
    print('not found:', [v for v, c in hits.items() if c == 0])
    return found

def proto_ranges():
    b = open(STREAM, 'rb').read()
    n = len(b)
    sorted_offs = sorted(set(OFFSETS.values()))
    in_range = [o for o in sorted_offs if o < n]
    print('\nper-proto instruction ranges (offset -> next offset):')
    ranges = {}
    for i, o in enumerate(in_range):
        nxt = in_range[i + 1] if i + 1 < len(in_range) else n
        ranges[o] = nxt - o
        print('  off=%-7d span=%-7d first bytes: %s' %
              (o, nxt - o, ' '.join('%02x' % x for x in b[o:o + 10])))
    # opcode histogram: treat first byte of every 1st position after known
    # op boundaries is unknowable without the ISA; do a global byte histogram
    # of "opcode-like" lead bytes at all offsets + adjacent byte
    from collections import Counter
    lead = Counter()
    for o in in_range:
        lead[b[o]] += 1
    print('\nlead-byte histogram at proto offsets:')
    for v, c in lead.most_common(12):
        print('  %02x (%d): %d' % (v, v, c))
    # sanity: which offsets are out of stream range
    out_of_range = [o for o in sorted_offs if o >= n]
    print('offsets beyond stream end (specials):', out_of_range)
    json.dump({str(k): v for k, v in ranges.items()},
              open('/home/z/my-project/work/m74/proto_ranges.json', 'w'))

if __name__ == '__main__':
    roundtrip_check()
    magic_search()
    proto_ranges()
