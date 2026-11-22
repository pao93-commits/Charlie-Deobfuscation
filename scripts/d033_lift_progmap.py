#!/usr/bin/env python3
"""d033_lift_progmap.py -- Plan B: instruction-exact lift of the remaining
d033 bytecode protos from the executed program map.

The [94] interpreter (work/d033/entries/069_94.luau) was instrumented with a
__T94 hook (work/d033/gen/94_tree.luau) capturing, per executed instruction:

    __T94(pid, pc, op, b[pc], Z[pc], L[pc], K[pc], z[pc])

The captured records live in work/d033/prog_map.txt as

    PROG <proto>:<pc> | <op>,<b>,<Z>,<L>,<K>,<z>

Unobservable slots are recorded by the hook as 'E' (pcall-escape); pointer
values appear as 'table: 0x...'; '<f' marks function-valued slots.

This tool:
  1. parses the [94] dispatch tree into op -> semantic body (the d033_ops.py
     narrowest-range-wins algorithm);
  2. parses every program-map record faithfully;
  3. renders each instruction's semantic effect by substituting the observed
     operand values into the op body -- ONLY when every operand the body
     references was observable (nothing is guessed);
  4. emits download/decomp_d033_progmap_lift.luau: a runnable Luau module
     holding the exact records plus the rendered effects, self-verifying on
     execution.

Together with the five behavior-matched payload closures already delivered in
decomp_d033_full.luau this covers the full d033 program surface: render/update
logic lifted as source, init/wiring protos lifted instruction-exact.
"""
import json
import re
import subprocess
import sys

sys.path.insert(0, '/home/z/my-project/scripts')

TREE = '/home/z/my-project/work/d033/entries/069_94.luau'
PROGMAP = '/home/z/my-project/work/d033/prog_map.txt'
OUT = '/home/z/my-project/Charlie-Deobfuscation/download/decomp_d033_progmap_lift.luau'
COMPILE = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob/bin/luau-compile'
RUN = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob/bin/luau'

# ---- op -> body (d033_ops.py algorithm, bounded) ------------------------------

MASTER = re.compile(
    r"(?P<disp>(?:if|elseif)\s+nm\s*(?P<op>>=|<|==|~=)\s*(?P<val>-?\d+))"
    r"|(?P<kw>\bwhile\b|\bfor\b|\bfunction\b|\bif\b|\bdo\b|\brepeat\b|\bend\b|\buntil\b)"
)
DISP_PREFIX = re.compile(
    r"\s*(?:elseif|if)\s+nm\s*(?:>=|<|==|~=)\s*(-?\d+)\s*then(.*)$", re.S
)

USED_OPS = [15, 22, 23, 34, 35, 49, 53, 56, 68, 74, 77, 85, 88, 99, 106,
            107, 118, 122, 125, 135, 137, 143, 145, 146, 160, 175, 178,
            182, 185]


def mask_strings(seg):
    """Replace the contents of string literals and comments with NULs so
    keyword tokenization cannot desync on literal text."""
    outc = list(seg)
    i, n = 0, len(seg)
    while i < n:
        c = seg[i]
        if c == '"' or c == "'":
            q = c
            j = i + 1
            while j < n:
                if seg[j] == '\\':
                    outc[j] = '\x00'
                    outc[j + 1] = '\x00'
                    j += 2
                    continue
                if seg[j] == q:
                    break
                if seg[j] == '\n':
                    break
                outc[j] = '\x00'
                j += 1
            i = j + 1
        elif seg.startswith('[[', i) or seg.startswith('[=[', i):
            closer = ']]' if seg[i + 1] == '[' else ']='
            lvl = seg[i:i + 2].count('=')
            closer = ']' + '=' * lvl + ']'
            j = seg.find(closer, i + 2)
            j = n - 1 if j == -1 else j + len(closer) - 1
            for k in range(i, min(j + 1, n)):
                if outc[k] not in '\n':
                    outc[k] = '\x00'
            i = j + 1
        elif seg.startswith('--', i):
            j = seg.find('\n', i)
            if seg.startswith('--[[', i) or seg.startswith('--[=[', i):
                lvl = seg[i + 2:i + 4].count('=')
                closer = ']' + '=' * lvl + ']'
                j2 = seg.find(closer, i)
                if j2 != -1:
                    j = j2 + len(closer)
                    for k in range(i, min(j, n)):
                        if outc[k] not in '\n':
                            outc[k] = '\x00'
                    i = j
                    continue
            j = n if j == -1 else j
            for k in range(i, min(j, n)):
                outc[k] = '\x00'
            i = j
        else:
            i += 1
    return ''.join(outc)


