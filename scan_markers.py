#!/usr/bin/env python3
"""Obfuscation-marker regex scan for deobfuscated Prometheus output.

Flags residual machine artifacts a human reader should never see:
  - VM/CFF register-soup patterns (nil pre-init chains, register copies)
  - dispatcher scaffolding (state variables, goto labels)
  - obfuscator-level helpers (string pools, packed ints, bit ops on packed data)
  - giant machine-style local declarations
  - unfolded single-use / redefined alias variables (a3 = print; a3(...))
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

# ---------------------------------------------------------------- alias rules
# `local a3 = print` / `a3 = print` wrapper chains must be folded away: the
# alias def disappears and every read becomes the aliased value directly.

WRITE_LINE = re.compile(r"^[ \t]*(?:local[ \t]+)?([A-Za-z_]\w*)[ \t]*=[ \t]*(.*?)[ \t]*$")
BARE_VALUE = re.compile(r"^[A-Za-z_]\w*(?:\.[A-Za-z_]\w*)*$")
NAME_RE = re.compile(r"[A-Za-z_]\w*")


def alias_violations(src):
    """Detect unfolded alias variables.

    A name qualifies when EVERY write to it assigns the same bare
    (dotted) value and that value itself is never written and never a
    declared local - i.e. a stable global/library read like print or
    table.concat. Two violations are possible:
      redefined  - the same alias assigned the same value 2+ times
      single-use - the name occurs exactly #defs + 1 times, so one lone
                   read remains that should have been inlined
    """
    violations = []
    writes = {}
    for line in src.split("\n"):
        m = WRITE_LINE.match(line)
        if m:
            rest = m.group(2).strip()
            bare = bool(BARE_VALUE.fullmatch(rest))
            writes.setdefault(m.group(1), []).append((rest, bare, line.strip()))
    # any other write form (compound ops, for headers, function statements)
    # makes the name mixed: skip it entirely
    for m in re.finditer(r"^[ \t]*([A-Za-z_]\w*)[ \t]*\+=", src, re.M):
        writes.setdefault(m.group(1), []).append(("<compound>", False, ""))
    for m in re.finditer(r"\bfor[ \t]+([A-Za-z_]\w*)[ \t]*=", src):
        writes.setdefault(m.group(1), []).append(("<forvar>", False, ""))
    for m in re.finditer(r"\bfunction[ \t]+([A-Za-z_]\w*)[ \t]*(?:\.|\()", src):
        writes.setdefault(m.group(1), []).append(("<funcdef>", False, ""))
    locals_decl = set(re.findall(r"\blocal[ \t]+function[ \t]+([A-Za-z_]\w*)", src))
    locals_decl |= set(re.findall(r"\blocal[ \t]+(?!function\b)([A-Za-z_]\w*)", src))
    # function parameters are bindings too: `local l2 = h2.gsub` with h2 a
    # parameter is a method extraction, not a stable-global alias
    for m in re.finditer(r"\bfunction\b[^()\n]*\(([^()\n]*)\)", src):
        for nm in m.group(1).split(","):
            nm = nm.strip()
            if re.fullmatch(r"[A-Za-z_]\w*", nm):
                locals_decl.add(nm)
    for name, ds in writes.items():
        if not ds or not all(bare for _, bare, _ in ds):
            continue  # some write is not a bare alias: mixed register, keep
        vals = set(rest for rest, _, _ in ds)
        if len(vals) != 1:
            continue  # same name, different values: legitimately kept
        val = ds[0][0]
        root = val.split(".")[0]
        # the value must itself be a stable read: never written, and for
        # bare names never a declared local (dotted roots: table/string/...)
        if val in writes or val in locals_decl or root in writes or root in locals_decl:
            continue
        if len(ds) >= 2:
            line = src[:src.index(ds[1][2])].count("\n") + 1 if ds[1][2] else 0
            violations.append((line, "alias: redefined %s = %s x%d" % (name, val, len(ds))))
        else:
            occurrences = len(re.findall(r"\b%s\b" % re.escape(name), src))
            if occurrences == len(ds) + 1:
                line = src[:src.index(ds[0][2])].count("\n") + 1 if ds[0][2] else 0
                violations.append((line, "alias: single-use %s = %s not inlined" % (name, val)))
    return violations


def scan(path):
    with open(path, "r", errors="replace") as f:
        src = f.read()
    hits = []
    for pat, label in RULES:
        for m in re.finditer(pat, src):
            line = src[:m.start()].count("\n") + 1
            hits.append((line, label, m.group(0)[:40]))
    for line, label in alias_violations(src):
        hits.append((line, label, ""))
    hits.sort(key=lambda h: h[0])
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
