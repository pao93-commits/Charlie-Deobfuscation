#!/usr/bin/env python3
"""fold_overspread.py -- Cycle-3 folds for the 3 overspread-flagged v150
devirt outputs (the per-def segment pass findings).  Each fold inlines a
single-use temp into its single use, preserving semantics exactly.
"""
import re

REPO = "/home/z/my-project/Charlie-Deobfuscation"
D = REPO + "/work/v150/deobf_out/"


def sub_once(path, old, new, count=1):
    src = open(path, encoding="latin-1").read()
    n = src.count(old)
    assert n >= count, "pattern %r found %d times in %s" % (old[:60], n, path)
    src = src.replace(old, new, count)
    open(path, "w", encoding="latin-1", newline="").write(src)


def sub_all(path, old, new):
    src = open(path, encoding="latin-1").read()
    cnt = src.count(old)
    assert cnt > 0, "pattern %r not found in %s" % (old[:60], path)
    src = src.replace(old, new)
    open(path, "w", encoding="latin-1", newline="").write(src)
    return cnt


# --- 289c2cb8: widthUnits / heightUnits split arithmetic
P1 = D + "289c2cb8cb4b9683.devirt.luau"
sub_once(P1, """			local widthUnits = x / n19
			arg.WidthKey = v21
			arg.WidthUnits = widthUnits
			return arg.WidthUnits""",
          """			arg.WidthKey = v21
			arg.WidthUnits = x / n19
			return arg.WidthUnits""")
sub_once(P1, """			local heightUnits = y / n19
			arg.HeightKey = v21
			arg.HeightUnits = heightUnits
			return arg.HeightUnits""",
          """			arg.HeightKey = v21
			arg.HeightUnits = y / n19
			return arg.HeightUnits""")
print("289c2cb8: folded widthUnits/heightUnits")

# --- 4945198c: str copy, widthUnits/heightUnits, reserved name n
P2 = D + "4945198ca1e91312.devirt.luau"
sub_all(P2, 'local str = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ'
           '0123456789"\n', "")
cnt = sub_all(P2, "v4:NextInteger(1, #str)", "v4:NextInteger(1, 62)")
print("4945198c: str inlined (%d use sites)" % cnt)
sub_once(P2, """		local widthUnits = x / n4
		arg.WidthKey = v12
		arg.WidthUnits = widthUnits
		return arg.WidthUnits""",
          """		arg.WidthKey = v12
		arg.WidthUnits = x / n4
		return arg.WidthUnits""")
sub_once(P2, """		local heightUnits = y / n4
		arg.HeightKey = v12
		arg.HeightUnits = heightUnits
		return arg.HeightUnits""",
          """		arg.HeightKey = v12
		arg.HeightUnits = y / n4
		return arg.HeightUnits""")
sub_once(P2, "local n\nn = 1", "local nLimit\nnLimit = 1")
sub_once(P2, "if flag4 and flag2 or n12 >= n then",
          "if flag4 and flag2 or n12 >= nLimit then")
print("4945198c: folded widthUnits/heightUnits + renamed n")

# --- f44daa11: str2 copy
P3 = D + "f44daa11fdc2663b.devirt.luau"
sub_once(P3, 'local str2 = "sel01/"\n', "")
sub_once(P3, 'local str3 = str2 .. arg:gsub("/", "_")',
          'local str3 = "sel01/" .. arg:gsub("/", "_")')
print("f44daa11: str2 inlined")
print("all folds applied")
