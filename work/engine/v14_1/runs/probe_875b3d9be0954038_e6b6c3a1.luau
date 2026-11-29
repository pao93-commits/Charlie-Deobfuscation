
-- v14.7 generic runner: S0-native env + __index auto-stub layer (probe)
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
local RETURN_RESULTS = true
local PROBE_N = 0
local TRACE_VM = true
local FINAL_PARTS = {}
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
BEHAVIOR["typeof"] = function(v)
  if is_stub(v) then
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
BEHAVIOR[".DecompressBuffer"] = db_probe
local log_loads = {}
local vm_counts = {}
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
local function esc_bytes(s3)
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
    if TRACE_VM then
      safeprint("\1@LOADSTRING_SRC@\1" .. n .. "@" .. #src .. "@\1" .. src)
      -- BUGFIX (engine round): stdout is block-buffered (stdio, 4KB); the
      -- chunk print leaves its last <4KB in the userspace buffer and a
      -- timeout SIGKILL (process never exits) loses it -> captured chunk is
      -- 1-3KB short of the declared length and fails the byte-exact check.
      -- Printing a >=4KB filler pushes every pending byte through; the
      -- LOADSTRING_END marker lets the extractor detect completeness.
      safeprint(string.rep("=", 4096) .. "\1@LOADSTRING_END@\1" .. n .. "@" .. #src .. "@")
    end
  end
  if not TRACE_VM then
    -- final mode: zero overhead -- return the chunk untouched (no wrapper,
    -- no method wrapping, no deferral; those cost table.pack/unpack per VM
    -- method call and multiply the boot sweep runtime)
    return f, e
  end
  if type(f) == "function" and type(src) == "string" and #src > 1000 then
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
  rawset(S0, "loadstring", loadstring_log)
  rawset(S0, "type", function(v)
    if is_stub(v) then
      return "userdata"
    end
    return REALG.type(v)
  end)
  -- clock scaling (envlog parity): the payload's timecheck() errors when
  -- os.clock() exceeds its internal budget and the payload pcall-retries the
  -- whole decode forever (the observed string.byte benchmark storm). Scaling
  -- the payload-visible clock lets the long decode fit the budget.
  if nil then
    local scale = nil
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
if false then
  local __t0 = REALG.os.clock()
  local function mkgauge(name, realfn)
    local __c = 0
    return function(...)
      __c = __c + 1
      if __c <= 10 then
        local a1, a2 = ...
        print("[gauge1] " .. name .. " #" .. __c .. " " .. realtype(a1) .. "," .. realtype(a2))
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
  rawset(S0, "string", __stringg)
  if realtype(REALG.buffer) == "table" then
    local __bufg = {}
    for k2, v2 in pairs(REALG.buffer) do
      __bufg[k2] = (realtype(v2) == "function") and mkgauge("buffer." .. k2, v2) or v2
    end
    rawset(S0, "buffer", __bufg)
  end
end
local SRC = [=[-- This file was generated using Luraph Obfuscator v14.1 [https://lura.ph/]

return(function(s,G,j,q,z,L,K,v,b,E,k,Q,V,f,R,d,O,N,t,i,P,n,g,y,Y,h,r,x,M,A,m,c,u,w)u=({});E=0X26;repeat if E>0B1__00110 then if E~=72 then if not not u[0Xb34]then E=(u[2868]);else E=0X48+j.p((j.V((j.Q((j.Q(w[0X2])))))),0X18);(u)[0XB34]=E;end;continue;else if not not u[0x3d03]then E=(u[15619]);else u[0x3e86]=-4294924751+j.f(((w[0B1__000]<=w[0B00111]and u[3817]or u[0X21__32])>w[0B1001]and w[0X9]or w[0X3])<u[0XEe9]and w[0X9]or w[0X1]);E=(-0X43B9b05a+j.a(j.f(w[0B1001]+w[0X3])+u[0XB__34],0X9));(u)[15619]=(E);end;continue;end;else if E>=38 then if not not u[0X213_2]then E=u[8498];else u[0XEe9]=0X41+j.Q((j.k(w[0x6]+w[0X7]-w[0B10],0x10)));E=-0X89da6A5+(j.p((j.k((j.C(w[0X3],w[0X8])),7)),0b1)-w[4]);u[8498]=E;end;else break;end;end;until false;local l,D,Z;E=0x3;repeat if not(E>=0X6)then l=(0b1);D=V.sub;if not u[1069]then E=-1060023961+j.V(w[0x4]+w[0B111]+E+u[3817],u[15619]);u[0X42d]=(E);else E=(u[0X42D]);end;else Z=({[h]=k,[0X7]=0B11,[0B000]=nil,[1]=0B111,[0X7]=nil,[9]=nil,[0B0]=9,[0X9]=m,[0X7]=k,[Y]=0B11,[5]=6,[0B11]=0b100,[0B0_]=0X5,[0X7]=n,[0x2]=nil,[1]=0x8,[0B10]=0B111});break;end;until false;local I=(9.007199254740992E15);h=nil;E=(0XD);while true do if E<13 then h=(j.d);break;else if not u[0x17A8]then E=-0X43+j.V((j.Q(j.C(w[4],w[0b1000],u[2868])+u[0XEe9])),u[2868]);u[6056]=E;else E=u[0x17_A8];end;end;end;local C;E=(0X51);repeat if E<=0b101011 then break;elseif E==0X7C then C=V.byte;if not u[0X00271A]then E=-473586390+(j.p(u[6056]-u[8498],u[1069])+w[2]-u[0x2132__]);u[10010]=E;else E=(u[10010]);end;continue;else if not u[0X16E7]then E=-0Xf0E2f0+j.p((j.V(w[0b1_10]+w[6]+w[0b10__1],u[0X002132])),u[0X17A_8]);u[5863]=E;else E=(u[0X16e7]);end;continue;end;until false;local function W(s,G,j)local q,L=77;while true do if q==0x4D then q=72;if not(j>G)then else return;end;L=(G-j+1);continue;else if q~=0X48 then else if L>=0B01000 then return s[j],s[j+0X1],s[j+0b10],s[j+0X3],s[j+z],s[j+0x5],s[j+0X6],s[j+0B111],W(s,G,j+0X8);elseif L>=0B111 then return s[j],s[j+1],s[j+0X2],s[j+0X3],s[j+z],s[j+0X5],s[j+0b110],W(s,G,j+7);elseif L>=0X6 then return s[j],s[j+0X1],s[j+0x2],s[j+0X3],s[j+0X4],s[j+0x5],W(s,G,j+N);elseif L>=5 then return s[j],s[j+0X01],s[j+0X2],s[j+0X3],s[j+4],W(s,G,j+0X5);else if L>=4 then return s[j],s[j+0x1],s[j+0X2],s[j+0X03],W(s,G,j+0X4);else if L>=0B11 then return s[j],s[j+0B1],s[j+0B10],W(s,G,j+0X3);else if not(L>=0B10)then return s[j],W(s,G,j+1);else return s[j],s[j+0X1],W(s,G,j+0X2);end;end;end;end;break;end;end;end;end;local z,N,B,a=0X1,{};Y=(nil);local e,F;E=(0x42);repeat if E==66 then B={};if not u[0X4bB1]then E=(14+((j.k(u[0X42_d],u[0X3d03])+u[16006]>=w[0B100]and w[6]or w[0X4])~=u[2868]and u[10010]or u[0X3e86]));u[0X4bB1]=(E);else E=u[0X4bb1];end;continue;elseif E==0b111001 then if not not u[0x515C]then E=(u[20828]);else E=0X44_+j.k((j.g(u[1069]-u[0X16e7]-u[0X4BB1_])),u[16006]);(u)[0X5_15C]=E;end;else if E==0X44 then a=function(s,G,j)local q=(0X7A);while true do if q==0B11110_10 then q=(0X11);s=(s or 0B1);elseif q==0X11 then G=(G or#j);q=(0X3c__);continue;elseif q==0x03C then if not(G-s+0x1>0X1F3d)then return A(j,s,G);else return W(j,G,s);end;break;end;end;end;if not u[15627]then u[28398]=-1059224758+j.V((j.k(u[1069]-u[0X17A8]<=w[0X04__]and u[16006]or w[0B1001],u[6056])),w[0x8],u[8498]);u[26997]=(-0X65+j.f((u[0X0B34]>=u[2868]and u[2868]or w[0B101_])-u[0X1_6e7]-E));E=(0X28dda6eA+((((w[0X004]<=u[0X17A8]and w[2]or u[20828])==u[2868]and w[0x7]or u[8498])<u[1069]and w[0B1001]or u[8498])-w[0B110]));(u)[15627]=E;else E=(u[0X3d0B]);end;elseif E~=83 then if E==0b10110 then e=(j.P);if not u[0X536F]then u[27138]=-4265564541+(j.f((j.a(u[0x515_c]~=u[0XEE9]and u[15619]or u[0X271A],u[27728])))-w[0B1]);E=(-2670206562+(j.F(u[15627]+u[16006]<=u[0X3E86_]and u[0x3d03]or u[20828],u[16006])<=u[0X3d03]and u[0X515c]or w[0B1_01]));(u)[0X536f]=E;else E=u[0X0536f];end;continue;elseif E==0B1111101 then if not u[0X2179]then(u)[0x5C8_4]=181+(j.p((j.Q(u[0X6C5_0])),u[15619])-u[0x16e_7]-u[6056]);E=-4294967233+j.V(j.V(w[0B1__])-w[1]-u[15619]);u[8569]=(E);else E=u[0X2179];end;continue;elseif E~=0B111000 then else F=nil;break;end;else Y=({});if not not u[0x6__c50]then E=(u[27728]);else E=(-908237994+(j.F(j.Q(w[0B10])+u[5863],u[1069])+w[0X8__]));u[0X6c50]=(E);end;continue;end;end;until false;E=(0b1011101__);while true do if E>0b11000 then if not u[0X3E13_]then(u)[11350]=(-8010620159+(w[0x5]+u[23684]+w[0B101]+u[0x16E7]+w[0X5]));(u)[30653]=0X4_e+j.Q((j.Q(w[0b11]-u[0XB34]+w[0X7])));E=(-3355443231+(j.k(u[0XB34]-u[2868]-u[19377],u[6056])+u[0X2179]));(u)[0X3e1_3]=(E);else E=(u[0X3e13]);end;continue;else break;end;end;for s=0,0XfF do Y[s]=h(s);end;local A=(function(s)s=O(s,"z",'!\x21\x21!\u{0021}');return O(s,"\46.\z..\u{002E}",y({},{__index=function(s,G)local j,q,z,L,K=C(G,1,0b101);local v=K-33+(L-33)*85+(z-0X21)*0X1c39+(q-0B100001)*614125+(j-0X21)*52200625;q=g('\u{03E}\073\u{0034}',v);(s)[G]=q;return q;end}));end)(D("LPH-PkkL_*!TnkDI[*s*!KecF>GZl##'/[@;oo'z!;MU?b5_MB!!!!`5]HfE!@,bfz!:W5n\"CGMIE?'=.Dfp(C9QabdASu[*Ec5i4ASuT4A8c%#+Du+>+EM[EE,Tc=+Dbt)A0>f2+Dbt)A92j5Bl7Q7+EV:.Eb/j$Eb-A=Dfm12Eb-A9DII!jAKZ)5+E_a:+A?ou@;om-F!)i(:e4qg:L@*u<^BDZ78kQVD.-ppD_<\"<F(KH1ATV@&@:F%a*!^M)DffE0AZc<3?*OA/s8O&H?XIY]FCB9\"@VfVY-2[`Bs8W-!*!BVUCigX$DKTf*ATGroz!:W8o#'+-rF(KHr\"onW'z*!]hXBl7HmGfp'e!6O?1j?^rhz!(fEq#@h[pDKK]@XoSM&z!3QJ*z!!'1Zz!!!!=\"_D^pDfQg!/jC<VB$1/Sz0L2daz!!!#%\"98E%z*!B_ZDIa^f+Kc\"Nz!!!uCFEqh:De?-Rz!!!!=\"Cl+REZ>0DBfI(9?XI5PA/kb[?Z9q-b5_MB!8n=K5g'--TX^11i'GNdzr1?4o$T][^A1K*53XlF%*!K\\VD/Wr)#\\J3s@ruF'DT`\"[z:d?!#b5_MB!!!#g5B-ZC#'+-rB4Z2.zi$@bV*!L1fFCT!e%0-A.z*:ssQ+<VdL+<VdL/M112$47mu+<VdL+<VdL+<VdL+<VdL+<VdL+<VdZ5U@g3.P*2)/hSb//g)8Z+<VdZ/hS\\+.PE1p,pklB/d`^D+<VdL+<VdL+<VdL+<VdL+<VdT.NfiV/2&Cr,palb5X7S\"-7(&g0/\"t3-n$Jg,:+QZ,:Frn.Olu#/g)8Z+<W3g0.8/\"$6UH6+<VdL+<VdL+<VdL+<VdL0.J(s,sX^\\5X7S\"5U@s(+>,&h5X7R]-71&d-9sg]5X7R],:G#m/hSb//hSb/.O@>F5U\\6-+=n`i$6UH6+<VdL+<VdL+<VdL+<W-e+>,!+5X7S\"5X6eA+=JNe+<VdV-mg9+5X7S\"-7(&i/1r%f+<VdL+<VdL+<VdZ/1N%m,q(6.5UIs'+=\\oL+<VdL+<VdL+<VdL+<VdL,:jrj5X7S\"5X6eA.OHPd/1)\\s/hAY#,pjs(5X6YE-9sg]5X7S\"5X7S\"5U.a0/hSb//hAY&5X7S\"5X7S\"-m1,g$6UH6+<VdL+<VdL+<VdL,9S*R5X7S\"5UnEP,p4fb,q^i!/1rJ,.P*5+.P*2'0.8;85X7S\"5X7S\"5X7R\\5X7S\"5X7S\"5U.m+5X7S\"5X6YK+=.@;+<VdL+<VdL+<VdL+>4i[-9sg]5X7S\"5U[pD,9SH_-7U?-5X7RZ0.&qL5X6tK,q^_p5X7S\"5X7R\\00hcL-nHJ`/1`>)/hS7h.O@>F5U.C$$6UH6+<VdL+<VdL+<r!O/g`hK5X7S\"5X7S\"5V+<3,sX^\\5X6PH+<VdL/1*VI,=\"L@.Ng>j5X7S\"5UJ$7,=\"LZ5VFHL5U@gD5X6YE0.\\Lu/0HSs$6UH6+<VdL+<W'c+<VdT5UIg),pklB5UJ-8+=oc&-pU$_5V+$#+<VdL+<Vmo5VFZ85UIU,5X7S\"5V+3+,sX^\\5X6_?+<VdL.R66a5X6YI,pb/d/d`^D+<VdL+<W<[+<rNj,=\"LZ-6jol0-`_I5VF6+5X7R]5X7R_/g)8Z+=nj)5U\\670.J(e,sX^F+<VdQ5X7S\"5X6V<+<VdL+<W't5UIm//hSb&-8#WJ+<VdL+<VdL0/\"tD5UJ$)+=JR%5U.g&+<W=&0-Deq-9sg]5U.U@5U@X$-n$B,-7U,k5X7S\"5X6YK+<s-:5U.U@5X6YB,sX^\\5X7R]/2&D$5VF>h+<VdL+<VdL,pb/j5U.C(-9sg],9SX)5X7R\\-9sg]-8-to+<W3g-n$_u/0H&f0.&qL5X7S\"5X7S\"/1Mtp/h\\M95U.a*5X7R_,:G/s/hS\\%,:Yr3$6UH6+<VdL+@%5*-70if-9sg]-7U,\\+<W<a5X7S\"5X7S\"5X7S\"5X7S\"-9sg@0.8,35X7S\"5X7S\"5UJ$)+=KK?5X7S\"5X7S\"5X6tR5X7S\"5U.m..LI:@+<VdL+<W!X/0uSb/g`%j+<Vd[5X7R_/g)8f-pU$_5X6YL-nd5,0-_kf0.&qL5X7S\"5X7S\"5X7S\"5U[`t/1*VI5X7S\"5X6YI+=KK?-7UZ6-nboM+<VdL+<VdZ,q:-)-m10.5X7R_+=]WA5X7S\"0-DA[+<W-[5X7S\"5X7R]/hB77+=n`g+>,!+5X7S\"5U.C(,:Xud0.\\>55X7Ra+<VdV5X6YL.OHVP+<VdL+<VdL+>+uo/gEVH5X7S\"5V+$#+=\\^'5UA$6-9sgC-nHJ`+<W3`,sWb'5X7S\"5X7S\"5U\\67/0H&g5X7S\"5X7S\"5UJ$)+<VdL+=09<5X6qS$6UH6+<VdL+@%D!/gWbJ5X7S\"5X6_?+<VdL+<W9Z+<W't5X7S\"5X7R_+<VdL+<VdZ.OZSi5X7S\"5X7S\"5X7S\"-7CDf+>,<\".R5:&+<W=&5U@O*0+&gE+<VdL+<VdL5Umm/-9sg]5X7R]/g)8Z+<VdL+<VdL+<W9i-9sg].P<&55X7S\"5X6YI+=nul/1r%f+<W9f.OZVl/gWbJ,9S9t.Nfib5X6V</0bKE+<VdL+<VdL+<VdR/0HT25X7S\"5Umm!+<VdL+<VdL+<VdL+<VdL+<W9]5X7S\"5X7S\".P<#45X7S\"-nIVK5X7S\"-6Oic-nZVb+<VdL/g`h0+=n`E+<VdL+<VdL+<VdL+<W<[.R66a5X6P:+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<Vsq-8$ho$6UH6+<VdL+<VdL+<VdT-m1,h5X7S\".NfiV+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdO5UJ*7,75P9+<VdL+<VdL+<VdL+>+un+=nj)5X6kC+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL-pT+3/0bKE+<VdL+<VdL+<VdL+<VdL+<rK]/gWbJ.NgB05VF6&+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+>5u,/hACX+<VdL+<VdL+<VdL+<VdL+<VdL/h\\=i,=!P-+=09\"/1`\"s+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<W=&5V+N@$6UH6+<VdL+<VdL+<VdL+<VdL+<VdV-m0WW5UA$*/g)Q-5X7S\",qgel+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<Vd[5X6kQ.LI:@+<VdL+<VdL+<VdL+<VdL+<VdL+<W<j+<Vsq-7g8h5X7S\"5X7S\"-m0p',qgkn+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL,=\"LF+=IR>+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<r?Y/g`hK,;()e5X7S\"-8$c55X7S\"5X7R\\/g)Vs/g)8Z+<VdL+<VdL+<VdL+<VdV/hSG\"/g`hK/0HSQ+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL5Umm/,sX^\\,qL/i0-Dl45X7S\"5X7S\"5V+N65X7S\"5U@O*-9sg].Nfs$-8$nt5Un<7+=09<-8$Dj$6UH6+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL0-DAe-9sg]5U@s(+<W-^-9sg]5UJ*+,=\"LZ5X6eA,=\"LZ,p4U$5Umm-/g)8Z00hcf5Umm)$6UH6+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<Woo/g)bk5X7S\"5X6YE/1r%f+<VdL+<VdL+<VdL+<VdL+<VdL/hAJ#,pklB5X7R]/hSOZ+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+=8Kh+<VdZ0-rkK5X7S\"5X7S\"5X7S\"5X7S\"5X7S\"5X7S\"5X7S\"5X7S\"-nZVj-jh(>+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL/0cet/g)8Z+<VdL/hS\\+/1`>'/1`D+/hS7h+<VdL+<VdL/2&4T$6UH6+<VdL+C/8)/IDh-+<VdL+<Vf0)?9a;z*!(%!\"DqRhBH.:b?Xn\"l@psI!!APPsAnc-nb5_MB!'mL55g'--J=M\\-j?XakFDl5BEbTE(*!^;#DffE0A]k&Rz3C\"PiFDl&>D.7's*!^+fFCo*%FrUZm?ZU@!*!^OrFCo*%FrU]uDfT]'F;tHk?Ysq%*!:8)@N5_^?Z^4-FE2)5B?L8T!!%P3a[!\"kz!!!#%(]XO9zb5_MB!!!!U5g'--!!!#WDa59HB5M(!@qZhb@X)g3b5_MB/\\Zr*6-B6.z!'m[hz!!!!=\"E\\p.AZc[Hz!!(1Bz!&-d`z!!\"lA*!UIqCh7*uY0m:Mz!#u,ZAU&;:$tj-nD.RftFCAWpA]k&Rz&4\"D=z!$FNH!DBR$z!!!#Bzz*!U+pF(KB6*!BVUCh4Rk@rHL-FE2]1#64`(zb5_MB0Gsk05o^)RE+<<mCs)eYzE'PBGB6/3)*!UJ+EbTE(*!L5%A6Ngi\"*.sl*!UP'E+*6l*!K\\VA8-3,\"CcXuA]k&R5RtfBks<Jm!!!!A^u[g$#&J?oBkDJ1z?mFu&*\"$M#@:XG$EbTE(XpN54#64`'ru;2a@:F%a*,m$@ATW'8DBO\"3FCo*%FspsFDI[d&Df-sU/hSRqEb0?8Ec*!GF!rXn/h%oSDIb:@F(KH1ATV@&@:F%a.!m(@+sh:S>p)9Q/hSb!I4QLf+CAJiDId='+?^i[ATVNqDK[EV/hSb*.3O$f.3KT6E+<<mCs)eYzE'_YIz!'idh#T*OAz!#u5QDf9H'@;ad=$=@.XATqj+A7^!*#%(_I@;Kc'z!!)N'm)K5/#tmNX:Jk%j1..n^!WY=_;?/fZ;?/6J!\":=W#QQseAfN9##RE*a#QQse+s8?8$iiBiD?paU$lCGo#RCLX!<`Bb!#>\\e!\"8ii!%J7(!!i]W!\"9,D\":P8m!\"Juh\"98EO!!i]W!\"9,D\":P8m!($f<!\"8ii!.G=s#RC](\"<7D&#Qt,[#QP,@\":Phk!!i]W!\"9,D\":Pto!!iQe!'9*I;tL=J#6b)-L<K]!49,]g0'EB;j9&H`!\"gpckQ:fI!!WES!!')'0D>ju!djtL4@5\"N!WY=_)?:3H&-OH_'EhDM!!$\"-!!!c7\"99nO\"9:Ff!!\"JK$j8$[&-+fm#0@BYnc[>A!%\\*M\"onY6bQ7c,!$VD*!$W*^dfKZ1!uM_Y!'C7%$pam:!>%NsMZWrA!%J7U!!!!]!#>Ps!.\"W-!'1rpWW<e649.tf#L`_W!'C6J(^JLk#QQse1&sE:U&b[\"+O^Al3Wp9\"3Xd,2490s6'Eo<VdfL[0(]ZYu:&m<d(]ZYu?47hk&-+fmC5W02\"I9&g491BBMZXe!iW0$A!\"&]W!!%oZ(^QE.!'C66\"9Sp]!<>.`#QQseJcQ9#*\"W*2&0)Af*!F^l+WMI%492ej(^2/j!'C7q!Rh)n,U<@P!7h/N3WpE&3X?u23XdP>490[9;(U/t!'C8$!LWsbL]QH;!'1f*!%nrc%KL9F6u\"KM!Bq9(I%gWgbQ.d8!NZ<$-l<jH8CRZp!I>#<,W[(+!BA^4Ad5gI/4sU&!QkG+!FTphDU&9=!PAHI!QG-o&=NVr7]lb!9ZR5;_u[.Eh>s2K1o^T9!TX:D!It4!!U]t$2O4AI/jR8S4HokEJcY'9KE7#4ecE,Y?5sI?!HbOHli@f\\!N#mT!I1C@AD.''QiXVrg]?Tc!WY=_WXSqj!3-L<!?KYje,]P3!#i3F9#(JW!<>4^15H#^!8%>)!@H:se,]P3!(,09%nP=R^]@B`!O)S)49,]g3nOHQ!'8m9^]E'g1]RLU49-].3ktdG!<>4^WX&Sc_uVgt3lh?;!Q5!q!!!!]!*[#9.KINj!'C6ja8nH@\"iLEA492)fbQ/7TmL0(X!<*_K!Cd%h\\,f&!!9aJ6!5&=4493M)^]>Ig!PAF5494LE^]?7l!!#+]\\cK/=5lf(/!'C84!RLlt!3cLR!\\+2W!Or1\\!4W'B!\\+2_!S@H'!5JX-!@e)f!Q5!W_uZA0!'C7=!Q5\")!9XBq!Cd%h@i<&_S,r[Q!.k6Y!Cd%hZiM2O!O)S)491NFdK_\"u!<<*=\"9=)U.KHON!'C7M!Sd`+!5JUH8\\bAB!T4#/!5np!!\\+2k!<>4^ElJ\\$bQ.\\D4935&_?Ea9^]=Et!(tH:.KI*^!$hQW!<>4^Q3%%K!7DGZ494LNJ-%2#]E&!p!2]h1!?/TOS,r[Q!1Erh)[$-@490*r4935#!'71^J,oX4!5\\d;,QOnH!'C7i!pfqZoE\"RbU]F'Z!VcZq494XJ!':#Yn,WMMJ-*dm!'C8@!WX;Bp]1@W!0S&k!>\"Z#fE&bg.KK5E!'C8T!qZL(n,`:b!'C79!sC(RoDnqS!6P?C3qr`#!'C84!e^S(!:U$U!D2b]n,WMO!<*$\")[$-X8WWt;!V-k\"!0dKa491Z[^]@Bl!O)U7!?L)!huSW9.KJN1j8gUc!T3tY3ktdS!<>4^q>l6M.KHONZiV]WYQ;68.KHgVG8[mk0Y@H:!5&=4490s9]E(J%!!#+]ncQN*7D&Z:!<>4^M?L]q)ScBD!WY=_iWHCd.KI6b!'C8H\"2Fsf!5nm<494(;p]2iE^]=Et!0RJJ&PrJ?!<>4^RKUD,)ScBD!WY=_q?$^[!7DCB!>#7*'`^>rRKM%@.KHsZ!'C8L\"I]p!!5&=4495'X!#l%@KE3P&X9&5\".KH[Rn,b'>ZiL.h!2]n3!?/TOS-$J-.KI6b!'C84\"Mb$V^]Br,^]=VO!PAI*!@e)b!Pe^S^]Br,]E(I6!Pe^9492Men,Y!=]E&!p!6PEE492f*!'C7u&&82q!8mn5!>!Z\\huNg?!;Zha$;^`8!<>1!!It1N,QPa`!'C7I$Bc)+!9=.`.KJB-!'C7Y\"l',MhuVa:!'C7m\"TUUI!T3tY#QX2l!'C7M\"TUUE!A\"45!3QKo'Fq2F!!#+]h?L7k%]f[2!'C88#66jd^'F^$!;[H23m[oW!<>4^ecec&!7V#L494(=lN%m9!AO!D.KI6b^]>@h!Ls5(!AjcVLBAF0!Ls5(!=ZaE]E&!p!2]t%!AFMT!MBKD!3cL\"!\\+2W!<>4^Sd(\\d.KHON!'C79#,hSQ!4W%0494XMjpFob]E&!p!1j5l/-#[-\"],3+!<>4^Jd28]!7V$a\"9?XH!#l%@!'C8(#/C6h!6bJ>[0/,_bQ.])bQ06p3m[n<!'C7m\"ooSF!!#+]jotfHX9\"gl!$hQG!<>4^nchc;!3?2$3j8VnZiNGmb5o`h,HLnG!'8%!J,oWq!5nm<4916BVu]0aLBJ/gS,iVW!@n-M!!iRp!M0Ds!0dKa3LBgI!'6VN+94M([KhTh.KGP2!'C8(#66fX!>GMpU]H8PTE-kL!/(A&!2KVq491BH!'6>F/-%d4U'Hti%]f[2!'C7i\"99AD!!#+]iWktT.KHON\\cP\\.X8r;`!1!i)!@e)N!NZ<\"U(F7(!'C7E#QQoa!@.Y-!.kIV3ii@P!<>4^M?p-]1]RLU494dS!'C8H$g[pE!5&=4492)]!'C80#66\"L]E&!p!1jH/%`AAJ!'C8@&R7o;!PAHU\"],33!<>4^apS1g\"99Dk!/(AH7t^pB$330gp'T4[,HLnGX9'jO]E&!p!9+9k!C6_/!<>4^c3V&`)S?*@!k\\OS\\,j)?!'C79$*XI\\!5JWF!Cd%h!'C80#daV%!!'A,*O#RK!<>4^g'Gb$.KI*^!'C8X#QQp@!RLiI*rsdk!'C7m#ll%Ie,]P3!5]$B3nOJW!<>4^NX5\\HfE'>\"!'C7e#lm$A!QY9A491fV!'8U1Mu`o@!3-?!.KHON!'7=b$iiBiJdMK=a8s3[!'8=)YQ;fG1]RLU3m7WC!<>4^V@!;F!7V#L3n+1h!<>4^U'Uf\\e,d>cciGs'!!#(0!K7$Z3nOJS!<>4^SdMh*5lf(/_?D0c!<C=E1]RLU3m[oG!<>4^mKka*!5nm<493Y5!'8m9bQ.]+!9+:b3m[o;!<>4^M@.9'.KI*^]E&q`!Ls2k492r\"!'C7u&u5UZ!8%>)!E/b0e,]P3!9+=c3n+0i!'C80$33->!RLiI494(Be,_B+!!#+]^'Xj&!9+06$n21h!NZ>P!5&?F!?/TOS,r[Q!.kUZ3eRNa!<=AFKE2*.!/(@Z0`[\"1!'C7=$XGIeMu`nbO9)/b\"<B2sPQA8p.KGh:r8S\"_S,iWT$W$hn!<>4^iYDMV!6PHF3lD%]!'81%QiR1JbQ53S!'8I-^]=Et!7D7f!D*RD!>#j]!<<*^!2^.:!AhLlZN:+h!3-D<&]=\\M!'8%!TE,$Ra8s'WQi\\`;bQ.]+!58g@492)e!'6bRJ,oX4!:gKt,QOJ<!'C8D$hOHL!5&=4491BMK)lk*!Ls5,!?JfR]E&!p!5]/W!?/TOS-\"<D)8H9C!WY=_WXQ*5.KIBf_uUdp!Ls5$!AY2d!'C8X$a]pi&-)\\m!4iTC!E-c:X8r;`!6u\"[!?JBFYQ4_d!4!#`!\\+2c!Pe^S^]Br,!'C7M$iiBi\\cVX..KI*^!$hQW!<>4^RMPrbg]>n*!'C8D$igP5huU\\*\"9@'T!'8a5/-%d4h@'re+<Z:=)'gmm.KCjs493Y:!'(kr&1RZ\"'Ij)**\"Nl/(b,M*!'C8$%9t@_?k>n;?iW:hXptF]!!iQe!4i[H.KC\"[4925gE%1j40eiZU!'C8@%NHqu+94M(rXL>+!#tu$!6,L\".KCRk495'`'Ij)*!'C7i%S/&L6i]5<!)+jB9Md2=:]NTXQ4ILU!,Q<u!,qp#!1FB/8Mi7h.KDF.9K_J?6n/1%!'C8T%W!TpF:_#cF9\"E'\\d]&t!#,Dq!/:p_3Fi*i492Mp*\"Nl/!'C8,%0-Y6MuiJ^\"9=)U&4mi]!'C84%00'Qo)^m$!&+sU0JGU=!&O[<!/:t00`Z_)!'5c6/-%_e!E]=2!/LXU493)*&4o,P!'C8D%3,lq+<W-6*#pF.+<1n/+=&E:)ur)$h@1#f:f%-S!1j^#.KEFM.KEQN3EuOa491r^?n).i&4pPK!'C8X%0S-\\$iiBiZ45Fe&-2\\4!'C7a!k\\OP]E+N(!'C7E&Zc$`!5&=4493M7Vu[F)!NZ;%4944LKE<V'VuZl\\!:gZu!@e)N!<>4^c4Bt:X9\"gl!$hQG!<>4^Je88gX8r_03j\\oMMukI/\\,cRl!;6s(*rqr7+Y`te!UKh:!2'>m3MZZU!'C8L&-+ba!I+T*U]Htd^]>nbVuZl\\!0.Ud9;DTe!<>4^iXZ;p]E&GH##G<$!<>4^NY.?S.KI6b!'C7m&?#U?U]IOt!'C8D&G,uQ!3?2$494(Gp]2iEVuZl\\!9t)F!\\+2K!<>4^Z4QL+.KHCJ!'C84&-u:C!=Srh]E(+p493A4!'71^4GX%g!3cJ(495?k!'C79([_PX!5&=4491rg_@e9t]E&!p!3QZ68\\bAF!NHna!5nm<492r+O9l0]%Yk1M!?/?RJHD>D.KJB-huP1_!Pe`-\"ZD8@huNg?!6u1<!D1oEg]7C;!4EI>492AoM?49h!<<*^!87It!>!6PciF,/!<*Q1)[$-m0`],m!'/+$!0dL6!6bHD495'e'eo^8!<>4^g(Au=.KIZn!'C79'$pY5!0@62!C6_/!VugAbQ.\\D494pbPQ;el!DEJU!1jf'3_YnA!'C7E&tAtcq$ru*!'9$=_uTj#!4!4;3og=s!T3uS!!!!]!59'G492A`oE$KB^]CqG7K<Gd!@e)^!PAFO]E+N(!'C84'\"e5c\\,j)?!'C8D'!q[*!6YD3(F-!^!42b`!!'A,*O#RK!<>4^h@bJB&-/j<!'C80\"TUU)!JgaV%04HMa8lfV_uTj#!3-\\D&^17U!'C7i'?C2D!!!!]!2:,,3lh>p!<>4^MA-=,_u[p[!'C7M'*();!B^?CciKL7!'C7u'*(,p_?Bp\"_uTi<494@S!'8U1\\,cRjfE'%o!'C7=':8hN!71`H491NX\\,d+F_uTj!a8r4?!'C8P'=.a5_u[XS!'C8H'>OVZ>f6XC493qG!'8=)^]=Et!6u7F!\\+2s!<>11!It1^&]atQ!'C8X&cau:!Pe^94953kj8felNWT8D!6u>[3kPJU!'7mr=9(G`[M0-M]E&E@492Mu_?Ea9]E&!p!59-I3lD'/!<>4^VA'\"m!.k8o.KHON!'C8X'Z:#!^]D4O!'C88'SHQ<!4W%0490sJ9I^%\\!<>4^iY7=R.KINjbQ1!0b5nUK,K'T_quS>JYQ97V.KHgV!'C80'EARBX8r;`!:CQ*!E$W5mfL!\"*P_]k!Jgh-!5nm<493M<!#l%@!'C7u'EC1U!MBGn491rUS,l6D!MBGn49355U]Dg8!MBGn491fbO9$g2U]CHX!3-d0!E5WlTE,$T!4!>u!@e)F!<>4^\\eX3.:]S]?!'C7I(>JpV!4)b-494(MhuQ+DZNJ\\X1(XH8!D$2>!<>4^L)'bMbQ0g+3m[mq!'8U15bJ3/!8%;P493eE!#l%@!'C8H(\"`OQ!\"6RC.KJ6)'NN?X$iiBiaq`n>:]SiC!'C8($H)uq!5&?F!?/TOS,r[Q!:C+t8\\bAF!Or.@>f6XC4935%oDpEA]E&!p!5]KO491f^]E&q`!Ls2k493)23?X=_oEYF9\"98Ea!3-,$3hueH!MBHM!!!!]!9t=\"3hQL5!'C84(;'Yt!2KVq494pfU]EXD$_RM#4953_T[*ir!71`H3n+23!<=b%!<<*\\_uYAh!'C7E(B?PtZ3C:S!5nm<491BXdL6Ve!<<*^!0S'_!!RYA!E)HtT?I?:49/gj49/gn.KC\"k4Ve;'4907!/-#ZL,In#S#QQIo!!#&\"'GsUG!!#+]/d+`O(]ZYu*Y]M($iiBi7M%$L(]ZYu+q+PM!sATd!'Y9ARf`or49,]g.KBkc;Jla?490+%<r`4#49/C^49/+b)@-TO8IQ.1490[C:]M%,49.8F!!'(D!WY=_V?$ZZ!2]bs/-#Ya5lf(/!'C6n#YrPD&-+fm.MO3@&/5Am!>#5n!&>*0&CU[\\49/+j\"V_LJ49/\\)\"V_Xb>0?p\\!'C6N'I\"7?!WY=_*Y9\"s\":S&K!>Gf7b5iF[49.DB/ee9c49,__!@\\!_!'C7Q!Rh?$O:&/s&.90d!'C7I!>Hjp\"9:OaEY'6*&-+fmH3d9h!>#ed&CU[\\490s6Al&IA!'C5k'L;_W!rsqf!\";p/!/^eR!\"8ii!#>h?\"<L$:=e3b<!'C6j!'C6jfaJ@p!T!n].KCFg3Zo+:49-9\"3[=h.49-QF7K<Dg49-i>.KCS.<WEO./-#Z\":]MI8490O1.KC_67K<Dg49.8>3YVi:-ia5I<=fQA.KC:g.KCFg4907)$31&+.KC\"[49.tR3Znt649.PF49,iu!#AKu;.F0MBkqQ]DfKhk9iYD#4@XI%aNXbd491ZJ<%7kb!'C7a!XoSF\";!$_$iiBiJcl'7/._eD!:Bq#<?M8A=9'1+.KCFg*rm!K.KC._492ek3%=n:$kEUH!'C7)9I^#V!'C7]!=TJE\"9:OaiW;Lt!#tt\\!#,Dq!7h5T.KC\"g%gW^H4907).KBkW494XM4=U=>5UlaF!'C88!DFsC'EC02$iiBiOouUO!\"8ii!9sVc0`V=V4925]!'1r&&4QX\"!'C8T!<>.t$kPuA)ur)$g''#u/._eD!$VD(,S0r<!/:RU3ZJ\\23ZntN7K<EV.KCFg492)X$kEUT.5:f281FTN!'(_n!'C7Q!<>/7&-+fm[KT>S!#,Do(^pC**\"W*2+:nN6,S0r<!58LK7K<E\"%hKET490s6!'1r*!'C8$!@.gk+;dQJ!!#+]<YQ&M(]Z)e!!#%s$iiBiJcu-8-kHA@!#dO@!\"8ii!29Vs3Znt63[>7:3[bO>3\\1gB4953Z-n53*!'C8<!t5\\G\"9:OaWWOLr!\"8ii!)<M'!%\\+20G\"4H!:g6m3[bOJ<?M8A=9'1+.KCFg*rm!O.KC._4916B'Li'&!'C8T\"WSul$k*XP\"9:OaOp*Bn!!!!]!:Bjr%gW:<494pR:auGr!'C7i!<>/'&-+fmiWMq)!#,Dq!3u_9%gW:h.KBkc%gW:<493A&!'2eF!'C7i!tZIq&.hbc&-+fm^'\"iT#Qthk!\"98H#Qt,i!0.'[3ZJ\\2491fR1b&J6$kEUH!'C6B!'(;b!%IsW!'C6j!'1r*!'2)2!'C8,!Y?%k,S1V#-ic@0g&r*#&/YC0!3-2&3]IZN495?a-mg2b!'C7U![L;J&5XhV-n%Ut-ic@0`WH3%1_;>t!!!![1_9XL!7CuM3ZJ\\2495'W&4mQQ!'C8(\"<]/o$iiBi^&pq]!$D8(!58IB%gW:<491fQ'L;`n!<=SL'EC5q\"p@p[!!$\"A!!$+$(dohR)uq&\\'MKtV'EC02$ii=.&-+fmc3\"&-+:oAZ!!\"!)!#GVt!0.*h%gW:H.KBkW49,j&%hKET49.hN3]mr^<AX[U<?M8A=9'1+.KCFg*rm!K.KC._491fO!'C7I!J^n@rsGk3&-*,#4ru+5\"$Jk.-UC,+bQ7c,!5\\a:4935!!'C7u!?<:'dfL(\\&-)\\t\"98]W!!E9a!1j3B.KC;&\"V_XN490s6\"Btj+!'C6>#V#fW$n;5_!'C6^'L;_W!<>4^M?+8<!\"],m!($ZC\"98]W!\"8ii!(nLd!\"]ho!#-h2!#P\\u!4i1J.KC;*.KCFg49,j\"1(XEc4925Z'G1HJ!'C7e!>I!`(`5FR^B+Bt!.\"W*$ig8i!+$ct!!iQe!1!Wk.KC\"k.KC._4907%.KBSO49/7n',VD`49-Q..KBSO49-u6/-#[R#T1tl*shoK+X<&l!WY=_-3-..-EI\\EOpm`a!%\\*M!'C6.#S.=T$qUR1!'C6*!%nZ[#Zh!+!'(Gf!'C6:!%Is[\":knP\"=aB_!'C5s\"oo3%\"!#D`b5i/V>f?_d,g??;(/eT4bQ7c,!7ClJ493e1(b,M:'N6P6!'C6R'M9o-!'C6&//g&f(e>Jp!'C5g'Ij)6!'2e>!'2qb/4KU>!'C5s!'C79\"#)&Q/-%d4=r]!l0JFLu/0HDB0E=3863'%\\/-%d44odVX#QQsep&YL>'EA+o#S[8$!-S?)!1!X>.KC.s4oPKg!'C7E!>$^\\'GN^M!tYGp!;6En49/hI.KC._3Z&8*#QPju!X&K;\"A&k)\"=aB[!'C7e!<bt&$j\\<_&-+fmiW0H;!#-,1L&hhc494XI!%IsS!'C7Y!<cI(!!#+]aoN&1!!!!]!58I63YVi\"494(9!'C6rr!O1Z%b_#>\"!\\cc'Ij(s!'C8\\!<>.t#QQ=S)uqGg+;?RB!#R0c(]ZYu^&fE,!#tu$!3uYO.KC:g.KCFg492A_+><d$!'C80!ZWO((]ZT2(]ZYuScTU)(`368!6,'[.KCG.*>fUn491ZK,XDFR!<>4^nc9F9!29Pq)[$-@/-#YM)[$-@494dN!'1B&!'C7I!<>.d'EC5qQ2q7-!#,Dq!;6ID%NGHK494LF-lO?j,S)\"'!'C7i!sC(R,QKq,XoeYR!$E7Q+<UYH!1F!08L,P]491BD4=U=^!'C7q\"\"4[&/-%d4g&`fT!#-,1Q2qNs490[;!!&G2!WY=_8cUjS!!kjjMZWrA!($fS!6YBC8H]\"n49,Qc,QIrI49-].\"p>23\"onc+\"pbX)c3F@M!!#+]&eI>/b5l&s#QP8e!!!!]!'3t3!!E9a!$2,&!)`eJ!!*!!6A5f/$5=!N\"C;QD!!#+];?Hn.1lDAg-pV2Z6OjYE-UsiT!WY=_\\c`!q!4i:5,QJY]49,uo494pT&1RYs!'C5g&1RZ*!'C6.!$hOi!'C8P!rsSH,QKq,2?5i>H4VP+,QKq,/c[-s/-%d48cUsRM?=D>!%\\+4!()PF.0(1b49/,)>)NJ&<[e\"k&1RZ2!$hOq!'C7%!'C6^!'C7m\"=.0/!t8Kb!#tu$!<**H.KC^o492Mb*&8'*!'C8<!<>//\"9^1S/-%d4U&dP7!&+rr,QIg,!6tTF3[b+N.KD\"N*@qa9:<NYl&60tU!*B4D-n53B!'C7I!V-=A!!iQe!<*!I\"Xk&b491BB+=[@6!'C79!>m9d)ur#B\"<8lk,U=BU&0*/\"-ic@0ec>b5!$5#JXU0Oh!'34f!'3@n!'C7I!rtAI/-$al2ul!!0E=38g&j#Y!&ss>4>[%#!0RB`3]o(r3^=qj*rn8#492A`0Id&^!'34J!'3@R!'C8<\"#)2)2ul&@_?2JA!&ss>4<+>^5Tg%K!&uY^!&ss>4<OVd!9OA;.KDF.493Y/0Id&^!'C7a!WX;B2ul&@ecIBP!%]ZA//S@L!1j8m*rn8#494pR/1LWR0HDhQ!'C7e\"#)2)2ul&@L&s28MZY(%493(s!$;2#!'C7U!WY8D$ii=R)ur)$Jcc!64=C1j5VrI'!4i74/iWh2*rn8#493Y.!'3@^!$;2#!'C8X!dZ9q$iiBi3WL]2!\":=W&-+a*\"9^1S(^sCU$iiBig&qBb!\"8ii!<*'/7K<Dg491NI!%IsS!'1Mk\"=aB_!'C7e\":.Hs!!#+]_?:!C!!!!]!29T%.KBkW493e4\"=aBc!'C7M\"9:Io\"9:Oaaoq8<.0'nZ49-,s494LE&1RZ\"!$hOa!'C8@\";E<c)!1iJ!#,Dq!9OCq.KCjs,QK4m4916B!'C6f&HDgSblRl-!5\\j=4935$SI\\A`$&Soe/-#Zo9*bq+491NGbQ1!0Y6+be!9+*Z!^Qg=\"9:Oaq?$9i5lee(!'C6V:dG)N!<>4^ao_W;KEID>!'C84\"iLKk!!!\"$!!E9Z\"9A2t5leq,quK(`K)u$8!1Es#5lf(/'L;`R!>n*&P61eI!6tYU!C6^@\"2\"Y#!*]Fc!2]r_5lgKY5X>Ah!'C7m\"mc7GliCJ_!C6_/!rtF`._#RH!(4C$5l`84493(sZiWMnir]9D!3QBV!C6]A!)/1LlN3\"G5lf@8!'C8<\"T/<e!8dm/\"$lqa!rtF`3WMiUhZEj@!.kDo1N:M=F?onJ!'C8@\"TV6/!cPjU5ld5P_u`4)`rjBa5lb!1!^Qh\\\"4.*8!,L'c5l^ue494@B-p[jf\"\"Z_<[fQOl!1F$]5lcfF!)-(u!rtF`18Fq:!4r73491NH!)*eo!'C6b!).nEUB?/N5le@p!'C7Y!ru$9!L!Na49-;0!^Qh$!rtF`dK*`A!07-\\491*=^]Qk&Rf`XQ!()bL5ldY\\!'C8P!ZXK+NroAE!1!eU!^Qga!ru#b!XA]f!;6Kp9\\9Eq!Sd`B!364[!^QfN!'C7]\"dB*T!65*?494XMX9(Zf:B3KW_?Bp5TE4K^!'C7=!r)g_!3ZD'492YfVu]0aA#o\\s!36/$492Me!).bF!'C7q\",I\"E!8dg9!^QfJ!'C8T\"9;+(pB#sL9*bq+492)YHo$/.!e:;;!070]492)V!)-AH!WY=_^&^&V!2BSq492qq,XDF.!WY=_nc@)<5l_SJ!C6]a!'C7=#4qs_!<3'\"4916@S,tL:!\\^2J5lcB79V_^p!'C6*A3g3b!WYo-LB;9X!+u:*E!HA*!6,$n5lf44!'C80!ru\"'#7NBs0*\"*7'!MC&!7M%W!C6^d!<>4^C&gpef)l\"8!-S?F!!!0W!!E9^#QOiu$jQbp!9s]G\"$lp>!<>4^`WD5&5lde`PQ=&MqZ-[Z!1j?&1CT$>lN'Wa$iiBiZ3()#O91aM!)/UYT)o!T!7h4Q\"$lqI!<>ft!sc%41U$tJ\"1/.r!5AR8491BB+@-\"b!WY=_g&m]C5laEF!C6_W!<>4^Jck'85leLukQ4$Mf)k:?5leM!!'C8,\"TV4a.f_[3rW*!mYQ>'6!].%^LB.B;!1ErX!^Qh$!<>4^mK3G_L][m<\"#G`8cN=/0!7h9t5le@r!'C7Q\".00V!$e!95lee)TE@I[cN0gD5lgoeVuo<cLB7H<!.kAZ5ldMZ!'C7i!WYpH!NuU\\!C6_;!T3uE!#O\\s5lgc`kQ*sL2ZQP<!=&Te!.k6e!C6^X!Q5\")!3ZG(4925[EW?4P$4mW5blRl-!:g-j494pQU^%G%\"R?CS%hq,7.KDF6.KDR249.8>.KDj:49-]2<C?gL.f]Q/%hq,+49/[f%0/Kj49/Cb<BpNa=9(<C9`P;%.KD^6%0/Wn49-E&.KD^649.RZ\":cg[!'C88!<=&A!!#+]M?3o\\6i[3h!'C6D!58I>.KD^6%0/X!.KDj:4907%.KDR2490[-/-#Yu5lcfF!'C7Q!A$M:_ZDMX!6YBC492A^?6^iu!%It.!'C7i!<<Q/2ul&@`W8%0'Kc@X!3Q>..KDR2493Y-!\"Aoj%T!-f!'C7U!WX/B!!#+]h?3g.!!iQe!9sRb%0-Y64953Y\"@3%2!<>4^iW0HR!6YDK![@gJ(dS.[!rtF`RK<IL'EA+q!.k7p5lf(/g&`K9!$\"9)_ZBg#!0RBh.KDR2%0/Kj492Mc!'C5kM?47j!!#+]q?,RW,8^C\\)[$-@493A&(dS/F!<=SL)upEJ*$@NIb5hT*!4i6#!tH.J!'C7q!WWZ00E=38l2gr8!&O[<!9sXh<A4CQ=9'`P.KD\"\".KD.&%0/'^.KD:*492)X!\"AoZ!%It&!'C7u!sC(R-ic@0\\cW(81]RMX!%]N/'J'A:!%7gs!%\\+4!0.-].KD\"\"494(;\"B@,U!*B4L\"=aC&!'C80!rseN0E=38iW9)h!%\\+4!9+(\\.KD.&494pR\"B@8Y!*B4P-k@\"C!'C88!WX/B!!FbO\"9:OaScf$&!!iQe!1!`j<=Aj-('\"I;.KBkW491BE#V#f[!'C79\":-IW49.JDXon_6!'Cre4?U=Y.0)I14916>#V#g6!\"AofV?B]q2ul&@dKBP4!2]l!.KDF.%0/?f493Y0Q2qI4!!#+]AeG(E%#<%.!'C5o!'C5o!'C5of`N5o%%@;$<r`4#49-9&>6\"X'/-#YP!!3W=cHH=i49/[f49/\\);&kJr!%o5k!'C7i!Ydp#b5i#;!/gpZ49-Q*492ekMZY+B)ur)$/c\\!6p&Q\"-*/an!49-_2!]I@c'EC5qg&V19!\"&]e'F4\\$!)=@s!6YB_5leY$&2Fds!'C6n!%IsO!'C7M!>&*>7g'hD&-OH_'EC02#TQ,1k5lbl!##>p!3uV*.KB_S492A^\"=aBg!'C7m!=V6ob5hT*!29Jo%0-M2490s6\"=aB_!'C6N!\"Ao6!'C7E!>I:#!!#+]M?*]<*!dZQ!:L\",7K<E*+rJK((`*/h!'C80!BN,s!u(_t!;Z_S!tl.bJc\\aK*#MNmb5hT*!9sTC\"!JX(!'C75!knmS)3bO0/fXj,2N%YK!'C6Jp&QTB)ur)$1)qJXdfKM3!0RC';]HY7![/Zt+<;R5!'C7U![(D])ur)$WWE/Q)up[J%ibR3!/^gX492Mc!%\\*M$31)4M9H#$49-E&49-FW%1(,e`<60'!$2+?!\"8iW!\"],s$k*7G!!!!]!\"o8_!!!3'!Yj/cLWff\".KBSO49,ik/-#YQ.KB_W:B1@p49,]g49,H[#\"5^\"UC@;*!1_77!'C6*754cb!'C6N&4QX\"%5@hs))2+.=YTmr!'C5c!*K:%!)*O!!sCC__ZKm4#d4=91C1Gl!'1Ys'L;_W!>n*&rrN0_!\"M.H!$hP*-mSd%!%;ka!%7h0!+l3n!(m5:!%7h0!*T@`-mSdT!+*VO<?W%V/-#YX!!%i!!WY=_%KJTk%KJTk%KKW3!!#+]('l;g!!lO(!!\"PM!:BnG\\c\\N4\"98N*#R[r_!WY=_`W6'%!6,$>/-#YM493A%P7'O+\"d8rm.KC:c491fN+@-\"r!rtF`^&\\3d'EA\\1!;cft49.DZ*>B1f49-]><<O!A.KC._49/Ob3ZJDJ5lc63492A^'N#S1!rtF`H2ouC&0*t9_Z9a\"!/:Lk;&CAl*>B1f492ej(e+K*!'C6:#V#fk!'2).!'C6&'Li'&!'C6Z\"=aBW$pam:!<>4^.KDLL\"9:OaU&cB&!<3*#490C=7K<E*;&H25!'C8,!=1.T(]ZYu7MnSp!!#+]AcO:\\\"9:OaNWBt;'GLO0!#>k@\"[b1L=[8G\"!WY=_7K>ON7Uci=!!#+]*rZ<QSH>/[$n;6\"!%oAo!#l%@&1RYk!$hOU!%\\*M$6p)^#V#fk*%1de!*B48(dS/F!<>4^/d)L]!!#\"f!\"^OY!\":@X!!\"JK&-OH_'EC5q1(6_o+<WfS\"9:Oa(((Oj]3OSno?';9,:')2Dp^eH+]QRFhr6l7a/.bm9B\\TRC$D<QB&5ab9bU\\-'^%^)c6sVQe(6g*d$pQ8`9':+-oVkl`6'S`_2Xj^=eMQqRbZ=IK#53'p\\=s2b5_MB!!\"-Z^`3[C;kf!<pP-4?b5_MB!!#-\\^rl]Xz!5QbXz!+*Iaz!2+&AXu64Ys8W-!ru;DZ#&58WpVK<?I46->TRGLLTc=3k(p^m!z!$Gpi*!K;S)AmM<z!&EEHb5_MB!!!!m^`3F#M&Z]X76G!+Y4;Pls8W-!s2tBB!!!#:ZbX`azJ5*i5*!MH*a>*/,z!8qS,b5_MB!!!!j^rl]XzDSXEqzi,$1K$0iTb_=4c4j?h#i!!!!a1#>1=z!%Q8Z*!NT/k$/qMz!!#a/*!As/kVLB^zK@rN5z!2d(fb5_MB!!%OI^oiFks8W-!s8U7B!+=LLs6i7sz!'jr-*\"mV$)ZEGkE!%iBdhN<^)-ct%b5_MB!!'fJ^rl]Xz'YqllzJ7$)3\"h4d,50(hHz^eqnM1&h4Qs8W-!b5_MB!!!!o^rl]X!!!#7?,4V`z!!!#Bz!$G[bb5_MB!._T:5d%9hs8W-!s8U7Bz!)gTP&Ar9Ld\")#-i*r9=pd@;Y&KCtgBqn6kY.su9s8W-!s/m:?s8W-!s8U7BzJ5!c%zJGma.b5_MB!!!!^^`3Rqr#j/KP(To%rr<#us8W,Bz!'k24*!cPe2spgZc:&]XUL\\$&2;ZBsz!.[>Mb5_MB!!!!)^`3`9\"[M\"a6S!U0Go3^Drr<#us8W*=\"_)W2[e^sM>AX;`.K`lL!#u/Es3TRd*\"R*P&R\\Fn:9$E6MPq67(WudY!!!\"sZbX`az!+Naez!'k>8b5_MB!!\"-R^om_;s8W-!s8U7Bz+Ci41z49?iqb5_MB!!\"-N^rl]X!!!!aDSR4o[e%*N\"I`1(.E_\\k!!!#7?bdWdEs;bb:l\\nck5YJ]s8W-!Y.=T4s8W-!s/rF&s8W-!s8U7Bz?t[7p#eDQAKMIk?Dp&+\\zn@oqJoFSU3#Po[gz!.\\aub5_MB!!!!X^rl]X!!!\"L;8C?TzJ7l[@zJ/R%Ub5_MB!!\"-W^rl]X!!%NNhE]6az!,KBnz!!\"pmb5_MB!!(qd^t$I.!!)Q6!WY=_jotfJ!9OIc49,kEK)u&j!#RL3o)\\mu+S:6j+>Y.d!WWNPY^cm&1F28f-p[jR!\\?V;B-]qH!$jXa!@0'Z!7Lul7K<E23$:^6=plI*!_XLU(c*.a!fmFJT)fo3\"rJ<[49/Q`!s&r5&2P$`!ODekk5l>/1DGlPk5df>!>GM<&/5,M!<D6d!'C8D\"op1S!;cpV\\c]PQ!'C79!JH(,!>keR1E8=R#pAkl#9YfF0)u;(Y^cm&1F/.c-p[j\"![KT&!$jNLMZP\"X!!\"-$+HHOG>)*2&%ndlb(c*03!F%d\\!?;(D(`WN<!6P=qK)u&b!\"^q#GI%<7k5l>/1DF'N!C*1W'EA@(!>GZ%\"G[$Yg&V2.\"9:OamK%un!W`i4&2P$$!P8@sT)fYh!^D;='G*&7b5pc-57\\I?!C)2<'G*&79D8KPT)fW+\"qVIO5Qi1m\"A]$-\"/#cjkQ)n.494dQ!'C7]!ec1-!>keR1E<.j!!se?Jd3DS+HHRL5l_iP5lfX?!!t3\\J-@J[/COVR5l`u'5le(i3'dO?/2@b:+>OK.+?(Fp!Vujo!$D7J+M=l^+>Y-)!!sp`Y6H7.,f9[+1]RN=\"\"=3m!!sd\\Y6H+*+EIMh,eU;b,Vp^`!['<\"!$F6DT)p-=K)m)*9,o&k1E7&.#pAkl#9YfFlN$tl,kQZn,Vp_+![p>7mf=[j!!\"E5!(.ku!!\"-$+L_Cp>/L@`T)hS)+;cmSLB4jb5G%rr!!X8[!'C8<\",):.!>)UB&2P$8!P8@s%huVV5D'\"O&2P$0!QtO/T)fW+#5eZ>\">^2,!<b1]Rf]qt4Qm\"7!<>4^M?JTb!Wa,<(c*/D!WWNLoR[;j1E\\%j5leq++>a&u+=GnF+<WWdrrO<HIj!nU9,o&k1E;SZUB3ZP!?;(D(`WN<!5\\klK*#p%!\"^q#P68Dt57\\G>1DHScP64%A!>GM<&/5O=oDt9Z!'C8@\"9:Oajog?i!Wa,<(c*-^!!sdPJ-@&O+R9(S5leq,-p[h<+@Z>2!!spTJ-@2S,a/9X5lgc_,W#K$,TS!M!!spTJ-@2S,a/9X5lc6W1]RM$*?ZII3$@5^+Bi\\+k5n9r+;cmSZN@0/5G%rr!!X8[!'C8$\"b_L0!>#5B1DJ^JZN3;R!Yi6I57\\I?!C)2<'G*&7Wrhkn5G%rj!:^($'Egl*!8mkd`!*\">!'C8P\"b_L0!>#5B1DK9Zk5mjY'^#N^K)u_u1DK]fmfG_G!>GM<&/<%a1T1IU!'C7I\"opacRKeFt!W`i4&2P\":])b,,'G*&7RfO<iT)fW+\"qVIK,iAk0!'C7m\"opac^'97C!W`i4&2P#Q\"1&\"mk5l>/1DG`Lk5mjY'G*&7=,R/FT)fW+\"qVIK9Q[05!\"K!\\!<>4^l3;oo!Wa,<(c*.=!!se?Jd3DS+SPo?!A2n),TnoD!$F6D1E]k:+Qif!*$?(S*2`jJ5G%rr!!X8[!'C7Q#D@^2!>#5B1DBr'!C)2<'G*&7^B1_B5N`(^])b-K!Yc2%'Oq50T)fW+1(Y.]!EfC&GQ7`T\"qL\\6",0X5));E=(0X64);repeat if E==0X064 then if not u[0X55f8]then u[8439]=(2670206798+(j.Q((j.S(w[0B101])))-w[5]-u[0X6eEe]));u[0X9ea]=(0X73+((j.V(u[8569],u[27138])+u[15619]<=u[27138]and w[0B1000]or w[0B111])>=E and u[6056]or u[0x77bD]));E=(-285212557+j.a(j.k(u[2868]<=u[0X17A__8]and u[0X536F]or u[19377],u[26997])<=u[0X6975_]and u[27138]or u[0X515C],u[0x6c50]));(u)[22008]=(E);else E=(u[0X55__F8]);end;continue;else if E~=0X73 then else break;end;end;until false;local O;h=nil;local g,W;E=0X39;while true do if E~=0X39 then if E~=68 then if E==0X53 then g=getfenv;W=({0b101,0B1_0,0b11});break;end;else h=(function(s)local G=67;while true do if G==67 then A=s;G=(0X46);continue;else if G~=70 then else z=(0x1);break;end;end;end;end);if not not u[19628]then E=(u[19628]);else E=(-4294967095+(j.f(u[0x055f8]+u[15627]-u[19377])+u[15891]));(u)[19628]=(E);end;continue;end;else if not not u[0X3041]then E=u[12353];else E=-8388579+(j.p((j.f(u[30653])),u[0X3E86__])-u[16006]+u[0X5c84]);(u)[12353]=(E);end;end;end;local U;m=(nil);E=(0x53);while true do if E<0X7_D_ and E>0X16 then if not u[0x601_B]then E=-4281232862+(j.V(j.C(w[0B10_0],u[0X6ee_e])-u[15619],w[7],u[0X3d0__3])-u[11350]);u[24603]=E;else E=u[24603];end;else if E<0X53 then U=coroutine.wrap;m={};if not not u[0X16bE]then E=(u[0X16Be]);else E=(0x2D+(j.g((E<=u[0X536F]and u[0x3d0B]or u[12353])+w[0B1000])>=u[0X3041]and u[0x003d03]or u[30653]));(u)[0X1__6BE]=E;end;continue;else if E>0X53 then break;end;end;end;end;local J,H,T,_=function()local s=C(A,z,z);z+=0x1;return s;end,(function()local s,G,j=0x4B;while true do if s<0B110101 then s=(53);z=(j);elseif s>0x35 then G,j=e('\60\x494',A,z);s=(0B101110_);else if s<0B1001011 and s>0x2E then return G;end;end;end;end);E=0X24;repeat if E>0B100100 and E<0X5D then if not not u[29856]then E=(u[29856]);else E=0x5C+j.g(j.Q(u[19377]+u[0X2_0f7_])+u[0X4BB1]);u[29856]=E;end;continue;elseif E<0X33 then T=(function()local s,G,j=(13);repeat if s<13 then z=(j);break;else if not(s>0X8__)then else G,j=e('\z  <\1058',A,z);s=(0X8);end;end;until false;return G;end);if not u[0X4f0_5]then E=(-3770679244+j.f((j.F((j.S(u[0X6975]<=u[0X271a]and u[5822]or u[8569])),u[0X601b]))));u[0X4__f05]=(E);else E=u[0X4f05];end;else if E>0X33__ and E<0X76 then break;else if E>0X5d then _=function()local s,G=e('<d',A,z);z=G;return s;end;if not u[0x1f7f]then E=0XA2+(j.Q((j.F(w[0X3]+u[27728],u[0x601B])))-u[27138]);(u)[8063]=(E);else E=u[8063];end;end;end;end;until false;local e=function()local s,G=0X0,(0B1);repeat local j=C(A,z,z);s=(s+(j>0B1111111 and j-0X80 or j)*G);G=(G*0B10000000);z+=0B1;until(j<128);return s;end;local C=(function()local s,G=0b1100010;while true do if s>89 then s=(89);G=e();else if s<0b1100010 then if not(G>=i)then else return G-I;end;return G;end;end;end;end);local i,I=(function()local s,G=0B101101;repeat if not(s>0X28)then s=103;z+=G;else if not(s<103)then return D(A,z-G,z-0X1);else s=0x28__;G=e();end;end;until false;end);Y=nil;local A;E=0X16;while true do if E==0x16 then I=(nil);if not u[9938]then E=0X67+(j.g((j.C((j.F(u[0x3d__0B],u[6056])))))<=w[0X0_09]and E or w[0B1_11]);(u)[0x26d2]=E;else E=(u[9938]);end;continue;else if E~=0x7d then if E==0x38 then A=function(...)return q('\#',...),{...};end;break;end;else Y=function(...)return(...)[...];end;if not u[0x1809]then E=-0B100011+((j.p(u[0x1f7F],u[0X3E13])>=u[0x2c56]and u[5863]or u[0X4cAC])-w[0B10]<=u[8439]and u[27138]or u[6056]);u[6153]=E;else E=u[6153];end;end;end;end;local q,D,o,X;E=(0X50);while true do if E==0X50 then N[18089]=(B);q=(function(s,z)local L,K=s[0B1],(s[0B101]);local v;v=function(...)local v,b,E,k,Q,V,d,O,t,i,P,n=0X1,R(K),0X1,0X1,0B0,{},{},(g());local K={[0X5840]=z,[0Xeca]=O,[0X7C7F]=b,[31174]=s,[2195]=d,[0X2061]=L};local s,g=(1);while true do local y=(L[v]);local L=(y[1]);v+=0X1;if L<0b00101110 then if L<0X17 then if not(L<0b1011)then if L<0X11 then if not(L<0xe)then if L<0B1111 then local s=false;P=(P+t);if not(t<=0B0)then s=P<=i;else s=P>=i;end;if not s then else v=(y[0X3]);b[y[0B10]+3]=(P);end;else if L~=0X10 then(b[y[0x2]])[b[y[3]]]=b[y[0X5]];else local s=y[0X3];local G,j,q=P();if not G then else(b)[s+0X1]=j;b[s+2]=(q);v=y[0X5];end;end;end;else if not(L<12)then if L==13 then E=y[0X5];(b)[E]=b[E]();else(b)[y[0X5]]=b[y[0B0011]]~=b[y[0B10]];end;else(b)[y[5]]=b[y[0X2]]>=b[y[3]];end;end;else if not(L<0B1010_0)then if L<0X1_5 then b[y[0x2]]=b[y[0X5]]/b[y[0X3]];else if L~=0x16 then local s,G=y[0b10__],(b[y[0x3]]);(b)[s+0X1]=(G);(b)[s]=(G[y[0X6]]);else repeat for s,G in d do if s>=0x1 then(G)[0X1]=({b[s]});G[0B10]=0X1_;d[s]=(nil);end;end;until true;local s=y[0B101];return b[s](a(s+0B1,E,b));end;end;else if L<0X12 then local s=(y[0b10]);E=(s+y[0B11]-0B1);(b[s])(a(s+0B01,E,b));E=s-0X1;else if L~=19 then(b)[y[0x5]]=b[y[0B10]]==y[4];else(b)[y[0X00__5]]=(b[y[0x3]]^b[y[2]]);end;end;end;end;else if L>=5 then if L<8 then if L<0B110 then b[y[0B10]]=b[y[5]]-b[y[3]];else if L~=0B00111 then for s=y[0X2],y[0B101_]do(b)[s]=nil;end;else b[y[0X3]]=(b[y[0X5]]%y[7]);end;end;else if not(L<0X9)then if L~=0B10__10 then(b)[y[2]]=(N[y[5]]);else Q=y[0b11];n,g=A(...);for s=1,Q do(b)[s]=g[s];end;s=Q+1;end;else b[y[0X5]]=(nil);end;end;else if L<2 then if L==0x1 then b[y[0x2]]=K[y[0B11]];else(b)[y[0X5__]]=g[s];end;else if L<0B11 then b[y[5]][b[y[0B11]]]=(y[0B111]);else if L~=0x4 then if not(b[y[3]]<b[y[0B10]])then v=y[0X5];end;else V[k]=({[0X2]=t,[0b011]=i,[0X1]=P});k=(k+0X01);E=(y[0x5]);local s=U(function(...)x();for s,G in...do(x)(true,s,G);end;end);(s)(b[E],b[E+0X1],b[E+2]);P=s;v=y[0x3];end;end;end;end;end;else if L<0X22 then if not(L<0X1c)then if L>=0x1f then if L<0B10000__0 then local s=(y[0x5]);b[s](b[s+0B1],b[s+0X2]);E=(s-0b1);else if L~=0x21 then b[y[0X2]]=(y[6]+b[y[3]]);else b[y[0B10]]=b[y[0B101]]/y[0X4];end;end;else if not(L>=0X1D)then(b)[y[0x2]]=(not b[y[0x3]]);else if L~=0X1E__ then b[y[0B10]]=(b[y[0x5]]+b[y[3]]);else if b[y[5]]==y[7]then v=y[0b11];end;end;end;end;else if not(L<0X019)then if L>=0X1A then if L~=0X1b then local s=z[y[5]];b[y[0x3]]=s[0X1][s[0B10]][b[y[0B1_0]]];else local s=(y[0B10]);local G=(k-s);s=(V[G]);for s=G,k do V[s]=nil;end;P=s[0B1];i=s[0X3];t=(s[0X2]);k=(G);end;else local s=(z[y[0x5]]);b[y[0X2]]=(s[1][s[2]][y[4]]);end;else if L==0B11000 then if not(y[0b100]<b[y[0B10]])then v=(y[0X5]);end;else b[y[0x5]]=(-b[y[3]]);end;end;end;else if not(L<0B10_1000)then if not(L>=0x2b)then if not(L>=0b101001)then local G,j=y[3],n-Q-0B1;if j<0b0 then j=-0B1;end;local q=0;for G=G,G+j do b[G]=g[s+q];q=(q+0b01);end;E=G+j;else if L~=0x2A then if b[y[0B101]]then v=y[0X3];end;else local s=z[y[0X3]];b[y[5]]=s[1][s[0B0010_]];end;end;else if not(L>=0x2_C)then local s,G=y[0X3],y[0b10]*0B1100100;local j=b[s];(f)(b,s+0B1,E,G+1,j);else if L~=0B101101 then repeat for s,G in d do if s>=1 then(G)[0X1]=({b[s]});(G)[0X2]=0X1;d[s]=(nil);end;end;until true;return;else local s,G,q,z,K,v,E,k,Q=0X59;while true do if not(s>0X59)then if s==0B0110110 then z=N[0X705D];break;else G=(y);E=1;s=0X1b+(j.g(s-s+y[0x5])+L);end;else if s==0b1100100 then Q=0X2e;s=-4294967125+(j.f(s+s-s)+L);continue;else q=N[28765];q=q.lshift;s=0x36+j.F((j.Q(j.Q(s)+s)),y[0B101]);continue;end;end;end;s=86;while true do if s==0X56 then z=z.countrz;s=(-34+((y[5]>=s and L or y[0x5])-y[5]+y[0X5_]+s));elseif s==0x3D then k=(L);s=(0B100010_00+((y[0X5]-s+L~=L and L or L)-s));continue;elseif s~=0x78 then else K=y;break;end;end;s=(53);while true do if s==0X3_5 then v=0X1;s=(0x3d_+(j.a((j.S((j.p(L,y[0B101])),s,y[0X5])),y[0x5_])-L));continue;elseif s==0B10000__ then K=(K[v]);s=-786385+j.a(j.f(s-L)-s,s);continue;elseif s~=0B101111 then else k=(k-K);break;end;end;K=(L);s=0B11100_11;while true do if not(s<=0B1101_10)then if s==0x73 then k=(k+K);s=-61+(j.S(s-L==L and L or s,L,y[0X5])<=L and s or y[5]);continue;else v=1;break;end;else if s>0x1d then K=(L);k-=K;s=0X14+(j.f(j.C(L)-y[5])<L and y[5]or y[0X5]);continue;else K=y;s=-0x11B1+(j.F(j.g(y[5])>=y[0X5]and y[0X5]or s,y[0B101_])+y[0X5]);continue;end;end;end;K=K[v];k+=K;K=y;v=0B101;K=K[v];s=0X46;while true do if s>70 then if s<0X6D then if not k then v=(nil);local s,G=0b101110;while true do if s==0b10__1110 then v=y;s=0B110101;continue;else if s==53 then s=0X10;G=0X5;continue;elseif s==0X10 then k=v[G];break;end;end;end;end;s=(-110+(j.C((j.S(s==s and s or y[0B101])),L,s)+s));continue;else if not k then else local s,G;for j=0X3B,0Xb7,42 do if j<0x6__5 then s=(y);G=1;continue;elseif not(j>59)then else k=s[G];break;end;end;end;s=(-0X5+(j.a(j.V(y[0X5])~=L and L or L,y[0x5])>y[0X5]and s or y[0B101]));end;else if not(s<0B1000110)then k=k<K;s=(0X30+j.V((j.g((j.C(L+s)))),L,y[0X5]));else z=z(k);break;end;end;end;s=(114);while true do if s==114 then k=y;s=(-0X9000049+j.C(j.k(y[0b101]+y[0x05],y[0X5])+s,L,L));elseif s~=41 then if s~=0X74 then else q=q(z,k);break;end;else K=0B101;k=k[K];s=-20876+j.a(s+y[0B101]-s>s and s or s,y[0B101]);continue;end;end;z=(y);k=5;s=(0B0);while true do if s<0B1011111 then z=z[k];s=0b10_11111+(j.Q(y[5]-y[5])+s<s and L or s);else q-=z;break;end;end;Q+=q;s=(0b101001);while true do if s<116 then G[E]=Q;s=(26+(((y[5]-s>=s and s or L)>=s and L or y[0B101])+L));continue;elseif not(s>0X29)then else G=b;break;end;end;E=y;Q=(0B101);E=(E[Q]);s=(0B110100);while true do if s==52 then Q=y;s=(-0XF+((j.Q(s)+s<=s and s or y[0b101])+y[5]));else if s~=3 then else q=4;break;end;end;end;Q=Q[q];q=y;z=(0x7);s=(0x42);while true do if s==66 then q=q[z];s=-22983+j.F(j.C(s<y[0b101]and s or s,L)-s,y[0X5]);continue;elseif s==0X39 then Q=(Q-q);s=-23020+j.C(j.F(L,y[0b101])-y[5]+s,s,s);continue;elseif s==0X44 then(G)[E]=(Q);break;end;end;end;end;end;else if not(L<0X25)then if not(L>=0X26)then(b)[y[0B101]]=y[0X4__]-y[0X7];else if L==39 then local s,G,q=0X8_;while true do if s~=0x47 then G=y;s=-0XFfFFb8+j.p((j.f(L-s-y[0B11])),s);else q=(1);break;end;end;local z,K,v,E,k;s=(0X9);while true do if not(s>0X23)then if s~=0X9 then v=N[28765];s=(3+(j.a((j.g(s<=s and y[0X5]or L)),y[0B1_01])~=L and s or s));else k=(N[28765]);s=(84+j.a((j.Q((j.f((j.p(s,s)))))),y[3]));continue;end;else if not(s<0X54)then k=k.countrz;s=0B11__10111+(j.k((j.C((j.p(y[0X03],y[0X3])))),y[5])-s);continue;else v=(v.countlz);E=(N[0X705d]);E=(E.bxor);break;end;end;end;s=(0X6);while true do if s>6 then z=z.bxor;break;elseif not(s<0B101__101)then else z=N[28765];s=(0B1011__01+j.k((j.Q(L+s+s)),y[0X5]));continue;end;end;local Q,V=y,(137);s=(0X71);while true do if s==0x71 then K=(0X5);s=(-0B11011+(j.V((j.V(y[0x3]+L)),L)+y[3]));continue;elseif s~=0x1C then else Q=(Q[K]);break;end;end;z=z(Q);E=E(z);v=v(E);E=y;s=(0X1F);while true do if s==31 then z=0B1;s=(-4294967150+j.f(j.a(s-s,y[0X3])+s));elseif s~=114 then else E=E[z];break;end;end;v=(v+E);E=(y);z=3;s=(0b111);while true do if s==7 then E=E[z];s=(0X34+((j.F(y[0X3],s)~=y[0X5]and s or y[0X5])+s-y[0X3]));elseif s==0B111010 then v=v==E;break;end;end;if v then K=nil;Q=0X36;z=nil;while true do if not(Q>0b11101_)then z=0B101;Q=(88);continue;else if Q==0B1011000 then v=K[z];break;else Q=0X1D;K=y;continue;end;end;end;end;if not v then K=nil;Q=nil;for s=0x3C,0B1110010_,0x7__ do if s<67 then K=(y);continue;elseif s>0x3C then Q=0x1;break;end;end;v=(K[Q]);end;s=(0B1001110);while true do if s==0x4E_ then k=k(v);v=(y);s=(46+(j.C(j.V(y[5],s)~=s and y[0B101]or s,L)>s and L or y[0x5]));elseif s==0X55 then E=0X5;s=(-4294945495+j.S(j.f((j.a(s,y[3])))+y[0X3]));elseif s==0X30 then v=(v[E]);break;end;end;k-=v;s=0X3B;while true do if not(s<0B1011110)then if not(s>59)then else E=0X1;break;end;else v=y;s=(-4+((j.Q((j.p(s,y[0X005])))>s and s or s)+L));continue;end;end;v=(v[E]);s=61;while true do if s>0X41 then if not(s>0b1101010)then G=b;s=(0Xa6+(j.V((j.C(s)),L)-s-s));continue;else if s<=0X77 then G[q]=V;s=(0X62+(j.a((j.g(s-s)),y[0X5])>=y[0X5]and y[5]or L));continue;else V+=k;s=0X6F+(j.a(s+s+s,y[0X3])>y[0X3]and y[0X5]or y[0x3]);end;end;else if not(s<=0X2C)then if s==0X41 then q=y;s=(-4294965203+j.a((j.f(j.Q(y[0x05])==s and y[3]or y[0B101])),y[0b11]));continue;else k-=v;s=59+(j.f(s-s+y[5])~=L and s or L);end;else V=0X3;break;end;end;end;q=(q[V]);V=(b);s=0x1e;while true do if not(s<=0B0)then if not(s>=101)then k=(y);v=0X5;s=(0X43+(j.g(s-y[0x5]+s)+y[0b101]));continue;else k=(k[v]);s=(j.C((j.a((j.a((j.C(s,s)),y[5])),y[5]))));continue;end;else V=V[k];break;end;end;s=117;while true do if s<0B1110101 and s>0X50 then k=(k[v]);s=(-0XF__4+(j.V((j.g(s)),s)+s+y[0X5]));continue;elseif s<0X6F and s>0x2 then v=(7);s=0B1001000+((j.C(y[0X5__],s)<y[0X3]and s or L)+L>y[0x3]and L or s);continue;elseif s<0X50 then V=(V+k);break;elseif s>0x6f then k=y;s=(-0X25+((s<s and s or L)-s-s==s and s or s));continue;end;end;G[q]=(V);else b[y[0X2__]]=(b[y[5]]%b[y[0b0011]]);end;end;else if not(L<0x23)then if L==0b100100 then E=(y[0x5]);(b[E])();E-=0X01;else(V)[k]=({[2]=t,[0X3]=i,[0X001_]=P});local s=(y[0B10]);k=(k+1);t=b[s+0b10]+0B0;i=(b[s+0B1]+0B0_);P=(b[s]-t);v=y[3];end;else(b)[y[0X2]]=(y[0B110]^b[y[0B11]]);end;end;end;end;end;else if not(L<0X45)then if L<80 then if L<74 then if L>=71 then if not(L>=0b1001_000)then if not(b[y[0X2]]<=b[y[0B11]])then v=(y[0B101]);end;else if L~=73 then b[y[0x3]]=b[y[0B10]]..b[y[0X5]];else b[y[0b10__1]]=b[y[0x3]][b[y[2]]];end;end;else if L==70 then local s=y[0b11];b[s]=b[s](b[s+0x1],b[s+0B10]);E=s;else b[y[0B11]]=b[y[0X2]]==b[y[5]];end;end;else if not(L<0X4D)then if not(L>=78)then b[y[3]]=R(y[0X5]);else if L~=0B1001111 then b[y[0X5]]=b[y[3]]-y[7];else local s=(y[3]);b[s](b[s+0x1]);E=s-0X1;end;end;else if L>=0B1001011 then if L~=0x4C then(b[y[2]])[y[4]]=b[y[0x5]];else(b)[y[0X2]]=O[y[0B110]];end;else(b)[y[0B101_]]=(M(b[y[2]],b[y[0X03]]));end;end;end;else if L>=0x56 then if L>=0X59 then if L>=0B1__011010 then if L==91 then local s=(z[y[0X5]]);(s[0B1])[s[2]]=b[y[0B11]];else b[y[0B11]]=(b[y[0X5]]+y[0X7]);end;else n,g=A(...);end;else if not(L>=0X57_)then local s,G=y[0B11],(y[0B101]);E=(s+G-0X01__);repeat for s,G in d do if not(s>=1)then else(G)[1]={b[s]};(G)[0B10]=0X1;(d)[s]=(nil);end;end;until true;return b[s](a(s+0X1,E,b));else if L~=0b1011000 then local s=({...});for G=0x1,y[0X3]do b[G]=(s[G]);end;else local s=(y[5]);(b)[s]=b[s](a(s+0X1,E,b));E=(s);end;end;end;else if not(L<83)then if not(L<0b1010100)then if L==0B1010101 then local s,G,j=y[0X2],y[0X3],(y[5]);if G==0B0 then else E=s+G-1;end;local q,z;if G==1 then q,z=A(b[s]());else q,z=A(b[s](a(s+0x1,E,b)));end;if j==0B1 then E=s-0B1;else if j~=0 then q=(s+j-2);E=q+0X1;else q=(q+s-0B1);E=q;end;G=0X0;for s=s,q do G+=1;(b)[s]=(z[G]);end;end;else repeat for s,G in d do if s>=0X1 then G[0X001]={b[s]};G[0b10]=0X1;(d)[s]=nil;end;end;until true;return a(y[0b11],E,b);end;else(b)[y[2]]=b[y[5]]*b[y[0X3]];end;else if not(L<0x51)then if L==0X52 then if b[y[0X05]]~=b[y[0X3]]then else v=y[0x2];end;else b[y[0X2_]]=(b[y[0X3]]*y[0X6]);end;else if not not b[y[0x5__]]then else v=(y[3]);end;end;end;end;end;else if not(L<0X0039)then if L>=0b111111 then if L>=0X42 then if not(L>=0X0043)then repeat for s,G in d do if s>=0B1 then(G)[1]={b[s]};(G)[0x2]=0X1;(d)[s]=nil;end;end;until true;local s=(y[0b101]);return a(s,s+y[0B10]-0X2,b);else if L==0X44 then local s=(z[y[0X5]]);(s[0X1_][s[0x2]])[b[y[3]]]=b[y[2]];else local s=y[2];b[s](a(s+1,E,b));E=s-0X1;end;end;else if not(L<0x40)then if L~=0X41 then local s,G,q,z,K,v,E,k=(0X15_);while true do if s>0X15 then q=(0X1);G=(-233);break;elseif s<112 then k=y;s=(0X6F+j.Q((j.C((j.F((j.C(s,s,y[0B011])),y[0X2]))))));end;end;s=0x61;local Q;while true do if s<=59 then K=(N[0X705D]);K=(K.lshift);break;else if s>=0B1100001 then v=(N[28765]);s=(-0B10011+(j.C(s,y[0B11])-y[0X2]-s+s));continue;else v=(v.bxor);s=0X8_8+(j.Q(y[0X3]+s)-s-y[0X3]);continue;end;end;end;s=0X11;while true do if s<0X62 and s>0x4f then K=K(z,E);s=-2147483615+j.k((j.g((j.S((j.S(s,y[0X3])),y[0X3])))),y[0b10]);continue;elseif s<0B111100 and s>0B0010001 then z=(L);s=75+j.Q((j.C(s+y[0X3]==y[2]and s or s)));continue;else if not(s>0b1100010)then if s<0X30 then z=L;s=59+j.Q((s-y[2]>s and y[0X2_]or y[0x2])+s);continue;elseif s<0X4F and s>0X3c then E=E[Q];s=(-0xE3+j.a(j.a(s,y[0B10])-s+s,y[0X3]));elseif s>0X4E and s<0X55 then K+=z;z=L;s=19+(j.a((j.Q(s-s)),y[3])<=y[0B10]and y[3]or s);elseif s>0B110000 and s<0b10__01110 then E=y;s=0b10001100+(j.k(y[0x2]+s+y[2],y[0b11])-L);continue;else if s>0X55 and s<0B11010_11 then K+=z;break;end;end;else Q=0X3;s=(0X4D+(s+y[2]+y[3]-s-y[0X3]));end;end;end;s=0X3F;while true do if s<=18 then K-=z;s=0x2__E+j.g((j.g((s~=s and y[3]or s)-y[0X2])));else if s==0X3f then z=L;s=-2147483660+(j.k(j.k(s,y[0b10])<=s and y[2]or s,y[0X002])-y[0x3]);else z=(y);break;end;end;end;s=0b1100110;while true do if s==0B1__100110 then E=0X3;s=(-0X05A+j.V((j.C(j.f(L)<y[0B10]and y[2]or s)),y[0X2],s));elseif s==0XD then z=z[E];break;end;end;K=(K-z);z=y;E=0B10;s=0X1d;while true do if s>0B0011101 then K-=z;break;elseif s<88 then z=z[E];s=(-0X1fFFFF76+(j.a(L+y[0B10],s)-s-s));continue;end;end;z=(L);s=(0B1__010100);while true do if s==0B1010100 then K+=z;s=(35+((L+s+y[2]<=L and L or y[2])-y[0B10]));else if s==0x23 then v=v(K);break;end;end;end;G+=v;s=(119);while true do if s>0B10_1100 then if s<=0B1000001 then if s==0B1111__1_0 then v=(3);s=-95+j.a((j.F((j.g((j.C(s,y[0b11],L)))),y[0X3])),y[0B10]);continue;else q=0B10;k=(k[q]);s=(0X20+j.F((j.Q(L+L-L)),y[0X3]));continue;end;else if s~=0X006A then k[q]=(G);s=-0X8B+(L-y[0x3]+L-y[0X2]+s);continue;else k=y;s=-0B1+(j.C(j.g(s)+s,y[3])-L);end;end;else if s<=0B101 then G=G[v];break;else if s==0B101100 then q=b;s=(0X1b+j.S(s-y[0b11]-s+y[0X2]));continue;else G=y;s=(0x3E+((j.Q(y[3]-s)<y[0B011]and s or y[2])-y[0X3]));end;end;end;end;s=(0X63);while true do if s<102 then q=q[G];s=75+j.g((j.S((j.g(s+y[0b11])))));elseif s>99 then G=b;break;end;end;v=(k);s=(0X3B);while true do if s==59 then K=(0X1);s=0B11110+((j.Q((j.S(s,s,s)))<s and s or y[0X3])==s and L or s);continue;elseif s==0B1011110 then v=(v+K);s=(0X21+j.Q((j.k((j.C((j.p(L,y[0b11])))),y[0B11]))));continue;elseif s~=0X25 then else K=(q);break;end;end;(G)[v]=(K);s=0X53;while true do if s==0x53 then G=(b);s=(-2147483667+j.C((j.V((j.k((j.V(s)),y[3])))),y[0B010],y[3]));continue;elseif s~=0B10110 then else v=k;K=(q);break;end;end;z=(y);E=6;z=z[E];K=(K[z]);(G)[v]=(K);else(b)[y[3]]=(y[6]);end;else(b[y[0B101]])[y[0X7]]=(y[4]);end;end;else if not(L<0X3C)then if not(L<61)then if L==62 then b[y[0x02]]=(b[y[3]]^y[0X6]);else if b[y[0X5]]~=b[y[0B11]]then v=(y[2]);end;end;else v=y[5];end;else if not(L<58)then if L==0b1_11011 then(b)[y[0X5]]=(y[0B111]-b[y[3]]);else b[y[0X2]]=b[y[0x5]];end;else(b)[y[0X2]]=({});end;end;end;else if L<0X33 then if L<48 then if L~=47 then repeat for s,G in d do if s>=1 then G[1]=({b[s]});(G)[2]=(0X1);d[s]=nil;end;end;until true;return b[y[2]];else N[y[0X3]]=(b[y[0x5]]);end;else if L<49 then b[y[3]]=#b[y[0X5]];else if L==0x3__2 then local s=y[3];E=s+y[2]-0X1;(b)[s]=b[s](a(s+0X01,E,b));E=(s);else local s=y[0x4];local j=s[0X2];local L,K=#j;if not(L>0b0)then else K=({});for s=0b1,L do local G=(j[s]);local j=G[1];local q=(G[0X2]);if j~=0X0 then(K)[s-0B1]=z[q];else G=(d[q]);if not not G then else G={[0x2]=q,[0x01]=b};d[q]=G;end;(K)[s-0B1]=(G);end;end;end;L=q(s,K);(G)(L,O);(b)[y[0x5]]=L;end;end;end;else if not(L<0x36)then if L>=0X37 then if L==0X38 then local s,G,q,z,K,v,E,k=N[0X7_05D],(46);while true do if G>46 then z=0X1;break;else if G<53 then q=(y);G=-0x23fff_F9C+(j.a(G-L-G,0b11010)-G);end;end;end;local Q=y;s=(s.band);local V,f=24;G=(0X1B_);while true do if G>0x20 and G<0x52 then K=K.countrz;G=(-57+(j.f((j.S(L,G,G)))-L<L and L or G));continue;elseif G<62 and G>0B11011 then k=k.band;G=74+(L-L+G+G-L);elseif G>0B101 and G<0X20 then K=N[0X00705D];G=57+(j.S(j.C(L,L)-G,L)-G);elseif G>0X3E then E=L;f=(L);break;elseif not(G<0B11011)then else k=(N[28765]);G=0X20+j.S(G+L-G+L,G);continue;end;end;G=109;while true do if not(G<=0X5__A)then if not(G<109)then v=(0B1);G=(0x30+(j.p(L-L-L,0X9)~=G and L or G));else Q=(Q[v]);G=-0x41+(j.F(j.g(G)-G,0B0011000)>L and G or G);continue;end;else if G~=0x27 then E=(y);break;else k=k(E,f,Q);G=(34+(G-L-G+G~=L and L or G));continue;end;end;end;f=0B1;E=E[f];k+=E;E=y;f=0B01;E=(E[f]);G=(48);while true do if G~=0X30 then if G==0X4f__ then E=(y);G=-4294967143+j.S(j.Q(G+G)-L);elseif G~=0X62 then if G==0B1011001 then E=E[f];G=(-0x58F43+(j.k((j.C((j.p(G,0x9)),G)),0X14)-G));continue;elseif G==100 then k-=E;break;end;else f=1;G=(0X59+j.C(j.C(G)+L-G,L));continue;end;else k=(k-E);G=(0B11111+(j.F(j.C(L)==L and G or G,0X1b)>G and G or L));continue;end;end;G=0B11101_;while true do if G>0x1D then if G==0x57 then E=E[f];break;else f=(1);G=-4294148009+j.F((j.a((j.C((j.f(G)),L)),30)),0XF);continue;end;else E=y;G=0X4f+j.S(L+L-G+L,G);end;end;k=(k-E);K=K(k);k=(L);K-=k;k=(L);E=(y);f=0x1;E=E[f];G=0B101101;while true do if G>0X28 and G<0X67 then s=s(K,k,E);G=-0XB0+j.a((j.p((j.V(L+G,G)),(j.P('\u{3E}\i\56','\u{0}\0\0\0\0\0\0\u{002}')))),0B11__);continue;elseif G>0X2D then q[z]=(V);G=-0XD__fE6+j.a((G<L and L or L)+G-G,10);continue;elseif G<0B101101 and G>0x1A then V+=s;G=-0X49+(j.V(G,G)+L+G+G);else if not(G<0X28_)then else q=b;break;end;end;end;z=(y);V=2;z=z[V];G=(0x28);while true do if G>0B11010 then if not(G<=40)then s=6;G=-0X6+j.g((j.C((j.F((j.Q(G)),0x1e)))));else V=(y);G=0b111111+((j.g(L)>L and G or G)-G>=G and L or G);continue;end;else V=(V[s]);break;end;end;G=(0X28);while true do if G<=0X1a then K=K[k];break;else if not(G>=103)then s=b;G=(-83885865+(j.F((j.k(G,12)),1)-L-L));else K=(y);k=3;G=-0X5e+j.f((j.f((j.V(L+L,L,L)))));continue;end;end;end;s=s[K];V+=s;q[z]=(V);else b[y[0B11]]=(b[y[0X2]]>y[0X6]);end;else if b[y[5]]==y[7]then else v=(y[0X3_]);end;end;else if L<0X34 then b[y[0B10]]=(b[y[0x3]][y[0X6]]);else if L~=0B110101 then local s=y[0X3];b[s]=b[s](b[s+1]);E=s;else repeat for s,G in d do if s>=0X0__1 then(G)[0B1]={b[s]};(G)[0X2]=0B1;(d)[s]=nil;end;end;until true;return b[y[0B10]]();end;end;end;end;end;end;end;end;end;return v;end);if not u[16852]then(u)[17187]=(-113+j.V((j.g(u[0X9E__a]-u[0x6a__02]>u[0x6975]and w[0B10]or u[12353])),u[0x20f7],u[0X16bE]));u[0X4E26__]=(90+j.g(u[30653]-E-u[16006]==w[8]and w[0B1000]or u[0X01809]));E=-0XD+j.S((j.p((j.C((j.f(u[5863])),u[0x3_E86])),u[1069])),u[5863]);u[16852]=E;else E=(u[16852]);end;elseif E==0B001101111 then D=(nil);if not u[3917]then(u)[0X6848_]=63+(((E+u[28398]<=u[19377]and u[11350]or u[20229])==u[20006]and u[15627]or u[6056])-u[24603]);E=(-0XC000079+(j.V((j.f((j.k(u[0x536f],u[0X42__D])))),u[27728],u[30653])+u[5822]));(u)[3917]=(E);else E=u[0xF4d];end;continue;elseif E==0X2 then D=function()local s,G,j=0B1_110000;while true do if s>0b11001 and s<0x24 then(G)[4]=e();s=0X19;elseif s<0x19 then s=(34);j=({});continue;elseif s<0X0022 and s>0XF then s=(0B100100);(G)[0X2]=j;elseif s>0X24 then s=(0xf);G=({{},nil,{},nil,nil});elseif not(s<0X70__ and s>34)then else for s=0x1,e()do local G,q=(e());for z=0X44,84,6 do if not(z<0X4A)then if not(z>0X44)then else(j)[s]=({[0X2]=q-q%0x1,[0X1__]=G%d});break;end;else q=(G/d);continue;end;end;end;break;end;end;j=(e()-42495);s=G[0X01__];for q=25,0X1A4,0X6f do if q==358 then return G;elseif q==0B10001000__ then for s=0x1,j do local j,q=(45);while true do if j<0X2d then for s,G in W do s=(Z[G]);local j,z=q[G],q[s];if z==0b11 then local G,z;for L=0b1111001,0X11__F,67 do if L==0X79 then G=O[j];z=(I[G]);continue;else if z then local G;for j=0b1101110,0B11010011,0X65 do if j>110 then G=z[d];(G)[#G+0X1]=({q,s});elseif j<0xD__3 then(q)[s]=z[0B1];end;end;end;break;end;end;elseif z==2 then q[G]=j+K;elseif z~=0X1 then else local G;for z=0X7B__,239,0X74 do if z<0xEf then G=(F[j]);elseif not(z>0X7__b)then else if not not G then else local s=0X53;while true do if s==0B10__110 then(F)[j]=G;break;else G=({});s=(0x16);continue;end;end;end;(G)[#G+1]={q,s};end;end;end;end;break;elseif j>0X28 then q=(G[1][s]);j=(0x28);end;end;end;elseif q==247 then G[Q]=e();continue;else if q==0X19 then for G=0x1,j do local j,q,z,K,v,E,Q;for V=0X67,271,36 do if V==0x67 then j,q,z,K=C(),C(),C(),C();continue;elseif V==0xAF then s[G]={[0b111]=k,[0X5]=nil,[n]=E,[0B11]=k,[L]=(z-v)/0x4,[0X5]=(K-E)/0B100,[0B1]=q,[0X7]=v,[0x4]=nil,[0b11]=(j-Q)/0x4,[0X4]=Q};break;else if V~=139 then else v,E,Q=z%4,K%b,(j%4);end;end;end;end;end;end;end;end;if not u[28423]then E=(29+j.f(j.Q(u[0X2c56_]-u[17187])-u[8063]));(u)[0X6F07]=E;else E=(u[28423]);end;continue;else if E~=0X0__079 then if E==4 then o=function()local s,G,j=(0B1010010);while true do if s==82 then s=(9);O={};continue;elseif s==9 then s=(0x54);G=({});elseif s==0X54 then I=({});s=0B1__00011;elseif s~=0X23 then else j=1;F={};break;end;end;local q,z,L,K=e()-0X1_3c92;s=(0B111000);while true do if s<91 and s>0X37 then z=(J()~=0B000);s=0B110111;continue;elseif s>91 then for s,j in F do local q=G[s];if not q then else for s,s in j do(s[0x01])[s[2]]=q;end;end;end;s=0X5b;K=(G[e()]);elseif s<108 and s>0x38 then O=nil;I=(k);break;elseif not(s<0X2A)then if s<0X0038 and s>42 then s=(0b101010);for s=0B1,q do local G,q,L,K=k,0x1E;while true do if q>0X1e then O[s-1]=j;break;else if q<0x65 then q=0x65;L=J();if L==0B10100 then G=T();elseif L==113 then G=(J()==1);elseif L==203 then G=_();elseif L==174 then G=T();elseif L==28 then G=i();elseif L~=6 then else G=_()+H();end;K={G,{}};continue;end;end;end;for s=0B110101__1,244,0X49 do if s>107 then j=(j+0x1);if z then for s=0B0011011,0x29,0xE do if s~=0X29 then(B)[l]=K;else l=(l+0X1);end;end;end;break;elseif not(s<0x0b4)then else(I)[j]=K;continue;end;end;end;elseif s<0X37 and s>0B1_ then s=0X1;L=(e()-74708);end;else s=(108);for s=P,L-1 do G[s]=D();end;end;end;F=k;return K;end;X=function(...)return(...)();end;break;end;else o=nil;if not not u[0X60ba]then E=(u[24762]);else(u)[0x78D1]=-16125+j.k((j.k((j.V((j.g(u[0X4Bb1])),u[0X16E7])),u[26997])),u[0X3d03]);E=(-1870659756+(j.F(w[7]<u[0x6__Eee]and u[0X6f07]or w[0B101],u[0X6EeE])+u[19628]+u[8063]));(u)[24762]=E;end;continue;end;end;end;local G,L=o(),function(G)if r(G)~='t\97b\108\101'then else local j,q=0b1111101;repeat if j>0X38 then j=0B111000;q=y({},{[s]=G});continue;else if not(j<0X7d)then else for s,G in G do q[s]=(G);end;return q;end;end;until false;end;return G;end;E=(0b1010);repeat if not(E>0XA)then(N)[t]=L(v);if not u[0X5BFc]then(u)[1835]=(-0X16c+(j.C(E+u[6153]+w[8],w[8])-u[6153]));u[29326]=-891733405+(w[0B100_1]+u[0X42D]+u[0X6975]-u[0X16E7]+u[6153]);E=-0X1c+((u[11350]-u[6153]+u[0X16Be]<u[22008]and u[0X9eA]or u[0X17a8])==u[0xB_34]and w[0X6]or u[21359]);u[0X5Bfc]=(E);else E=u[23548];end;continue;else if E~=0X4C then N[20492]=L(V);if not not u[0x58_95]then E=u[0X5895];else E=0X49+j.p(j.S((j.p(u[17187],u[3917])))-u[0x20f7],u[1835]);(u)[22677]=(E);end;else N[28765]=L(j._);G=q(G,m)(o,c,Y,X,_,J,H,w,h,q);break;end;end;until false;return q(G,m);end)("__in\100ex",setfenv,{C=bit32.bxor,a=bit32.lrotate,P=string.unpack,Q=bit32.countrz,k=bit32.rrotate,p=bit32.rshift,F=bit32.lshift,g=bit32.countlz,f=bit32.bnot,S=bit32.band,d=string.char,_=bit32,V=bit32.bor},select,0X4,0b10,1,math,0B100,next,nil,5,string,table.move,table.create,0X2,string.gsub,0X6,26095,4.503599627370496E15,0,0x6,string.pack,setmetatable,8,0X9,type,coroutine.yield,bit32.bxor,unpack,3,function(...)(...)[...]=nil;end,{},{42535,406477648,2587319599,1728998959,2670206687,0X28DDA6e4,3625992233,908229824,891733568})(...);
]=]
local chunk = loadstring(SRC, "=sample")
if type(chunk) ~= "function" then
  print("[runner] sample failed to load: " .. tostring(chunk))
  error("sample-load-failed")
end
local ok, err = pcall(chunk)
print("[runner] payload finished ok=" .. tostring(ok))
if not ok then
  print("[runner] payload error: " .. tostring(err))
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

