#!/usr/bin/env python3
"""v152_bfm_chain_resolve.py -- resolve the shared if-chain op branches of
the fb22d7e487fceab2 (bf_main) interpreter loops. The chunk's string
literals contain apostrophes, which break the naive single-quote skipper in
v14x_att_opsem's scanner; this resolver uses a proper DQ/SQ/long-bracket
state machine.

Usage: python3 scripts/v152_bfm_chain_resolve.py
Prints the resolved leaf text per executed chain op (byte-exact slices).
"""
import re

CHUNK = "/home/z/my-project/Charlie-Deobfuscation/work/v152/deob_out/fb22d7e487fceab2_deob_chunk.lua"
WORDCH = set("abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_")


class Tree:
    def __init__(self, text):
        self.t = text

    def find_then(self, pos):
        j = pos
        n = len(self.t)
        state = 0
        while j < n:
            c = self.t[j]
            if state == 1:
                if c == "\\":
                    j += 2
                    continue
                if c == '"':
                    state = 0
                j += 1
                continue
            if state == 2:
                if c == "\\":
                    j += 2
                elif c == "'":
                    state = 0
                j += 1
                continue
            if c == '"':
                state = 1
                j += 1
                continue
            if c == "'":
                state = 2
                j += 1
                continue
            if c == "t" and self.t[j:j + 4] == "then" and \
                    (j == 0 or self.t[j - 1] not in WORDCH):
                return j
            j += 1
        raise ValueError("no then")

    def prev_nonspace(self, j):
        k = j - 1
        while k >= 0 and self.t[k] in " \n\t\r":
            k -= 1
        return self.t[k] if k >= 0 else ";"

    def is_expr_if(self, j):
        """an `if` in EXPRESSION position (Luau if-expression: no `end`)"""
        c = self.prev_nonspace(j)
        if c in "=(,{":
            return True
        # return/and/or/not/<expr-op> before it
        k = j - 1
        while k >= 0 and self.t[k] in " \n\t\r":
            k -= 1
        for w in ("return", "and", "or", "not"):
            if k - len(w) + 1 >= 0 and \
                    self.t[k - len(w) + 1:k + 1] == w and \
                    (k - len(w) < 0 or self.t[k - len(w)] not in WORDCH):
                return True
        return False

    def skip_expr_extent(self, j):
        """skip a Luau if-expression starting at `if` (j); the expression
        ends at the first ; , ) } end until at paren/brace depth 0"""
        n = len(self.t)
        depth = 0
        state = 0
        k = j
        while k < n:
            c = self.t[k]
            if state == 1:
                if c == "\\":
                    k += 2
                    continue
                if c == '"':
                    state = 0
                k += 1
                continue
            if state == 2:
                if c == "\\":
                    k += 2
                elif c == "'":
                    state = 0
                k += 1
                continue
            if c == '"':
                state = 1
                k += 1
                continue
            if c == "'":
                state = 2
                k += 1
                continue
            if c in "([{":
                depth += 1
                k += 1
                continue
            if c in ")]}":
                if depth == 0:
                    return k  # the caller consumes the closer
                depth -= 1
                k += 1
                continue
            if depth == 0:
                if c == ";" or c == ",":
                    return k
                if self.t[k:k + 3] == "end" and \
                        (k == 0 or self.t[k - 1] not in WORDCH) and \
                        (k + 3 >= n or self.t[k + 3] not in WORDCH):
                    return k
                if self.t[k:k + 5] == "until" and \
                        (k == 0 or self.t[k - 1] not in WORDCH):
                    return k
            k += 1
        return n

    def scan_body_end(self, pos):
        """(kind, idx) at block-depth 0; proper string states + Luau
        if-expression handling"""
        pend = 0
        j = pos
        n = len(self.t)
        state = 0
        while j < n:
            c = self.t[j]
            if state == 1:
                if c == "\\":
                    j += 2
                    continue
                if c == '"':
                    state = 0
                j += 1
                continue
            if state == 2:
                if c == "\\":
                    j += 2
                elif c == "'":
                    state = 0
                j += 1
                continue
            if c == '"':
                state = 1
                j += 1
                continue
            if c == "'":
                state = 2
                j += 1
                continue
            m = re.match(r"\[(=*)\[", self.t[j:])
            if m:
                close = "]" + m.group(1) + "]"
                e = self.t.find(close, j + len(m.group(0)))
                j = (e + len(close)) if e >= 0 else n
                continue
            if c in "([{":
                j += 1
                continue
            if c in ")]}":
                j += 1
                continue
            if self.t[j:j + 2] == "if" and \
                    (j == 0 or self.t[j - 1] not in WORDCH) and \
                    (j + 2 >= len(self.t) or self.t[j + 2] not in WORDCH):
                if self.is_expr_if(j):
                    j = self.skip_expr_extent(j)
                    continue
                pend += 1
                j += 2
                continue
            for kw, delta in (("function", 8), ("do", 2)):
                if self.t[j:j + len(kw)] == kw and \
                        (j == 0 or self.t[j - 1] not in WORDCH) and \
                        (j + len(kw) >= len(self.t) or
                         self.t[j + len(kw)] not in WORDCH):
                    pend += 1
                    j += len(kw)
                    break
            else:
                if self.t[j:j + 3] == "end" and \
                        (j == 0 or self.t[j - 1] not in WORDCH):
                    if pend == 0:
                        return "end", j
                    pend -= 1
                    j += 3
                    continue
                if pend == 0:
                    if self.t[j:j + 6] == "elseif" and \
                            (j == 0 or self.t[j - 1] not in WORDCH):
                        return "elseif", j
                    if self.t[j:j + 4] == "else" and \
                            (j == 0 or self.t[j - 1] not in WORDCH):
                        return "else", j
                j += 1
        raise ValueError("no body end")

    def eval_cond(self, cond, op):
        s = cond.strip().replace("_", "")
        s = s.replace("~=", "!=")
        if not re.search(r"\b%s\b" % OPVAR, s):
            return None
        try:
            return bool(eval(s, {"__builtins__": {}}, {OPVAR: op}))
        except Exception:
            return None

    def chain_end(self, root):
        cpos = root + 2
        tpos = self.find_then(cpos)
        # replicate scan with pend=1
        pend = 1
        j = tpos + 4
        n = len(self.t)
        state = 0
        while j < n:
            c = self.t[j]
            if state == 1:
                if c == "\\":
                    j += 2
                    continue
                if c == '"':
                    state = 0
                j += 1
                continue
            if state == 2:
                if c == "\\":
                    j += 2
                elif c == "'":
                    state = 0
                j += 1
                continue
            if c == '"':
                state = 1
                j += 1
                continue
            if c == "'":
                state = 2
                j += 1
                continue
            m = re.match(r"\[(=*)\[", self.t[j:])
            if m:
                close = "]" + m.group(1) + "]"
                e = self.t.find(close, j + len(m.group(0)))
                j = (e + len(close)) if e >= 0 else n
                continue
            if c in "([{":
                j += 1
                continue
            if c in ")]}":
                j += 1
                continue
            if self.t[j:j + 2] == "if" and \
                    (j == 0 or self.t[j - 1] not in WORDCH) and \
                    (j + 2 >= len(self.t) or self.t[j + 2] not in WORDCH):
                if self.is_expr_if(j):
                    j = self.skip_expr_extent(j)
                    continue
                pend += 1
                j += 2
                continue
            for kw, delta in (("function", 8), ("do", 2)):
                if self.t[j:j + len(kw)] == kw and \
                        (j == 0 or self.t[j - 1] not in WORDCH) and \
                        (j + len(kw) >= len(self.t) or
                         self.t[j + len(kw)] not in WORDCH):
                    pend += 1
                    j += len(kw)
                    break
            else:
                if self.t[j:j + 3] == "end" and \
                        (j == 0 or self.t[j - 1] not in WORDCH):
                    if pend == 1:
                        return j + 3
                    pend -= 1
                    j += 3
                    continue
                j += 1
        raise ValueError("no chain end")

    def leaf_span(self, pos):
        kind, kidx = self.scan_body_end(pos)
        return pos, kidx, kind

    def resolve(self, op, pos):
        path = []
        j = pos
        root = pos
        while True:
            while j < len(self.t) and self.t[j] in " \n\t;":
                j += 1
            if self.t[j:j + 6] == "elseif" and \
                    (j == 0 or self.t[j - 1] not in WORDCH):
                cpos = j + 6  # an elseif chain link: parse its condition
            elif self.t[j:j + 2] == "if" and \
                    (j == 0 or self.t[j - 1] not in WORDCH):
                cpos = j + 2
            else:
                return (j, root, path)
            tpos = self.find_then(cpos)
            cond = self.t[cpos:tpos]
            val = self.eval_cond(cond, op)
            if val is None:
                return (j, root, path)
            body = tpos + 4
            kind, kidx = self.scan_body_end(body)
            path.append((j, cond.strip(), val))
            if val:
                j = body
                continue
            else:
                root = j
                if kind == "elseif":
                    j = kidx
                    continue
                if kind == "else":
                    j = kidx + 4
                    continue
                if kind == "end":
                    j = kidx + 3
                    continue


