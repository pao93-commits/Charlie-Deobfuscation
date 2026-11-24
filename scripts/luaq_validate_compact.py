#!/usr/bin/env python3
"""Execution-equivalence validation for the variable-compaction pass.

Builds instrumented copies of recovered.luau (CFF-inverted baseline) and
compacted.luau (copy/constant-propagated + dead-store-eliminated), appends
the same validation driver used by luaq_validate_equiv.py, runs both under
bin/luau and diffs the outputs. The driver exercises the entry points the
way the loader would:

  * build_closures_root(env)          -> its 2 closures
  * pin_12_globals(env, continuation) -> the 46-char encrypted result,
    having pcalled the type probe battery and called the continuation

The env is a stdlib-passthrough table (Roblox-only keys read as nil).
Compaction must not change a single byte of observable behavior.
"""
import pathlib
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SRC_BASE = ROOT / 'work/luaq/recovered.luau'
SRC_CMP = ROOT / 'work/luaq/compacted.luau'
RUNNER = ROOT / 'bin/luau'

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


def run(src_path, tag):
    tmp = pathlib.Path(f'/tmp/val_compact_{tag}.luau')
    tmp.write_text(src_path.read_text(encoding='utf-8') + DRIVER,
                   encoding='utf-8')
    r = subprocess.run([str(RUNNER), str(tmp)], capture_output=True,
                       text=True, timeout=120)
    return r.returncode, r.stdout, r.stderr


def main():
    ok = True
    outputs = {}
    for tag, src in (('baseline', SRC_BASE), ('compacted', SRC_CMP)):
        code, out, err = run(src, tag)
        outputs[tag] = (code, out, err)
        print(f'--- {tag}: exit {code}')
        if out.strip():
            print(out.rstrip())
        if err.strip():
            print('STDERR:', err.rstrip()[:600])
        if code != 0:
            ok = False

    (c1, o1, e1), (c2, o2, e2) = outputs['baseline'], outputs['compacted']
    if (c1, o1) != (c2, o2):
        ok = False
        print('MISMATCH between baseline and compacted output')
        import difflib
        for line in difflib.unified_diff(
                o1.splitlines(), o2.splitlines(), 'baseline', 'compacted',
                lineterm=''):
            print(line)
    else:
        print('EQUIVALENT: stdout identical, exit codes identical')
    sys.exit(0 if ok else 1)


if __name__ == '__main__':
    main()
