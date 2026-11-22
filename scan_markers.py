#!/usr/bin/env python3
"""Obfuscation-marker regex scan for deobfuscated Prometheus output.

Flags residual machine artifacts a human reader should never see:
  - VM/CFF register-soup patterns (nil pre-init chains, register copies)
  - dispatcher scaffolding (state variables, goto labels)
  - obfuscator-level helpers (string pools, packed ints, bit ops on packed data)
  - giant machine-style local declarations
"""
import re
import sys

RULES = [
    (r"\bgetfenv\b", "getfenv (env probing)"),
    (r"\bsetfenv\b", "setfenv (env swapping)"),
    (r"bit\s*\.\s*(band|bor|bxor|lshift|rshift|arshift)", "bit32 ops (packed-int VM)"),
    (r"\bstring\s*\.\s*char\s*\(", "string.char builder"),
    (r"\\x[0-9a-fA-F]{2}", "hex-escaped string data"),
    (r"\\[0-9]{3}", "octal-escaped string data"),
    (r"\bLPH_[A-Za-z0-9]+", "LPH obfuscator labels"),
    # `while true do` alone is legitimate user code (mid-body break loops);
    # flag only the dispatcher idiom: a state variable compared against
    # consecutive numeric literals inside the loop head region
    (r"\bwhile\s+true\s+do\b(?s:.{0,400}?\bif\s+\w+\s*[<>=]=?\s*\d+\s*then)", "while-true dispatcher (numeric state)"),
    (r"::\w+::", "goto label (dispatcher)"),
    (r"\bgoto\s+\w+", "goto statement (dispatcher)"),
    (r"\bEnum\b", "Roblox Enum probing"),
    (r"\bgame\s*:\s*GetService\b", "GetService probing"),
    (r"v\d+\s*=\s*nil\s*;\s*v\d+\s*=\s*v\d+\s*;", "nil pre-init chain"),
    (r"\b_\w+\s*=\s*\{", "obfuscator pool table"),
    (r"\[\[\s*-?\d+\s*\]\]", "long-bracket packed data"),
]

def scan(path):
    with open(path, "r", errors="replace") as f:
        src = f.read()
    hits = []
    for pat, label in RULES:
        for m in re.finditer(pat, src):
            line = src[:m.start()].count("\n") + 1
            hits.append((line, label, m.group(0)[:40]))
    return hits

if __name__ == "__main__":
    bad = 0
    for path in sys.argv[1:]:
        hits = scan(path)
        status = "CLEAN" if not hits else f"{len(hits)} HIT(S)"
        print(f"{path}: {status}")
        for line, label, txt in hits:
            print(f"  L{line}: {label} [{txt}]")
            bad += 1
    sys.exit(1 if bad else 0)
