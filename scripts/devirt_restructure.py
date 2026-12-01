#!/usr/bin/env python3
"""devirt_restructure.py -- rewrite chain-VM devirt outputs from the
`progN(ctx)` closure-factory shape to direct top-level functions.

The old emitter (vtx_devirt.rewrite_chunk) preserved the VM's closure
factory: every program function was wrapped as

    local function prog1(ctx)
        local cell0 = ctx[0]
        return function(...) ... end
    end
    return {prog1}

That is the VM's calling convention, not the original program's shape.
This pass:

  * unwraps each factory into a direct top-level `local function <name>(...)`,
  * drops the `ctx` parameter and the `return {progN}` export table,
  * renames `progN` from content markers (installIndexHook, hookNamecall,
    worldScan, walkSpeedHook, ...),
  * renames `cellN` from usage (playerRef / targetRef / metaRef / constN),
  * keeps the raw file as evidence and re-verifies syntax with bin/luau-ast.

Usage: devirt_restructure.py <devirt.lua> [outdir]
"""
import os
import re
import subprocess
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BIN = os.path.join(REPO, 'bin')

NAME_RULES = [
    (r'getrawmetatable\(game\)', 'installIndexHook'),
    (r'getnamecallmethod', 'hookNamecall'),
    (r'WalkSpeed', 'walkSpeedHook'),
    (r'HumanoidRootPart', 'worldScan'),
    (r'BrickColor', 'espRenderer'),
    (r'\bHealth\b', 'healthHook'),
    (r'HttpGet', 'fetchRemote'),
    (r'FireServer', 'fireServer'),
    (r'InvokeServer', 'invokeServer'),
    (r'task\.spawn', 'spawnTask'),
    (r'getgenv\(\)\.Mob', 'mobRedirect'),
]


def infer_name(body, idx):
    for pat, name in NAME_RULES:
        if re.search(pat, body):
            return name
    return f'programFunction{idx}'


def infer_cell_name(cell, body):
    # usage-based naming: the most distinctive access wins
    if re.search(r'\b' + cell + r'\.Character\b', body):
        return 'playerRef'
    if re.search(r'==\s*' + cell + r'\b', body):
        return 'metaRef'
    if re.search(r'\b' + cell + r'\.ClassName\b', body) or re.search(r'\b' + cell + r'\.CFrame\b', body):
        return 'targetRef'
    if re.search(r'\b' + cell + r'\.Health\b', body):
        return 'humanoidRef'
    if re.search(r'\b' + cell + r'\[1\]\[\s*' + cell + r'\[2\]\s*\]', body):
        return 'constRef'
    return None


def split_top_level_blocks(text):
    """Line-based split for the canonical formatted devirt files: a block
    starts at a `local function progN(ctx)` line and ends at the next
    column-0 `end` line. Inner closures are indented, so their `end;` never
    matches."""
    lines = text.split('\n')
    blocks = []
    i = 0
    while i < len(lines):
        m = re.match(r'local function (prog\d+)\(ctx\)', lines[i])
        if not m:
            i += 1
            continue
        start = i
        j = i + 1
        while j < len(lines):
            if lines[j].rstrip() == 'end' or lines[j].rstrip() == 'end;':
                break
            j += 1
        blocks.append('\n'.join(lines[start:j + 1]))
        i = j + 1
    return blocks


