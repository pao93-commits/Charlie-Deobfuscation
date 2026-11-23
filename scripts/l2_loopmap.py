#!/usr/bin/env python3
"""l2_loopmap.py -- extract the op->body map from a selected interpreter loop
of an L2 payload-VM closure (luau-ast based, d033 narrowest-range-wins).
usage: l2_loopmap.py <key> <slot> <loopidx> <dispvar>
  loopidx: 0-based index among `while true do` loops in the interpreter body
"""
import json, sys, os

COND_OPS = {'CompareGe': 'ge', 'CompareGt': 'gt', 'CompareLt': 'lt',
            'CompareLe': 'le', 'CompareEq': 'eq', 'CompareNe': 'ne'}
KEY, SLOT, LOOPIDX, DISPVAR = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), sys.argv[4]
OUTD = '/home/z/my-project/Charlie-Deobfuscation/work/l2'

node = json.load(open(f'{OUTD}/{KEY}_vm{SLOT}_ast.json'))
src = open(f'{OUTD}/{KEY}_vm{SLOT}.luau', encoding='utf-8').read()

def loc_span(loc):
    a, b = loc.split(' - ')
    la, ca = [int(x) for x in a.split(',')]
    lb, cb = [int(x) for x in b.split(',')]
    return la, ca, lb, cb

LINE_STARTS = [0]
for _i, _c in enumerate(src):
    if _c == '\n':
        LINE_STARTS.append(_i + 1)

def src_text(loc):
    la, ca, lb, cb = loc_span(loc)
    return src[LINE_STARTS[la] + ca:LINE_STARTS[lb] + cb]

def nm_cond(cond, var):
    if not isinstance(cond, dict) or cond.get('type') != 'AstExprBinary':
        return None
    if cond.get('op') not in COND_OPS:
        return None
    left, right = cond.get('left', {}), cond.get('right', {})
    if left.get('type') != 'AstExprLocal' or (left.get('local') or {}).get('name') != var:
        return None
    if right.get('type') != 'AstExprConstantNumber':
        return None
    return COND_OPS[cond['op']], int(right['value'])

def flatten_chain(st):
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
    def __init__(self, var):
        self.var = var
        self.out = {}
        self.nodes = {}
        self.shadows = []
    def assign(self, rng, pieces, nodes=None):
        lo, hi = rng
        if lo > hi or not pieces:
            return
        code = '\n'.join(pieces).strip()
        if not code:
            return
        # detect pc-shadowing locals: local X=Z
        if nodes is not None:
            for nd in nodes:
                if nd.get('type') == 'AstStatLocal':
                    vs = nd.get('vars') or []
                    vl = nd.get('values') or []
                    if len(vs) == 1 and len(vl) == 1:
                        nm = vs[0].get('name') or (vs[0].get('local') or {}).get('name')
                        v0 = vl[0]
                        if nm and isinstance(v0, dict) and v0.get('type') == 'AstExprLocal':
                            sv = (v0.get('local') or {}).get('name')
                            if sv:
                                self.shadows.append([nm, lo, hi, sv])
        width = hi - lo + 1
        for op in range(max(lo, 0), min(hi, 255) + 1):
            old = self.out.get(op)
            if old is None or width < old[0]:
                self.out[op] = (width, code)
                if nodes is not None:
                    self.nodes[op] = nodes
    def intersect(self, rng, kind, v):
        lo, hi = rng
        if kind == 'ge': lo = max(lo, v)
        elif kind == 'gt': lo = max(lo, v + 1)
        elif kind == 'lt': hi = min(hi, v - 1)
        elif kind == 'le': hi = min(hi, v)
        elif kind == 'eq': lo = hi = v
        elif kind == 'ne': hi = min(hi, v - 1)
        return (lo, hi)
    def subtract(self, rng, arm):
        lo, hi = rng
        alo, ahi = arm
        if ahi < lo or alo > hi:
            return [rng]
        parts = []
        if alo > lo: parts.append((lo, alo - 1))
        if ahi < hi: parts.append((ahi + 1, hi))
        return parts
    def process_block(self, stmts, rng, depth=0):
        pieces = []
        nodes = []
        for st in stmts:
            if st.get('type') == 'AstStatIf' and nm_cond(st.get('condition'), self.var):
                if pieces:
                    self.assign(rng, pieces, nodes); pieces = []; nodes = []
                self.process_chain(st, rng, depth + 1)
            else:
                pieces.append(src_text(st['location']))
                nodes.append(st)
        if pieces:
            self.assign(rng, pieces, nodes)
    def process_chain(self, st, rng, depth):
        arms = flatten_chain(st)
        cur = [rng]
        for cond, body in arms:
            c = nm_cond(cond, self.var) if cond is not None else None
            nxt = []
            for r in cur:
                if c is None:
                    self.process_block(body, r, depth)
                else:
                    kind, v = c
                    hit = self.intersect(r, kind, v)
                    self.process_block(body, hit, depth)
                    nxt.extend(self.subtract(r, hit))
            cur = nxt

