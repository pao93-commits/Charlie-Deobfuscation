#!/usr/bin/env python3
"""devirt_gate.py -- the all-scans gate for every committed output file.

Scans (per file):
  1. syntax       bin/luau-ast must parse the file (rc==0)
  2. comments     .devirt.luau files must contain ZERO comment lines
  3. placeholders no TODO/XXX/【】/待补充/undefined/NaN tokens
  4. overspread   no over-spread temp chains (single-use copies, split
                  arithmetic, chained temps) -- `local a=6; local b=7;
                  local c=a+b; print(c)` must be folded to `print(a+b)`
  5. cff          no dispatcher-loop control-flow-flattening residue in
                  .devirt.luau (while-true + pc dispatch patterns)
  6. renameable   flag single-char locals + obfuscator-reserved names in
                  .devirt.luau (all identifiers must be renameable)

File classes:
  *.devirt.luau  -> all scans
  *.deobf.luau   -> syntax + placeholders (deob chunks may keep vendor comments)

Exit code 0 iff zero ERROR findings. WARN findings are reported only.

Usage: devirt_gate.py <path>...   (files or dirs, .luau/.lua inside)
"""
import os
import re
import subprocess
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
LUAU_AST = os.path.join(REPO, "bin", "luau-ast")

PLACEHOLDER_RE = re.compile(
    r"\b(TODO|FIXME|XXX|HACK)\b|【|】|待补充|待完成|\bundefined\b|\bNaN\b|__PLACEHOLDER__")
CFF_PATTERNS = [
    re.compile(r"while\s+true\s+do[\s\S]{0,4000}?\bpc\s*==", re.I),
    re.compile(r"while\s+true\s+do[\s\S]{0,4000}?state\s*==\s*\d", re.I),
    re.compile(r"\bop\b\s*=\s*\w+\[\s*\w*pc", re.I),
    re.compile(r"dispatch\s*\(\s*\w*\s*\)\s*;", re.I),
    re.compile(r"--\s*\[\s*\[\s*pc\b"),
]
SINGLE_CHAR_LOCAL = re.compile(r"^\s*local\s+([a-zA-Z])\b(?!\s*=)")
RESERVED_NAMES = {"V", "M", "C", "j", "z", "L", "e", "u", "q", "s", "T", "B",
                  "P", "E", "O", "J", "S", "H", "X", "R", "g", "n", "a",
                  "LPH", "LPHDEOB1", "LPHNOENV"}

# ---------- scan 4: over-spreading ----------

TOK = r"[A-Za-z_][A-Za-z0-9_]*"


def _strip_strings_and_comments(src):
    out = []
    i, n = 0, len(src)
    depth_long = 0
    while i < n:
        c = src[i]
        if depth_long:
            m = re.match(r"\]=\]", src[i:])
            if m:
                depth_long -= 1
                i += 3
            else:
                i += 1
            continue
        if src.startswith("[[", i) or re.match(r"\[=\[", src[i:]):
            m = re.match(r"\[=*\[", src[i:])
            eq = m.group(0)
            depth_long += 1
            i += len(eq)
            out.append(" ")
            continue
        if c == '"' or c == "'":
            q = c
            i += 1
            while i < n:
                if src[i] == "\\":
                    i += 2
                    continue
                if src[i] == q:
                    i += 1
                    break
                i += 1
            out.append(" STR ")
            continue
        if src.startswith("--", i):
            m = re.match(r"--\[=*\[", src[i:])
            if m:
                eq = m.group(0)[2:]
                close = eq.replace("[", "]")
                j = src.find(close, i)
                i = (j + len(close)) if j != -1 else n
            else:
                j = src.find("\n", i)
                i = j if j != -1 else n
            out.append(" ")
            continue
        out.append(c)
        i += 1
    return "".join(out)


