#!/usr/bin/env python3
"""build_clean_runner.py -- build a CLEAN-mode bootstrap runner for any v15.x sample.

Generates /tmp/clean_<name>.luau: the runner template with the sample source
inlined as a level-N long-bracket literal and the engine-exact datatypes
embedded. Run it with Charlie-Deobfuscation/luraph-deob/bin/luau.
"""
import sys, os

ROOT = '/home/z/my-project/luraph-deob/Charlie-Deobfuscation'
MASTER = '/home/z/my-project/luraph-deob-master'

TEMPLATE = os.path.join(ROOT, 'scripts', 'clean_run_v152.luau')
DT = os.path.join(MASTER, 'runtime', 'datatypes.luau')


def bracket_level(src):
    lvl = 0
    while ('[' + '=' * lvl + '[') in src or (']' + '=' * lvl + ']') in src:
        lvl += 1
    return lvl


def build(sample_path, out_path):
    src = open(sample_path, encoding='latin1').read()
    tmpl = open(TEMPLATE, encoding='latin1').read()
    dt = open(DT, encoding='latin1').read().replace('--!nocheck', '', 1)
    if '<DT_BODY>' in tmpl:
        dt = open(DT, encoding='latin1').read().replace('--!nocheck', '', 1)
        tmpl = tmpl.replace('<DT_BODY>', dt)
    lvl = bracket_level(src)
    lit = '[' + '=' * lvl + '[' + '\n' + src + '\n' + ']' + '=' * lvl + ']'
    assert '<SAMPLE>' in tmpl
    tmpl = tmpl.replace('<SAMPLE>', lit)
    open(out_path, 'w', encoding='latin1').write(tmpl)
    print(f'{out_path}: {len(tmpl)} B (bracket level {lvl})')


if __name__ == '__main__':
    build(sys.argv[1], sys.argv[2])
