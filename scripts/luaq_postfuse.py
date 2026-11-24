#!/usr/bin/env python3
"""Expression-level recovery pass over the CFF-inverted file.

Two provably-local rewrites that undo the last compiler-level artifacts
of the flattening:

1. Short-circuit re-fusion (exact by Lua semantics):
     X = A                          X = A or B
     if not A then          -->
         X = B
     end

     X = A                          X = A and B
     if A then              -->
         X = B
     end
   (A evaluates exactly once in both forms; when A is falsy the value
   of A is kept in both forms.)

2. Numeric-for reconstruction:
     V = e1
     L = e2
     S = e3
     while S > 0 and V <= L or not (S > 0) and V >= L do    for V = e1, e2, e3 do
         <body>                            -->                  <body without the
         V = V + S                                                  increment>
     end                                                    end
   Only applied when the guard has the exact canonical shape, the
   increment is the final body statement, and the body writes neither
   V, L nor S anywhere else (so iteration cannot be perturbed, which is
   the one semantic difference between the two forms).

Output: work/luaq/recovered.luau
"""
import re
import sys

SRC = 'work/luaq/deflattened.luau'
DST = 'work/luaq/recovered.luau'

RE_ASSIGN = re.compile(r'^(\s*)([\w.]+)\s*=\s*(.+?)\s*$')
RE_IF_NOT = re.compile(r'^(\s*)if not \(?\s*(.+?)\s*\)? then\s*$')
RE_IF_BARE = re.compile(r'^(\s*)if \(?\s*(.+?)\s*\)? then\s*$')
RE_END = re.compile(r'^\s*end\s*$')
RE_ATOM = re.compile(r"^[\w.\[\]'\"]+$")


def fuse_short_circuits(lines):
    out = []
    i = 0
    n_fused = 0
    while i < len(lines):
        m1 = RE_ASSIGN.match(lines[i])
        fused = False
        if m1 and i + 3 < len(lines):
            indent, X, A = m1.groups()
            if RE_ATOM.match(A):
                m2 = RE_IF_NOT.match(lines[i + 1])
                m3 = RE_IF_BARE.match(lines[i + 1])
                cond = m2.group(2) if m2 else (m3.group(2) if m3 else None)
                if cond == A and lines[i + 1].startswith(indent):
                    mbody = RE_ASSIGN.match(lines[i + 2])
                    if (mbody and mbody.group(2) == X
                            and lines[i + 2].startswith(indent + '    ')
                            and RE_END.match(lines[i + 3])
                            and lines[i + 3].startswith(indent)):
                        B = mbody.group(3)
                        op = 'or' if m2 else 'and'
                        out.append(f'{indent}{X} = {A} {op} {B}')
                        n_fused += 1
                        i += 4
                        fused = True
        if not fused:
            out.append(lines[i])
            i += 1
    return out, n_fused


GUARD = lambda V, L, S: (f'{S} > 0 and {V} <= {L} or not ({S} > 0) and {V} >= {L}')


def restore_numeric_fors(lines):
    out = []
    i = 0
    n_for = 0
    while i < len(lines):
        m = re.match(r'^(\s*)while (.+?) do\s*$', lines[i])
        handled = False
        if m:
            indent, cond = m.groups()
            # find the matching end + body extent
            depth = 1
            j = i + 1
            while j < len(lines) and depth > 0:
                s = lines[j].strip()
                if re.match(r'^(if\b.*\bthen|while\b.*\bdo|for\b.*\bdo|function\b|do\b|repeat\b|local function\b)', s):
                    depth += 1
                elif s == 'end':
                    depth -= 1
                j += 1
            body = lines[i + 1:j - 1]
            endline = j - 1
            # canonical numeric-for guard?
            hit = None
            for V in set(re.findall(r'[\w.]+', cond)):
                for L in set(re.findall(r'[\w.]+', cond)):
                    for S in set(re.findall(r'[\w.]+', cond)):
                        if GUARD(V, L, S) == cond:
                            hit = (V, L, S)
            if hit and body:
                V, L, S = hit
                # increment must be the final body statement
                minc = RE_ASSIGN.match(body[-1])
                if (minc and minc.group(2) == V
                        and minc.group(3) == f'{V} + {S}'
                        and body[-1].startswith(indent + '    ')):
                    inner = body[:-1]
                    # no other writes to V, L, S inside the body
                    writes_bad = False
                    for ln in inner:
                        mw = RE_ASSIGN.match(ln)
                        if mw and mw.group(2) in (V, L, S):
                            writes_bad = True
                            break
                    # find the init assignments just above the while
                    e1 = e2 = e3 = None
                    k = len(out) - 1
                    pre = []
                    while k >= 0 and len(pre) < 3:
                        pm = RE_ASSIGN.match(out[k])
                        if not pm or not out[k].startswith(indent):
                            break
                        pre.append(pm.groups())
                        k -= 1
                    pre.reverse()
                    for (ind, lhs, rhs) in pre:
                        if lhs == V and e1 is None:
                            e1 = rhs
                        elif lhs == L and e2 is None:
                            e2 = rhs
                        elif lhs == S and e3 is None:
                            e3 = rhs
                    if (not writes_bad and e1 is not None and e2 is not None
                            and e3 is not None):
                        # drop exactly the three init lines
                        drop = 0
                        for (ind, lhs, rhs) in pre:
                            if lhs in (V, L, S):
                                drop += 1
                        if drop == 3:
                            for _ in range(3):
                                out.pop()
                            out.append(f'{indent}for {V} = {e1}, {e2}, {e3} do')
                            out.extend(inner)
                            out.append(lines[endline])
                            n_for += 1
                            i = endline + 1
                            handled = True
        if not handled:
            out.append(lines[i])
            i += 1
    return out, n_for


def main():
    lines = [l.rstrip('\n') for l in open(SRC)]
    lines, n_or_and = fuse_short_circuits(lines)
    lines, n_for = restore_numeric_fors(lines)
    open(DST, 'w').write('\n'.join(lines) + '\n')
    print(f'fused {n_or_and} short-circuit expressions, '
          f'restored {n_for} numeric-for loops')
    print(f'wrote {DST}: {len(lines)} lines (input {len(open(SRC).read().splitlines())})')


if __name__ == '__main__':
    main()
