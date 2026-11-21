#!/usr/bin/env python3
"""m74_patch.py -- create an instrumented copy of message-74-032:
capture the VM table, wrap QP, dump machine state at the first QP call."""
src = open('/home/z/my-project/upload/message-74-032.txt', encoding='latin-1').read()
src = src.rstrip()

tail = '}, {}):uP()(...)'
assert src.endswith(tail), src[-80:]
body = src[:-len(tail)]
assert body.startswith('return '), body[:40]
body = body[len('return '):]          # bare setmetatable({...} expression

shim = '''}, {})
local __rawQP = __VMH.QP
local function __ser(v, depth)
    if depth > 4 then return "<deep>" end
    local tv = type(v)
    if tv == "number" then return string.format("%.14g", v) end
    if tv == "string" then
        if #v > 96 then return string.format("STR[%d]%s", #v, string.sub(v, 1, 48)) end
        return string.format("STR[%d]%q", #v, v)
    end
    if tv == "buffer" then return string.format("BUF[%d]", buffer.len(v)) end
    if tv == "table" then
        local parts = {}
        local n = 0
        for k2, v2 in pairs(v) do
            n += 1
            if n > 40 then break end
            parts[#parts+1] = tostring(k2) .. "=" .. __ser(v2, depth + 1)
        end
        return "{" .. table.concat(parts, ",") .. "}"
    end
    return tv
end
__VMH.QP = function(self, a, b, c)
    if not __VMH.__dumped then
        __VMH.__dumped = true
        local parts = {"__VMLOG first"}
        parts[#parts+1] = "s57=" .. tostring(self[57])
        if self.e then parts[#parts+1] = "e=BUF[" .. buffer.len(self.e) .. "]" end
        if self.E then parts[#parts+1] = "E=" .. __ser(self.E, 1) end
        if self.v then parts[#parts+1] = "vkeys0=" .. tostring(self.v[0]) .. "," .. tostring(self.v[1]) .. "," .. tostring(self.v[255]) end
        parts[#parts+1] = "a=" .. __ser(a, 1)
        parts[#parts+1] = "b=" .. __ser(b, 1)
        parts[#parts+1] = "c=" .. __ser(c, 1)
        print(table.concat(parts, " "))
    end
    return __rawQP(self, a, b, c)
end
return __VMH:uP()(...)
'''
open('/home/z/my-project/work/m74/instrumented.luau', 'w', encoding='latin-1').write(
    'local __VMH = ' + body + shim)
print('instrumented file written')
