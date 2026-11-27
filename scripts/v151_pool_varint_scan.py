#!/usr/bin/env python3
"""Test 128-bias varint decoding of captured pools (static, instant).
VM reader pattern from sample source: byte <128 = small/terminator,
byte >=128 = biased data unit (-128), multi-byte: (b1-128)*16384 +
(b2-128)*128 + (b3-128) style (7 bits per byte, 128 bias).
"""
import sys
from pathlib import Path

RUNS = Path("/home/z/my-project/Charlie-Deobfuscation/work/v151/runs")


def load(stem, idx):
    cands = sorted(RUNS.glob(f"{stem}_pool_{idx}_*.hex"))
    return bytes.fromhex(cands[0].read_text().strip())


def scan(stem, idx):
    data = load(stem, idx)
    n = len(data)
    print(f"== {stem} pool#{idx} ({n}B)")
    # how does the VM READ it? positions matter. Check a sliding window:
    # fraction of bytes <128 in the first 4KB
    for off in (0, 1024, 4096, 16384, 65536):
        w = data[off:off + 64]
        print(f"  @{off}: {sum(1 for b in w if b < 128)}/64 below-128")
        print("   ", w[:32].hex())
    # biased-value histogram for bytes >=128
    from collections import Counter
    c = Counter(b - 128 for b in data if b >= 128)
    print("  top biased values (>=128 bytes):", c.most_common(12))
    c2 = Counter(b for b in data if b < 128)
    print("  top raw <128 bytes:", c2.most_common(12))


if __name__ == "__main__":
    stem = sys.argv[1] if len(sys.argv) > 1 else "390ea6acb88b8f9f"
    for idx in (2, 3):
        scan(stem, idx)
