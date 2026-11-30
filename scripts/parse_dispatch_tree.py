#!/usr/bin/env python3
"""parse_dispatch_tree.py -- extract the nested VM's opcode -> handler map.

Handles Luau if-EXPRESSIONS (`J=if c then a else b` -- no `end`) which break
naive keyword balancing: an `if` preceded by '=' (or another expr context) is
an EXPRESSION; its `else` belongs to the expression, and it terminates at the
next statement-semicolon.

Usage: parse_dispatch_tree.py <nested_vm.luau> <out.json>
"""
import json
import re
import sys

src = open(sys.argv[1], "rb").read().decode("latin-1")
i = src.index("while true do local a_=u[J];")
tree = src[i + len("while true do local a_=u[J];"):]

KW = re.compile(r"\b(if|then|else|elseif|end|do|function|repeat|until"
                r"|return|local|for|while|in|break|continue)\b")
IDENT = re.compile(r"[A-Za-z_]\w*")


def is_ifexpr(text, m):
    """The `if` at m is an EXPRESSION when the preceding non-ws char is one
    of =({,%^+-*/<>~ or the preceding word is return/then/else/do/and/or."""
    k = m.start() - 1
    while k >= 0 and text[k] in " \t\n":
        k -= 1
    if k < 0:
        return False
    ch = text[k]
    if ch in "=({,%^+-*/<>~":
        return True
    k2 = k
    while k2 >= 0 and (text[k2].isalnum() or text[k2] == "_"):
        k2 -= 1
    prev = text[k2 + 1:k + 1]
    return prev in ("return", "and", "or", "not")


# --- token stream ----------------------------------------------------------
# each token: (kind, start, end) where kind in
#   kw (if/ifexpr/then/else/elseif/end/do/function/repeat/until/other-keyword)
#   semi (';' at top level of its parens)
#   other (raw text run)


def tokenize(text, start, stop):
    toks = []
    k = start
    while k < stop:
        c = text[k]
        if c in " \t\n":
            k += 1
            continue
        if c == ";" :
            toks.append(("semi", k, k + 1))
            k += 1
            continue
        if c in "\"'":
            j = k + 1
            while j < stop and text[j] != c:
                if text[j] == "\\":
                    j += 1
                j += 1
            toks.append(("str", k, j + 1))
            k = j + 1
            continue
        m = KW.match(text, k)
        if m:
            w = m.group(1)
            if w == "if" and is_ifexpr(text, m):
                toks.append(("ifexpr", k, m.end()))
            else:
                toks.append((w, k, m.end()))
            k = m.end()
            continue
        # run until next interesting char
        m2 = IDENT.match(text, k)
        if m2:
            toks.append(("ident", k, m2.end()))
            k = m2.end()
            continue
        toks.append(("char", k, k + 1))
        k += 1
    return toks


def skip_expr(toks, i):
    """Skip a Luau if-expression starting at token i (an 'ifexpr' token).
    Returns (index after the expression's final ';', )."""
    # ifexpr ... then EXPR else EXPR ;   (the ';' ends it)
    d = 0  # paren/bracket depth
    seen_then = False
    seen_else = False
    while i < len(toks):
        kind, a, b = toks[i]
        txt = text = None
        if kind == "ifexpr":
            i += 1
            continue
        if kind in ("then",):
            seen_then = True
            i += 1
            continue
        if kind == "else" or kind == "elseif":
            if seen_then and d == 0:
                seen_else = True
            i += 1
            continue
        if kind == "semi":
            if seen_then and d == 0:
                return i + 1
            i += 1
            continue
        if kind in ("end", "do", "function", "repeat", "until", "local",
                    "for", "while", "return", "break", "continue", "in"):
            if seen_then and seen_else and d == 0:
                return i  # the expression ended; this token starts new code
            i += 1
            continue
        if kind == "char":
            ch = None
            # recover the char from the original text positions via closures
            i += 1
            continue
        i += 1
    return i


# Since the token tuples lack the char text, use a simpler approach: work on
# the raw text with an index-based scanner instead.


