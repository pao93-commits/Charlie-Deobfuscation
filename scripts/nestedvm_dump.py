#!/usr/bin/env python3
"""nestedvm_dump.py -- nested-VM FULL-STATE capture builder (v2).

Builds an instrumented chunk + runner that dumps, at every middle-closure
(proto) entry, the COMPLETE static operand arrays (u,o,x,_,a,F,O), the
constant pools (A entries typed, Q numeric/string pool), N (buffer cursor
table) and the register count Z.  Also keeps the v1 recorders (DQ decode
events, DF executed fetches) so the static arrays can be cross-validated
against the executed trace.

Rationale: the operand arrays are fully built by the deserializer BEFORE the
interpreter loop starts, so a proto-entry dump yields the whole instruction
array without needing deep program execution (20-second rule friendly).

Usage: nestedvm_dump.py <deob_chunk> <vmbuf_hex> <outdir>
Writes: <outdir>/instrumented_chunk.luau, <outdir>/runner.luau
"""
import os
import sys

chunk_path, hex_path, outdir = sys.argv[1], sys.argv[2], sys.argv[3]
os.makedirs(outdir, exist_ok=True)
fetchcap = int(os.environ.get("V15_FETCHCAP", "120"))  # 60000 = deep-trace mode
raw = open(chunk_path, "rb").read().decode("latin-1")

FETCH = "while true do local a_=u[J];"
n_fetch = raw.count(FETCH)
assert n_fetch == 1, f"fetch head count = {n_fetch}"
fetch_at = raw.index(FETCH)

mid_pat = "return function(...)local R,j,M,k,L,P,W,C,y,q,d,f;local t=v(Z);"
assert raw.count(mid_pat) == 1, "middle closure not unique"
mid_at = raw.rindex(mid_pat, 0, fetch_at)

# ---- decode recorders (same as v1) -----------------------------------------
REC = ("__DQ[#__DQ+1]=J;__DQ[#__DQ+1]=u[J];__DQ[#__DQ+1]=o[J];"
       "__DQ[#__DQ+1]=x[J];__DQ[#__DQ+1]=_[J];__DT[#__DT+1]=T;")
s1 = "_[J]=r(R,117,(X(D(f,14),127)));J-=1;"
s2 = "u[f]=r(u[f],(X(D(M,21),127)));f=f+1;"
assert raw.count(s1) >= 1 and raw.count(s2) >= 1, "decode sites missing"

end_region = raw.index("end,[97]=buffer.len", mid_at) if "[97]=buffer.len" \
    in raw[mid_at:] else len(raw)
region = raw[mid_at:end_region]

# ---- NEW: full proto-state dump at middle-closure entry --------------------
PD_FN = ("local function __HEXSTR(s)local b={}for i=1,#s do "
         "b[i]=string.format('%02x',string.byte(s,i))end;"
         "return table.concat(b)end;")
