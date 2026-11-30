#!/usr/bin/env python3
"""v151_ztrace3.py -- probe AFTER the opcode fetch for loop 8 (the
`local T=a[Z]` dispatch head) so Z and T carry the real instruction pointer
and opcode; all other loop heads get plain id probes.

Usage: v151_ztrace3.py <inner.lua> <pbuf.bin> <out.luau>
"""
import re
import sys

TPL = "/home/z/my-project/Charlie-Deobfuscation/work/v151/probes/win_probe.luau"

LOOP8_OLD = "while true do local T=a[Z];if T<65"
LOOP8_NEW = "while true do local T=a[Z];__PR.f(8,T);if T<65"


def main():
    inner, pbuf, out = sys.argv[1], sys.argv[2], sys.argv[3]
    src = open(inner, encoding="latin1").read()
    pb = open(pbuf, "rb").read()

    assert src.count(LOOP8_OLD) == 1, "loop-8 head not found"
    p = src.replace(LOOP8_OLD, LOOP8_NEW)

    # all remaining while-true heads get plain probes
    idx = 0

    def rid(m):
        nonlocal idx
        idx += 1
        return "while true do __PR.f(%d);" % idx

    p = re.sub(r"while true do", rid, p)
    n_wt = idx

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
    print("patched: %d while-true (loop8 after-fetch), %d whiles, %d repeats"
          % (n_wt, n_w, idx - n_wt - n_w))
    assert p.count("__PR.f(8,T);") == 1

    runs2 = [len(m.group(0)) - 1 for m in re.finditer(r"\[=*\[|\]=*\]", p)]
    level2 = (max(runs2) + 1) if runs2 else 0
    lit = "[" + "=" * level2 + "[" + p + "]" + "=" * level2 + "]"
    hex_lit = '"' + pb.hex() + '"'

    tpl = open(TPL, encoding="latin1").read()
    old_f = '''__PR.f = function(v)
    __PR.n = 0
    print(string.format("\\0PC\\0 t=%.1f v=%s", os.clock(), tostring(v):sub(1, 40)) .. string.rep(" ", 4000))
end'''
    new_f = '''do
    local __FIRE = 0
    __PR.f = function(v, s1, s2)
        __FIRE = __FIRE + 1
        if __FIRE % 200000 ~= 0 then return end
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
