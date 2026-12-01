#!/usr/bin/env python3
"""cap1da2_v10_patch.py -- dense window capture for the s==94 dispatch:
records (J, z=_[J], u[J], o[J], x[J]) for EVERY step in windows
[300M..304M) and [1000M..1004M), plus dumps T (decode key state) in the
steady dump.  The windows bracket the live-loop slots so lazily-decoded
ops appear with their true opcode values.
"""
import os

REPO = "/home/z/my-project/Charlie-Deobfuscation"
SRC = REPO + "/work/zain20m/runs/cap1da2_v9/instrumented_chunk.luau"
RUNSRC = REPO + "/work/zain20m/runs/cap1da2_v9/runner.luau"
OUTDIR = REPO + "/work/zain20m/runs/cap1da2_v10"
os.makedirs(OUTDIR, exist_ok=True)

chunk = open(SRC, encoding="latin-1").read()

OLD = "if __C8%2000000==0 then "
NEW = ("__C9W=(__C9W or 0)+1;"
       "if (__C8>=300000000 and __C8<302000000) or "
       "(__C8>=1000000000 and __C8<1002000000) then "
       "__TJ[#__TJ+1]=J;__TJ[#__TJ+1]=_[J];__TJ[#__TJ+1]=u[J];"
       "__TJ[#__TJ+1]=o[J];__TJ[#__TJ+1]=x[J];end;"
       "if __C8==302000000 or __C8==1002000000 then "
       "print(M1..'ATYPE '..type(A)..' '..tostring(A));"
       "local function __ad2(nm,arr)"
       "local __ks={}local __n3=0;for k2,v2 in pairs(arr) do "
       "__n3=__n3+1;__ks[__n3]=tostring(k2);__ks[__n3+1]=type(v2);"
       "__ks[__n3+2]=type(v2)=='string' and __HEXSTR(v2) or tostring(v2);"
       "__n3=__n3+2;"
       "if __n3>=1800 then print(M1..'PKS '..nm..' '..__n3);"
       "print(table.concat(__ks,','))__ks={}__n3=0 end;end;"
       "print(M1..'PKS '..nm..' '..__n3);"
       "if __n3>0 then print(table.concat(__ks,','))end;"
       "print(M1..'PKEND '..nm);end;"
       "__ad2('O',O)__ad2('F',F)__ad2('a',a)__ad2('h',h)__ad2('u',u)__ad2('o',o)__ad2('x',x)__ad2('z',_);"
       "if type(A)=='table' then "
       "print(M1..'AP '..tostring(#A));"
       "local __acc={}local __na=0;"
       "for i2=0,240 do local cv=A[i2];"
       "local __s=type(cv)=='string' and __HEXSTR(cv) or tostring(cv);"
       "__acc[__na+1]=i2..':'..type(cv);__na=__na+1;"
       "__acc[__na+1]=__s;__na=__na+1;"
       "if __na>=2000 then print(table.concat(__acc,','))__acc={}__na=0 end;"
       "end;if __na>0 then print(table.concat(__acc,','))end;"
       "print(M1..'APEND');end;"
       "print(M1..'WIN '..#__TJ);"
       "local __acc={}local __na=0;"
       "for __i=1,#__TJ do __na=__na+1;__acc[__na]=__TJ[__i];"
       "if __na>=2000 then print(table.concat(__acc,','))__acc={}__na=0 end;"
       "end;if __na>0 then print(table.concat(__acc,','))end;"
       "print(M1..'WINEND');__TJ={};end;"
       "if __C8%2000000==0 then ")
assert OLD in chunk
chunk = chunk.replace(OLD, NEW, 1)

# init __TJ in the runner (global table)
runner = open(RUNSRC, encoding="latin-1").read()
marker = '__DQ = {}'
assert marker in runner
runner = runner.replace(marker, marker + "\n__TJ = {}" + "\nM1 = string.char(1)", 1)

# add T dump to the steady dump (v9 already dumps A if table; add T)
OLDT = "if type(T)=='table' then __PD2[#__PD2+1]='TCOUNT';"
if OLDT not in chunk:
    OLDA = "if type(A)=='table' then __PD2[#__PD2+1]='ACOUNT';"
    assert OLDA in chunk
    TDUMP = ("if type(T)=='table' then __PD2[#__PD2+1]='TCOUNT';"
             "__PD2[#__PD2+1]=#T;for i2=1,#T do local cv=T[i2];"
             "__PD2[#__PD2+1]=type(cv);__PD2[#__PD2+1]=type(cv)=='string' "
             "and __HEXSTR(cv) or tostring(cv);end;end;"
             "__PD2[#__PD2+1]='TVAR';__PD2[#__PD2+1]=tostring(T);")
    chunk = chunk.replace(OLDA, TDUMP + OLDA, 1)

start = runner.index("[======[") + len("[======[")
end = runner.index("]======]", start)
runner = runner[:start] + "\n" + chunk + "\n" + runner[end:]
open(OUTDIR + "/instrumented_chunk.luau", "w", encoding="latin-1",
     newline="\n").write(chunk)
open(OUTDIR + "/runner.luau", "w", encoding="latin-1",
     newline="\n").write(runner)
print(f"wrote {OUTDIR}/runner.luau ({len(runner)} bytes)")
