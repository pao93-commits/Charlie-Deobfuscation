#!/usr/bin/env python3
"""Generate a Lua 5.4 runner for Luraph v14.7 samples whose payload targets
the Lua 5.3/5.4 dialect (native >>, &, << operators; C99 hexfloat literals).

Reuses the canonical Luau runner template from v147_make_runner.py and
transforms the env layer:
  - S0 is a fresh table (the sample chunk's _ENV via load(src, name, "t", S0))
    instead of getfenv(1); loadstring'd chunks get the same env explicitly.
  - REALG.loadstring -> REALG.load(src, name, "t", S0).
  - loadstring/unpack/load/getfenv/setfenv providers are prepopulated.
  - db_probe/db_final keep their Luau buffer bodies (dead code under 5.4;
    DecompressBuffer samples are not supported by the 5.4 runner).

Usage:
  python3 scripts/v147_make_runner54.py <sample.lua> <out.lua> final [parts.json]
  python3 scripts/v147_make_runner54.py <sample.lua> <out.lua> probe
"""
import json
import sys

sys.path.insert(0, __file__.rsplit("/", 1)[0])
import v147_make_runner as base


def build(sample_path: str, mode: str, parts=None) -> str:
    src = open(sample_path, "rb").read()
    sample_text = base.long_bracket(src).decode("utf8", "surrogateescape")
    tpl = base.PRELUDE

    reps = [
        # 1. S0 acquisition: getfenv(1) does not exist in 5.4.
        ("local S0 = getfenv(1)", "local S0 = {}"),
        # 2. loadstring_log core + compile behavior: 5.4 load() with explicit
        #    env (2 occurrences: loadstring_log and BEHAVIOR["compile"]).
        (
            "local f, e = REALG.loadstring(src, name)",
            'local f, e = REALG.load(src, name, "t", S0)',
            2,
        ),
        # 3. Sample chunk load with env.
        (
            'local chunk = loadstring(SRC, "=sample")',
            'local chunk = REALG.load(SRC, "=sample", "t", S0)',
        ),
        # 4. VM-defer re-loadstring inside the trace path.
        (
            "f2 = REALG.loadstring(s2, name)",
            'f2 = REALG.load(s2, name, "t", S0)',
        ),
        # 5. 5.4 has a real debug library: report a full traceback on failure.
        #    xpcall message handler runs AT the error point (stack alive).
        (
            '''local ok, err = pcall(chunk)
print("[runner] payload finished ok=" .. tostring(ok))''',
            '''local RING, RINGN = {}, 0
if TRACE_VM then
  REALG.debug.sethook(function(ev)
    local info = REALG.debug.getinfo(2, "nSl")
    if info then
      RINGN = RINGN + 1
      RING[((RINGN - 1) % 80) + 1] = ev .. " " .. (info.short_src or "?") .. ":" .. tostring(info.currentline) .. " " .. (info.name or "?") .. " def@" .. tostring(info.linedefined) .. " " .. tostring(info.what)
    end
  end, "cr")
end
local function errh(m)
  if TRACE_VM then
    REALG.debug.sethook()
    safeprint("[runner] last-events:")
    for j = 1, 80 do
      local k = ((RINGN - 80 + j - 1) % 80) + 1
      if k >= 1 and RING[k] then
        safeprint("  " .. RING[k])
      end
    end
  end
  if REALG.debug and REALG.debug.traceback then
    return m .. "\\nstack traceback:\\n" .. REALG.debug.traceback(m, 2)
  end
  return m
end
local ok, err = xpcall(chunk, errh)
print("[runner] payload finished ok=" .. tostring(ok))''',
        ),
    ]
    for rep in reps:
        old, new = rep[0], rep[1]
        want = rep[2] if len(rep) > 2 else 1
        n = tpl.count(old)
        assert n == want, f"pattern {n}x (want {want}): {old[:60]!r}"
        tpl = tpl.replace(old, new)

    # 5. Extra providers after the _G alias rawset (5.4 has no loadstring,
    #    unpack, getfenv, setfenv; load chunks must inherit S0).
    anchor = '  rawset(S0, "_G", S0)\n'
    assert tpl.count(anchor) == 1, "anchor not found"
    extra = anchor + """  rawset(S0, "load", function(src2, name2, mode2, env2)
    if TRACE_VM then
      safeprint("[runner] load() type=" .. realtype(src2) .. " len=" .. (realtype(src2) == "string" and #src2 or -1) .. " name=" .. safetostring(name2))
    end
    return REALG.load(src2, name2, mode2 or "t", env2 or S0)
  end)
  rawset(S0, "unpack", table.unpack)
  rawset(S0, "getfenv", function(l)
    return S0
  end)
  rawset(S0, "setfenv", function(f, e)
    return nil
  end)
"""
    tpl = tpl.replace(anchor, extra)

    # 6. Stdlib proxies: log reads of fields the real lib does not have
    #    (e.g. Luau-only string.buffer under Lua 5.4). The user script inside
    #    the VM indexes such a nil field and dies with a generic nil-index
    #    error, so the missing field must be discovered by logging.
    anchor2 = "-- Pre-populate S0 with raw keys so payload global lookups skip the __index"
    assert tpl.count(anchor2) == 1, "anchor2 not found"
    libproxy = """if TRACE_VM then
  for _, libname in ipairs({ "string", "table", "math", "coroutine", "os", "io", "utf8", "debug" }) do
    local real = rawget(S0, libname)
    if realtype(real) == "table" then
      local proxy
      proxy = setmetatable({}, {
        __index = function(t, k)
          local rv = real[k]
          if rv == nil and type(k) == "string" then
            safeprint("[runner] missing " .. libname .. "." .. k)
          end
          return rv
        end,
        __newindex = function(t, k, v)
          rawset(real, k, v)
        end,
      })
      rawset(S0, libname, proxy)
    end
  end
end
"""
    tpl = tpl.replace(anchor2, libproxy + anchor2)

    if mode == "probe":
        tpl = tpl.replace("__MODE__", "probe")
        tpl = tpl.replace("__DB_IMPL__", "db_probe")
        tpl = tpl.replace("__FINAL_PARTS__", "{}")
        tpl = tpl.replace("__TRACE_VM__", "true")
    else:
        tpl = tpl.replace("__MODE__", "final")
        tpl = tpl.replace("__DB_IMPL__", "db_final")
        tpl = tpl.replace("__TRACE_VM__", "false")
        items = [base.lua_string_lit(p) for p in (parts or [])]
        tpl = tpl.replace("__FINAL_PARTS__", "{" + ",".join(items) + "}")
    return tpl.replace("__SRC_LIT__", sample_text) + "\n"


def main() -> int:
    if len(sys.argv) < 4:
        print(__doc__)
        return 2
    sample_path, out_path, mode = sys.argv[1], sys.argv[2], sys.argv[3]
    parts = None
    if mode == "final":
        parts = [p.encode("latin1") for p in json.load(open(sys.argv[4]))]
    out = build(sample_path, mode, parts)
    with open(out_path, "w", errors="surrogateescape") as f:
        f.write(out)
    print(f"wrote {out_path} ({len(out)} bytes)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
