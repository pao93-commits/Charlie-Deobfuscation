#!/usr/bin/env python3
"""Attachment round 4: hash the new uploads, classify version, dedupe vs corpus."""
import hashlib, os, re, sys

REPO = "/home/z/my-project/Charlie-Deobfuscation"
UP = "/home/z/my-project/upload"
ATT = os.path.join(REPO, "samples", "attachments")

NEW = [
    "loader.txt",
    "v14.9.txt",
    "05428ed688449c08c4add287c3b6e75e7af43df1ecfd5d7547003e00c94e267b.txt",
    "celsius_loader_d5ff19110097666f3a7f6976.lua.txt",
    "v14.8.txt",
    "bf_main.lua.txt",
    "d5ff19110097666f3a7f6976789f90bf9c81deae1bce81f97194c0df5044edda.txt",
    "BloxFruits.lua.txt",
    "Loader.lua.txt",
]

def ver_of(text):
    m = re.search(r"Luraph Obfuscator v([0-9.]+)", text[:400])
    return m.group(1) if m else "?"

rows = []
for name in NEW:
    src = os.path.join(UP, name)
    data = open(src, "rb").read()
    sha = hashlib.sha256(data).hexdigest()[:16]
    md5 = hashlib.md5(data).hexdigest()[:8]
    try:
        head = data[:400].decode("utf-8", "replace")
    except Exception:
        head = ""
    ver = ver_of(head)
    rows.append((name, ver, len(data), sha, md5))

# corpus index: sha16 -> (dir, file)
corpus = {}
for d in sorted(os.listdir(os.path.join(REPO, "samples"))):
    dd = os.path.join(REPO, "samples", d)
    if not os.path.isdir(dd):
        continue
    for f in os.listdir(dd):
        p = os.path.join(dd, f)
        if not os.path.isfile(p):
            continue
        try:
            data = open(p, "rb").read()
            corpus.setdefault(hashlib.sha256(data).hexdigest()[:16], []).append(f"{d}/{f}")
        except Exception:
            pass

print(f"{'upload':62s} {'ver':6s} {'bytes':>9s} {'sha16':16s} corpus-hit")
for name, ver, size, sha, md5 in rows:
    hit = ",".join(corpus.get(sha, ["NEW"]))
    print(f"{name:62s} {ver:6s} {size:9d} {sha:16s} {hit}")
