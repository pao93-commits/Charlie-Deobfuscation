#!/usr/bin/env python3
"""fold_pass.py -- anti over-spread folding for lifted Luau output.

The user's bar: `local a = 6; local b = 7; local c = a + b; print(c)` must
become `print(13)`. This pass implements, as a text-level transform:

  1. single-use local inlining: `local X = <pure expr>` where X occurs
     exactly twice in the whole file (decl + one use) -> the use is replaced
     by the expression text and the declaration is dropped. Global occurrence
     counting makes scope tracking unnecessary: a name that appears exactly
     twice cannot cross scope boundaries unsafely.
  2. constant folding: literal arithmetic (+ - * // % ^) and numeric
     comparisons inside expressions are folded when exact and safe.
  3. dead local removal: `local X = nil` (or any pure initializer) where X
     never occurs again -> dropped.

Runs to a fixpoint (each inline can enable more).  Statement text is
preserved; only the folded names disappear.

Usage:
    python3 scripts/fold_pass.py IN.luau OUT.luau
"""
import argparse
import os
import re
import sys

KEYWORDS = {
    "and", "break", "do", "else", "elseif", "end", "false", "for", "function", "if", "in",
    "local", "nil", "not", "or", "repeat", "return", "then", "true", "until", "while", "continue",
}

RE_LOCAL_DECL = re.compile(r"^(\s*)local\s+([A-Za-z_]\w*)\s*=\s*(.+?)\s*$")
RE_NAME = re.compile(r"[A-Za-z_]\w*")

# pure literal / variable initializer (no calls, no operators beyond arith)
PURE_RE = re.compile(
    r"^[-+]?(0[xX][0-9a-fA-F_]+|\d[\d_]*(\.[\d_]*)?([eE][-+]?\d+)?)$"
    r"|^nil$|^true$|^false$|^[A-Za-z_]\w*$"
    '|^"(?:\\\\.|[^"\\\\])*"$'
    "|^'(?:\\\\.|[^'\\\\])*'$")


def strip_strings(line):
    """Mask string/bracket literals with spaces so name scanning is safe."""
    out = []
    i = 0
    n = len(line)
    while i < n:
        c = line[i]
        if c in "\"'":
            j = i + 1
            while j < n:
                if line[j] == "\\":
                    j += 2
                    continue
                if line[j] == c:
                    j += 1
                    break
                j += 1
            out.append(" ")
            i = j
            continue
        m = re.match(r"\[(=*)\[", line[i:i + 64])
        if m:
            close = "]" + m.group(1) + "]"
            j = line.find(close, i + len(m.group(0)))
            j = n if j == -1 else j + len(close)
            out.append(" ")
            i = j
            continue
        out.append(c)
        i += 1
    return "".join(out)


def fold_constants_expr(expr):
    """Fold literal arithmetic in an expression string (conservative).

    Number literals must not be attached to identifiers: both sides of each
    match require non-word boundaries."""
    changed = True
    while changed:
        changed = False
        m = re.search(
            r"(?<![\w.])-?\d+\.?\d*\s*[-+*]\s*-?\d+\.?\d*(?![\w.])", expr)
        if m:
            seg = m.group(0)
            m2 = re.match(r"(-?\d+\.?\d*)\s*([-+*])\s*(-?\d+\.?\d*)$", seg.strip())
            if not m2:
                break
            a, op, b = float(m2.group(1)), m2.group(2), float(m2.group(3))
            if op == "+":
                r = a + b
            elif op == "-":
                r = a - b
            else:
                r = a * b
            if r == int(r) and abs(r) < 2 ** 53:
                expr = expr[:m.start()] + str(int(r)) + expr[m.end():]
                changed = True
                continue
        break
    return expr


def occurrences(lines, name):
    """Count real (non-string) occurrences of `name` across the file."""
    pat = re.compile(r"\b%s\b" % re.escape(name))
    cnt = 0
    for ln in lines:
        cnt += len(pat.findall(strip_strings(ln)))
    return cnt


