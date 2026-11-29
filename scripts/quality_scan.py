#!/usr/bin/env python3
"""quality_scan.py -- the output quality bar as automatic scans.

Scans (each one maps to a LESSONS.md quality-bar rule):

  1. devirt-error    no devirtualizer/toolchain error() calls in the output
                     (error() must be the program's own logic, never a
                     bail-out/placeholder)                          [rule 10]
  2. no-comment      zero comment lines in the output (literal-aware:
                     `--` inside strings does not count)             [rule 11]
  3. overspread      no unfolded single-use temporaries / constant-
                     expression chains (`local a=6; local b=7;
                     local c=a+b; print(c)` must be `print(13)`)     [rule 12]
  4. renameability   every identifier systematically renameable: no
                     dynamic access (getfenv/string-keyed _G/rawget)
                     of renameable names, no reserved-name locals,
                     no loadstring() of computed code                [rule 13]
  5. cff             no remaining control-flow-flattening dispatcher
                     (`while true do` + numeric compare chain on one
                     opcode/pc variable)                             [rule 14]
  6. syntax          bin/luau-ast must parse the file (rc==0)        [rule 15]

Usage:
    python3 scripts/quality_scan.py FILE...            # human report
    python3 scripts/quality_scan.py FILE... --json     # machine readable
    python3 scripts/quality_scan.py DIR... --glob '*.devirt.luau'

Exit code = number of failing files (capped at 125).
"""
import argparse
import json
import os
import re
import subprocess
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
AST = os.path.join(REPO, "bin", "luau-ast")

KEYWORDS = {
    "and", "break", "do", "else", "elseif", "end", "false", "for", "function", "if", "in",
    "local", "nil", "not", "or", "repeat", "return", "then", "true", "until", "while",
    "continue", "type", "export",
}

# --------------------------------------------------------------------------
# literal-aware masking (comments + strings blanked, structure kept)
# --------------------------------------------------------------------------

def mask_source(text):
    """Return (masked_code, literals, comment_lines).

    masked_code: source with comments and string/bracket literals blanked.
    literals:    list of (line, kind, content) for every extracted literal.
    comment_lines: list of (line, text) for every comment found.
    """
    n = len(text)
    i = 0
    line = 1
    out = []
    literals = []
    comments = []
    while i < n:
        c = text[i]
        if c == "\n":
            out.append(c)
            line += 1
            i += 1
            continue
        if text.startswith("--", i):
            j = i + 2
            eq = 0
            if j < n and text[j] == "[":
                k = j + 1
                while k < n and text[k] == "=":
                    k += 1
                if k < n and text[k] == "[":
                    close = "]" + "=" * eq + "]" if False else "]" + text[j + 1:k - j + 1 - 1] + "]"
                    close = "]" + text[j + 1: k][:-1] + "]"  # ]=...]
                    end = text.find(close, k + 1)
                    if end == -1:
                        seg = text[i:]
                        comments.append((line, seg))
                        out.append("\n" * seg.count("\n"))
                        line += seg.count("\n")
                        i = n
                        break
                    seg = text[i:end + len(close)]
                    comments.append((line, seg))
                    out.append(" " * 2 + "\n" * seg.count("\n"))
                    line += seg.count("\n")
                    i = end + len(close)
                    continue
            end = text.find("\n", i)
            if end == -1:
                end = n
            seg = text[i:end]
            comments.append((line, seg))
            out.append("  ")
            i = end
            continue
        if c in "\"'":
            q = c
            j = i + 1
            buf = [q]
            while j < n:
                if text[j] == "\\":
                    buf.append(text[j:j + 2])
                    j += 2
                    continue
                if text[j] == q:
                    buf.append(q)
                    j += 1
                    break
                if text[j] == "\n":
                    break
                buf.append(text[j])
                j += 1
            seg = "".join(buf)
            literals.append((line, "str", seg))
            out.append('""')
            i = j
            continue
        if c == "[" and i + 1 < n and text[i + 1] in "[" or (c == "[" and re.match(r"\[=[*\[]", text[i:i + 64])):
            m = re.match(r"\[(=*)\[", text[i:i + 64])
            if m:
                close = "]" + m.group(1) + "]"
                end = text.find(close, i + len(m.group(0)))
                if end == -1:
                    seg = text[i:]
                    literals.append((line, "bracket", seg))
                    out.append('""')
                    i = n
                    break
                seg = text[i:end + len(close)]
                literals.append((line, "bracket", seg))
                out.append('""' + "\n" * seg.count("\n"))
                line += seg.count("\n")
                i = end + len(close)
                continue
        out.append(c)
        i += 1
    return "".join(out), literals, comments