# inside the middle closure: dump ALL arrays + pools at entry, print IMMEDIATELY
# (immune to later timeout kills), cap 12 dumps
PROTO_DUMP = (
    "__PDN=(__PDN or 0)+1;"
    "if __PDN<=12 then "
    "local function __DNUM(nm,arr)"
    "__PD[#__PD+1]='ARR.'..nm;__PD[#__PD+1]=#arr;"
    "for i=1,#arr do __PD[#__PD+1]=tostring(arr[i])end;end;"
    "__LASTN=N;local __na_=select('#',...);"
    "__PD[#__PD+1]='ARGS';__PD[#__PD+1]=__na_;"
    "for __ai=1,__na_ do __PD[#__PD+1]=tostring((select(__ai,...)))end;"
    "__PD[#__PD+1]='PROTO';__PD[#__PD+1]=__PDN;__PD[#__PD+1]=Z;"
    "__PD[#__PD+1]=typeof(A);"
    "__DNUM('u',u);__DNUM('o',o);__DNUM('x',x);__DNUM('_',_);"
    "__DNUM('a',a);__DNUM('F',F);__DNUM('O',O);"
    "if type(N)=='table' then __PD[#__PD+1]='N5';__PD[#__PD+1]=tostring(N[5]);"
    "__PD[#__PD+1]='N6';__PD[#__PD+1]=tostring(N[6])end;"
    "if type(Q)=='table' then for k2,v2 in pairs(Q) do "
    "__PD[#__PD+1]='QK';__PD[#__PD+1]=tostring(k2);__PD[#__PD+1]=type(v2);"
    "if type(v2)=='string' then __PD[#__PD+1]=__HEXSTR(v2);"
    "else __PD[#__PD+1]=tostring(v2)end;end;end;"
    "if type(A)=='table' then for i2=1,#A do local cv=A[i2];"
    "__PD[#__PD+1]='AE';__PD[#__PD+1]=tostring(i2);__PD[#__PD+1]=type(cv);"
    "if type(cv)=='table' then "
    "__PD[#__PD+1]=(type(cv[6])=='string') and __HEXSTR(cv[6]) or tostring(cv[6]);"
    "__PD[#__PD+1]=(type(cv[4])=='table') and 'envtable' or tostring(cv[4]);"
    "else "
    "__PD[#__PD+1]=(type(cv)=='string') and __HEXSTR(cv) or tostring(cv);"
    "__PD[#__PD+1]='-';end;end;end;"
    "print('\\x01PD\\x01'..#__PD);"
    "local __acc={}local __na=0;"
    "for __i=1,#__PD do __na=__na+1;__acc[__na]=__PD[__i];"
    "if __na>=2000 then print(table.concat(__acc,','))__acc={}__na=0 end;end;"
    "if __na>0 then print(table.concat(__acc,','))end;"
    "print('\\x01PDEND\\x01'..__PDN);"
    "end;")
region_new = region.replace(
    "local t=v(Z);",
    "local t=v(Z);" + PD_FN + PROTO_DUMP, 1)

# decode recorders within the region
region_new = region_new.replace(s1, s1[:-len("J-=1;")] + REC + "J-=1;")
# bulk pre-state recorder: M + pre-values before the four writes
PRE_REC = ("__DM[#__DM+1]=M;__DU[#__DU+1]=u[f];__DO[#__DO+1]=o[f];"
           "__DX[#__DX+1]=x[f];__DZ[#__DZ+1]=_[f];")
region_new = region_new.replace(
    "M=X(r(M,(S(M,14))),536870911);o[f]=r(o[f],(X(D(M,0),127)));",
    "M=X(r(M,(S(M,14))),536870911);" + PRE_REC
    + "o[f]=r(o[f],(X(D(M,0),127)));")
region_new = region_new.replace(
    s2, "u[f]=r(u[f],(X(D(M,21),127)));__DQ[#__DQ+1]=f;__DQ[#__DQ+1]=u[f];"
        "__DQ[#__DQ+1]=o[f];__DQ[#__DQ+1]=x[f];__DQ[#__DQ+1]=_[f];"
        "__DT[#__DT+1]=T;f=f+1;")
# string decoders (bodies 6/9/25): record the decoded string (hex) per slot;
# var roles differ: b6/b25 END=E_, b9 END=F_; x_=buffer, u_=start
region_new = region_new.replace(
    ";o[J]=215;x[J]=198;_[J]=182;u[J]=44;",
    ";__SD[#__SD+1]=J;__SD[#__SD+1]=__HEXSTR(buffer.readstring(x_,u_,E_-u_));"
    "o[J]=215;x[J]=198;_[J]=182;u[J]=44;")
region_new = region_new.replace(
    ";o[J]=17;_[J]=85;x[J]=190;u[J]=44;",
    ";__SD[#__SD+1]=J;__SD[#__SD+1]=__HEXSTR(buffer.readstring(x_,u_,F_-u_));"
    "o[J]=17;_[J]=85;x[J]=190;u[J]=44;")
region_new = region_new.replace(
    ";o[J]=237;x[J]=11;_[J]=189;u[J]=44;",
    ";__SD[#__SD+1]=J;__SD[#__SD+1]=__HEXSTR(buffer.readstring(x_,u_,E_-u_));"
    "o[J]=237;x[J]=11;_[J]=189;u[J]=44;")
for t6 in ("o[J]=215;x[J]=198", "o[J]=17;_[J]=85", "o[J]=237;x[J]=11"):
    assert t6 in region_new, f"string tail lost: {t6}"
