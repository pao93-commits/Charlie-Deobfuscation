#!/usr/bin/env python3
"""v15_make_pump.py -- injection harness for the v15.0 lift-pump.

Same verbatim machine reconstruction + env-clean capture as
v15_make_capture.py, but:
  - lean logging (ARR proxies + CALLX + VMSTATE dumps only; no buffer RD/WR
    bulk logging) so the pump loop runs fast
  - optional stream injection: after the boot builds the VM state g, the
    four stream arrays (10=V, 11=C, 12=j, 14=M) are overwritten with the
    statically-decrypted values before the payload VM starts
  - VMT pre/post dumps give the full ground-truth state transition

Usage: v15_make_pump.py <sample.lua> <ast.json> <outdir> [call_cap] [inject.json]
Output: <outdir>/harness_pump.luau
"""
import json
import os
import sys

PRELUDE = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), 'work', 'v150', 'js_prelude.luau')


def item_frags(lines, tbl):
    frags = []
    for it in tbl["items"]:
        k, v = it.get("key"), it.get("value")
        start = (k or v).get("location", "").split(" - ")[0]
        end = v.get("location", "").split(" - ")[1]
        sl, sc = start.split(",")
        el, ec = end.split(",")
        sl, sc, ec = int(sl), int(sc), int(ec)
        line = lines[sl]
        while sc > 0 and line[sc - 1] == "[":
            sc -= 1
        frags.append(line[sc:ec])
    return frags