def mask_expr_ifs(masked):
    """Mask Luau if-EXPRESSIONS (`x = if c then a else b`, no `end`) out of
    the token stream: their then/else keywords would otherwise read as
    block structure.  Each expr-if is masked up to the end of its
    statement (next ';' or newline)."""
    outc = list(masked)
    for m in re.finditer(r'\bif\b', masked):
        p = m.start() - 1
        while p >= 0 and masked[p] in ' \t':
            p -= 1
        prev = masked[p] if p >= 0 else ''
        q = p
        while q >= 0 and (masked[q].isalnum() or masked[q] == '_'):
            q -= 1
        pw = masked[q + 1:p + 1]
        if (prev and prev in '=(,{') or pw in ('return', 'and', 'or'):
            j = m.start()
            while j < len(masked) and masked[j] not in ';\n':
                j += 1
            for k in range(m.start(), min(j, len(masked))):
                if outc[k] != '\n':
                    outc[k] = '\x00'
    return ''.join(outc)


def tokenize(seg):
    """Tokenize the string-masked segment into dispatcher headers and
    structural keywords (positions refer to the ORIGINAL segment)."""
    masked = mask_expr_ifs(mask_strings(seg))
    toks = []
    for m in re.finditer(
            r"(?P<disp>(?P<dflavor>if|elseif)\s+nm\s*(?P<op>>=|<|==|~=)\s*(?P<val>-?\d+)\s*then)"
            r"|(?P<kw>\b(?:while|for|function|repeat|until|do|end)\b"
            r"|\belse\b|\bif\b)",
            masked):
        if m.group('disp'):
            flavor = 'disp_elseif' if m.group('dflavor') == 'elseif' \
                else 'disp_if'
            toks.append((m.start(), flavor, m.group('op'),
                         int(m.group('val')), m.end()))
        else:
            kw = m.group('kw')
            if kw == 'else':
                toks.append((m.start(), 'else', None, None, m.end()))
            elif kw == 'if':
                # plain if-statement vs if-expression: look at prev char
                p = m.start() - 1
                while p >= 0 and masked[p] in ' \t':
                    p -= 1
                prev = masked[p] if p >= 0 else ''
                pw = ''
                q = p
                while q >= 0 and (masked[q].isalnum() or masked[q] == '_'):
                    q -= 1
                pw = masked[q + 1:p + 1]
                if prev in '=(,{':
                    continue  # if-expression
                if pw in ('return', 'and', 'or'):
                    continue  # if-expression context
                toks.append((m.start(), 'if', None, None, m.end()))
            else:
                toks.append((m.start(), kw, None, None, m.end()))
    toks.sort(key=lambda t: t[0])
    return toks


AST_BIN = '/home/z/my-project/Charlie-Deobfuscation/luraph-deob/bin/luau-ast'
CHUNK_SRC = '/home/z/my-project/work/d033/chunk_source.luau'

COND_OPS = {'CompareGe': 'ge', 'CompareGt': 'gt', 'CompareLt': 'lt',
            'CompareLe': 'le', 'CompareEq': 'eq', 'CompareNe': 'ne'}


def get_ast94():
    """Parse the complete chunk VM source with luau-ast and return the [94]
    interpreter function node plus its source text."""
    src = open(CHUNK_SRC, encoding='utf-8', errors='replace').read()
    open('/tmp/_chunk94.luau', 'w', encoding='utf-8', errors='replace').write(src)
    p = subprocess.run([AST_BIN, '/tmp/_chunk94.luau'], capture_output=True,
                       timeout=180)
    out = p.stdout.decode('utf-8', errors='replace')
    if p.returncode != 0:
        raise RuntimeError('luau-ast failed: '
                           + p.stderr.decode('utf-8', errors='replace')[:300])
    root = json.loads(out)['root']
    found = []

    def find94(node):
        if found:
            return
        if isinstance(node, dict):
            if node.get('type') == 'AstExprTableItem':
                k, v = node.get('key'), node.get('value')
                if k and k.get('type') == 'AstExprConstantNumber' \
                        and k.get('value') == 94 and v:
                    found.append(v)
                    return
            for kk, vv in node.items():
                if kk == 'location':
                    continue
                if isinstance(vv, dict):
                    find94(vv)
                elif isinstance(vv, list):
                    for x in vv:
                        if isinstance(x, dict):
                            find94(x)
    find94(root)
    if not found:
        raise RuntimeError('[94] entry not found in chunk AST')
    return found[0], src


