#!/usr/bin/env python3
"""luaq_semantics.py -- semantic-core extractor + classifier for the Luaq VM
handlers (work/luaq/pretty/H.luau -> work/luaq/handlers.json).

Each handler body (beautified one-letter names) has this canonical layout:

  [guard] [prologue: vararg/top adjust] [cache validation boilerplate]
  [operand reads: E=..., F=...]  [regmap/G fetch]
  [CORE statements: do ... end blocks operating on p (registers), k (pc), calls]

This script strips the boilerplate, renames operand locals canonically
(A,B,C,D by read order), extracts the CORE, clusters it, and emits a
human-labeled opcode table skeleton: work/luaq/semantics.json
"""
import re, json, pathlib, collections

ROOT = pathlib.Path(__file__).resolve().parent.parent
H = json.loads((ROOT / 'work' / 'luaq' / 'handlers.json').read_text())

# statement-level split of the beautified body
def statements(body):
    out = []
    depth = 0
    cur = ''
    for ch in body:
        if ch == ';':
            out.append(cur.strip())
            cur = ''
        else:
            cur += ch
    if cur.strip():
        out.append(cur.strip())
    return [s for s in out if s]

CORE = {}
for magic, d in H.items():
    body = d['body']
    # cut everything up to the LAST occurrence of "G=I();" or "G=u();" style
    # (the regmap+Gkey fetch completes operand reading)
    # find the final operand-fetch markers
    m = list(re.finditer(r'o(?:2)?,G=(?:k\[4\]|Q\(\)|u\(\)|I\(\));', body))
    if m:
        body = body[m[-1].end():]
    # the remaining "do ... end ;" blocks = the core
    # extract all `do ... end` groups
    cores = []
    # match balanced 'do ' ... ' end ;' sequences (beautified has no nested do in
    # most cores; handle nesting manually)
    i = 0
    while i < len(body):
        if body.startswith('do ', i) or body.startswith('do\n', i):
            depth = 1
            j = i + 2
            while j < len(body) and depth > 0:
                if body.startswith('do ', j) or body.startswith('do\n', j):
                    depth += 1
                    j += 2
                elif body.startswith('end', j):
                    depth -= 1
                    j += 3
                else:
                    j += 1
            cores.append(body[i:j])
            i = j
        else:
            i += 1
    CORE[magic] = cores

# canonical rename of operand locals: collect local decls in read order
def rename_operands(cores):
    text = ' ; '.join(cores)
    # find operand local decls: local E,F; local E; local A,I; etc BEFORE the reads
    return text

# build a coarse signature per handler: the sequence of "p[" writes / k writes /
# call forms in the core
sig = {}
for magic, cores in CORE.items():
    text = ' ; '.join(cores)
    feats = []
    # writes to registers
    for m in re.finditer(r'p\[([^\]]+)\]\s*=\s*([^;]{1,60})', text):
        feats.append(f'W:{m.group(1).strip()}={m.group(2).strip()[:40]}')
    # pc updates
    for m in re.finditer(r'\bk\s*=\s*k\s*([+\-])\s*([^;]{1,30})', text):
        feats.append(f'J:{m.group(1)}{m.group(2).strip()[:20]}')
    # constant materializer calls
    for m in re.finditer(r'I\(b,([^,)]+),([^)]*)\)', text):
        feats.append(f'K:{m.group(1)}|{m.group(2)}')
    # upvalue refs (u[...])
    for m in re.finditer(r'u\[([^\]]+)\]', text):
        feats.append(f'U:{m.group(1)}')
    # function calls p[...](  -- CALL shape
    for m in re.finditer(r'p\[[^\]]+\]\s*\(', text):
        feats.append('CALL')
    # closure creation f( / J( / pb(
    for m in re.finditer(r'\b(J|pb|t|K)\(', text):
        feats.append(f'FN:{m.group(1)}')
    # returns
    if 'return' in text:
        feats.append('RET')
    sig[magic] = feats

# cluster by feature multiset
cl = collections.defaultdict(list)
for magic, feats in sig.items():
    cl[tuple(feats)].append(int(magic))

print(f"feature clusters: {len(cl)}")
# order clusters by size
clusters = sorted(cl.items(), key=lambda kv: -len(kv[1]))
out = []
for i, (k, magics) in enumerate(clusters):
    # show a representative core (smallest body)
    rep = min(magics, key=lambda m: len(H[str(m)]['body']))
    core_txt = ' ; '.join(CORE[str(rep)])[:600]
    out.append({
        'cluster': i, 'n': len(magics), 'magics': sorted(magics),
        'features': list(k), 'rep_magic': rep, 'rep_core': core_txt,
    })
(ROOT / 'work' / 'luaq' / 'semantics.json').write_text(json.dumps(out, indent=1))
print("wrote work/luaq/semantics.json")
for c in out[:18]:
    print(f"[{c['cluster']}] n={c['n']} magics={c['magics'][:6]} feats={c['features'][:6]}")
