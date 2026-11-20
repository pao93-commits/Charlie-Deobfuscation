#!/usr/bin/env python3
"""find_junk_makers.py -- identify Luraph junk-loop closure makers and patch
them out. A junk maker: function(K,...) return function(...) ... return
function() while true do <table slot LCG churn> end end end — no buffer/string/
meaningful ops in the inner loop. Patch = make the inner function return
immediately (the trap then falls through instead of spinning).
"""
import re
import sys

path = sys.argv[1]
out = sys.argv[2]
src = open(path, 'rb').read().decode('latin1')

# junk-loop signature: "while true do ... X[6][X[5]]=... (A*X[6][X[5]]+B)%C ... end"
pat = re.compile(
    r'while true do\s*(?:local \w=[\d.e+-]+;)?'
    r'(?:(?:if|local)[^\n]{0,80}?)*?'
    , re.S)

# simpler: find "while true do ... end" blocks whose body ONLY does
# table-slot LCG churn (pattern: NAME[6][NAME[5]] arithmetic + counters)
junk_spots = []
for m in re.finditer(r'while true do', src):
    i = m.end()
    # take the next 400 chars
    seg = src[i:i + 500]
    # close of this while: find "end" that closes it — approximate by scanning
    # the body until the token count balances; simpler: check the 300-char window
    # contains ONLY junk-pattern statements
    body = seg[:400]
    if re.search(r'\[\d\]\[\w?\d\]', body) and re.search(r'\(\d{5,10}\*[\w.\[\]]+\+\d{5,10}\)%\d+', body) \
       and not re.search(r'buffer\.|string\.|table\.(insert|concat|move)|tostring|loadstring|HttpGet', body):
        junk_spots.append(m.start())

print(f"junk-loop spots: {len(junk_spots)}")
for s in junk_spots[:20]:
    print("  at", s, ":", src[max(0, s - 40):s + 160].replace('\n', ' ')[:200])
    print()

# patch: replace "while true do" (at those spots) with "while false do"
edits = sorted(junk_spots)
out_src = src
delta = 0
for s in edits:
    p = s + delta
    assert out_src[p:p + 13] == 'while true do', out_src[p:p + 20]
    out_src = out_src[:p] + 'while false do' + out_src[p + 13:]
    delta += 2
open(out, 'wb').write(out_src.encode('latin1'))
print(f"patched {len(edits)} junk loops -> {out}")