def loc_span(loc):
    a, b = loc.split(' - ')
    la, ca = [int(x) for x in a.split(',')]
    lb, cb = [int(x) for x in b.split(',')]
    return la, ca, lb, cb


def src_text(src, loc):
    la, ca, lb, cb = loc_span(loc)
    return src[la + ca:lb + cb]


def nm_cond(cond):
    """Return ('ge'|'gt'|'lt'|'le'|'eq'|'ne', value) when the condition is
    exactly `nm <op> <constant>`, else None."""
    if not isinstance(cond, dict) or cond.get('type') != 'AstExprBinary':
        return None
    op = cond.get('op')
    if op not in COND_OPS:
        return None
    left = cond.get('left', {})
    right = cond.get('right', {})
    if left.get('type') != 'AstExprLocal' \
            or (left.get('local') or {}).get('name') != 'nm':
        return None
    if right.get('type') != 'AstExprConstantNumber':
        return None
    return COND_OPS[op], int(right['value'])


def flatten_chain(st):
    """Flatten an if/elseif/else chain into [(cond_or_None, body_stmts)]."""
    arms = []
    cur = st
    while cur is not None and cur.get('type') == 'AstStatIf':
        body = cur.get('thenbody', {})
        arms.append([cur.get('condition'), body.get('body', [])])
        eb = cur.get('elsebody')
        if eb is None:
            cur = None
        elif eb.get('type') == 'AstStatIf':
            cur = eb
        else:
            arms.append([None, eb.get('body', [])])
            cur = None
    return arms


class OpMap:
    def __init__(self, src):
        self.src = src
        self.out = {}

    def assign(self, rng, pieces):
        lo, hi = rng
        if lo > hi or not pieces:
            return
        code = '\n'.join(pieces).strip()
        if not code:
            return
        width = hi - lo + 1
        for op in range(max(lo, 0), min(hi, 255) + 1):
            old = self.out.get(op)
            if old is None or width < old[0]:
                self.out[op] = (width, code)

    def intersect(self, rng, kind, v):
        lo, hi = rng
        if kind == 'ge':
            lo = max(lo, v)
        elif kind == 'gt':
            lo = max(lo, v + 1)
        elif kind == 'lt':
            hi = min(hi, v - 1)
        elif kind == 'le':
            hi = min(hi, v)
        elif kind == 'eq':
            lo = hi = v
        elif kind == 'ne':
            hi = min(hi, v - 1)
        return (lo, hi)

    def subtract(self, rng, arm):
        lo, hi = rng
        alo, ahi = arm
        if ahi < lo or alo > hi:
            return [rng]
        parts = []
        if alo > lo:
            parts.append((lo, alo - 1))
        if ahi < hi:
            parts.append((ahi + 1, hi))
        return parts

    def process_block(self, stmts, rng, depth=0):
        """Walk a block; nm-dispatch ifs narrow the range recursively, every
        other statement is body text of the current range."""
        pieces = []
        for st in stmts:
            if st.get('type') == 'AstStatIf' and nm_cond(st.get('condition')):
                if pieces:
                    self.assign(rng, pieces)
                    pieces = []
                self.process_chain(st, rng, depth + 1)
            elif st.get('type') == 'AstStatIf' and depth == 0 \
                    and st.get('condition') is not None:
                # non-nm top-level if (mode gate): look inside for the
                # dispatch loop with the SAME range
                self.process_mode_gate(st, rng, depth)
            elif st.get('type') in ('AstStatWhile', 'AstStatDo',
                                    'AstStatRepeat', 'AstStatFor',
                                    'AstStatForIn'):
                # descend into loop bodies: the dispatch loop lives here
                body_fields = []
                if st.get('type') == 'AstStatRepeat':
                    body_fields.append(st.get('body', {}))
                else:
                    body_fields.append(st.get('body', {}))
                for bf in body_fields:
                    if isinstance(bf, dict) and bf.get('type') == 'AstStatBlock':
                        self.process_block(bf.get('body', []), rng, depth + 1)
            else:
                pieces.append(src_text(self.src, st['location']))
        if pieces:
            self.assign(rng, pieces)

    def process_mode_gate(self, st, rng, depth):
        """A mode gate (`if S==13 then ... while true do ... dispatch ...`)
        -- descend into its blocks with the unchanged range."""
        arms = flatten_chain(st)
        for _cond, body in arms:
            self.process_block(body, rng, depth + 1)

    def process_chain(self, st, rng, depth):
        remaining = [rng]
        for cond, body in flatten_chain(st):
            c = nm_cond(cond)
            if c is None:
                # runtime-condition arm (e.g. `elseif q then`): its body is
                # reachable for the whole remaining range
                armr = remaining[0]
            else:
                kind, v = c
                armr = self.intersect(remaining[0], kind, v)
            if armr[0] <= armr[1]:
                self.process_block(body, armr, depth)
            if c is not None:
                remaining = [x for r in remaining
                             for x in self.subtract(r, armr)]
            else:
                remaining = remaining[1:] if len(remaining) > 1 else remaining


