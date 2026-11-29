#!/usr/bin/env python3
"""Lua 5.4 quiet runner + deferred boot for v14.x samples in the 5.3/5.4
dialect (native >> << & | operators, no bit32/getfenv) -- Luau cannot parse
these, so capture and boot run under bin/lua5.4.

Modes:
  quiet  <sample.lua> <out.lua>          : byte-identical sample + global
                                           load/loadstring wrap (QDUMP dump)
  boot   <chunk.lua> <out.lua>           : captured chunk, entry DEFERRED,
                                           boot call completes -> VM-FINISHED

Env contract mirrors the Luau pipeline (QDUMP/QEND markers, OUTER-DONE,
VMT-OK/VM-FINISHED lines). Buffer-flushed writes (LESSONS 51: stdio buffer
loss on kill).
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import longbracket

BIT32_SHIM = """
-- bit32 shim on 5.4 native integer ops (5.4 removed bit32; 5.3 dialect VMs
-- reach for it via env slots)
local M32 = 0xffffffff
local bit = {}
function bit.band(a, b) return (a & b) & M32 end
function bit.bor(a, b) return (a | b) & M32 end
function bit.bxor(a, b) return (a ~ b) & M32 end
function bit.bnot(a) return (~a) & M32 end
function bit.lshift(a, b) return (a << b) & M32 end
function bit.rshift(a, b) return (a >> b) & M32 end
function bit.arshift(a, b) return (a >> b) & M32 end
function bit.btest(a, b) return bit.band(a, b) ~= 0 end
function bit.bit(x) return (1 << x) & M32 end
function bit.lrotate(a, b) b = b % 32; return ((a << b) | (a >> (32 - b))) & M32 end
function bit.rrotate(a, b) b = b % 32; return ((a >> b) | (a << (32 - b))) & M32 end
function bit.countlz(a) if a == 0 then return 32 end local n = 0; local m = 0x80000000
  while a & m == 0 do n = n + 1; m = m >> 1 end return n end
function bit.countrz(a) if a == 0 then return 32 end local n = 0
  while a & 1 == 0 do n = n + 1; a = a >> 1 end return n end
