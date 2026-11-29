#!/usr/bin/env python3
"""Attachment round 4: classify VM family per sample from structural signatures."""
import os, re, sys

REPO = "/home/z/my-project/Charlie-Deobfuscation"
ATT = os.path.join(REPO, "samples", "attachments")

SAMPLES = [
    ("loader.txt", "v15.2"),
    ("celsius_loader_d5ff19110097666f3a7f6976.lua.txt", "v15.2"),
    ("bf_main.lua.txt", "v15.2"),
    ("BloxFruits.lua.txt", "v15.2"),
    ("Loader.lua.txt", "v15.2"),
    ("05428ed688449c08c4add287c3b6e75e7af43df1ecfd5d7547003e00c94e267b.txt", "v15.0"),
    ("d5ff19110097666f3a7f6976789f90bf9c81deae1bce81f97194c0df5044edda.txt", "v15.0"),
    ("v14.9.txt", "v14.9"),
    ("v14.8.txt", "v14.8"),
]

SIGS = {
    "familyA_maker": re.compile(r"function\(T,D,D,h,x,J,J,u,Q,Q,S,E,E,E,m,b,w,R\)"),
    "familyA_maker_any": re.compile(r"function\(\w+,\w+,\w+,(\w+),(\w+),(\w+),(\w+),(\w+),(\w+),(\w+),(\w+),(\w+),(\w+),(\w+),(\w+),(\w+),(\w+),(\w+),(\w+)\)"),
    "decompressor": re.compile(r"4,\s*6,\s*64,\s*4,\s*14,\s*4,\s*16,\s*3,\s*3,\s*8,\s*8"),
    "loadstring_ref": re.compile(r"\bloadstring\b"),
    "getgenv": re.compile(r"\bgetgenv\b"),
    "dispL1": re.compile(r"local\s+(\w+)=\1\[(\w+)\];"),
    "getfenv": re.compile(r"=getfenv\(\)"),
    "roblox_api": re.compile(r"\b(GetService|Players|RunService|ReplicatedStorage|UserInputService|CoreGui|HttpService|Vector3\.new|UDim2\.new|Color3\.new|Instance\.new|game:)\b"),
    "tail_entry": re.compile(r"\}\)\s*\):\s*([\w_]+)\s*\(\s*(\.\.\.?)\s*\)\s*;?\s*$"),
}

for name, ver in SAMPLES:
    p = os.path.join(ATT, name)
    data = open(p, "rb").read()
    text = data.decode("utf-8", "replace")
    n = len(text)
    hits = {}
    for k, rx in SIGS.items():
        m = rx.findall(text)
        hits[k] = (len(m), (m[0] if m and k == "tail_entry" else ""))
    # dispatch loop head candidates: `local X=ARR[Y];` near level
    loops = re.findall(r"local (\w+)=(\w+)\[\w+\];", text)
    entry = re.search(r"\}\)\s*\):\s*([\w_]+)\s*\(", text[-3000:])
    wrap = re.search(r"return\s*\(function\(\.\.\.\)", text[:200])
    outer_arg = ""
    if wrap:
        m = re.search(r'\)\s*\(\s*"([^"]+)"\s*\)\s*$', text[-300:])
        outer_arg = m.group(1) if m else "?"
    print(f"== {name} ({ver}, {n}B)")
    print(f"   entry={entry.group(1) if entry else '?'}  outer_wrap={'YES arg='+outer_arg if wrap else 'no'}")
    for k in ("familyA_maker", "decompressor", "loadstring_ref", "getgenv", "getfenv", "roblox_api"):
        c = hits[k][0]
        if c:
            print(f"   {k}: {c}")
    # show top loop-head variable patterns
    from collections import Counter
    cc = Counter(f"{a}={b}[" for a, b in loops)
    top = cc.most_common(6)
    print("   loopheads:", " ".join(f"{k}x{c}" for k, c in top))