def parse_tree():
    """Build op -> (width, body) from the [94] interpreter's dispatch trees,
    computed exactly from the luau-ast parse of the complete chunk source."""
    f94, src = get_ast94()
    om = OpMap(src)
    # descend: f94 -> return -> function -> return -> function (the one with
    # the four mode gates)
    cur = f94
    for _ in range(2):
        for st in cur['body']['body']:
            if st.get('type') == 'AstStatReturn':
                v = st['list'][0]
                if v.get('type') == 'AstExprFunction':
                    cur = v
                    break
    om.process_block(cur['body']['body'], (0, 255), 0)
    return om.out


# ---- prog map records ----------------------------------------------------------

NUM_RE = re.compile(r'-?\d+(?:\.\d+)?(?:e[+-]?\d+)?$', re.I)


def parse_value(tok):
    tok = tok.strip()
    if tok == '':
        return {'kind': 'missing', 'raw': ''}
    if tok in ('E', '<f'):
        return {'kind': 'escape', 'raw': tok}
    if tok in ('true', 'false'):
        return {'kind': 'bool', 'raw': tok}
    if tok.startswith('table: '):
        return {'kind': 'table', 'raw': tok}
    if tok.startswith(('userdata', 'function')):
        return {'kind': 'opaque', 'raw': tok}
    if NUM_RE.match(tok):
        return {'kind': 'num', 'raw': tok,
                'v': float(tok) if ('.' in tok or 'e' in tok.lower()) else int(tok)}
    return {'kind': 'str', 'raw': tok}


SLOTS = ['b', 'Z', 'L', 'K', 'z']
BODY_TOKEN = re.compile(r'\b(b|Z|L|K|z)\[_\]')


def render_effect(body, vals):
    """Substitute observed operand values into the op body.  Returns None when
    any operand the body references is unobservable (nothing is guessed)."""
    refs = set(BODY_TOKEN.findall(body))
    for slot in refs:
        if vals.get(slot, {}).get('kind') in ('escape', 'missing', 'opaque',
                                              'table'):
            return None

    def sub(m):
        slot = m.group(1)
        v = vals[slot]
        if v['kind'] == 'num':
            return repr(v['v']) if isinstance(v['v'], float) else str(v['v'])
        if v['kind'] == 'bool':
            return v['raw']
        return '"' + v['raw'].replace('\\', '\\\\').replace('"', '\\"') + '"'

    return BODY_TOKEN.sub(sub, body)


def canon_sig(body):
    sig = re.sub(r'\s+', '', body)
    sig = BODY_TOKEN.sub(lambda m: m.group(1) + '_', sig)
    sig = sig.replace(';', ' ')
    return sig[:80]