def scan_from(text, pos, mode):
    """Scan raw text from pos. mode: 'block' reads statements until a
    depth-0 else/elseif/end; 'skip' (inside a branch) until depth-0
    else/elseif/end accounting opened blocks. Returns (stop, kind, nxt).
    Handles if-expressions and strings."""
    d = 0
    k = pos
    n = len(text)
    while k < n:
        c = text[k]
        if c in " \t\n":
            k += 1
            continue
        if c == ";":
            k += 1
            continue
        if c in "\"'":
            j = k + 1
            while j < n and text[j] != c:
                if text[j] == "\\":
                    j += 1
                j += 1
            k = j + 1
            continue
        m = KW.match(text, k)
        if m:
            w = m.group(1)
            if w == "if":
                if is_ifexpr(text, m):
                    k = skip_ifexpr_raw(text, m.start())
                    continue
                # block if
                if d == 0 and mode == "collect":
                    # an `if` at depth 0 inside a terminal: it's part of the
                    # terminal (statements) -- count it
                    pass
                d += 1
                k = m.end()
                continue
            if w in ("do", "function", "repeat"):
                d += 1
                k = m.end()
                continue
            if w in ("end", "until"):
                if d == 0:
                    return k, "end", m.end()
                d -= 1
                k = m.end()
                continue
            if w in ("else", "elseif"):
                if d == 0:
                    return k, ("elseif" if w == "elseif" else "else"), m.end()
                k = m.end()
                continue
            k = m.end()
            continue
        k += 1
    return n, "eof", n


def skip_ifexpr_raw(text, pos):
    """Skip a Luau if-expression beginning at `if` pos (expression form).
    The expression ends after the false-branch's terminating ';' (at depth
    0) or before a keyword that cannot continue an expression."""
    n = len(text)
    k = pos + 2  # skip 'if'
    d = 0  # paren/bracket/brace depth
    seen_then = False
    seen_else = False
    while k < n:
        c = text[k]
        if c in " \t\n":
            k += 1
            continue
        if c in "([{":
            d += 1
            k += 1
            continue
        if c in ")]}":
            d -= 1
            k += 1
            continue
        if c in "\"'":
            j = k + 1
            while j < n and text[j] != c:
                if text[j] == "\\":
                    j += 1
                j += 1
            k = j + 1
            continue
        if c == ";":
            if seen_then and seen_else and d == 0:
                return k + 1
            k += 1
            continue
        m = KW.match(text, k)
        if m:
            w = m.group(1)
            if w == "then" and d == 0:
                seen_then = True
                k = m.end()
                continue
            if w in ("else", "elseif") and d == 0 and seen_then:
                seen_else = True
                k = m.end()
                continue
            if w == "if" and is_ifexpr(text, m):
                k = skip_ifexpr_raw(text, m.start())
                continue
            if w in ("end", "do", "function", "repeat", "local", "for",
                     "while", "return", "break", "continue", "until"):
                if seen_then and seen_else and d == 0:
                    return k
                k = m.end()
                continue
            k = m.end()
            continue
        k += 1
    return n


def opcode_terminal(text, op):
    """Walk the dispatch tree for one opcode; return its handler text."""
    n = len(text)
    k = 0
    while True:
        while k < n and text[k] in " \t\n":
            k += 1
        if k >= n:
            return "EOF"
        if not text.startswith("if", k):
            start = k
            stop, kind, nxt = scan_from(text, k, "collect")
            return text[start:stop].strip(), kind, nxt
        cend = text.find(" then", k)
        cond = text[k + 2:cend].strip()
        m = re.fullmatch(r"a_(<|>|>=|<=|==|~=)(\d+)", cond)
        if not m:
            raise ValueError(f"cond {cond[:50]!r} at {k}")
        cop, cval = m.group(1), int(m.group(2))
        after_then = cend + 5
        took = {"<": op < cval, "<=": op <= cval, ">": op > cval,
                ">=": op >= cval, "==": op == cval, "~=": op != cval}[cop]
        if took:
            k = after_then
            continue
        stop, kind, nxt = scan_from(text, after_then, "skip")
        if kind == "else":
            k = nxt
            continue
        if kind == "elseif":
            # parse the elseif's condition inline
            k = nxt  # positioned at the 'if...' text of the elseif
            continue
        if kind == "end":
            return "(empty)", kind, nxt
        return "EOF", kind, nxt


chunk = open(sys.argv[1], "rb").read().decode("latin-1")
i2 = chunk.index("while true do local a_=u[J];")
tree2 = chunk[i2 + len("while true do local a_=u[J];"):]
table = {}
for op in range(0, 128):
    try:
        t, kind, nxt = opcode_terminal(tree2, op)
        table[op] = (t or "(empty)", kind)
    except Exception as e:
        table[op] = (f"<err {e}>", "?")
n_real = sum(1 for v in table.values() if v[0] not in ("(empty)", "EOF"))
print(f"opcodes with real handlers: {n_real}/128")
json.dump({str(k): v[0] for k, v in table.items()}, open(sys.argv[2], "w"),
          indent=1)
for op in sorted(table):
    print(f"  op {op}: {table[op][0][:90]}")
print("wrote", sys.argv[2])
