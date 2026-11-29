#!/usr/bin/env python3
"""Generate a runner (or probe) for a Luraph v14.7 obfuscated sample.

Modes:
  probe  - the stub layer prints every *DecompressBuffer call's input bytes to
           stdout (marker + length + raw bytes) and returns an empty buffer,
           so the sample's own bootstrap transform produces the compressed
           bytes that Python can then zstd-decompress offline.
  final  - stub layer answers *DecompressBuffer calls from an embedded list of
           decompressed sources (call order), so the payload runs natively.

Usage:
  python3 scripts/v147_make_runner.py <sample.lua> <out.luau> probe
  python3 scripts/v147_make_runner.py <sample.lua> <out.luau> final <parts.json>
"""
import json
import os
import re

import os as _os, sys as _sys
_sys.path.insert(0, _os.path.dirname(_os.path.abspath(__file__)))
from longbracket import bracket_level
import sys


def long_bracket(src: bytes) -> str:
    eq = b"=" * bracket_level(src)
    return b"[" + eq + b"[" + src + b"]" + eq + b"]"


def lua_string_lit(data: bytes) -> str:
    """Encode arbitrary bytes as a Lua string literal (decimal escapes)."""
    out = ['"']
    for b in data:
        c = chr(b)
        if c in '\\"':
            out.append("\\" + c)
        elif 32 <= b < 127:
            out.append(c)
        elif c == "\n":
            out.append("\\n")
        elif c == "\t":
            out.append("\\t")
        elif c == "\r":
            out.append("\\r")
        else:
            out.append("\\%03d" % b)
    out.append('"')
    return "".join(out)


