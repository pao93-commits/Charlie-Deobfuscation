#!/usr/bin/env python3
"""v152_lift.py -- devirtualize the v15.2 ground-truth capture: reconstruct
the EXECUTED program prefix as readable Lua from the step trace (pc, opcode,
operands, register snapshot per step) + the semantics table read manually
from work/trackb/v152/interp3_exact.txt.

Approach: trace-driven statement emission. Each executed pc contributes one
statement using its RUNTIME operand values; register contents (numbers,
strings, tables, functions) are folded in as literals/names. Jump/return ops
become control-flow annotations. Output: <stem>_lifted.lua.

Usage: python3 scripts/v152_lift.py <stem>
"""
import json
import os
import re
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT = os.path.join(REPO, 'work', 'trackb', 'v152')


def parse_steps(path):
    trace = []
    for ln in open(path):
        ln = ln.rstrip('\n')
        if not ln.startswith('__S S '):
            continue
        body = ln[4:]
        m = re.match(r'S (\d+) (-?\d+) (-?\d+) (-?\d+) (-?\d+)(?: U=\[(.*)\])?$', body)
        if not m:
            continue
        pc, h, D, mm, Q = (int(m.group(i)) for i in range(1, 6))
        regs = None
        if m.group(6) is not None:
            regs = parse_reglist(m.group(6))
        trace.append((pc, h, D, mm, Q, regs))
    return trace


def parse_reglist(s):
    """Parse the U=[...] comma list. Strings are quoted (with \\uXXXX),
    others are numbers/null/<type> tokens. Commas inside strings are
    escaped as \\u002c by the serializer? NO -- the serializer emits raw
    JSON-ish strings without comma escaping, so parse char-wise."""
    out = []
    i = 0
    n = len(s)
    while i < n:
        c = s[i]
        if c in ' \t':
            i += 1
            continue
        if c == ',':
            i += 1
            continue
        if c == '"':
            # string literal: find closing quote honoring \uXXXX (no raw \")
            j = i + 1
            buf = []
            while j < n:
                if s[j] == '\\' and j + 1 < n and s[j + 1] == 'u':
                    buf.append(chr(int(s[j + 2:j + 6], 16)))
                    j += 6
                elif s[j] == '\\' and j + 1 < n and s[j + 1] == '"':
                    buf.append('"')
                    j += 2
                elif s[j] == '"':
                    j += 1
                    break
                else:
                    buf.append(s[j])
                    j += 1
            out.append(('str', ''.join(buf)))
            i = j
            continue
        if c == '<':
            j = s.index('>', i)
            out.append(('other', s[i:j + 1]))
            i = j + 1
            continue
        j = i
        while j < n and s[j] not in ',<':
            j += 1
        tok = s[i:j].strip()
        if tok == 'null':
            out.append(('nil', None))
        elif tok == '1':
            out.append(('bool', True))
        elif tok == '0':
            out.append(('bool', False))
        else:
            try:
                out.append(('num', float(tok)))
            except ValueError:
                out.append(('other', tok))
        i = j
    return out


