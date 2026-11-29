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

    # global-splitting variant (392628e9): the machine table's construction-
    # time value expressions read globals that are NEVER assigned anywhere in
    # the chunk (cross-script / fingerprint contract: DTGCGO.IFKI,
    # EVEDGU.HTLNQVUinD, ...). In any environment those reads are nil and the
    # table cannot even construct ("attempt to index nil with 'IFKI'").
    # Provision them: every global read at CONSTRUCTION TIME (item value
    # expression trees, NOT descending into function bodies) gets pre-seeded
    # as an empty table so construction succeeds with nil-valued members.
    REAL_GLOBALS = {
        "buffer", "table", "string", "coroutine", "bit32", "math", "os",
        "type", "typeof", "pcall", "xpcall", "select", "next", "unpack",
        "rawget", "rawset", "rawequal", "setmetatable", "getmetatable",
        "setfenv", "getfenv", "loadstring", "require", "tostring", "tonumber",
        "error", "assert", "ipairs", "pairs", "print", "warn", "tick",
        "elapsedTime", "time", "Vector2", "Vector3", "vector", "Instance",
        "UDim", "UDim2", "Color3", "CFrame", "Random", "Enum", "TweenInfo",
        "NumberRange", "ColorSequence", "Path2DControlPoint", "game", "task",
        "identifyexecutor", "getgenv", "shared", "_G", "script", "workspace",
    }

    def construction_globals(node, out):
        if not isinstance(node, dict):
            return
        t = node.get("type")
        if t in ("AstExprFunction",):
            return  # construction stops at function bodies
        if t == "AstExprGlobal":
            g = node.get("global")
            if isinstance(g, str) and g not in REAL_GLOBALS:
                out.add(g)
        if t == "AstExprIndexName" and isinstance(node.get("expr"), dict) \
                and node["expr"].get("type") == "AstExprGlobal":
            g = node["expr"].get("global")
            if isinstance(g, str) and g not in REAL_GLOBALS:
                out.add(g)
        for k, v in node.items():
            if k in ("location",):
                continue
            if isinstance(v, dict):
                construction_globals(v, out)
            elif isinstance(v, list):
                for x in v:
                    construction_globals(x, out)

    _gset = set()
    if t0.get("type") == "AstExprTable":
        for it in t0.get("items", []):
            construction_globals(it.get("value"), _gset)
        if isinstance(meta, dict) and meta.get("type") == "AstExprTable":
            for it in meta.get("items", []):
                construction_globals(it.get("value"), _gset)
    gprovision = sorted(_gset)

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
    sa("  if type(s) ~= 'string' then return '<' .. type(s) .. '>' end")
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
    for gname in gprovision:
        sa("%s = %s or {}" % (gname, gname))
    sa("local M = {" + ",".join(items) + "}")
    sa("-- entry method for this sample: %s (from AST)" % entry)
    BARE = os.environ.get("V150_BARE") == "1"
    if meta_body:
        sa("setmetatable(M, {" + meta_body + "})")
    else:
        sa("setmetatable(M, {})")
    # buffer wrappers -- VARIADIC pass-through: v15.0 slot maps are
    # per-sample (slot numbers + arg counts differ from v14.9), so
    # fixed-arity wrappers truncated calls and killed boot. Every numeric
    # slot wrapper now forwards ALL args and ALL returns; logging is
    # best-effort and capped so semantics can never change.
    # V150_BARE=1 skips ALL source-level instrumentation (wrapper overhead
    # is ~10-20x on hot loops; bare mode answers "is boot inherently
    # bounded?" and relies on ENGINE-side capture: loadstring protocol +
    # STRINGS envlog).
    if BARE:
        sa("local real100 = M[100]")
    else:
        sa("""
local __BUFOPN, __BUFOPLIMIT = 0, 120000
local __REALBUF = {}
local __NUMSLOTS = {125, 92, 100, 74, 33, 63, 30, 18, 88, 87, 54, 113, 29, 89, 123, 22, 105}
local __LOADSTRING_SLOT = nil
local function __blog(s)
  __BUFOPN = __BUFOPN + 1
  if __BUFOPN <= __BUFOPLIMIT then print(s) end
end
for _, nk in ipairs(__NUMSLOTS) do
  local real = M[nk]
  if type(real) == 'function' and __REALBUF[nk] == nil then
    __REALBUF[nk] = real
    M[nk] = function(...)
      __ck()
      local n = select('#', ...)
      local r = table.pack(real(...))
      local a1, a2, a3 = ...
      if nk == 105 and n >= 1 and type(a1) == 'string' and #a1 >= 1024 then
        -- the machine's loadstring slot: harvest the deobfuscated VM payload
        print('\\0PAYLOAD-SRC\\0len=' .. #a1)
        print('\\0PAYLOAD-HEX\\0' .. __hex(a1))
        local f0 = r[1]
        if type(f0) == 'function' then
          -- proxy: capture the bytecode-buffer vararg the machine passes,
          -- then run the payload normally (VM boots in this engine run)
          r[1] = function(...)
            local pn = select('#', ...)
            print('\\0PAYLOAD-CALL\\0n=' .. pn)
            for pi = 1, pn do
              local pv = select(pi, ...)
              if type(pv) == 'buffer' then
                print('\\0PAYLOAD-BUF\\0i=' .. pi .. ' len=' .. buffer.len(pv))
                print('\\0PAYLOAD-BUFHEX\\0' .. __hex(buffer.tostring(pv)))
              else
                print('\\0PAYLOAD-ARG\\0i=' .. pi .. ' type=' .. type(pv))
              end
            end
            return f0(...)
          end
        end
      end
      if n >= 1 and type(a1) == 'number' and type(r[1]) == 'buffer' and __BUFINFO[r[1]] == nil then
        __BUFSEQ = __BUFSEQ + 1
        __BUFINFO[r[1]] = {id = __BUFSEQ, size = a1, tag = 'slot' .. nk}
        __blog('\\0BUFNEW\\0slot=' .. nk .. ' id=' .. __BUFSEQ .. ' size=' .. tostring(a1))
      elseif n >= 1 and type(a1) == 'string' and type(r[1]) == 'buffer' and __BUFINFO[r[1]] == nil then
        __BUFSEQ = __BUFSEQ + 1
        __BUFINFO[r[1]] = {id = __BUFSEQ, size = #a1, tag = 'slot' .. nk .. 'fs'}
        __blog('\\0BUFNEW\\0slot=' .. nk .. ' id=' .. __BUFSEQ .. ' len=' .. #a1)
        __blog('\\0BUFNEWHEX\\0' .. __hex(a1))
      elseif n >= 1 and type(a1) == 'buffer' then
        __blog('\\0BUFOP\\0slot=' .. nk .. ' b=B' .. tostring(__bufid(a1)) .. ' p=' .. __ser(a2) .. ' a3=' .. __ser(a3) .. ' args=' .. n .. ' r0=' .. __ser(r[1]))
      else
        __blog('\\0BUFOP\\0slot=' .. nk .. ' args=' .. n .. ' a1=' .. __ser(a1) .. ' r0=' .. __ser(r[1]))
      end
      return table.unpack(r, 1, r.n)
    end
  end
end
local real100 = __REALBUF[100]
""")
    # named handler wrappers -- SWAP-AFTER-N: v15.0's 281-member machines run
    # their deserialize as a TAIL-RECURSIVE state machine (kQ/KQ/GQ/IQ/CQ/xn/Zn
    # cycle, tens of thousands of hops). A logging wrapper that collects
    # results into a table breaks every tail call, turning the machine's
    # flat-tail chain into a ~250k-deep recursion that dies with "C stack
    # overflow". Each named member therefore logs its first 3000 calls, then
    # the wrapper PERMANENTLY swaps itself out for the real function so all
    # further calls (dynamic member reads re-resolve M[k] every hop) are
    # direct and tail calls stay tail calls.
    if not BARE:
        sa("""
local __NCALL, __NLOGN, __NLOGLIMIT = {}, 0, 100000
for k, val in pairs(M) do
  if type(k) == 'string' and type(val) == 'function' and k ~= 'X' and k ~= 'cO' and k ~= 'F0' and k ~= 'w0' and k ~= 'j0' then
    local real = val
    M[k] = function(v, ...)
      local nc = (__NCALL[k] or 0) + 1
      __NCALL[k] = nc
      __ck()
      if nc > 3000 or __NLOGN >= __NLOGLIMIT then
        M[k] = real
        return real(v, ...)
      end
      __NLOGN = __NLOGN + 1
      local r = {real(v, ...)}
      local as, rs = {}, {}
      for i = 1, select('#', ...) do as[i] = __ser((select(i, ...))) end
      for i = 1, #r do rs[i] = __ser(r[i]) end
      print('\\0CALL\\0' .. k .. '|' .. table.concat(as, ',') .. '|' .. table.concat(rs, ','))
      return table.unpack(r)
    end
  end
end
""")
    # X wrapper with array proxies
    if not BARE:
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
    # VM state dumps (dumpvm fn always defined; slot wrappers only when not BARE)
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
""")
    if not BARE:
        sa("""
for _, nk in ipairs({0, 50, 95, 101}) do
  local real = M[nk]
  if type(real) == 'function' then
    M[nk] = function(v, ...)
      __ck()
      local a1, a2, a3 = ...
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
      return real(v, ...)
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
  if ok2 and type(s) == 'string' then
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
    print(f"capture harness -> {outpath} ({len(harness)} bytes, source {len(src)} bytes, {len(items)} members, {len(gprovision)} provisioned globals)")


if __name__ == "__main__":
    main()
