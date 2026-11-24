#!/usr/bin/env python3
"""Execution-equivalence validation for the CFF inversion.

Builds instrumented copies of renamed.luau (flattened baseline) and
deflattened.luau (CFF-inverted), appends the same validation driver,
runs both under bin/luau and diffs the outputs. The driver exercises
the entry points the way the loader would:

  * build_closures_root(env)          -> its 2 closures
  * pin_12_globals(env, continuation) -> the 46-char encrypted result,
    having pcalled the type probe and called the continuation

The env is a stdlib-passthrough table (Roblox-only keys read as nil,
exactly like the standalone validation of session 3b).
"""
import subprocess
import sys

SRC_FLAT = 'work/luaq/renamed.luau'
SRC_DEF = 'work/luaq/deflattened.luau'
RUNNER = 'bin/luau'

DRIVER = r'''

-- ===== validation driver (appended; same scope as the source) =====
local __env = setmetatable({}, {__index = _G})
local __ok1, __a, __b = pcall(build_closures_root, __env)
print('VAL root', __ok1, typeof(__a), typeof(__b))

local __cont_n = -1
local __cont_a, __cont_b, __cont_c
local function __continuation(...)
    local t = table.pack(...)
    __cont_n = t.n
    __cont_a, __cont_b, __cont_c = t[1], t[2], t[3]
end

local __ok2, __res = pcall(pin_12_globals, __env, __continuation)
print('VAL p1 ok', __ok2)
print('VAL p1 type', typeof(__res))
print('VAL p1 len', type(__res) == 'string' and #__res or -1)
print('VAL p1 res', string.format('%q', __res))
print('VAL cont n', __cont_n)
print('VAL cont a', string.format('%q', tostring(__cont_a)))
print('VAL cont b', string.format('%q', tostring(__cont_b)))
print('VAL cont c', string.format('%q', tostring(__cont_c)))
print('VAL DONE')
'''


def run(path):
    r = subprocess.run([RUNNER, path], capture_output=True, text=True,
                       timeout=120)
    return r.returncode, r.stdout, r.stderr


def main():
    results = {}
    for tag, src in (('flattened', SRC_FLAT), ('deflattened', SRC_DEF)):
        text = open(src).read()
        # strip a trailing incomplete line guard
        if not text.endswith('\n'):
            text += '\n'
        out = f'/tmp/val_{tag}.luau'
        open(out, 'w').write(text + DRIVER)
        code, so, se = run(out)
        results[tag] = (code, so, se)
        print(f'--- {tag}: exit={code}')
        for ln in (so.strip().split('\n') if so.strip() else []):
            print('   ', ln)
        if se.strip():
            print('    STDERR:', se.strip()[:500])
    a, b = results['flattened'], results['deflattened']
    if a[1] == b[1] and a[0] == b[0] == 0:
        print('\nEQUIVALENCE: PASS (identical output, exit 0)')
        return 0
    print('\nEQUIVALENCE: FAIL')
    for i, (x, y) in enumerate(zip(a[1].split('\n'), b[1].split('\n'))):
        if x != y:
            print(f'  line {i+1}:\n    flat: {x!r}\n    defl: {y!r}')
    print('  exit codes:', a[0], b[0])
    return 1


if __name__ == '__main__':
    sys.exit(main())