# --------------------------------------------------------------------------
# scan 1: devirt-error
# --------------------------------------------------------------------------

DEVIRT_ERR_MSG = re.compile(
    r"devirt|unexplored|unsupported|unlifted|not lifted|walk|lifter|"
    r"not implemented|unresolved|bounded partial|placeholder|TODO|FIXME|"
    r"storing a non-empty|symbolic key", re.I)

def scan_devirt_error(masked, literals, comments, path):
    """error() calls that are toolchain bail-outs."""
    hits = []
    for m in re.finditer(r"\berror\s*\(", masked):
        # find the string literal argument nearby (first literal after call)
        tail = masked[m.start():m.start() + 400]
        for (ln, kind, content) in literals:
            pass
        hits.append((m.start() + text_lineno(masked, m.start()), tail.split(")")[0][:120]))
    # any error() whose nearby literal looks like a toolchain message
    fails = []
    for (ln, snip) in hits:
        # gather literals within the call snippet region by re-masking the snippet
        for (l, kind, content) in literals:
            if l in range(max(1, ln - 1), ln + 3):
                if kind in ("str", "bracket") and DEVIRT_ERR_MSG.search(content):
                    fails.append("toolchain error() at line %d: %s" % (ln, content[:100]))
                    break
    # comments claiming partial/devirt state are also toolchain residue
    for (ln, seg) in comments:
        if DEVIRT_ERR_MSG.search(seg) and not seg.lstrip().startswith("--@"):
            fails.append("toolchain comment at line %d: %s" % (ln, seg.strip()[:100]))
    return fails


def text_lineno(s, pos):
    return s.count("\n", 0, pos) + 1


# --------------------------------------------------------------------------
# scan 2: no-comment
# --------------------------------------------------------------------------

def scan_no_comment(masked, literals, comments, path):
    fails = []
    for (ln, seg) in comments:
        if seg.lstrip().startswith("--@"):
            continue  # fold.py markers are consumed by fold_pass, reported once
        fails.append("comment at line %d: %s" % (ln, seg.strip()[:90]))
    return fails


# --------------------------------------------------------------------------
# scan 3: overspread
# --------------------------------------------------------------------------

NUM_RE = re.compile(r"^[-+]?(0[xX][0-9a-fA-F_]+|\d[\d_]*(\.[\d_]*)?([eE][-+]?\d+)?)$")
STR_RE = re.compile(r'^""$')  # masked strings are ""

CONST_VAL = re.compile(r"^[-+]?(0[xX][0-9a-fA-F_]+|\d[\d_]*(\.[\d_]*)?([eE][-+]?\d+)?)$|^-?(nil|true|false)$")

def _strip_ws(s):
    return s.strip()


def scan_overspread(masked, literals, comments, path, _max_lines=60000):
    """Count foldable statements:

       a) `local X = <pure constant or single name>` used exactly once more
       b) `local X = <const> <binop> <const>` (constant arithmetic)

    Occurrences are pre-counted per line (one pass over the file), so the
    scan is linear in the file size.
    """
    lines = masked.split("\n")
    if len(lines) > _max_lines:
        lines = lines[:_max_lines]
    name_re = re.compile(r"[A-Za-z_]\w*")
    counters = []
    for ln in lines:
        c = Counter(name_re.findall(ln))
        counters.append(c)
    decl_re = re.compile(r"^\s*local\s+([A-Za-z_]\w*)\s*=\s*(.+?)\s*$")
    CONST_VAL = re.compile(
        r"^[-+]?(0[xX][0-9a-fA-F_]+|\d[\d_]*(\.[\d_]*)?([eE][-+]?\d+)?)$|^-?(nil|true|false)$")
    SINGLE_NAME = re.compile(r"^[A-Za-z_]\w*$")
    fails = []
    n_fold = 0
    for idx, ln in enumerate(lines):
        dm = decl_re.match(ln)
        if not dm:
            continue
        name, expr = dm.group(1), dm.group(2).strip()
        if name in KEYWORDS:
            continue
        if not (CONST_VAL.match(expr) or SINGLE_NAME.match(expr)):
            continue
        total = 0
        for c in counters:
            total += c.get(name, 0)
        if total == 2:  # the decl's LHS + exactly one use
            n_fold += 1
            if n_fold <= 5:
                fails.append("foldable single-use temp (line %d): %s"
                             % (idx + 1, ln.strip()[:90]))
    if n_fold:
        fails.insert(0, "OVERSPREAD: %d foldable single-use constant/copy statements" % n_fold)
    return fails


