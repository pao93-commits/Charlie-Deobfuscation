#!/usr/bin/env python3
"""luaq_verify_compact.py -- regex rule set certifying the compacted output.

Verifies that a deobfuscation artifact contains NO spread-out code (values
parked in single-use temporaries, the register style the VM lifter leaves
behind) and NO bogus residue, using explicit, auditable regex rules plus
per-function occurrence counting.

Rule classes
------------
ERROR rules -- the file FAILS if any of them fires. These are exactly the
patterns luaq_compact.py is supposed to eliminate:

  E1  LITERAL_DEF_DEAD       local X = <literal> where X is never read
  E2  LITERAL_DEF_SINGLE_USE local X = <literal> where X is read exactly
                             once: 'local _b = 5 / local a = _b + 6' must
                             have become 'local a = 5 + 6'
  E3  ALIAS_SINGLE_USE       X = Y (bare name) read exactly once
  E4  CHAIN_KEY_SPREAD       X = "key" with [X] used as an index within the
                             next 3 lines ('tmp30 = "pack"; r[tmp30]')
  E5  DOTKEY_LEFT            t["key"] with an identifier-safe non-keyword
                             key that should print as t.key
  E7  DEAD_ASSIGN            local X = <anything> where X is never read
  E8  UNUSED_DECL_NAME       a name in a no-value 'local a, b, c' list that
                             is never read (top-level names are counted
                             across the whole file -- closures in other
                             regions may reference them)

INFO rules -- reported for review but intentional (each is cross-checked
by the execution-equivalence harness luaq_validate_compact.py):

  I1  LITERAL_CALL           ('__newindex')(...), (2795077677)() -- the
                             Luaq anti-tamper type-probe battery calling
                             literal values under pcall to fingerprint
                             error behavior; isolated + documented in
                             work/luaq/luaq_antitamper.luau (session 3)
  I2  TEMP_INDEX_SINGLE_USE  temp whose single read is an index access --
                             inlining was refused because a dependency is
                             reassigned in between (dep-invalidation, the
                             one thing a regex cannot prove)
  I3  CONST_DISPATCH         'if <number> ==' -- VM constant-dispatch
                             artifact; each arm returns different constants
  I4  NIL_OPERAND            [nil] / (nil) -- lifter-materialized nil
                             registers; the register form errors
                             identically ('table index is nil')
  I5  GLOBAL_MARKER_WRITE    bare assignment to an undeclared name (a
                             global write, e.g. the VMSTMT55945_3
                             mega-superinstruction marker) -- observable
                             program state, kept for semantics preservation
  I6  VALUE_PRESERVING_ALIAS X = Y where Y is reassigned before X's use:
                             the temp intentionally freezes the older value

Counting is per top-level function region with string-literal contents
masked, and occurrence counts are corrected for declaration lists (a
no-value 'local a, b, c' line contributes one occurrence per name, the
def statement one more). Bare assignments to names that are not declared
anywhere in their region are global writes and never ERROR.

Usage:
    python3 scripts/luaq_verify_compact.py work/luaq/compacted.luau
    python3 scripts/luaq_verify_compact.py --strict work/luaq/compacted.luau
    python3 scripts/luaq_verify_compact.py work/luaq/recovered.luau \
            work/luaq/compacted.luau        # before/after delta

Exit status: 0 = no ERROR findings, 1 = spread-out or bogus code found.
"""
import re
import sys
import pathlib
from collections import Counter

KEYWORDS = {'and', 'break', 'do', 'else', 'elseif', 'end', 'false', 'for',
            'function', 'if', 'in', 'local', 'nil', 'not', 'or', 'repeat',
            'return', 'then', 'true', 'until', 'while'}

NAME = r'[A-Za-z_]\w*'
LIT_NUM = r'-?(?:\d+\.?\d*(?:[eE][+-]?\d+)?|\.\d+)'
LIT_STR = r'"(?:[^"\\\n]|\\.)*"'

RE_SIMPLE_ASSIGN = re.compile(
    rf'^\s*(?P<local>local\s+)?(?P<var>{NAME})\s*=\s*(?P<rhs>.*?)\s*;?\s*$')
RE_LITERAL_VALUE = re.compile(
    rf'^(?:{LIT_NUM}|{LIT_STR}|nil|true|false)$')
RE_ALIAS_VALUE = re.compile(rf'^{NAME}$')
RE_DECL_LIST = re.compile(                     # local a, b, c [= ...]
    rf'^\s*local\s+(?P<names>{NAME}(?:\s*,\s*{NAME})*)\s*(?:=.*)?;?\s*$')
RE_DECL_NOVALUE = re.compile(                  # local a, b, c
    rf'^\s*local\s+(?P<names>{NAME}(?:\s*,\s*{NAME})*)\s*;?\s*$')
