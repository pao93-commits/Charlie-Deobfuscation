#!/usr/bin/env python3
"""cap1da2_v13_patch.py -- call-identity capture for the s==94 program.

Logs the first occurrence of every (slot, callee) pair for the executed call
ops (2, 73, 102) plus the op-28 Q-pool loads, with callee identity resolved
against the Q table (Q[k]==fn).  Lets the lift name the helper functions.
"""
import os

REPO = "/home/z/my-project/Charlie-Deobfuscation"
SRC = REPO + "/work/zain20m/runs/cap1da2_v10/instrumented_chunk.luau"
RUNSRC = REPO + "/work/zain20m/runs/cap1da2_v10/runner.luau"
OUTDIR = REPO + "/work/zain20m/runs/cap1da2_v13"
os.makedirs(OUTDIR, exist_ok=True)

chunk = open(SRC, encoding="latin-1").read()

# op 73 (s94, unique)
OLD73 = "if z==73 then f=o[J];M,R,L=t[f],t[f+1],t[f+2];t[f]=M(R,L);"
NEW73 = ("if z==73 then f=o[J];M,R,L=t[f],t[f+1],t[f+2];"
         "__CL(__C8,J,M,R,L);t[f]=M(R,L);")
assert chunk.count(OLD73) == 1, "op73 anchor"
chunk = chunk.replace(OLD73, NEW73, 1)

# op 102 (s94, unique)
OLD102 = ("if z~=103 then t[x[J]]=t[o[J]];f=o[J+1];M,R,L=t[f],t[f+1],"
          "t[f+2];t[f]=M(R,L);J=J+1;")
NEW102 = ("if z~=103 then t[x[J]]=t[o[J]];f=o[J+1];M,R,L=t[f],t[f+1],"
          "t[f+2];__CL(__C8,J,M,R,L);t[f]=M(R,L);J=J+1;")
assert chunk.count(OLD102) == 1, "op102 anchor"
chunk = chunk.replace(OLD102, NEW102, 1)

# op 28 (s94, unique context)
OLD28 = ("else if z<28 then t[x[J]]=r(F[J],t[_[J]]);"
         "else if z~=29 then t[x[J]]=Q[_[J]];")
NEW28 = ("else if z<28 then t[x[J]]=r(F[J],t[_[J]]);"
         "else if z~=29 then __QL(__C8,J,_[J],Q[_[J]]);t[x[J]]=Q[_[J]];")
assert chunk.count(OLD28) == 1, "op28 anchor"
chunk = chunk.replace(OLD28, NEW28, 1)

# op 2 (s94; first of two identical occurrences = the s94 one at 63662)
OLD2 = ("else f,M,R=_[J],o[J],x[J];L,g,Z=f+R-1,f+M,"
        "K(t[f](n(t,f+1,f+M)));Y(Z,1,R,f,t);")
NEW2 = ("else f,M,R=_[J],o[J],x[J];"
        "__CL(__C8,J,t[f],n(t,f+1,f+M));"
        "L,g,Z=f+R-1,f+M,K(t[f](n(t,f+1,f+M)));Y(Z,1,R,f,t);")
assert chunk.count(OLD2) == 2, "op2 anchor count"
i2 = chunk.index(OLD2)
assert i2 > chunk.index("if s==94 then"), "op2 first occurrence must be s94"
chunk = chunk.replace(OLD2, NEW2, 1)

runner = open(RUNSRC, encoding="latin-1").read()
INIT = """
__SEEN = {}
__SEENQ = {}
local function __ident(v)
    local tv = type(v)
    if tv == "function" or tv == "table" or tv == "userdata" then
        local a = tostring(v):match("%s+(%x+)")
        return tv .. "@" .. (a or "?")
    end
    if tv == "string" then
        return "str#" .. #v
    end
    return tv .. ":" .. tostring(v)
end
__CL = function(step, J, fn, a, b)
    local key = tostring(J) .. "|" .. __ident(fn)
    if __SEEN[key] then return end
    __SEEN[key] = true
    local qk = "n/a"
    if type(fn) == "function" or type(fn) == "table" then
        for k, v in pairs(Q) do
            if v == fn then qk = tostring(k) break end
        end
    end
    local parts = {}
    if a ~= nil then
        if type(a) == "table" then
            parts[#parts + 1] = "tbl#" .. tostring(a.n or #a)
        else
            parts[#parts + 1] = __ident(a)
        end
    end
    if b ~= nil then
        parts[#parts + 1] = __ident(b)
    end
    print("\\x01CALL\\x01" .. tostring(step) .. "," .. tostring(J) .. "," ..
          qk .. "," .. __ident(fn) .. ",args=" .. table.concat(parts, ";"))
end
__QL = function(step, J, qkey, val)
    local key = tostring(J) .. "|" .. tostring(qkey)
    if __SEENQ[key] then return end
    __SEENQ[key] = true
    print("\\x01QLOAD\\x01" .. tostring(step) .. "," .. tostring(J) .. "," ..
          tostring(qkey) .. "," .. __ident(val))
end
"""
marker = "__DQ = {}"
assert marker in runner
runner = runner.replace(marker, INIT + "\n" + marker, 1)

start = runner.index("[======[") + len("[======[")
end = runner.index("]======]", start)
runner = runner[:start] + "\n" + chunk + "\n" + runner[end:]
open(OUTDIR + "/instrumented_chunk.luau", "w", encoding="latin-1",
     newline="\n").write(chunk)
open(OUTDIR + "/runner.luau", "w", encoding="latin-1", newline="\n").write(runner)
print("wrote %s/runner.luau (%d bytes)" % (OUTDIR, len(runner)))