def main():
    stem = sys.argv[1]
    steps_path = os.path.join(OUT, stem + '_steps.txt')
    trace = parse_steps(steps_path)
    print("steps:", len(trace))
    # last-step-per-pc (post-decrypt state); keep first-seen order
    order = []
    last = {}
    for idx, (pc, h, D, mm, Q, regs) in enumerate(trace):
        if pc not in last:
            order.append(pc)
        last[pc] = (h, D, mm, Q, regs, idx)
    # register naming: identify tables/functions first-seen
    names = {}
    fn_count = 0
    tbl_count = 0

    def regname(r, regs):
        if r is None:
            return 'nil'
        v = ('nil', None)
        if regs and r < len(regs):
            v = regs[r]
        kind, val = v
        if kind == 'nil':
            return 'L%d' % r
        if kind == 'num':
            return 'L%d' % r
        if kind == 'str':
            return 'L%d' % r
        if kind == 'bool':
            return 'L%d' % r
        if kind == 'other' and val == '<table>':
            if r not in names:
                tbl_count += 1
                names[r] = 'TBL%d' % r
            return names[r]
        if kind == 'other' and val == '<function>':
            if r not in names:
                fn_count += 1
                names[r] = 'FN%d' % r
            return names[r]
        return 'L%d' % r

    def lit(r, regs):
        """Literal value of register r at this step (None if not constant)."""
        if regs is None or r >= len(regs):
            return None
        kind, val = regs[r]
        if kind == 'num':
            if val == int(val) and abs(val) < 2 ** 53:
                return str(int(val))
            return repr(val)
        if kind == 'str':
            return json.dumps(val)
        if kind == 'bool':
            return 'true' if val else 'false'
        return None

    lines = []
    lines.append('-- DEVIRTUALIZED (trace-driven lift) %s' % stem)
    lines.append('-- v15.2 Luraph VM: executed program prefix reconstructed')
    lines.append('-- from the instrumented run (95 steps, quiet env, honest')
    lines.append('-- task.cancel stop). Registers = lifted locals; VM = the')
    lines.append('-- obfuscator stdlib table; CONST = per-proto constant pool.')
    lines.append('local VM, CONST = ...')
    lines.append('')
    for pc in sorted(order):
        h, D, mm, Q, regs, idx = last[pc]
        stmt = None
        note = None
        if h == 1:
            stmt = 'L%d = %s' % (D, lit(Q, regs) if lit(Q, regs) is not None else 'L%d' % Q)
        elif h == 0:
            stmt = 'L%d = L%d // %s' % (D, Q, lit(mm, regs) or ('L%d' % mm))
        elif h == 3:
            stmt = 'L%d = L%d + %s' % (Q, mm, lit(D, regs) or ('L%d' % D))
        elif h == 5:
            stmt = 'L%d(%s)' % (mm, regname(Q, regs))
        elif h == 8:
            stmt = 'L%d = L%d %% L%d' % (mm, D, Q)
        elif h == 9:
            stmt = 'L%d = bit32.bxor(L%d, %s)' % (Q, D, lit(mm, regs) or ('L%d' % mm))
        elif h == 11:
            stmt = 'L%d = VMOP(L%d, L%d)' % (mm, Q, D)
        elif h == 12:
            stmt = 'L%d = L%d(L%d)' % (Q, D, mm)
        elif h == 13:
            note = 'vararg load: U[%d..%d] = ...' % (D, D + mm - 1)
            stmt = '-- varargs -> registers %d..%d' % (D, D + mm - 1)
        elif h in (14, 22):
            note = 'self-decryptor'
            stmt = '-- (self-decryptor: pc %d rewritten, re-executed)' % pc
        elif h in (17, 64, 74):
            note = 'data decryptor'
            stmt = '-- (constant-block decryptor at pc %d)' % pc
        elif h in (57, 76, 78):
            note = 'block decryptor'
            stmt = '-- (instruction-block decryptor at pc %d)' % pc
        elif h == 16 or h == 15 or h == 6:
            stmt = 'L%d = uint32(L%d * L%d)' % (mm, Q, D)
        elif h == 18:
            note = 'closure frame pop'
            stmt = '-- (closure frame pop)'
        elif h == 19:
            stmt = 'L%d, L%d = %s, L%d' % (Q, Q + 1, lit(D, regs) or ('L%d' % D), mm)
        elif h == 21:
            stmt = 'L%d = bit32.band(L%d, %s)' % (D, mm, lit(Q, regs) or ('L%d' % Q))
        elif h == 23:
            stmt = 'L%d = L%d' % (mm, Q)
        elif h == 24:
            stmt = 'CONST[%d].cell = L%d' % (Q, D)
        elif h == 25:
            stmt = 'L%d = -L%d' % (mm, D)
        elif h == 26:
            stmt = 'L%d = {}' % Q
        elif h == 27:
            stmt = 'L%d = L%d(L%d, L%d)' % (Q, Q, Q + 1, Q + 2)
        elif h == 29:
            stmt = 'L%d, L%d = L%d, L%d' % (mm, mm + 1, D, Q)
        elif h == 30:
            stmt = 'L%d = %s * L%d' % (D, lit(Q, regs) or ('L%d' % Q), mm)
        elif h == 32:
            stmt = 'L%d = uint32(L%d)' % (mm, D)
        elif h == 34:
            stmt = 'L%d = L%d[L%d]' % (Q, mm, D)
        elif h == 35:
            stmt = 'L%d = VM[%d]' % (mm, Q)
        elif h == 36:
            stmt = 'L%d..L%d = L%d(L%d, ...)' % (mm, mm + Q - 1, mm, mm + 1)
        elif h == 37:
            stmt = 'L%d = (L%d ~= %s)' % (mm, Q, lit(D, regs) or ('L%d' % D))
        elif h == 38:
            stmt = 'L%d = CONST[%d].value' % (mm, D)
        elif h == 39:
            stmt = 'L%d = (L%d < %s)' % (Q, mm, lit(D, regs) or ('L%d' % D))
        elif h == 40:
            note = 'computed jump (reg-indirect)'
            stmt = '-- computed jump: pc = L%d + 1' % mm
        elif h == 41:
            note = 'computed jump (reg-indirect)'
            stmt = '-- computed jump: pc = L%d + 1' % Q
        elif h == 43:
            stmt = 'L%d = VM' % Q
        elif h == 45:
            note = 'numeric for init'
            stmt = '-- numeric-for init at %d: L%d, L%d+1, L%d+2 = index, limit, step' % (
                pc, mm, mm, mm)
        elif h == 46:
            stmt = 'L%d[L%d] = L%d' % (D, Q, mm)
        elif h == 47:
            stmt = 'L%d = L%d + L%d' % (Q, mm, D)
        elif h == 48:
            stmt = 'L%d = KEY_TI' % Q
        elif h == 49:
            stmt = 'L%d = L%d * %s' % (Q, mm, lit(D, regs) or ('L%d' % D))
        elif h == 50:
            stmt = 'KEY_X = L%d' % mm
        elif h == 51:
            stmt = 'L%d = CONST[%d]' % (Q, mm)
        elif h == 52:
            stmt = 'L%d[%d] = L%d' % (D, mm, Q)
        elif h == 53:
            stmt = 'L%d = VMOP(L%d, %s)' % (Q, mm, 'E[%d]' % D)
        elif h == 54:
            stmt = 'L%d = L%d - %s' % (mm, D, lit(Q, regs) or ('L%d' % Q))
        elif h == 55:
            stmt = 'L%d = %s + L%d' % (Q, lit(D, regs) or ('L%d' % D), mm)
        elif h == 56:
            stmt = 'L%d = L%d + %s' % (mm, D, lit(mm, regs) or ('J[%d]' % pc))
        elif h == 60:
            stmt = 'L%d = L%d // L%d' % (mm, D, Q)
        elif h == 61:
            stmt = 'L%d = L%d[%s]' % (D, mm, lit(Q, regs) or ('L%d' % Q))
        elif h == 62:
            stmt = 'L%d = L%d - L%d' % (mm, D, Q)
        elif h == 63:
            stmt = 'L%d = L%d - %s' % (mm, D, lit(mm, regs) or ('J[%d]' % pc))
        elif h == 65:
            stmt = 'L%d = bit32.bxor(L%d, L%d)' % (D, mm, Q)
        elif h == 68:
            stmt = 'L%d = KEY_X' % D
        elif h == 69:
            stmt = 'L%d()' % Q
        elif h == 70:
            stmt = 'L%d = CONST[%d].table[L%d]' % (D, mm, Q)
        elif h == 71:
            note = 'jump'
            stmt = '-- goto pc %d (+1)' % mm
        elif h == 72:
            stmt = 'L%d = CONST[%d].table[L%d]' % (mm, D, Q)
        elif h == 73:
            note = 'return'
            stmt = 'return L%d' % D
        elif h == 75:
            stmt = 'return'
        elif h == 77:
            stmt = 'return CONST[%d]' % pc
        elif h == 79:
            stmt = 'KEY_TI = L%d' % D
        else:
            stmt = '-- (op %d at pc %d: D=%d m=%d Q=%d)' % (h, pc, D, mm, Q)
        prefix = '%4d: ' % pc
        lines.append(prefix + (stmt or '--'))
    outp = os.path.join(OUT, stem + '_lifted.lua')
    with open(outp, 'w') as f:
        f.write('\n'.join(lines) + '\n')
    print("written:", outp, "lines:", len(lines))


if __name__ == '__main__':
    main()
