#!/usr/bin/env python3
"""Decode a v14.7 self-decoding sample's payload OFFLINE.

Runs the sample's own base85 + arithmetic-coder decoder under bin/lua5.4
(unpack/loadstring polyfilled), prints the decoded payload, saves it.

Usage: python3 scripts/v147_decode_payload.py <sample.lua> <out.lua>
"""
import re
import subprocess
import sys

REPO = "/home/z/my-project/Charlie-Deobfuscation"
LUA = REPO + "/bin/lua5.4"

PRELUDE = r"""
local unpack = unpack or table.unpack
local loadstring = loadstring or load
local rrot = bit32 and bit32.rrotate
local oldtostring = tostring
"""


def extract_sample_pieces(sample_path):
    src = open(sample_path, "r", encoding="latin1").read()
    # blob: [==[...]==] style long bracket right after s(
    m = re.search(r's\(\[=\[(LPH&.*?)\]=\]', src, re.S)
    if not m:
        m = re.search(r'\[=\[(LPH&.*?)\]=\]', src, re.S)
    blob = m.group(1)
    # the s = function decoder (base85)
    ms = re.search(r's=function\(k\)k=P\(k,N\);.*?end\);end;', src, re.S)
    sfn = ms.group(0)
    # the k = function arithmetic decoder: from 'local k=function(D)' to the
    # matching 'end' before 'local O=k(P)' — take up to 'return d;end;'
    mk = re.search(r'local k=function\(D\).*?return d;end;', src, re.S)
    kfn = mk.group(0)
    return blob, sfn, kfn


def main():
    sample, out = sys.argv[1], sys.argv[2]
    blob, sfn, kfn = extract_sample_pieces(sample)
    # long-bracket the blob with a level that cannot clash
    runs = re.findall(r"\](=*)\]", blob)
    lvl = "=" * (max((len(r) for r in runs), default=0) + 1)
    script = (
        PRELUDE
        + "local S85=function(k)k=string.sub(k,5);k=string.gsub(k,'z','!!!!!');"
        + "return string.gsub(k,'.....',setmetatable({},{__index=function(y,P)"
        + "local N,k,D,I,_=string.byte(P,1,5);local a=(_-33)+(I-33)*85+(D-33)*7225"
        + "+(k-33)*614125+(N-33)*52200625;return string.pack('<I4',a);end}));end\n"
        + "local BLOB=["
        + lvl
        + "["
        + blob
        + "]"
        + lvl
        + "]\n"
        + "local P=S85(BLOB)\n"
        + "local k=function(D) local I,_2,a,q=0,{[0]=0},0,#D\n"
        # patch: inside kfn the identifiers K/D are shadowed consistently, we
        # can paste it verbatim; it only uses string.byte/string.char/pairs
        + kfn.replace("B(o,G({},{__tostring=function()_=nil;end}),nil,nil);", "")
        + "\nlocal payload=k(P)\n"
        + 'local f=io.open("' + out + '","wb")\n'
        + "f:write(payload)\n"
        + "f:close()\n"
        + 'print("decoded: "..#payload.." bytes")\n'
    )
    tmp = "/tmp/v147_decode_gen.lua"
    with open(tmp, "w", encoding="latin1") as f:
        f.write(script)
    r = subprocess.run([LUA, tmp], capture_output=True, text=True)
    print(r.stdout.strip())
    if r.returncode != 0:
        print("STDERR:", r.stderr[:500])
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
