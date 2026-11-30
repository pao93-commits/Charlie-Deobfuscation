#!/usr/bin/env python3
"""luaq_autorename.py -- semantic auto-renamer for the reconstructed Luaq
source.

Renames VM-mangled identifiers by their USAGE and CONTENT:

  register dataflow (per function):
    rN = env["pcall"]        -> env_read        (reused loader register)
    rM = {rN} (N holds an    -> wrapped_pcall   (the __call indirection
        env global)                              cell for that global)
    rN = P_root_1_12         -> fn_<semantic>   (closure reference)
    rN = "literal" (1 use)   -> inlined or str_<literal>
    rN = <number>            -> num_<value>
    rN = table.pack(f(...))  -> pack_result
    mixed/accumulator        -> tmpN (positional, stays unique)

  function names:
    content classification: which globals are pinned, probe calls,
    closure construction, state machines, VM markers -> descriptive
    names with a positional fallback

  cell names: K1 -> cell_1 (or loopcell when used as a for-guard counter)

Scope-safe: registers are function-level locals of the reconstruction,
renames apply per function with word boundaries; name collisions get
suffixes. Output is validated by the caller via bin/luau-ast and the
execution harness.
"""
import re
import sys
import pathlib

ROOT = pathlib.Path(__file__).resolve().parent.parent
SRC = ROOT / 'work' / 'luaq' / 'restructured.luau'
DST = ROOT / 'work' / 'luaq' / 'renamed.luau'

ASSIGN = re.compile(r'^(\s*)([A-Za-z_]\w*)\s*=\s*(.*)$')
MULTI_ASSIGN = re.compile(r'^(\s*)([\w,\s]+)\s*=\s*(.*)$')
ENVREAD = re.compile(r'^env\[\s*"(?:[^"\\]|\\.)*"\s*\]$')
ENVNAME = re.compile(r'^env\[\s*"((?:[^"\\]|\\.)*)"\s*\]$')
WRAPPER = re.compile(r'^\{\s*(r\d+)\s*\}$')
REGREF = re.compile(r'\br(\d+)\b')
FUNCREF = re.compile(r'\bP_(\w+)\b')
STRCONST = re.compile(r'^"(?:[^"\\]|\\.)*"$')
NUMCONST = re.compile(r'^-?\d+(?:\.\d+)?$')


def sanitize(name):
    name = re.sub(r'\W', '_', name)
    if name and name[0].isdigit():
        name = '_' + name
    return name[:40] or 'x'


def analyze_function(body, fname):
    """Scan a function body -> register usage map with dominant kinds."""
    regs = {}

    def reg(n):
        return regs.setdefault(int(n),
                               {'kinds': {}, 'info': None,
                                'assigns': 0, 'uses': 0})

    cur_env_global = {}
    for ln in body:
        m = ASSIGN.match(ln)
        if m:
            tgt, rhs = m.group(2), m.group(3).strip()
            mnum = REGREF.fullmatch(tgt)
            if mnum:
                n = reg(mnum.group(1))
                n['assigns'] += 1
                e = ENVNAME.match(rhs)
                w = WRAPPER.match(rhs)
                kind = 'mixed'
                info = None
                if e:
                    kind = 'envread'
                    cur_env_global[tgt] = e.group(1)
                elif w:
                    src = w.group(1)
                    g = cur_env_global.get(src)
                    if g and regs.get(int(src[1:]), {}).get('dominant') \
                            == 'envread':
                        kind = 'wrap'
                        info = g
                    else:
                        kind = 'wrapother'
                        info = src
                elif FUNCREF.fullmatch(rhs):
                    kind = 'funcref'
                    info = rhs
                elif STRCONST.fullmatch(rhs):
                    kind = 'str'
                    info = rhs[1:-1]
                elif NUMCONST.fullmatch(rhs):
                    kind = 'num'
                    info = rhs
                elif rhs.startswith('table.pack('):
                    kind = 'pack'
                elif rhs == '...':
                    kind = 'arg'
                n['kinds'][kind] = n['kinds'].get(kind, 0) + 1
                if kind in ('wrap', 'funcref', 'str', 'num'):
                    n['info'] = info
            continue
    for ln in body:
        for r in re.findall(r'\br(\d+)\b', ln):
            n = reg(r)
            n['uses'] += 1
    for n, info in regs.items():
        if info['kinds']:
            info['dominant'] = max(info['kinds'],
                                    key=lambda k: info['kinds'][k])
        else:
            info['dominant'] = None
    return regs