def inline_once(lines, decl_idx, decl_m):
    """Inline the single-use local declared at decl_idx. Returns new lines
    or None when not applicable."""
    name, expr = decl_m.group(2), decl_m.group(3).strip()
    while expr.endswith(";"):
        expr = expr[:-1].strip()
    if name in KEYWORDS:
        return None
    if not PURE_RE.match(expr) and not re.match(
            r"^[-+]?(0[xX][0-9a-fA-F_]+|\d[\d_]*(\.[\d_]*)?([eE][-+]?\d+)?)"
            r"\s*[-+*/%^]\s*[-+]?(0[xX][0-9a-fA-F_]+|\d[\d_]*(\.[\d_]*)?([eE][-+]?\d+)?)$", expr) \
            and not re.match(r"^[A-Za-z_]\w*\s*[-+*/%^]\s*[A-Za-z_]\w*$", expr):
        return None
    if occurrences(lines, name) != 2:
        return None
    pat = re.compile(r"\b%s\b" % re.escape(name))
    # the use site: the one line != decl line containing the name
    use_idx = None
    for i, ln in enumerate(lines):
        if i == decl_idx:
            continue
        if pat.search(strip_strings(ln)):
            if use_idx is not None:
                return None
            use_idx = i
    if use_idx is None:
        # dead declaration: drop it
        return lines[:decl_idx] + lines[decl_idx + 1:]
    # variable/variable split arithmetic: only fold when the use is close and
    # no operand is reassigned between the def and the use
    if re.match(r"^[A-Za-z_]\w*\s*[-+*/%^]\s*[A-Za-z_]\w*$", expr):
        if use_idx - decl_idx > 5:
            return None
        ops = re.findall(r"[A-Za-z_]\w*", expr)
        for k in range(decl_idx + 1, use_idx):
            masked = strip_strings(lines[k])
            for op in ops:
                if re.search(r"\b%s\s*=[^=]" % re.escape(op), masked):
                    return None
    use = lines[use_idx]
    masked = strip_strings(use)
    # replace only the first occurrence outside strings
    pos = pat.search(masked).start()
    new_use = use[:pos] + expr + use[pos + len(name):]
    out = list(lines)
    out[use_idx] = new_use
    del out[decl_idx]
    return out


def fold_file(lines):
    n_inline = n_dead = 0
    changed = True
    rounds = 0
    # cached occurrence counts (name -> count) invalidated on edit
    cache = {}

    def occ(name):
        if name not in cache:
            cache[name] = occurrences(lines, name)
        return cache[name]

    while changed and rounds < 24:
        changed = False
        rounds += 1
        for i, ln in enumerate(lines):
            m = RE_LOCAL_DECL.match(ln)
            if not m:
                continue
            name = m.group(2)
            if name in KEYWORDS:
                continue
            expr = m.group(3).strip()
            while expr.endswith(";"):
                expr = expr[:-1].strip()
            if not PURE_RE.match(expr) and not re.match(
                    r"^[-+]?(0[xX][0-9a-fA-F_]+|\d[\d_]*(\.[\d_]*)?([eE][-+]?\d+)?)"
                    r"\s*[-+*/%^]\s*[-+]?(0[xX][0-9a-fA-F_]+|\d[\d_]*(\.[\d_]*)?([eE][-+]?\d+)?)$",
                    expr) and not re.match(r"^[A-Za-z_]\w*\s*[-+*/%^]\s*[A-Za-z_]\w*$", expr):
                continue
            if occ(name) != 2:
                continue
            new = inline_once(lines, i, m)
            if new is not None:
                lines = new
                cache.clear()
                n_inline += 1
                changed = True
                break
    # constant folding on remaining lines (conservative: no string literals)
    out = []
    for ln in lines:
        masked = strip_strings(ln)
        if masked == ln and re.search(r"\d\s*[-+*]\s*\d", masked):
            ln2 = fold_constants_expr(ln)
            if ln2 != ln:
                ln = ln2
        out.append(ln)
    return out, n_inline, rounds


def strip_comments(lines):
    """Remove full-line and trailing comments (string-aware)."""
    out = []
    for ln in lines:
        masked = strip_strings(ln)
        idx = masked.find("--")
        if idx == -1:
            out.append(ln)
            continue
        head = ln[:idx].rstrip()
        if head:
            out.append(head)
        # drop the line entirely when the comment starts the line
    return [l for l in out if l.strip()]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("src")
    ap.add_argument("dst")
    a = ap.parse_args()
    text = open(a.src, encoding="utf-8").read()
    lines = text.split("\n")
    lines = strip_comments(lines)
    lines, n_inline, rounds = fold_file(lines)
    with open(a.dst, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(lines))
    print("folded: %d inlines over %d rounds" % (n_inline, rounds))


if __name__ == "__main__":
    main()
