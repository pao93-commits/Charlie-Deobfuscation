#!/usr/bin/env python3
"""cap1da2_v9_patch.py -- complete-state dump for the s==94 (outer program)
interpreter: arrays z/u/o/x/a/F/h + constants pool A (typed, hex strings) +
T + the closure metadata arrays referenced by arm 0.  Dump at 300M steps
(shortly after settle) and 2500M (settle check).
"""
import os

REPO = "/home/z/my-project/Charlie-Deobfuscation"
SRC = REPO + "/work/zain20m/runs/cap1da2_v8/instrumented_chunk.luau"
RUNSRC = REPO + "/work/zain20m/runs/cap1da2_v8/runner.luau"
OUTDIR = REPO + "/work/zain20m/runs/cap1da2_v9"
os.makedirs(OUTDIR, exist_ok=True)

chunk = open(SRC, encoding="latin-1").read()

OLD = ("if __C8==300000000 or __C8==2500000000 then "
       "local function __ad(nm,arr)__PD2[#__PD2+1]='ARR.'..nm;")
NEW = ("if __C8==300000000 or __C8==2500000000 then "
       "local function __ad(nm,arr)__PD2[#__PD2+1]='ARR.'..nm;"
       "__PD2[#__PD2+1]='ENTRY';__PD2[#__PD2+1]=tostring(J);"
       "__PD2[#__PD2+1]='S';__PD2[#__PD2+1]=tostring(s);"
       "__PD2[#__PD2+1]='K';__PD2[#__PD2+1]=tostring(k);"
       "__PD2[#__PD2+1]='QK';__PD2[#__PD2+1]=tostring(Q_);")
assert OLD in chunk, "v8 dump head not found"
chunk = chunk.replace(OLD, NEW, 1)

OLD2 = "__ad('z',_)__ad('u',u)__ad('o',o)__ad('x',x);"
NEW2 = "__ad('z',_)__ad('u',u)__ad('o',o)__ad('x',x)__ad('a',a)__ad('F',F)__ad('h',h);"
assert OLD2 in chunk, "v8 dump arrays not found"
chunk = chunk.replace(OLD2, NEW2, 1)

OLD3 = ("print('\\x01DUMP\\x01'..#__PD2);")
CC = ("for __ci=1,24 do local cv=rawget(getfenv(1),'__C'..__ci);"
      "if cv then __PD2[#__PD2+1]='CC';__PD2[#__PD2+1]=__ci;"
      "__PD2[#__PD2+1]=cv;end;end;")
NEW3 = (CC + "if type(A)=='table' then __PD2[#__PD2+1]='ACOUNT';"
        "__PD2[#__PD2+1]=#A;for i2=1,#A do local cv=A[i2];"
        "__PD2[#__PD2+1]=type(cv);__PD2[#__PD2+1]=type(cv)=='string' "
        "and __HEXSTR(cv) or tostring(cv);end;end;"
        "if type(T)=='table' then __PD2[#__PD2+1]='TCOUNT';"
        "__PD2[#__PD2+1]=#T;for i2=1,#T do local cv=T[i2];"
        "__PD2[#__PD2+1]=type(cv);__PD2[#__PD2+1]=type(cv)=='string' "
        "and __HEXSTR(cv) or tostring(cv);end;end;"
        "print('\\x01DUMP\\x01'..#__PD2);")
assert OLD3 in chunk, "dump print site not found"
chunk = chunk.replace(OLD3, NEW3, 1)

runner = open(RUNSRC, encoding="latin-1").read()
start = runner.index("[======[") + len("[======[")
end = runner.index("]======]", start)
runner = runner[:start] + "\n" + chunk + "\n" + runner[end:]
open(OUTDIR + "/instrumented_chunk.luau", "w", encoding="latin-1",
     newline="\n").write(chunk)
open(OUTDIR + "/runner.luau", "w", encoding="latin-1",
     newline="\n").write(runner)
print(f"wrote {OUTDIR}/runner.luau ({len(runner)} bytes)")


def add_counter_summary():
    """append a __C1..__C24 summary print to the runner's tail"""
    RUNSRC2 = REPO + "/work/zain20m/runs/cap1da2_v9/runner.luau"
    runner = open(RUNSRC2, encoding="latin-1").read()
    marker = 'print("\\x01" .. name .. "END\\x01")\nend'
    assert marker in runner
    summary = """
print('\x01CCOUNT\x01')
for __ci=1,24 do
  local cv = rawget(getfenv(1), '__C' .. __ci)
  if cv then print('C' .. __ci .. '=' .. cv) end
end
"""
    runner = runner.replace("ser(\"CV\", __CV)", "ser(\"CV\", __CV)" + summary, 1)
    open(RUNSRC2, "w", encoding="latin-1", newline="\n").write(runner)
    print("counter summary added")
