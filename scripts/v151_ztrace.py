#!/usr/bin/env python3
"""v151_ztrace.py -- build a loop-8 Z/T trace probe for the nested v15.1
machine (sample 2153b779). Patches exactly ONE loop head (the `local T=a[Z]`
dispatch) to carry (Z, T) after T's declaration; every other loop head gets a
plain id probe. Verifies every patch by grepping the result.

Usage: v151_ztrace.py <inner.lua> <pbuf.bin> <out.luau>
"""
import re
import sys

TPL_PATH = "/home/z/my-project/Charlie-Deobfuscation/work/v151/probes/win_probe.luau"


def main():
    inner, pbuf, out = sys.argv[1], sys.argv[2], sys.argv[3]
    src = open(inner, encoding="latin1").read()
    pb = open(pbuf, "rb").read()

    # 1. plain id probes on every while-true head
    idx = 0

    def rid(m):
        nonlocal idx
        idx += 1
        return "while true do __PR.f(%d);" % idx

    p = re.sub(r"while true do", rid, src)
    n_wt = idx

    # 2. fix the dispatch head we care about: `local T=a[Z];` right after the
    #    probe (loop 8 in the source order of while-true heads) -> carry Z,T
    pat = "while true do __PR.f(8); local T=a[Z];"
    if p.count(pat) != 1:
        pat = "while true do __PR.f(8);local T=a[Z];"
    assert p.count(pat) == 1, "loop-8 head not found: %d" % p.count(pat)
    p = p.replace(pat, pat.replace("__PR.f(8);", "__PR.f(8,Z,T);"))

    # 3. other whiles + repeats
    n_w = 0

    def rw(m):
        nonlocal idx, n_w
        idx += 1
        n_w += 1
        return "while %s do __PR.f(%d);" % (m.group(1), idx)

    p = re.sub(r"while ((?!true\b)[^;{}]{1,120}?) do", rw, p)

    def rr(m):
        nonlocal idx
        idx += 1
        return "repeat __PR.f(%d);" % idx

    p = re.sub(r"\brepeat\b(?! *__PR)", rr, p)
    print("patched: %d while-true (loop8 carries Z,T), %d other whiles, %d repeats"
          % (n_wt, n_w, idx - n_wt - n_w))

    # verify
    assert p.count("__PR.f(8,Z,T);") == 1
    assert p.count("local T=a[Z];") == 1

    runs2 = [len(m.group(0)) - 1 for m in re.finditer(r"\[=*\[|\]=*\]", p)]
    level2 = (max(runs2) + 1) if runs2 else 0
    lit = "[" + "=" * level2 + "[" + p + "]" + "=" * level2 + "]"
    hex_lit = '"' + pb.hex() + '"'

    tpl = open(TPL_PATH, encoding="latin1").read()
    old_f = '''__PR.f = function(v)
    __PR.n = 0
    print(string.format("\\0PC\\0 t=%.1f v=%s", os.clock(), tostring(v):sub(1, 40)) .. string.rep(" ", 4000))
end'''
    new_f = '''do
    local __FIRE = 0
    __PR.f = function(v, s1, s2)
        __FIRE = __FIRE + 1
        if __FIRE % 150000 ~= 0 then return end
        if s1 ~= nil then
            print(string.format("\\0S8\\0 Z=%s T=%s t=%.1f", tostring(s1):sub(1, 20), tostring(s2):sub(1, 20), os.clock()) .. string.rep(" ", 4000))
        else
            print(string.format("\\0PC\\0 v=%s t=%.1f", tostring(v):sub(1, 20), os.clock()) .. string.rep(" ", 4000))
        end
    end
end'''
    assert old_f in tpl
    tpl = tpl.replace(old_f, new_f)
    tpl = tpl.replace("__INNER_LIT__", lit).replace("__PBHEX_LIT__", hex_lit)
    open(out, "w", encoding="latin1", newline="\n").write(tpl)
    print("wrote", out, len(tpl))


if __name__ == "__main__":
    main()