def resolve_chain(t, opvar, prefix, ops, start_hint=0):
    global OPVAR
    OPVAR = opvar
    i = t.find(prefix, start_hint)
    tree = Tree(t)
    out = {}
    for op in ops:
        j, root, path = tree.resolve(op, i + len(prefix))
        if path:
            b0, b1, kind = tree.leaf_span(j)
            if b1 <= b0:
                b1 = tree.chain_end(root)
                b0 = root
            out[op] = t[b0:b1]
        else:
            out[op] = "<unresolved @%d>" % j
    return out, i


OPVAR = "V"

if __name__ == "__main__":
    t = open(CHUNK, "rb").read().decode("latin-1")
    r2, i2 = resolve_chain(t, "V", "local r;if V<49 then",
                           [13, 15, 21, 38, 46, 59, 92])
    print("=== tf2 chain (root @%d) ===" % i2)
    for op, txt in r2.items():
        print("op %d: %s" % (op, txt[:280]))
    print()
    r3, i3 = resolve_chain(t, "V", "local r;if V<157 then",
                           [113, 129, 161, 168, 192, 193], i2 + 1000)
    print("=== tf3 chain (root @%d) ===" % i3)
    for op, txt in r3.items():
        print("op %d: %s" % (op, txt[:280]))
    print()
    r1a, _ = resolve_chain(t, "Is", "local T=Z;if Is<31 then", [29, 36])
    print("=== tf1 29/36 ===")
    for op, txt in r1a.items():
        print("op %d: %s" % (op, txt[:280]))
    r1b, _ = resolve_chain(t, "Is", "local T;if Is<115 then", [104, 121])
    print("=== tf1 104/121 ===")
    for op, txt in r1b.items():
        print("op %d: %s" % (op, txt[:300]))
