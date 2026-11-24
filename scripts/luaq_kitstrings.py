#!/usr/bin/env python3
"""luaq_kitstrings.py -- offline decryptor for the Luaq v2.8.1 kit string
constants.

The kit factory's string decoder k(N) works in two stages:
  1. base-93 big-number arithmetic decode (custom 93-char alphabet, digits
     processed in pairs, accumulator emitted little-endian in 1- or 2-byte
     chunks -- exactly replicating the original's double-precision-safe
     arithmetic, here with exact Python integers)
  2. position-dependent XOR: plain[i] = xor(raw[i], (c3 + i*c2) % 256)

Stage-2 parameters (c2, c3) and the base-93 payload for each of the 60 kit
strings were extracted from the kit factory source (work/luaq/parts/
item_18_slot29.luau) into work/luaq/kit_strings_enc.json.

Output: work/luaq/kit_strings.json (index -> plaintext) + stdout listing.
"""
import json, pathlib

ROOT = pathlib.Path(__file__).resolve().parent.parent
DATA = ROOT / 'work' / 'luaq' / 'kit_strings_enc.json'
OUT = ROOT / 'work' / 'luaq' / 'kit_strings.json'

def base93_decode(s, alpha):
    L = {alpha[i]: i for i in range(93)}
    k, G = 0, 1
    out = []
    n = len(s)
    I = n - n % 2
    u = I - I % 4
    # 4-char groups = two digit-pairs
    for F in range(1, u + 1, 4):           # Lua 1-based; chars F..F+3
        for start in (F, F + 2):
            P = L[s[start - 1]]
            V = L[s[start]]
            P = P + V * 93
            k = k + P * G
            G = G * (8192 if (P % 8192 > 456) else 16384)
            if G >= 65536:
                out.append(k % 256)
                out.append((k // 256) % 256)
                k = k // 65536
                G = G // 65536
            else:
                out.append(k % 256)
                k = k // 256
                G = G // 256
    if u < I:                              # one leftover digit-pair
        P = L[s[u]]
        V = L[s[u + 1]]
        P = P + V * 93
        k = k + P * G
        G = G * (8192 if (P % 8192 > 456) else 16384)
        if G >= 65536:
            out.append(k % 256)
            out.append((k // 256) % 256)
            k = k // 65536
            G = G // 65536
        else:
            out.append(k % 256)
            k = k // 256
            G = G // 256
    if I < n:                              # single trailing digit
        P = L[s[-1]]
        final = k + P * G
        if G == 1 or final > 255:
            raise ValueError('invalid trailing digit')
        out.append(final)
    elif k != 0 or (G == 128 and L[s[I - 1]] + L[s[I - 2]] * 93 < 93):
        # (parity check from the original; only meaningful for even lengths)
        pass
    return bytes(out)

def xor_decrypt(raw, c2, c3):
    out = bytearray()
    for i, byte in enumerate(raw, start=1):
        out.append(byte ^ ((c3 + i * c2) % 256))
    return bytes(out)

def main():
    data = json.loads(DATA.read_text())
    alpha, entries = data['alphabet'], data['entries']
    results = {}
    for idx, (s, c2, c3) in enumerate(entries, start=1):
        raw = base93_decode(s, alpha)
        plain = xor_decrypt(raw, c2, c3)
        try:
            text = plain.decode('utf-8')
        except UnicodeDecodeError:
            text = repr(plain)
        results[idx] = text
    OUT.write_text(json.dumps(results, indent=1, ensure_ascii=False))
    for idx in sorted(results, key=int):
        print(f'k({idx}) = {results[idx]!r}')

if __name__ == '__main__':
    main()