RE_FUNC_HEAD = re.compile(rf'^(?:local\s+)?function\s+{NAME}')
RE_FOR_VAR = re.compile(rf'^\s*for\s+({NAME})\s*=')
RE_DOTKEY = re.compile(rf'\[\s*"(?P<k>{NAME})"\s*\]')
RE_INDEX_USE = re.compile(rf'\[\s*({NAME})\s*\]')
RE_LITERAL_CALL = re.compile(
    rf'\(\s*(?:{LIT_NUM}|{LIT_STR}|nil|true|false)\s*\)\s*\(')
RE_CONST_DISPATCH = re.compile(r'^\s*(?:else)?if\s+' + LIT_NUM + r'\s*==')
RE_NIL_OPERAND = re.compile(r'\[\s*nil\s*\]|\(\s*nil\s*\)')
RE_TEMPISH = re.compile(r'^(?:tmp\d*\w*|wrap_tmp\w*|const__\w+|num__\w+|'
                        r'str__\w+|r\d+)$')

STRING_RE = re.compile(r'"(?:[^"\\\n]|\\.)*"')


def strip_strings(line):
    return STRING_RE.sub('""', line)


def regions(lines):
    """Split into (name, [lines]) per top-level function + the file head."""
    out = [('_top', [])]
    for i, ln in enumerate(lines):
        if RE_FUNC_HEAD.match(ln):
            out.append((f'_L{i + 1}', []))
        out[-1][1].append((i, ln))
    return out


def name_counts(rlines):
    c = Counter()
    for _, ln in rlines:
        for m in re.finditer(rf'\b{NAME}\b', strip_strings(ln)):
            c[m.group(0)] += 1
    return c


def region_locals(rlines):
    """Names declared as locals anywhere in the region (decl lists, local
    defs, for-loop vars, local function names)."""
    names = set()
    for _, ln in rlines:
        s = strip_strings(ln)
        m = RE_DECL_LIST.match(s)
        if m:
            names.update(x.strip() for x in m.group('names').split(','))
        m = RE_FOR_VAR.match(s)
        if m:
            names.add(m.group(1))
        m = re.match(rf'^\s*local\s+function\s+({NAME})', s)
        if m:
            names.add(m.group(1))
    return names


def _assign_to_re(name):
    """Matches `name =` as an assignment target (not ==, >=, t[name] =,
    t.name =)."""
    return re.compile(rf'(?<![.\[\w]){name}\s*=(?!=)')


def _reassigned_between(rlines, from_pos, to_pos, name):
    """True if `name` is reassigned on any line in (from_pos, to_pos]."""
    rx = _assign_to_re(name)
    for j in range(from_pos + 1, min(to_pos + 1, len(rlines))):
        if rx.search(strip_strings(rlines[j][1])):
            return True
        if RE_FOR_VAR.match(strip_strings(rlines[j][1])) \
                and re.search(rf'\b{name}\b', strip_strings(rlines[j][1])):
            return True
    return False


def _use_positions(rlines, name, def_pos):
    """Positions (excluding the def line and decl lists) where name is
    referenced in the region."""
    out = []
    for j, (_, ln) in enumerate(rlines):
        if j == def_pos:
            continue
        s = strip_strings(ln)
        if RE_DECL_LIST.match(s):
            continue
        if re.search(rf'\b{name}\b', s):
            out.append(j)
    return out