def scan_overspread(src):
    """Find temp chains that the compaction pass must fold. ERROR = the
    classic banned shape: a local initialized from another local (or from
    arithmetic over two locals) and used exactly once later."""
    findings = []
    text = _strip_strings_and_comments(src)
    lines = text.split("\n")

    # assignments: name -> expr
    local_defs = {}          # name -> list of (lineno, expr)
    use_count = {}           # name -> uses outside its own def line
    for ln, line in enumerate(lines, 1):
        s = line.strip()
        m = re.match(rf"local\s+({TOK})\s*=\s*(.+?)(\s*;)?$", s)
        if m:
            name, expr = m.group(1), m.group(2).strip()
            local_defs.setdefault(name, []).append((ln, expr))
        for name in re.findall(TOK, s):
            if name in ("and", "or", "not", "local", "function", "end",
                        "then", "do", "else", "elseif", "if", "while",
                            "for", "in", "return", "nil", "true", "false"):
                continue
            use_count[name] = use_count.get(name, 0) + 1

    # subtract def-line occurrences of the name itself
    uses = {k: max(0, v - len(local_defs.get(k, []))) for k, v in use_count.items()}

    for name, defs in local_defs.items():
        if len(defs) != 1:
            continue          # reassigned names are not foldable temps
        ln, expr = defs[0]
        if uses.get(name, 0) != 1:
            continue          # only single-use temps must fold
        if expr.strip() == "nil":
            continue          # trace placeholder, reported as a warn below
        if re.fullmatch(rf"{TOK}", expr):
            findings.append((ln, f"single-use copy temp: local {name} = {expr}"))
        elif re.fullmatch(rf"{TOK}\s*[+\-*/%]\s*{TOK}", expr):
            findings.append((ln, f"single-use split arithmetic: local {name} = {expr}"))
    return findings


# ---------- scan 6: renameability ----------

def scan_renameable(src):
    findings = []
    text = _strip_strings_and_comments(src)
    for ln, line in enumerate(text.split("\n"), 1):
        m = SINGLE_CHAR_LOCAL.match(line)
        if m and m.group(1) in RESERVED_NAMES:
            findings.append((ln, f"obfuscator-reserved local name '{m.group(1)}'"))
    return findings


# ---------- scan 7: trivial / stub outputs ----------

TRIVIAL_RE = re.compile(r"^(return\s*\{\s*\}|return\s+nil|return\s*)\s*$")


def scan_trivial(path, src):
    findings = []
    nbytes = len(src.encode("latin-1", "replace"))
    nonblank = [l for l in src.split("\n") if l.strip() and not l.lstrip().startswith("--")]
    real_call = re.search(r'\b(?:print|warn|error)\s*\(\s*["\']', src) or re.search(r':\w+\s*\(', src)
    if nbytes < 32 and not real_call:
        findings.append((1, f"trivial output: {nbytes} bytes (a devirt cannot be a stub)"))
    if len(nonblank) < 2 and not real_call:
        findings.append((1, f"trivial output: {len(nonblank)} non-blank lines"))
    if any(TRIVIAL_RE.match(l) for l in nonblank):
        findings.append((1, "stub export (`return {}` / `return nil`) instead of program code"))
    return findings


# ---------- scan 8: VM closure-factory residue ----------

VM_RESIDUE = [
    (re.compile(r"\bprog\d+\b"), "progN closure-factory name"),
    (re.compile(r"\bcell\d+\b"), "cellN VM upvalue name"),
    (re.compile(r"return\s*\{\s*prog\d+"), "return {progN} export table"),
    (re.compile(r"\blocal\s+function\s+prog\d+\s*\(\s*ctx\s*\)"), "progN(ctx) factory wrapper"),
]


def scan_vm_residue(src):
    findings = []
    text = _strip_strings_and_comments(src)
    for ln, line in enumerate(text.split("\n"), 1):
        for pat, msg in VM_RESIDUE:
            if pat.search(line):
                findings.append((ln, msg + ": " + line.strip()[:100]))
    return findings


