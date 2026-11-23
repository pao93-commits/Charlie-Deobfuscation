#!/usr/bin/env python3
"""make_loader_luau.py -- emit a bin/luau runner that executes a v15.1
compressed loader machine table end-to-end with REAL Lua semantics:
slots + values + functions from results/machine_<tag>/, entry :v(),
loadstring captured (chunk text hex-dumped to stdout, written nowhere).

Usage: python3 scripts/make_loader_luau.py <tag>
Output: results/decomp_<tag>/loader_luau.luau
"""
import json, os, re, sys

REPO = '/home/z/my-project/Charlie-Deobfuscation'


def main():
    tag = sys.argv[1]
    machdir = os.path.join(REPO, f'results/machine_{tag}')
    outdir = os.path.join(REPO, f'results/decomp_{tag}')
    os.makedirs(outdir, exist_ok=True)
    meta = json.load(open(os.path.join(machdir, 'meta.json')))
    slots = json.load(open(os.path.join(machdir, 'slots.json')))

    L = []
    A = L.append
    A('--!nocheck')
    A('-- loader ground-truth runner for ' + tag)
    A('local __CAP = {}')
    A('local function __loadstring(text, name)')
    A('  __CAP[#__CAP + 1] = {name or "?", text}')
    A('  return function(a, b, c)')
    A('    local t = type(a)')
    A('    print("' + chr(92) + chr(92) + '0CALL n=" .. select("#", a, b, c) .. " a=" .. t .. " b=" .. type(b) .. " c=" .. type(c))')
    A('    if t == "buffer" then')
    A('      print("\\0BUFLEN " .. buffer.len(a))')
    A('      for j = 1, buffer.len(a), 4000 do')
    A('        local hh = {}')
    A('        local kmax = math.min(j + 3999, buffer.len(a))')
    A('        for k = j, kmax do hh[#hh + 1] = string.format("%02x", buffer.readu8(a, k - 1)) end')
    A('        print("\\0BUFHEX " .. j .. " " .. table.concat(hh))')
    A('      end')
    A('    end')
    A('    return nil')
    A('  end, nil')
    A('end')
    A('local D = {}')
    # slots by name
    for k, src in sorted(slots.items(), key=lambda kv: int(kv[0])):
        n = int(k)
        if src.startswith('function'):
            continue  # functions come from f_ files
        if src in ('loadstring',):
            A(f'D[{n}] = __loadstring')
        elif src == 'pcall':
            A(f'D[{n}] = pcall')
        else:
            A(f'D[{n}] = {src}')
    # values
    for name in meta.get('value_names', []):
        p = os.path.join(machdir, f'v_{name}.lua')
        if os.path.exists(p):
            txt = open(p, encoding='latin1').read().strip()
            A(f'D.{name} = {txt}')
    # functions: methods V/e/m/A are colon-called; entry v too
    for name in meta.get('func_names', []):
        p = os.path.join(machdir, f'f_{name}.lua')
        if not os.path.exists(p):
            continue
        src = open(p, encoding='latin1').read()
        A(f'D.{name} = {src}')
    entry = meta['entry_candidates'][0]
    A('local __r = table.pack(D:' + entry + '())')
    A('print("\\0RETS " .. __r.n)')
    A('for i = 1, __r.n do print("\\0RET " .. i .. " " .. type(__r[i])) end')
    A('print("\\0NCAP " .. #__CAP)')
    A('for i = 1, #__CAP do')
    A('  local c = __CAP[i]')
    A('  print("\\0CHUNK " .. i .. " name=" .. tostring(c[1]) .. " len=" .. #c[2])')
    A('  local h = {}')
    A('  for j = 1, math.min(#c[2], 600) do h[j] = string.format("%02x", string.byte(c[2], j)) end')
    A('  print("\\0CHUNKHEAD " .. i .. " " .. table.concat(h))')
    A('  -- full hex dump in 4000-byte rows')
    A('  for j = 1, #c[2], 4000 do')
    A('    local hh = {}')
    A('    local kmax = math.min(j + 3999, #c[2])')
    A('    for k = j, kmax do hh[#hh + 1] = string.format("%02x", string.byte(c[2], k)) end')
    A('    print("\\0CHUNKHEX " .. i .. " " .. j .. " " .. table.concat(hh))')
    A('  end')
    A('end')
    A('print("\\0DONE")')

    outp = os.path.join(outdir, 'loader_luau.luau')
    open(outp, 'w', encoding='latin1').write('\n'.join(L))
    print('->', outp)


if __name__ == '__main__':
    main()
