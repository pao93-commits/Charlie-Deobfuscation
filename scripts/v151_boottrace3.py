#!/usr/bin/env python3
"""v151_boottrace3.py -- boottrace harness on the minrun base: intercept the
machine table, wrap the bootstrap in pcall, trace the phase state machine
with a 30s watchdog, and dump the machine table post-mortem as JSON.

Usage: v151_boottrace3.py <sample.lua> <out.luau>
Run:   bin/luau --codegen <out.luau>
"""
import re
import sys

ADD = '''
local __PR = { n = 0, __PC = pcall, t0 = os.clock() }
do
    local __FIRE = 0
    __PR.f = function(v)
        __FIRE = __FIRE + 1
        local t = os.clock()
        if t - __PR.t0 > 25 then error("__STOPNOW") end
        if __FIRE % 1000 ~= 0 then return end
        print(string.format("\\0PH\\0 v=%s t=%.1f", tostring(v):sub(1, 20), t))
    end
end
env.__PR = __PR
env.__PC = pcall
local __SEEN = {}
local __OUT = {}
local __NCHUNK = 0
local function esc(s)
    return (s:gsub('[%z\\1-\\31\\\\"\\127-\\255]', function(c)
        return string.format("\\\\u%04x", string.byte(c))
    end))
end
local function num(v)
    local i = math.floor(v)
    if i == v and math.abs(v) < 2 ^ 53 then return tostring(i) end
    return string.format("%.17g", v)
end
local function dump(v, depth)
    depth = depth or 0
    local tv = type(v)
    if tv == "number" then __OUT[#__OUT+1] = num(v)
    elseif tv == "boolean" then __OUT[#__OUT+1] = tostring(v)
    elseif tv == "string" then __OUT[#__OUT+1] = '"' .. esc(v) .. '"'
    elseif tv == "table" then
        if __SEEN[v] then __OUT[#__OUT+1] = '{"$ref":' .. tostring(__SEEN[v]) .. '}'; return end
        if depth > 24 then __OUT[#__OUT+1] = '{"$deep":1}'; return end
        __SEEN[v] = __NCHUNK * 100000 + #__OUT
        __OUT[#__OUT+1] = '{'
        local n = 0
        for k, vv in pairs(v) do
            n += 1
            if n > 2000000 then break end
            local tk = type(k)
            if tk == "string" then __OUT[#__OUT+1] = '"' .. esc(k) .. '":'
            elseif tk == "number" then __OUT[#__OUT+1] = '["' .. num(k) .. '"]:'
            else __OUT[#__OUT+1] = '["' .. tk .. '"]:' end
            dump(vv, depth + 1)
            __OUT[#__OUT+1] = ','
            local s = table.concat(__OUT)
            if #s >= 60000 then
                __NCHUNK += 1
                print("\\0MDUMP\\0 " .. tostring(__NCHUNK) .. "\\n" .. s)
                __OUT = {}
            end
        end
        if n == 0 then __OUT[#__OUT+1] = '"$empty"' else __OUT[#__OUT-1] = '' end
        __OUT[#__OUT+1] = '}'
    elseif tv == "function" then __OUT[#__OUT+1] = '{"$function":1}'
    elseif tv == "buffer" then __OUT[#__OUT+1] = '{"$buffer":' .. tostring(buffer.len(v)) .. '}'
    else __OUT[#__OUT+1] = '{"$' .. tv .. '":1}' end
end
env.__DUMPM = function(mt, ret, ok, err)
    print("\\0MBEGIN\\0")
    dump({ machine = mt, ret = ret, ok = ok, err = tostring(err):sub(1, 300) }, 0)
    local s = table.concat(__OUT)
    __NCHUNK += 1
    print("\\0MDUMP\\0 " .. tostring(__NCHUNK) .. "\\n" .. s)
    print("\\0MEND\\0")
end
'''


def main():
    sample, out = sys.argv[1], sys.argv[2]
    src = open(sample, encoding="latin1").read()

    idx = 0
    def _rid(mm):
        nonlocal idx
        idx += 1
        return "while true do __PR.f(%d);" % idx
    src = re.sub(r"while true do", _rid, src)
    print("probed %d while-true heads" % idx)

    m = re.search(r"return setmetatable\(", src)
    assert m, "no setmetatable bootstrap"
    tail_m = re.search(r"\},\{\}\):(\w+)\(\)\(\.\.\.\);\Z", src) or \
        re.search(r"\),\{\}\):(\w+)\(\)\(\.\.\.\);\Z", src)
    assert tail_m, "bootstrap tail not found"
    entry = tail_m.group(1)
    p = "local __M = setmetatable(" + src[m.end():tail_m.start() + 1] + ",{})"
    p += (";local __F=__M.%s(__M,...);local __OK,__R=__PC(__F,...);"
          "__DUMPM(__M,__R,__OK,__R);if __OK then return __R else error(__R) end;" % entry)
    print("intercept: %s entry wrapped" % entry)

    runs = [len(mm.group(0)) - 1 for mm in re.finditer(r"\[=*\[|\]=*\]", p)]
    level = (max(runs) + 1) if runs else 0
    lit = "[" + "=" * level + "[" + p + "]" + "=" * level + "]"

    tpl = open("/home/z/my-project/Charlie-Deobfuscation/scripts/v15_minrun_template.luau",
               encoding="latin1").read()
    tpl = tpl.replace("SAMPLE_SRC", lit)
    i = tpl.find("local chunk = assert(realLS(")
    assert i >= 0
    tpl = tpl[:i] + ADD + tpl[i:]
    open(out, "w", encoding="latin1", newline="\n").write(tpl)
    print("wrote", out, len(tpl))


if __name__ == "__main__":
    main()
