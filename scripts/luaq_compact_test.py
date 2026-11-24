#!/usr/bin/env python3
"""Unit tests for luaq_compact.py -- synthetic before/after pairs that must
round-trip exactly, plus semantics-preservation runs under bin/luau."""
import json
import pathlib
import subprocess
import sys
import tempfile

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import luaq_compact as LC

ROOT = pathlib.Path(__file__).resolve().parent.parent
LUAU = ROOT / 'bin' / 'luau'

CASES = [
    # (name, input, expected)
    ("user_example",
     "local _b = 5\nlocal _c = 6\nlocal a = _b + _c\nreturn a\n",
     "return 5 + 6\n"),
    ("env_chain",
     'local env = {}\nlocal r = env["table"]\nlocal k = "pack"\n'
     'local v = r[k]\nlocal cell = {v}\nreturn cell\n',
     # env is a never-mutated table constructor; its single use folds into
     # the index chain (side-effect-free window keeps this sound)
     'return {({}).table.pack}\n'),
    ("reuse_before_redef",
     "local t\nlocal x = 1\nlocal y = x\nx = 2\nreturn y, x\n",
     "return 1, 2\n"),
    # x is reassigned before any read -> def removed; y folds to 1; x folds
    # to 2 at the return; t is never used -> pruned
    ("single_use_inline",
     "local f = function() return 7 end\nlocal r = f()\nreturn r\n",
     None),  # call result not tracked; just check semantics
    ("branch_merge_keeps",
     "local a = 1\nif a then a = 2 end\nreturn a\n",
     "local a = 1\nif 1 then\n    a = 2\nend\nreturn a\n"),
    ("loop_body_kill",
     "local x = 5\nlocal i = 0\nwhile i < 3 do i = i + 1 x = i end\n"
     "return x\n",
     None),
    ("captured_var_not_frozen_across_call",
     "local x = 5\nlocal function g() return x end\nreturn g()\n",
     None),
    ("uncaptured_literal_across_call",
     "local function h() return 1 end\nlocal k = 7\nreturn h() + k\n",
     "local function h()\n    return 1\nend\nreturn h() + 7\n"),
    ("dead_store_removed",
     "local a = 1\nlocal b = 2\nreturn a\n",
     "return 1\n"),
    ("varargs_self_wrap",
     "local function f(...)\nlocal a = ...\na = {a}\nreturn a\nend\nreturn f\n",
     "local function f(...)\n    local a = ...\n    a = {a}\n    return a\nend\nreturn f\n"),
    ("number_call_needs_parens",
     "local n = 2795077677\nn()\n",
     "(2795077677)()\n"),
    ("stale_dep_not_inlined",
     "local t = {}\nlocal i = 1\nlocal v = t[i]\ni = 2\nreturn v, t[i]\n",
     "local t = {}\nreturn t[1], t[2]\n"),
    ("nil_substitution",
     "local a, b\nlocal c = a\nreturn c\n",
     "return nil\n"),
    ("cond_header_subst",
     "local flag = true\nif flag then return 1 end\nreturn 2\n",
     "if true then\n    return 1\nend\nreturn 2\n"),
    ("ctor_single_use_write_base",
     "local c = {}\nc[1] = 5\n",
     "({})[1] = 5\n"),
    # c's unique read is the write-target base; writing a field into a
    # discarded fresh table is unobservable, so the def folds away
    ("ctor_multi_use_base_stays",
     "local c = {}\nc[1] = 5\nreturn c\n",
     "local c = {}\nc[1] = 5\nreturn c\n"),
    # two reads (base + return) -> no inlining, identity preserved
    ("alias_base_with_reassign",
     "local t = {}\nlocal a = t\nt = {}\na[1] = 5\nreturn a[1]\n",
     # `local a = t` folds to `local a = {}` (value-equal at that point);
     # t is then never read again, so both its defs vanish. a keeps writing
     # a private empty table -- observably identical to keeping the old t
     "local a = {}\na[1] = 5\nreturn a[1]\n"),
    ("alias_base_no_reassign",
     "local t = {}\nlocal a = t\na[1] = 5\nreturn t[1]\n",
     "local t = {}\nt[1] = 5\nreturn t[1]\n"),
    # no reassignment: a folds into the base; observable through t
    ("dead_varargs_def",
     "local function f(...)\nlocal a, b\na = ...\nreturn 1\nend\nreturn f(2)\n",
     "local function f(...)\n    return 1\nend\nreturn f(2)\n"),
    # a = ... never read: removing it is safe (varargs read is pure)
    ("literal_write_base",
     "local n = 4\nn[4] = 7\n",
     "(4)[4] = 7\n"),
]


