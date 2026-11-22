#!/usr/bin/env python3
"""defactorize.py -- collapse lifter proto factories into named functions.

The lift pipeline emits protos with captured upvalues as doubly-nested
factories:

    pN = function(a, b, ...)            -- upvalue-slot factory (all nil)
        return function(s, ...)         -- state factory: s = { ENV, SCRATCH }
            local X = s[1]              -- captured env table
            local Y = s[2]              -- captured scratch cell (optional)
            return function()           -- THE REAL PAYLOAD FUNCTION
                <body>
            end
        end
    end
    local state = { ENV, { ... } }      -- VM loader state literal
    TGT.method = pN(nil, ...)(nil, state)
    ...
    return { [N] = pN, ... }            -- program-map table (loader artifact)

This pass rewrites that pattern automatically and generically:

  * the real function is emitted as `function TGT.method()` (name derived
    from the binding target) or `local function name()` for local targets;
  * captured env vars are rebound to the state literal's elements
    (`local X = ENV`; literal sub-elements are spliced verbatim);
  * a scratch cell that never escapes (only subfield-written) is dropped
    together with its write statements -- provably dead;
  * the loader state literal, the pN forward decls and the program-map
    return table are removed;
  * any pN that cannot be proven safe to collapse is left untouched and
    reported (skip policy: nothing is guessed).

Safety checks per factory: the real body must not reference any factory
parameter (outer or inner) outside the state-decl lines, and must never
reassign an env var directly (subfield access only).

Usage: python3 defactorize.py IN.luau [OUT.luau]
"""
import json
import re
import subprocess
import sys

AST = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob/bin/luau-ast'


def ast_json(path):
    p = subprocess.run([AST, path], capture_output=True, text=True, timeout=120)
    if p.returncode != 0:
        raise RuntimeError('luau-ast failed: ' + p.stderr[:300])
    return json.loads(p.stdout)['root']


def span(loc):
    a, b = loc.split(' - ')
    return tuple(int(x) for x in a.split(',')), tuple(int(x) for x in b.split(','))


class FileMap:
    def __init__(self, text):
        self.lines = text.split('\n')
        self.offs = [0]
        for ln in self.lines:
            self.offs.append(self.offs[-1] + len(ln) + 1)
        self.text = text

    def off(self, pos):
        line, col = pos
        return self.offs[line] + col

    def seg(self, loc):
        a, b = span(loc)
        return self.text[self.off(a):self.off(b)]


def expr_text(fm, node):
    a, b = span(node['location'])
    return fm.text[fm.off(a):fm.off(b)]


def local_name(node):
    """Name of a variable-reference expression (local/global)."""
    if node.get('type') == 'AstExprLocal':
        return (node.get('local') or {}).get('name')
    if node.get('type') == 'AstExprGlobal':
        return node.get('name')
    return None


def param_names(fn_node):
    return [a.get('name') for a in (fn_node.get('args') or [])]


def ident_name(fm, node):
    t = node.get('type')
    if t in ('AstExprLocal', 'AstExprGlobal'):
        return local_name(node)
    if t == 'AstExprIndexName':
        base = ident_name(fm, node.get('expr', {}))
        if base:
            sep = ':' if node.get('op') == ':' else '.'
            return base + sep + node.get('index', '')
    return None


def is_pname(x):
    return bool(re.fullmatch(r'p\d+', x or ''))


def walk(node, fn):
    fn(node)
    for k, v in node.items():
        if k in ('location', 'luauType'):
            continue
        if isinstance(v, dict):
            walk(v, fn)
        elif isinstance(v, list):
            for x in v:
                if isinstance(x, dict):
                    walk(x, fn)


def table_elem_map(table_node):
    """Resolve a table literal to {index: value_node} (positional + numeric keys)."""
    out = {}
    pos = 1
    for it in table_node.get('items', []):
        key = it.get('key')
        val = it.get('value')
        if key is not None and key.get('type') == 'AstExprConstantNumber':
            out[int(key['value'])] = val
        else:
            out[pos] = val
            pos += 1
    return out


