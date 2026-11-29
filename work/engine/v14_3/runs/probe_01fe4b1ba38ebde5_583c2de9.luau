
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
local SRC = [=[-- This file was protected using Luraph Obfuscator v14.3 [https://lura.ph/]



return(function(S,nH,IH,t,UH,i,j,J,sH,_,d,hH,cH,EH,r,b,_H,AH,Y,u,H,n,TH,B,s,e,h,L,QH,P,Q,v,m,pH,dH,yH,F,V)F={};local PH=({});local oH=(0X3e);while true do if oH<0X20 then if not F[0x1EA3]then oH=(2212449747+((Y.b(V[5]+V[0x6]==V[5]and V[0x9]or V[0X8]))-V[0X5]));F[0X1Ea3]=(oH);else oH=F[0x1Ea3];end;continue;elseif oH<0b111110 and oH>0b101 then break;elseif not(oH>0X020)then else if not F[0X2B5__4]then oH=(0X63f__FdC2a+((Y.m(oH~=V[0x8]and V[0X5]or V[0X5__]))-V[0X2]+V[0b11]));(F)[11092]=oH;else oH=(F[0X2_B54__]);end;continue;end;end;local LH,VH,O,w;oH=0x66;while true do if oH>0X66 then if not F[30076]then oH=-0X5__c+((((Y.Q(F[7843],V[0X8]))~=V[0x2]and F[0X1ea3]or F[11092])>=F[0X2B54]and oH or F[30413])-F[0x73A6]);(F)[30076]=(oH);else oH=F[0x757C];end;continue;else if oH<0X11 and oH>0X8 then VH=nil;if not(not F[0X29C8])then oH=(F[10696]);else oH=(-3423253895+((((Y.a(F[30413],(F[0X73a6])))==V[0X3]and F[29606]or V[0X1])<V[0X2]and V[0x5]or F[0x76CD])<V[0X008]and F[30413]or V[0b110__]));F[0X29c8]=oH;end;else if oH<0Xd then if not F[0X4287]then(F)[0X1e3a__]=0X00__5C+(Y.q((Y.v(V[0X8]))+V[9]==F[0X7_6CD]and F[0x7_3a6]or V[0B1001],F[0X29C8],V[0X3]));oH=(0B1000111+(Y.K((Y.b((Y.v(V[0B110]))))+V[2])));F[0x4287]=(oH);else oH=F[0x42__87];end;else if not(oH>71 and oH<0x7A)then if oH<0X47 and oH>13 then w=nil;break;else if not(oH<102 and oH>0b10001)then else O=0B1;if not F[0X1851]then oH=-4294965257+(Y.m((Y.a(F[0X4287]-F[0X029C_8],(F[11092])))-F[7738]));(F)[0x1851]=oH;else oH=(F[0x1851]);end;end;end;else LH=(s.match);if not F[29606]then F[0X76Cd]=-0X4742_27_35+((Y.a((Y.v(V[0X1]-F[7843])),(F[7843])))==V[0X8]and F[11092]or V[0X0_08]);oH=-1046779711+((Y.Q(oH))+V[0X8]+V[0x8]<=V[3]and V[0X3]or V[0X3]);F[29606]=(oH);else oH=F[0X73a6];end;continue;end;end;end;end;end;local E,a,U,z;oH=94;repeat if not(oH<=0X2__5)then if not(oH>=0B0__01011110)then z={};break;else E=function(N,M,l)if N>l then return;end;local T=(l-N+AH);if T>=P then return M[N],M[N+0B1],M[N+2],M[N+0X3],M[N+0B100],M[N+0x5],M[N+0X6],M[N+0X7],E(N+0X8,M,l);elseif T>=0x7 then return M[N],M[N+0X1],M[N+0X2_],M[N+d],M[N+0b100],M[N+0X5],M[N+6],E(N+hH,M,l);elseif T>=0B110 then return M[N],M[N+0b1],M[N+2],M[N+0b11],M[N+0B100],M[N+0X5_],E(N+0B110,M,l);else if T>=5 then return M[N],M[N+0X1],M[N+0X2],M[N+3],M[N+r],E(N+0X5,M,l);else if T>=4 then return M[N],M[N+0X1],M[N+0X2__],M[N+0X3],E(N+4,M,l);else if T>=0X3 then return M[N],M[N+1],M[N+nH],E(N+0B11,M,l);else if not(T>=0x2)then return M[N],E(N+0X1,M,l);else return M[N],M[N+0X1],E(N+0b10,M,l);end;end;end;end;end;end;if not(not F[21163])then oH=F[0X52ab];else oH=-0XaB589Da+(Y.b((Y.a(V[0x6]-F[11092],(F[10696])))-F[0x2b54],oH));F[21163]=oH;end;end;else a=function(T,l,d)T=(T or 0X1);l=(l or#d);if not((l-T+0b1)>7997)then return m(d,T,l);else return E(T,d,l);end;end;U=Y.C;if not F[0x480e]then oH=-1195517762+((Y.K((Y.Q(V[0X3]))))+F[10696]==oH and F[0X757c]or V[0X8]);F[0X480e]=(oH);else oH=(F[18446]);end;continue;end;until false;local JH,M,T,P;oH=0b10_;repeat if oH>0X13 then if not(oH<=0X3D_)then if oH<0B1111_001 then if not(not F[1188])then oH=(F[1188]);else oH=-3407967761+(F[0X219]+F[0X21_9]+F[7843]+F[0X76CD__]+V[5]);(F)[1188]=oH;end;else M=(9007199254740992);if not F[0X4270]then oH=(-0x6ba33+((Y.Z(F[21163]+F[0x03015]+V[0b10],(F[29606])))+F[0X1EA3]));(F)[17008]=(oH);else oH=(F[17008]);end;continue;end;else P=4503599627370496;break;end;else if not(oH>2)then JH=(function(...)return(...)[...];end);if not(not F[12309])then oH=F[0X3015];else oH=0x59+(Y.v((Y.g((Y.Z((Y.Z(F[0X29C8],(F[30076]))),(F[10696]))),(F[0x75_7c])))));F[12309]=(oH);end;continue;else if not(oH<=0X4)then if not F[0x00219]then oH=-668506402+((Y.Q(V[7]+F[17008]-V[0x2]))+F[0X757C]);F[0X219]=(oH);else oH=F[537];end;continue;else T=getfenv;if not F[29455]then(F)[0X4522__]=(-0X7ffB3+(Y.b((Y.a(F[0x2b54]+F[0x4287]~=V[5]and F[18446]or V[0X1],(F[29606]))))));oH=-4294967373+((Y.b((Y.v(V[0B10]))-F[0x1EA3],V[0B1000_],F[21163]))+F[0X3015]);(F)[29455]=(oH);else oH=F[29455];end;end;end;end;until false;local p=sH.wrap;sH=nil;oH=0B110000;repeat if oH==48 then if not(not F[1971])then oH=(F[1971]);else F[0X29_7__6]=27+(Y.Z((Y.K((Y.a(F[537],(F[10696])))>F[0X1851]and F[537]or F[537])),(F[0x0757C])));(F)[0x125d]=(-0X26+(((Y.Q((Y.Z(F[0X52aB],(F[0x1ea3]))),F[0X5__2aB],F[0X1E3a]))>V[0X3_]and F[0X4A4]or F[0X219])<=V[0B01000]and F[537]or F[21163]));oH=(0B1001111+(Y.Z((Y.v(F[7843]+F[18446]))==V[0x3]and V[0X3]or F[17031],(F[0X29c8]))));F[1971]=(oH);end;elseif oH==0B10011_11 then sH=(s.char);if not(not F[28696])then oH=(F[28696]);else oH=(-4294955934+(Y.Q((Y.q((Y.a(F[30076]-F[1188],(F[10696]))))))));F[0X7__018]=(oH);end;continue;elseif oH==0B1100010 then if not(not F[13463])then oH=(F[0x3497]);else oH=(-1195517727+(Y.Q(((Y.g(F[4701],(F[7843])))<=F[17031]and V[0x8]or F[0X29c8])-F[0X2B54],F[0X1EA3],F[0X52aB])));F[13463]=oH;end;else if oH==0X59 then if not(not F[0X490a])then oH=F[18698];else oH=(-0x0__0115803e1+((Y.b((Y.Q(oH)),V[0X4],F[13463]))+F[12309]-F[30076]));F[0X490A]=oH;end;elseif oH~=0B110__0100 then else break;end;end;until false;local N,R,E=s.unpack;oH=(0x5E__);repeat if oH==0x5E then if not F[0X24E__1]then oH=(-3611491882+(Y.g((Y.g((Y.Q(V[0x2]-F[7843],F[4701],F[18698])),(F[29455]))),(F[0X73a6]))));(F)[9441]=oH;else oH=(F[9441]);end;continue;elseif oH==0X25 then for d=0B0,TH do(PH)[d]=sH(d);end;if not F[30924]then(F)[0X5dbb]=(45+(Y.Q((Y.Z(F[7843]==V[0b1]and F[0x2976]or F[0X4270],(F[10696])))+F[18698],F[0X301__5],F[0X125D])));oH=(-3817306220+((Y.N((F[10696]<F[0X7b3]and V[0x7]or F[537])+V[0X1],(F[11092])))+F[29606]));(F)[30924]=oH;else oH=F[30924];end;continue;else if oH==0X40 then R=(Y.w);E=(function(d)d=b(d,'\122',"\u{21}!!\u{021}!");return b(d,"\x2E.\u{02E}\z  \46\46",U({},{__index=function(d,G)local U,K,b,m,c=h(G,1,0X5);local l=((c-33)+(m-33)*85+(b-33)*7225+(K-0X21)*0X95eed+(U-0X21)*0X31C__84B1);K=_("\62\073\52",l);(d)[G]=K;return K;end}));end)(B("LPH?jIcSTHO\"V'FCo*%G+J[6zE'\\gTF(K0!@ru8fz!!!\"G#'>-0AT)0l#64`(zHN[\\_Ch91<z!&[#g#%hdoD..O5#\\A-IB6cdeHCb*:z0L0shEaa0)ATXLDzpl@[e%!-!%D.RftFCAWpAY&l%!,e<QfKl)/z!:W:Gz!!#h\\HN[f'FCh$Dz0R5op!WW3#zScA`j!$K)=5^N]VFE2)5B6seh?X[JUHNdb`D/Wrr$31&+zHO!nbBl7HmGb+m8!!(q&mm)4&DIn'7HNnV1E+*6lScA`j!!!\"l6$i`HBl7I.\"^bVIBm+h+E+*6lAPW:+z!1j/jz8O/jIz!\"_DB\"*8ToAI8F6.0'>Is*G)[?Z'G!Bl7HmG^BU9@:F%aScA`j!.^3R5`>_j!@)pqG]7/$Ci#[Cz!&-ce$>aWhA92j5Bl7R1!ASq?+ED%8F`M@BF(KH*ASuZ>Ap&!$FD5Z2-n[,).3NYBFEMVA+=2(W/hSb*+D#G$/0K\"FFDYT2@<>peCh5#A+Bp$9F!=m44Wl@0/g,Qn+F>5<?YOCgAU#=\\+D58-An>k'-n$]#/h&4lI46TfAI*R,e,TIK!.+unDf^#@Bl7RTz!!\"90ScA`jz!.+ic@<?10\"Cl+REdJ%#Df9H'@;_Y:z!:W3a&k`Plrr<#uHN[\\_AT=:Az!$FOuz!!#8LHN[u&F^f\\!/jF[_HNdb`E,TrI\"*.slHOF1fD.RftFCAWpAS#<Nz!!$R4z!!!\"G$tj-nD.RftFCAWpAU=YlDfor>CjLF4Bl8!'EcdlQz!&QrP*rl9@zAI/>:z!1j/j!!!#WDa9lo!!!!aW7=.[#%MRh@psJ+#%(_I@;KbOz!!!!aAH;c2z!1j/j!!$COlTfe&?XI;]DI[*sHNdkmF>G\\!oG%]U+<VdL+<VdY/R)Ed$6UH6+<VdL+<VdL+<VdL+<VdL+<VdL+<W:%,q(Dr/1rP-/hSb/+<VdL+<W9h/hAP'0.8%k-9sgK$6UH6+<VdL+<VdL+<VdL+<VdL+<W'^+<VdX0.8%k,pjs(5X7R],q(/p0/\"t,-n$;b,pOWZ-n$_u.P*,'+<VdL+=o0!-mgPR+<VdL+<VdL+<VdL+<VdL+<Vd[.Ng>i5X7S\"5X7S\",qL/]/gr&35X6YC-71&d5X7S\"5X6Y@-n6c#/hSb//hSb+,sX^\\-nZVb/0cbS+<VdL+<VdL+<VdL+<VdL+=]#e/g`hK5X7S\"5Umm!-m^De+<W-^-71uC5X7R],q(5o/g)8Z+<VdL+<VdL+<W9f.OZMf-n7JI-7U,\\.P(oL+<VdL+<VdL+<VdL+<VdO/0HT25X7S\"5Umm+-7Buf-71Au/2&4o-71uC5UIm+5X7S\"5X7S\"5X7S\",:Y5s/hSb//2&>85X7S\"5X7R_+>+rI+<VdL+<VdL+<VdL+<VdO+<Vmo5X7S\".PF%5+>+lb/h\\V(/hAY*/2&Y+/1rJ,-n7JI5X7S\"5X7S\"5X6V\\5X7S\"5X7S\",;(3+5X7S\"5UJ*+,mkb;+<VdL+<VdL+<VdL0-DAa5X7S\"5X7S\"-m_,'+=\\]b.OIDG5X6PI-9sg]5VFE0/hA;65X7S\"5X6VK5X6YE/0H&d/1`D+/g)8d,sX^\\,9SHC+<VdL+<VdL+<VdL,9S*]-9sg]5X7S\"5X7S\"/1;nm5X7S\"5U.m(+<VdX-9sg@5X6YG+>,!+5X7S\"-7gbo5X7S\"0.&qL,q)#D5UIm4/1;hr+>58Q+<VdL+<VdL+=Jlc+<W't-71&c-9sg]-8-nm/3kF.5X7S\"/0H&X+<VdL+<s-:0.\\G8-6Os,5X7S\"/0uMe5X7S\"5U[`t+<VdV5X7S\"5UJ$.,q^;m$6UH6+<VdL+>4i[,;1Sm5X7R],:G2u,=\"LZ0-DQ+5X6Y]5X6_M+<VdL/1*VI-nZu&.Nfi[5X6eA+<Vsq5X7S\"5U@Nq+<VdL+=KK?-7C>r/hSFs/d`^D+<VdL+<Vd[0/#RU-7g8^-mh2E,:jr[+>5u5+=nuh5X7S\",:5Z@,pO]a-m_,*.NgB05X7S\"5UJ*+,=\"LZ,:5Z@5UId'5X7S\"5X6YI0.8;80-^fH+<VdL+<VdQ,q^N0,9STc5X7RZ+>5uF5X6VB5X7R]0.n@i+=o/o-nd&$+<W9i-9sg]5X7S\"5X7Rc.OHPr0-rkK,:Y$*5X6_B-n[,)/hA=o.R5Wo+<VdL+<VdL5UA$0-6Oof5X7R].NfiV+>5',5X7S\"5X7S\"5X7S\"5X7R]5X6PI-m_,D5X7S\"5X7S\"-7g8^-pU$_5X7S\"5X7S\"5VFZR5X7S\",;(;m$6UH6+<VdL+=8Ed,paZd-7U,\\+<W=&5X6_M+<W3`5X7S\"5UJ-40/\"t3,:FZf-9sg]5X7S\"5X7S\"5X7S\"-m0W`-9sg]5X7S\"5UJ$)-pU$E.PF%80+&gE+<VdL+<W9_.O.2,+>5uF5X6_?.R66a5X7Rf+<VdL+=\\[&5X7S\"5X6YK/3kO)/0c\\g/g`hK5X7S\",9ST`.O?Dp/0dDF5X6eA+<W.!5UJ-6-7T?F+<VdL+<VdL/g`5(,=\"LZ5X7S\"/0H&X.OIDG,q^_q5X6YE/0H&X+=noe5U@aB5X7S\"5X7S\"-nZu#+<W=&5X7S\"5X7S\"-7g8^+<VdL,sX^\\5V=Yr+<VdL+<VdL5Umm/,sX^\\5X7S\"5U[`t+<VdL+>+cZ+=KK?5X7S\"5X6_?+<VdL+<W9d-m^3*5X7S\"5X7S\"5X7R]-nHJ`/h\\h,5U@Nq+>5uF,p4fn$6UH6+<VdL+<Vdl.Ng>j5X7S\"5X6YK+<VdL+<VdL+<VdL+>,;o5X7Ra/g`hK5X7S\"5UJ$)/1N,#/g)8Z+>,2p-mg>p,sX^?+=09&+<W4#5U@O(,75P9+<VdL+<VdL+<W!^+>5uF5X7S\".NfiV+<VdL+<VdL+<VdL+<VdL+>+m(5X7S\"5X7Ra/gWbJ5X7R_/3lHc5X7R]+=nfe/g)8Z+<VdZ-9rk\"/0bKE+<VdL+<VdL+<VdL+>4ie5X7S\"5U.Bo+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+=09\"/hA4S+<VdL+<VdL+<VdL+<W'\\+>,!+5X7Ra+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<Vmo-8$ho$6UH6+<VdL+<VdL+<VdL/g`1n/1*VI5V+$#+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdT5UJ*7,75P9+<VdL+<VdL+<VdL+<VdL,;()k,sX^F+>5uF0-DA[+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL00gj:/1:iJ+<VdL+<VdL+<VdL+<VdL+<VdZ0-DA^5UA$*,sWe./0c\\g+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+>5uF/1rR_+<VdL+<VdL+<VdL+<VdL+<VdL+<W-^+<Vmo,q^;m+=KK?5X7R\\0.\\4g+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<W=&5V+N;$6UH6+<VdL+<VdL+<VdL+<VdL+<VdL+>5Aj+=09\"/0HE-5X7S\"5X7R_+=KK$0.n@i+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdO5X6kC-jh(>+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL,:Xfg-9sg@/g)Q-5X7R]/h0+O5X7S\"5X6VJ+=]#s+<VdL+<VdL+<VdL+<VdL+<W-d/gVu\"-9sgI+>4'E+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<Vdl.Ng>i5X7R\\/0HJs+>,oE5X7S\"5X7S\"/1r565X7S\",p4fe5X7Ra+<s,u/hSJ9.P*%l,sX^B/g)VN+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<Vd[+<W-\\5X7S\",qL/]+=\\cd5X7S\"-8$Dc5X7S\"5Umm$5X7R\\+=KK?.Ng8p+<Vd[5X7S\".Ng,H+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+@%/(+>+m(5X7S\"5UIm1/g)8Z+<VdL+<VdL+<VdL+<VdL+<VdZ/1N%o-9sg]5X6YK/gq&L+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL-7CJh+<W9i,sX^\\5X7S\"5X7S\"5X7S\"5X7S\"5X7S\"5X7S\"5X7S\"5X7R_/g)Pj$6UH6+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdX,;1N!+<VdL+<VdZ/hAP)/1`>'/1rP-/g)8Z+<VdL+<VdX0-^f2+<VdL+<VdL?!T$6$47mu+<VdL+<Z\"8Eaa05ATW8)FDl&>D.7'sAHVu5z!.+`FScA`j!!!!`5^NW@?YjhU!!&\\%P9]!OHO+5+DI[d&Df2-Hz!:W7##@h[pDKKoFHNdb`F*1r=!?c^n9QbAaE+jS'EcQ)?@<?'l]Dqp3zScAc+FXe[\"6\"Nmnz!!&Sjz!!ki:\"`7[i@q^2nDKTf*ATE,$ATDg0EdJ0T-m`CS.9ehB$=.u^E+<<mCjQ=m?Ysq%ScA`j!!!!Z5^N`KATVNqDK_TO!!!#W%H]oe\"TSN&zHNn,\"@<?!mScA`j!!!\"<5^NWC@;]VI!!!\"lKVQRRMu\\2-FEqh:ScA`j!$Vl-6$ifPF(f9\"FIiI4!!!#sT0RaM=`8G'+A?od+D#G6Bl\\-0D.RU,+CoD%F!,@=F<GXIE,]`9F<GC<@:UL!EZf1:@:XG$EbTE(/0K%JATD?oDfTD3H#IgJ@<,p%F`(VsCh4`2D]j1DAKXZhEa`p#-Z^CX9Me8e:/>4s:f]kU<CKh6+DkOsEc3S%!!!!Q)$\"VAHN[f&DfTCsz!!!\"G$=@.^Df^#@Bl7R1\"(H1hm=>AFfE<<!YQ4hK\"0_e.!Lj2W$-N>V0enpu<[faP!>GVj+9R]+\"&@q[5m%BI!s8lb1$o-F.5<7P'E^'%&NKqg>sSPu0`qM#!uM,@.5<8I!s9ta#rr)_h#fqF#VcD`+9R,p!s&N,#ltG:&Pg:I)$<X1![.YE#qI5$'E]cr+Ya'oN<)$A#UoiX$7RD=!>GVj&K*S2+9OS*+9ShK!rrW-!!!!$\"VDK2f`WE\":]g_4!uV+Z\"!J6_.0BSZ\"#1')!s8WK!s8QL\"\"=fg0`rO#J,o`h$NgJ3\"9T5J#oNgG$j.XY&H`+X!seu0$j/Lg.2s40.0HdT+9SPD\"'QQEn,sj9a9MfN0a!dI+9V*6!s'qT8MWj>\"!@^(#6OuX\"&UgN!s9YJTE,,q/-@mf3<K@+\".08p!A\"=E1._QM+9V*<!uJQ]K,qi6!A\"=51-#F=+9ShK!s)p7E=kK^!tcE%!<XPKE<?5P\"*\"o]GlnX]JH5iq\"3:TI<ZtUK!F,_8<Y8bK!F,_@+9ShO!s)p7E=k3V!tdhM!<XPKE<@<c^]FTM@;uBF!s<NTBn69e,6Mof!Fu:P&SZLm&Q+)[\"![nf\"!@]m!s9bME<?5P\"*\"nrGlnX=JH5it\"*\"Dc\"/l;(,6Mof!Fu:P&QsA]&P7NS\"!@]-\"Tnd1\"&W):;,I@!\"'H`KJ-,lu\"*\"DDA-6f`8U1C\\\"5j7`<^CG6!Fu:P&J99j&Ku]+\"!@]5\"9SZU\"%b7>!s9YJ\\-E*J#uLd*$j0WDEW]`&8HU1[\"4.5S!Ajm=&IC`*;G\"h0.02O5;&iFf;->,(\"!@^(\"p8$@\"1SRY\"0`\"4!CR#U!DESe&ID;:!B^He<[h0S6t+%:0iLXG,6e5P5ljpe8K\\-)\"TokLfED@\\+TpX-+9TC[!s'qT;)1uN\"!@^8\"9Vgf\"7QO<\",I!\\!F,^u<]N`C>!W7`!?_Ks!<W<6z%6_-$p&R$*Bdnc;*?c_XN<,m.\"<[f&!<XGHL]IT;isY`(RibE.\"\"=g*0`sHc!s;70#q6u!(]toi)'K\"p\"\"?&U$lK'c\"\">>p+9MWY\"!LGB\"!L2;)/(,pYQ4hC'*A=;\"9TN9)$q0T&K)H/\"*anj\"$cqg#QOi)!!IbH!VQQ5!K#J4+9RE&\"!@]%\"9VU*!s9YJcisS&;$4<5+9N/W.gZ=)\"<[fF\"p6A1\".005\"8E!$\"*jtN!<`LU!E4OM!t,;8\"*%TKGmaWe\"+^ITJH5iT!<`L]!E4gU!t.>=!s;eR.<-I4ciF5RGq!_6*!:0]'E`V'\"&K(B\"!@\\NGq!_6\"9WWGE<?:D'E`U_Gln.>\"*q*O+9ShO!s;s6!s&N,BiA^J$O-\\8=^5)Y;'5s+!s;s6!s&N,BiA^J$O-\\8=^5)Y;#q(-;'5u9!WrH+\"'G_/!s8Q,\"(<;Shua&^$j0?-\"9Vd/=T\\a,\"9W(2@06lA!s;C$$j0W5\"9W'T\"2Fs?;dfb9\"p4s)!=T'5!<`L5+9R],\"&?f;#m122!tbVI!s;<;!uV1`\"0_n13!0I@9;<N6$'QE0!s8WJ\"4./Q4\"176:8J%I\"&@YT3<N$q\"$m#K\"#3&?!s8X#`<.gs!<`Kb+9Ru7!s:Oc\"&?f;5m'(K1!g+*'E`U_Gln-k\"0_e.!>GW]\"*jtN9mJ15>'U5&!?_L&\"p7Vs\"&T.qh#pj_:;m<D\"#pB[+9;TI),hCT$R>f\\\"&o@)!s&f4#lt_B&H`UI\"!@]-\"p6A1\"7QI:\"2G$A!=T'U!>GWe!<[lR!s8Q<\",R%$\",I0a;i(MW$O-\\8Gp!4A!<W?*\"*\"E_!s9YJa9;YH'E`=WE<?;6\"*)Bc+9S8A!rrr6!!!!%*>K_8QIl<_\"!@[g\"!@[g\"!@[oZOOMJ_[lhO!snu:!tdR#!s:jl!s&B(z!l4oC\"-qLA+9NG_+9NG_+9NG_'*A==#6PP?((gWN:n&,n#`B5o\"98E%!!&58\";pG0!s9+7!<_is:BL^h#?'k&gC(%k+9MTG!.Y(MzSCdre\"$cr2\"$crIM]D$m_ZKua!s8Q4\"\"@.t!t/$F!s9eN#m122!sq%$!s8Q,!uV+J\"!Jch(]tl_5Q^ujz!YpCiVq;+p\"-<Nc+9R]+\"!@[W\"\"Orc\\,d]S&-E%+(V:[A(^1!Z&Hr7K#t4ps\"!@\\b\"&?f;&H`ge!<Z*9\"!Ib+!tcAFSHB0#9aLh$3sbuk+9PFB&@)<=#r2eh!sJc5!?_Iu\"!@]-!<ZR5!@],n(]sa?z!1_[E+9N_g+9N_g+9N_g-]8>T+2\\3u'*A=u)$9sA\"9Tei\"$crn+W1Re$j.YX+W1kd#oOU'\")%d4!s9D@\"onW'!!5JVcI`7B\"7Q<n+9V*6\"&?f;.0E>A!uV1`\"3:QH$8FQ[\"\"?7,\"$%J+fE)-^+X)O?<Zqbm!=T&Z&J6`\":.7/F:<`r.\"!@\\j\"'Hit!s&f40bG!X\"!@]5!<Z*Y\"$m\"p0`qM!`<.hL+9T+S\"&K(S0cT<XV#r.h\"1SC7:;m;Q!s&f4+V>;8\"!@]5!WrH+!so&9!s8Q,!tbVI!s9YJciF5D`<.gs:;m>r\"'Hil\"!@\\2\"!@^8!s8lb3Mcg,3Mcg<+9VB?\"'R\\ep];Q?^]FTWa90Zl.3J_S!s;=$\"$$]C3McgR!s:OnV#r_$8-:m)![%Rn\"\">D\\!^Tj)5sZtd3B9k;\"$&b0D(-P)\"?AIl3B8f:\"/l;(4tEB@K,>O=V#qk`\"+UIU!\"&]+!!!'@)8Ol-+9SPC\"!@]E!<WoW.0E?J\"\"@?K\"#(<0\")n?+&`<Zr+9R]+!s&9&#q8uQ\"3:Nm+9T[c\"'-Q_3>\"7p\"!@^8!<W?#\":6LWr<*]e,r$k<!?_JH!tc+O\"!@^(!<XGHJ-,lj'*A>3`<-t[:8J%9\"!@]=!<Z@G))2^X+Tihha8uHGV#q88+9Ok2*'\"<S.67>03?1U&0e#]m\"A'^<Qi[?s)-Qn@&NL.\"&P3Q:+9T+T!teZR\"!@\\r!s9Mt#q7;Xr<+h^)+\"3(&MXRo&O@9:+9UO&!uRdTgD9Aa=JZ*R#p9<m!rrf2zn(7ac\"5j=b+9UO*!s'AD+\\EUq5Tg0]!<Y&\"!tc+g&Ha-XQiR9iA-3uI)'P@J+9R,p\"&o@)!tcso\"!@]5!<Z:'!s:jl!s'A1!i5u2&J6/g+9T[c\"&?f;+TiN0#m13E\"#2b;+b0YF0a!dE+9P^J&Kq_g+9Ru3\"!@]e!s;5d(Y],B#$+T(;#s&e=ZoVb;'5ss!Ws$3+Tihh\\,c[4,QgmU&Qo2J8RV],;$-n.;'Ad>>Z\"?5;(3pp1]pT)+]2);49J_/\"6]af:]hjQ+9T[c\"\"PMsa93UfE!&6P0e!\\`+Tha=\"\"=7M\"#1TP&HbeI\"$m#K\"#7:d!@.aj&J6Go!A\"=-!A\"=5=X,'l!Ajm-.Np5i+9RE&!s(Ld0if_X.02g=0d$R[!s8R'\"&W)Z;,L%b#uMfIn,rhf3=.tP/-AIE3Cue:8I7s2\"/l>)9i42Z>S1+1\"E[LD9j'bb!IOuX>[^c,+9R,r!s')<+\\EUq&0M(*\"p4l7!uV[_+TiT\"!s9YJW!*8?$NgJ3\"9T61&IB$l\"2G'B+9O\"o!\"T&0!!!RZ6(.nQ!?m0uXT>g1\\cJB(E`&D1U'#E/!L).=(^gEJ4:),m63@;j0=r.G)>b!g!rrE'!rr<$!!*LofE<<!+9N_g+9N_g+9PHX':TEb#9j6X!so&3)$'jB+Y3^7)#sj@!!!!\"&ZOCc+9RE#\"!@]%!<Xhq\"1S@S\"\"47RRgkhfo*/.r!s8QL\"!KEC!s:jl!s&EB\"$o]b\"$lqr\"\"=6b\"#1#_3<KHf\"\"@!a\"#0m;\"!J4\"!t,2m)$9sG\"!Ib2)$9sA\"9Tei\"'>Y\"3>k+T#sf+F\"%WM:\",Hs[!\"&]+!!!1W!I`r.joK2&fE<<!-j(Ro-j(&3M]?eA.0DgX\"4.&N(`NPZ8-9b!!?_K#!<Z+\"\"\"?Vm`<-\\l.4HuL.E)B<+9Q9Z*rQ3j.6Sh'+TTI`+XnN9YQ4ho+iONq*rQ3b+[[Cr#t-5]!uW3`8-9h\\+Xp1h\"\"@!a\"\"=<p!uM,8V#r.K+9Ok28-::X+9S8<\"%4<O!tcUQ\"<eph+X&9t.4GQn.4HD_\"5j1^+9TC[!rrT,zYh9.%\"-<`i+9R]1\"\"D+rRh2%l+9R]1\"&13f0jHFV.06LN\"\">>pYQk8*eH.`5#UoiX>U^g>!Ls/m.1mFP!tc\\:!t]b\\5nP83!tc\\R\"!@^8#Qk)i!uY>M&K(U;!uY>M&K(UC!uW3`J-?$L+X&iX+[H290`qM#\"$cr5\"\"=<QS,i^@&K*;*&Ks.:+9T+T!s+>]\"$$W9!s;dW+X$lV!<Xb_))249\"2Fp>&KsFB'd4_l!Mf_u;&)qO;'5u1\"Tr!Q&K)-X!uV-(!<XK,.0BYa&MXA1\"8Ds#).<UL&Ktij&Ku,r+9Tsp!s*3?)-dI[)$+g])'B$s#m12Z!uY>M&K(U+!uY>M&K)\\nO9#Fh+ThfIS,i^@&K*;*+9T[j!s;[.!tc\\b!tc\\j\"!@]-!s9,Y=T]6Z@07BM!s9,Y@09G:!t/$n!s8`0\"#3R$!]^?*\"5j1^>R:u[!E9.=>R:u[!F,^E>R:u[!Fu9M>R:u[+9ShM!s&f4+^?0&)$(ER)-dI[)$(]Z)'B$S#m4''\"'HdG5m&>9!s:7YMua#@+9VBD!tcD*!tc\\:!tc\\B!tc\\J!tc\\R!tc\\Z\"!@]5\"9T5ZGlpuZ!uk0)!s8`0\"#0h8!<Y>,\"\"=<QS,i^@+9Tsq!t[3i#s/_$!s&N,)'B$s\"Tnc.\"\"=8X!<Y&]0bGj$!s8Q9))24*+ZTW:+[H290`qM#\",I!\\,6K@s!Ls/m.1mFP!tc\\:\"'-Qg5q4$L+[[DE8MD;b+[&Co8K\\,n#m1b_3<Kj:5m%]B8HTPJ;$.pC\\-)n45m&&1!s:7YMua#@,6K@s!Mf_u.3J^8\"'c-E)$(ub)-dI[)'B%.!s;d7&K(Us!uV,m!<XJf\"5j4_*'lk^#VcD`!K7$]3?nVT!s+nm\"\">>pQj*Wm&-)\\1!#O2eC!m%Y!WE+O!epc6!fd?-!KmMM!h'21!QkGs!T!k>!>URpScYVfp&VSR\"<[ec!s&f4#q$#]!s)'t&N^j4!s)@'+WpkH!s(4\\.03ZU0eb%*0`bee0cVVk0eNb7.j+p\"!s&f4#s8Ls!s')<#lu\"J&HNRJ)'B$S!<W?J\"!I[r\"\"=7-\"#0g=\"$&%i0f`A])$9mR\"!I[j\"\"=7=\"#0g5\"$%J+p]1Ht49Il'3B9B(+Tirj!s8i1'E\\Xa!uM+_\")n>OWuHZpdguKdz%;KGd0h#u#G'[;?JcUT,Xk<h\"\"2G0E+9TCb!s!rjlOoZp:9=_?\"&>ZqGlpgd!J(7R+9U7$\"&@)DR0!Ic`<N\";\"&@q\\W<*/seHE,Y\"&>Bf\\H2jU\"6]gh:8J3[\"TqNe#Oqs\"+8#[;q#qlCL^=/YSHLAD+70(20d\"@9\"$',1#!i>d`;rO4+.WQ;;+jb`SHg8>p]Uap]`m'k\"!;(Vi<)j*!pKdh+9R]1\"&?6._#jd7]`H4W\"&=gWd/sIn\"3:KF+.WQ;Ylm_)\"L/+.#>X([\\HE\"0o`N#5\"&?N7aTM]@r<1LN\"&;SD\"9VE\\\"lTRd:5oD@\"9VE$!q?Bq:5&rK\"9TbKkQ1i.%0M.b:=TH'\"Toih\"-Ea0\",I$]:?;\\J\"TqL_T`kNnblt'M\"!@]e\"p5t'\"p9D]:>Gr-#6R_T!KdTh:;$du#6R`o!MK`##6Uq1!sSi0#q$#]\"&@AI_#a^6IE;Nm:6bq/!WsPIciaGGeH_cM\"&>ZnW<35t`<3@I\"!=WI\"1\\LV\"6]af:5oFN\"p7X!#,qe/:0\"P'\"!@]U#m3rA!ndVW:;$_f!Wu2o!pKag+127SnH)Ja!Vld!:6c'8!s9Vc\",R+TK`mM?\"&A4aR0*O6\",I'^:@//2!<Z)^!ndSV:<`n\"!<XFO#6X2k:5&c>!<Z)n\"o/0$:>Gu&!WsO8\"TsS_98N_,!gNs.OTGUe+9OS*:5&jS\"!@1?\"(=sl\"_e&]!uM,8]`Y57\"&ALoYlOr%N<cup\"&Adu_#XW[Plh-1!?_K;\"TqN=\"L/+4+6<P+\\HO(_!<^.A:=TQj\"TokL\\-E+2SHe<_\"&:04\"p7UXq$$pD\"/l;(:8J'_!s9X9\"U\"Q&9DJ\\c\"8)gmo`TgK\"!@]%#Ql0N\"U!-U+0>YJf`b-Q#N5gg+9Q9Z:Ak9O!<Z*)!KdBb+.WQ;R/osK!LWuM#>UNfT`G6<\".08p:=TN)\"9Ta:\"Tski99B@>\"LSA-[0)g\"\"&A4fT`bHmV$<n%\"!@]%!Ws)<!s9)q!sq%$!s9Xa!Ws<5)&_fE5fEmE&Pe;f)$<X9!?hOf\",Hs[+\"[SG##:EdM$=&(SHT+X#\"t'_OTrc0:;$k\"\"p5tMYQP&'r;sM6\"&=OP_$1!:Pl\\u2\"&?6*d09\\Jh$)I9\"&>Bgi<BB,\"7QKs+9TCb!s!KEzK&$PP\"1S@6+9T+S\"&o@)!s/<&\"470@\"471C&g.:d(BZ28!X\"6++9U7>\"&&.cq#\\eB&Ku]-!ti?NM$!i&\"(23CklQtL!tk>1R0*ODJHH!!+9R]+\"\"o-,\"!\\oji!oi$_#])h!tk>1M$!h\\oE58Y\"&0Bt!gs-5\"+UCS!<`K:!=T&J!>GVZ!?;1j+9Ug/\"'hN#OTCjN!OMk0R/oCC!<WEcW<!)'+9S8?!s,J)\"7ZCsnH%SLklCgl!X%Zf!PAI9nGunb!T=(D!?_K[\"9T?p!e:d`&a9=Q!Ws%&!KdEc\"-EWe!udR/!s9YJ\\,la5,Qfb%/-@n,3AEMp1]p$<5qtY+49J/L8MNd;6j$:/\"0_k09i3WB!DESu9j'2R!E9/09jobb!F,_@9kc=r!Fu:P!Ghj`9mJI=!H\\Ep!<IQMM#e_$QimLcM#f>f!BZDE!s8RW!<\\_j!K7$]T`H8<cijLnjT,JJ!<N*!\"7ZBm_u^&:!BYi6!s9YJ^]FT=quHoQ!B]6@!s8Rg!X%Zf!Ls2nnGunb!T=(D!<Jtt\"6fh/\",I!\\!PAF8YlOmD!<]k5!R(QH_#Y*>\"3CQTRK3N<!?_L.\"9Vo&!KdDN!<JDc\".90CR/rENSH8h^!<\\_j!Mf_uT`JDl!KdDN!<K8&\".9/jMua$S!?_L&!<WAH!X#+t8soaS!e:e(\"4.5S&V0tN!Ws$s!hfYt)4:O.\"!@]5\"p5tMW#PmIq#]LVW<3_mYlb(?q#\\)/\"!@]5#6S#+\"6fld!s/#q\"0hqkW<9C-W<47F\\-E*RYlb(1>d4C)!N?/Nq#[Mtf`E8up]^g4W<;qt\"!@]u-3GN'WseM;<!*4)!Mf_uM#pnK+Gg0Q!?_L>,QfRE!X\"Mn+9R]E\"!uV%d/pg)+9Ug5!sJN)M$&S:=X3G<!s,b4\"8N!(klLqh);tW!\"'4(Vi<%[6+9R-\"!s+Vf\"+^OWquhQQJHGqS\"TsS`+9R]2\"!@]=&d&`n!P&761:[Gg\"!@]U*s5XZlNNIj+9Tt$\"&8RmJHCB)>_*!.!pKb/\"5k:(&V0t^!s9./\"0hq1)6!]?!s.0]\"0hqSYlgs-^_S$pL_9e&R0*QL'-ICu'E_;:!s;O*e,dqu\"47/P!s+Vj\"5*_u\"2G6G.e*T9!ndWUq#]d^q#UTh!X!uU+9UO/\"#pC>\"5\"q$S-B)S!Wf)$\"6fjfX9Jds![%T4$3NHe!eCIL![#Yk\"+^P+!t0qf&W$V3!Wt\"V,DcL7M$(!a!s/<#\",R+Th#riB\"&?f;R0*O6\"1S[?4+RJ9\"$k*4q#Z*L>_*!.!r2n&JHLH)klMI-!Jpm\\&buKj!s9YJcjU!gM$'^Z\"\"o]<\"!\\oji#i+sPlmEV!tio]T`YBLM$!i)&Wm-O!s8X^!s8X1JHLH)M$\">5OTP[t_#g#,!tjc!T`YB>\"6^*p!V?KsR0*_O!s8X1M$&;2&J;h[M$!hlq#ZZ\\\"!@\\r$j0]/!X$LL+9TCk!s/<'\"7ZFJnH&dp+9V*<!s.Hb\"2P%2\\H9SKn-C-=i!fc#JH<:_!thd>_#a]V\\H2j8+9SPO\"!@]-#m1de!Vld!1ALtR\"!@\\r*!6hI!X%?u+9UgS\"&o@)!t]2LM$#i%!s8W+Mus0M!tZ@QT`\\Pn\"-E\\R!tjbuR0*O'Yl^U$!ue-@!s97*\",IZo/(\"D#i#!R=&-FH1!X#A:+9V*>!tpFl\"0_tP\"4.8T)SlLX\"'iYEW<9[5+9RuC!tio]q#UXRq#UX#+9Tt.\"!u=raTAso+9VBL!tcEm!Ws%>!mq&O)9Dp^!s.`j\"47/m\"2GEL+9V*=!th4.nGr^mU]CRk!^?,TJ.J=T+9T[r\"'4(UT`Unh&YT9Z!<W@]!X#+t<q-3a!hfZ<\"+Upb+9TCr\"#pD1!oOOhquHoI!YMC5f`D7N`<5'#\"!@]m&-Gl6!s9.G!mq&O1=6.*\"!@]u&-EQM!s=Vq+9RuH!s,2$\"8N!$qulfsq#VZ@J.2S]U]gkr!X/E(q#^?n+9T[j!tg(bJHGudq#ZBT!uZXl!s8Sb!s=A^8q@)$\"5k:E\"/m%=&1Rd]!thL7T`YB>\"2GZS&^^X,!Wt4*!WrNI\"1TZ[.a\\=V!m(Kn\\H;!s_#dZr!pKdF!Wi3#\"6fkMi<&6Fi;t,(^_6eNoE#-*!Wi3#\"2P%%_#hFSR0\"AM!gs,+!Wi3#\"470;d/qDkaT;Kr!s?pP.a\\=N!l4p\\\"1SsG&a9@b!WsPIJ.;Y^quQub!\\3F9klTfF<p9\\=!pKb/\"0`F@&a9>$!s9.7\"1\\L9)SlLX!u/!BQk9E>Rg$DFb8^Q4\"p;C<:0#+4\"'HkJ!s9:;\"*(:B:5oI_!s8Sj!s?(9;jd_,.j+rh'E_;:!s9,YR0*O'T`Uni!te\\8!s8SJ\"p;+4+9RE6\"%WN^\",IR4\",I]p&t&h(n/WVRJ/JFie,f`?!YOYtT`P<XW<*/(+9UO:\"&K*A!m(LBYlY\"P5H+\\d!ueEG!s972!e:a_&OEZ'!tgXs\\H2j6Muj*t!We5]\"3CTe\"1T'J8->OfL_:g4YR(D2!s8WJ\"5jIf!K73bnH(K9!WrNI\"7Qd&7N8$'!tio^W<35u!s>M)4h1X1!kA@E\\H80#\"!@\\r%Kcam!X#t7._,Vk!gs)jliI:*![%Tt('=T=!X!uU\"T/CR\"+^PTq#Z*Lq#USe!X!uU+9RE:!s/<&\"47/dd/q\\s!s,2!\"5*_VKEVJ:![%U'(BX\\s\"U!uj!L*`inH&`]\"U\"Q%\"T/Du!r2m?\"-=<$\"T/CR\"+^PEq#^?nJHJFFq#Z'U+9SPS\"&8RmJHCB)>(HbXQjFl;YR:OU\"4.8T&^^XT!Wt4R!WrNI\"3;\\h:$D_1!q?=_\"7ZHN%Nkj=!u..*i!BKb!s8W+liR?X\"%EZd!s8Sj!s=qn+9SP[\"%FN'!s9/\"!LX#l&ZGf)!s9I@!s8WJ\"8E]88-A)Xa<Mf0a;>!eR0'Vp\\H3AR!gs)l!Sd_Y\\H3lUJ/SMR\\H:t-R0\"K5n.l*s\"8N#V+<Ud=&Hc/\\klLqfS,rf_!X/E(nH/4^<p9\\U!pKb(i;s)`+9Tt/\"$u/QKa%AW<oF,E!oX1]X9&Lg!X/E(klU)N<oF,E!oX2]f`L+6f`Fpf\"5s:`3!7P0n.&D\"!s8R_!X$gO!JCXZf`E8uYT!ZF`!$8%!Wg4C\"6fjfS,rf_!X/E(nH/4^!Mfl$q#VZ@i#;b$qulfsq#USm\"Ts;X\"T/CR\"+^Os\"/$P78-@NHcl!r.W\"/u.iuOlu]+kAE!<]\"s+9S8J!uIp<OTGUcli@3n!^<jjJ.JU\\+9RuG\"!@]%'a#&Y\"472Q&Wm1K!s9bMaTDVW.EMYo+9T\\+!s/<#\"3CWGS,rf?\"&7/FW<:NM>gWYa\"3CWf\"/$Y:!W2s#aTDRV!X$gP:!j'B\"473Ud0%2eaTE,(aTDVWYliAU!tgXtf`M=$\"3CWI&Lkg(\"!@]m*!65;!X#\\09sFf\"\"0hq/PQCrt\"&6<.W<9[5!OMn1_#mEJ\"/uC=!s/<#\"3CWGX9&LO\"&7/FW<:NM>gWYY\"3CWf\"8Ei<&]\"Rs!s9-t\"5*bY,6Q$i\"!@]e*!66.!s>e0&<[%r\\H2fU\"9ZIA&\\.tb!Wt4\"!WrN:+iscf!Rq5Sd/m7g!ZMdb+kZo!+9UOD!tcum!Ws%>!l4p?)T`$_\"![oY!WsPIkT0g,g]R`<!`RbR)\\Wf,klLqfj9,ST!`S=b)\\YaEaT?u4+9Ug:!t`$E\",R'j63E>O&:sobR0!E=!s>4u+9TD%!s.0Z\"/u>qYlY\"08-?*un-C-=^^UArd/jF>+<Ud]&-ELfnH&e)R0!*b!tjc!JHGus\"-=Z.;t0o.)b:)$!oP1D\"-=E'*:X+#!r2m8klLqh!V?NtnH'!T!WrN*X9&Lg![%Tt+p1dH!s8R_!X$gO!Sdh\\f`E8up`T_?j95YE!WhWk\"6fjf]E/3*!X/E(nH/4^!PAI9q#U]s\"Si,p![%TD+Tj\\+d/reB*8ptX!pKbef`L+6f`Fpf\"5s:`+9Shl!sJN)klU)N*8ptX!pKbPklSO%que,E\\0;#\"\".95n&X`]g!s9-l\"/,f!&Wm0p!s9YJp`fkQi<#,D!uZpt!s9/2!g*Qe&b,pj!s9YJcm/])&d.q2&buKZ!s9._!f7!])1_kl!tk>1M$!i&\"/$k@,6O>9!tgq&R0*O'OTV9Z!tg(dW<35I\".95n!UKmjaT;M@!<^^N&ZGib!Wu3:\"5s:`+9T\\1\"#pD1!oP1=OTP[f&X`]g!s9-d\"/,f!&W$Uh!s9YJp`]ePd/f(*\"#>]7!s9YJQllJ3bQS+5!Weem\"7ZEqqulNknH&`]\"U\"Q%\"T/Du!r2munH/LfnH&`]\"U\"Q%\"T/Du!r2munH/LfnH'Tm!WrN*S,rf_!X/E(nH/4^+9REH\"&?f;i;s*@\"470(<p9\\U!pKaeX9A^r!X/E(nH/4^#iPge\"'4(Vi<%[6+9VBb!s+>^\"47/N]EJDj!Wg4C\"5s;(\"-=f2.u=?1fENH#O:D@l!s8X\"R0&KOT`SDk!X#),+9RuN!s-mT\"7ZFJnH&dp+9O;\"!'L;^!!$kq\"6fm#\"2t>t!f6uP\"(ekAW<0U2=a>i+ENoS=!K@/C!hf[t\"7ZFE($u%`!mh#iV#o0KSHAHbd/qi![0,XoPl\\Dso`DZ+_#[!(\"3gq9!lY8T!ATuCSH5hn_#jQ9<Ik8>!e'S>q#[f%W<%\\Ri;m6+!d,[*!J(<s!_ktK\"2+cd\"5*e4\"5s<X!UTt\\K``VM3RIka!Mom`!r2lU!ssMZK`XF!\")[9)2%aQ-\"&Y$Yh#X&KPln,iblOou\"<[es!<XGHJ,o`a8PoQl;$-nk\"&[tW+9T[c\"!@\\r!<WoG+TkJn\"t9XLh#fA6+9P^J#U'9P&7P_j&;gJj0b=Zo3?SF.!<Wu;!s9XQ!<WX$#mljt+12+O&PE]JN<C@+3!0^q\"$mJB\"%aU;&-EM9;$/RN!s9YJ&-G6$!s(I;\"M5]?!WWT.zY1Nk\"\"+UCS>T!h[!A\"<b!=T&J>T!h[!Ajlj!B^H%>T!h[!CR#%(D.5]+9P^J!DES5<Y62]1IMN]&IB$O:BL\\23sbuk!<`K:!=T&J>T!h[!>GVJ!=T&J>T!h[+9TC[!s'AD&HN:B)-e$c&HO-Z&HN:B)'B\"e\"!@\\r!<Z0)!qQfs$3150!!!!+`W9er!R:_o!S.;*!T!iWL&hu>mV'qJ7G^8LZilZ^MX*JupI+*qN9WXc>XW(4,/$2@>b5`XfY]pIO$Jm@CrnmY\"p%QSO0h,jX@t*7C[+-M0KWUS.*t0nL;/T,&_37P>u#7>+:BLW>6(YWBYC<0%Ala'GRI&lEM]B3R!T/5,RTphc$#n]ScA`j!!'6I^j?B.:_uoPp.AmJHP:3s$\\SJg>BD6jp#i<qeM55:]Uf*'!!!!a<5<hikrHOIQYGJ*A*X4(Yatgpz,/BcMzJ4RJIz!!$BAHPD#>?7\\$.WsGVlNWF$@ni=L_q!hp's8W-!s8W+jz!!\".WScA`j!!!!i^n(N+!!!\"L9Ybu\\`m`CW[\"1ANHNbAh`dLjYz!%=O+ScA`j!!!\"?^n(N+!!!\"LG//G0/&kP+9Z$4hz!'knHScA`j!!%OX^n(N+!!!!aI))<Rz!'n>kz!$H^*ScA`j!!!!o^n(N+z;8Ab'z!(+J[!M08k!!!#7?,3$3zJ4%,Dz!!\"RcScA`j!!(qr^n(N+!!!!aF24@Iz5\\\\$*z!!\"ahHNmhN$u^8FScA`j!'j-35b7rUz.):01;4[afz1;IH]g].<Rs8W+jz!5MFHScA`j!!%OY^h!q,s8W-!s8SYjz^fA1Az!'kkGHO]()X`_MnCjI!`U.qA/#5JW#D4+j[#1\\;rP^aL@z!$H0pHOP%/m3*%Mp%+pc*6OiQz?u!KKz!7J/<ScA`j!!'fE^n(N+!!!!QHbc3Qz!)p[[\"i?^*P*1/mF^F_t\"/2X!i#ET[\"`6Apn'b3hO=,Nr&9+17[Ee(c=?DNpo!R!.QehM<,$G#0eb4H=AfG&Vlq2(?NTc$05$=uG^h1*Z+Pkh3*]hGjV1;oX<o]bOzY]@Nj_2A9ms8W-!ScA`j!.Y:%5b7rUz:r&Y&z^jX\"iz!'k#/AMqj7s8W-!s*G)a6.?#cVtAZEdX)6kDD8TZcWug-z!.[k\\ScA`j!!%O_^n(N+z6bo8nz5Z#7fz!!#a/HP.kJpNr)=n.,,3^Tg8QTJhn+ScA`j!!(Ab^n(N+!!!#7A\\al;zi+p-\"z!\"a=hScA`j!!\"-L^j?SfAFN/>*0g;o!@(X&jiX.pz!)(+S*p([9KTe,L,>`]:>I`4m+;loR:W]$LaKFh#Se\"Pez!!\"^gScA`j!!%O;^n(N+!!!!aA\\`Wq^]k+BScA`j!!%O9^n(N+!!!#gEkn7Hz!+*I4z!-!+sScA`j!!%Oc^n(N+!!!!aDnqqEz5^1\"j$`\"\\`H7hT\\m9b2pScA`j!!!\"5^n(N+!!!!aC;>0%&V8$IT-5`OHNrKmHFU4pHO>*=KC?65#7Zp>ScA`j!!%OI^n(N+z*5J-GzOE/..z!!$InHOY[!oe[?\"*t>^g./6`4z!!\"XeHNc7G!WJFWz!!!;?ScA`j!!#8j^n(N+!!!!aA&+Z9z!'e8jz!$HX(HOH&fAP0s%,l:89!1j/j!!!!QH,-!Oz^fS=Cz!$G^cScA`j!!%O8^n(N+!!!\"L?bi65zY^+$Uz!!\"pmScA`j!!!\"B^j?4pOrkh/HNa$C=2]Fh%=*1Q^O$/&'+:&!JpRkt]u[3&GVI/Op4do\"n&Lm[.`Xb\\HOTJcLYg?ofD3&l2%,uUzi-<%a#RKrtJS4%+2gZ+#URf*('JfJ[<=t;W?L^4Nz!&/Z5HOo1b[BNMeM`T=e@EJ>e6$j\"*Sf0KqJG6`&GnQ\\Kz!.Ve2%H+G;0n+ETD4`-#'(9C;qZ$Tqs8W+jz!!#-sScA`j!!$DL^n(N+!!!#gE56f=n/FOQ6<kMRSpIaH%[>G`,+bo.]?SFD+8gHl-\\C3b8<\\B:=e5Tn!!!\"<Ekm#;WTfrc6nPqJjMLo@C\"r%=0L$Q\"q:M8=zJ4[P')r@OZmJ$i\\!n?S3-nn=+%;tH$.2[oVL^bOIAN.p7s8W-!s*I!H:GSd)nCW>FD;Y?T*&A1cU6IKU<o?.tiEBJ%TB(1m.S6&Ybr>O7%Ir,,lW*[fO_%9Y2U`NSJ0R&DA]7'/z!.[eZScA`j!!&[<^n(N+!!!#7G/0[Lz^j3_B$KlGmA-bXSq%s9^$pCqiB%$Ft??1JT3M$3N!!!\"L;o!_d(r:3GG83\\3gn\"KGz(r2^CzJ7QH,S`0VKs8W-!ScA`j!!!!G^n(N+!!!#7;S\\k(z5Z5Chz!5MgSHOE%li(mVdT=B:F+J&Q5z3l%<ez@!]V[z!0DQCA^.(Os8W-!s.02j!!!!aCVZMAz!&ME%#/C3<s8W-!ScA`j!!%tD5b7rU!!!#3dQjB(z5^:(k6-a\\srO<,@9$=&t2D.u+.5^lp9FHljG5E^$Pht\"CY+nnb_2\\+`ZZjAK(fViQ%iNJPG49C-;9)5nE4N([Kn5fq!!!!a3m^-`z!.\\CkScA`j!!'fA^n(N+!!!\"jeNeHcchUesjSF313kX+8!(%g<r8sRNzn9D`q#I8qNM7>a>HO.$h1i6:O1d@Q3z45W;M#j@E`;[3(U3dV#@5IL\\GHO)p[3B5>&9H9W(z!(t%uz!75f&AbFgXs8W-!s*Fm@P\"N93#.aAl$t9pBzJChk-ScA`j!.aj\\5b7rU!!!#7;o!_c1#`ccbUX8&ScA`j!!!!V^j?B1IDd\"%Rb5oCAK1%:s8W-!s.02j!!#:SeNf]+z!'\\2F%T5RZ4Z3!r>pFfN:t@_\"z!)RmTHftKB`]-8+1;[<Ul5+`m::P8-'BaH+[n;I.Iu:1LS*nNe2f[n8;jmFB`EZK3H[d42o?L=^W$c[<1O\"UAqpVf\\F?._Tp6M9BJZdb-,[CV:e`IElB0pK'nkNaJO2&Xf583#*dUBSf\"eD\"4,UE)'kJ&',\"2uHDT*Ih+C\"c>@%^r1c[S_j:9(&g#mRlVCQ#GV,A)dn*[Lbg='fomBj3r)-LH9g'Dn_0(MuLCE-Z.?>6]:!+[dY0j0,c+9e+QdtFrVN9%XpDWUX,5J#7\\')UUJ$u:sSF)>:pA9pSB'S>2guX#L*.7)'SK]ScA`j!!\"-N^n(N+z2o'bH:>T/k!L9[H&=rk%!!!!ABu$;?z!'S,hz!$HF\"HOcC.]>O0Yif:su5P=BJScA`j!!!!j^n(N+!!!!QF24@Iz+E,&,AD7(`s8W-!ScA`j!!%O\\^n(N+!!!\"lG/0[Lz&:D9bz!!#F&ScA`j!!#8k^n(N+z=MT8U(sHI@:C^BGr\"p<pD@5cXRTd]EWC!GW7>RQdQ_nB9]&Z>*6hOgl](iq.%1CQfIW^20_dCcg%kU*hF,WN$agP_j2:DllL<b,T455%A<58R_GeU(MRX52=[I!mTScA`j!!!!f^n(N+z._qVUz5Zkgnz!+9<PScA`j!!(r\"^n(N+!!!\"L:r&Y&z:jTpKz!\"a+bScA`j!.`/-5^Nb(QL,4!2d^n<>6!ot\")^HE(jc]o2PJ$r9o3?k;I(;XHO>NS1D5?5a(DW_ScA`j!!#8s^n(N+z35D*czi-iCf#W1HAiJZ+6N1L\"L!!!\"\\I))<Rz@!'1qX1/-/s8W-!ScA`j!!!\"8^n(N+z42@Efz^hCMp4/i2Zs8W-!ScA`j!!!RY^n(N+!!!!qFMOIJz!$o@OzJ;DcAScA`j!!!#g^RbE*!!!\"lD8:K-kaX\\R8)5$fil:5;^L]5#s8W-!s8SYjzJ4@>Gz!5M^PScA`j!!#8_^jA,,.<J)>/nUaW9,X8\\Er@d(K[SFkW4lNAa.3,CnLBcK$kGGO'1nTTCU\\V\\:rO\"+5/![`K>VTNqORZe!!%OM_Ea[mzJ4m\\Lz!5MpVHO174>m\"P_3N0ccz!76*YScA`j!!(r!^j??4\\SCC3o8hCmz!75u+ScA`j!!(qg^n(N+!!!#'FMN5,m+f$58\"K\\\\z&AXk;!%>JnG6>^/$.Yh>JThf-:^Wcoz@\"#h^z!:YHQScA`j!.a1O5b7rU!!!\"LFhjRKz!+N`T%^l?:s8W-!ScA`jz^n(N+!!!!a<kr9?p](9ns8W+jz!'jW$ScA`j!!$DN^n(N+z;S\\k(z5\\.[%z!\"aUpHNgD^1]rZ-z!7621ScA`j!!\"-P^n(N+!!!#WEkn7Hz+D/E\\z!.\\q%ScA`j!!$tc^j?Npc,lGM+SU=eFe?PNScA`j!!$tW^n(N+z>elp2z^f8+@z!5N-\\AVd>cs8W-!s.02j!!!\"L<kt:,z!#35?z!+96NHO3dWZ,=:uR:@&)z!8r=AScA`j!!&[5^n(N+!!!!a@DJH7zTPM?7z!!#$pScA`j!!$NC5b7rU!!!\"L5errkz!-#`Fz!!\"jkScA`j!!'fZ^n(N+!!!\"L:;DegScA`j!!\"-S^n(N+!!!\"LEkpR`\"2ELl+9RE+\"!@]%#m2:P(]tc\\0`s>q%l)$(&HMn73<K@<2VeQl4W6$W!u1oo#m3s*!uW3`?iqDO0`s?4$o-!03<K@<2SB>MN=ca'!<Y=a\"#2^I!\\rLE)DM<r2\\Z?3:9=ea%g.ak)$9s`\"2Fs?+9T[c\"\"46R0fH]K1#3$E\"#0m9jT.+/%nQj*0fJ+o1#3$G!<E9_!s:89]b<,s#9#<!\"53c$\"0i4C)1@>B3Z/#%:A#8<\"!@\\B\"!@]e!WsGF0`s?$'/B.j%g+Ng2Pg^7eHl`g0`s?4\"#8=4%g+Ng2SBST`;q;?!s:I3!AWC7*<S\"u2T5eRbleUZ!<Y=a\"#2^1\"Yk-<0`qM\"h$4$\"_?'<?+Tjda\"Tnk#!?;1Z1)U/r+,p@))70F@%3Yfn)$9tR\"2Fp>+e&\\j$f_C5\"/#c!*<S\"u2MDJmeHlfg!<Y=a\"#2^i!AUDT)DM<r_Z?#.+TjbC!s9YJTF(c['E]4JKb,C03Z/#%+,p@))'B$K\"9TbKQj!R4\"#0m9r=UjX\"q^k:\"$$Gc0fJ,+1#3E[0`qM0V$dAC2[fd3&IBlg,6Jec+9P^J+9VBB\"&@)Q5m(\"NjU+:#3<K@KXTq-P:@/*K\"&_G($UG:*3<MOK#=1@FeI\"SE;F16g5n=&X\"$lM[5rfMX!<Y=a\"$&9)#<A%V)E@m%+9R-!\"!%Iu\"#fNU0r4pl\"#0m99ei1K-j'Q+2T64^eIfLr!<E9_!s:89h%DGr$Q:`%!s&N,aUYl_&]G%gWrWMM!sQ:?!s9YJp]gml!tj`\"+9RE*\"&ALs5m(\"NPmfr!\"$$HK`=YBr&HMn73<K@D2Z3b=SHg&n!s9YJcj0^a\"#0m9oaERo!>,>5\"$$Gc0fH-I0uXb#!AOZYb5h^D$3MCQO9l\"aeH/#=;F.]%5n=&X\"$i[q5rfMX!<Y=a\"$&9!\"?GiR)E@m%+9U7&\"!%Iu\"#biG0ng,M!<E9_!s:89XU[(^''''J!s>(p$NgK%!stV-+9V*:\"%!(l!?_KK$3M:N0`s?,&2Eh^-j'Q+2Y@V9h$+Gl!<Y=a\"#2_$&i&JN)DM<rN<,j`\"/uGp!uY2`\"-<Zg!!sVF!!!*$!!!?+z!!&ep!!!l:!!!i9!!#^n!!\"eT!!\">G!!#jr!!&ep!!&ep!!#pt!!#+]!!#ao!!&Sj!!&Sj!!&Yl!!&Yl!!&Yl!!&Yl!!)co!!%iU!!#^n!!$\"!!!&qt!!&qt!!&qt!!'#!!!'#!!!&ns!!$=*!!#Xl!!'b6!!%KK!!#Oi!!!$#!!&,]!!#Rj!!\";G!!&_n!!!$\"!!&#Z!!&#Z!!&#Z!!#^o!!'5'!!#Uk!!!0;%4q`(hUhrR\"'>XJ\"'>XJ!uM+\\\"#0m9jUX)b!>,>5\"$$Gc0fIhl0g-F0!s:F`=9BA7'&+Ik%j1s^\"\"#`)\"#esK1%c%h!<E9_!s:89]`Kq5!ZEcq\"!?%t!sqVo#7748!iQ3d&IBQ^n,WV6\"1S@6%g+Ng2U)Xb]abVT!<Y=a\"#2_4$o+\"V)DM<r$NgJ3+9VB>\"\"46R0fH]J1\"?jJ!<E9_!s:89o`d.a\"WB)t\"!='@\"1\\FSeHQ*n%2mt0)'B%&!WsPIciO:[\"#0m975<=!&HMn73<K@<2O+b,D&P,2\"-*DQ#q5sT)$:f^!s9,j&H`+X\"0_e.+9ShM\"\"46R0fIPg1\"?jr!s:89bl]\\S'-.00\"#eC+1\"?RN\"#0m9N=%E5\"t0QU0fF^m1#3$\\0`qM9KaKQj\"qLej\"#bi?0qAdd!<E9_!s:89N<M'8&K3A+\"31G5$3Lk^eHQ*njoM.Xh$_=47.go?\"p7dA!uhFH\"$&+K!s9YJYQ4h+#6t5/!!<3$!\"&]+z!0R<^!#Yb:!#,D5!!3-#!%S$L!$2+?!!E9%!'^G`!&OZU!!N?&!!iQ)!,V]9!)ERp!!`K(!!&>;\"<[dp\"!@[o\"!@[o!u-q6Ws@r,+9O\"o(^gEJ%#\"om\"%!(l!<<3,zzz!!!#az!!!!#!!!#kzY1Nk\"\"\"46o\"\"46o\"\"46lqZbdigC,2,-j(Ro0EY(8\"??Q^3OKGZ-8>T)5i!)60bFEe\"$$Gc0fJ,\"0nfZI0`qM#\"*anr!s9u1]b;jf%ika$\"#ct_.Equ-UBCT\"3<K@42U)FTr<sSn!s:Ib!soDCeI9h/%LE4>2[fcp2Zs3p%2#-6&Q98D'3>8<#sn^r!<<B1zzz!!!#az!!!!.!!!!;!!!\"V!!!!X!!!!@!!!\"W!!!!#'eP'n\"<[fN!s9YJYQFtM\"0_k0+9R-)\"!@[o\"!%K3!<Y7)#+5MR&h!haR/o4:\"doCN&J5$E\"$$GcR/o4\"':All%N:`9!s;<S\"$$J%!@\\*i\"p4rF\"!IaK+9NG_+9Ru3\"\"46RR/o4Z&\"*HP'+k6G\"$$GcR/o4j$CLq.',m8>!s9X9$3MFneHQ,T%1OcB$Rm2#+9N_gn,WVO!s=ql2SB9^!R1f\\!<E9_!s=ql2U)Yu!Ta>#R/mBl&R\"'!\"&@q`JH5j6Gln-k\"3:NG+9R]C\"!@]m!Wsd;!<WE^jU7IWK`W7sR/mCJN<P^N`;pPO!<Y=a\".90JPn'2_XUQ2:!<WEGN=H&9&QsYc\"$1]0\"0qq0^]FT\\\"1SF8:A\"pm!<Z6!!Q>_O!BC5aT`IFW&ZGf)!>,>5\"$$GcT`I'b&>9-,\"<*s7!s9YJJ-5s&!s=ql2PgVG!VHs`!s=ql2U)>l!Smql!<E9_!s=ql2Z3`G!W<TKR/s&e!ttb=!tZ(IM$6Y.$kWS:-%Q=(+8#d>+^-#kJ.Eb)kQ_1uRh>6%P7Jc<L]mlU]aC_>\"&c*!m16/s*<Vu9\"$l5cW<&[n&HMn73<KAW!B)O'!Sn>+T`G5t+9Tso\"\"46RR/o4B%[d?g%Zg\\l!<Y=a\".90Jr=YM!oaMh-!<WEGV$dBn$qLJ7O;T/CQj*Xf?)[i,;Q0]1#,qVD\"/,_t5_TTF!MKNh]aUk@\"&c*![0*B/-D:GB\"$k*7W<&[n&HMn73<KAW!B-J[T`LDc)PI06\"!@\\r#6PtKR/mCJjT_+Ro`cfH\".90JjT_+RSIQ54!<Y=a\".90Jh%H+Vblo#t%0H]GXTAU8$9C3MEDpQj'1`4FO;T/CkQ(c.\"-<Nc+9VBD\"\"46RR/o4*\"IT;(!]^>bR/o4b&X`[u#q,lXR/o4b&X`[]%hAc1!<Y6f!LWtb#n[1=\"$$GcR/o4*$^h$T',m8>!s<a]!s:HH\")5.O2UqnD[06h=!s:g5#H7u[!>%j*=V(oBd/b?lTF_2J\"/#r&-CFl:\"#ctgR/oGk\".9/l2MDd3!W<*l!s=ql2MDd3!G)iD!<Y=a\".90JjT:hN]`T1@!<WE^Plk0K\"ub!6=euB0d0p*ZC!?lSR04W7ckcd,\"/#u'-CFl:\"#eC5R/uC[&HMn73<KAO!B0<OR/sDn)OUU.\"&@q]@06dl$3LAqeI,5G2O+eEm/],1#\"e1j+9U73\"!@]%$Nj/c&ZGd5;Q0\\V!N?)1\"/,_t5`H5P!MKN+!<E9_!s>4t2RO0k!W<ZMT`G5t+9Tsu\"!%K3!<Y7!&\"*Hp#9<o7!<Y7Y\"doC^%O_D]R/o5E\"doBS&HMn73<KAO!B0ldR/s\\u)OUU.\"#f6P=oAem!<Ymq90l.o#Q4Zpoa[)cI08sM\"!@]m$j08t&ubm6;Q0\\^$`O.RT`G5t5fF)0!MKN+!<E9_!s>4t2OsoC!JL^rT`G5t+9Ru?\"\"46RR/o4R&\"*I[%lj^oR/o55\"IT9R*<V]1\"#fNLR/r9N&_dKj\"$$GcR/o4J\".91t',m8>!s:G%8]:a)jUT*4blo2[$NlM#92SRR#>VZ:=T]cKQjNp<\"/$,+*<V]1\"#g)gR/rig-CFl:\"#g)gR/sDo&HMn73<KAO!B/a;R/su6)OUU.\"3:N%#_`aC4%TMV2O+A9<?MCb$j.USL^sS_m/s<g\"&c*![0!<.%g/L+\"$kBMW<&[n&HMn73<KAW!B-JNT`Mh9)PI06\"!@]m%g+fo\".90Jbmp-BKbG%!!<Y=a\".90JjTV%QeJ#(dR/mBl9-N7$r<j2L0`r:B!s9YJi\"H27SIks<8-<Rf)'B$k&-EpTR/mCJN<5LK`;pPO!<Y=a\".90JeIn8Nh#nXa!<WEP\",Ifs+9VBM\"$$GcR/o42!gs)N%jm\\F!s:H8'U]\"##nI-+!<Y6^&t&ck%M&Z0!<Y6F!LWtJ\"W[]5!<Y7A\".92g\"\"'E:!s:HX':Am_%hAc1!<Y7!\"doCf#q,lXR/o4R%@I5[3<KAO!B.=pR/uC[%g/4#\"#dOkR/r9N&HMn73<KAO!B/a>R/usd)OUU.\"$<Im!s<,\"\"'O.W&4-J-aT9Wt@9FfW8HV%G!s<jH[0o\";!FZ'4RfScV@>+_?eH96F&dV>:\"$k*9q$k.@91_Fo#7XPL##RHj!s:HH\"(?le2WYKYjU<@9;$/n2\"Tni9=g\\Vt+9V*<\"!@^0'*D\"S&#fR3;Q0]9%&j7ST`G5t5lD7n!MKN+!<E9_!s>4t2XLmG!Sn8)T`G5t+9Sh^\"!%K3!<Y71#ak_L\"qLg(!<Y6N%@I6f%M>0>!<Y=a\".90JV%8sph%1Km!<WE]%0Mk/+.W`@0d\"pM\"$,EC3Sb'':9>(!\"&h2^)[6BH0d/7R\"!@]5%KdgU^_HrH`=8dI\"&c*!eIJPZ-D:GB\"$kBGW<&[n&HMn73<KAW!B.V'T`N+;)PI06\"!@]%('>nO!<WE^SH5,ZAJ\"qD\"$$GcR/o5=\"IT;@\"WEd0!s:WA#6P&;8[Spd4-KaK\"!@]5#m2:Pi\"cDT!s=ql2Y@ZM!Tah?!s=ql2Vee0!Tah(!<E9_!s=ql2RNjZ!UU%/R/mBl+,(:/klXRUM$WbZ92SR:#=-N?;+V$R!s9YJ\\.o)g\"5\"Cl:9>&+!<Z6!!VHPo!?D99!<YTh$`O0#!>,>5\"$$GcT`I%dT`L\\i)PI06\"!@]=(]u/g\".90JKa=(I4ZNTHR/o55&=EP^&HMn73<KAO!B0<PR/uC_)OUU.\"%tq2\"O./\\8]:o0#iYkf!s:HH\"'IK(\"+Ua]+9R,t\"!@]5)$<X!$)mq-;Q0\\V%&j7J\"/,_t5lCb`!MKN+!<E9_!s>4t2N7s8!OW.NT`G5t+9UO>\"\"'E:!s:H`$CLpc%ORSE!s:I#%[d@Z%hSgC\"$$GcR/o4Z$(1hm!Z.7*!s;2a$Ydij%J^Bc%;AT!#C-D5JH5iT+9TCu\"!@]m)?Uu^R/mCJXT=gjSIR!7!<WE^`<2M/jUVq(!<Y=a\".90JXU1Brr<=1.!<WEsaT6,##NGi!oaY[tGln.,Pll<V$T@qgH,Th-\"/m4B+9T\\(\"$$GcR/o4Z!LWtZ\"XjHTR/o4b&t&cs!YGG6\"$$GcR/o4R$CLqN%2tW8!s:HH\"+^Kl!]H#DJH<^k2PgM4%F#MD]aKAlm/]-4#_<$D!>$.OJI<S&^`3G!\"3;Ga3<KAO!B/1'R/s,c%g/4#\"#eC)R0!6g&HMn73<KAO!B-JZR/thK)OUU.\"(]XfW<e%U/nkD492TEJ#9X,!*WmMeYT3fd\".9/l2N868!W<*4!<E9_!s=ql2Ph\"R!JLXpR/mBl&0_4-!LEi3&:jk-,6MW^63@;j+9RE@\"!%K3!<Y6^&X`Zr#rr(iR/o4R#ak_<\"s!f6!<Y6N':All%O_D]R/o4:':All%M8^B\"$$GcR/o4*&t&ck&fR/=!s@B\\C%Vsu$nur/\"#cDHfaXJV2Z3l+`<$T+\"+^J<bn,F,Gp<E*\"!@]e)?TsTAH2]1zzz#ljr**<6'>%0-A.4TGH^-ia5ID?'Y:;ZHdt2?3^WDZBb;DZBb;8H8_j!<<*\"\"98E%('\"=7(]XO9)?9a;)?9a;)?9a;L&_2RUAt8o@K6B.=o\\O&`rH)>GlRgE>6\"X'\\,ZL/[K$:-g&M*Qg&M*Q)?9a;rr<$!O8o7\\3rf6\\IK0?JNW9%ZNW9%Z.00DKUAt8o*<6'>8HAekXT/>$('\"=7/cYkO0E;(Q0E;(Q@fZQ0`;fl<+ohTC5QCca8cShk8cShk8cShkPlUjbh>dNU'EA+5.KBGK/-#YM/-#YM/-#YM/-#YMaT2AAmJm4e&c_n3-3+#G-3+#GirK,[\"9AK&%KHJ/$N^;.%KQP0=o\\O&*s)EB-ij;J,ldoF9E5%m:]LIq:&k7o8cShk@K6B.>lk!+1B@IU1&q:SC&e56C&e56C&e56C]FG8D?'Y:C&e56F8u:@FoVLBFoVLBHNF0I:B:Fq%fcS0T`P2o<ri:$&-)\\1YlXn*BE8)5)uos=3WK-[3WK-[3WK-[f`D-RGQ@dE)#sX:,QIfE,QIfEpAt<pNr]4\\+92BA63$uc63$ucZiC(+-Na>KW;uu!ErZ1?<<E4$[/g7-L&_2R%KQP0&-2b2&-2b2EruCB_>sW:F8u:@l2Ueali7\"cmJm4en,NFgoDejkoDejkP61dbdK'=JGlRgEjo>A]qu?]squ?]sXTJP'h#RKUM?!VV&cht4$ip>.&cht4_ZKl=mf<CgIK0?JrVuou!!*'\"\"9AK&!W`9$qu?]s!2%mH+9MlO-j'Ph2SB/0oa`&F)$;dN!ZB5c-5cmf2MD2Moa_W8!<Y=a!uX#i%iP<P)ArVZ!<`MX$Qk'-!ti`Xi<9;c63@;j+9MTG.(^@T\"8a&<\"9JQ'!!<3$!\"T&0!.k1Nz!!+hKfE<<!huX!'\"5j4_+9NG_%g+Ng2WYH(`;pPO!<Y=a\"#2^i\"u/7Z0`qNV!<_6]\"!@\\J\"!%Iu\"#dh'1%b`2!s:89]b<,S'.<qb0fI8^0ng8]\"#0m9bm6&s%hSgC\"$$Gc0fJt:1&VM!0`qM\"N<98+:;$r/#m343!s@cgV$$lD/d):0%6>X7\"!@]u!WsPIp]1I-\"#0m9jUEs;%ika,\"#ctZ1\"?RB!<E9_!s:89o`d/L!?*Zp\"2t9L\"!JYD#q5s;+Thfh\"&K(d!s8QH\"6]dg%g+Ng2N7kp]b:tY!<Y=a\"#2^!&2AkF)DM<r+5ID/#r_th&^:=_!s8VW!qd35+9R]/\"!@]u!WsPIciXAFN=\\AX;F/hE5peSo\"$i[e5rfMX!<Y=a\"$&9a\"?F.*)E@m%+9Ru6\"$$Gc0fGR20ng8]\"#0m9SI@7'#q,lX0fIPg0oZbWisGeh3<K@<2VeEhV%=P\"!s9X)!s@ci)2/0D%g+j9!s9YJ^]OZ]\"3:QH2[fd#:AkG9\"$.\"r\"!@]5\"p5tM\\-2s]0`qM9oaNY3\"q^k:\"$$Gc0fJ\\+1$oPk0`qM:'E]3b&Kq5oYm1@5+9RE(\"%WM3n,XX6\\-<$WSIkr92Zs4#)%crQ+9ShO\"!@]%\"To!n&(:Td'*&=W!!!!$!!!!+z!!!!8!!!!;!!!\"4!!!#I!!!#I!!!#I!!!#I!!!!`!!!!L!!!\"3!!!#3!!!\"'!!!!W!!!\"(!!!#3!!!#3!!!#?!!!\"A!!!!r!!!\"1!!!#?!!!#5!!!#5!!!#5!!!#5!!!#&!!!\"-!!!\".!!!#?!!!#?!!!#9!!!#9!!!#9!!!#9!!!#?!!!!$%4s<6fE<<!+9N_g+9N_g+9Oq4!s'MH-j(Il+TjX9![6)#&HMn73<K@,2MDefr<XAc!s9I,\"UP8Qm1'418-9G@+9Qij+9R,p\"\"46R+ZB9-+k7/:!<E9_!s9])SHU1M#9\"`f\"!?n?\"6g%&#oNh+&H`+X!uM,=lO1$=_[HMK#ljr*zzz<WE+\"$NL/,$ig8--ia5I<WE+\"<WE+\"<WE+\"+TMKB)?9a;/-#YM!4US`+9Q!R+9Q!R+9NG_%g+Ng2SB/H]abVT!<Y=a\"#2^i\"u/7Z0`qM9h$G6Y'-dSk\"5Nt[!s'MHBEM#K#XJPj6/;l63<K@D5fEai3=u8m\"$$Gc3B!E<3NW].3<K@+\"0_e.%g+Ng2SB8KN<L=)0`s>Y'/>1O*<S\"u2WXroV$R_7!<Y=a\"#2^I#;O0u)DQjT\"7cI#!s:Ib!tbtSV#_0<+Thh<!L3a1`<&<d&.'L&!tYPW\"(23OK,=+]_]/X_%0-A.zz#64`($31&+63$ucIK0?JKE(uP)ZTj<+TMKB!<<*\"IK0?JIK0?JIK0?JJ,fQLJcGcNJcGcNz!>u%@",0B101));break;end;end;until false;TH=(nil);oH=43;while true do if oH==43 then if not F[0X37de]then oH=-4220247411+(Y.m((Y.Z((Y.b((Y.Q(F[7738],F[0X29__C8])),F[0X7B3],V[8])),(F[17008])))));(F)[14302]=oH;else oH=(F[0X37DE]);end;else if oH~=0XE then else TH=(function(l)for d=0X4e,0xB9,0X006B do if d==0B1011100_1 then O=0x1;else if d~=0B1001110 then else E=(l);continue;end;end;end;end);break;end;end;end;local _,tH,uH,lH,W,rH;oH=(0X1B);repeat if not(oH<=0X1__b)then if not(oH<=0b100000)then if oH==0x3E__ then if not(not F[0X52c0])then oH=F[0x52c0];else oH=(-97+((Y.K((Y.Z(F[14302],(F[0X37de__])))+F[0x76CD]))+F[0x76CD]));F[21184]=oH;end;continue;else rH=(function()local D,zH=0B1,0B0;repeat local d=h(E,O,O);zH+=((d>0X7F and d-128 or d)*D);D*=0X80;O+=0B1;until d<0B10__000000__;return zH;end);break;end;else lH=function()local d,m,l=0B1_11111;while true do if not(d>18)then if not(d<0B11111_1)then else O=l;return m;end;else d=0x12__;m,l=N("<\u{0069}8",E,O);end;end;end;W=(function()local d,m=N('<d',E,O);local l=(0XB);while true do if l==0Xb then O=m;l=(110);continue;elseif l==0x6e then return d;end;end;end);if not(not F[18930])then oH=F[18930];else oH=(-3423253821+((Y.v(F[10696]))+V[0b11]-F[0x76CD]>=F[0X29C8]and V[0B110]or F[0x76cD]));(F)[18930]=(oH);end;end;else if oH<=0X5 then _=function()local l;for d=0x79,0X112,0x63 do if d==0XDC then return l;else l=h(E,O,O);O+=1;continue;end;end;end;tH=(function()local l,m;for d=0X3__5,0X12b,0B1010000 do if d<=0B1__10101 then l,m=N("\60I\u{034}",E,O);continue;else if d<=0X85 then O=m;continue;else return l;end;end;end;end);uH=(nil);if not(not F[0x271f])then oH=(F[0X271F]);else oH=-4294967169+(Y.m((Y.K((Y.v(V[0b101]))))+F[15781]));(F)[10015]=oH;end;continue;else if not(not F[0X3Da5])then oH=F[15781];else oH=0B0111110+(Y.v((Y.K(F[12309]+F[4701]>F[18698]and V[0x4]or F[0X2B54]))));(F)[15781]=(oH);end;end;end;until false;local G,FH,b;oH=36;repeat if oH~=0X33 then G=(pcall);if not F[8361]then oH=(0X139+((Y.a(F[6225],(F[0X1EA3])))-F[0X4522__]-F[12309]-F[0X480e]));F[0X20A9]=(oH);else oH=(F[8361]);end;else FH=function()local l,d=(56);repeat if l==56 then d=rH();l=0B1__10111;continue;else if l~=0B01101__11 then if l~=0X2a then else return d;end;else l=0b101010;if not(d>=P)then else return d-M;end;continue;end;end;until false;end;b=function()local d=rH();O+=d;return B(E,O-d,O-0B1);end;break;end;until false;local X,x,OH,U;oH=(0B001001110);while true do if oH==0X4e then X=(type);if not(not F[0x71__f_4])then oH=F[0X71f4_];else oH=(-0x0B+(((Y.Q(V[0b101],V[0X6],F[0X002b54]))<V[0b10]and F[17008]or F[14302])+oH+F[0x0037de]));F[29172]=(oH);end;elseif oH==0B1010101 then x=EH;if not(not F[29891])then oH=F[29891];else oH=-4279998439+(Y.Q((Y.Q(F[17698]-F[0X2b__54],F[29172],F[0X1e3A]))+V[0X7]));(F)[29891]=(oH);end;continue;elseif oH==0X30 then OH=({});if not F[0X1346]then(F)[0X51eD]=-3892314105+((Y.N((Y.g(F[0X7018_]-F[0X52aB],(F[29606]))),(F[0X29C8])))+F[0X76cD]);F[2664]=(202+((Y.Z(F[12309],(F[0x29c8])))-F[537]-F[0x0037_De]-F[28696]));oH=79+(Y.N((Y.Z((Y.b(F[0X730__f]-F[18930],V[0x3])),(F[7843]))),(F[29606])));F[4934]=oH;else oH=(F[0x1346]);end;continue;elseif oH==0X4F then U=(function(...)local d;for l=95,0X174,0X5A do if l<0B10111001 then d=Q("\z  \x23",...);elseif l<0X113 and l>0b1011111 then if d~=0 then else return d,z;end;continue;elseif l>0B10111_001 then return d,{...};end;end;end);break;end;end;local NH,q;oH=0B11110;while true do if not(oH<=0X0)then if oH==0x1E then if not(not F[27303])then oH=F[27303];else oH=-4026531784+((Y.Q((Y.N(F[21163]+F[12309],(F[10614]))),F[0X7B3_]))-oH);F[0x6Aa7]=(oH);end;continue;else NH=function(P,f)local d=P[1];local g,KH,Q,vH,WH,XH,I,fH,N=P[0B10],P[0B101],P[0b1010],P[11],P[0X7__],P[0X9],P[0X4],P[0X8];N=(function(...)local wH=j(d);local aH,mH=U(...);local A,bH,h,eH,m,jH,M,C,l,E=0B1,0B1,0B0,(T()),(0X1);local Z,c,z,y=G(function()while true do local GH=Q[bH];if GH>=0X002F_ then if not(GH>=0x46)then if GH<0X3A then if not(GH>=52)then if GH<0X31 then if GH~=48 then wH[KH[bH]][wH[I[bH]]]=vH[bH];else(wH)[KH[bH]]=(wH[I[bH]]^wH[WH[bH]]);end;else if not(GH>=0x32)then wH[I[bH]]=(not wH[WH[bH]]);else if GH==51 then(f[I[bH]])[wH[WH[bH]]]=wH[KH[bH]];else m=(I[bH]);for d in wH do if d>m then(wH)[d]=(nil);end;end;(wH[m])();m-=0X1;for d in wH do if not(d>m)then else(wH)[d]=nil;end;end;end;end;end;else if GH>=0X37 then if GH>=56 then if GH==57 then(wH)[WH[bH]]=KH;else E=({[5]=E,[4]=C,[0B11]=jH,[0x1]=l});local d=KH[bH];jH=wH[d+0X2]+0B0;l=wH[d+0X1]+0X0;C=wH[d]-jH;bH=WH[bH];end;else local d,MH,o,iH,K,HH,qH,T,G,B=0X52;while true do if d==82 then MH=0B11110;d=(-56311+(OH[0Xf](GH+GH+GH>GH and GH or GH,(0x16))));elseif d~=0X9 then if d==0x54 then qH=4503599627370495;d=-0x3__7FFfFDc+(OH[0Xb_]((OH[0Xd__]((OH[0Xa]((OH[0X6](d)),(0X1B))))),GH));else if d==0X23 then iH*=qH;d=-14417827+((OH[15](GH,(14)))-GH+GH-GH);continue;elseif d~=0X2__6 then if d==0X4d then o=(0X06);d=0X48_+(OH[0B1000](((OH[0X7](GH))>GH and GH or GH)-GH,(0X18)));continue;elseif d~=0x48 then else qH=(qH[o]);break;end;else qH=(OH);d=0X15+((OH[0X7]((OH[0b1111](GH,(0B1__0110)))<GH and GH or d))+GH);end;end;else iH=(0x0);d=-4294967203+(OH[0xB]((OH[0B10__01]((OH[0B1110](d,(d))),d,GH))-d,GH,GH));continue;end;end;d=(0X69_);while true do if d>3 then if not(d<0x69)then o=(OH);d=(-4294967144+(OH[0B1100](GH-d+GH-d,d,d)));else G=0Xc;d=-0X31+((OH[10](d-GH+d,(0x1B)))~=GH and d or GH);end;else o=(o[G]);break;end;end;d=70;while true do if d==0X46 then G=(OH);d=-88+((OH[0B1011](GH-d+GH,d,GH))+d);continue;elseif d==0B1101101 then B=(14);d=-0XC2+((OH[0X6](d))+d+d+GH);elseif d==104 then G=(G[B]);d=-0B01000_0+((((OH[0x0__6](GH))~=GH and GH or GH)<GH and d or d)<=d and GH or d);elseif d==0X27 then B=(OH);d=(0B100011+(((OH[7](GH))>=GH and d or GH)-d+d));elseif d~=90 then else K=14;break;end;end;B=(B[K]);d=(102);while true do if d==102 then K=(OH);d=(-1476394995+(OH[0x8]((OH[0X9]((OH[0b1100](GH,d))-d)),(0B11011))));continue;elseif d==0B1101 then HH=(0x6);d=(-0Xf5fC1+((OH[0xA](d+GH+GH,(d)))-GH));continue;elseif d==0b1000 then K=(K[HH]);d=0B00101100+(OH[0B110]((OH[0X6]((OH[0B1011](d-d,d))))));continue;elseif d==0B1000111 then HH=Q[bH];d=-0B10011001+((OH[0xF]((d>d and GH or d)==d and GH or GH,(30)))+GH);continue;else if d==0X7A then T=(GH);d=(-4041211886+(OH[15]((GH==GH and GH or d)-GH-d,(11))));elseif d~=0X11 then else HH+=T;break;end;end;end;K=K(HH);d=(0X78);while true do if d~=0X77 then HH=(0XE);d=-4294967002+((OH[12](GH-d,d,d))-GH-GH);continue;else B=B(K,HH);break;end;end;K=(0B1011__1_);d=(0X3);while true do if d~=0x3_ then if d==0X6 then B=Q[bH];G+=B;break;end;else G=G(B,K);d=(-0B101011+(GH+GH-GH-d-d));end;end;o=o(G);d=(0X64);while true do if not(d<0x73)then if not(d>0b1100100)then else o=GH;break;end;else qH=qH(o);d=0B1101111+(OH[7]((OH[6](GH>GH and d or d))+GH));continue;end;end;qH-=o;d=0b11__11101;while true do if d==0B1111101 then iH+=qH;d=-4294967125+(OH[12](GH-d-GH+GH,GH));continue;else if d==56 then MH+=iH;d=7+(OH[0x9]((OH[8](d,(7)))-GH==GH and GH or d,GH));continue;elseif d==55 then(Q)[bH]=(MH);d=(0x29+(OH[9]((OH[0B1111]((OH[14](d,(28))),(0x5)))-d,GH)));elseif d==0X2A then MH=(wH);break;end;end;end;iH=WH[bH];d=0X18;while true do if d<0B11000 then o=I[bH];break;else if d>0x017 then qH=(f);d=(-788529129+(OH[0b1010]((OH[0b1100]((OH[0x8](GH,(d)))==d and d or GH,d)),(d))));continue;end;end;end;qH=qH[o];MH[iH]=qH;end;else if not(GH<0b110101)then if GH~=54 then(eH)[vH[bH]]=(fH[bH]);else wH[KH[bH]][fH[bH]]=(vH[bH]);end;else local d=(f[KH[bH]]);(d[0X3][d[0X2]])[wH[WH[bH]]]=wH[I[bH]];end;end;end;elseif GH>=0B10_00000 then if not(GH>=0x43)then if not(GH>=0X41)then wH[WH[bH]][fH[bH]]=(wH[KH[bH]]);else if GH~=66 then wH[I[bH]]=(f[WH[bH]][XH[bH]]);else repeat local d=(M);if not(d)then else for B,T in d do if B>=0X1 then T[0X3]=(T);(T)[0B1]=wH[B];T[0X2]=(1);(d)[B]=nil;end;end;end;until true;return;end;end;else if GH>=0b1000100 then if GH==0b1000__101 then wH[KH[bH]]=(P);else(wH)[I[bH]]=(wH[WH[bH]]-XH[bH]);end;else(wH)[KH[bH]]=(wH[WH[bH]]/wH[I[bH]]);end;end;else if not(GH<0X3D)then if GH<0x3E then wH[I[bH]]=(wH[WH[bH]]%wH[KH[bH]]);else if GH==0B00111_111 then local T=I[bH];local P=(wH[T]);local d=WH[bH];R(wH,T+0B1_,m,d+1,P);else if not(not(wH[WH[bH]]<wH[I[bH]]))then else bH=KH[bH];end;end;end;else if not(GH>=0X3B)then local d=I[bH];m=d+1;for T in wH do if not(T>m)then else(wH)[T]=nil;end;end;wH[d](wH[d+0B1]);m=(d-1);for d in wH do if not(d>m)then else(wH)[d]=(nil);end;end;else if GH~=0X3_C then(wH)[I[bH]]={};else local d=(f[KH[bH]]);d[3][d[0x002]]=(wH[I[bH]]);end;end;end;end;else if not(GH<82)then if not(GH<0X58)then if GH<0X5B then if GH>=89 then if GH==0X5a then if wH[I[bH]]then bH=(WH[bH]);end;else local T=(KH[bH]);m=T+I[bH]-0X1;for d in wH do if not(d>m)then else(wH)[d]=nil;end;end;wH[T]=wH[T](a(T+0X1,m,wH));m=(T);for d in wH do if d>m then(wH)[d]=nil;end;end;end;else if not(fH[bH]<wH[WH[bH]])then bH=(KH[bH]);end;end;else if not(GH<92)then if GH==0X5d then(wH)[KH[bH]]=j(WH[bH]);else wH[KH[bH]][wH[WH[bH]]]=(wH[I[bH]]);end;else if not(not(wH[KH[bH]]<=wH[WH[bH]]))then else bH=I[bH];end;end;end;else if GH>=85 then if GH>=0X56 then if GH~=0X57_ then wH[WH[bH]]=wH[I[bH]]+wH[KH[bH]];else local T=WH[bH];for d in wH do if not(d>m)then else(wH)[d]=nil;end;end;(wH[T])(a(T+0X1,m,wH));m=T-0X1_;for d in wH do if not(d>m)then else(wH)[d]=(nil);end;end;end;else local d=(f[KH[bH]]);wH[WH[bH]]=d[0X3][d[0X2]];end;else if GH>=0X53 then if GH==0B1010100 then C=E[0X4__];l=E[0x1];jH=E[3];E=(E[0x5]);else local K,T=I[bH],(WH[bH]);if T~=0X0 then m=K+T-0b1;for d in wH do if d>m then wH[d]=(nil);end;end;end;local P,d,B=(KH[bH]);if T==1 then d,B=U(wH[K]());else d,B=U(wH[K](a(K+0X1_,m,wH)));end;if P~=0x1 then if P~=0b00 then d=K+P-0B10;m=(d+0b1);else d=(d+K-0B1);m=d;end;T=0x0;for P=K,d do T+=0x1;(wH)[P]=B[T];end;else m=K-0x1;end;for d in wH do if d>m then wH[d]=nil;end;end;end;else wH[I[bH]]=wH[WH[bH]]+XH[bH];end;end;end;elseif GH<0X4C then if GH>=73 then if not(GH<0X4a)then if GH==0X4B then wH[KH[bH]]=(wH[I[bH]][vH[bH]]);else if wH[I[bH]]~=wH[KH[bH]]then bH=(WH[bH]);end;end;else(wH)[WH[bH]]=(WH);end;else if GH>=0b1_000111 then if GH==0B1001000 then if not(not wH[KH[bH]])then else bH=WH[bH];end;else(wH)[KH[bH]]=(wH[I[bH]]>=wH[WH[bH]]);end;else OH[I[bH]]=(wH[KH[bH]]);end;end;else if not(GH>=0x4f)then if not(GH>=77)then(wH)[I[bH]]=(wH);else if GH==0b1001110 then(wH)[KH[bH]]=(fH[bH]);else(wH)[WH[bH]]=(wH[KH[bH]][wH[I[bH]]]);end;end;else if GH<80 then repeat local P=(M);if P then for d,U in P do if not(d>=1)then else(U)[0B11]=U;(U)[0B1]=(wH[d]);(U)[0X2]=1;P[d]=nil;end;end;end;until true;local d=(WH[bH]);return false,d,d;else if GH~=0b10_100_01 then(wH)[KH[bH]]=-wH[WH[bH]];else(wH)[KH[bH]]=fH[bH]..wH[WH[bH]];end;end;end;end;end;else if not(GH>=0X17)then if not(GH>=0XB)then if GH<5 then if not(GH>=0X2)then if GH==1 then(wH)[WH[bH]]=(f[I[bH]]);else wH[WH[bH]]=(wH[KH[bH]]%fH[bH]);end;else if not(GH>=0X3)then local d,P,o,k,R=(0b1011__110);while true do if d~=0B1011110 then P=4503599627370495;break;else o=0X0;d=-0B110101+(((OH[0b1001](WH[bH],GH,d))>=d and WH[bH]or d)-GH-GH);end;end;o*=P;local B=0X7;d=0X11;while true do if d<60 then P=OH;d=0B101_011+((OH[10]((OH[0B111]((OH[0Xb](WH[bH],d)))),WH[bH]))+d);else if d>0X3c and d<0b1101011 then R=OH;break;elseif d>78 then P=(P[R]);d=-346+(OH[0XC]((OH[0B1000]((WH[bH]==d and GH or d)-WH[bH],(GH)))));continue;elseif not(d>0x11 and d<78)then else R=(0X6);d=-4294967128+((OH[0XD](WH[bH]-GH+WH[bH]))-d);end;end;end;R=R[B];d=103;while true do if d>0X1a then B=(OH);k=8;d=(26+(OH[12](((OH[14](WH[bH],(GH)))>GH and d or GH)>=WH[bH]and d or GH,d)));continue;elseif not(d<103)then else B=B[k];break;end;end;k=(Q[bH]);local U,BH=WH[bH],-0X1;k=(k<U);d=(0X4);while true do if not(d<=0B10011)then if not(d>0x3D)then U=(GH);d=(0B11_10__10__+(((OH[0XF](d+GH,WH[bH]))~=d and WH[bH]or GH)+d));continue;else if d==0X56 then k+=U;d=(0B111010__+(OH[0X7]((OH[0Xc]((OH[0B1100_](d))+GH,d,d)))));else B=B(k,U);break;end;end;else if not(d<=4)then if not(not k)then else k=(GH);end;U=(WH[bH]);d=-0X3_3FAA+(OH[0B1111]((OH[0x6](d+d+d)),(d)));else if not(k)then else k=(WH[bH]);end;d=(-0xfFfFfEc+(OH[0B1110](GH-d-d-d,(d))));continue;end;end;end;R=R(B);d=(0X3__4);while true do if not(d>0X34)then if d<0B11010 and d>0X3 then B=Q[bH];R=R<=B;d=0b110001+((OH[0X9]((OH[0XC](WH[bH])),GH))+GH-d);elseif d>0X28 and d<0B110001 then if R then R=(WH[bH]);end;d=0X28+(OH[0b110]((OH[0X8](GH-d,WH[bH]))+d));continue;elseif d<40 and d>0X6 then R=Q[bH];d=0X17+(OH[0b1001]((OH[6]((OH[0Xc](d,d,d))-GH)),d,d));continue;elseif d<45 and d>0X001A then if not(not R)then else R=(GH);end;d=0X4d+(OH[6]((OH[0XC]((OH[10](GH,WH[bH]))<=d and GH or d,d))));elseif d<0B1100111 and d>49 then B=(Q[bH]);d=4+(((OH[0X8](d,WH[bH]))~=WH[bH]and d or GH)-d-WH[bH]);elseif d>0X2d and d<52 then P-=R;o+=P;break;elseif d<0X6 then R+=B;d=(0X6+(OH[0B00100_1__](((OH[0Xa](GH,(GH)))<GH and d or d)-d,GH,d)));end;else P=P(R);d=0X19_+(OH[7]((OH[0Xc]((d<=GH and d or d)-d,GH))));continue;end;end;d=0X2__;while true do if d==0X79 then BH=(wH);break;else BH+=o;Q[bH]=BH;d=0B1__110111+((OH[0X0F](d-GH-d,(GH)))~=WH[bH]and GH or GH);continue;end;end;o=WH[bH];d=0X3c__;while true do if d~=60 then BH=BH~=o;if not(BH)then else R=I[bH];bH=(R);end;break;else BH=BH[o];o=XH[bH];d=0X69+(OH[0X7](d+d+GH>=WH[bH]and d or d));continue;end;end;else if GH~=0B1__00 then m=(I[bH]);for d in wH do if not(d>m)then else(wH)[d]=(nil);end;end;(wH)[m]=wH[m]();for d in wH do if d>m then wH[d]=(nil);end;end;else wH[WH[bH]]=f[I[bH]][wH[KH[bH]]];end;end;end;else if not(GH<0b1000)then if not(GH<9)then if GH==0XA then(wH)[KH[bH]]=wH[I[bH]]*vH[bH];else wH[WH[bH]]=mH[A];end;else local U=(I[bH]);m=(U+0X2);for d in wH do if d>m then wH[d]=nil;end;end;(wH)[U]=wH[U](wH[U+0X1],wH[U+0x2]);m=U;for d in wH do if d>m then wH[d]=nil;end;end;end;else if not(GH<0B0110)then if GH~=0X007 then local d=WH[bH];for U in wH do if U>m then wH[U]=nil;end;end;(wH)[d]=wH[d](a(d+0X1,m,wH));m=d;for d in wH do if d>m then wH[d]=nil;end;end;else local B,U=aH-h-0B1,(KH[bH]);if not(B<0X0)then else B=-0B1;end;local K=(0);for d=U,U+B do(wH)[d]=(mH[A+K]);K+=0x1;end;m=U+B;for d in wH do if not(d>m)then else(wH)[d]=nil;end;end;end;else for d=WH[bH],KH[bH]do wH[d]=(nil);end;end;end;end;else if not(GH<17)then if not(GH>=0X14)then if GH<0X1__2 then(wH)[KH[bH]]=(wH[I[bH]]);else if GH~=0x13 then local U=I[bH];local B,vH,d=C();if not(B)then else wH[U+0B1]=vH;wH[U+0B10]=(d);bH=WH[bH];end;else end;end;else if GH>=21 then if GH==0B10110 then repeat local d=(M);if d then for U,B in d do if U>=0X1 then(B)[0x03]=B;(B)[0X1]=(wH[U]);B[0X2]=1;d[U]=nil;end;end;end;until true;return false,I[bH],m;else wH[WH[bH]]=(wH[KH[bH]]..wH[I[bH]]);end;else E={[0B101]=E,[0x4]=C,[0B11_]=jH,[1]=l};m=I[bH];local U=p(function(...)(J)();for d,E in...do J(true,d,E);end;end);U(wH[m],wH[m+0X1],wH[m+0b10]);for d in wH do if d>m then wH[d]=(nil);end;end;C=U;bH=(KH[bH]);end;end;else if GH<14 then if GH>=0B1100 then if GH~=13 then eH[fH[bH]]=(wH[KH[bH]]);else local d,E=I[bH],(wH[WH[bH]]);wH[d+0X1]=E;(wH)[d]=(E[XH[bH]]);end;else wH[WH[bH]]=(H(wH[I[bH]],wH[KH[bH]]));end;else if not(GH>=0Xf)then(wH)[KH[bH]]=(wH[WH[bH]]==fH[bH]);else if GH~=0B10000 then local d,E,B,H,p,vH=0XB;while true do if d<0X50 then vH=(29);p=(0X0);d=(95+((OH[0X006__]((OH[11](GH-GH,GH))))<d and d or GH));continue;elseif d<0x6E and d>11 then E=OH;d=(-0X27fF__91+(OH[0B1011]((OH[8](d+GH<=GH and d or d,(GH))))));continue;else if not(d>0X6f__)then if d<0B1110101 and d>0X6E then B=(0X7);break;elseif d>0X50 and d<0b1101111 then E=(4503599627370495);d=0B111+(((OH[0x00A](GH,(GH)))==d and d or GH)+d>GH and d or d);continue;end;else p*=E;d=0b101__000__0__+(((OH[0B1001](GH==d and GH or GH,d,GH))>GH and GH or GH)-GH);end;end;end;local aH,SH;E=(E[B]);d=(0B1110100);while true do if not(d<=67)then if d>0X46 then B=(OH);d=(-0X77Fbd+(OH[0X8]((OH[0X9_](GH-d~=d and GH or d)),(GH))));else SH=OH;break;end;else SH=(15);B=B[SH];d=-130987+(OH[14]((OH[0B1010](GH-GH-GH,(GH))),(GH)));end;end;d=0X4_1;while true do if not(d>27)then aH=(Q[bH]);break;else if d==44 then SH=SH[aH];d=(-4294967297+((OH[0Xd__](GH+GH))+d+GH));continue;else aH=0X7;d=-0X23+(OH[0XB]((OH[0X7]((OH[0B1101]((OH[0Xb](GH,d,GH)))))),d,GH));end;end;end;d=0X3c_;while true do if d~=0B111100 then aH+=H;H=(Q[bH]);break;else H=Q[bH];d=(0B111110+(GH-GH+GH+GH+GH));continue;end;end;aH+=H;H=(Q[bH]);d=0X6b;while true do if d<0X6b and d>0X4E then aH=(GH);break;elseif d>0X55 then aH+=H;d=78+(OH[10](GH-GH+GH-GH,(GH)));elseif not(d<0X55)then else SH=SH(aH);d=(-0X8+(((OH[0XB](d))-d<=d and d or GH)+GH));continue;end;end;SH+=aH;d=0X56;while true do if not(d>0X56 and d<0x78)then if not(d<0x56__)then if d>119 then SH=(Q[bH]);B+=SH;d=(0Xcf+((OH[0X7]((d>GH and GH or d)-GH))-d));elseif d>61 and d<0X77 then aH=Q[bH];d=0X3_d+(((GH-GH<=GH and GH or GH)<GH and d or d)-d);end;else B=B(SH,aH);d=(0B1_1__1011+(((OH[0B1101](d))-GH<=d and GH or d)~=d and GH or d));continue;end;else E=E(B);break;end;end;d=(82);while true do if d==82 then p+=E;d=(-0X15+(((OH[0B111](d))-GH==GH and d or GH)+GH));continue;elseif d==9 then vH+=p;d=(63+((GH+d~=GH and GH or GH)+GH-d));elseif d~=0x54 then if d~=35 then if d~=0B100110 then else p=KH[bH];break;end;else vH=(wH);d=(-4294967231+(OH[13]((OH[0b110](d))-d+d)));continue;end;else(Q)[bH]=vH;d=-4294967252+(OH[0xc]((d<=d and GH or GH)-d-GH,d,GH));continue;end;end;E=Q;(vH)[p]=E;else local J=fH[bH];local d=(J[0b110]);local E=(#d);local H=(E>0X0 and{});local ZH=NH(J,H);dH(ZH,eH);(wH)[WH[bH]]=ZH;if H then for U=1,E do ZH=d[U];J=(ZH[0X3]);local E=ZH[0X2];if J==0b0 then if not(not M)then else M={};end;local d=M[E];if not d then d=({[0X3]=wH,[0x2]=E});M[E]=d;end;(H)[U-0B1]=d;elseif J~=1 then H[U-0B001]=f[E];else(H)[U-1]=(wH[E]);end;end;end;end;end;end;end;end;elseif GH<0B100_011 then if GH>=29 then if not(GH<0B1000__00)then if GH>=0B1000__01 then if GH==0X22__ then h=(KH[bH]);for d=1,h do wH[d]=(mH[d]);end;A=(h+0x1);else local d=f[I[bH]];wH[WH[bH]]=d[3][d[2]][wH[KH[bH]]];end;else bH=KH[bH];end;else if GH<0B11110 then(wH)[KH[bH]]=Q;else if GH==0X1f then wH[WH[bH]]=eH[fH[bH]];else(wH)[WH[bH]]=(fH[bH]^wH[KH[bH]]);end;end;end;else if not(GH>=0B11010)then if not(GH>=0X18)then(wH)[I[bH]]=(#wH[KH[bH]]);else if GH==0X19 then local E=(I[bH]);m=E+0X1;for d in wH do if d>m then(wH)[d]=nil;end;end;wH[E]=wH[E](wH[E+1]);m=E;for d in wH do if not(d>m)then else wH[d]=(nil);end;end;else for d=0x1,I[bH]do wH[d]=(mH[d]);end;end;end;else if not(GH<0X1B)then if GH==28 then wH[I[bH]]=(wH[KH[bH]]-wH[WH[bH]]);else if wH[WH[bH]]~=XH[bH]then bH=(I[bH]);end;end;else(wH)[I[bH]]=nil;end;end;end;else if not(GH>=0B101001)then if not(GH>=0X2__6_)then if GH<0X24__ then local E=(KH[bH]);m=E+0B10;for d in wH do if not(d>m)then else(wH)[d]=(nil);end;end;(wH[E])(wH[E+0X1],wH[E+0X2]);m=E-0X1;for d in wH do if d>m then(wH)[d]=nil;end;end;else if GH==37 then if wH[KH[bH]]~=wH[I[bH]]then else bH=WH[bH];end;else repeat local d=(M);if not(d)then else for E,H in d do if not(E>=0x1)then else H[0B11]=(H);(H)[0X1__]=wH[E];H[0x2]=0x1;(d)[E]=(nil);end;end;end;until true;return true,KH[bH],0x0;end;end;else if GH<0X27 then wH[I[bH]]=I;else if GH==0X28 then local U,J,E,A,d,H,h=0x0_,0X21,(0X27);while true do if E==0B010011__1 then H=(4503599627370495);U*=H;H=OH;E=0X33+(OH[0XC]((OH[0b11__00](GH+E-GH))));else if E==0X5A then d=(0Xb);E=-4294147942+(OH[12]((OH[0b1101]((OH[0xF]((OH[6](E)),(0B10001))))),GH));continue;elseif E==0x71 then H=(H[d]);E=(-0X108+(OH[0B1000]((OH[7](E))-GH+E,(0X2))));elseif E==0X1c then d=OH;break;end;end;end;E=0X7E__;while true do if not(E<=0X04_5)then if not(E<=0x60)then h=0XB;E=(-4294967225+(OH[0xd_]((OH[0X7]((OH[0XB](GH+E)))))));else A=GH;break;end;else d=(d[h]);h=Q[bH];E=-4294967061+((OH[13](E))-E+E-E);end;end;h+=A;A=GH;d=d(h,A,GH);H=H(d);E=(67);while true do if E>0b1_000110 then if not H then H=(GH);end;break;elseif E<70 then d=(Q[bH]);E=-4294967167+((OH[0B1011]((OH[0XB](GH-E,GH))))-GH);elseif E>67 and E<0B110110_1 then H+=d;d=GH;H=H>=d;if not(H)then else H=(GH);end;E=218+((OH[0B111]((OH[0b1100](E,GH,GH))))-GH-E);end;end;d=Q[bH];E=79;while true do if E<=0B1001111 then H=(H>d);E=(-0X13bFf_Fed+((OH[0xa](GH+GH<E and GH or E,(OH[0B010000]('>\z  i\56','\0\0\0\0\0\0\0\22'))))+E));else if E==0X62 then if H then H=(GH);end;E=-4294967126+((OH[13]((OH[0Xd]((OH[0B1101_](GH))))))-GH);continue;else if not(not H)then else H=Q[bH];end;break;end;end;end;d=(GH);E=73;while true do if E==73 then H-=d;E=0X7e+(GH-E-E-E+E);continue;elseif E==0B10100 then d=Q[bH];H+=d;E=(0B1100001+(OH[0B111]((OH[0X9](E==E and E or GH))-GH)));elseif E~=0X63 then if E~=102 then else J+=U;break;end;else U+=H;E=-4294967193+((OH[13](GH-E~=E and GH or GH))+GH);end;end;(Q)[bH]=J;E=(118);while true do if E<0B11000 then J[U]=H;break;elseif E>0B001011101 then J=(wH);E=(0Xd__+((GH+E+GH<E and E or GH)+GH));elseif E<0B11__10110 and E>24 then U=WH[bH];E=(64+((OH[0xE]((OH[0B001011](E)),(0X0)))-GH-E));else if E>0b10111 and E<93 then H=(WH);E=(-3221225448+(OH[0xa]((OH[0x9]((OH[13](E))-GH)),(E))));continue;end;end;end;else repeat local d=(M);if not(d)then else for Q,E in d do if not(Q>=0x1)then else E[0B11]=(E);E[0x1]=(wH[Q]);(E)[2]=1;d[Q]=(nil);end;end;end;until true;return true,I[bH],0B1;end;end;end;else if not(GH<0b101100)then if GH>=45 then if GH==0x2E then local E=I[bH];m=(E+WH[bH]-0X1);for d in wH do if not(d>m)then else wH[d]=nil;end;end;(wH[E])(a(E+0X1,m,wH));m=(E-0x1);for d in wH do if d>m then wH[d]=(nil);end;end;else(wH)[WH[bH]]=OH[KH[bH]];end;else repeat local d=M;if not(d)then else for Q,E in d do if Q>=0B1 then E[0x3]=(E);(E)[1]=wH[Q];(E)[0X2]=(1);d[Q]=nil;end;end;end;until true;local d=(WH[bH]);return false,d,d+KH[bH]-0B10;end;else if GH<42 then wH[WH[bH]]=(wH[I[bH]]/XH[bH]);else if GH==0b101011 then local d=false;C+=jH;if jH<=0B0 then d=C>=l;else d=(C<=l);end;if d then wH[I[bH]+0B11]=(C);bH=WH[bH];end;else wH[KH[bH]]=wH[WH[bH]]*wH[I[bH]];end;end;end;end;end;end;bH+=0B1;end;end);if Z then if c then if y~=1 then return wH[z](a(z+1,m,wH));else return wH[z]();end;else if z then return a(z,y,wH);end;end;else repeat local d=M;if not(d)then else for E,l in d do if not(E>=0x1)then else(l)[0b11]=l;(l)[0b1]=wH[E];l[0B10]=(0X1);d[E]=nil;end;end;end;until true;if X(c)=='str\ing'then if LH(c,'\x3A\40\u{025}d\43\x29\z  \[:\u{D}\n]')then(e)('L\117\z \114a\zp\104 S\u{63}\zr\u{69}pt:'..(g[bH]or"\z  (inte\x72\u{06E}\97\z\u{006C})")..": "..cH(c),0X0);else e(c,0X0);end;else(e)(c,0X0);end;end;end);return N;end;if not(not F[0X67_da])then oH=F[0X67Da];else oH=-0X50+((Y.K((Y.q((Y.a(F[0X3da5],(F[30076])))))))+F[0x4287_]);F[26586]=(oH);end;continue;end;else q=function()local y,X,A,e,z,N=rH()-76814,(106);while true do if X>0x41 then A=j(y);e=j(y);X=0B00100000__1;z=j(y);continue;else if not(X<106)then else N=j(y);break;end;end;end;local mH,g,Q;for d=0B1011110__,123,0B11101 do if d~=123 then mH=j(y);continue;else g=(0X1);Q=j(y);end;end;local a,jH,Z=({});for d=84,166,0X10 do if d==0X54 then jH=({EH,nil,EH,EH,EH,nil,EH,EH,EH,nil,nil});else if d==0b001110100 then(jH)[0X8]=A;jH[0x5]=mH;else if d==100 then Z=j(y);continue;else if d==0x84 then(jH)[r]=(Q);break;end;end;end;end;end;(jH)[0xB]=z;X=(0X4b);repeat if not(X<=0x2e)then if not(X>47)then jH[0B11__]=rH();break;else if X==0x4b then X=0X2E;jH[0X9]=(Z);continue;else(jH)[0xA]=(e);X=0B10000_;end;end;else if X<0X2E then X=(47);for E=1,y do local l,M,f,c,I,r,d=(55);while true do if l~=0x37 then if l==42 then l=(0B1);f=FH();elseif l~=0X1 then if l==108 then l=(0B1011011);I=FH();elseif l==0B1011011 then l=(0X7E);r=f%n;continue;elseif l~=0X7e__ then else d=c%0x8;break;end;else c=FH();l=(0x6c_);end;else l=42;M=FH();continue;end;end;local n=(c-d)/0X8;c=(nil);local dH,eH;l=(0B001110000);while true do if l>0x0022 then c=(I%8);l=(0Xf);continue;else if not(l<0X22 and l>0B1111)then if l<0X19__ then l=0B10001_0;dH=((f-r)/0X8);elseif not(l>25 and l<112)then else l=25;eH=(I-c)/0x8;continue;end;else(Q)[E]=dH;break;end;end;end;(N)[E]=(eH);e[E]=(M);(mH)[E]=n;l=(0X2F);while true do if l==0B101111 then if d==5 then if w then f=(nil);M=(nil);I=0X27;while true do if I~=0X5A then I=90;f=x[n];else M=#f;(f)[M+0X1]=(jH);break;end;end;I=45;while true do if I<0b101101 then f[M+0B11]=(9);break;else I=0X28;f[M+2]=(E);continue;end;end;else Z[E]=(x[n]);end;elseif d==0X0 then(mH)[E]=(n);elseif d~=0x2 then else local d=(#VH);(VH)[d+0B001]=Z;local M=(0X7B);while true do if M~=0X1e then VH[d+0X2]=E;M=0X1e;else(VH)[d+0B11]=(n);break;end;end;end;l=(0b10__000_10);elseif l==0X42 then if r==0X5 then if w then local M,d;for n=0B01110010,0x154,0x71 do if n==0B1110010 then M=(x[dH]);else if n==227 then d=(#M);continue;elseif n~=0x154 then else(M)[d+0X1]=jH;end;end;end;(M)[d+0X2]=E;(M)[d+0B11__]=(0X8);else A[E]=x[dH];end;elseif r==0b0 then Q[E]=(dH);elseif r~=0X2 then else local r,d=#VH,(72);while true do if d==0X48 then VH[r+0X1]=(A);d=(7);elseif d==0B111 then d=(0X03a_);VH[r+nH]=E;continue;elseif d~=0b111010 then else VH[r+0x3]=(dH);break;end;end;end;l=(0X39);continue;elseif l==57 then if c==0x5 then if w then local r,d;for l=0B1101010,0xb4,45 do if l==0x97 then d=(#r);break;else r=x[eH];end;end;r[d+1]=jH;local l=18;while true do if l~=0X0049 then(r)[d+0X002]=(E);l=73;else r[d+0X3]=(IH);break;end;end;else(z)[E]=x[eH];end;elseif c==0 then N[E]=eH;elseif c~=0B10 then else local d=#VH;for l=0B10_0011,284,0B1001101 do if l<0X70 then VH[d+0X1]=(z);continue;elseif l>112 then(VH)[d+0X3]=(eH);break;elseif l<0x00bD and l>0x2_3 then(VH)[d+0X2]=(E);continue;end;end;end;break;end;end;end;continue;else jH[hH]=(N);X=(53);end;end;until false;Z=(nil);Q=nil;X=0x32;repeat if X==50 then(jH)[1]=rH();X=0B1__101001;elseif X==0X69 then(jH)[0x2]=(a);X=(52);continue;elseif X==0B110100 then X=0x3;for d=0X1,tH()do z=nil;y=nil;e=45;while true do if e==0X2D__ then z=tH();e=(0X28);continue;elseif e==0B101__000 then y=z/0B0010;e=(103);elseif e==0b1100111 then if z%0X2_~=0B0 then mH=nil;for d=0X33,101,0x19 do if d>51 then if not(d<=76)then for d=y-y%1,g do(a)[d]=mH;end;else mH=tH();end;else g=tH();end;end;else a[g]=y-y%1;end;e=(0X1A);continue;elseif e~=0B11010 then else g+=0X1;break;end;end;end;else if X==0X3 then Z=rH();Q=j(Z);break;end;end;until false;(jH)[0x6]=Q;for d=1,Z do N=nil;for l=75,0B100__000__11,56 do if l>0B100101_1 then if not(uH[N])then e=N/0B100;A={[0X3]=N%0X4,[t]=e-e%AH};(uH)[N]=(A);(Q)[d]=A;else(Q)[d]=(uH[N]);end;else if not(l<0x83)then else N=rH();end;end;end;end;return jH;end;break;end;end;PH=function()local l,M,N=40;repeat if l==0B110011__1 then N=_()~=0;break;else l=(103);uH={};M=(rH()-i);x=j(M);end;until false;w=(N);local w,r;for E=122,0XB6,0B10100 do if E>0xA2 then VH=j(w*0x3);for d=0b1,w do r[d]=q();end;for d=0X1,#VH,3 do VH[d][VH[d+0X1__]]=(r[VH[d+2]]);end;else if E<0XB6 and E>0X8e then r=j(w);elseif E<0X8e then for d=1,M do local j,c;for e=17,0X45,0X0034 do if not(e<69)then c=_();if c>0X7b then if c==140 then j=(_()==1);else j=W();end;else if not(c>101)then j=lH();else j=b();end;end;else j=(EH);continue;end;end;if N then(x)[d]=({[0x0]=j});else(x)[d]=j;end;end;continue;else if not(E>0B1111010 and E<0XA2)then else w=rH()-49366;continue;end;end;end;end;w=(nil);l=46;repeat if l==0X2E then l=53;if not(N)then else M=(0b110110);while true do if M<0B110110 then OH[QH]=r;break;else if M>0X1D then OH[1]=(x);M=(29);continue;end;end;end;end;continue;else if l==0b110101 then w=(r[rH()]);break;end;end;until false;x=EH;VH=(EH);for d=0X66,275,0B101001_0 do if d>=184 then return w;else uH=(nil);end;end;end;sH=(nil);s=nil;oH=(0x6F);repeat if oH==0X6F then sH=(function(...)return(...)();end);if not F[5489]then oH=-0XB_+((Y.Z(F[15781],(F[0x67_da])))+F[6225]+F[21184]>=F[0X51eD]and F[0x73A6]or F[0X6AA_7]);(F)[5489]=oH;else oH=F[0X1571];end;continue;elseif oH==0X2 then s=PH();if not(not F[4124])then oH=F[4124];else oH=0XC8+((Y.Z(F[4701]-F[0X37DE]+F[0X2B54],(F[0x2__9_c8])))-F[0X1346]);(F)[0X101C]=oH;end;else if oH==0X79 then OH[0X9]=(u);if not(not F[27851])then oH=(F[0X6ccb]);else oH=(4279474005+((Y.a((Y.v(F[0X37DE])),(F[29455])))-V[0B111__]+F[0X76cD]));(F)[27851]=oH;end;continue;else if oH~=0b100 then else(OH)[11]=Y.b;OH[L]=Y.m;break;end;end;end;until false;(OH)[0X10__]=(Y.d);OH[UH]=pH.rrotate;OH[v]=(Y.K);(OH)[0B1110]=(_H);u=next;L=({});OH[hH]=pH.countrz;oH=0X37;while true do if oH<55 then(OH)[0X8]=(S);break;else if oH>42 then(OH)[0Xa]=(Y.N);(OH)[0Xc]=pH.bxor;if not(not F[0X5BaE])then oH=F[0X5__BaE];else oH=0X02a+(Y.g((Y.Z(F[1188]+V[7]<F[29606]and F[7843]or F[17008],(F[30076]))),(F[0X2B54])));F[0X5bae]=oH;end;continue;end;end;end;s=NH(s,L)(PH,yH,JH,sH,W,_,tH,V,TH,NH);return NH(s,L);end)(bit32.lshift,0B10,0XB,0X2,0XF,53221,table.create,coroutine.yield,coroutine,string.pack,0B11,0X7,tostring,nil,4,string.gsub,bit32.rshift,0x1,{N=bit32.lrotate,b=bit32.bor,w=table.move,Q=bit32.bxor,d=string.unpack,q=bit32.band,K=bit32.countlz,C=setmetatable,Z=bit32.rshift,g=bit32.rrotate,a=bit32.lshift,m=bit32.bnot,v=bit32.countrz},bit32.band,bit32.bxor,0B1000,0XFF,string.sub,string,error,string.byte,0Xd,4,8,select,0X6,unpack,bit32,setfenv,function(...)(...)[...]=nil;end,{},{0x0a426,3611491899,0x3e64974__C,290980813,3407967541,3423253903,4279998366,1195517826,2798868671})(...);]=]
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