def run_compact(src_text):
    with tempfile.TemporaryDirectory() as td:
        src = pathlib.Path(td) / 'in.luau'
        dst = pathlib.Path(td) / 'out.luau'
        src.write_text(src_text, encoding='utf-8')
        ast = json.loads(subprocess.run(
            [str(ROOT / 'bin' / 'luau-ast'), str(src)],
            capture_output=True, text=True, timeout=60).stdout)
        root = ast['root']
        for it in range(8):
            captured = LC.analyze_capture(root)
            removed = set()
            sim = LC.BlockSim(captured, removed)
            sim.process_block(root, {}, {}, function_end=True)

            def apply(b):
                b['body'] = [st for st in b.get('body', [])
                             if id(st) not in removed]
                for st in b['body']:
                    t = st['type']
                    if t == 'AstStatIf':
                        apply(st['thenbody'])
                        eb = st.get('elsebody')
                        if eb is not None:
                            if eb['type'] == 'AstStatBlock':
                                apply(eb)
                            else:
                                apply_if(eb)
                    elif t in ('AstStatWhile', 'AstStatFor'):
                        apply(st['body'])
                    elif t in ('AstStatLocalFunction', 'AstStatFunction'):
                        apply(st['func']['body'])

            def apply_if(st):
                apply(st['thenbody'])
                eb = st.get('elsebody')
                if eb is not None:
                    if eb['type'] == 'AstStatBlock':
                        apply(eb)
                    else:
                        apply_if(eb)

            apply(root)
            swept = LC.dead_store_sweep(root)
            pruned = LC.prune_decls(root)
            if sim.stats['substitutions'] == 0 \
                    and sim.stats['removed_defs'] == 0 \
                    and swept == 0 and pruned == 0:
                break
        LC.strip_groups(root)
        root = LC.dotify_keys(root)
        return LC.render(root)


def run_semantics(src_text):
    """Runs a file under bin/luau; returns (code, normalized output)."""
    import re as _re
    with tempfile.NamedTemporaryFile('w', suffix='.luau', delete=False,
                                     encoding='utf-8') as f:
        f.write(src_text)
        path = f.name
    r = subprocess.run([str(LUAU), path], capture_output=True, text=True,
                       timeout=30)
    out = (r.stdout + r.stderr).strip()
    # compaction legitimately moves statements across lines; compare the
    # error MESSAGE only -- strip filenames, line numbers and stacktrace
    out = '\n'.join(line for line in out.split('\n')
                    if not _re.match(r'^(/tmp/|\d+$|\d+: )', line))
    out = _re.sub(r'/tmp/\S+\.luau(:\d+)*', '', out).strip()
    return r.returncode, out


def main():
    failures = 0
    for name, src, expected in CASES:
        try:
            got = run_compact(src)
        except Exception as ex:
            print(f'FAIL {name}: exception {ex!r}')
            failures += 1
            continue
        # parse check of the output
        with tempfile.NamedTemporaryFile('w', suffix='.luau', delete=False,
                                         encoding='utf-8') as f:
            f.write(got)
            p = f.name
        pr = subprocess.run([str(ROOT / 'bin' / 'luau-ast'), p],
                            capture_output=True, text=True, timeout=60)
        if pr.returncode != 0:
            print(f'FAIL {name}: output does not parse: {pr.stderr[:200]}')
            print('--- got ---'); print(got)
            failures += 1
            continue
        # semantics check
        c1, o1 = run_semantics(src)
        c2, o2 = run_semantics(got)
        if (c1, o1) != (c2, o2):
            print(f'FAIL {name}: semantics changed: '
                  f'{c1}/{o1!r} -> {c2}/{o2!r}')
            print('--- got ---'); print(got)
            failures += 1
            continue
        if expected is not None and got != expected:
            print(f'FAIL {name}: text mismatch')
            print('--- expected ---'); print(expected)
            print('--- got ---'); print(got)
            failures += 1
            continue
        status = 'ok  ' if expected is not None else 'sem '
        print(f'{status} {name}: {got.strip()[:100]!r}')
    print('---')
    print(f'{len(CASES) - failures}/{len(CASES)} passed')
    sys.exit(1 if failures else 0)


if __name__ == '__main__':
    main()