assert "__SD[#__SD+1]=__HEXSTR" in region_new
BUF_DUMP = ("print('\\x01NBUF\\x01'..buffer.len(N[5]));"
            "local __bn=buffer.len(N[5]);if __bn>4000000 then __bn=4000000 end;"
            "local __acc={}local __na=0;"
            "for __i=0,__bn-1 do "
            "__acc[__na+1]=string.format('%02x',buffer.readu8(N[5],__i));__na=__na+1;"
            "if __na>=1000 then print(table.concat(__acc))__acc={}__na=0 end;end;"
            "if __na>0 then print(table.concat(__acc))end;"
            "print('\\x01NBUFEND\\x01');")
region_new = region_new.replace(
    FETCH, FETCH + "__NF=(__NF or 0)+1;if __NF>" + str(fetchcap)
    + " then " + BUF_DUMP.replace("FETCHCAPDUMP", str(fetchcap))
    + "error('CAPTURE-DONE') end;"
                   "__DF[#__DF+1]=J;__DF[#__DF+1]=a_;__DF[#__DF+1]=o[J];"
                   "__DF[#__DF+1]=x[J];__DF[#__DF+1]=_[J];")
# op36 constant-load recorder: A[x[J]] loads are covered by the PD 'AE' dump;
# a runtime CV recorder here would need a type() guard and adds noise -- skipped

outercap = int(os.environ.get("V15_OUTERCAP", "500000"))
OUTER_CALLS = (
    "k,C,f,t=Q:m(i,t,f,k,q,g,y,C);__OH[#__OH+1]=1;__OH[#__OH+1]=k;"
    "__OH[#__OH+1]=tostring(C);__OH[#__OH+1]=tostring(f);__OH[#__OH+1]=tostring(t);",
    "k,L,P,W,C,d,f=Q:Q(d,y,P,W,G,f,k,g,t,q,L,C);__OH[#__OH+1]=2;"
    "__OH[#__OH+1]=k;__OH[#__OH+1]=tostring(L);__OH[#__OH+1]=tostring(P);"
    "__OH[#__OH+1]=tostring(W);__OH[#__OH+1]=tostring(C);__OH[#__OH+1]=tostring(d);"
    "__OH[#__OH+1]=tostring(f);",
    "k,L,W,f,t,g,i,G=Q:nf(g,L,W,y,d,C,J,G,f,i,q,t,k);__OH[#__OH+1]=3;"
    "__OH[#__OH+1]=k;for __oi=1,7 do __OH[#__OH+1]=tostring((select(__oi,L,W,f,t,g,i,G)))end;",
    "k,C,d,f=Q:Zf(C,k,g,q,d,y,f);__OH[#__OH+1]=4;__OH[#__OH+1]=k;"
    "__OH[#__OH+1]=tostring(C);__OH[#__OH+1]=tostring(d);__OH[#__OH+1]=tostring(f);",
    "_,O,Z,o,R=Q:Gf(g,C,k,L,i);__OH[#__OH+1]=5;__OH[#__OH+1]=tostring(_);"
    "__OH[#__OH+1]=tostring(O);__OH[#__OH+1]=tostring(Z);__OH[#__OH+1]=tostring(o);"
    "__OH[#__OH+1]=tostring(R);",
    "k,C,q,d,f=Q:Hf(t,i,y,q,C,k,d,f);__OH[#__OH+1]=6;__OH[#__OH+1]=k;"
    "__OH[#__OH+1]=tostring(C);__OH[#__OH+1]=tostring(q);__OH[#__OH+1]=tostring(d);"
    "__OH[#__OH+1]=tostring(f);",
    "k,C,y,q,d=Q:Wf(t,d,P,g,q,W,y,f,k,C);__OH[#__OH+1]=7;__OH[#__OH+1]=k;"
    "__OH[#__OH+1]=tostring(C);__OH[#__OH+1]=tostring(y);__OH[#__OH+1]=tostring(q);"
    "__OH[#__OH+1]=tostring(d);",
    "k,q,d,f,J=Q:af(q,J,C,k,L,f,d,g);__OH[#__OH+1]=8;__OH[#__OH+1]=k;"
    "__OH[#__OH+1]=tostring(q);__OH[#__OH+1]=tostring(d);__OH[#__OH+1]=tostring(f);"
    "__OH[#__OH+1]=tostring(J);",
)
OUTERCAP = ("__OC=(__OC or 0)+1;"
            "__OS[#__OS+1]=__OC;__OS[#__OS+1]=k;__OS[#__OS+1]=tostring(C);"
            "__OS[#__OS+1]=tostring(f);__OS[#__OS+1]=tostring(t);"
            "__OS[#__OS+1]=tostring(y);__OS[#__OS+1]=tostring(q);"
            "__OS[#__OS+1]=tostring(g);__OS[#__OS+1]=tostring(i);"
            "__OS[#__OS+1]=tostring(d);__OS[#__OS+1]=tostring(L);"
            "__OS[#__OS+1]=tostring(P);__OS[#__OS+1]=tostring(W);"
            "__OS[#__OS+1]=tostring(G);__OS[#__OS+1]=tostring(J);"
            "if __OC%5000==0 then "
            "print('\\x01OC\\x01'..__OC..' k='..tostring(k)) end;if __OC>"
            + str(outercap) + " then error('OUTERCAP') end;")