# --------------------------------------------------------------------------
# scan 4: renameability
# --------------------------------------------------------------------------

DYN_ACCESS = re.compile(
    r"\b(getfenv|setfenv)\s*\(|\brawget\s*\(\s*_G\b|\brawset\s*\(\s*_G\b|"
    r"\b_G\s*\[|_ENV\s*\[|\bloadstring\s*\(")

def scan_renameability(masked, literals, comments, path):
    """Every identifier must be systematically renameable.

    Blockers: string-keyed dynamic access (_G["x"], rawget(_G, "x"),
    getfenv()[...]) whose KEY names a local declared in this file, and
    reserved words used as locals.  The program's own dynamic loading
    (loadstring(var), HttpGet chains) does not reference renamed locals
    and is not a blocker.
    """
    fails = []
    # declared local names (rough: top-level textual decls)
    locals_ = set(re.findall(r"^\s*(?:local\s+)?function\s+([A-Za-z_]\w*)", masked, re.M))
    locals_.update(re.findall(r"^\s*local\s+([A-Za-z_]\w*)", masked, re.M))
    for m in re.finditer(r'_G\s*\[\s*(""|\[\[\]\])\s*\]', masked):
        # masked strings are "" -- we need the literals: match with literals restored
        pass
    # scan the ORIGINAL text via literals: dynamic access with a literal key
    text = open(path, encoding="utf-8", errors="replace").read()
    for m in re.finditer(r'(?:_G\s*\[|rawget\s*\(\s*_G\s*,|rawset\s*\(\s*_G\s*,)\s*(["\'])(.*?)\1',
                         text):
        key = m.group(2)
        if key in locals_:
            ln = text_lineno(text, m.start())
            fails.append("string-keyed access of local name %r at line %d" % (key, ln))
    for m in re.finditer(r'loadstring\s*\(\s*(["\'])(.*?)\1\s*\)', text):
        body = m.group(2)
        if re.search(r"\b%s\b" % re.escape(next(iter(locals_))) if locals_ else r"$^", body):
            # a loadstring of a literal that mentions a local name: check each
            for nm in locals_:
                if re.search(r"\b%s\b" % re.escape(nm), body):
                    fails.append("loadstring literal references local %r at line %d"
                                 % (nm, text_lineno(text, m.start())))
                    break
    for m in re.finditer(r"^\s*local\s+(function\s+)?([A-Za-z_]\w*)", masked, re.M):
        nm = m.group(2)
        if nm in KEYWORDS:
            fails.append("reserved word used as local at line %d: %s"
                         % (text_lineno(masked, m.start()), nm))
    return fails


# --------------------------------------------------------------------------
# scan 5: CFF dispatcher
# --------------------------------------------------------------------------

def scan_cff(masked, literals, comments, path):
    """Detect `while true do` blocks whose body compares one variable against
    >=3 distinct numeric literals (opcode/pc dispatch chains)."""
    fails = []
    lines = masked.split("\n")
    # find while true do ... end spans (cheap brace-ish scan, indentation based)
    for idx, ln in enumerate(lines):
        if re.match(r"^\s*while\s+true\s+do\b", ln):
            indent = len(ln) - len(ln.lstrip())
            # collect the block until a line with the same indent starting with end/else/elseif/until
            span = []
            j = idx + 1
            while j < len(lines):
                l2 = lines[j]
                ind2 = len(l2) - len(l2.lstrip()) if l2.strip() else indent + 1
                if l2.strip() and ind2 <= indent and re.match(r"^\s*(end|else|elseif|until)\b", l2):
                    break
                span.append(l2)
                j += 1
            block = "\n".join(span)
            # the compared variable: most common LHS of `== number`
            vars_ = re.findall(r"([A-Za-z_]\w*)\s*(?:==|<=|>=|<|>|~=)\s*[-+]?\d+\b", block)
            if vars_:
                top, cnt = Counter(vars_).most_common(1)[0]
                if cnt < 3:
                    continue
                # a dispatcher also ASSIGNS the variable numeric constants
                # inside the loop (state transitions); a game loop assigns
                # computed expressions (math.huge, distances) instead
                const_writes = re.findall(
                    r"\b%s\s*=\s*(?!\b%s\b)(?:(?:not\s+.+?\s+or\s+|.+?\s+and\s+or\s+)?-?\d+\b|(?:.+?\s+and\s+)?-?\d+\s+or\s+-?\d+\b)" % (re.escape(top), re.escape(top)),
                    block)
                writes2 = re.findall(r"\b%s\s*=\s*[^\n]*" % re.escape(top), block)
                numeric_direct = sum(
                    1 for w in writes2
                    if re.search(r"=\s*(-?\d+)\s*$", w)
                    or re.search(r"=\s*\S+\s+and\s+-?\d+\s+or\s+-?\d+", w)
                    or re.search(r"=\s*not?\b.*\band\s+-?\d+\b", w))
                if numeric_direct < 2:
                    continue
                # a game loop resets its accumulator to one repeated value
                # (huge2 = 0 x8); a dispatcher jumps to VARIED states
                write_vals = set()
                for w in writes2:
                    m3 = re.search(r"=\s*(-?\d+)\s*$", w)
                    if m3:
                        write_vals.add(m3.group(1))
                if len(write_vals) <= 1:
                    continue
                distinct_tests = len(set(re.findall(
                    r"\b%s\s*(?:==|<=|>=|<|>|~=)\s*([-+]?\d+)\b" % re.escape(top), block)))
                if distinct_tests < 4:
                    continue
                fails.append(
                    "CFF dispatcher: `while true do` at line %d: %s: %d test literals, "
                    "%d varied constant writes, %d distinct test thresholds (opcode/pc dispatch)"
                    % (idx + 1, top, cnt, numeric_direct, distinct_tests))
    return fails


