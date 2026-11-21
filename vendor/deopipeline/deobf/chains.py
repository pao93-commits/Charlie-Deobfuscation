"""Join wrapped call/index/concat chains back onto one line (text pass).

stylua and hand formatting break `obj:method(...)` chains across lines:

    game:GetService("Players").LocalPlayer
                    :Kick("[Luarmor]: ...")

    m.Text = Y("#ffd21f")
            .. X[8][4][X[8][7]]("All Features")

A line whose first code token is `.` / `:` / `..` cannot start a statement
in Lua/Luau (the grammar needs a prefix expression first), so it is always a
continuation of the previous line: joining it back is semantics-preserving
no matter what produced the break. Lexer-aware: string literals, long
strings, comments and `...` (vararg) never match. A join is skipped when the
previous line ends in a line comment (the continuation would be swallowed)
or inside a long string / block comment.

    python chains.py file.luau        (in place; -o for another path)
"""
import os
import re
import sys


def _scan_lines(lines):
    """Per line: (first_code_col, kind, ends_in_code, ends_in_line_comment).

    kind: None or 'dot' / 'colon' / 'concat'. Carried state across lines is
    only long strings and block comments (the only multi-line lexemes).
    """
    res = []
    state = "code"          # code | longstr | blockcom
    level = 0
    for ln in lines:
        first = None
        kind = None
        i, n = 0, len(ln)
        ends_lc = False
        while i < n:
            if state == "longstr":
                m = _close_long(ln, i, level)
                if m >= 0:
                    i = m
                    state = "code"
                else:
                    i = n
                continue
            if state == "blockcom":
                m = _close_com(ln, i, level)
                if m >= 0:
                    i = m
                    state = "code"
                else:
                    i = n
                continue
            # code state
            if first is None and ln[i] not in " \t":
                first = i
                k = _cont_kind(ln, i)
                if k:
                    kind = k
            ch = ln[i]
            if ch == '"' or ch == "'":
                q = ch
                i += 1
                while i < n and ln[i] != q:
                    i += 2 if ln[i] == "\\" else 1
                i += 1                     # closing quote (or past EOL: can't span lines in Luau)
                continue
            if ch == "[" and i + 1 < n and ln[i + 1] in "[=":
                lvl, start, ok = _open_long(ln, i)
                if ok:
                    m = _close_long(ln, start, lvl)
                    if m >= 0:
                        i = m
                    else:
                        state, level = "longstr", lvl
                        break
                i += 1                  # `[=` not followed by `[`: plain token
                continue
            if ch == "-" and i + 1 < n and ln[i + 1] == "-":
                if i + 3 < n and ln[i + 2] == "[" and ln[i + 3] in "[=":
                    lvl, start, ok = _open_long(ln, i + 2)
                    if ok:
                        m = _close_com(ln, start, lvl)
                        if m >= 0:
                            i = m
                        else:
                            state, level = "blockcom", lvl
                            break
                    continue
                ends_lc = True             # line comment: rest of the line
                break
            i += 1
        res.append((first, kind, state == "code" and not ends_lc, ends_lc))
    return res


def _open_long(ln, i):
    """`[` `[=`* `[` starting at i -> (level, content_start, ok)."""
    j = i + 1
    while j < len(ln) and ln[j] == "=":
        j += 1
    if j < len(ln) and ln[j] == "[":
        return j - i - 1, j + 1, True
    return 0, i, False


def _close_long(ln, i, level):
    """Index just past the `]` `=`* `]` closing this long string, or -1."""
    j = ln.find("]" + "=" * level + "]", i)
    return j + level + 3 if j >= 0 else -1


_close_com = _close_long          # block comments close the same way


def _cont_kind(ln, i):
    if ln.startswith("...", i):
        return None
    if ln.startswith("..", i):
        return "concat" if not ln.startswith("...", i) else None
    if ln.startswith(":", i):
        return "colon" if i + 1 < len(ln) and (ln[i + 1].isalpha() or ln[i + 1] == "_") else None
    if ln.startswith(".", i):
        return "dot" if i + 1 < len(ln) and (ln[i + 1].isalpha() or ln[i + 1] == "_") else None
    return None


def join_chains(text):
    lines = text.split("\n")
    info = _scan_lines(lines)
    out = []
    prev_ok = False              # previous emitted line ends in open code context
    for ln, (first, kind, ends_code, ends_lc) in zip(lines, info):
        if kind and prev_ok and out and first is not None:
            cont = ln[first:].rstrip()
            if kind == "concat":
                out[-1] = out[-1].rstrip() + " " + cont
            else:
                out[-1] = out[-1].rstrip() + cont
            prev_ok = ends_code and not ends_lc
        else:
            out.append(ln)
            prev_ok = ends_code and not ends_lc
    return "\n".join(out)


def main():
    import argparse
    ap = argparse.ArgumentParser()
    ap.add_argument("file")
    ap.add_argument("-o", "--output")
    a = ap.parse_args()
    with open(a.file, encoding="utf-8") as f:
        text = f.read()
    out = join_chains(text)
    with open(a.output or a.file, "w", encoding="utf-8", newline="\n") as f:
        f.write(out)


if __name__ == "__main__":
    main()
