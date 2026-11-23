#!/usr/bin/env python3
"""luaq_optable.py -- automatic opcode-role extractor for the Luaq VM.

For each used magic, parses its handler body in pretty/H.luau:
  - the operand reads: `X=o(<cache>[N],<stream>[N],<flag>)` map operand
    position N -> local name X (READ order defines operand number)
  - the core's usage of X: `o[X]` (regmap -> register), `I(b,X,G)` (constant),
    `k=k+X` / `k=k-X` (jump), bare X (raw number), `u[X]` (env)
Emits work/luaq/optable.json: magic -> {names, roles, reads}
"""
import re, json, pathlib, sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SRC = (ROOT / 'work' / 'luaq' / 'pretty' / 'H.luau').read_text()
prog = json.load(open(ROOT / 'work' / 'luaq' / 'dump' / 'program.json'))
used = set()
for p in prog['protos']:
    for i in p['instructions']:
        used.add(i['magic'])


def full_body(magic):
    for probe in (f"if Z=={magic} and P==R and k==Y and P[1]==Z then",
                  f"if not (Z=={magic} and P==R and k==Y and P[1]==Z) then"):
        i = SRC.find(probe)
        if i >= 0:
            seg = SRC[i + len(probe):i + len(probe) + 60000]
            tail = seg.find('S=w[d]-g;')
            return seg[:tail if tail >= 0 else len(seg)]
    return None


READ = re.compile(r'(\w+)=o\((\w+)\[(\d)\],(\w+)\[(\d)\],(\w+)\);')
ARITH = re.compile(r'if (?:not )?\(?\(?G?[>~N]?')

table = {}
for magic in sorted(used):
    b = full_body(magic)
    if b is None:
        table[magic] = {'error': 'body not found'}
        continue
    reads = {}
    for m in READ.finditer(b):
        name, pos = m.group(1), int(m.group(3))
        if pos >= 2:
            reads.setdefault(pos, name)
    # core = after the last regmap fetch
    ms = list(re.finditer(r'[a-zA-Z0-9_]+,G=[a-zA-Z0-9_]+\(\);', b))
    core = b[ms[-1].end():] if ms else b
    core_n = re.sub(r'\s+', ' ', core).strip()
    roles = {}
    for pos, name in sorted(reads.items()):
        if re.search(r'\bo\[' + name + r'\]', core_n):
            roles[pos] = 'R'
        elif re.search(r'I\(b,' + name + r',G\)', core_n) or re.search(r'I\(b,' + name + ',', core_n):
            roles[pos] = 'K'
        elif re.search(r'k=k[+\-]' + name + r'\b', core_n) or re.search(r'k=k[+\-]o\[' + name + r'\]', core_n):
            roles[pos] = 'J'
        elif re.search(r'\bu\[' + name + r'\]', core_n):
            roles[pos] = 'ENV'
        elif re.search(r'P=' + name + r'\b', core_n):
            roles[pos] = 'SUB'
        else:
            roles[pos] = 'N'
    table[magic] = {
        'reads': {str(k): v for k, v in sorted(reads.items())},
        'roles': {str(k): v for k, v in sorted(roles.items())},
        'core': core_n[:400],
    }

(ROOT / 'work' / 'luaq' / 'optable.json').write_text(json.dumps(table, indent=1))
print(f"wrote optable.json for {len(table)} magics")
for mg in list(sorted(used))[:20]:
    d = table[mg]
    print(f"  {mg}: reads={d.get('reads')} roles={d.get('roles')}")
