#!/usr/bin/env python3
"""devirt_names.py -- the single naming module shared by every devirt path
(v14.x chain-VM restructure, v15.x closure extraction, the engine adapter).

Rules (in priority order):
  * a function is named from the API it drives (installIndexHook, hookNamecall,
    walkSpeedHook, worldScan, espRenderer, ...);
  * a cell/upvalue is named from its use (playerRef, targetRef, metaRef,
    humanoidRef, namecallRef, callbackRef, ...);
  * an obfuscator local (cellN, varN, rN) is renamed to a neutral valueN/tempN;
  * every generated name is unique within its scope (collisions get a suffix).

No rule invents a name it cannot infer: unknown cells stay constN and the
report says so.
"""
import re

FUNC_RULES = [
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
    (r'SendNotification', 'sendNotification'),
    (r'GetChildren', 'scanChildren'),
    (r'FindFirstChild', 'findFirstChild'),
    (r'getrawmetatable', 'metatableHook'),
    (r'getgenv', 'globalHook'),
    (r'task\.', 'taskHelper'),
]

CELL_RULES = [
    (r'\.Character\b', 'playerRef'),
    (r'==\s*%s\b', 'metaRef'),
    (r'\.ClassName\b|\.CFrame\b|\.Parent\b', 'targetRef'),
    (r'\.Health\b', 'humanoidRef'),
    (r'\[1\]\[\s*%s\[2\]\s*\]', 'constRef'),
]


def infer_function_name(body, idx=1):
    """Content-derived function name; falls back to programFunctionN."""
    for pat, name in FUNC_RULES:
        if re.search(pat, body):
            return name
    return 'programFunction%d' % idx


def infer_cell_name(cell, body):
    """Usage-derived cell/upvalue name, or None when unknown."""
    for pat, name in CELL_RULES:
        if pat.startswith('==') or '%s' in pat:
            if re.search(pat % re.escape(cell), body):
                return name
        elif re.search(r'\b' + re.escape(cell) + pat, body):
            return name
    return None


def unique(base, used, existing=None):
    """Return a name based on `base` that is not in used/existing."""
    name = base
    k = 2
    while name in used or (existing and name in existing):
        name = '%s_%d' % (base, k)
        k += 1
    used.add(name)
    return name


def neutralize(code, pat, prefix):
    """Rename every `patN` identifier in `code` to `prefixN`, consistently
    (the same original name always maps to the same new name) and without
    colliding with any existing identifier."""
    existing = set(re.findall(r'\b[A-Za-z_][A-Za-z0-9_]*\b', code))
    mapping = {}

    def rep(m):
        orig = m.group(0)
        if orig in mapping:
            return mapping[orig]
        cand = prefix + m.group(1)
        k = 2
        while cand in existing:
            cand = '%s%s_%d' % (prefix, m.group(1), k)
            k += 1
        existing.add(cand)
        mapping[orig] = cand
        return cand

    return re.sub(r'\b' + pat + r'(\d+)\b', rep, code)