def name_for(reg):
    k = reg.get('dominant')
    if k == 'envread':
        return 'env_read'
    if k == 'wrap':
        return 'wrapped_' + sanitize(reg['info'])
    if k == 'funcref':
        return 'fn_' + sanitize(str(reg['info'])).lower().lstrip('p_')
    if k == 'str':
        v = reg['info'] or ''
        if len(v) <= 16 and v.isalnum():
            return 'str_' + sanitize(v)
        return 'const_' + sanitize(repr(len(v)))
    if k == 'num':
        return 'num_' + sanitize(reg['info'])
    if k == 'pack':
        return 'pack_result'
    if k == 'arg':
        return 'arg_bind'
    if k == 'wrapother':
        return 'wrap_tmp'
    return None


def classify_function(body, fname):
    """Semantic name for a whole function by its content."""
    text = '\n'.join(body)
    if 'VMSTMT' in text:
        return 'vm_mega_' + sanitize(fname.split('_')[-1])
    globals_read = re.findall(r'env\[\s*"((?:[^"\\]|\\.)*)"\s*\]', text)
    wraps = re.findall(r'= \{\s*r\d+\s*\}', text)
    closures = re.findall(r'= (P_\w+)', text)
    lines = [l.strip() for l in body]
    calls_const = []
    for i, ln in enumerate(lines):
        m = re.match(r'^(r\d+) = (true|false|-?\d+(?:\.\d+)?)$', ln)
        if m:
            for j in range(i + 1, min(i + 4, len(lines))):
                if re.match(r'^%s\(\)\s*$' % m.group(1), lines[j]):
                    calls_const.append(m.group(2))
                    break
    calls_string = []
    for i, ln in enumerate(lines):
        m = re.match(r'^(r\d+) = "((?:[^"\\]|\\.)*)"$', ln)
        if m:
            for j in range(i + 1, min(i + 4, len(lines))):
                if re.match(r'^%s\(' % m.group(1), lines[j]):
                    calls_string.append(m.group(2)[:12])
                    break
    calls_nil = bool(re.search(r'^r\d+ = nil\s*$', text, re.M) and
                     re.search(r'^r\d+\(', text, re.M))
    strings = re.findall(r'= "((?:[^"\\]|\\.)*)"', text)
    readable = [s for s in strings if len(s) >= 10 and
                re.fullmatch(r'[ -~]{10,}', s)]
    tail = fname.split('_')[-1] if '_' in fname else fname
    if calls_string or calls_const or calls_nil:
        if globals_read and wraps:
            pass
        else:
            what = calls_string[0] if calls_string else (
                calls_const[0] if calls_const else 'nil')
            return 'probe_call_' + sanitize(str(what))
    if readable:
        s = readable[0]
        words = s.split()[:3]
        return 'msg_' + sanitize('_'.join(w.lower() for w in words))
    if globals_read and len(wraps) >= len(globals_read) * 0.6:
        libs = sorted(set(globals_read))
        if len(libs) <= 3:
            return 'pin_' + '_'.join(sanitize(x) for x in libs)
        return 'pin_%d_globals' % len(libs)
    if re.search(r'return table\.unpack\(\{\}, 1, \d+\)', text):
        return 'return_consts_' + tail
    if closures and not globals_read:
        return 'build_closures_%s' % tail
    if 'while true do' in text and 'st ==' in text:
        return 'state_machine_' + tail
    if globals_read:
        libs = sorted(set(globals_read))
        return 'use_' + '_'.join(sanitize(x) for x in libs[:2])
    return 'fn_' + tail


def rename_function(body, fname, taken):
    regs = analyze_function(body, fname)
    renames = {}
    for n, info in sorted(regs.items()):
        if info.get('assigns', 0) == 0:
            continue
        nm = name_for(info)
        if nm is None:
            nm = 'tmp%d' % n
        base = nm
        k = 2
        while nm in taken:
            nm = f'{base}_{k}'
            k += 1
        taken.add(nm)
        renames[n] = nm
    out = []
    for ln in body:
        def sub(m):
            n = int(m.group(1))
            return renames.get(n, m.group(0))
        out.append(REGREF.sub(sub, ln))
    return out, renames