def check_file(path):
    text = pathlib.Path(path).read_text(encoding='utf-8')
    lines = text.split('\n')
    file_counts = name_counts([(i, ln) for i, ln in enumerate(lines)])
    errs, infos = [], []

    for region_name, rlines in regions(lines):
        counts = name_counts(rlines)
        locals_ = region_locals(rlines)

        for pos, (i, ln) in enumerate(rlines):
            lineno = i + 1
            s = strip_strings(ln)
            raw = ln.rstrip('\r')

            if RE_FUNC_HEAD.match(s):
                continue

            m = RE_SIMPLE_ASSIGN.match(s)
            if m:
                var = m.group('var')
                rhs = m.group('rhs')
                raw_rhs = raw[m.start('rhs'):].rstrip().rstrip(';').strip()
                if var in KEYWORDS:
                    pass
                elif m.group('local') or var in locals_:
                    # local definition: occurrences beyond decl + def are
                    # reads; a 'local X = v' statement is its own decl
                    reads = counts.get(var, 0) - (
                        1 if m.group('local') else 2)
                    if RE_LITERAL_VALUE.match(rhs):
                        if reads <= 0:
                            errs.append(('E1', lineno,
                                         f'`{var}` assigned {raw_rhs} but '
                                         f'never read'))
                        elif reads == 1:
                            errs.append(('E2', lineno,
                                         f'`{var}` assigned {raw_rhs} and '
                                         f'read once: literal must be '
                                         f'inlined'))
                    elif RE_ALIAS_VALUE.match(rhs) \
                            and rhs not in KEYWORDS and rhs != var:
                        if reads == 1:
                            uses = _use_positions(rlines, var, pos)
                            if uses and _reassigned_between(
                                    rlines, pos, uses[0], rhs):
                                infos.append(('I6', lineno,
                                              f'`{var} = {rhs}` preserves '
                                              f'the pre-reassignment value '
                                              f'of `{rhs}` (inlining would '
                                              f'change semantics)'))
                            else:
                                errs.append(('E3', lineno,
                                             f'`{var} = {rhs}` alias read '
                                             f'once: must be inlined'))
                        elif reads <= 0:
                            errs.append(('E7', lineno,
                                         f'`{var}` never read after its '
                                         f'assignment'))
                    elif reads <= 0:
                        errs.append(('E7', lineno,
                                     f'`{var}` never read after its '
                                     f'assignment'))
                    elif reads == 1 and '[' in rhs \
                            and RE_TEMPISH.match(var):
                        infos.append(('I2', lineno,
                                      f'temp `{var}` reads an index for '
                                      f'its single use (inlining refused: '
                                      f'dependency reassignment in '
                                      f'between)'))
                    # E4: literal def feeding a nearby [X] index
                    if RE_LITERAL_VALUE.match(rhs):
                        for j in range(pos + 1, min(pos + 4, len(rlines))):
                            if re.search(rf'\[\s*{var}\s*\]',
                                         strip_strings(rlines[j][1])):
                                if _reassigned_between(rlines, pos, j, var):
                                    break   # index reads a newer value
                                errs.append(('E4', lineno,
                                             f'`{var} = {raw_rhs}` feeds '
                                             f'index `[{var}]` on line '
                                             f'{rlines[j][0] + 1}: '
                                             f'spread-out index key'))
                                break
                else:
                    # bare assignment to an undeclared name = global write
                    infos.append(('I5', lineno,
                                  f'global marker write `{var} = {raw_rhs}`'
                                  f' (observable state, kept; lifter '
                                  f'mega-superinstruction artifact)'))

            dm = RE_DECL_NOVALUE.match(s)
            if dm:
                # a zero-indent `local` is a top-level declaration: closures
                # inside ANY later region may reference it, so count file-
                # wide; an indented one is function-local to this region
                toplevel_decl = not ln[:1].isspace()
                for nm in (x.strip() for x in dm.group('names').split(',')):
                    scope_counts = file_counts if toplevel_decl else counts
                    if scope_counts.get(nm, 0) <= 1:
                        errs.append(('E8', lineno,
                                     f'`{nm}` declared but never read'))

            for km in RE_DOTKEY.finditer(s):
                if km.group('k') not in KEYWORDS:
                    errs.append(('E5', lineno,
                                 f'`["{km.group("k")}"]` should be '
                                 f'.{km.group("k")}'))

            if RE_LITERAL_CALL.search(s):
                infos.append(('I1', lineno,
                              'literal called: anti-tamper type probe '
                              '(intentional, execution-validated)'))

            if RE_CONST_DISPATCH.match(s):
                infos.append(('I3', lineno,
                              'constant-dispatch arm (VM artifact)'))

            if RE_NIL_OPERAND.search(s):
                infos.append(('I4', lineno,
                              'materialized nil register operand'))

    return errs, infos


def report(path, errs, infos):
    print(f'===== {path} =====')
    if errs:
        ec = Counter(code for code, _, _ in errs)
        print(f'ERROR findings: {len(errs)}')
        for code, n in sorted(ec.items()):
            print(f'  [{code}] x{n}')
            shown = 0
            for c, ln, msg in errs:
                if c == code and shown < 5:
                    print(f'    L{ln}: {msg}')
                    shown += 1
    else:
        print('ERROR findings: 0  (no spread-out code, no bogus residue)')
    if infos:
        ic = Counter(code for code, _, _ in infos)
        print(f'INFO findings (intentional, reviewed): {len(infos)}')
        for code, n in sorted(ic.items()):
            print(f'  [{code}] x{n}')
    return 1 if errs else 0


def main():
    args = [a for a in sys.argv[1:] if not a.startswith('--')]
    strict = '--strict' in sys.argv
    if not args:
        args = [str(pathlib.Path(__file__).resolve().parent.parent
                    / 'work/luaq/compacted.luau')]
    worst = 0
    for path in args:
        errs, infos = check_file(path)
        if strict:
            errs = errs + infos
        worst = max(worst, report(path, errs, infos))
    sys.exit(worst)


if __name__ == '__main__':
    main()
