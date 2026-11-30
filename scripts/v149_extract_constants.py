#!/usr/bin/env python3
"""Extract the deserialized program's string constant pool from a vmstate run.

Reads [vmread] lines (escaped-byte format from the runner's esc_bytes), decodes
them, dedupes, and writes work/v149/vm_constants/<stem>_constants.txt.

Usage: python3 scripts/v149_extract_constants.py <stem> [run_output.txt]
"""
import os
import re
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
RUNS = os.path.join(REPO, "work", "v149", "runs")
OUTD = os.path.join(REPO, "work", "v149", "vm_constants")


def unescape(s):
    out = bytearray()
    i = 0
    while i < len(s):
        c = s[i]
        if c == "\\" and i + 1 < len(s):
            m = re.match(r"\\(\d{1,3})", s[i:])
            if m:
                out.append(int(m.group(1)))
                i += len(m.group(1)) + 1
                continue
        out.append(ord(c) if ord(c) < 256 else 63)
        i += 1
    return bytes(out)


def main():
    stem = sys.argv[1]
    run = sys.argv[2] if len(sys.argv) > 2 else os.path.join(RUNS, f"{stem}_vmstate.txt")
    t = open(run, encoding="utf8", errors="surrogateescape").read()
    lines = t.splitlines()
    # collect unique constants in first-seen order
    order = []
    seen = set()
    raw_map = {}
    for l in lines:
        m = re.match(r"\[vmread\] (\S+) r(\d) len=(\d+) (.*)$", l)
        if not m:
            continue
        meth, ri, ln, payload = m.group(1), m.group(2), int(m.group(3)), m.group(4)
        # payload starts after 'len=N ' -- but esc_bytes output may contain spaces
        # (kept literal for 32..126). Re-derive from the raw line after 'len=<n> '.
        idx = l.find(f" len={ln} ")
        raw = l[idx + len(f" len={ln} "):] if idx >= 0 else payload
        data = unescape(raw)
        if len(data) != ln:
            # esc_bytes kept printable chars literal; unescape handles that
            pass
        if ln >= 3 and data not in seen:
            seen.add(data)
            order.append((meth, ln, data))
    os.makedirs(OUTD, exist_ok=True)
    outp = os.path.join(OUTD, f"{stem}_constants.txt")
    with open(outp, "w", encoding="utf8") as f:
        f.write(f"v14.9 deserialized program constant pool: {stem}\n")
        f.write(f"source: {os.path.basename(run)} ({len([x for x in lines if x.startswith('[vmread]')])} [vmread] lines)\n")
        f.write(f"unique constants (>=3 bytes): {len(order)}\n\n")
        for i, (meth, ln, data) in enumerate(order):
            try:
                text = data.decode("utf8")
                printable = all(ch.isprintable() or ch in "\t\n\r" for ch in text)
            except UnicodeDecodeError:
                text, printable = None, False
            if text is not None and printable:
                f.write(f"{i:4d} [{meth}] len={ln} utf8: {text[:160]}\n")
            else:
                f.write(f"{i:4d} [{meth}] len={ln} hex: {data[:80].hex()}\n")
    print(f"WROTE {outp}: {len(order)} unique constants")
    # print the utf8 ones for quick review
    for i, (meth, ln, data) in enumerate(order):
        try:
            text = data.decode("utf8")
            printable = all(ch.isprintable() or ch in "\t\n\r" for ch in text)
        except UnicodeDecodeError:
            continue
        if printable:
            print(f"  {i:4d} len={ln}: {text[:100]!r}")


if __name__ == "__main__":
    main()