# ---------- scan 9: auto-generated naming ----------

AUTO_NAME = re.compile(r"\b(?:var|v|r|n|s|fn|f|prog|cell|const)\d+\b")


def scan_naming(src):
    findings = []
    text = _strip_strings_and_comments(src)
    for ln, line in enumerate(text.split("\n"), 1):
        for m in AUTO_NAME.finditer(line):
            findings.append((ln, f"auto-generated identifier '{m.group(0)}'"))
    return findings


# ---------- scan 10: real-code evidence ----------

API_MARKERS = [
    re.compile(r"\bInstance\.new\b"), re.compile(r"\bGetService\b"),
    re.compile(r"\bgetgenv\b"), re.compile(r"\bgetrawmetatable\b"),
    re.compile(r"\bnewcclosure\b"), re.compile(r"\bhookmetamethod\b"),
    re.compile(r"\btask\.(?:spawn|wait|delay|defer)\b"),
    re.compile(r"\bgame\.|workspace\."), re.compile(r"\bPlayers\b"),
    re.compile(r"\bCFrame\b"), re.compile(r"\bVector3\b"),
    re.compile(r"\bHumanoid\b"), re.compile(r"\bFireServer\b"),
    re.compile(r"\bInvokeServer\b"), re.compile(r"\bRemoteEvent\b"),
    re.compile(r"\bpcall\b"), re.compile(r"\bstring\.\w+"),
    re.compile(r"\b(?:print|warn)\s*\("),
    re.compile(r"\btable\.\w+"), re.compile(r"\bmath\.\w+"),
]


def scan_real_code(src):
    findings = []
    text = _strip_strings_and_comments(src)
    nstr = len(re.findall(r'"(?:\\.|[^"\\])*"|\'(?:\\.|[^\'\\])*\'', src))
    nfun = len(re.findall(r"\bfunction\b", text))
    nctl = len(re.findall(r"\b(?:if|while|for|repeat)\b", text))
    napi = sum(1 for p in API_MARKERS if p.search(text))
    evidence = (nstr >= 2) + (nfun >= 1) + (nctl >= 1) + (napi >= 1)
    if evidence < 1:
        findings.append((1, f"NO_REAL_CODE: strings={nstr} functions={nfun} control={nctl} api={napi}"))
    return findings


# ---------- scan 11: devirt size vs obfuscated size ----------

def _find_sample(stem):
    """Locate the obfuscated sample for a devirt stem (samples/**/<stem>.lua)."""
    import glob
    for pat in ('samples/**/%s.lua' % stem, 'samples/**/%s.luau' % stem,
                'samples/**/%s.txt' % stem):
        hits = glob.glob(os.path.join(REPO, pat), recursive=True)
        if hits:
            return hits[0]
    return None


def scan_size_ratio(path, src):
    """The user's heuristic: a devirt is comparable in size to the obfuscated
    file (plus noise). A 5KB devirt for a 1MB sample is almost certainly a
    cover script or a stub. WARN, not ERROR: a genuinely small program is
    possible, but it must be reviewed."""
    base = os.path.basename(path)
    stem = re.sub(r'(_devirt)?(\.luau?|\.lua)$', '', base)
    stem = stem.replace('.devirt', '').replace('_devirt', '')
    sample = _find_sample(stem)
    if not sample:
        return []
    try:
        ssize = os.path.getsize(sample)
    except OSError:
        return []
    dsize = len(src.encode('latin-1', 'replace'))
    if ssize <= 0:
        return []
    ratio = dsize / ssize
    if ratio < 0.01:
        return [(1, 'size-ratio %.4f: devirt %dB vs sample %dB (%s) -- likely a cover script or stub'
                 % (ratio, dsize, ssize, os.path.relpath(sample, REPO)))]
    return []


# ---------- main ----------