def _depth_delta(line):
    s = line.strip()
    tok = s.split()
    if not tok:
        return 0
    t = tok[0]
    if s.endswith('then') and t == 'if':
        return 1
    if t in ('while', 'for', 'function', 'repeat') or \
            (t == 'do' and s == 'do'):
        return 1
    if s == 'end' or s == 'until':
        return -1
    return 0


FUNCDEF = re.compile(r'^(local )?function ([A-Za-z_]\w*)\(')
ASSIGNFUNC = re.compile(r'^(local )?([A-Za-z_]\w*)\s*=\s*function\s*\(')
METHODDEF = re.compile(r'^(local )?function ([A-Za-z_][\w.]*):?([A-Za-z_]\w*)\(')


def _fn_header_name(ln):
    """Extract (match_obj, name) for any function-definition header form."""
    m = FUNCDEF.match(ln)
    if m:
        return m, m.group(2), 'plain'
    m = ASSIGNFUNC.match(ln)
    if m:
        return m, m.group(2), 'assign'
    m = METHODDEF.match(ln)
    if m and '.' in m.group(2):
        return m, m.group(2).split('.')[-1], 'method'
    return None, None, None


def rename_all(src_lines):
    """Split the file into functions (depth-aware), rename each.

    Broadened (user directive): recognizes ALL function header forms --
    `function P_x(`, `local function any_name(`, `any_name=function(`,
    `function T.method(` -- not just the P_ prefix.
    """
    functions = []
    cur_name, cur_body, cur_form = None, [], None
    prelude = []
    depth = 0
    for ln in src_lines:
        m, nm, form = _fn_header_name(ln)
        if m and cur_name is None:
            cur_name = nm
            cur_form = form
            cur_body = [ln]
            depth = 1
            continue
        if cur_name is not None:
            cur_body.append(ln)
            depth += _depth_delta(ln)
            if depth <= 0 and (ln.strip() == 'end' or ln.strip() == ''):
                if ln.strip() == 'end':
                    functions.append((cur_name, cur_body))
                    cur_name = None
                    cur_body = []
                    depth = 0
            continue
        prelude.append(ln)
    fn_names = {}
    fn_taken = set()
    for name, body in functions:
        semantic = classify_function(body, name)
        base = semantic
        final = base
        k = 2
        while final in fn_taken:
            final = f'{base}_{k}'
            k += 1
        fn_taken.add(final)
        fn_names[name] = final
    out = list(prelude)
    # generalized reference regex: any DEFINED function name (word-bounded),
    # so call sites of `local function foo(` style functions rename too
    allfn = sorted((re.escape(n) for n in fn_names), key=len, reverse=True)
    fnref_re = re.compile(r'\b(' + '|'.join(allfn) + r')\b') if allfn else FUNCREF
    for name, body in functions:
        newname = fn_names[name]
        renamed_lines = []
        for ln in body:
            def fsub(m):
                return fn_names.get(m.group(0), m.group(0))
            renamed_lines.append(fnref_re.sub(fsub, ln))
        head = renamed_lines[0]
        # rebind the header line for every recognized form
        _m, _nm, form = _fn_header_name(head)
        if form == 'plain':
            renamed_lines[0] = re.sub(r'function [A-Za-z_]\w*\(',
                                      f'function {newname}(', head)
        elif form == 'assign':
            renamed_lines[0] = re.sub(r'^((?:local )?)[A-Za-z_]\w*(\s*=\s*function\s*\()',
                                      rf'\g<1>{newname}\2', head)
        elif form == 'method':
            renamed_lines[0] = re.sub(r'(function [A-Za-z_][\w.]*)[.:][A-Za-z_]\w*\(',
                                      rf'\g<1>.{newname}(', head)
        taken = set(fn_names.values())
        body2, renames = rename_function(renamed_lines[1:-1], newname, taken)
        out.extend([renamed_lines[0]])
        out.extend(body2)
        out.extend(renamed_lines[-1:])
        out.append('')
    return '\n'.join(out) + '\n', fn_names


def main():
    src = SRC.read_text()
    text, fn_names = rename_all(src.split('\n'))
    DST.write_text(text)
    print(f'wrote {DST}: {len(text)} bytes, {text.count(chr(10))} lines')
    print(f'functions renamed: {len(fn_names)}')
    for k, v in sorted(fn_names.items()):
        print(f'  {k:24s} -> {v}')


if __name__ == '__main__':
    main()
