#!/usr/bin/env python3
"""v15_make_capture.py -- composite capture harness for a v15.x sample.

JS-harness prelude (executor-standard env, anti-anti-tamper) + env-clean
capture source (machine table verbatim + logging wrappers, state in locals /
getgenv) + tail. The sandbox env lets the payload's env check pass so the
whole program executes and the trace covers every instruction.

Usage: v15_make_capture.py <sample.lua> <ast.json> <outdir> [call_cap]
Output: <outdir>/harness_capture.luau
"""
import json
import os
import sys

PRELUDE = os.path.join(os.path.dirname(os.path.abspath(__file__)),
                       "..", "work", "v150", "js_prelude.luau")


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
    call_cap = int(sys.argv[4]) if len(sys.argv) > 4 else 400000
    os.makedirs(outdir, exist_ok=True)
    with open(sample, encoding="latin1") as f:
        lines = f.read().split("\n")
    a = json.load(open(ast_path))
    # find the machine-table call generically: the AstExprCall whose args[0]
    # is an AstExprTable with the most items (v15.0 shapes vary -- 9eccab05
    # wraps the machine call in an extra IIFE layer).
    _best = [None, -1]
    def _scan(x):
        if isinstance(x, dict):
            if x.get("type") == "AstExprCall" and x.get("args"):
                a0 = x["args"][0]
                if isinstance(a0, dict) and a0.get("type") == "AstExprTable":
                    n = len(a0.get("items", []))
                    if n > _best[1]:
                        _best[0], _best[1] = x, n
            for v in x.values():
                _scan(v)
        elif isinstance(x, list):
            for v in x:
                _scan(v)
    _scan(a)
    sm = _best[0]
    if sm is None:
        sys.exit("no machine-table call found in AST")
    t0 = sm["args"][0]
    # entry method: the AstExprIndexName whose expr IS the machine call
    # (e.g. setmetatable(M, {}):pW() -- entry 'pW'); samples vary (cO/n/JN/...)
    _entry = ["cO"]
    def _find_entry(x):
        if isinstance(x, dict):
            if x.get("type") == "AstExprIndexName" and x.get("expr") is sm \
                    and x.get("op") == ":" and isinstance(x.get("index"), str):
                _entry[0] = x["index"]
            for v in x.values():
                _find_entry(v)
        elif isinstance(x, list):
            for v in x:
                _find_entry(v)
    _find_entry(a)
    entry = _entry[0]
    meta = sm["args"][1] if len(sm["args"]) > 1 else None
    items = item_frags(lines, t0)
    meta_body = ""
    if meta is not None and meta.get("type") == "AstExprTable":
        meta_body = ",".join(item_frags(lines, meta))

    S = []
    sa = S.append
    sa("--!nocheck")
    sa("-- capture source (sandbox; state via locals + getgenv)")
    sa("local __CAP = getgenv()")
    sa("local __CAPN, __CAPLIMIT = 0, %d" % call_cap)
    sa("local __READN, __READLIMIT = 0, 3000000")
    sa("local __BUFSEQ = 0")
    sa("local __BUFINFO = {}")
    sa("local function __bufid(b) local inf = __BUFINFO[b]; return inf and inf.id or '?' end")
    sa("local function __ck()")
    sa("  __CAPN = __CAPN + 1")
    sa("  if __CAPN >= __CAPLIMIT then error('CAPTURE-LIMIT', 0) end")
    sa("end")
    sa("local function __ckr()")
    sa("  __READN = __READN + 1")
    sa("  if __READN >= __READLIMIT then error('READ-LIMIT', 0) end")
    sa("end")
    sa("local function __hex(s, cap)")
    sa("  local n = #s; cap = cap or n; if cap > n then cap = n end")
    sa("  local t = {}")
    sa("  for i = 1, cap do t[i] = string.format('%02x', string.byte(s, i)) end")
    sa("  return table.concat(t)")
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
    sa("  elseif t == 'buffer' then return 'B' .. tostring(__bufid(x))")
    sa("  elseif t == 'function' then return 'fn'")
    sa("  else return t end")
    sa("end")
    sa("local function __serlong(x)")
    sa("  local t = type(x)")
    sa("  if t == 'string' then if #x <= 4000 then return 's:' .. x else return 's#' .. #x .. ':' .. string.sub(x, 1, 4000) end end")
    sa("  return __ser(x)")
    sa("end")
    sa("local M = {" + ",".join(items) + "}")
    sa("-- entry method for this sample: %s (from AST)" % entry)
    if meta_body:
        sa("setmetatable(M, {" + meta_body + "})")
    else:
        sa("setmetatable(M, {})")
    # buffer wrappers
    sa("""
local real125, real92, real100, real74, real33 = M[125], M[92], M[100], M[74], M[33]
local real63, real30, real18, real88, real87 = M[63], M[30], M[18], M[88], M[87]
local real54, real113, real29, real89, real123, real22 = M[54], M[113], M[29], M[89], M[123], M[22]
M[125] = function(n) __ck(); __BUFSEQ = __BUFSEQ + 1; local b = real125(n); __BUFINFO[b] = {id = __BUFSEQ, size = n, tag = 'create'}; print('\\0BUFCREATE\\0id=' .. __BUFSEQ .. ' size=' .. tostring(n)); return b end
M[92] = function(s) __ck(); __BUFSEQ = __BUFSEQ + 1; local b = real92(s); __BUFINFO[b] = {id = __BUFSEQ, size = #s, tag = 'fromstring'}; print('\\0BUF92\\0id=' .. __BUFSEQ .. ' len=' .. #s); print('\\0BUF92HEX\\0' .. __hex(s)); return b end
M[74] = function(a, b2, c, d, e) __ck(); print('\\0BUFCOPY\\0dst=B' .. tostring(__bufid(a)) .. ' dpos=' .. tostring(b2) .. ' src=B' .. tostring(__bufid(c)) .. ' spos=' .. tostring(d) .. ' count=' .. tostring(e)); return real74(a, b2, c, d, e) end
M[33] = function(a, b2, c, d) __ckr(); print('\\0BUFFILL\\0dst=B' .. tostring(__bufid(a)) .. ' pos=' .. tostring(b2) .. ' val=' .. tostring(c) .. ' count=' .. tostring(d)); return real33(a, b2, c, d) end
local function __R(slot)
  return function(b, pos)
    __ckr()
    local v = slot(b, pos)
    if __READN <= __READLIMIT then print('\\0RD\\0B' .. tostring(__bufid(b)) .. '@' .. tostring(pos) .. '=' .. tostring(v)) end
    return v
  end
end
M[18] = __R(real18)
M[88] = __R(real88)
M[87] = __R(real87)
M[54] = __R(real54)
M[113] = __R(real113)
M[29] = function(b, pos, n) __ckr(); local v = real29(b, pos, n); if __READN <= __READLIMIT then print('\\0RDS\\0B' .. tostring(__bufid(b)) .. '@' .. tostring(pos) .. ' n=' .. tostring(n) .. ' v=' .. __hex(v, 128)) end; return v end
local function __W(slot, w)
  return function(b, pos, val)
    __ckr()
    print('\\0WR\\0B' .. tostring(__bufid(b)) .. '@' .. tostring(pos) .. '=' .. tostring(val) .. ' w' .. w)
    return slot(b, pos, val)
  end
end
M[63] = __W(real63, 8)
M[30] = __W(real30, 32)
""")
    # named handler wrappers
    sa("""
local __NAMES = {}
for k, val in pairs(M) do
  if type(k) == 'string' and type(val) == 'function' and k ~= 'X' and k ~= 'cO' and k ~= 'F0' and k ~= 'w0' and k ~= 'j0' then
    __NAMES[k] = true
  end
end
for k in pairs(__NAMES) do
  local real = M[k]
  M[k] = function(v, ...)
    __ck()
    local r = {real(v, ...)}
    local as, rs = {}, {}
    for i = 1, select('#', ...) do as[i] = __ser((select(i, ...))) end
    for i = 1, #r do rs[i] = __ser(r[i]) end
    if __CAPN <= 250000 then
      print('\\0CALL\\0' .. k .. '|' .. table.concat(as, ',') .. '|' .. table.concat(rs, ','))
    end
    return table.unpack(r)
  end
end
""")
    # X wrapper with array proxies
    sa("""
local __realX = M.X
M.X = function(v, a, b2)
  __ck()
  local r = {__realX(v, a, b2)}
  local st = r[1]
  if type(st) == 'table' then
    for _, ak in ipairs({10, 11, 12, 14, 9, 13, 15, 16, 1, 5}) do
      local orig = st[ak]
      if type(orig) == 'table' then
        local proxy = setmetatable({}, {
          __index = function(_, k2)
            local val = orig[k2]
            print('\\0ARR\\0a' .. ak .. ' r ' .. __ser(k2) .. ' ' .. __ser(val))
            return val
          end,
          __newindex = function(_, k2, val)
            print('\\0ARR\\0a' .. ak .. ' w ' .. __ser(k2) .. ' ' .. __ser(val))
            rawset(orig, k2, val)
          end,
          __len = function(_) return #orig end,
        })
        st[ak] = proxy
      end
    end
  end
  local rs = {}
  for i = 1, #r do rs[i] = __ser(r[i]) end
  print('\\0CALLX\\0a=' .. __ser(a) .. ' b=' .. __ser(b2) .. ' -> ' .. table.concat(rs, ','))
  return table.unpack(r)
end
""")
    # numeric slot wrappers + VM state dumps
    sa("""
local __VMG = nil
local function __dumpvm(tag)
  local a3 = __VMG
  if type(a3) ~= 'table' then return end
  print('\\0VMSTATE\\0' .. tag)
  for key = 1, 16 do
    local val = a3[key]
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
  print('\\0VMSTATE\\0end-' .. tag)
end
for _, nk in ipairs({0, 50, 95, 101}) do
  local real = M[nk]
  if type(real) == 'function' then
    M[nk] = function(v, a1, a2, a3, a4, a5)
      __ck()
      if nk == 50 and type(a3) == 'table' then
        __VMG = a3
        __dumpvm('pre')
        for _, lk in ipairs({1, 5, 9, 13, 15, 16}) do
          local lv = a3[lk]
          if type(lv) == 'table' then
            local mt = getmetatable(lv)
            if type(mt) == 'table' and type(mt.__index) == 'function' then
              local realidx = mt.__index
              mt.__index = function(t, k2)
                local v2 = realidx(t, k2)
                print('\\0LAZY\\0key=' .. lk .. ' idx=' .. __ser(k2) .. ' val=' .. __ser(v2))
                return v2
              end
            end
          end
        end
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
local ok, payload = pcall(function() return M:%s() end)
print('\\0C done\\0 ok=' .. tostring(ok) .. ' payload=' .. __ser(payload) .. ' calls=' .. __CAPN .. ' reads=' .. __READN)
if not ok then print('\\0C-ERR\\0' .. __serlong(payload)) end
if ok and type(payload) == 'function' then
  local pok, perr = pcall(payload)
  print('\\0PAYLOAD\\0 ok=' .. tostring(pok) .. ' err=' .. __ser(perr) .. ' calls=' .. __CAPN .. ' reads=' .. __READN)
  if not pok then print('\\0P-ERR\\0' .. __serlong(perr)) end
end
for b, inf in pairs(__BUFINFO) do
  local ok2, s = pcall(real100, b, 0, inf.size)
  if ok2 then
    print('\\0BUFDUMP\\0id=' .. inf.id .. ' len=' .. inf.size .. ' tag=' .. inf.tag)
    print('\\0BUFDUMPHEX\\0' .. __hex(s))
  end
end
__dumpvm('post')
print('\\0BOOT-DONE\\0')
""" % entry)
    src = "\n".join(S) + "\n"

    prelude = open(PRELUDE, encoding="latin1").read()
    # raise the statement budget for full-payload runs (CFG.max_stmts is set
    # by the pipeline config, so replace the whole initializer)
    prelude = prelude.replace(
        "local MAX_STMTS = CFG.max_stmts or 250000",
        "local MAX_STMTS = 40000000")
    tail = ', __CFG, __P2D, __CHUNKS, __UNICODE, __ROBLOX, __RAW)\nlocal OUT, TRACE = R.run()\nlocal printOut = print\nprintOut(OUT)\nprintOut("\\0CAP1-TRACE\\n")\nfor _, line in TRACE do printOut(line) end\nprintOut("\\0CAP1-END-TRACE\\n")\nprint("HARNESS-DONE")\n'
    harness = prelude + 'local R = __RUN("CAP1", [===[' + src + ']===]' + tail
    outpath = os.path.join(outdir, "harness_capture.luau")
    with open(outpath, "w", encoding="latin1") as f:
        f.write(harness)
    print(f"capture harness -> {outpath} ({len(harness)} bytes, source {len(src)} bytes, {len(items)} members)")


if __name__ == "__main__":
    main()