def scan_file(path):
    cls = None
    for suf in (".devirt.luau", "_devirt.lua", "_devirt.luau"):
        if path.endswith(suf):
            cls = "devirt"
            break
    if cls is None:
        for suf in (".deobf.luau", "_deobf.lua", "_deobf_chunk.lua"):
            if path.endswith(suf):
                cls = "deobf"
                break
    if cls is None:
        return None
    src = open(path, "r", encoding="latin1").read()
    errors, warns = [], []

    # 1. syntax
    r = subprocess.run([LUAU_AST, path], capture_output=True,
                       timeout=120)
    r_stdout = (r.stdout or b"").decode("latin-1", "replace")
    r_stderr = (r.stderr or b"").decode("latin-1", "replace")
    if r.returncode != 0:
        first = (r_stderr or r_stdout).strip().split("\n")[0][:160]
        errors.append(("syntax", 0, first))

    if cls == "devirt":
        # 2. comments
        for ln, line in enumerate(src.split("\n"), 1):
            if line.lstrip().startswith("--"):
                errors.append(("comment", ln, line.strip()[:120]))
                if len([e for e in errors if e[0] == "comment"]) > 5:
                    break
        # 3. placeholders
        for ln, line in enumerate(src.split("\n"), 1):
            m = PLACEHOLDER_RE.search(line)
            if m:
                errors.append(("placeholder", ln, m.group(0)))
        # 4. overspread
        for ln, msg in scan_overspread(src)[:40]:
            errors.append(("overspread", ln, msg))
        # 5. cff
        for ln, line in enumerate(src.split("\n"), 1):
            for pat in CFF_PATTERNS:
                if pat.search(line):
                    errors.append(("cff", ln, line.strip()[:120]))
        # 6. renameable
        for ln, msg in scan_renameable(src):
            warns.append(("renameable", ln, msg))
        # 7. trivial / stub
        for ln, msg in scan_trivial(path, src):
            errors.append(("trivial", ln, msg))
        # 8. VM closure-factory residue
        for ln, msg in scan_vm_residue(src)[:20]:
            errors.append(("vm-residue", ln, msg))
        # 9. auto-generated naming (WARN: renameability is a quality bar)
        for ln, msg in scan_naming(src)[:20]:
            warns.append(("auto-name", ln, msg))
        # 10. real-code evidence
        for ln, msg in scan_real_code(src):
            errors.append(("no-real-code", ln, msg))
        # 11. devirt size vs obfuscated size (WARN)
        for ln, msg in scan_size_ratio(path, src):
            warns.append(("size-ratio", ln, msg))
    else:
        for ln, line in enumerate(src.split("\n"), 1):
            m = PLACEHOLDER_RE.search(line)
            if m:
                errors.append(("placeholder", ln, m.group(0)))
    return {"path": path, "class": cls, "errors": errors, "warns": warns}


def main():
    args = [a for a in sys.argv[1:] if not a.startswith("-")]
    files = []
    for p in args:
        if os.path.isdir(p):
            for root, _dirs, names in os.walk(p):
                for n in sorted(names):
                    if n.endswith((".luau", ".lua")):
                        files.append(os.path.join(root, n))
        else:
            files.append(p)
    total_err = 0
    total_warn = 0
    for f in sorted(files):
        res = scan_file(os.path.abspath(f))
        if res is None:
            continue
        status = "PASS" if not res["errors"] else "FAIL"
        print(f"{status}  [{res['class']:>6}]  {res['path']}")
        for kind, ln, msg in res["errors"]:
            print(f"     ERROR {kind} line {ln}: {msg}")
        for kind, ln, msg in res["warns"]:
            print(f"     warn  {kind} line {ln}: {msg}")
        total_err += len(res["errors"])
        total_warn += len(res["warns"])
    n_files = sum(1 for f in files if scan_file(os.path.abspath(f)) is not None)
    print(f"\n{total_err} errors, {total_warn} warns across {n_files} output files")
    sys.exit(1 if total_err else 0)


if __name__ == "__main__":
    main()