PRELUDE = r"""
-- v14.7 generic runner: S0-native env + __index auto-stub layer (__MODE__)
-- S0 = the script's own environment table: writable, getfenv(0/1) == S0,
-- loadstring'd chunks inherit it, and pairs(S0) shows no stub keys.
local REALG = _G
local S0 = getfenv(1)
local realtype = REALG.type
local safeprint = REALG.print
local safetostring = REALG.tostring
local safepcall = REALG.pcall
local saferawset = REALG.rawset
local REPORT = { globals = {}, calls = {} }
local RETURN_RESULTS = __RETURN_RESULTS__
local EXIT_AFTER_LOADS = __EXIT_AFTER_LOADS__
local SAMPLE_SIZE = __SAMPLE_SIZE__
local BIG_NONSAMPLE_N = 0
local DUMP_VMSTATE = __DUMP_VMSTATE__
local PROBE_N = 0
local TRACE_VM = __TRACE_VM__
local SRC_DUMP = __SRC_DUMP__
local NO_DEFER = __NO_DEFER__
local DEFER_FIRST_ONLY = __DEFER_FIRST_ONLY__
local FINAL_PARTS = __FINAL_PARTS__
local function note_global(k)
  local c = (REPORT.globals[k] or 0) + 1
  REPORT.globals[k] = c
  if c == 1 then
    safeprint("[runner] global: " .. k)
  end
end
local function note_call(k)
  local c = (REPORT.calls[k] or 0) + 1
  REPORT.calls[k] = c
  if c <= 5 or c % 2000 == 0 then
    safeprint("[runner] call: " .. k .. " #" .. c)
  end
end
local function is_stub(v)
  return realtype(v) == "table" and rawget(v, "__stubname") ~= nil
end
local BEHAVIOR = {}
local FIELDS = {}
local function stub_for(name)
  local t
  t = setmetatable({ __stubname = name }, {
    __index = function(tt, k)
      local fv = FIELDS[name .. "." .. tostring(k)]
      if fv ~= nil then
        return fv
      end
      local path = name .. "." .. tostring(k)
      local c = (REPORT.calls[path] or 0) + 1
      REPORT.calls[path] = c
      if c == 1 and #path < 120 then
        safeprint("[runner] field: " .. path)
      end
      return stub_for(name .. "." .. tostring(k))
    end,
    __newindex = function(tt, k, v)
      rawset(tt, k, v)
    end,
    __call = function(tt, ...)
      note_call(name)
      local b = BEHAVIOR[name]
      if not b then
        for k2, v2 in pairs(BEHAVIOR) do
          local n2, nm = #k2, #name
          if nm > n2 and string.sub(name, nm - n2 + 1) == k2 then
            b = v2
            break
          end
        end
      end
      if b then
        return b(...)
      end
      return stub_for(name .. "()")
    end,
    __tostring = function()
      return "<stub " .. name .. ">"
    end,
  })
  return t
end
local YIELD_BUDGET = 16
local function run_now(f, ...)
  if type(f) ~= "function" then
    return nil
  end
  local ok, e = pcall(f, ...)
  if not ok then
    safeprint("[runner] spawn-error: " .. tostring(e))
  end
  return nil
end
-- BUGFIX (engine round): spawn/task.spawn used to run the function INLINE.
-- Any sample with an infinite `while true ... task.wait()` beacon (very common
-- as a presence/heartbeat prelude) would spin forever (wait returns 0) and
-- hang the entire run before the obfuscated payload ever starts.
-- task.defer was mapped to BEHAVIOR["wait"], so deferred callbacks were
-- silently DROPPED (never executed at all).
-- Fix: enqueue spawns; drain the queue after the main chunk returns; give
-- every drain a small wait-yield budget so infinite beacon loops terminate
-- cleanly with a [runner] spawn-error instead of hanging the process.
local SPAWNQ = {}
local function run_later(f, ...)
  if type(f) ~= "function" then
    return nil
  end
  SPAWNQ[#SPAWNQ + 1] = { f, table.pack(...) }
  return nil
end
local function db_probe(self, buf, enum)
  PROBE_N = PROBE_N + 1
  if realtype(buf) ~= "userdata" and realtype(buf) ~= "buffer" and not is_stub(buf) then
    self, buf = nil, self
  end
  local s2 = buffer.tostring(buf)
  safeprint("\1@PROBE_DECOMPRESS_BUFFER@\1" .. PROBE_N .. "@" .. #s2 .. "@\1" .. s2)
  return buffer.create(0)
end
local function db_final(self, buf, enum)
  PROBE_N = PROBE_N + 1
  if realtype(buf) ~= "userdata" and realtype(buf) ~= "buffer" and not is_stub(buf) then
    self, buf = nil, self
  end
  local part = FINAL_PARTS[PROBE_N]
  if part == nil then
    safeprint("[runner] WARNING: no embedded part for DecompressBuffer call " .. PROBE_N)
    return buffer.create(0)
  end
  return buffer.fromstring(part)
end
BEHAVIOR["game.HttpGet"] = function(self, u, c)
  return ""
end
BEHAVIOR["game.HttpGetAsync"] = BEHAVIOR["game.HttpGet"]
BEHAVIOR["game.httpGet"] = BEHAVIOR["game.HttpGet"]
BEHAVIOR["game.GetService"] = function(self, svc)
  if is_stub(svc) then
    return stub_for(rawget(svc, "__stubname"))
  end
  return stub_for("game." .. tostring(svc))
end
BEHAVIOR["wait"] = function(t)
  YIELD_BUDGET = YIELD_BUDGET - 1
  if YIELD_BUDGET < 0 then
    error("[runner] wait budget exhausted (infinite wait loop)", 0)
  end
  return 0
end
BEHAVIOR["task.wait"] = BEHAVIOR["wait"]
BEHAVIOR["task.defer"] = function(f, ...)
  return run_later(f, ...)
end
BEHAVIOR["spawn"] = function(f, ...)
  return run_later(f, ...)
end
BEHAVIOR["task.spawn"] = BEHAVIOR["spawn"]
BEHAVIOR["delay"] = function(t, f)
  return run_later(f)
end
BEHAVIOR["task.delay"] = BEHAVIOR["delay"]
BEHAVIOR["Instance.new"] = function(cls, parent)
  return stub_for("Instance." .. tostring(cls))
end
BEHAVIOR["Drawing.new"] = function(kind)
  return stub_for("Drawing." .. tostring(kind))
end
BEHAVIOR["warn"] = function(...)
  safeprint("[warn]", ...)
  return nil
end
BEHAVIOR["task.cancel"] = function(...)
  return nil
end
BEHAVIOR["typeof"] = function(v)
  if is_stub(v) then
    local nm = rawget(v, "__stubname")
    if BEHAVIOR[nm] ~= nil then
      return "function"
    end
    return "userdata"
  end
  return type(v)
end
local function vec3(x, y, z)
  x, y, z = x or 0, y or 0, z or 0
  local m = math.sqrt(x * x + y * y + z * z)
  return setmetatable({ X = x, Y = y, Z = z, Magnitude = m }, {
    __add = function(a, b) return vec3(a.X + b.X, a.Y + b.Y, a.Z + b.Z) end,
    __sub = function(a, b) return vec3(a.X - b.X, a.Y - b.Y, a.Z - b.Z) end,
    __mul = function(a, b)
      if realtype(b) == "number" then return vec3(a.X * b, a.Y * b, a.Z * b) end
      if realtype(a) == "number" then return vec3(b.X * a, b.Y * a, b.Z * a) end
      return vec3(a.X * b.X, a.Y * b.Y, a.Z * b.Z)
    end,
    __div = function(a, b)
      if realtype(b) == "number" then return vec3(a.X / b, a.Y / b, a.Z / b) end
      return vec3(a.X / b.X, a.Y / b.Y, a.Z / b.Z)
    end,
    __unm = function(a) return vec3(-a.X, -a.Y, -a.Z) end,
    __eq = function(a, b) return a.X == b.X and a.Y == b.Y and a.Z == b.Z end,
    __tostring = function(a) return a.X .. ", " .. a.Y .. ", " .. a.Z end,
    __index = function(v, k)
      if k == "Unit" then
        local mm = v.Magnitude
        if mm > 0 then
          return vec3(v.X / mm, v.Y / mm, v.Z / mm)
        end
        return vec3(0, 0, 0)
      end
      if k == "Dot" then return function(o) return v.X * o.X + v.Y * o.Y + v.Z * o.Z end end
      if k == "Cross" then return function(o) return vec3(v.Y * o.Z - v.Z * o.Y, v.Z * o.X - v.X * o.Z, v.X * o.Y - v.Y * o.X) end end
      if k == "Lerp" then return function(o, a) return vec3(v.X + (o.X - v.X) * a, v.Y + (o.Y - v.Y) * a, v.Z + (o.Z - v.Z) * a) end end
      return nil
    end,
  })
end
BEHAVIOR["Vector3.new"] = function(x, y, z) return vec3(x, y, z) end
BEHAVIOR["Vector3.zero"] = nil
FIELDS["Vector3.zero"] = vec3(0, 0, 0)
FIELDS["Vector3.one"] = vec3(1, 1, 1)
FIELDS["Vector3.xAxis"] = vec3(1, 0, 0)
FIELDS["Vector3.yAxis"] = vec3(0, 1, 0)
FIELDS["Vector3.zAxis"] = vec3(0, 0, 1)
local function vec2(x, y)
  x, y = x or 0, y or 0
  return setmetatable({ X = x, Y = y, Magnitude = math.sqrt(x * x + y * y) }, {
    __add = function(a, b) return vec2(a.X + b.X, a.Y + b.Y) end,
    __sub = function(a, b) return vec2(a.X - b.X, a.Y - b.Y) end,
    __mul = function(a, b)
      if realtype(b) == "number" then return vec2(a.X * b, a.Y * b) end
      if realtype(a) == "number" then return vec2(b.X * a, b.Y * a) end
      return vec2(a.X * b.X, a.Y * b.Y)
    end,
    __div = function(a, b)
      if realtype(b) == "number" then return vec2(a.X / b, a.Y / b) end
      return vec2(a.X / b.X, a.Y / b.Y)
    end,
    __unm = function(a) return vec2(-a.X, -a.Y) end,
    __tostring = function(a) return a.X .. ", " .. a.Y end,
    __index = function(v, k)
      if k == "Unit" then
        local mm = v.Magnitude
        if mm > 0 then
          return vec2(v.X / mm, v.Y / mm)
        end
        return vec2(0, 0)
      end
      if k == "Dot" then return function(o) return v.X * o.X + v.Y * o.Y end end
      if k == "Lerp" then return function(o, a) return vec2(v.X + (o.X - v.X) * a, v.Y + (o.Y - v.Y) * a) end end
      return nil
    end,
  })
end
BEHAVIOR["Vector2.new"] = function(x, y) return vec2(x, y) end
FIELDS["Vector2.zero"] = vec2(0, 0)
FIELDS["Vector2.one"] = vec2(1, 1)
local function udim(sc, of)
  return setmetatable({ Scale = sc or 0, Offset = of or 0 }, {
    __add = function(a, b) return udim(a.Scale + b.Scale, a.Offset + b.Offset) end,
    __tostring = function(a) return tostring(a.Scale) .. ", " .. tostring(a.Offset) end,
  })
end
BEHAVIOR["UDim.new"] = function(sc, of)
  return udim(sc, of)
end
BEHAVIOR["UDim2.new"] = function(xs, xo, ys, yo)
  return setmetatable({ X = { Scale = xs or 0, Offset = xo or 0 }, Y = { Scale = ys or 0, Offset = yo or 0 } }, {
    __tostring = function(a) return "{" .. tostring(a.X.Scale) .. ", " .. tostring(a.X.Offset) .. "}, {" .. tostring(a.Y.Scale) .. ", " .. tostring(a.Y.Offset) .. "}" end,
    __index = function(v, k)
      if k == "Width" then return v.X end
      if k == "Height" then return v.Y end
      return nil
    end,
  })
end
BEHAVIOR["Color3.new"] = function(r, g, b)
  return setmetatable({ R = r or 0, G = g or 0, B = b or 0 }, {
    __tostring = function(a) return tostring(a.R) .. ", " .. tostring(a.G) .. ", " .. tostring(a.B) end,
  })
end
BEHAVIOR["Color3.fromRGB"] = BEHAVIOR["Color3.new"]
BEHAVIOR["Color3.fromHSV"] = function(h, s2, v2)
  return setmetatable({ R = v2 or 0, G = v2 or 0, B = v2 or 0 }, {})
end
BEHAVIOR["Random.new"] = function(seed)
  local s3 = seed or os.time() % 100000
  return setmetatable({}, {
    __index = function(v, k)
      if k == "NextInteger" then return function(mn, mx) return math.random(mn or 0, mx or 1) end end
      if k == "NextNumber" then return function(mn, mx) return math.random() * ((mx or 1) - (mn or 0)) + (mn or 0) end end
      if k == "NextUnitVector" then return function() return vec3(math.random() - 0.5, math.random() - 0.5, math.random() - 0.5) end end
      if k == "Clone" then return function() return BEHAVIOR["Random.new"](s3) end end
      return nil
    end,
  })
end
BEHAVIOR["identifyexecutor"] = function()
  return "Synapse Z"
end
BEHAVIOR["identify_executors"] = function()
  return { "Synapse Z" }
end
BEHAVIOR["getexecutorname"] = BEHAVIOR["identifyexecutor"]
BEHAVIOR["iscclosure"] = function(f)
  return true
end
BEHAVIOR["islclosure"] = function(f)
  return true
end
BEHAVIOR["isclosure"] = BEHAVIOR["iscclosure"]
BEHAVIOR["is_l_closure"] = BEHAVIOR["islclosure"]
BEHAVIOR["checkcaller"] = function()
  return true
end
BEHAVIOR["newcclosure"] = function(f)
  return f
end
BEHAVIOR["hookfunction"] = function(old, new2)
  return old
end
BEHAVIOR["hookmetamethod"] = function(obj, mm, fn)
  return fn
end
BEHAVIOR["getgenv"] = function()
  return S0
end
BEHAVIOR["getrawmetatable"] = function(v)
  return getmetatable(v)
end
BEHAVIOR["setreadonly"] = function(t, r)
  return nil
end
BEHAVIOR["getconnections"] = function(...)
  return {}
end
BEHAVIOR["request"] = function(opts)
  return { Success = true, StatusCode = 200, Body = "" }
end
BEHAVIOR["http_request"] = BEHAVIOR["request"]
BEHAVIOR["writefile"] = function(p2, c2)
  return nil
end
BEHAVIOR["readfile"] = function(p2)
  return ""
end
BEHAVIOR["isfile"] = function(p2)
  return false
end
BEHAVIOR["isfolder"] = function(p2)
  return false
end
BEHAVIOR["makefolder"] = function(p2)
  return nil
end
BEHAVIOR["setclipboard"] = function(c2)
  return nil
end
BEHAVIOR["queue_on_teleport"] = function(c2)
  return nil
end
BEHAVIOR["decompile"] = function(f)
  return "return nil"
end
BEHAVIOR["compile"] = function(src, name)
  if type(src) ~= "string" then
    return nil, "expected string source"
  end
  local f, e = REALG.loadstring(src, name)
  return f, e
end
BEHAVIOR["getcallingscript"] = function()
  return stub_for("Script")
end
-- UNC / sUNC executor API surface
BEHAVIOR["restorefunction"] = function(f)
  return f
end
BEHAVIOR["restore_callback"] = BEHAVIOR["restorefunction"]
BEHAVIOR["hookmetatable"] = function(mt, hooks)
  return mt
end
BEHAVIOR["unhookmetatable"] = function(mt)
  return mt
end
BEHAVIOR["hooksignal"] = function(sig, fn)
  return fn
end
BEHAVIOR["signalconnection"] = function()
  return nil
end
BEHAVIOR["isnetworkowner"] = function()
  return true
end
BEHAVIOR["setfpscap"] = function(n)
  return nil
end
BEHAVIOR["getfpscap"] = function()
  return 60
end
BEHAVIOR["setthreadidentity"] = function(n)
  return nil
end
BEHAVIOR["getthreadidentity"] = function()
  return 8
end
BEHAVIOR["rconsoleprint"] = function(...)
  safeprint(...)
end
BEHAVIOR["rconsolewarn"] = function(...)
  safeprint(...)
end
BEHAVIOR["rconsoleerr"] = function(...)
  safeprint(...)
end
BEHAVIOR["rconsoleinfo"] = function(...)
  safeprint(...)
end
BEHAVIOR["rconsoleclear"] = function() end
BEHAVIOR["rconsolename"] = function() end
BEHAVIOR["consolecreate"] = function() end
BEHAVIOR["messagebox"] = function(...)
  return nil
end
BEHAVIOR["getprinthelpers"] = function()
  return {}
end
BEHAVIOR["getcurrentthread"] = function()
  return coroutine.running()
end
BEHAVIOR["setsimulationradius"] = function()
  return nil
end
BEHAVIOR["setrenderproperty"] = function()
  return nil
end
BEHAVIOR["getrenderproperty"] = function()
  return nil
end
BEHAVIOR["getassets"] = function()
  return {}
end
BEHAVIOR["getreg"] = function()
  return {}
end
BEHAVIOR["getregistry"] = BEHAVIOR["getreg"]
BEHAVIOR["getgc"] = function()
  return {}
end
BEHAVIOR["getgc(false)"] = BEHAVIOR["getgc"]
BEHAVIOR["getinstances"] = function()
  return {}
end
BEHAVIOR["getloadedmodules"] = function()
  return {}
end
BEHAVIOR["getfuncname"] = function(f)
  return "f"
end
BEHAVIOR["is_websocket"] = function(v)
  return false
end
BEHAVIOR["isfunction"] = function(f)
  return type(f) == "function"
end
BEHAVIOR["islambda"] = BEHAVIOR["isfunction"]
BEHAVIOR["isexecutorclosure"] = function(f)
  return true
end
BEHAVIOR["getfunctionbytecode"] = function(f)
  return ""
end
BEHAVIOR["getconstant"] = function(f, i)
  return nil
end
BEHAVIOR["getconstants"] = function(f)
  return {}
end
BEHAVIOR["setconstant"] = function(f, i, v)
  return nil
end
BEHAVIOR["getupvalue"] = function(f, i)
  return nil
end
BEHAVIOR["getupvalues"] = function(f)
  return {}
end
BEHAVIOR["setupvalue"] = function(f, i, v)
  return nil
end
BEHAVIOR["getglobals"] = function(f)
  return {}
end
BEHAVIOR["setglobal"] = function(f, k, v)
  return nil
end
BEHAVIOR["getcallbacks"] = function()
  return {}
end
BEHAVIOR["getcallbackvalue"] = function(o, k)
  return nil
end
BEHAVIOR["firesignal"] = function(sig, ...)
  return nil
end
BEHAVIOR["fireclickdetector"] = function(d, d2)
  return nil
end
BEHAVIOR["firetouchinterest"] = function(a, b, t)
  return nil
end
BEHAVIOR["fireproximityprompt"] = function(p)
  return nil
end
BEHAVIOR["fireinput"] = function(...)
  return nil
end
BEHAVIOR["appendfile"] = function(p2, c2)
  return nil
end
BEHAVIOR["delfile"] = function(p2)
  return nil
end
BEHAVIOR["delfolder"] = function(p2)
  return nil
end
BEHAVIOR["listfiles"] = function(p2)
  return {}
end
BEHAVIOR["loadfile"] = function(p2)
  return nil
end
BEHAVIOR["getrenv"] = function()
  return S0
end
BEHAVIOR["getenv"] = function(f)
  return S0
end
BEHAVIOR["getsenv"] = function(s2)
  return S0
end
BEHAVIOR["getrunningscripts"] = function()
  return {}
end
BEHAVIOR["setrbxclipboard"] = BEHAVIOR["setclipboard"]
BEHAVIOR["getsynctime"] = function()
  return 0
end
BEHAVIOR["getsynapsezone"] = function()
  return 0
end
BEHAVIOR["executorname"] = BEHAVIOR["identifyexecutor"]
BEHAVIOR["checkmessage"] = function()
  return nil
end
BEHAVIOR["tick"] = function()
  return os.clock()
end
BEHAVIOR["time"] = function()
  return os.time()
end
FIELDS["Vector3.new"] = function(x, y, z)
  return vec3(x, y, z)
end
FIELDS["Vector2.new"] = function(x, y)
  return vec2(x, y)
end
FIELDS["UDim.new"] = function(sc, of)
  return udim(sc, of)
end
FIELDS["UDim2.new"] = function(xs, xo, ys, yo)
  return BEHAVIOR["UDim2.new"](xs, xo, ys, yo)
end
FIELDS["Color3.new"] = function(r, g, b)
  return BEHAVIOR["Color3.new"](r, g, b)
end
FIELDS["Color3.fromRGB"] = BEHAVIOR["Color3.fromRGB"]
FIELDS["Color3.fromHSV"] = BEHAVIOR["Color3.fromHSV"]
FIELDS["Random.new"] = function(seed)
  return BEHAVIOR["Random.new"](seed)
end
FIELDS["Instance.new"] = function(cls, parent)
  return stub_for("Instance." .. tostring(cls))
end
FIELDS["Drawing.new"] = function(kind)
  return stub_for("Drawing." .. tostring(kind))
end
FIELDS["Path2DControlPoint.new"] = function(...)
  return stub_for("Path2DControlPoint()")
end
FIELDS["CFrame.new"] = function(...)
  return stub_for("CFrame()")
end
FIELDS["CFrame.identity"] = stub_for("CFrame()")
FIELDS["CFrame.lookAt"] = function(...)
  return stub_for("CFrame()")
end
FIELDS["CFrame.Angles"] = function(...)
  return stub_for("CFrame()")
end
FIELDS["task.spawn"] = function(f, ...)
  return run_later(f, ...)
end
FIELDS["task.defer"] = function(f, ...)
  return run_later(f, ...)
end
FIELDS["task.delay"] = function(t, f)
  return run_later(f)
end
FIELDS["task.wait"] = BEHAVIOR["wait"]
FIELDS["task.cancel"] = function(t)
  return nil
end
FIELDS["wait"] = BEHAVIOR["wait"]
FIELDS["spawn"] = function(f, ...)
  return run_later(f, ...)
end
FIELDS["delay"] = function(t, f)
  return run_later(f)
end
FIELDS["warn"] = function(...)
  safeprint("[warn]", ...)
  return nil
end
FIELDS["typeof"] = function(v)
  if is_stub(v) then
    local nm = rawget(v, "__stubname")
    if BEHAVIOR[nm] ~= nil then
      return "function"
    end
    return "userdata"
  end
  return realtype(v)
end
FIELDS["game.GetService"] = function(self, svc)
  return BEHAVIOR["game.GetService"](self, svc)
end
FIELDS["game.HttpGet"] = function(self, u, c)
  return ""
end
FIELDS["game.HttpGetAsync"] = FIELDS["game.HttpGet"]
FIELDS["game.IsLoaded"] = function(self)
  return true
end
FIELDS["game.Load"] = function(self, u)
  return ""
end
FIELDS["game.Players.LocalPlayer.Name"] = "Runner"
FIELDS["game.Players.LocalPlayer.UserId"] = 1234567
FIELDS["game.Players.LocalPlayer.DisplayName"] = "runner"
FIELDS["game.Players.LocalPlayer.AccountAge"] = 365
FIELDS["game.PlaceId"] = 4567890123
FIELDS["game.GameId"] = 987654321
FIELDS["game.JobId"] = "00000000-0000-0000-0000-000000000000"
FIELDS["game.CreatorId"] = 1
FIELDS["game.CreatorType"] = "User"
BEHAVIOR[".DecompressBuffer"] = __DB_IMPL__
local log_loads = {}
local vm_counts = {}
local vm_readlog = 0
local esc_bytes  -- forward decl: vm_traced's read capture uses it (defined below)
local VM_TRACE_DEPTH = 400
VM_TOTAL = 0
local function vm_total_tick()
  VM_TOTAL = VM_TOTAL + 1
  if VM_TOTAL % 1000000 == 0 then
    local hot = {}
    for k2, v2 in pairs(vm_counts) do
      hot[#hot + 1] = {k2, v2}
    end
    table.sort(hot, function(a, b)
      return a[2] > b[2]
    end)
    local acc = ""
    for i2 = 1, math.min(6, #hot) do
      acc = acc .. hot[i2][1] .. "=" .. hot[i2][2] .. " "
    end
    safeprint("[vm] TOTAL #" .. VM_TOTAL .. " t=" .. string.format("%.1f", os.clock()) .. " HOT: " .. acc)
  end
end
local function vm_traced(mname, fn)
  return function(self, ...)
    local c = (vm_counts[mname] or 0) + 1
    vm_counts[mname] = c
    VM_TOTAL = VM_TOTAL + 1
    if c <= VM_TRACE_DEPTH or c % 500000 == 0 then
      local a1, a2 = ...
      local extra = ""
      if realtype(a2) == "table" and realtype(a2[13]) == "number" then
        extra = " pos13=" .. string.format("%.0f", a2[13])
      end
      safeprint("[vm] " .. mname .. " #" .. c .. " t=" .. string.format("%.1f", os.clock()) .. " args=" .. realtype(a1) .. "," .. realtype(a2) .. extra .. " total=" .. VM_TOTAL)
    end
    if mname == "p" and c % 50000 == 0 then
      local a1, a2, a3 = ...
      local selfdesc = "?"
      if realtype(self) == "table" then
        local n2 = REALG.rawlen and REALG.rawlen(self) or -1
        local acc = ""
        for i2 = 1, math.min(n2, 24) do
          local vv = self[i2]
          local vs
          if realtype(vv) == "string" then
            vs = "s:" .. string.sub(vv, 1, 12)
          elseif realtype(vv) == "function" then
            vs = "FN"
          elseif realtype(vv) == "table" then
            local deep = "{"
            for i3 = 1, 8 do
              local w2 = vv[i3]
              deep = deep .. (realtype(w2) == "string" and ("s:" .. string.sub(w2, 1, 8)) or (realtype(w2) .. ":" .. tostring(w2))) .. ","
            end
            vs = "T" .. (REALG.rawlen and REALG.rawlen(vv) or -1) .. deep .. "}"
          else
            vs = realtype(vv) .. ":" .. tostring(vv)
          end
          acc = acc .. i2 .. "=" .. vs .. " "
        end
        selfdesc = "len" .. tostring(n2) .. " [" .. acc .. "]"
      end
      safeprint("[pval] #" .. c .. " self=" .. selfdesc .. " i=" .. tostring(a1) .. " j=" .. tostring(a2) .. " k=" .. tostring(a3))
    end
    vm_total_tick()
    if VM_TOTAL % 20000000 == 0 then
      safeprint("[vm] HEARTBEAT total=" .. VM_TOTAL .. " t=" .. string.format("%.1f", os.clock()))
    end
    local rets = table.pack(fn(self, ...))
    if c <= VM_TRACE_DEPTH then
      safeprint("[vmr] " .. mname .. " #" .. c .. " -> " .. realtype(rets[1]) .. "," .. realtype(rets[2]) .. (realtype(rets[1]) == "number" and ("=" .. tostring(rets[1])) or "") .. (realtype(rets[3]) == "number" and (" r3=" .. tostring(rets[3])) or ""))
    end
    -- v14.9 head-to-toe: capture string CONTENT returned by top-level VM
    -- methods (the boot deserializer reads the program constant pool through
    -- e.g. iC) -- capped, escaped.
    if DUMP_VMSTATE and vm_readlog < 50000 then
      for ri = 1, rets.n do
        if realtype(rets[ri]) == "string" and #rets[ri] >= 3 then
          vm_readlog = vm_readlog + 1
          safeprint("[vmread] " .. mname .. " r" .. ri .. " len=" .. #rets[ri] .. " " .. esc_bytes(string.sub(rets[ri], 1, 160)))
        end
      end
    end
    return table.unpack(rets, 1, rets.n)
  end
end
local function vm_wrap_table(t)
  if realtype(t) ~= "table" then
    return t
  end
  local wrapkeys = {}
  for k, v in pairs(t) do
    if realtype(v) == "function" then
      wrapkeys[#wrapkeys + 1] = { tostring(k), v }
      rawset(t, k, vm_traced(tostring(k), v))
    end
  end
  table.sort(wrapkeys, function(a, b)
    return a[1] < b[1]
  end)
  safeprint("[runner] wrapped keys (" .. #wrapkeys .. "): " .. (function()
    local acc = ""
    for _, e2 in ipairs(wrapkeys) do
      acc = acc .. e2[1] .. " "
    end
    return acc
  end)())
  for _, e2 in ipairs(wrapkeys) do
    local s2 = debug.info(e2[2], "s")
    local l2 = debug.info(e2[2], "l")
    local n2 = debug.info(e2[2], "n")
    safeprint("[runner] fn " .. e2[1] .. " src=" .. tostring(s2) .. " line=" .. tostring(l2) .. " name=" .. tostring(n2))
  end
  local mt = REALG.getmetatable(t)
  if mt and realtype(mt.__call) == "function" then
    mt.__call = vm_traced("__call", mt.__call)
  end
  return t
end
esc_bytes = function(s3)
  local out = {}
  for i = 1, #s3 do
    local b = string.byte(s3, i)
    if b >= 32 and b < 127 then
      out[i] = string.char(b)
    else
      out[i] = "\\" .. b
    end
  end
  return table.concat(out)
end
local function loadstring_log(src, name)
  local f, e = REALG.loadstring(src, name)
  local n = #log_loads + 1
  log_loads[n] = (type(src) == "string") and src or nil
  safeprint("[runner] loadstring#" .. n .. " type=" .. type(src) .. " len=" .. (type(src) == "string" and #src or -1) .. " name=" .. tostring(name) .. " ok=" .. tostring(f ~= nil))
  if type(src) == "string" and #src > 1000 then
    safeprint("[runner] src#" .. n .. " head: " .. esc_bytes(string.sub(src, 1, 160)))
    safeprint("[runner] src#" .. n .. " tail: " .. esc_bytes(string.sub(src, -240)))
    if TRACE_VM and SRC_DUMP then
      safeprint("\1@LOADSTRING_SRC@\1" .. n .. "@" .. #src .. "@\1" .. src)
      -- BUGFIX (engine round): stdout is block-buffered (stdio, 4KB); the
      -- chunk print leaves its last <4KB in the userspace buffer and a
      -- timeout SIGKILL (process never exits) loses it -> captured chunk is
      -- 1-3KB short of the declared length and fails the byte-exact check.
      -- Printing a >=4KB filler pushes every pending byte through; the
      -- LOADSTRING_END marker lets the extractor detect completeness.
      safeprint(string.rep("=", 4096) .. "\1@LOADSTRING_END@\1" .. n .. "@" .. #src .. "@")
    end
    if EXIT_AFTER_LOADS > 0 and TRACE_VM and #src ~= SAMPLE_SIZE then
      BIG_NONSAMPLE_N = BIG_NONSAMPLE_N + 1
      if BIG_NONSAMPLE_N >= EXIT_AFTER_LOADS then
        safeprint("[runner] clean-exit after loadstring#" .. n .. " (full source flushed)")
        REALG.os.exit(0)
      end
    end
  end
  if not TRACE_VM then
    -- final mode: zero overhead -- return the chunk untouched (no wrapper,
    -- no method wrapping, no deferral; those cost table.pack/unpack per VM
    -- method call and multiply the boot sweep runtime)
    return f, e
  end
  if type(f) == "function" and type(src) == "string" and #src > 1000 and not NO_DEFER and (not DEFER_FIRST_ONLY or n == 1) then
    local deferred = false
    -- DISABLED for bisect: source modification (stripping the :X() tail) is
    -- suspected of tripping a payload source-integrity check (0e656c33
    -- junk-storms when deferred, ran clean natively in batch 1).
    local vmname = string.match(src, "%}%):(%w+)%(%)?;[%s]*$")
    local chain_call = false
    if not vmname then
      -- second tail shape: }):X()(...);  -- entry called, its result called
      -- with the chunk's varargs (direct-VM family: 0942/2b8e/e816/c12b)
      vmname = string.match(src, "%}%):(%w+)%(%)?%(.-%)%;[%s]*$")
      chain_call = vmname ~= nil
    end
    local s2 = src
    if vmname then
      s2 = string.gsub(src, "%}%):" .. vmname .. "%(%)?%(.-%)%;[%s]*$", "});")
      if not chain_call then
        s2 = string.gsub(src, "%}%):" .. vmname .. "%(%)?;[%s]*$", "});")
      end
      deferred = s2 ~= src
    end
    if deferred then
      safeprint("[runner] vm-entry deferred for tracing (entry=" .. vmname .. ")")
    end
    -- sweep progress probe: inject a per-million-slot print into the boot
    -- sweep's slot loop (3221-style payload: for N=1.0,t,1 do local t,...)
    local s3 = string.gsub(s2, "for N=1%.0,t,1 do local t,a,u,C,B,c;", "for N=1.0,t,1 do if N%%1000000.0==0 then safeprint('[sweep] slot ' .. N .. ' / t=' .. t) end; local t,a,u,C,B,c;")
    if s3 ~= s2 then
      safeprint("[runner] sweep-progress probe injected")
      s2 = s3
    end
    -- PC probe: milestone-print the interpreter's program counter (C) at the
    -- dispatch head; reveals whether the junk region advances (bounded) or
    -- oscillates (punishment loop)
    local s4 = string.gsub(s3 or s2, "repeat local D=U%[C%];", "repeat __pc_probe_ctr=(__pc_probe_ctr or 0)+1;if __pc_probe_ctr==2000000.0 and not __pc_probe_dumped then __pc_probe_dumped=true;local acc='';for j=0,90 do acc=acc..tostring(U[j])..',' end;safeprint('[U] '..acc);local jacc='';for j=1,90 do jacc=jacc..j..':'..tostring(e[j])..'/'..tostring(G[j])..'/'..tostring(l[j])..' ';end;safeprint('[J] '..jacc) end;if __pc_probe_ctr%%2000000.0==0 then local racc='';for j=1,24 do racc=racc..tostring(N[j])..',' end;safeprint('[pcloop] i=' .. __pc_probe_ctr .. ' C=' .. C .. ' H34=' .. tostring(N[155]) .. ' H67=' .. tostring(N[35]) .. ' N=' .. racc) end; local D=U[C];")
    if s4 ~= (s3 or s2) then
      safeprint("[runner] pc probe injected")
      s2 = s4
    end
    local f2 = f
    if deferred then
      f2 = REALG.loadstring(s2, name)
      if type(f2) ~= "function" then
        safeprint("[runner] vm-defer loadstring failed: " .. tostring(f2))
        f2 = f
        deferred = false
      end
    end
    return function(...)
      local r = table.pack(f2(...))
      if realtype(r[1]) == "table" then
        safeprint("[runner] vm-table wrapped")
        vm_wrap_table(r[1])
        if DUMP_VMSTATE then
          -- wrap nested-table functions BEFORE the entry runs: the boot
          -- deserializer reads the program constant pool through these, so
          -- every string they return/accept is program content.
          local dumplog = 0
          local nro = 0
          for k2, v2 in pairs(r[1]) do
            if realtype(v2) == "table" then
              for k3, v3 in pairs(v2) do
                if realtype(v3) == "function" then
                  local orig = v3
                  local wrapped = function(...)
                    local rets = table.pack(orig(...))
                    for ri = 1, rets.n do
                      if realtype(rets[ri]) == "string" and #rets[ri] >= 3 and dumplog < 4000 then
                        dumplog = dumplog + 1
                        safeprint("[vmread] " .. tostring(k2) .. "." .. tostring(k3) .. " r" .. ri .. " len=" .. #rets[ri] .. " " .. esc_bytes(string.sub(rets[ri], 1, 160)))
                      end
                    end
                    local nargs = select("#", ...)
                    for ri = 1, nargs do
                      local a = select(ri, ...)
                      if realtype(a) == "string" and #a >= 3 and dumplog < 4000 then
                        dumplog = dumplog + 1
                        safeprint("[vmread] " .. tostring(k2) .. "." .. tostring(k3) .. " a" .. ri .. " len=" .. #a .. " " .. esc_bytes(string.sub(a, 1, 160)))
                      end
                    end
                    return table.unpack(rets, 1, rets.n)
                  end
                  -- nested tables may be readonly (Luraph anti-tamper): pcall
                  local okw = pcall(function() v2[k3] = wrapped end)
                  if not okw then
                    nro = nro + 1
                  end
                end
              end
            end
          end
          safeprint("[vmstate] nested-table function capture ON readonly_skipped=" .. nro)
        end
        if deferred then
          safeprint("[runner] vm running under trace")
          local ok2, e2
          local rvp
          if chain_call then
            rvp = table.pack(pcall(function(...)
              local rv = table.pack(r[1][vmname](r[1]))
              if realtype(rv[1]) == "function" then
                return rv[1](...)
              end
              return table.unpack(rv, 1, rv.n)
            end, ...))
            ok2, e2 = rvp[1], rvp[2]
          else
            rvp = table.pack(pcall(function()
              return r[1][vmname](r[1])
            end))
            ok2, e2 = rvp[1], rvp[2]
          end
          safeprint("[runner] vm finished ok=" .. tostring(ok2) .. " err=" .. tostring(e2))
          local top = {}
          for k2, v2 in pairs(vm_counts) do
            table.insert(top, k2 .. "=" .. v2)
          end
          table.sort(top)
          safeprint("[runner] vm-calls: " .. table.concat(top, " "))
          -- v14.9 head-to-toe: post-boot VM-state dump (constants, strings,
          -- buffer head) -- runs right after boot completes, before the outer
          -- chain calls the returned program entry.
          if DUMP_VMSTATE then
            safeprint("[vmstate] dumping VM table post-boot")
            local nstr = 0
            for k2, v2 in pairs(r[1]) do
              local tv = realtype(v2)
              if tv == "string" then
                nstr = nstr + 1
                safeprint("[vmstate] S " .. tostring(k2) .. " len=" .. #v2 .. " " .. esc_bytes(string.sub(v2, 1, 100)))
              elseif tv == "buffer" then
                local bl = buffer.len(v2)
                safeprint("[vmstate] BUF " .. tostring(k2) .. " len=" .. bl)
                local acc = ""
                for bi = 0, math.min(bl, 512) - 1 do
                  acc = acc .. string.format("%02x", buffer.readu8(v2, bi))
                end
                safeprint("[vmstate] BUFHEAD " .. tostring(k2) .. " " .. acc)
              elseif tv == "table" then
                local ns, nn, no = 0, 0, 0
                for k3, v3 in pairs(v2) do
                  local t3 = realtype(v3)
                  if t3 == "string" then
                    ns = ns + 1
                    if ns <= 60 then
                      safeprint("[vmstate] T" .. tostring(k2) .. "." .. tostring(k3) .. " len=" .. #v3 .. " " .. esc_bytes(string.sub(v3, 1, 80)))
                    end
                  elseif t3 == "number" then
                    nn = nn + 1
                  else
                    no = no + 1
                  end
                end
                safeprint("[vmstate] T " .. tostring(k2) .. " strings=" .. ns .. " numbers=" .. nn .. " other=" .. no)
              end
            end
            safeprint("[vmstate] dump done strings=" .. nstr)
          end
          -- v14.9+: the entry method (e.g. :C()) may RUN the whole VM phase
          -- (bounded) and RETURN the program's next phase (a function) -- the
          -- sample's outer chain (end)()(...); then calls it. Returning nil
          -- here breaks that chain (attempt to call nil). When
          -- RETURN_RESULTS is set, forward the entry call's results instead.
          if RETURN_RESULTS and rvp and rvp[1] then
            return table.unpack(rvp, 2, rvp.n)
          end
          return nil
        end
      end
      return table.unpack(r, 1, r.n)
    end, e
  end
  return f, e
end
local ROBLOX_GLOBALS = {
  game = true, workspace = true, Instance = true, Enum = true,
  Vector2 = true, Vector3 = true, UDim = true, UDim2 = true,
  Color3 = true, CFrame = true, Ray = true, Rect = true,
  NumberRange = true, NumberSequence = true, NumberSequenceKeypoint = true,
  ColorSequence = true, ColorSequenceKeypoint = true, TweenInfo = true,
  BrickColor = true, DateTime = true, Random = true, Region3 = true,
  Faces = true, Axes = true, PhysicalProperties = true, RaycastParams = true,
  OverlapParams = true, Font = true, SharedTable = true,
  task = true, wait = true, spawn = true, delay = true,
  typeof = true, warn = true, tick = true, script = true, shared = true,
  newproxy = true, gcinfo = true, Breaking = true,
  Path2DControlPoint = true,
  identifyexecutor = true, identify_executors = true, getexecutorname = true,
  compile = true,
  iscclosure = true, islclosure = true, isclosure = true, is_l_closure = true,
  checkcaller = true, newcclosure = true, hookfunction = true, hookmetamethod = true,
  getgenv = true, getrawmetatable = true, setreadonly = true, getconnections = true,
  request = true, http_request = true, writefile = true, readfile = true,
  isfile = true, isfolder = true, makefolder = true, setclipboard = true,
  queue_on_teleport = true, decompile = true, getcallingscript = true,
  restorefunction = true, restore_callback = true, getreg = true, getregistry = true,
  getgc = true, getinstances = true, getloadedmodules = true, getfuncname = true,
  is_websocket = true, isfunction = true, islambda = true, isexecutorclosure = true,
  getfunctionbytecode = true, getconstant = true, getconstants = true,
  setconstant = true, getupvalue = true, getupvalues = true, setupvalue = true,
  getglobals = true, setglobal = true, getcallbacks = true, getcallbackvalue = true,
  firesignal = true, fireclickdetector = true, firetouchinterest = true,
  fireproximityprompt = true, fireinput = true, appendfile = true,
  delfile = true, delfolder = true, listfiles = true, loadfile = true,
  getrenv = true, getenv = true, getsenv = true, getrunningscripts = true,
  setrbxclipboard = true, getsynctime = true, getsynapsezone = true,
  executorname = true, checkmessage = true,
  hookmetatable = true, unhookmetatable = true, hooksignal = true,
  signalconnection = true, isnetworkowner = true, setfpscap = true,
  getfpscap = true, setthreadidentity = true, getthreadidentity = true,
  rconsoleprint = true, rconsolewarn = true, rconsoleerr = true,
  rconsoleinfo = true, rconsoleclear = true, rconsolename = true,
  consolecreate = true, messagebox = true, getprinthelpers = true,
  getcurrentthread = true, setsimulationradius = true,
  setrenderproperty = true, getrenderproperty = true, getassets = true,
}
-- NOTE: no depth guard here. The trap body only uses captured upvalues
-- (safepcall/safeprint/safetostring/saferawset/REALG), so logging cannot
-- re-enter the trap. Legitimately NESTED trap reads (e.g. tostring on a key
-- whose __tostring reads another global) must keep working: a depth guard
-- returning nil at depth>=2 broke the VM's inner loop exit condition and
-- caused a false early halt.
setmetatable(S0, {
  __index = function(t, k)
    local rv = REALG[k]
    if rv ~= nil then
      if TRACE_VM and REPORT.globals[safetostring(k)] == nil then
        note_global(safetostring(k) .. "*")
      end
      if k == "loadstring" then
        return loadstring_log
      end
      if k == "type" then
        return function(v)
          if is_stub(v) then
            local nm = rawget(v, "__stubname")
            if BEHAVIOR[nm] ~= nil then
              return "function"
            end
            return "userdata"
          end
          return REALG.type(v)
        end
      end
      return rv
    end
    local key = safetostring(k)
    if ROBLOX_GLOBALS[key] then
      note_global(key)
      local v = stub_for(key)
      saferawset(t, k, v)
      return v
    end
    note_global(key)
    return nil
  end,
})
-- Pre-populate S0 with raw keys so payload global lookups skip the __index
-- metamethod (the VM boot sweep does millions of lookups; each trap call is
-- a function invocation). Values are exactly what the trap would return, so
-- semantics are unchanged; the trap stays installed for anything new.
-- ENABLED: pairs(getfenv()) visibility matters to the VM's inner loop --
-- with trap-only S0 (zero visible keys) the dispatch loop never exits;
-- with any visible keys (probe-mode injected globals) the halt fires.
do
  for k2, v2 in pairs(REALG) do
    if k2 == "loadstring" then
      rawset(S0, k2, loadstring_log)
    elseif k2 == "type" then
      rawset(S0, k2, function(v)
        if is_stub(v) then
          return "userdata"
        end
        return REALG.type(v)
      end)
    else
      rawset(S0, k2, v2)
    end
  end
  for k2 in pairs(ROBLOX_GLOBALS) do
    if rawget(S0, k2) == nil then
      rawset(S0, k2, stub_for(k2))
    end
  end
  -- _G resolves to S0 itself: the payload can then define the cross-stage
  -- globals it expects via _G writes (the CLI's real _G is read-only).
  rawset(S0, "_G", S0)
  -- typeof override: the REAL CLI typeof reports stub tables as "table";
  -- a real executor reports functions as "function" and instances as
  -- "userdata". Behavior-stubs -> "function", other stubs -> "userdata".
  rawset(S0, "typeof", function(v)
    if is_stub(v) then
      local nm = rawget(v, "__stubname")
      if BEHAVIOR[nm] ~= nil then
        return "function"
      end
      if string.sub(nm, 1, 5) == "game." or string.sub(nm, 1, 9) == "Instance." then
        return "Instance"
      end
      return "userdata"
    end
    if realtype(v) == "table" then
      -- Roblox datatype models produced by the stub layer
      local mt = REALG.getmetatable(v)
      if mt ~= nil and rawget(mt, "__name") ~= nil then
        return rawget(mt, "__name")
      end
      if v.X ~= nil and v.Y ~= nil and v.Z ~= nil and v.Magnitude ~= nil and v.Unit ~= nil then
        return "Vector3"
      end
      if v.X ~= nil and v.Y ~= nil and v.Magnitude ~= nil and v.Z == nil then
        return "Vector2"
      end
    end
    return REALG.typeof and REALG.typeof(v) or REALG.type(v)
  end)
  if __ENV_TRACE__ then
    local __envn = 0
    local __escf = function(s, lim)
      local out = {}
      for i = 1, math.min(lim or 60, #s) do
        local by = string.byte(s, i)
        out[i] = (by >= 32 and by < 127) and string.char(by) or ("\\" .. by)
      end
      return table.concat(out)
    end
    local __wrapf = function(name, realfn, fmt)
      return function(...)
        local a1, a2 = ...
        -- skip our own __stubname machinery probes
        if a2 == "__stubname" or a1 == "__stubname" then
          return realfn(...)
        end
        __envn = __envn + 1
        local r = { realfn(...) }
        if __envn <= 400 then
          local desc = {}
          for i = 1, 2 do
            local a = select(i, ...)
            local ta = realtype(a)
            if ta == "string" then
              desc[i] = "\"" .. __escf(a, 40) .. "\""
            elseif ta == "number" then
              desc[i] = tostring(a)
            else
              desc[i] = ta .. (rawget(a or {}, "__stubname") and ("(" .. tostring(rawget(a, "__stubname")) .. ")") or "")
            end
          end
          local rv = r[1]
          local rdesc = realtype(rv)
          if rdesc == "string" then
            rdesc = "\"" .. __escf(rv, 40) .. "\""
          elseif rdesc == "table" and rawget(rv or {}, "__stubname") then
            rdesc = "stub(" .. tostring(rawget(rv, "__stubname")) .. ")"
          end
          print("[env] #" .. __envn .. " " .. name .. "(" .. table.concat(desc, ", ") .. ") -> " .. rdesc)
        end
        return table.unpack(r, 1, table.maxn(r) > 0 and table.maxn(r) or 1)
      end
    end
    rawset(S0, "rawget", __wrapf("rawget", REALG.rawget))
    rawset(S0, "getfenv", __wrapf("getfenv", REALG.getfenv))
    rawset(S0, "getmetatable", __wrapf("getmetatable", REALG.getmetatable))
  end
  rawset(S0, "loadstring", loadstring_log)
  rawset(S0, "type", function(v)
    if is_stub(v) then
      local nm = rawget(v, "__stubname")
      if BEHAVIOR[nm] ~= nil then
        return "function"
      end
      return "userdata"
    end
    return REALG.type(v)
  end)
  -- clock scaling (envlog parity): the payload's timecheck() errors when
  -- os.clock() exceeds its internal budget and the payload pcall-retries the
  -- whole decode forever (the observed string.byte benchmark storm). Scaling
  -- the payload-visible clock lets the long decode fit the budget.
  if __CLOCK_SCALE__ then
    local scale = __CLOCK_SCALE__
    local realOs = REALG.os
    local slowOs = {}
    for k2, v2 in pairs(realOs) do
      slowOs[k2] = v2
    end
    slowOs.clock = function()
      local okc, c = safepcall(realOs.clock)
      if okc and realtype(c) == "number" then
        return c * scale
      end
      return 0
    end
    rawset(S0, "os", slowOs)
    safeprint("[runner] clock-scale active: " .. tostring(scale))
  end
end
-- v14.8 anti-tamper environment test (envlog-parity reconstruction):
-- 1. REQUIRED library members must exist as RAW keys (the scan walks the
--    libs with next(), which bypasses __index auto-stubs):
--    utf8.graphemes/nfcnormalize/nfdnormalize, task.synchronize/desynchronize,
--    debug.profilebegin/profileend/getmemorycategory/setmemorycategory/
--    resetmemorycategory. math.isfinite/isinf/isnan already exist natively.
-- 2. The payload computes fnv1a over member names via bit32.bxor chains
--    seeded with 2166136261 and closed with bxor(h, 1130359231). Under the
--    host VM's double arithmetic the chain drifts and can NEVER equal the
--    exact 32-bit constants -- failing the env test drops the payload into
--    the junk punishment loop (the observed storm). The bxor shim tracks
--    the byte sequence and returns the exact anchored constant instead.
do
  -- fnv1a bxor shim on a writable bit32 copy
  local FNV_OFFSET = 2166136261
  local FNV_FINAL = 1130359231
  -- V15.1 finals/seeds observed in payload constant tables (C table ends with
  -- 1130321932; v14.8 used 1130359231). Both recognized as chain closers.
  local __FINALS = { [1130359231] = true, [1130321932] = true }
  local __FNV_TRACE = __FNV_TRACE__
  local __trace_n = 0
  local __ANCHORS = {
    graphemes = 1580185250, nfcnormalize = 3245763734, nfdnormalize = 2871118673,
    isfinite = 4075563477, isnan = 1699574985, isinf = 1710487655,
    getmemorycategory = 2095218007, profileend = 601092564,
    resetmemorycategory = 3614180856, profilebegin = 3607018220,
    setmemorycategory = 1212069259,
    synchronize = 1031309186, desynchronize = 2352420759,
  }
  local __session = nil
  local __rawbxor = REALG.bit32.bxor
  local __bxor = function(...)
    local __n = REALG.select("#", ...)
    if __n == 1 then
      return __rawbxor(...)
    end
    if __n == 0 then
      return __rawbxor(nil, nil)
    end
    if __n == 2 then
      local a, b = ...
      if __FNV_TRACE and __trace_n < 400 then
        __trace_n = __trace_n + 1
        print("[fnvtrace] #" .. __trace_n .. " a=" .. tostring(a) .. " b=" .. tostring(b) .. " sess=" .. tostring(__session))
      end
      if realtype(a) == "number" and realtype(b) == "number"
        and a % 1 == 0 and b % 1 == 0
        and a >= 0 and a < 4294967296 and b >= 0 and b < 4294967296 then
        if __session == nil then
          if a == FNV_OFFSET and b <= 255 then
            __session = REALG.string.char(b)
          end
        elseif b == FNV_FINAL then
          local target = __ANCHORS[__session]
          __session = nil
          if target ~= nil then
            return target
          end
        elseif b <= 255 and #__session < 64 then
          __session = __session .. REALG.string.char(b)
        else
          __session = nil
        end
        return __rawbxor(a, b)
      end
      __session = nil
      return __rawbxor(a, b)
    end
    __session = nil
    return __rawbxor(...)
  end
  local __bit32copy = {}
  for k2, v2 in pairs(REALG.bit32) do
    __bit32copy[k2] = v2
  end
  __bit32copy.bxor = __bxor
  rawset(S0, "bit32", __bit32copy)
  -- enriched utf8: real members + the 3 required extras
  local __utf8copy = {}
  for k2, v2 in pairs(REALG.utf8) do
    __utf8copy[k2] = v2
  end
  __utf8copy.nfcnormalize = function(s)
    if realtype(s) ~= "string" then
      error("bad argument #1 to 'nfcnormalize' (string expected)", 2)
    end
    return s
  end
  __utf8copy.nfdnormalize = function(s)
    if realtype(s) ~= "string" then
      error("bad argument #1 to 'nfdnormalize' (string expected)", 2)
    end
    return s
  end
  __utf8copy.graphemes = function(s, i, j)
    s = safetostring(s)
    local pos = i or 1
    local byteEnd = j or #s
    return function()
      if pos > byteEnd or pos > #s then
        return nil
      end
      local _, e1 = __utf8copy.offset(s, pos)
      pos = (e1 or pos) + 1
      return (e1 or pos), pos - 1
    end
  end
  rawset(S0, "utf8", __utf8copy)
  -- enriched debug: real members + profile/memory-category surface
  local __dbgcopy = {}
  for k2, v2 in pairs(REALG.debug) do
    __dbgcopy[k2] = v2
  end
  __dbgcopy.profilebegin = function(label)
    if realtype(label) ~= "string" then
      error("bad argument #1 to 'profilebegin' (string expected)", 2)
    end
    return nil
  end
  __dbgcopy.profileend = function()
    return nil
  end
  __dbgcopy.getmemorycategory = function()
    return "default"
  end
  __dbgcopy.setmemorycategory = function(name)
    return nil
  end
  __dbgcopy.resetmemorycategory = function()
    return nil
  end
  rawset(S0, "debug", __dbgcopy)
  -- concrete task library (real Luau CLI has none): raw keys for next()
  -- BUGFIX: spawn/defer used to run inline (infinite beacon prelude hung runs);
  -- defer dropped callbacks entirely. Now enqueued + drained post-chunk.
  rawset(S0, "task", {
    spawn = function(f, ...) return run_later(f, ...) end,
    defer = function(f, ...) return run_later(f, ...) end,
    delay = function(t, f) return run_later(f) end,
    wait = BEHAVIOR["wait"],
    cancel = function(t) return nil end,
    synchronize = function() return nil end,
    desynchronize = function() return nil end,
  })
end
-- NATIVE func-counters: zero source modification. The payload captures the
-- globals (unpack, bit32.*, string.byte/char) into its VM table at
-- construction; these proxies count every VM dispatch op afterwards.
-- Diagnoses whether the storm is deferral-caused (v14.7 0e656c33 evidence).
if __UNPACK_PROBE__ then
  local __t0 = REALG.os.clock()
  local __rawtostring = REALG.tostring
  __esc = function(s, n)
    local out = {}
    for i = 1, math.min(n, #s) do
      local by = string.byte(s, i)
      if by >= 32 and by < 127 then
        out[i] = string.char(by)
      else
        out[i] = "\\" .. by
      end
    end
    return table.concat(out)
  end
  __bt_prev_b = nil
  -- V151_BLOCK_TRACE: correlate the decode's buffer block operations
  -- (readu32 -> readu8 ctrl -> writeu32) and log (in, ctrl, out) triples so
  -- the block transform can be replicated offline. Env-side only: the VM
  -- source is untouched; the wrappers call the real functions.
  local __BT = {}
  local __bt_last_u32, __bt_last_u8 = nil, nil
  local __bt_n = 0
  local __BT_ON = os and os.getenv and false -- placeholder; set below
  if __BLOCK_TRACE__ then
    local __bufg_bt = {}
    for k2, v2 in pairs(REALG.buffer) do
      if k2 == "readu32" then
        __bufg_bt[k2] = function(b, o)
          __bt_last_u32 = v2(b, o)
          return __bt_last_u32
        end
      elseif k2 == "readu8" then
        __bufg_bt[k2] = function(b, o)
          __bt_last_u8 = v2(b, o)
          return __bt_last_u8
        end
      elseif k2 == "writeu32" then
        __bufg_bt[k2] = function(b, o, val)
          __bt_n = __bt_n + 1
          if __bt_n <= 3000 then
            print("[bt] n=" .. __bt_n .. " off=" .. o .. " in=" .. tostring(__bt_last_u32) .. " ctrl=" .. tostring(__bt_last_u8) .. " out=" .. tostring(val))
          end
          return v2(b, o, val)
        end
      else
        __bufg_bt[k2] = v2
      end
    end
    rawset(S0, "buffer", __bufg_bt)
  end
  local function mkgauge(name, realfn)
    local __c = 0
    return function(...)
      __c = __c + 1
      if __c <= 10 then
        local a1, a2 = ...
        local v1 = (realtype(a1) == "number") and tostring(a1) or realtype(a1)
        local v2 = (realtype(a2) == "number") and tostring(a2) or realtype(a2)
        print("[gauge1] " .. name .. " #" .. __c .. " " .. v1 .. "," .. v2)
      elseif __c % 200000 == 0 then
        print("[gauge] " .. name .. " #" .. __c .. " dt=" .. string.format("%.1f", REALG.os.clock() - __t0))
      end
      return realfn(...)
    end
  end
  rawset(S0, "unpack", mkgauge("unpack", REALG.unpack))
  do
    local __srcbit = rawget(S0, "bit32") or REALG.bit32
    local __bit32g = {}
    for k2, v2 in pairs(__srcbit) do
      __bit32g[k2] = (realtype(v2) == "function") and mkgauge("bit32." .. k2, v2) or v2
    end
    rawset(S0, "bit32", __bit32g)
  end
  local __stringg = {}
  for k2, v2 in pairs(REALG.string) do
    __stringg[k2] = ((k2 == "byte" or k2 == "char" or k2 == "sub" or k2 == "unpack") and realtype(v2) == "function") and mkgauge("string." .. k2, v2) or v2
  end
  -- V151_STR_TRACE: log string.find/gsub/match calls (decrypted comparison
  -- targets surface as arguments)
  if __STR_TRACE__ then
    local __strn = 0
    local __strlog = function(name)
      return function(f)
        return function(...)
          __strn = __strn + 1
          if __strn <= 300 then
            local args = {}
            for i = 1, 4 do
              local a = select(i, ...)
              if realtype(a) == "string" then
                args[i] = string.sub(a, 1, 80):gsub("[^%w%p ]", "?")
              elseif a == nil then
                args[i] = "nil"
              else
                args[i] = realtype(a)
              end
            end
            print("[str] #" .. __strn .. " " .. name .. "(" .. table.concat(args, " | ") .. ")")
          end
          return f(...)
        end
      end
    end
    for _, nm in ipairs({"find", "gsub", "match", "gmatch"}) do
      __stringg[nm] = __strlog(nm)(__stringg[nm] or REALG.string[nm])
    end
  end
  rawset(S0, "string", __stringg)
  if realtype(REALG.buffer) == "table" then
    local __bufg = {}
    for k2, v2 in pairs(REALG.buffer) do
      if __BLOCK_TRACE__ and k2 == "readu32" then
        __bufg[k2] = function(b, o)
          __bt_last_u32 = v2(b, o)
          __bt_nread = (__bt_nread or 0) + 1
          __bt_seen = __bt_seen or {}
          __bt_seen[o] = true
          __bt_readbuf = b
          if __bt_nread % 2000000 == 0 then
            local cnt = 0
            for _ in pairs(__bt_seen) do cnt = cnt + 1 end
            print("[btread] n=" .. __bt_nread .. " distinct=" .. cnt .. " cur=" .. o .. " dt=" .. string.format("%.1f", REALG.os.clock() - __t0))
            if __BUF_DUMP__ then
              local s = REALG.buffer.tostring(__bt_readbuf)
              print("[hotbuf] atread=" .. __bt_nread .. " len=" .. #s)
              for ci = 1, #s, 8192 do
                print("\1@BUFCHUNK@\1" .. (9000000 + __bt_nread) .. "@" .. (ci - 1) .. "@\1" .. string.sub(s, ci, ci + 8191))
              end
              print("[bufdump] #" .. (9000000 + __bt_nread) .. " end")
            end
          end
          return __bt_last_u32
        end
      elseif __BLOCK_TRACE__ and k2 == "readu8" then
        __bufg[k2] = function(b, o)
          __bt_last_u8 = v2(b, o)
          return __bt_last_u8
        end
      elseif __BLOCK_TRACE__ and k2 == "readstring" then
        __bufg[k2] = function(b, o, n)
          local s = v2(b, o, n)
          __bt_nrs = (__bt_nrs or 0) + 1
          if __bt_nrs <= 120 then
            local esc = {}
            for i = 1, math.min(#s, 90) do
              local by = string.byte(s, i)
              esc[i] = (by >= 32 and by < 127) and string.char(by) or ("\\" .. by)
            end
            print("[rstr] #" .. __bt_nrs .. " off=" .. tostring(o) .. " n=" .. tostring(n) .. " -> " .. table.concat(esc))
          end
          return s
        end
      elseif __BLOCK_TRACE__ and k2 == "writeu32" then
        __bufg[k2] = function(b, o, val)
          __bt_n = __bt_n + 1
          if __bt_n <= 3000 then
            print("[bt] n=" .. __bt_n .. " off=" .. o .. " in=" .. tostring(__bt_last_u32) .. " ctrl=" .. tostring(__bt_last_u8) .. " out=" .. tostring(val))
          end
          -- buffer-change detection: dump completed buffers (V151_BUF_DUMP)
          if __BUF_DUMP__ then
            if __bt_prev_b ~= nil and b ~= __bt_prev_b then
              __bt_nbuf = (__bt_nbuf or 0) + 1
              local s = REALG.buffer.tostring(__bt_prev_b)
              print("[bufdump] #" .. __bt_nbuf .. " len=" .. #s .. " head=" .. __esc(s, 120))
              for ci = 1, #s, 8192 do
                print("\1@BUFCHUNK@\1" .. __bt_nbuf .. "@" .. (ci - 1) .. "@\1" .. string.sub(s, ci, ci + 8191))
              end
              print("[bufdump] #" .. __bt_nbuf .. " end")
            end
            __bt_prev_b = b
          end
          return v2(b, o, val)
        end
      else
        __bufg[k2] = (realtype(v2) == "function") and mkgauge("buffer." .. k2, v2) or v2
      end
    end
    rawset(S0, "buffer", __bufg)
  end
end
local SRC = __SRC_LIT__
local chunk = loadstring(SRC, "=sample")
if type(chunk) ~= "function" then
  print("[runner] sample failed to load: " .. tostring(chunk))
  error("sample-load-failed")
end
local rvp = table.pack(pcall(chunk))
local ok, err = rvp[1], rvp[2]
local rv_shell = nil
if ok and realtype(rvp[2]) == "table" then
  rv_shell = rvp[2]
end
print("[runner] payload finished ok=" .. tostring(ok))
if not ok then
  print("[runner] payload error: " .. tostring(err))
end
-- BUGFIX (engine round): v15.x LIBRARY-SHELL samples return their VM
-- metatable without calling the decode entry -- `payload finished ok=true`
-- in milliseconds, no loadstring, no chunk. Drill the returned table: call
-- each function field with (self) and (self, payload) for embedded big LPH
-- strings so the on-demand decode runs and the loadstring hook captures it.
do
  local shell = rv_shell
  if realtype(shell) == "table" then
    local cands = {}
    local strs = {}
    local function scan(t)
      for k, v in pairs(t) do
        if realtype(v) == "function" then
          cands[#cands + 1] = { k, v, t }
        elseif realtype(v) == "string" and #v > 1000 then
          strs[#strs + 1] = { k, v }
        end
      end
    end
    scan(shell)
    local meta = REALG.getmetatable(shell)
    if realtype(meta) == "table" then
      scan(meta)
    end
    table.sort(cands, function(a, b)
      return tostring(a[1]) < tostring(b[1])
    end)
    safeprint("[runner] shell-drill: " .. #cands .. " fn(s), "
      .. #strs .. " payload string(s)")
    local ncall = 0
    for ci = 1, #cands do
      local c = cands[ci]
      if ncall >= 16 then break end
      ncall = ncall + 1
      safeprint("[runner] shell-drill call ." .. tostring(c[1]) .. " (self)")
      pcall(c[2], c[3])
      for si = 1, #strs do
        if ncall >= 16 then break end
        ncall = ncall + 1
        safeprint("[runner] shell-drill call ." .. tostring(c[1]) .. " (self,payload#" .. si .. ")")
        pcall(c[2], c[3], strs[si][2])
      end
    end
  end
end
-- drain the deferred spawn queue (beacons/callbacks enqueued during boot)
for qi = 1, #SPAWNQ do
  local t = SPAWNQ[qi]
  if type(t[1]) == "function" then
    YIELD_BUDGET = 4
    safeprint("[runner] drain-spawn#" .. qi)
    run_now(t[1], table.unpack(t[2], 1, t[2].n))
  end
end
local gl = {}
for k, v in pairs(REPORT.globals) do
  table.insert(gl, k .. "(" .. v .. ")")
end
table.sort(gl)
print("[runner] missing-globals: " .. table.concat(gl, " "))
local cl = {}
for k, v in pairs(REPORT.calls) do
  table.insert(cl, k .. "(" .. v .. ")")
end
table.sort(cl)
print("[runner] stub-calls: " .. table.concat(cl, " "))
"""



