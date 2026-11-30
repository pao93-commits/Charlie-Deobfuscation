#!/usr/bin/env python3
"""v151_extract_capture.py -- extract LSRC (loadstring payload) and PBUF
(bytecode buffer vararg) hex blobs from a v15 minrun out.txt.

Usage: v151_extract_capture.py <out.txt> <outdir> <stem>
Writes: <outdir>/<stem>_inner.lua   (payload source)
        <outdir>/<stem>_pbuf.bin    (bytecode vararg, raw bytes)
        <outdir>/<stem>_capture.json (lengths + provenance)
"""
import json
import os
import re
import sys


def main():
    out_path, outdir, stem = sys.argv[1], sys.argv[2], sys.argv[3]
    text = open(out_path, "rb").read().decode("latin1")
    ls = re.findall("\x00LOADSTRING\x00n=(\\d+) len=(\\d+) name=(.*)", text)
    pbufs = re.findall("\x00PAYLOAD-BUF\x00i=(\\d+) len=(\\d+)", text)
    if not ls:
        sys.exit("no LOADSTRING capture in " + out_path)
    os.makedirs(outdir, exist_ok=True)
    # largest payload = the VM payload (inner machine)
    n = max(ls, key=lambda x: int(x[1]))[0]
    m = re.search("\x00LSRC" + n + "\x00([0-9a-f]+)", text)
    if not m:
        sys.exit("no LSRC" + n + " blob")
    src = bytes.fromhex(m.group(1))
    inner = os.path.join(outdir, stem + "_inner.lua")
    with open(inner, "wb") as f:
        f.write(src)
    info = {"loadstrings": [(a, b, c) for a, b, c in ls],
            "payload_len": len(src), "pbufs": [(a, b) for a, b in pbufs]}
    if pbufs:
        i = pbufs[0][0]
        mb = re.search("\x00PBUF" + i + "\x00([0-9a-f]+)", text)
        if mb:
            buf = bytes.fromhex(mb.group(1))
            pb = os.path.join(outdir, stem + "_pbuf.bin")
            with open(pb, "wb") as f:
                f.write(buf)
            info["pbuf_len"] = len(buf)
            info["pbuf_file"] = pb
    jp = os.path.join(outdir, stem + "_capture.json")
    with open(jp, "w") as f:
        json.dump(info, f, indent=2)
    print(json.dumps(info, indent=2)[:600])


if __name__ == "__main__":
    main()