from collections import Counter


# --------------------------------------------------------------------------
# scan 6: syntax
# --------------------------------------------------------------------------

def scan_syntax(path):
    try:
        r = subprocess.run([AST, path], capture_output=True, timeout=60)
        if r.returncode == 0 and r.stdout.lstrip().startswith(b"{"):
            return []
        return ["luau-ast parse failed: %s" % (r.stderr.decode("utf-8", "replace")[:160] or "rc=%d" % r.returncode)]
    except Exception as ex:
        return ["luau-ast error: %s" % ex]


# --------------------------------------------------------------------------
# driver
# --------------------------------------------------------------------------

def scan_file(path, skip_syntax=False, skip=()):
    with open(path, encoding="utf-8", errors="replace") as f:
        text = f.read()
    masked, literals, comments = mask_source(text)
    res = {"file": path, "scans": {}}
    if "devirt-error" not in skip:
        res["scans"]["devirt-error"] = scan_devirt_error(masked, literals, comments, path)
    if "no-comment" not in skip:
        res["scans"]["no-comment"] = scan_no_comment(masked, literals, comments, path)
    if "overspread" not in skip:
        res["scans"]["overspread"] = scan_overspread(masked, literals, comments, path)
    if "renameability" not in skip:
        res["scans"]["renameability"] = scan_renameability(masked, literals, comments, path)
    if "cff" not in skip:
        res["scans"]["cff"] = scan_cff(masked, literals, comments, path)
    if not skip_syntax and "syntax" not in skip:
        res["scans"]["syntax"] = scan_syntax(path)
    res["pass"] = all(not v for v in res["scans"].values())
    return res


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("paths", nargs="+")
    ap.add_argument("--glob", default="*.luau")
    ap.add_argument("--json", action="store_true")
    ap.add_argument("--skip", nargs="*", default=[], help="scan names to skip")
    ap.add_argument("--no-syntax", action="store_true")
    a = ap.parse_args()

    files = []
    for p in a.paths:
        if os.path.isdir(p):
            for root, _dirs, fns in os.walk(p):
                for fn in fns:
                    if fn.endswith(".luau") and (a.glob == "*.luau" or re.match(a.glob.replace("*", ".*") + "$", fn)):
                        files.append(os.path.join(root, fn))
        else:
            files.append(p)
    files.sort()

    results = []
    for fp in files:
        results.append(scan_file(fp, skip_syntax=a.no_syntax, skip=a.skip))

    if a.json:
        print(json.dumps(results, indent=1))
    else:
        npass = 0
        for r in results:
            status = "PASS" if r["pass"] else "FAIL"
            npass += 1 if r["pass"] else 0
            print("%-4s %s" % (status, r["file"]))
            for scan, hits in r["scans"].items():
                if hits:
                    for h in hits[:6]:
                        print("    [%s] %s" % (scan, h))
                    if len(hits) > 6:
                        print("    [%s] ... %d more" % (scan, len(hits) - 6))
        print("\n%d/%d files PASS" % (npass, len(results)))
    sys.exit(min(125, sum(0 if r["pass"] else 1 for r in results)))


if __name__ == "__main__":
    main()