def main():
    sample, ast_path, outdir = sys.argv[1], sys.argv[2], sys.argv[3]
    call_cap = int(sys.argv[4]) if len(sys.argv) > 4 else 4000000
    inject_path = sys.argv[5] if len(sys.argv) > 5 else None
    os.makedirs(outdir, exist_ok=True)
    with open(sample, encoding="latin1") as f:
        lines = f.read().split("\n")
    a = json.load(open(ast_path))
    e = a["root"]["body"][0]["list"][0]
    sm = e["func"]["func"]["expr"]
    t0 = sm["args"][0]
    meta = sm["args"][1] if len(sm["args"]) > 1 else None
    # whole-table verbatim reconstruction: robust against '[' characters
    # inside member string values (per-item frag slicing mis-slices those)
    def verbatim(node):
        loc = node.get("location", "")
        (sl, sc), (el, ec) = [tuple(map(int, p.split(","))) for p in loc.split(" - ")]
        if sl == el:
            return lines[sl][sc:ec]
        parts = [lines[sl][sc:]]
        for ln in range(sl + 1, el):
            parts.append(lines[ln])
        parts.append(lines[el][:ec])
        return "\n".join(parts)
    table_src = verbatim(t0)
    meta_src = verbatim(meta) if meta is not None and meta.get("type") == "AstExprTable" else None
    # per-sample VM entry: the tail calls setmetatable(T,{}):ENTRY(...)
    import re as _re
    tail_txt = "\n".join(lines[-3:])
    _m = _re.search(r'\}\s*,\s*\{\s*\}\s*\):\s*(\w+)\s*\(\s*\)\s*\(\s*\.\.\.\s*\)', tail_txt)
    entry_name = _m.group(1) if _m else "cO"

    S = []
    sa = S.append
    sa("--!nocheck")
    sa("-- pump harness (sandbox; state via locals + getgenv)")
    sa("local __CAP = getgenv()")
    sa("local __CAPN, __CAPLIMIT = 0, %d" % call_cap)
    sa("local function __ck()")
    sa("  __CAPN = __CAPN + 1")
    sa("  if __CAPN >= __CAPLIMIT then error('CAPTURE-LIMIT', 0) end")
    sa("end")
    sa("local function __ser(x)")
    sa("  local t = type(x)")
    sa("  if t == 'number' then return 'n' .. tostring(x)")
    sa("  elseif t == 'string' then if #x <= 48 then return 's:' .. x else return 's#' .. #x end")
    sa("  elseif t == 'boolean' then return x and 'b1' or 'b0'")
    sa("  elseif x == nil then return 'nil'")
    sa("  elseif t == 'table' then")
    sa("    local n = 0; for _ in pairs(x) do n = n + 1 end")
    sa("    local head = {}")
    sa("    for i = 1, 6 do local v = x[i]; head[i] = v == nil and '-' or (type(v) == 'number' and tostring(v) or type(v)) end")
    sa("    return 't#' .. n .. '[' .. table.concat(head, ',') .. ']'")
    sa("  elseif t == 'buffer' then return 'B'")
    sa("  elseif t == 'function' then return 'fn'")
    sa("  else return t end")
    sa("end")
    # stub external obfuscator-registry globals (e.g. DTGCGO.IFKI,
    # TROinI.HUSZ): collect dotted-global base names from the machine table
    # AST (AstExprIndexName with a Global base), filter known builtins, and
    # auto-stub each so machine construction succeeds
    def collect_ext_globals(node, out):
        if isinstance(node, dict):
            t = node.get("type")
            if t == "AstExprIndexName":
                ex = node.get("expr")
                if ex and ex.get("type") == "AstExprGlobal":
                    out.add(ex.get("global"))
            for k, v in node.items():
                if k in ("location", "luauType", "indexLocation", "argLocation"):
                    continue
                collect_ext_globals(v, out)
        elif isinstance(node, list):
            for v in node:
                collect_ext_globals(v, out)
    BUILTIN_BASES = {"string", "table", "math", "bit32", "buffer", "coroutine",
                     "os", "task", "game", "workspace", "script", "Instance",
                     "Color3", "Vector2", "Vector3", "CFrame", "UDim", "UDim2",
                     "Enum", "Ray", "Region3", "getgenv", "_G", "std", "utf8",
                     "debug", "delay", "spawn", "wait", "tick", "typeof",
                     "newproxy", "collectgarbage"}
    ext_set = set()
    collect_ext_globals(t0, ext_set)
    ext_names = sorted(n for n in ext_set if n not in BUILTIN_BASES and len(n) >= 4)
    for ext in ext_names:
        sa("%s = setmetatable({}, {__index = function(_, k2) return function() error('external-helper %s.' .. tostring(k2), 0) end end})" % (ext, ext))
    sa("local M = " + table_src)
    if meta_src:
        sa("setmetatable(M, " + meta_src + ")")
    else:
        sa("setmetatable(M, {})")
    sa("local __ARRON = false")
    # numeric slot wrappers -- identity-critical for the payload's anti-tamper
    # (Luau closure vs raw C closure); logging kept lean (counters only)
    sa("""
-- GENERIC SLOT WRAPS: slot maps differ per build (polymorphism) -- e.g. 5ae
-- [88]=buffer.read? (2-arg) vs 917b1ddbe [88]=table.move (5-arg). Any wrapper
-- with a fixed arity breaks other builds; forward EVERYTHING instead.
local __WRAPPED = {}
local __READN = 0
local function __wrap(slot, count_reads)
  if type(slot) ~= 'function' then return slot end
  if __WRAPPED[slot] then return slot end
  __WRAPPED[slot] = true
  return function(...)
    __ck()
    if count_reads then __READN = __READN + 1 end
    return slot(...)
  end
end
-- wrap ONLY the slots the 5ae-era code wrapped; 100/89/123/22 must stay RAW
-- (payload anti-tamper checks closure identity: Luau closure vs raw C
-- closure -- wrapping a raw slot flips identity and trips the decoy loop)
for _, nk in ipairs({125, 92, 74, 33, 63, 30, 18, 88, 87, 54, 113, 29}) do
  M[nk] = __wrap(M[nk], true)
end
""")
    # named handler wrappers (lean: count only)
    sa("""
local __NAMES = {}
for k, val in pairs(M) do
  if type(k) == 'string' and type(val) == 'function' and k ~= __ENTRY then
    __NAMES[k] = true
  end
end
for k in pairs(__NAMES) do
  local real = M[k]
  M[k] = function(v, ...)
    __ck()
    return real(v, ...)
  end
end""")
    # X wrapper with array proxies (ARR trace, gated by __ARRON)
    sa("""
local __ORIG = {}
local __realX = M.X
M.X = function(v, a, b2)
  __ck()
  local r = {__realX(v, a, b2)}
  local st = r[1]
  if type(st) == 'table' then
    for _, ak in ipairs({10, 11, 12, 14}) do
      local orig = st[ak]
      if type(orig) == 'table' and __ORIG[ak] == nil then
        __ORIG[ak] = orig
        local proxy = setmetatable({}, {
          __index = function(_, k2)
            local val = orig[k2]
            if __ARRON then print('\\0ARR\\0a' .. ak .. ' r ' .. __ser(k2) .. ' ' .. __ser(val)) end
            return val
          end,
          __newindex = function(_, k2, val)
            if __ARRON then print('\\0ARR\\0a' .. ak .. ' w ' .. __ser(k2) .. ' ' .. __ser(val)) end
            rawset(orig, k2, val)
          end,
          __len = function(_) return #orig end,
        })
        st[ak] = proxy
      end
    end
  end
  return table.unpack(r)
end
""")
    # VM state dump + slot-50 wrapper with injection
    sa("""
local __VMG = nil
local __INJECT = __INJECT_JSON__
local function __dumpvm(tag)
  local a3 = __VMG
  if type(a3) ~= 'table' then return end
  print('\\0VMSTATE\\0' .. tag)
  for key = 1, 16 do
    local val = __ORIG[key] or a3[key]
    if type(val) ~= 'table' then val = a3[key] end
    local tv = type(val)
    if tv == 'table' then
      local cnt = 0
      for _ in pairs(val) do cnt = cnt + 1 end
      print('\\0VMT\\0key=' .. key .. ' n=' .. cnt)
      local fl = {}
      for k2, v2 in pairs(val) do fl[#fl + 1] = k2 end
      table.sort(fl, function(x, y) if type(x) == 'number' and type(y) == 'number' then return x < y end return tostring(x) < tostring(y) end)
      local buf = {}
      for n2, k2 in ipairs(fl) do
        local v2 = val[k2]
        buf[#buf + 1] = tostring(k2) .. ':' .. __ser(v2)
        if #buf >= 20000 then print('\\0VMTROW\\0' .. table.concat(buf, ';')); buf = {} end
      end
      if #buf > 0 then print('\\0VMTROW\\0' .. table.concat(buf, ';')) end
    else
      print('\\0VMT\\0key=' .. key .. ' ' .. tv .. '=' .. __ser(val))
    end
  end
  print('\\0AUX\\0begin')
  for _, dk in ipairs({1, 7, 9, 13, 15, 16}) do
    local dv = __ORIG[dk] or a3[dk]
    if type(dv) == 'table' then
      for k2, v2 in pairs(dv) do
        if type(v2) == 'table' then
          local cnt2 = 0
          for _ in pairs(v2) do cnt2 = cnt2 + 1 end
          print('\\0AUX\\0g' .. dk .. '[' .. tostring(k2) .. '] n=' .. cnt2)
          local fl2 = {}
          for k3, v3 in pairs(v2) do fl2[#fl2 + 1] = k3 end
          table.sort(fl2, function(x, y) if type(x) == 'number' and type(y) == 'number' then return x < y end return tostring(x) < tostring(y) end)
          local buf2 = {}
          for _, k3 in ipairs(fl2) do
            local v3 = v2[k3]
            buf2[#buf2 + 1] = tostring(k3) .. ':' .. __ser(v3)
            if #buf2 >= 20000 then print('\\0AUXROW\\0' .. table.concat(buf2, ';')); buf2 = {} end
          end
          if #buf2 > 0 then print('\\0AUXROW\\0' .. table.concat(buf2, ';')) end
        else
          print('\\0AUX\\0g' .. dk .. '[' .. tostring(k2) .. '] ' .. __ser(v2))
        end
      end
    end
  end
  print('\\0AUX\\0end')
  print('\\0VMSTATE\\0end-' .. tag)
end
for _, nk in ipairs({0, 50, 95, 101}) do
  local real = M[nk]
  if type(real) == 'function' then
    M[nk] = function(v, a1, a2, a3, a4, a5)
      __ck()
      if nk == 50 and type(a3) == 'table' then
        __VMG = a3
        if __INJECT then
          for _, pair in ipairs({{10, 'V'}, {11, 'C'}, {12, 'j'}, {14, 'M'}}) do
            local arrN, fld = pair[1], pair[2]
            local srcarr = __INJECT[fld]
            local dst = __ORIG[arrN] or a3[arrN]
            if type(srcarr) == 'table' and type(dst) == 'table' then
              for k2, v2 in pairs(srcarr) do rawset(dst, k2, v2) end
            end
          end
          print('\\0INJECTED\\0done')
        end
        __dumpvm('pre')
        __ARRON = true
      end
      return real(v, a1, a2, a3, a4, a5)
    end
  end
end
""")
    # driver + payload run + dumps
    sa("""
print('\\0BOOT-START\\0')
__CAP.SCRIPT_KEY = 'DEOB-KEY'
__CAP.EXECUTING = nil
local __ENTRY = nil
for k, val in pairs(M) do
  if type(k) == 'string' and type(val) == 'function' then
    -- the entry is the string-keyed function the sample tail calls
    __ENTRY = __ENTRY or k
  end
end
-- prefer the real entry detected from the sample tail at gen time
__ENTRY = %ENTRYNAME%
local ok, payload = pcall(function() return M[__ENTRY](M) end)
print('\\0C done\\0 ok=' .. tostring(ok) .. ' payload=' .. __ser(payload) .. ' calls=' .. __CAPN)
if ok and type(payload) == 'function' then
  local pok, perr = pcall(payload)
  print('\\0PAYLOAD\\0 ok=' .. tostring(pok) .. ' err=' .. __ser(perr) .. ' calls=' .. __CAPN)
end
__dumpvm('post')
print('\\0BOOT-DONE\\0')
""")
    src = "\n".join(S) + "\n"

    if inject_path:
        inj = json.load(open(inject_path))
        parts = []
        for fld in ("V", "C", "j", "M"):
            arr = inj.get(fld, {})
            kv = ",".join("[%d]=%d" % (int(k), int(v)) for k, v in sorted(((int(k), v) for k, v in arr.items())))
            parts.append("%s={%s}" % (fld, kv))
        inj_lua = "{" + ",".join(parts) + "}"
        src = src.replace("__INJECT_JSON__", inj_lua)
    else:
        src = src.replace("__INJECT_JSON__", "nil")
    src = src.replace("%ENTRYNAME%", '"' + entry_name + '"')

    prelude = open(PRELUDE, encoding="latin1").read()
    prelude = prelude.replace(
        "local MAX_STMTS = CFG.max_stmts or 250000",
        "local MAX_STMTS = 400000000")
    tail = ', __CFG, __P2D, __CHUNKS, __UNICODE, __ROBLOX, __RAW)\nlocal OUT, TRACE = R.run()\nlocal printOut = print\nprintOut(OUT)\nprintOut("\\0CAP1-TRACE\\n")\nfor _, line in TRACE do printOut(line) end\nprintOut("\\0CAP1-END-TRACE\\n")\nprint("HARNESS-DONE")\n'
    harness = prelude + 'local R = __RUN("CAP1", [===[' + src + ']===]' + tail
    outpath = os.path.join(outdir, "harness_pump.luau")
    with open(outpath, "w", encoding="latin1") as f:
        f.write(harness)
    print(f"pump harness -> {outpath} ({len(harness)} bytes, source {len(src)} bytes)")


if __name__ == "__main__":
    main()
