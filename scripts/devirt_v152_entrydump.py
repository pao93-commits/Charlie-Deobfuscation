#!/usr/bin/env python3
"""devirt_v152_entrydump.py -- capture v15.1/v15.2 VM protos at the
interpreter's entry (after its local declarations), because the v15.0
closure-maker shape (`closure_makers`) does not exist in these builds.

For every dispatcher's interpreter function, insert after its last
AstStatLocal:

    if __PA and not __PA[<proto>] then __PA[<proto>]={}; __PA.n=__PA.n+1;
        __PA[<proto>].__seq=__PA.n; __PA[<proto>].<name>=<name>; ... end

where <proto> is the local that holds the opcode array (the dispatcher's
`arr` name) and <name> ranges over every local declared in the interpreter's
prologue. This is the same `__PA` shape the v15.0 maker hook writes, so the
lifter can consume it unchanged.

Usage: devirt_v152_entrydump.py <sample.lua> [engine args...]
"""
import os
import sys

REPO = '/home/z/my-project/Charlie-Deobfuscation'
ENG = REPO + '/deobf-engine'
sys.path.insert(0, ENG)
sys.path.insert(0, ENG + '/obfuscators/luraph_v15')

import vmmap  # noqa: E402
from obfuscators.luraph_v15 import driver as plugin_driver  # noqa: E402


def _stacks(root):
    disp = [d['node'] for d in vmmap.find_dispatchers(root)]
    out = {}

    def walk(n, stack):
        if isinstance(n, dict):
            if n.get('type') == 'AstExprFunction':
                stack = stack + [n]
            if any(n is d for d in disp):
                out.setdefault(id(n), list(stack))
            for v in n.values():
                walk(v, stack)
        elif isinstance(n, list):
            for v in n:
                walk(v, stack)
    walk(root, [])
    return disp, out


def patch_entry_dump(source, path):
    tmp = path + '.v152tmp'
    with open(tmp, 'w', encoding='latin-1') as f:
        f.write(source)
    try:
        root = vmmap.load_ast(tmp)
    finally:
        try:
            os.remove(tmp)
        except OSError:
            pass
    disp, stacks = _stacks(root)
    protos = {(l, c): pv for l, c, pv in vmmap.closure_entries(root)}
    lines = source.split('\n')
    inserts = []
    seen = set()
    for d in disp:
        stack = stacks.get(id(d))
        if not stack:
            continue
        # the interpreter is the innermost function (it contains the loop)
        interp = stack[-1]
        first = interp.get('body', {}).get('body', [])
        if not first:
            continue
        fl, fc = vmmap.loc(first[0])[:2]
        pv = protos.get((fl, fc))
        if not pv or (id(interp), pv) in seen:
            continue
        seen.add((id(interp), pv))
        # collect every local declared in the interpreter prologue
        names = []
        last_local = None
        for st in first:
            if st.get('type') != 'AstStatLocal':
                break
            for v in st.get('vars', []):
                nm = v.get('name', {}).get('name') if isinstance(v.get('name'), dict) else v.get('name')
                if nm:
                    names.append(nm)
            last_local = st
        if last_local is None:
            continue
        l2, c2 = vmmap.loc(last_local)[2:]
        cap = ''.join('__PA[%s].%s=%s;' % (pv, nm, nm) for nm in names)
        code = (';if __PA and not __PA[%s] then __PA[%s]={};__PA.n=__PA.n+1;'
                '__PA[%s].__seq=__PA.n;__PA[%s].__maker="v152entry@%d,%d";%s end;'
                % (pv, pv, pv, pv, l2, c2, cap))
        inserts.append((l2, c2, code))
    for l, c, code in sorted(inserts, reverse=True):
        if l < len(lines):
            lines[l] = lines[l][:c] + code + lines[l][c:]
    return '\n'.join(lines)


_orig = plugin_driver.patch_entries


def patched(source, path):
    out = _orig(source, path)
    try:
        out = patch_entry_dump(out, path)
    except Exception as e:
        print('[v152 entrydump] skipped: %s: %s' % (type(e).__name__, e), file=sys.stderr)
    return out


def main():
    if len(sys.argv) < 2:
        print(__doc__)
        return 2
    plugin_driver.patch_entries = patched
    sys.argv = ['deob.py'] + sys.argv[1:]
    import deob
    return deob.main()


if __name__ == '__main__':
    sys.exit(main())