"""

QUIET_PRELUDE = BIT32_SHIM + r"""
local QIDX = 0
local real_load = load
local function w(s) io.write(s); io.stdout:flush() end
local function qwrap(real, tag)
    return function(src, chunkname, mode, env, ...)
        if type(src) == "string" and #src > 64 then
            QIDX = QIDX + 1
            w("\x01QDUMP\x01" .. tag .. "\x01" .. QIDX .. "\x01" .. #src .. "\n")
            w(src)
            w("\n\x01QEND\x01\n")
        end
        local res = table.pack(real(src, chunkname, mode, env, ...))
        return table.unpack(res, 1, res.n)
    end
end
local E = setmetatable({ load = qwrap(real_load, "ld"),
                         loadstring = qwrap(real_load, "ls") },
                       { __index = _G })
E.getfenv = function(level) return E end
E.setfenv = function(f, env2) return f end
local SRC = __SRC__
local chunk = real_load(SRC, "=sample", "t", E)
if type(chunk) ~= "function" then
    print("OUTER-LOADFAIL")
    return
end
local ok, err = pcall(chunk)
print("OUTER-DONE ok=" .. tostring(ok) .. (ok and "" or (" err=" .. tostring(err))))
"""

BOOT_PRELUDE = BIT32_SHIM + r"""
local real_load = load
local function w(s) io.write(s); io.stdout:flush() end
local E = setmetatable({}, { __index = _G })
E.getfenv = function(level) return E end
E.setfenv = function(f, env2) return f end
E.loadstring = function(src, name) return real_load(src, name, "t", E) end
E.load = E.loadstring
local SRC = __SRC__
local f = real_load(SRC, "deob_deferred", "t", E)
if type(f) ~= "function" then
    print("BOOT-LOADFAIL: " .. tostring(f))
    return
end
local r0 = table.pack(pcall(f))
if not r0[1] then
    print("VMT-FAIL err=" .. tostring(r0[2]))
    return
end
local vmt = r0[2]
if type(vmt) == "function" then
    print("VMT-BOOTED type=function")
    print("VM-FINISHED ok=true ret_type=function")
    print("BOOT-OK: boot call completed (program entry returned)")
    return
end
if type(vmt) == "nil" then
    print("VMT-BOOTED type=nil (program ran to completion)")
    print("VM-FINISHED ok=true ret_type=nil")
    print("BOOT-OK: boot call completed (program finished)")
    return
end
if type(vmt) ~= "table" then
    print("VMT-NOT-TABLE type=" .. type(vmt))
    return
end
local entname = rawget(vmt, "__entry")
if entname == nil and type(getmetatable(vmt)) == "table" then
    entname = getmetatable(vmt).__entry
end
if entname == nil then
    print("VMT-NO-ENTRY (keys: " .. (function()
        local ks = {}
        for k, _ in pairs(vmt) do ks[#ks+1] = tostring(k) end
        return table.concat(ks, ",", 1, math.min(#ks, 10))
    end)() .. ")")
    return
end
local ent = vmt[entname]
if type(ent) ~= "function" then
    print("VMT-ENTRY-NOT-FN type=" .. type(ent))
    return
end
print("VMT-OK entry=" .. tostring(entname) .. " type=function")
local rv = table.pack(pcall(ent, vmt))
if rv[1] then
    print("VM-FINISHED(noargs) ok=true ret_type=" .. type(rv[2]))
    print("BOOT-OK: entry call completed (vm finished)")
else
    print("VM-FINISHED(noargs) ok=false err=" .. tostring(rv[2]))
end
"""

TAILS = [
    # setmetatable form A/B: ...},{}):X(...);  (match keeps the leading '}',
    # replacement re-emits it once + adds __entry as a 2nd setmetatable arg)
    (re.compile(r"\}\s*,\s*\{\}\s*\)\s*:\s*([\w_]+)\s*\(\s*\)\s*;\s*$"),
     r'},{__entry="\1"});'),
    (re.compile(r"\}\s*,\s*\{\}\s*\)\s*:\s*([\w_]+)\s*\(\s*\)\s*\(\s*\.\.\.\s*\)\s*;\s*$"),
     r'},{__entry="\1"});'),
    # table-literal VMs: embed __entry INTO the table literal (the preceding
    # '})' is the table close + return paren; remove both and re-emit
    # return({... , __entry="X"}) as ONE table so rawget finds the entry
    (re.compile(r"\}\s*\)\s*:\s*([\w_]+)\s*\(\s*\)\s*\(\s*\.\.\.\s*\)\s*;\s*$"),
     r',__entry="\1"});'),
    (re.compile(r"\}\s*\)\s*:\s*([\w_]+)\s*\(\s*\)\s*;\s*$"),
     r',__entry="\1");'),
    # E: })(...)  -> drop trailing call
    (re.compile(r"\}\s*\)\s*\(\s*\.\.\.\s*\)\s*;\s*$"), "});"),
    # F: )()(...) -> bootstrap, drop trailing
    (re.compile(r"\(\s*\)\s*\(\s*\.\.\.\s*\)\s*;\s*$"), "();"),
    # G: , ...) -> plain script
    (re.compile(r",\s*\.\.\.\s*\)\s*;\s*$"), ");"),
]


def defer(src: str):
    for pat, rep in TAILS:
        m = pat.search(src)
        if m:
            out = src[:m.start()] + m.expand(rep) + src[m.end():]
            # avoid double comma when the table literal had a trailing comma
            i = m.start()
            if out[i] == "," and i > 0 and out[i - 1] == ",":
                out = out[:i] + out[i + 1:]
            return out, "matched"
    return src, "BOOT-DEFER-FAIL"


def main():
    mode, inp, outp = sys.argv[1], sys.argv[2], sys.argv[3]
    raw = open(inp, "rb").read()
    text = raw.decode("utf8", "surrogateescape")
    if mode == "quiet":
        tpl = QUIET_PRELUDE
    else:
        d, status = defer(text)
        if d == text:
            print(status)
            return 1
        text = d
        tpl = BOOT_PRELUDE
    lit = longbracket.embed(text.encode("utf8", "surrogateescape")).decode(
        "utf8", "surrogateescape")
    src_lit = "[========[" + "\n" + lit  # longbracket.embed already brackets
    # longbracket.embed returns the full [..[ ... ]..] literal
    code = tpl.replace("__SRC__", lit)
    with open(outp, "w", encoding="utf8", errors="surrogateescape") as f:
        f.write(code)
    print(f"wrote {outp} ({len(code)} bytes, mode={mode})")
    return 0


if __name__ == "__main__":
    sys.exit(main())