def stat_values(st):
    return st.get('list') or st.get('values') or []


# ---- factory shape analysis -------------------------------------------------

def analyze_factory(fm, fn_node):
    if fn_node is None or fn_node.get('type') != 'AstExprFunction':
        return None
    body = fn_node.get('body', {})
    sts = body.get('body', []) if body.get('type') == 'AstStatBlock' else []
    if len(sts) != 1 or sts[0].get('type') != 'AstStatReturn':
        return None
    inner = stat_values(sts[0])[0]
    if not inner or inner.get('type') != 'AstExprFunction':
        return None
    ist = inner.get('body', {}).get('body', [])
    if not ist or ist[-1].get('type') != 'AstStatReturn':
        return None
    ret = stat_values(ist[-1])[0]
    if not ret or ret.get('type') != 'AstExprFunction':
        return None
    if ret.get('body', {}).get('type') != 'AstStatBlock':
        return None
    iparams = param_names(inner)
    decls = []
    for st in ist[:-1]:
        if st.get('type') != 'AstStatLocal':
            return None
        vars_ = st.get('vars', [])
        vals = st.get('values', [])
        if len(vars_) != 1 or len(vals) != 1:
            return None
        val = vals[0]
        if val.get('type') != 'AstExprIndexExpr':
            return None
        base = val.get('expr', {})
        idx = val.get('index', {})
        if base.get('type') != 'AstExprLocal' \
                or idx.get('type') != 'AstExprConstantNumber':
            return None
        if (base.get('local') or {}).get('name') not in iparams:
            return None
        decls.append((vars_[0].get('name'), expr_text(fm, val),
                      vars_[0].get('location')))
    return {
        'outer_params': param_names(fn_node),
        'inner_params': iparams,
        'real_params': param_names(ret),
        'decls': decls,
        'real': ret,
        'inner': inner,
    }


def real_body_text(fm, fac):
    a, b = span(fac['real']['body']['location'])
    return fm.text[fm.off(a):fm.off(b)]


def scratch_only(fm, fac, varloc, varname):
    """True if every statement referencing the local declared at `varloc`
    only writes through subscript chains rooted at it and never lets the
    cell escape.  Returns (ok, spans)."""
    spans = []
    for st in fac['real']['body'].get('body', []):
        used = []

        def scan(n, used=used):
            if n.get('type') == 'AstExprLocal' \
                    and (n.get('local') or {}).get('location') == varloc:
                used.append(n)
        walk(st, scan)
        if not used:
            continue
        if st.get('type') != 'AstStatAssign':
            return False, spans
        lhs = st['vars'][0]
        node, rooted = lhs, False
        while node.get('type') == 'AstExprIndexExpr':
            base = node.get('expr', {})
            if base.get('type') == 'AstExprLocal' \
                    and (base.get('local') or {}).get('location') == varloc:
                rooted = True
                break
            node = base
        if not rooted:
            return False, spans
        rhs_txt = ' '.join(expr_text(fm, v) for v in stat_values(st))
        if re.search(r'\b%s\b' % re.escape(varname), rhs_txt):
            return False, spans
        spans.append(st['location'])
    return True, spans


def refs_params(fm, fac, fn_node, inner_node):
    """Exact scope-aware check: the AST resolves every AstExprLocal reference
    to its declaring local via `local.location`; a body reference is illegal
    only if it resolves to one of the factory parameter declarations."""
    param_locs = set()
    for a in (fn_node.get('args') or []):
        param_locs.add(a.get('location'))
    for a in (inner_node.get('args') or []):
        param_locs.add(a.get('location'))
    hits = []

    def scan(n):
        if n.get('type') == 'AstExprLocal' \
                and (n.get('local') or {}).get('location') in param_locs:
            hits.append((n.get('local') or {}).get('name'))
    walk(fac['real'], scan)
    return hits