region_new = region_new.replace("while E do if k<=14 then",
                                "while E do " + OUTERCAP + "if k<=14 then")
new = raw[:mid_at] + region_new + raw[end_region:]
new = new.replace("while E do if k<=14 then",
                  "while E do " + OUTERCAP + "if k<=14 then")
new = new.replace("while a do if R<=17 then",
                  "while a do " + OUTERCAP + "if R<=17 then")

sites = [
    ("k,C,f,t=Q:m(i,t,f,k,q,g,y,C);", OUTER_CALLS[0]),
    ("k,L,P,W,C,d,f=Q:Q(d,y,P,W,G,f,k,g,t,q,L,C);", OUTER_CALLS[1]),
    ("k,L,W,f,t,g,i,G=Q:nf(g,L,W,y,d,C,J,G,f,i,q,t,k);", OUTER_CALLS[2]),
    ("k,C,d,f=Q:Zf(C,k,g,q,d,y,f);", OUTER_CALLS[3]),
    ("_,O,Z,o,R=Q:Gf(g,C,k,L,i);", OUTER_CALLS[4]),
    ("k,C,q,d,f=Q:Hf(t,i,y,q,C,k,d,f);", OUTER_CALLS[5]),
    ("k,C,y,q,d=Q:Wf(t,d,P,g,q,W,y,f,k,C);", OUTER_CALLS[6]),
    ("k,q,d,f,J=Q:af(q,J,C,k,L,f,d,g);", OUTER_CALLS[7]),
]
for probe in ("__DQ[#__DQ+1]=J;", "__DF[#__DF+1]=J;", "__PD[#__PD+1]='PROTO';"):
    assert probe in new, f"probe missing: {probe}"
for orig, patched in sites:
    assert orig in new, f"handler site missing: {orig[:40]}"
    new = new.replace(orig, patched)

new = new.replace("[48]=pairs,", "[48]=__PW,")
new = new.replace("for F_=Z_,E_-1,1 do",
                  "if E_-Z_>2000000 then error('STRCAP') end;"
                  "for F_=Z_,E_-1,1 do")
new = new.replace("for N_=u_,Z_-1,4 do",
                  "if Z_-u_>2000000 then error('STRCAP') end;"
                  "for N_=u_,Z_-1,4 do")
new = new.replace("[116]=table.move,", "[116]=__TM,")
new = new.replace("[93]=unpack,", "[93]=__UN,")
new = new.replace("[122]=table.create,", "[122]=__TC,")
chunk_out = os.path.join(outdir, "instrumented_chunk.luau")
open(chunk_out, "w", encoding="latin-1", newline="\n").write(new)
print(f"wrote {chunk_out} ({len(new)} bytes)")

# ---- runner ------------------------------------------------------------------
runner = open(os.path.join(os.path.dirname(__file__),
                           "nestedvm_runner_template.luau"), encoding="latin-1").read()
runner = runner.replace("@@CHUNK@@", new)
hexdata = open(hex_path).read().strip()
runner = runner.replace("@@HEX@@", hexdata)
runner_out = os.path.join(outdir, "runner.luau")
open(runner_out, "w", encoding="latin-1", newline="\n").write(runner)
print(f"wrote {runner_out} ({len(runner)} bytes)")