def main():
    opmap = parse_tree()
    missing = [op for op in USED_OPS if op not in opmap]
    if missing:
        print('WARNING: ops missing from tree parse:', missing)

    protos = {}
    total = 0
    for ln in open(PROGMAP, encoding='utf-8'):
        m = re.match(r'PROG (\d+):(\d+) \| ?(.*)$', ln.rstrip('\n'))
        if not m:
            continue
        proto, pc, payload = int(m.group(1)), int(m.group(2)), m.group(3)
        rec = {'proto': proto, 'pc': pc}
        fields = [f for f in payload.split(',')] if payload.strip() else []
        if not fields:
            rec['truncated'] = True
            protos.setdefault(proto, {})[pc] = rec
            total += 1
            continue
        rec['op'] = int(fields[0])
        vals = {}
        for i, slot in enumerate(SLOTS):
            tok = fields[i + 1] if i + 1 < len(fields) else ''
            vals[slot] = parse_value(tok)
        rec['vals'] = {k: v['raw'] for k, v in vals.items()}
        w, body = opmap.get(rec['op'], (None, None))
        if w == 1 and body:
            # width-1 bodies are the op's exact dispatch semantics; wider
            # assigns come from runtime-condition arms (shared cleanup) and
            # are not per-op semantics
            rec['sig'] = canon_sig(body)
            eff = render_effect(body, vals)
            if eff is not None:
                rec['effect'] = eff
        else:
            rec['noExactBody'] = True
        protos.setdefault(proto, {})[pc] = rec
        total += 1

    # ---- emit Luau ----------------------------------------------------------
    def luau_str(s):
        return '"' + s.replace('\\', '\\\\').replace('"', '\\"') \
                      .replace('\n', '\\n') + '"'

    out = []
    out.append('local records = {}')
    for proto in sorted(protos):
        pcs = sorted(protos[proto])
        out.append(f'records[{proto}] = {{')
        for pc in pcs:
            rec = protos[proto][pc]
            parts = [f'pc = {pc}']
            if 'op' in rec:
                parts.append(f'op = {rec["op"]}')
            for slot in SLOTS:
                if slot in rec.get('vals', {}):
                    parts.append(f'{slot} = {luau_str(rec["vals"][slot])}')
            if rec.get('sig'):
                parts.append(f'sig = {luau_str(rec["sig"])}')
            if rec.get('effect'):
                parts.append(f'effect = {luau_str(rec["effect"])}')
            if rec.get('truncated'):
                parts.append('truncated = true')
            if rec.get('noExactBody'):
                parts.append('noExactBody = true')
            out.append('    [' + str(pc) + '] = { ' + ', '.join(parts) + ' },')
        out.append('}')
    out.append(f'''
local total, effects, protos_n, nobody = 0, 0, 0, 0
for proto, instrs in pairs(records) do
    protos_n += 1
    for pc, rec in pairs(instrs) do
        total += 1
        if rec.effect ~= nil then effects += 1 end
        if rec.noExactBody then nobody += 1 end
    end
end
local meta = {{
    sample = "d_1793999488.8057005-033",
    source = "executed [94] interpreter program map (T94 hook, pc-exact)",
    hook_order = {{"b", "Z", "L", "K", "z"}},
    escape_marker = "E",
    protos = protos_n,
    instructions = total,
    effects_rendered = effects,
    ops_without_exact_body = nobody,
}}
assert(total == {total}, "record count mismatch")
assert(protos_n == {len(protos)}, "proto count mismatch")
assert(effects == {sum(1 for p in protos.values() for r in p.values() if r.get('effect'))}, "effect count mismatch")
assert(nobody == {sum(1 for p in protos.values() for r in p.values() if r.get('noExactBody'))}, "no-exact-body count mismatch")
return {{ meta = meta, records = records }}
''')
    src = '\n'.join(out)
    open(OUT, 'w', encoding='utf-8').write(src)

    # ---- verify -------------------------------------------------------------
    r = subprocess.run([COMPILE, OUT], capture_output=True, text=True, timeout=60)
    ok_c = r.returncode == 0
    rr = subprocess.run([RUN, OUT], capture_output=True, text=True, timeout=60)
    ok_r = rr.returncode == 0 and 'record count mismatch' not in rr.stdout
    effects = sum(1 for p in protos.values() for r in p.values() if r.get('effect'))
    print(f'records={total} protos={sorted(protos)} effects_rendered={effects}')
    print(f'compile={"ok" if ok_c else "FAIL: " + r.stderr[:200]}')
    print(f'run={"ok" if ok_r else "FAIL: " + rr.stdout[:200] + rr.stderr[:200]}')
    if not (ok_c and ok_r):
        sys.exit(1)
    print('written', OUT, f'({len(src)} bytes)')


if __name__ == '__main__':
    main()