def env_reassigned(fm, fac, varloc):
    hits = []

    def scan(n):
        if n.get('type') == 'AstStatAssign':
            for v in n.get('vars', []):
                if v.get('type') == 'AstExprLocal' \
                        and (v.get('local') or {}).get('location') == varloc:
                    hits.append(n)
    walk(fac['real'], scan)
    return hits


# ---- main ---------------------------------------------------------------------

def run(inp, outp):
    src = open(inp, encoding='utf-8').read()
    fm = FileMap(src)
    tmp = '/tmp/_defac_input.luau'
    open(tmp, 'w', encoding='utf-8').write(src)
    root = ast_json(tmp)

    proto_defs, proto_decls = {}, []
    table_inits = {}      # name -> (loc, table_node)
    ret_map = None
    bind_stmts = []       # (stmt_loc, [(pname, target, outer_call_args)])
    state_decl = None

    for st in root.get('body', []):
        t = st.get('type')
        loc = st['location']
        if t == 'AstStatLocal':
            names = [v.get('name') for v in st.get('vars', [])]
            vals = st.get('values', [])
            if names and all(is_pname(n) for n in names) and not vals:
                proto_decls.append(loc)
            elif len(names) == 1 and len(vals) == 1 \
                    and vals[0].get('type') == 'AstExprTable':
                table_inits[names[0]] = (loc, vals[0])
        elif t == 'AstStatAssign':
            pairs = []
            vars_, vals = st.get('vars', []), st.get('values', [])
            all_pairs = True
            for i, v in enumerate(vars_):
                val = vals[i] if i < len(vals) else None
                if val and val.get('type') == 'AstExprCall' \
                        and (val.get('func') or {}).get('type') == 'AstExprCall':
                    inner_call = val['func']
                    f2 = inner_call.get('func', {})
                    pname = local_name(f2) if f2.get('type') == 'AstExprLocal' else None
                    if pname and is_pname(pname):
                        tgt = ident_name(fm, v)
                        if tgt:
                            pairs.append((pname, tgt, val.get('args', [])))
                            continue
                all_pairs = False
            if pairs and all_pairs:
                bind_stmts.append((loc, pairs))
            elif not pairs:
                for i, v in enumerate(vars_):
                    nm = local_name(v)
                    if is_pname(nm) and i < len(vals) \
                            and vals[i].get('type') == 'AstExprFunction':
                        proto_defs[nm] = loc
        elif t == 'AstStatFunction':
            nm = ident_name(fm, st)
            if is_pname(nm):
                proto_defs[nm] = loc
        elif t == 'AstStatReturn':
            vals = stat_values(st)
            if len(vals) == 1 and vals[0].get('type') == 'AstExprTable':
                fields = vals[0].get('items', [])
                ok = bool(fields)
                for it in fields:
                    k, v = it.get('key'), it.get('value')
                    if not (k and k.get('type') == 'AstExprConstantNumber'
                            and v and v.get('type') == 'AstExprLocal'
                            and is_pname((v.get('local') or {}).get('name'))):
                        ok = False
                        break
                if ok:
                    ret_map = loc

    # state decl = table-local referenced as an arg of some binding call
    arg_names = set()
    for _loc, pairs in bind_stmts:
        for _pn, _tgt, args in pairs:
            for a in args:
                if a.get('type') == 'AstExprLocal':
                    arg_names.add((a.get('local') or {}).get('name'))
    for nm, (loc, node) in table_inits.items():
        if nm in arg_names:
            state_decl = (nm, loc, node)

    report, actions = [], []
    collapsed = set()

    for pname in sorted(proto_defs, key=lambda p: int(p[1:])):
        bound = [(loc, tgt, args) for loc, pairs in bind_stmts
                 for pn, tgt, args in pairs if pn == pname]
        if not bound:
            report.append(f'{pname}: no binding site found -- left as-is')
            continue
        if len(bound) > 1:
            report.append(f'{pname}: {len(bound)} binding sites -- left as-is')
            continue
        stmt_loc, target, args = bound[0]
        stmt_node = None
        for st in root.get('body', []):
            if st['location'] == proto_defs[pname]:
                stmt_node = st
                break
        if stmt_node is None:
            report.append(f'{pname}: def node not found -- left as-is')
            continue
        fn_node = stat_values(stmt_node)[0] \
            if stmt_node.get('type') == 'AstStatAssign' else None
        fac = analyze_factory(fm, fn_node)
        if fac is None:
            report.append(f'{pname}: def does not match factory shape -- left as-is')
            continue
        if refs_params(fm, fac, fn_node, fac['inner']):
            report.append(f'{pname}: real body references factory params -- left as-is')
            continue
        reass = [v for v, _s, _vl in fac['decls'] if env_reassigned(fm, fac, _vl)]
        if reass:
            report.append(f'{pname}: env var(s) {reass} reassigned -- left as-is')
            continue

        # map inner params to outer-call args by position
        arg_for_param = {}
        iparams = fac['inner_params']
        for ai, a in enumerate(args or []):
            if ai < len(iparams):
                arg_for_param[iparams[ai]] = a
        base_param = re.match(r'(\w+)\[', fac['decls'][0][1]).group(1)
        state_node = arg_for_param.get(base_param)
        if state_node and state_node.get('type') == 'AstExprLocal' \
                and (state_node.get('local') or {}).get('name') in table_inits:
            state_node = table_inits[(state_node.get('local') or {}).get('name')][1]

        elem_map = table_elem_map(state_node) if state_node \
            and state_node.get('type') == 'AstExprTable' else None
        env_lines = []
        for var, srctext, _vloc in fac['decls']:
            idx = int(re.match(r'\w+\[(\d+)\]', srctext).group(1))
            elem = elem_map.get(idx) if elem_map else None
            if elem is not None and elem.get('type') in ('AstExprLocal', 'AstExprGlobal'):
                env_lines.append((var, f'local {var} = {local_name(elem)}'))
            elif elem is not None:
                env_lines.append((var, f'local {var} = {expr_text(fm, elem)}'))
            else:
                stxt = expr_text(fm, state_node) if state_node else 'nil'
                env_lines.append((var, f'local {var} = ({stxt})[{idx}]'))

        # dead-scratch elimination for extra env vars
        keep_lines = [l for _v, l in env_lines]
        scratch_spans = []
        for var, _srctext, varloc in fac['decls'][1:]:
            ok, spans = scratch_only(fm, fac, varloc, var)
            if ok:
                scratch_spans.extend(spans)
                keep_lines = [l for l in keep_lines
                              if not l.startswith(f'local {var} =')]
                report.append(f'{pname}: scratch cell {var} never escapes -- '
                              f'{len(spans)} write statement(s) dropped')
            else:
                report.append(f'{pname}: scratch cell {var} escapes -- kept faithfully')

        params = ', '.join(fac['real_params'])
        if '.' in target:
            tbl, meth = target.rsplit('.', 1)
            head = f'function {tbl}.{meth}({params})'
        else:
            head = f'local function {target}({params})'

        body_txt = real_body_text(fm, fac)
        if scratch_spans:
            body_start = fm.off(span(fac['real']['body']['location'])[0])
            cuts = sorted((fm.off(span(s)[0]) - body_start,
                           fm.off(span(s)[1]) - body_start + 1)
                          for s in scratch_spans)
            for a, b in reversed(cuts):
                body_txt = body_txt[:a] + body_txt[b:]
            body_txt = re.sub(r'[ \t]+\n', '\n', body_txt)
            body_txt = re.sub(r'\n{3,}', '\n\n', body_txt)

        # re-level the body: strip its common indent, re-emit at depth 1
        # (skipped when multi-line strings are present -- whitespace inside
        # them must not be touched)
        btxt = body_txt.strip('\n')
        if not re.search(r'\[=*\[', btxt):
            body_lines = btxt.split('\n')
            indents = [len(l) - len(l.lstrip(' \t')) for l in body_lines
                       if l.strip()]
            if indents:
                base = min(indents)
                body_lines = [l[base:] if l.strip() else '' for l in body_lines]
            while body_lines and not body_lines[0].strip():
                body_lines.pop(0)
            while body_lines and not body_lines[-1].strip():
                body_lines.pop()
            btxt = '\n'.join(('    ' + l) if l.strip() else '' for l in body_lines)

        lines = [head]
        for l in keep_lines:
            lines.append('    ' + l)
        lines.append('    ' + btxt)
        lines.append('end')
        newdef = '\n'.join(lines)

        actions.append(('replace', proto_defs[pname], newdef))
        actions.append(('delete', stmt_loc, None))
        collapsed.add(pname)
        report.append(f'{pname}: collapsed -> {target} (env: '
                      + ', '.join(f'{v}={s}' for v, s, _vl in fac['decls']) + ')')

    if ret_map:
        refs = set(re.findall(r'\bp\d+\b', fm.seg(ret_map)))
        if refs and refs <= collapsed:
            actions.append(('delete', ret_map, None))
            report.append('program-map return table removed (loader artifact)')
        elif refs:
            report.append(f'program-map return table KEPT (refs: {sorted(refs)})')

    for dloc in proto_decls:
        names = set(re.findall(r'\bp\d+\b', fm.seg(dloc)))
        if names and names <= collapsed:
            actions.append(('delete', dloc, None))
            report.append('pN forward decl removed')

    if state_decl:
        sname, sloc, _node = state_decl
        survivors = []
        for kind, loc, _n in actions:
            if kind == 'delete':
                a, b = span(loc)
                survivors.append((fm.off(a), fm.off(b) + 1))
        # exclude the decl line itself from the reference search
        a, b = span(sloc)
        survivors.append((fm.off(a), fm.off(b) + 1))
        sim = src
        for a, b in sorted(survivors, reverse=True):
            sim = sim[:a] + sim[b:]
        if not re.search(r'\b%s\b' % re.escape(sname), sim):
            actions.append(('delete', sloc, None))
            report.append(f'loader state decl `{sname}` removed (no remaining refs)')
        else:
            report.append(f'loader state decl `{sname}` KEPT (still referenced)')

    edits = []
    for kind, loc, new in actions:
        a, b = span(loc)
        o1, o2 = fm.off(a), fm.off(b) + 1
        if kind == 'replace':
            while o2 < len(fm.text) and fm.text[o2] == ';':
                o2 += 1
        edits.append((o1, o2, None if kind == 'delete' else new))
    out = src
    for o1, o2, new in sorted(edits, key=lambda e: -e[0]):
        if new is None:
            pre = out[:o1]
            stripped = pre.rstrip('\n')
            if len(pre) - len(stripped) >= 1 and stripped.endswith('\n'):
                o1 = len(stripped) + 1
            post = o2
            while post < len(out) and out[post] in ';\n\t ':
                post += 1
            out = out[:o1] + out[post if '\n' in out[o2:post] else o2:]
        else:
            out = out[:o1] + new + '\n' + out[o2:]
    out = re.sub(r'[ \t]+\n', '\n', out)
    out = re.sub(r'\n{3,}', '\n\n', out)

    print('== defactorize report ==')
    for r in report:
        print(' -', r)
    left = sorted(set(re.findall(r'\bp\d+\b', out)))
    if left:
        print('!! UN-RENAMED PROTO NAMES REMAIN:', left)
        open(outp, 'w', encoding='utf-8').write(out)
        return 1
    open(outp, 'w', encoding='utf-8').write(out)
    print(f'written {outp} ({len(src)} -> {len(out)} bytes)')
    return 0


if __name__ == '__main__':
    inp = sys.argv[1]
    outp = sys.argv[2] if len(sys.argv) > 2 else inp
    sys.exit(run(inp, outp))
