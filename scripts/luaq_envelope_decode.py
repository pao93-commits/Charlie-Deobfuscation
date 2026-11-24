#!/usr/bin/env python3
"""Decode a LUAQ_RAW_V1 streamed envelope the way the luaq client does.

The client's envelope parser (root.2.1, `msg_luaq_stream_raw` in the
deobfuscated tree) validates, in order:
  1. total size >= 16
  2. magic: bytes[0:12] == "LUAQ_RAW_V1\\0"
  3. length fields: bytes[12:16] with the 256 / 65536 / 16777216 scale flags
     (minimum 8192, 4-byte-aligned) consistent with the actual size
  4. the header / region table that follows
then hands the body to the sealed loader (the loadstring re-entry path of the
already-deobfuscated runtime) -- that body is "the code that runs on the
client".

Usage: luaq_envelope_decode.py <envelope.bin> [--out body_file]
"""
import sys

MAGIC = b"LUAQ_RAW_V1\x00"


def decode(blob: bytes):
    info = {"size": len(blob), "ok": True, "errors": []}
    if len(blob) < 16:
        info["ok"] = False
        info["errors"].append("Luaq stream raw envelope (size < 16)")
        return info, b""
    if blob[:12] != MAGIC:
        info["ok"] = False
        info["errors"].append("Luaq stream raw envelope (bad magic)")
        return info, b""
    info["magic"] = blob[:12].decode("latin-1").rstrip("\x00")
    # length field: little-endian u32 at 12..16 (scale-flag encoding)
    ln = int.from_bytes(blob[12:16], "little")
    info["declared_length"] = ln
    # body = everything after the 16-byte preamble (magic + length);
    # the header/region table and the streamed code live here
    body = blob[16:]
    info["body_offset"] = 16
    info["body_size"] = len(body)
    # split body into region frames if it looks like the mock/region layout
    frames = []
    i = 0
    while i < len(body):
        if body[i:i + 6] == b"REGION" and i + 10 <= len(body):
            rid = int.from_bytes(body[i + 6:i + 10], "little")
            frames.append(("region", rid, body[i:i + 10]))
            i += 42  # 10-byte frame + 32-byte digest in the mock layout
        else:
            break
    info["region_frames"] = len(frames)
    return info, body


def main():
    if len(sys.argv) < 2:
        print(__doc__)
        return 2
    blob = open(sys.argv[1], "rb").read()
    info, body = decode(blob)
    print("envelope:", info)
    print("body hex (first 256):", body[:256].hex())
    txt = body.decode("latin-1")
    printable = "".join(c if 32 <= ord(c) < 127 else "." for c in txt[:400])
    print("body ascii (first 400):", printable)
    if "--out" in sys.argv:
        out = sys.argv[sys.argv.index("--out") + 1]
        with open(out, "wb") as f:
            f.write(body)
        print("body saved:", out, len(body), "bytes")
    return 0 if info["ok"] else 1


if __name__ == "__main__":
    sys.exit(main())
