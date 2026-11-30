#!/usr/bin/env python3
"""v151 pool analyzer: structural analysis of captured Family B bytecode
pools (no execution, instant). Identifies: varint streams, string regions,
proto boundaries. Fast-DECODE RULE compliant (static analysis only).
"""
import struct
import sys
from pathlib import Path

RUNS = Path("/home/z/my-project/Charlie-Deobfuscation/work/v151/runs")


def load(stem, idx):
    cands = sorted(RUNS.glob(f"{stem}_pool_{idx}_*.hex"))
    if not cands:
        raise FileNotFoundError(f"{stem} pool#{idx}")
    return bytes.fromhex(cands[0].read_text().strip())


def analyze(name, data):
    n = len(data)
    print(f"== {name}: {n} bytes")
    # byte histogram
    hist = [0] * 256
    for b in data:
        hist[b] += 1
    zero = hist[0]
    ge128 = sum(hist[128:])
    print(f"  zero bytes: {zero} ({zero/n:.1%}), bytes>=128: {ge128} ({ge128/n:.1%})")
    # top-10 bytes
    top = sorted(range(256), key=lambda i: -hist[i])[:10]
    print("  top bytes:", [(i, hist[i]) for i in top])
    # header: first 64 bytes
    print("  head64:", data[:64].hex())
    # ASCII strings >=6 printable chars
    import re
    strs = [m.group(0) for m in re.finditer(rb"[\x20-\x7e]{6,}", data)]
    print(f"  ascii runs >=6: {len(strs)}")
    for s in strs[:15]:
        print("   ", s[:80])
    # u32 LE interpretation of first 8 words
    print("  u32le[0:8]:", struct.unpack("<8I", data[:32]))
    print("  u32be[0:8]:", struct.unpack(">8I", data[:32]))


if __name__ == "__main__":
    stem = sys.argv[1] if len(sys.argv) > 1 else "390ea6acb88b8f9f"
    for idx in (2, 3):
        try:
            analyze(f"{stem} pool#{idx}", load(stem, idx))
        except Exception as e:
            print(f"pool#{idx}: {e}")
