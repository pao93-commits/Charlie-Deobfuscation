#!/usr/bin/env python3
"""sanitize_numerals.py -- remove anti-parser underscore numerals from Luau
source WITHOUT touching string/long-bracket literals or comments.

Luraph payloads contain literals like 0x179__6, 0XbB_D9, 1_000_000, 0b1010__11.
Underscores inside numerals are legal Luau but the strict output rules reject
them (anti-parser trick). Removing them is semantics-preserving.

Usage: python3 sanitize_numerals.py IN.lua [OUT.lua] [--report]
"""
import re
import sys

NUM_RE = re.compile(
    r"\b0[xX][0-9a-fA-F_]+[uUlL]*\b"          # hex with underscores
    r"|\b0[bB][01_]+\b"                        # binary
    r"|\b\d[\d_]*(?:\.[\d_]+)?(?:[eE][+-]?\d+)?\b(?![\w.])"  # decimal
)


def mask(text):
    """Yield (masked_text) where literals/comments are blanked but positions
    preserved. We track a parallel 'safe' boolean list."""
    n = len(text)
    safe = [True] * n
    i = 0
    while i < n:
        c = text[i]
        if c == '"' or c == "'":
            q = c
            i += 1
            while i < n:
                if text[i] == "\\":
                    safe[i] = False
                    i += 2
                    continue
                if text[i] == q:
                    safe[i] = False
                    i += 1
                    break
                safe[i] = False
                i += 1
            continue
        if c == "[" and i + 1 < n and text[i + 1] in "=[]":
            m = re.match(r"\[=*\[", text[i:])
            if m:
                lvl = len(m.group(0)) - 2
                close = "]" + "=" * lvl + "]"
                j = text.find(close, i + len(m.group(0)))
                j = n - 1 if j < 0 else j + len(close) - 1
                for k in range(i, j + 1):
                    safe[k] = False
                i = j + 1
                continue
        if c == "-" and i + 1 < n and text[i + 1] == "-":
            m = re.match(r"--\[=*\[", text[i:])
            if m:
                lvl = len(m.group(0)) - 4
                close = "]" + "=" * lvl + "]"
                j = text.find(close, i + len(m.group(0)))
                j = n - 1 if j < 0 else j + len(close) - 1
                for k in range(i, j + 1):
                    safe[k] = False
                i = j + 1
                continue
            j = text.find("\n", i)
            j = n if j < 0 else j
            for k in range(i, j):
                safe[k] = False
            i = j
            continue
        i += 1
    return safe


def mask_strings_only(text):
    """True where the char is OUTSIDE any string/long-bracket literal.
    Unlike mask(), comments are NOT blanked (we need to see them to strip)."""
    n = len(text)
    safe = [True] * n
    i = 0
    while i < n:
        c = text[i]
        if c == '"' or c == "'":
            q = c
            i += 1
            while i < n:
                if text[i] == "\\":
                    safe[i] = False
                    i += 2
                    continue
                if text[i] == q:
                    safe[i] = False
                    i += 1
                    break
                safe[i] = False
                i += 1
            continue
        if c == "[" and i + 1 < n and text[i + 1] in "=[]":
            m = re.match(r"\[=*\[", text[i:])
            if m:
                lvl = len(m.group(0)) - 2
                close = "]" + "=" * lvl + "]"
                j = text.find(close, i + len(m.group(0)))
                j = n - 1 if j < 0 else j + len(close) - 1
                for k in range(i, j + 1):
                    safe[k] = False
                i = j + 1
                continue
        i += 1
    return safe


def strip_comments(text):
    """Remove comments (semantically inert). Literal-aware: `--` inside string
    literals must not be touched. Returns (new_text, n_comments)."""
    safe = mask_strings_only(text)
    out = list(text)
    n = 0
    i = 0
    N = len(text)
    while i < N:
        if not safe[i]:
            i += 1
            continue
        if text[i] == "-" and i + 1 < N and text[i + 1] == "-":
            # long comment?
            m = re.match(r"--\[=*\[", text[i:])
            if m:
                lvl = len(m.group(0)) - 4
                close = "]" + "=" * lvl + "]"
                j = text.find(close, i + len(m.group(0)))
                j = N if j < 0 else j + len(close)
            else:
                j = text.find("\n", i)
                j = N if j < 0 else j
            # blank the comment, keep the newline if present
            for k in range(i, min(j, N)):
                out[k] = " " if text[k] != "\n" else "\n"
            n += 1
            i = j
            continue
        i += 1
    return "".join(out), n


def sanitize(text):
    text, n_comments = strip_comments(text)
    safe = mask(text)
    out = list(text)
    n_removed = 0
    for m in NUM_RE.finditer(text):
        # skip if any char of the match sits inside a literal/comment
        if not all(safe[k] for k in range(m.start(), m.end())):
            continue
        s = m.group(0)
        if "_" not in s:
            continue
        fixed = s.replace("_", "")
        for k, ch in zip(range(m.start(), m.end()), fixed.ljust(m.end() - m.start(), " ")):
            out[k] = ch
        # pad the remainder with spaces (keeps positions, adds whitespace)
        for k in range(m.start() + len(fixed), m.end()):
            out[k] = " "
        n_removed += 1
    return "".join(out), n_removed


def main():
    inp = sys.argv[1]
    outp = sys.argv[2] if len(sys.argv) > 2 and not sys.argv[2].startswith("--") else None
    text = open(inp, encoding="utf8", errors="surrogateescape").read()
    fixed, n = sanitize(text)
    if outp:
        open(outp, "w", encoding="utf8", errors="surrogateescape").write(fixed)
        print(f"sanitized {n} underscore numerals -> {outp}")
    else:
        sys.stdout.write(fixed)
        print(f"-- sanitized {n}", file=sys.stderr)
    return 0


if __name__ == "__main__":
    sys.exit(main())
