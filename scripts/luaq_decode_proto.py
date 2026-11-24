#!/usr/bin/env python3
"""Decode a proto's VM instructions semantically (luaq).

Uses program.json (decoded instructions: magic + ops + regmap) and
optable.json (magic -> core template with reads/roles) plus the disasm
constant tables to render a readable instruction listing for a proto.
"""
import json
import re
import sys
import pathlib

ROOT = pathlib.Path('/home/z/my-project/work/Charlie-Deobfuscation')
D = ROOT / 'work/luaq'


def load_all():
    prog = json.load(open(D / 'dump/program.json'))
    opt = json.load(open(D / 'optable.json'))
    dis = (D / 'dump/disasm.txt').read_text(errors='replace')
    # parse per-proto constants from disasm: headers "---- proto NAME (pid N, ...)"
    protos = {}
    cur = None
    for line in dis.split('\n'):
        m = re.match(r'---- proto (\S+) \(pid (\d+)', line)
        if m:
            cur = {'name': m.group(1), 'pid': int(m.group(2)), 'consts': {}}
            protos[m.group(1)] = cur
            continue
        m = re.match(r'\s*-- constants: (.*)$', line)
        if m and cur is not None:
            for part in re.findall(r'k(\d+)=(("[^"]*")|(\S+?))(?=, k\d+=|$)', m.group(1)):
                idx, s, sq, bare = part
                if sq:
                    try:
                        val = json.loads(sq)
                    except Exception:
                        raw = sq[1:-1]
                        raw = raw.replace('\\0', '\x00').replace('\\\\"', '"').replace('\\\\', '\\')
                        val = raw
                else:
                    b = bare.strip()
                    try:
                        val = int(b)
                    except ValueError:
                        try:
                            val = float(b)
                        except ValueError:
                            val = b
                cur['consts'][int(idx)] = val
    return prog, opt, protos


def render(prog, opt, protos, name):
    p = next(x for x in prog['protos'] if x['name'] == name)
    consts = protos.get(name, {}).get('consts', {})
    out = []
    for ins in p['instructions']:
        magic = ins['magic']
        pc = ins['pc']
        ops = ins.get('ops') or {}
        spec = opt.get(str(magic))
        if spec is None:
            out.append(f"pc{pc:<4} magic {magic:<7} ops={ops}  ;; UNKNOWN")
            continue
        core = spec['core']
        reads = spec.get('reads', {})
        roles = spec.get('roles') or {}
        # operand letter -> runtime value
        rep = {}
        for k, letter in reads.items():
            ki = int(k)
            val = ops.get(ki, ops.get(str(ki), '?'))
            role = roles.get(k, '')
            if role == 'K' and isinstance(val, int) and val in consts:
                rep[letter] = f'K{val}={consts[val]!r}'
            elif role == 'R':
                rep[letter] = f'r{val}'
            else:
                rep[letter] = f'{letter}={val}'
        core2 = core
        for letter, val in rep.items():
            core2 = core2.replace(f'o[{letter}]', val)
        # standalone letter tokens (I, b, G, u...) keep as-is for readability
        core2 = core2.replace('end ; do ', '').replace('; end ; end ;', '')
        # compress the wrapper noise
        core2 = core2.replace('end ; do ', '').replace('; end ; end ;', '')
        out.append(f"pc{pc:<4} m{magic:<7} {core2.strip()}")
    return out


if __name__ == '__main__':
    prog, opt, protos = load_all()
    name = sys.argv[1] if len(sys.argv) > 1 else 'root.1'
    for l in render(prog, opt, protos, name):
        print(l)