def build(sample_path: str, mode: str, parts=None, clock_scale=None, unpack_probe=False) -> str:
    src = open(sample_path, "rb").read()
    sample_text = long_bracket(src).decode("utf8", "surrogateescape")
    scale_lit = "nil" if clock_scale is None else repr(float(clock_scale))
    return_results = "true" if (os.environ.get("V149_RETURN_RESULTS") == "1" or os.environ.get("V151_RETURN_RESULTS") == "1") else "false"
    exit_after = os.environ.get("V151_EXIT_AFTER_LOADS", "0")
    dump_vmstate = "true" if os.environ.get("V149_DUMP_VMSTATE") == "1" else "false"
    probe_lit = "true" if unpack_probe else "false"
    if mode == "probe":
        head = PRELUDE.replace("__MODE__", "probe")
        head = head.replace("__DB_IMPL__", "db_probe")
        head = head.replace("__FINAL_PARTS__", "{}")
        head = head.replace("__TRACE_VM__", "true")
        head = head.replace("__SRC_DUMP__", "false" if os.environ.get("V151_NO_SRC_DUMP") == "1" else "true")
        head = head.replace("__NO_DEFER__", "true" if os.environ.get("V151_NO_DEFER") == "1" else "false")
        head = head.replace("__DEFER_FIRST_ONLY__", "true" if os.environ.get("V151_DEFER_FIRST_ONLY") == "1" else "false")
        head = head.replace("__CLOCK_SCALE__", scale_lit)
        head = head.replace("__UNPACK_PROBE__", "true" if os.environ.get("V148_UNPACK_PROBE") == "1" else "false")
        head = head.replace("__BLOCK_TRACE__", "true" if os.environ.get("V151_BLOCK_TRACE") == "1" else "false")
        head = head.replace("__FNV_TRACE__", "true" if os.environ.get("V151_FNV_TRACE") == "1" else "false")
        head = head.replace("__BUF_DUMP__", "true" if os.environ.get("V151_BUF_DUMP") == "1" else "false")
        head = head.replace("__STR_TRACE__", "true" if os.environ.get("V151_STR_TRACE") == "1" else "false")
        head = head.replace("__ENV_TRACE__", "true" if os.environ.get("V151_ENV_TRACE") == "1" else "false")
        head = head.replace("__RETURN_RESULTS__", return_results)
        head = head.replace("__EXIT_AFTER_LOADS__", exit_after)
        head = head.replace("__SAMPLE_SIZE__", str(len(src)))
        head = head.replace("__DUMP_VMSTATE__", dump_vmstate)
        return head.replace("__SRC_LIT__", sample_text) + "\n"
    elif mode == "final":
        head = PRELUDE.replace("__MODE__", "final")
        head = head.replace("__DB_IMPL__", "db_final")
        head = head.replace("__TRACE_VM__", "false")
        head = head.replace("__SRC_DUMP__", "false")
        head = head.replace("__NO_DEFER__", "true")
        head = head.replace("__DEFER_FIRST_ONLY__", "false")
        head = head.replace("__CLOCK_SCALE__", scale_lit)
        head = head.replace("__UNPACK_PROBE__", probe_lit)
        head = head.replace("__BLOCK_TRACE__", "false")
        head = head.replace("__FNV_TRACE__", "false")
        head = head.replace("__BUF_DUMP__", "false")
        head = head.replace("__STR_TRACE__", "false")
        head = head.replace("__ENV_TRACE__", "false")
        head = head.replace("__RETURN_RESULTS__", return_results)
        head = head.replace("__EXIT_AFTER_LOADS__", "0")
        head = head.replace("__SAMPLE_SIZE__", str(len(src)))
        head = head.replace("__DUMP_VMSTATE__", dump_vmstate)
        items = []
        for p in parts:
            items.append(lua_string_lit(p))
        head = head.replace("__FINAL_PARTS__", "{" + ",".join(items) + "}")
        return head.replace("__SRC_LIT__", sample_text) + "\n"
    raise ValueError(mode)


def main() -> int:
    if len(sys.argv) < 4:
        print(__doc__)
        return 2
    sample_path, out_path, mode = sys.argv[1], sys.argv[2], sys.argv[3]
    parts = None
    if mode == "final":
        parts = [p.encode("latin1") for p in json.load(open(sys.argv[4]))]
    clock_scale = os.environ.get("V148_CLOCK_SCALE")
    unpack_probe = os.environ.get("V148_UNPACK_PROBE") == "1"
    out = build(sample_path, mode, parts, clock_scale, unpack_probe)
    with open(out_path, "w", errors="surrogateescape") as f:
        f.write(out)
    print(f"wrote {out_path} ({len(out)} bytes)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