# locate the while-true loops inside the innermost returned function
# node structure: outer fn -> return inner fn -> return interpreter fn
def find_fns(n, acc):
    if isinstance(n, dict):
        if n.get('type') == 'AstExprFunction':
            acc.append(n)
        for kk, vv in n.items():
            if kk == 'location':
                continue
            if isinstance(vv, dict):
                find_fns(vv, acc)
            elif isinstance(vv, list):
                for x in vv:
                    if isinstance(x, dict):
                        find_fns(x, acc)

fns = []
find_fns(node, fns)
# interpreter = the function whose body contains a while-true with the disp var
loops = []
def find_whiles(n):
    if isinstance(n, dict):
        if n.get('type') == 'AstStatWhile' and 'true' in json.dumps(n.get('condition', {})):
            loops.append(n)
        for kk, vv in n.items():
            if kk == 'location':
                continue
            if isinstance(vv, dict):
                find_whiles(vv)
            elif isinstance(vv, list):
                for x in vv:
                    if isinstance(x, dict):
                        find_whiles(x)
find_whiles(node)
print(f'while-true loops found: {len(loops)}')
if LOOPIDX >= len(loops):
    raise RuntimeError('loop index out of range')
loop = loops[LOOPIDX]
body = loop.get('body', {}).get('body', [])
print('loop body statements:', len(body))
for i, st in enumerate(body):
    print(f'  [{i}] {st.get("type")} {src_text(st["location"])[:60]!r}')

# dispatch tree = first if with disp var; tails = the rest
tree = None
tails = []
for st in body:
    if tree is None and st.get('type') == 'AstStatIf' and nm_cond(st.get('condition'), DISPVAR):
        tree = st
    else:
        tails.append(st)
if tree is None:
    raise RuntimeError('no dispatch tree on var ' + DISPVAR)
print('tails:', [src_text(t['location'])[:40] for t in tails])

m = OpMap(DISPVAR)
m.process_chain(tree, (0, 255), 0)
out = {str(op): {'width': w, 'body': b} for op, (w, b) in sorted(m.out.items())}
nodes_out = {str(op): n for op, n in m.nodes.items() if str(op) in out}
json.dump({'loopidx': LOOPIDX, 'dispvar': DISPVAR,
           'tails': [src_text(t['location']) for t in tails],
           'shadows': m.shadows,
           'ops': out,
           'nodes': nodes_out},
          open(f'{OUTD}/{KEY}_loop{LOOPIDX}_ops.json', 'w'), indent=1)
print(f'ops mapped: {len(out)} -> {OUTD}/{KEY}_loop{LOOPIDX}_ops.json')
for op in sorted(m.out, key=int)[:40]:
    w, b = m.out[op]
    print(f'  op {op} (w{w}): {b[:90]!r}')
