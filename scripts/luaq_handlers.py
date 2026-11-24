#!/usr/bin/env python3
"""luaq_handlers.py -- static opcode-table extractor for the Luaq v2.8.1 VM.

Parses work/luaq/pretty/H.luau dispatch handler blocks:
  `if Z==<MAGIC> and P==R and k==Y and P[1]==Z then <body> ...`
extracts per handler:
  - magic opcode
  - the instruction-decoder call constants V(n, seed1, b, P, pcvar, seed2)
  - a NORMALIZED body signature (whitespace/names collapsed) for clustering

Output: work/luaq/handlers.json
"""
import re, json, pathlib, collections, sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SRC = (ROOT / 'work' / 'luaq' / 'pretty' / 'H.luau').read_text(encoding='utf-8')

# handler headers: if Z==48661 and P==R and k==Y and P[1]==Z then
HDR = re.compile(r'if (?:not \()?Z==(\d+) and P==R and k==Y and P\[1\]==Z(?:\))? then')

# V decoder call: V(14,3002591178,b,P,A,2224027440)
VCALL = re.compile(r'V\((\d+),(\d+),b,P,(\w+),(\d+)\)')

handlers = {}
lines = SRC.split('\n')

# find handler blocks by scanning the header positions
pos = 0
matches = list(HDR.finditer(SRC))
print(f"handler headers found: {len(matches)}")
assert len(matches) == 202, f"expected 202 handlers, got {len(matches)}" 

for m in matches:
    magic = int(m.group(1))
    start = m.end()
    # body extends to the handler tail: "S=w[d]-g;\n ... continue ;" or the rekey
    # find the next "S=w[d]-g;" after start (bounded by ~3000 chars)
    seg = SRC[start:start + 6000]
    tail = seg.find('S=w[d]-g;')
    if tail < 0:
        # rekey handler has different tail
        tail = seg.find('y,S=o(k,g),x[d]-g;')
        if tail < 0:
            tail = min(len(seg), 3000)
    body = seg[:tail]
    # V call constants
    vc = VCALL.search(body)
    vcall = [int(vc.group(1)), int(vc.group(2)), int(vc.group(4))] if vc else None
    # normalize body: collapse whitespace, strip trailing validation boilerplate
    norm = re.sub(r'\s+', ' ', body).strip()
    # strip the common cache-validation boilerplate (from "local E,F;" to first
    # operand use) to expose the SEMANTIC core
    handlers[magic] = {
        'magic': magic,
        'vcall': vcall,
        'body': norm[:1800],
        'body_len': len(norm),
    }

print(f"distinct magics: {len(handlers)}")
missing_vcall = [h for h, d in handlers.items() if d['vcall'] is None]
print(f"handlers without V call: {len(missing_vcall)}", missing_vcall[:10])

# cluster by normalized body
clusters = collections.defaultdict(list)
for magic, d in handlers.items():
    # signature: replace digits and names for clustering
    sig = re.sub(r'\b\d+\b', 'N', d['body'])
    # collapse variable letters
    sig = re.sub(r'\b(local )?([a-zA-Z])\b', r'\2', sig)
    clusters[sig].append(magic)

print(f"body clusters: {len(clusters)}")
# save
out = {str(k): v for k, v in handlers.items()}
(ROOT / 'work' / 'luaq' / 'handlers.json').write_text(json.dumps(out, indent=0))
print("wrote work/luaq/handlers.json")

# quick census: what do the biggest clusters look like?
sizes = sorted(((len(v), k[:120]) for k, v in clusters.items()), reverse=True)
for n, sig in sizes[:12]:
    print(f"  cluster n={n}: {sig[:110]}")
