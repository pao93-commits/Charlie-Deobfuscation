#!/usr/bin/env python3
"""devirt_v15x_extract.py -- extract the REAL program functions embedded in
v15.x setmetatable VM chunks.

The v15.x chunks are mostly VM handler tables, but a few entries are genuine
program helpers compiled as Lua closures (e.g. a StarterGui SendNotification
helper, an ESP renderer, a namecall hook). They are wrapped in curry chains
(`function(a) return function(b) return function(c) ... end end end`) by the
obfuscator. This pass:

  * splits the outer setmetatable table (depth-1, block-aware),
  * keeps function entries that carry strong Roblox API markers,
  * unwraps the `return function(...)` curry chain to the innermost body,
  * emits direct top-level `local function <name>(...)` definitions,
  * renames obfuscator locals (`l`, `A`, `H`, ...) to neutral names.

Usage: devirt_v15x_extract.py <chunk.lua> <outdir> [stem]
"""
import os
import re
import subprocess
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BIN = os.path.join(REPO, 'bin')
sys.path.insert(0, os.path.join(REPO, 'scripts'))

from vtx15_devirt import split_outer_table  # noqa: E402

STRONG_APIS = [
    b'game:GetService', b'game.', b'Instance.new', b'SetCore', b'task.',
    b'getgenv', b'getrawmetatable', b'hookmetamethod', b'newcclosure',
    b'checkcaller', b'getnamecallmethod', b'Players', b'Humanoid',
    b'CFrame', b'Vector3', b'FireServer', b'InvokeServer', b'RemoteEvent',
    b'FindFirstChild', b'GetChildren', b'WaitForChild', b'StarterGui',
    b'SendNotification', b'HttpService', b'HttpGet', b'Workspace',
]

NAME_RULES = [
    (b'SendNotification', 'sendNotification'),
    (b'StarterGui', 'sendNotification'),
    (b'HttpGet', 'fetchRemote'),
    (b'FireServer', 'fireServer'),
    (b'InvokeServer', 'invokeServer'),
    (b'Humanoid', 'humanoidHook'),
    (b'GetChildren', 'scanChildren'),
    (b'FindFirstChild', 'findFirstChild'),
    (b'getnamecallmethod', 'hookNamecall'),
    (b'getrawmetatable', 'metatableHook'),
    (b'getgenv', 'globalHook'),
    (b'task.', 'taskHelper'),
]


def infer_name(body, idx):
    for pat, name in NAME_RULES:
        if pat.decode('latin-1') in body:
            return name
    return f'programHelper{idx}'


def _match_end(s, i):
    """s[i:] starts at the `function` keyword; return the index of its
    matching `end` (exclusive), tracking function/if/do/repeat vs end/until
    and skipping strings/comments."""
    n = len(s)
    depth = 0
    while i < n:
        c = s[i]
        if c in '"\'':
            q = c
            i += 1
            while i < n:
                if s[i] == '\\':
                    i += 2
                    continue
                if s[i] == q:
                    i += 1
                    break
                i += 1
            continue
        if s.startswith('--', i):
            j = s.find('\n', i)
            i = n if j < 0 else j + 1
            continue
        m = re.match(r'\b(function|if|do|repeat)\b', s[i:i+10])
        if m and not s.startswith('elseif', i):
            depth += 1
            i += len(m.group(1))
            continue
        m = re.match(r'\b(end|until)\b', s[i:i+8])
        if m:
            depth -= 1
            if depth == 0:
                return i
            i += len(m.group(1))
            continue
        i += 1
    return -1


def unwrap_curry(val):
    """val starts with `function(...)`; unwrap `return function(...)` layers
    to the innermost body. Returns (params, body)."""
    body = val.strip()
    params = ''
    for _ in range(10):
        m = re.match(r'^function\s*\(([^)]*)\)', body)
        if not m:
            break
        params = m.group(1)
        endi = _match_end(body, 0)
        if endi < 0:
            break
        inner = body[m.end():endi].strip()
        rm = re.match(r'^return\s+(function\s*\(.*)$', inner, re.S)
        if rm:
            body = rm.group(1).strip()
            continue
        return params, inner
    return params, body


def neutralize(code):
    """Rename obfuscator single-letter locals to neutral valueN names,
    token-wise, preserving string literals."""
    # collect single-letter local/param names
    names = set(re.findall(r'\blocal\s+([A-Za-z])\b', code))
    names |= set(re.findall(r'\bfor\s+([A-Za-z])\b', code))
    # function parameters
    for pm in re.findall(r'function\s*\(([^)]*)\)', code):
        for p in re.split(r'[, ]+', pm):
            if len(p) == 1 and p.isalpha():
                names.add(p)
    if not names:
        return code
    mapping = {n: f'value{ord(n) % 97}' for n in names}
    toks = re.split(r'("(?:\\.|[^"\\])*"|\'(?:\\.|[^\'\\])*\'|[A-Za-z_][A-Za-z0-9_]*)', code)
    return ''.join(mapping.get(t, t) for t in toks)


def main():
    chunk = sys.argv[1]
    outdir = sys.argv[2]
    stem = sys.argv[3] if len(sys.argv) > 3 else os.path.basename(chunk).split('_deob_chunk')[0]
    os.makedirs(outdir, exist_ok=True)
    raw = open(chunk, 'rb').read()
    entries = split_outer_table(raw)
    funcs = []
    for e in entries:
        if e['kind'] == 'pos':
            continue
        v = e['val']
        if not v.startswith(b'function'):
            continue
        hits = [a for a in STRONG_APIS if a in v]
        if len(hits) < 1:
            continue
        # skip obvious VM dispatch trees (many numeric returns, no real strings)
        if v.count(b'return ') > 40 and v.count(b'game:GetService') == 0:
            continue
        funcs.append((e, v, hits))
    out = []
    names = []
    for i, (e, v, hits) in enumerate(funcs, 1):
        params, body = unwrap_curry(v.decode('latin-1'))
        if not params and params != '':
            continue
        body = neutralize(body)
        name = infer_name(body, i)
        base = name
        k = 2
        while name in names:
            name = base + str(k)
            k += 1
        names.append(name)
        out.append(f'local function {name}({params})\n{body}\nend')
    if not out:
        print('NO REAL PROGRAM FUNCTIONS FOUND')
        return 2
    text = '\n\n'.join(out) + '\n'
    outpath = os.path.join(outdir, f'{stem}_devirt.lua')
    open(outpath, 'w', encoding='latin-1').write(text)
    r = subprocess.run([os.path.join(BIN, 'luau-ast'), outpath],
                       capture_output=True, timeout=110)
    ok = r.returncode == 0 and r.stdout.startswith(b'{"root"')
    print(('OK ' if ok else 'SYNTAX-FAIL ') + outpath + f' ({len(text)}B, {len(out)} functions)')
    if not ok:
        print((r.stderr or r.stdout[:300]).decode('latin-1')[:400])
    return 0 if ok else 1


if __name__ == '__main__':
    sys.exit(main())