def restructure(text):
    blocks = split_top_level_blocks(text)
    out = []
    names = []
    for bi, blk in enumerate(blocks, 1):
        m = re.match(r'local function (prog\d+)\(ctx\)', blk)
        if not m:
            continue
        # body after the header line up to the final `end`
        body = blk[m.end():]
        body = body.rstrip()
        while body.endswith(';'):
            body = body[:-1].rstrip()
        if body.endswith('end'):
            body = body[:-3].rstrip()
        # the body is `local cellN=ctx[K]; ... return function(...) ... end`
        rm = re.search(r'return function\(([^)]*)\)(.*)$', body, re.S)
        if not rm:
            continue
        params = rm.group(1)
        inner = rm.group(2).rstrip()
        while inner.endswith(';'):
            inner = inner[:-1].rstrip()
        if inner.endswith('end'):
            inner = inner[:-3].rstrip()
        pre = body[:rm.start()]
        cells = re.findall(r'local (cell\d+)\s*=\s*ctx\[(\d+)\]', pre)
        existing = set(re.findall(r'\b[A-Za-z_][A-Za-z0-9_]*\b', inner))
        used = set()
        cellnames = {}
        for cn, _k in cells:
            base = infer_cell_name(cn, inner) or f'const{cn[4:]}'
            name = base
            k = 2
            while name in existing or name in used:
                name = base + cn[4:]
                if name in existing or name in used:
                    name = base + '_' + str(k)
                    k += 1
            used.add(name)
            cellnames[cn] = name
        # rename cells token-wise
        def rename(s):
            toks = re.split(r'("(?:\\.|[^"\\])*"|\'(?:\\.|[^\'\\])*\'|[A-Za-z_][A-Za-z0-9_]*)', s)
            outp = []
            for t in toks:
                if t in cellnames:
                    outp.append(cellnames[t])
                else:
                    outp.append(t)
            return ''.join(outp)
        inner2 = rename(inner)
        # rename remaining obfuscator-chosen cellN / varN locals to neutral,
        # renameable names (token-level, shadowing-safe within the function)
        def neutral(s, pat, prefix):
            existing = set(re.findall(r'\b[A-Za-z_][A-Za-z0-9_]*\b', s))
            mapping = {}
            def rep(m):
                orig = m.group(0)
                if orig in mapping:
                    return mapping[orig]
                cand = prefix + m.group(1)
                k = 2
                while cand in existing:
                    cand = prefix + m.group(1) + '_' + str(k)
                    k += 1
                existing.add(cand)
                mapping[orig] = cand
                return cand
            return re.sub(r'\b' + pat + r'(\d+)\b', rep, s)
        inner2 = neutral(inner2, r'cell', 'value')
        inner2 = neutral(inner2, r'var', 'temp')
        fname = infer_name(inner2, bi)
        base = fname
        k = 2
        while fname in names:
            fname = base + str(k)
            k += 1
        names.append(fname)
        lines = inner2.split('\n')
        while lines and not lines[0].strip():
            lines.pop(0)
        while lines and not lines[-1].strip():
            lines.pop()
        lines = [l[4:] if l.startswith('    ') else l for l in lines]
        out.append(f'local function {fname}({params})\n' + '\n'.join(lines) + '\nend')
    return '\n\n'.join(out) + '\n' if out else ''


def main():
    path = sys.argv[1]
    outdir = sys.argv[2] if len(sys.argv) > 2 else os.path.dirname(path)
    text = open(path, 'r', encoding='latin-1').read()
    new = restructure(text)
    if not new:
        print('NO BLOCKS', path)
        return 2
    os.makedirs(outdir, exist_ok=True)
    outname = os.path.basename(path)
    if outname.endswith('_devirt_raw.lua'):
        outname = outname[:-len('_devirt_raw.lua')] + '_devirt.lua'
    outpath = os.path.join(outdir, outname)
    open(outpath, 'w', encoding='latin-1').write(new)
    # whitespace-only pretty pass (one statement per line, 4-space indent)
    try:
        pretty = outpath + '.pretty'
        subprocess.run([sys.executable, os.path.join(REPO, 'scripts', 'beautify.py'),
                        outpath, pretty], capture_output=True, timeout=110)
        if os.path.exists(pretty) and os.path.getsize(pretty) > 0:
            os.replace(pretty, outpath)
    except Exception as e:
        print('beautify skipped:', e)
    r = subprocess.run([os.path.join(BIN, 'luau-ast'), outpath],
                       capture_output=True, timeout=110)
    ok = r.returncode == 0 and r.stdout.startswith(b'{"root"')
    print(('OK ' if ok else 'SYNTAX-FAIL ') + outpath + f' ({len(new)}B)')
    if not ok:
        print((r.stderr or r.stdout[:300]).decode('latin-1')[:300])
    return 0 if ok else 1


if __name__ == '__main__':
    sys.exit(main())
