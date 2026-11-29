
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
local SRC = [===[-- This file was protected using Luraph Obfuscator v14.4 [https://lura.ph/]

return(function()local w,l,e,L,N,c,U,W,P,f,B,I,K=string.byte,string.sub,string.char,string.gsub,setmetatable,pcall,type,tostring,assert,loadstring,unpack,string.pack,{};for z=0,255 do K[z]=e(z);end;local K=5;do local z={42799,{0x1B,0x4C,0x75,0x61,0x50},W(f)};for D,g in next,z do local z={c(f,D%2==0 and e(B(g))or g,nil,nil)};if z[1]and c(z[2])~=not z[3]then K=15.0;end;end;end;local z,D,g=(function(p)p=L(p,"z","!!!!!");return L(p,".....",N({},{__index=function(L,p)local y,h,E,d,r=w(p,1,5);local x=(r-33)+(d-33)*85+(E-33)*7225+(h-33)*614125+(y-33)*52200625;local y=I(">I4",x);L[p]=y;return y;end}));end)(l([==[LPH&!'(r5>9R;sGiP:;^dB):^ZaQ7^k(bS25gjVWE`psm.eA'Wh'.7;R"7mHDI^(\Ud%0#0q=%qa+O?"+&m1/3s:Dg(#>\3/LMS:qKAKpn)ba]dfJQe_-au\8.,=RAndEm#!-ubT&&epucpcDj*N6Xgd9PaVn"CU[mjoa1Skg%rT4,r:/!YL]%S@o4J:cX[h4N8KUT`BOW\s&OI:[]kj^=/P0*n?>:Of7CUKqACY'GC$%QWo<]Y6eop=d7[$s-T2/\kBYgKn#8>%6UBtM*m6VCoo$6C?no.>U3u7F]44Uhult-bGK<o#]SdS-=+XZY6?1A*F"m9VcHl=Q7[GtY:+XHCkQ%l"oUAG8]h9J!XbigTLam#9i@OO6[XeP%J7Tih['[!b&.>:kJm,nEpogKY"Q->e%0_r[,p,,hocaijmla0(pC35Do?`em(!?!pmnMO1iUI\>>!f3+<-=l2qi]fqH4qRZ8RG;'2a=U\fWLm<<pmm%`LU5WROIY:Ic%X+eRZp<tZ6'jT)>4Ua=5Zhp))XsVg(7Ajl8_In]%!5Z*_$+,V*E^VZjM.hqTO%tgL/-AV#N$0QO_,=k&M-`iGCX!\$DOAU7^F;Yr'*Ohe;LR%`N]7WsnlielNCj.\/'hIMa\.d.+u1_E0eUnHt@eKB,%G3;[1&Osn&r;/?VqO04s+(^T"A8)q0/FfM4a%73ctr[*$&ePhTA6Rs[ci4!+t,*(Kn(>k/MHX%sGAIp-1Q=$1mB*DsJ&2&4*9$]WGD(L`5(4?"[gaUYajgbf]Xo-K:n#9-+T_&^--fY$:F,?&D+Z#J*@Nn6.Jiq)aLQE[E;l.ND@F-jj0S#F!-$h!V#V8(O6%fBejOG/G,2^B:*AfWc:366_%^2f_&Camii?[;0;S<_E=Vq]E\1(e;O,1jD3-lhPd=MOrNgK=pK$VjFRS(-&::^0j!4]6']Yl`#/P\ju..XUj3[:3(raS-i%Pb)/]pA&eH'E]54Ob#gS4Ll*de::Y);P0ZLoIM&VDn#h7L%03gQ91sk_Rc:[ecpMg8s"MUa0K1kJM@\#@h!+?L(J0Yh*I@&tK<N*aLQ"lLr(?'EX-FaCd:="s-p,3/iu*p`s#Z(I5*.K.']md\8%PlLJYkr0ofLWA[d-T7-Z51_hFj<)Cc9*\gj9F9&Cd&'6KY/$U^%pbT5V1Nr;OUD#Y0"mYP-MU0mZ"j!!pi8PVSL)_L$$QNqaNqbkrG!7?q[Fd@Y_*u.6*"Z->S9NZq@W:c>C;]VTF:`-E%J?&P.L]3WQUBrXc?LJS8JS?%Nf.sWPCUN,r:WuK3/g28<<.9"`V+8u4-T%Q6TNX,Pb82DI4f6`%8-F7QpCtjJbn(_jlS$ma%.R_kM526VbXq^_bJ@SnP)nbQVU.E"'Mqa<8L^4H-@Y`3U(&dUY]L`YE%]u#5'U*rK73_X4"q*r#>f-<X%<j^\68j/K]a+"9L))muBt&h[qM8Cn6]V:D9Z,LiNi=$ItDH&T#DWJefpQE;_]Ke:<dibF"!<[oF\;J[E_gBb;\PPe>C=Y.7@p_I32q\%;(b:mNhkSU#.^O-e$0r2(mk[Rm7t>&<4OP\Tn)K9+R3!;o=me?7XGN42[VV?GVHUH!;ul0]lIO#K>dfprW%>!23k>56!G1Kd3QbHoKSO'-@(/hp*\HH$;PJk.9n'7pQO#M=+C.u;`-`cuI@ERTTJZVn=UcJr6;%#r6OicoKAXMcOgE^5&T%IReJS?oGn2YF8IE_5YaraEK"q.gj*+tA=A+jSWL!sM+m#tt,Ye'JRs1Y45\D[!?P@rtlS.WBKSh7LauES0"IAgJ,[<gbq+3>Z@S+f[^D8R^4(;lN@7,gHk>-RsDaDlCSW:uV+j(2@8c$YI4]6XYA*ZZk.(Y8[?Hfu,AM]qB,Th+-H^g":9Qmu<=[rOg?'1b0&)LdJn90n3+n=M7D3;HRuTT"P@I.cDWda&';:p)74[`UPT/Ou(>di^l`g+N.7uK`jo92@:!R!5j"Adiq2-hoip5?`2)WpdO7o^sHO]oHrK\i4j'5/s+kUemGb;`7<U,8)'1U_X3(M!P<:0]l$@+;7hpc^7=4f'CPougfr(e?N"o\ZV*(0)4ga]^o?4r#:-+YE!$'6c7c!;jn&;E&]%M23>JqN_L'ItirQQK/e34RH$S\@je#RJD+_@5*NI5k7L(VT>>=/qDI4#1&75:-`GQ=@lXn^`g-I<8p2m.fORk5QoXS7@XIA+Y?1LX(8:t]^:1P@L"+U_=?"j,0jq4F_TDVS;]!rM)a7BGc5*'WqlG9COOk[jq#P9$LchaH\!n>IU6+m%pDr+`c"f_p'DluYpXlGZ#nm8V(&Z7WCn07Q:C'eblOr4\2mJkSI/k&nt^J1+#@WBh\cWfd:n#jMhmg$$lPh`T$m<uj)qlB.P4&9ak2,^OeN!0N&6:D_V@9uO?QPl*i*b'[8b;cG]l,1S*kU*DHRVA=lL)?\I:ab/IjcX1/1aFj\>a3Km\M;<daN,>4X`<51!f#qi)D76kI%QL$U!i#aHBtg+4r;rW><SnDMm3fVDQj]j7Xq5G;&]Ab60p)o$mpPP`0[ZB501']5E9_J,4a_88>41D-;,iIr&=I>K6X0.)[>j*WobUO.5`>Uf+%Tm2++b2->?opP7aMfA5SL>V_Q<gI,:u(9i7mc<PS?e33I+9?Hr5+.HZ[%!\fac]'4q4]9Vdkd6P0.oQ;ck$DUc<C?"&Wh?RoH(E_M;=)q?QZd3EZnb+(YL:uF#<^5E]m26h:7k$lQ$t2o=b%3@-S350TmVed_]3(<^Zjd:bdKW"p+_"a3VirYqFIWc8'&7N?AMt8cHFsV%D2<;TQUcs/%iJ:IQ4QAW7kj;Ift0n.Wg6d[cNH902&lVfJ*7?IFkE0WqXc(bKUC&&02D$4?G%a]8.bJ/$oR>9-CX/ZRY2AZ>%K"G]M5PTIj"_04'u^]8Ah)<-O-\h+B.fL\_t1u8@uH/UZ/_#1`-M2=5LP,[^8@gP<9c\+.7S;DT^m%n<n:AKjMt4P54ra)Mg%k/AGu?'!#X+r>bJH!^LEL.2.RFJ=8Vr8Ubjl+rhN3/:K+um21S61ln.iSiHNa1RHEhV1n]hqm8.LfFj=G:?ctTs01I?,b?HKBp&Rqp+hl[iCPKSdMg,K3rjP-OE'Yg,FEm>?[EY[f5k<<SNjG:a$TrQ2VP\^8s]F&KNOe=CtrOOT4$J,_t8jbdY8Dm8`!;&%C=lY-9r!j8?(5n#cr]F]B2)?81F`k`cKm3#epS[XW!e!inequ6$%#MqPdXf&V7@0cW7qf6SJ4=KU@-YrfXI[8EJop8J?$bi6rpe^K-85^1\dBlC_TDN(2SE3=.bid:tdJN,LNHSs"iohu_S0$I]d=A5YsRQ2>FoI3N^V!om/m/3qRterL*hMMd?gU"E%uhY]:m#(Y%1-ekT#PC7_3S_J8,D`<;)*rgrE"iJeG8Kjb&9C-aahmVJ_BlYSn#=jY4aueb5:5ITgl!!:1R9)!$T-,mA%ht[+fP`u)lV4tueHn3;Q"VK`0(bH<oZs!Z:;Q/i9G[7[o;<L,P%lP(5$Y8)%6I[-s-"G^"S;Ou&u#1+JkI[SpG-DT='3rO6^/5NaPH/$Dm16!fUu-^jM`D?gD&S`\"kJA2NI--<'`orjka:IM"1G$Ao\/-/PNGR94O-QV=p=pX>+F"+%cWCY.*cB6^j@Z5>fs[7Bo=#:?GtAYQ\jP35f?hSO);R07c;BQ5J`s#(80'3`IRS1RtDWZQQ@qemVPSVb:aUle7+VT]8Lp_Ff?q"e"+feiS&*dSZ?^;9Ppko>fmiHYZ)lJ"'n)aMqp`aQ1X#jr)02oEK=-f`+O#/*5^9`&`(9<jSBT3iT.AMoDf^hC;$*;.$mZi1lRAe(!bIdEb(1@;!uUU$Nt@"+R@!_\]adTdE>nI/UU#VgGU*h3Ein'VuJ%cRcI6[M-ap-Aq=`m;/3-UjW1`KILhtZ)2E$k(@5n)Ik28AooYZK<\9J55)LP2\2]RqE-HsVJh1]%B9j))e#R5<Cj=toU$<<&\F0'qXVhh"/#0'V@,N>cLIJ`Hor_$)n8+p#9QCL?*IEoh?Nu@>l66Q^sA]Q/A%e%QNA_1Dt6!,?=B?AJcXR_,Ql%?JbZt_IA$WT5Q0,Y6/=/YYMXL9RVs&<(b9p:a$S&GY5Jg;4+,S>Xf;C9_dXOOEk7-2WE$3OWjS]!GS<ZKI>ec^1<chk7d4)uNOl'Knrn[Zo8ekI2LFCOj4S6I)]Ud\CI['QE7E[Bkl)KHr/2Flf?a4#?`7X$`[4grF;PPUrj7R/(BSKL5tBd"o)T*dLs?;hL@LbgZpdtEXT:_nQ@VTrW?HTWl*cT_CIGEf72EY_h::+qC/_8i$k#6GQMK\`N*Suf*m3AV#TWR/_qJ]1nc%%)'YqnSO9KhBP3-$_OpU"OYI/fK54i42D5.SbIWP5^B;6VfG_O"9:4NdjWe;^anSkE^8eYHuhD3?<T88$7*#`2*m9fk0DNptbn1@-?@IY'7a#:kVT1Z$.C$$t*bFq,"bPPOtS8ras4ikM(?]M/"Jq2kE_+dVj:T;)0lHckVk[l[&XHQPCA4m5@>gqnq\dhf\Q<h_6):20Nl%P9^T%8aLK:5UcdV"D_RUV!Q%Ao$pL?Bm(Io'94Luqof:Z8F,7N)3Mj8Eo!?`#_Z?VF-r\-0!nhY\NI#lC\5Ba!:N:+]^b.S!?VG>d#A7Q!)r<T+iPZkek3pDE_+fZA>]/*f/b<V,87WauQP8Y_<PH!3:o#[eYhh8>/$6ZK2AZe'(m^.UX!lbe8+2AU63rjj]O%D(9Wk0B12AN9Ed7k744JiE]&'C>c`$6([0osNK_#`3]0iQZX*/U.U@+5ND$,TQbe';:0H<G`:];JV;$b<B/i+Xj=1*1.S!(=\!g=@lt+3fCP[DoQK[+d9GGD_qtg90eI86?GZ>6pLAS=UL_khE+r6>aj<N%CnTDjbJAA?<<V*isJM?73_S@CQO7l.-E6f/ZbWPM>BL=4Z&1FgdIeYq#)%*4@biLcNo128F6!Q%_`!2X-L>X%]XuNf#)^][tGTM2f?rI@01:RAI4@sCs%T"/i>j)8Dc(>IOjUq9+6sbGo$p"^6W'Y.F]d_RGIS%\MR$"<HW(P((XqYKog0P]mGa+8`mo-cG@17Fpf_6%>;3;_NVJQBHrG/4-J=Br\rf)UP=d[bnZJK&c(HK7mF?5WBQJhP4hV$S$F`9`bcBi<pjH==Vcs70r17"i#IW2Tt42h;5:8geMJZtSJ8RngEd1Q44dBWaOdS`P?T&TN9fY=aC8ciGPdmn4WE$:C//s#@s6G93MYFrT,<`oQ%tBa(U3<drD94_q=MeHRW1dIHYIaFY+OB<lRsHTf+;=h\9D_dA3W;pQ\721b+kI*[.LRl*7f40=6REj;:s#a*7Gn3bc[)k?LmV=6)6<MTR`@dR;Zh&1m.&X*^N/+K[`MH8\.cXcuV&P@np.RC-d34qX9D:rcF-QIbu8j;%CXU0q[1M#cr%d%-dK%.]A9mBj39@]CL2(fPMA?A9Hrc$NV75lZ8V&^WteqZV.`Bs.?A(l8QOOWML`$_<bK>7uV=jrc;"+P\1g<dOP1`RU'']ZC9fg^Z*\oP%q%/205EU)pusQ1\Or+St"4rC6]')[.*?r3__`1Q%Rmk'XCr"$.$;2:ika!Pm4c%@sb-UYI&EMkBIuuc@)h=XnA?'ES+m09JuE#^abDC]1,[S=U!(lh-4Djo7M5&)(s]QUA"e#NRV0Fi_c]Ako^PS&^'l`/[N:qTm]hF,J0itW?8&A`%49R4]KQL."$qo@H37R^a<up@50]CmD;4<B3SE=TEPcJHW_L)%V^J[-R@Y,oX1uaRhBg;)"mA1':Tk??a>aFs5Rj\-Ue7%JD5NHcH;RNZq10mVae1o)W74^<ug+E("`8g[=*:/Xfcj-!m[].gDQWf^&555&W=(1Naa`dU+dWf[/Gk=&Z-oiZYu44M@7%.G@\o]1-q,FRi,"'.HIbF3*$bn%Q+\1/i]0j?2bah87W2BMMQCT44*Gg7G,%?TJTq.n.+bVbm;)6ZOG'-P#Ynph5R3Ujj_>]EmYMVBK8`gZD+2e,7Rg!N8p9]>Wn7&J<6ta3p7^Kc&a+Ap8.'J^UJGlUP8:W7'(lYP@8Nj03$>!gm#;a7f.&8a<2J\"nVn$WR,rS1Dguckm$(Pj@)+lmfUgT)ApVlVB'MJ&*#)F=MfQ&IE_^HD4bXtW"=BA3(4FQZnW&W!b%_WX?+Ue6P^.NTCu/jK[d3,F6P&]Nq((3i#VKp%9MQo)lr2$Wh!>t29tR/f)/j,/")t'j26sh[G`3``dSe6&di.`!U^6b,YQO^(5*CcZ\;t[c%_+1+'EuZGtuORUr<=Lr,dardPlro_2pab>`^/YYVGmpcne5EkTm]6qB_VmSp52Uk4/Vee;>(WBS,$m)F$=!k543;]B%[YdS`cOE?59YqSA0Sq/s,IX.J;s?aWY@@HK_SPM7Qc/TU]=s0kDgD,$d++"/=0aAt0uM]>ba<bCth5R\ZVDa8,i!-ns@CiXHgReD`6hfk'fZ2$+(-QK\?$N:'erQlDf^T:m@nHl#6=6i]t4cJc95RtN<^'PMK&l&3mr=CAD\Q4=2ll_c8IUjns<,iMWLP-+lP6_/lol\BkP+%M$)kD+NfgEbWU"FWV>7VGP0nEc,;O"#ZYCcjjcZ:N=5i;<]h07gsKZ,Yu+@`$NpFH)r*dQGV#"4or/UD\1'A"72!7^fGb$@4nJ:HiscP`pt/iWuW<4BR*fN>45GRs\IptIIlD]f**Xu0E6[nf`f@F?1,91Fp,:5T,*47$73E3(%sGN2Bm+'DVb8/1(LGS:X$@:7hJ'V26EL5OYkA3>J2+1c=_QIYmNcK%FtHE[jB1kP=H-JIQL4"P>^f:OD$E+TZXWZ>BIV5'`)F`Ja(1Ks(a(M3=JoO*K3kiIc6k5P6hEg%2?l"6/H]l2`V'+#sIpF_*h;=SnKqXYqlke\T0FFk:sE(5=N<mk5U)kVi&WpY4;TWXrLlP2@\gFDK7W*[D5HdXYO8Tjk?M8qWri"YU/h\Kk)2-!r3Hoh2/Y+YOIk\Sg*VD6'f;S??>/a1n=nF2(!4tt-u]@\iS&b2&+F2pLk,-R:_?2Bp*O`'(Dfi0QGflWKW.n*B"(!DHCgX]q\We2/Z&!#T8iohi"Y`lhj"S5QM$Cu"96"baIl4+Erg8gkQ881O\U#A:Pngb.3iRNmjnTH825nh;B&g^Le6]FOWUIRSmJJ>XXJA>R3Tf%X4UE<ZSpqmBdpD7<(YF?)0AGP*0j&\:0SX@bD%[uX9:=1r*&K?X9L0Zd:AO3&g`%C[f+u)rS`i22G7(4C8`kg1@e;%nPdDDB4]83u'Tj%p=[cLb_(O7;#.(G!PhuCt/'q++G$RiPG.qg2PT%<Pel,P"MIlagZ;>6h\p_WIj_<ZqLHR>Y9!d^6)%,)rjUA=c=2074%[;BI)VKXt@>]1uR_W$R@UFEdnNm"Fk%d$,[PQDlOWjp9V%o_#_,gJ^AT(PT3S-&5FboPDH'J(>D2!f<d3irX!MLA?(,m```)MhRIUA5+aLos@Kc?J6-MPf8p"8!^ACSK8`>meLI)@0H-4@2j7]S/VAH&[#c%.'jR1_Q4lJ<(-D/:1.BO?,Z,UZ9=j>BZn>#@,F7As;J)+"p"NC:6ZlZB6`@Ur>h3O33Vi0ubWej<sBnTC\`YKG]drbK5XQr!_d<\--rQAtkHqK:a>Z=d"HQ9s$u"R`maOfs,"KJFRoR*1/`X+)Nf!R/%)[&UdW7i\bs]cI2!Z8d4(bh"YXK^fTsr.^-ip0(.mid_V\u<MIP\&&G(s9m/RI"fLn+X$M[:rZ.!c((LCD'32GG2:otT8(g^gBRaICos@CfM9Noe%`Hsc/S%!4]hF]O0S%c'`/?)[C[a\4BK,n8GumLtEZYZCN&>h-*ZO-41$?XB`A]L!\FWrK5PEW^]r<(AqS%WmSm8ulrI,\jQ7^7fMPN9=]BhrT3q,#l"(Y_L'e05mC=Z4jq94otX\iu7P-[S;KJpRM,>2s)s1+$6-PJ%?brN1FREW*nQ2Q4%L*O$-;lH;>e\q"u9\GsD[,n+J#%K=GA8d+_3aoY>+.D0J`J>`^'ogcUFcfKKp10U:Xbn=Z*?@XRLZN;2b5m<i$ElgCAf@Z[`<K:lfHAn0e@2Jp#67O)(Igp%9m!!s&ko69;4b!.*J6Yo$J^s<Cr-"CgS#;**-/V'*f39e\:eT;me8Rkl3mmNbW!*9%kUMZT@6MR8n-5!._Va*On&:g^jX4lc'F4FU0P)iZZc\)D\+$`<F$`%iG$fV[GLsP4Q/Ch!ko@8jV(J#0[@P4@5'>"'0F1FTf[E#S)RVuV:#_c7^LL>WS#>\.=,#;mnBJD"PLDbX#RF1ejb0XKkeh]hg0_STSjUq^>_9k./??^_?"LJ"-X'(B2?**EJ_t`3(hW:cH#.B`07Zt'\?P^,jFXF'U^&XE(^U_+^C_FA[>N(&&e7R0qPI]]92An>n5RiI>Bm/qiW<mZd^fqSVq$:#0=p)jJoqHc+hl`IneE4"Y&iRL*E.YBR'eKRHs*UT]Q_$W@N7N?(BY;&BHfs/^qW@;5k9>Ua*A2Z2K0\Rgd8fPg8LM(bWU<c'fU^[Hl,T18d:l'4pi-"U%HmJeoH_HpJXMTeOtk>nh"p-s:f/:Poa5nXSFt&S$+(@?3#@*KII`SD?LfU\^/Xe>VB_<#d(,5TC)kk&?gE!$)nT!Nna1[:KD2"*[>ph=_[b-]-5upk:Ts.(NZW:jsN1U'hr4Y%fYl8om-eU@'["_&Sdc4kfU?)6uhN$Ggc`kJGs7P^iX-e2hd[R]QbF5V@$\b7\-OT*2?uZa;AP(<'Nn`H;2#?+!%'qr;B&@qAoo,W_FZ-$K7Gdc9Urj6RflID:sK4J80Mg:DQE/V$['=c59SirX&<8:>fA_Yf!#U+p`Hdpe9ia+^ecNo?V00rZ]V_R"dS]o1[]LGm3CCrn/=;AT$)ftKD,T*a@#VTtg,r(K*LqhKK=K6o6I;PC(,gH)H^KUO1Rkr8I\]Sn]N'X/'eh1gcd@[)MYe0.4h\T8hBWU#XQMrJ8BHs&IhdLh)32oM^JI7c%_k&rqE,jb]C-Xs?FUJe$;STQWH7.nI`!V2DrM$bA8<l),1gCB,Z%lFE\("JT1n5.*k#m9hHK5Jc@gCYhK?a@>^*.IT<5$YA)9(Kl[$AsQ7b@cQo*OCJjP3"a6Rtb&?Ckiu;V_lE=JF8DHY;EpSneR5qCjp\_C+T.C\'.X,l`J3qF)MAcL.OF$.JKXRFXiHlUM7uaQ\BdKJ9aCF;*C$SHs)X'\2c%$L?PO)HMua.4Y?f9@AL[BnaBY<WuYs3:'l$006:CS1n`i\&Eaum\%;O9Y_J0ZXPFWF4W!XS^W4bOa@E3#V>FeGfgr,%F+CLK":AUuDSf*ad.-Ab.X15ZD.8bRAb[NG8gQB.KuH=Jpi*fCF`7sfT).3?8^Ei"O3OTsmq\G)qknqB<<=]JqLSTZU,BmPdo_pBH8bJtAr6oc#Ou!D/9\juOt>K5_Wq:S^qboCAYL`I/S*UYT?N!1lF,=3(kB0i,&(,DfXBg<?2ZK?`j#^7?b\9b5$^??;8C+:l2JZRY$e;MbLj>8)[Vc@_Ia!IMD18ADS!^2L'B;I1_<c&$fM"]+F+Dr54+"4L6iD-Om#Wb6Z[j[glYWHhrpj:L_3^Qs*D:Wp:5"?_c;%sBIu5r;R8g+_M<m4:LZ%N>FS3F0s%.0'Fa0o.*pGaCd`?.f_TO8\$(fd;4c^UnTul"k[NU#]PtJ`aZ0s/n@5Hen,LQ!785D0@9T<.\#u+CCSqtO#uK86l8@\n-%6>D[@Bm/38%MAk!ThDm0RkDrDI$&(-PX9fhid*Zi>"V3W)#t$?X\IV\B'OaK&1iAh)S7*!V#5gQ#N0`usEDNE3R(3Y<R+(UUYXC3F!c[*[0u'ViA"CP9AIF*hc>OaY3l@SAmd`Li+D'qOV+1M;^bICiNh]%M;'-rs:N!]c.R;9?65%$;NVbD6ujSBl8PFB?.%G8-$5V8YDImqC*s_lg0thnEb1d7P%\'hf@ne)3H.=D1>?U8rfp`L^.q#I4u^`e#a)oqtH8\-+"-\Fgq`FM,9W"mY*3e#T/'pp:FQZID-Da7'&aF)oM?(0^R$nVkAK"^tZQbN$K$+qY82V%6L_.+((S/N8G<3\gGcXJK`_b^@;*:diG1,,np&&/!9JC$?;)9m?^3gQM98U`[p[ogqS(A)<\JK0PLuPJM<?(4V"#QqSl9bXZm<o"Ou/s#_$jFAUui2`&us8[co',>KCeHQ$+a)/0VcN26!r^A6!#HC_suf#i+&>eLKK>O4a#K9]FMHm?o@/BlQnRbo,heE^'YT:Wm&[]C,Gh9$AM0Z$#G[ra".9:HA8-$upbiC?4O>BE%4,jsaZ9$S=%7lYS/I=35`!+G<L&s,>(i,'AjF<%=@6a;HF:J'sP'eMSNC(``<rUkdlqKgOc5On2[(Pu%TZa!4moj@?YP+#9biK=TVKcgjD9^DZRaHk//JZaV4^>mMl\GO4o2O@n%8,h?sNt:uj>I]k6.ppI/-c;Fb93bGF-f^0mOohR\:7cd5l%J_RB[&3GH*]$*q*W:>j2u56DWTTNWN/cRQPR%J9SZJf>#m)MGj<6l0Ola4)=(4'mpD:fP]f<EF?,"KXSY(MV[/drnnNA>,1p_O'%6^O/-Ui8/8>qUi>&pt!7I6>25ihN-?ff]GR=aW\m<0eQX9;Un<)S@P.J?cqo1F@#_$AEBmJ=L+)U(WgU"a.k<;HV?VMl#61':-?552]6&^DhIVeBfkD>>J2#eMCW&:7JS\=Sp+QrmVA'W]0\Z(uQCFktACF<_Cnr]p"^/2mG.B_4UgC2TK\=&a^)Xl4*GB+nTr%.`S,!V^OGVqDA-\0I"*u_SQ$14hY#to5F,b\#$olB@Fb'G8XH:ZBD>gQ9/pEp!Y<F=W4bV^]JP.g5kis4Irs,WZBm4EM_<<apIOgK/qn@&;#4HY,_T@="Le?`k7[LHq?$qu>!m8+<_#79<uE)tJ325[_NVF'1/n>Y6c-pYff)id\Z.&dRbV`E@&f/b&RE2I_<?7"R_K@[5K"+Y^Gf"lcGqgQ!j4)'Z/:KF(Ec?b&\o`:(HoarMR""k[c&36L'"9a2FI;9.hcs($BQ)lm?8tb_L</CXr*el.^T>Yj=n.gi5=VLamq)Kq_f.pJ&Cltd]"mmP/me:670e.+p.JpL83N!mkPi'Aio5,sUR<s1^DT],E67O;`Hqr1SVQgqh?4Ep#.,cJN61BuEVN<&42d97+p`Rd2QdhYt]Er2"lh<F_:.ROj:8I%?=.klmZ;]*jrff&$pV:Xc"d%K9=e58ANn)27-[7Vp]5fHAPF\o2I;:^uW[q6Y_&@!Ff`U_L2R7Z:L/A[Uin'S0^MJ:t%U\/Af9Ru4mGrX[9e5tKQ.q!FrlODBp[ooq6IkN"3Kt=,q_TIJU73.kp6pbLr@W'9CB"!!bi%-UqHHi"Y'ACZbj6#MEm*/IqH`&Pn:uN1Cu?g,gXE$(E<MKn/jL%O.grcP=9OG<Pp4@<o*'/hl=E7'1O?o!p.m'"-%o?IO'@H+.uk)C)cXH@J]C@$e(3kR).5HN'eltTV/EF?.dR<DOQJ='qT'(F<Ad!i7"DpAY2NafH>uZb?NEA5Yf+nFhf"3e0nc7lcXs1p^$GW@Hl3I1Ws'"&NU.mWU>P**8h\M_!c`*!;l;2t\#8gLQlG`)OB9^?7Gt]cT5j$gYTF'Z0#cBp\T>1D7@uh5=9hauIo<G66D5\7\QaeIfbHH*IZ!aRV*acEO)Frd<.;LmTTm!0><WVb878_&6G>/1nRpqXS35b%%ErE)fpin<(MFJ)5(/k"l#J?rMjqsjG\4W9^mRSL8Du&pEf@)!fWLaJi+o(H7K64/&oRtcW<K]>U9"]1U50#RjiDu]QJlDhYf/[$$oqf?,BKN%5/]W\-L"!ret!m<6Q^aVKK,Z0c4JlHr7UO5=\i$N\8<f(?Y-h?]?jZ5Eo1U\'EFW"k8e$KcfeR.5E*@F6Le:M'7`TQK.Ik2mi8d/bdsmX75JU!j(sZ@9^<9i,P>)uG"rXtk!IL[g66nNITR?7a>J&%XNqAj8h_![!hK0t/a6WKJsdjt2ni5)dH<'bXu_8"H'b)l3.]I%Q."\jGBme3e6Q>L4kOqpONo?L;me^i*m^lmOSiok%d>o,FU%T/h-:>&f(2`u;VUnBQ6Jq`np,AsHB>(XL^91F;+Dp1[Lld;Q5Ve(/86RAgYGOJnHCA+SXGEA'_)D;Wk7^Y&LCf1]ufI,CV19S672nsUNnO)-^&O<*9X)Qn@QFcafm.;DRJZ=RhX5@"`lm]Ng_:`p:'=>8*Y.]Y'"Zdf]1e?,67@7e/'&*)Ff2D!kEqOSR6VZqP?U['+=]N`Vp79?oUV#%JV?7"$,-0.'AF\k/=+73/7C!`eM7&,[Ft\(L7j7CQ>RJ62H1KVjj.D[G0I"GU=.uma5-sIe\1B%gGkeCsNWpAI+.+]eks*/TV/F2C1q(DLs@)!o>'$iGqUE4,P`1l^DC1_!fB\"3lft$#"j6RfoFDO71qa.!o#!85o+0]>!]!ke%8%SKERcVoNjOZ3O.6f-!ecA3o1S1,YI$_th[Id&7sGG-bgi[:I^T'aI7]D,c(KPiIK<OM`_<kHT`3f\J;Xp?TaOPQ&>i<`NSQDOPNNB7>`?Pqk`i4-26l:nhaP2Tb5kVK"@3<j-7NiTad,"#6@e\,X!"d8LZSa@SS!2Rhh+?9Ipu^#lZh%7R3B/sq8q?n"#5>aC[Zp.e7@IkQjlT#9Vsgg@W(%W>f,71j!W1r-:;1H2^Jl3HUG;.?AGM5f[hrtq2A4G\u9]R&ZPNV?\"/0*[N;b)BSkYPN%Y-U&?8l\nqWdkk=WT7#pRDcsg`:?XS:Ub2XaqQ>4OP;;@>jd$$8;I#0#r-X?I1tahJ/,7!p:F=uPO/IdOsY&dl5n0d>6G$*(O5[b6&RhA?Uf&to)bHrGseQ-!:E,QM=1mZVs:_Wg[@e!>jYUF4(ThrBO326Dkfuf&'@<Cn3htX<?<>_$]E_\*IdP>Qj,Md'ccmlY4&Fp(Uat"Ba-/F,TN$+qr0`FV??3oDJ6TQ)aG_?J7jn07/'M-DTjAI[]?#'3gNQhf^aIY#_HROcA2(pR22W%>26NQ4fY0rkZ)hB@Di-Oe1gnI4':[P\-;-]&JZ;aYm$nce(;d.Ys`3C!!`YH#08Q>Ou'V8/Z?%T<'%"?&!?VLHa/89cN2A-,DcbeTF!J7\K$BQc1Ap\"K_sAcp7u_?X$8+Y0!TISel%\]G"8?@c94:VodoAquj':/WEL68R+d'b+*u?=].\d,=Z7pnQ1'qX!.u&IM'ceDub23NF)d@`#@fj(Ohn!"9*G8gF5U:XD3%!'("3EqN*+k)\Es2i.D922@.3!KLRW;I`Xh?1!'Ind0<iRq3ZO]lr;87_k-C*332Ju2^"cDV>#AO,1_*9?C8Te@Lj)'Af$_6\p>-*23X_X-Ep2h1)m(qAHXhc@W>pB:eguu.Mqd_Ga!'5e1kQ5a.\^!&;(uVWPsj=_m>48:(u/@h[S.YK,79K#g7$?#;s:(3:4-;gNoh+5#k7!r^\qo<qs*$hOTqc3@TUR1YA/WH*pRhM9P>[Pf*1Oa/=tPUoa!_08BY$Ib'!`!3A%uI8T"HTnbk!hnWr9YW%&;c^:U3s#d]Z+-I*Vp"0r8qDO&Q5Yn86]7r'O,,Ig+fBpa0ScF:EGb3aTYea](`^q-dklL@h'E#g2A(NdF\m.m_@Kn]EJK887e2P`ekiQihStIMV9t[d?kWG19.rI&r(3_H9=eIPQi(*r@29'J$51Nu_/:8,`.V"+"6#8B\<ZqoLW.,P5FUN1./p=GX(Y:[nIJ#gP!9[N?QY8RsaK)gZa,Lga"a-/U^9_.t+S#ah0WgB/BE3W*!7DnA"X*MkGiYXjl^Au?'bW+tGctpKS$'GZ]iS`#'G_,r/j2.le\bQ51g$"b2io%^ceB=F`ZnY1QjZ<VD+rK.$<*s<SOq@`G5$O%Nn0e@(@jT_Ms7sU`6dQS?dsbeB:*;Ga_+"7>'.Q,!dVUF+KBY4$6cNC=>Q]X^1)Jc2eos:=/'e'hjQm.l5Ap!nWd>#3jaiEmnde7=iE@,"'&V9oHE*HE:C;f<8S7kT9`bZW)INC1fGL2SaZ(9$<n9@?2<,Vr:APdYVIeuH_$n<%h@28b<uR$]5kcM^+N@Xi4:PjS>p&k^/dGNHIncb,4kn]Cq%\d6N73(aO(BHEk"H;13Ta$?'B\fH@RIW5r!TP19?7tZ&oS=-#V[be)@gdcA@VQAOMkj-Td"1C)[O0b5]<L7V0uma=]-?TB:W5e/9afT]@h@dBbbI8\BA9LQc>l())(Hku(OnCSB[V[UQhQZTfdsS_]l?:Frk$nR[[V27f&j??^/uK[DM_C#/aS8PkD<Eo;_pm1B4k9td&-5(D2B]@GFuk$-LZ!&-!`:rKsbS$[0o$UDoQ\hT^-p+I%km@:2a*WZ/[Itm)5kZ"ct=0+(?[g.r)kS$'9!E:J8,8BI*5%pftO62']Q-;":J"W:Q0b0mkGH]GT3O,<@0Xm`>B'mXL$le-@Bg6-eB"`IG@s<W+P3C)=O;0?2CK;p/)TO;CV[tVok_s.kD).kcO`XQI\q1h7KXN9!@`AWo[qW'N!ECc@Fb)Sm8,=`-'%2-4q-JcCJ2nh4@4>@RC<`sZ?=usQA`,p-`U-20.)ftm.1AoJ.nuDSQS[bd]l#N3A"6:(V=>aQ6@!!NjHP1k7qSTa1N:6rc#=5&r1>Ye,'4q1SIbFu_T[RFkK8i@8L$X6Gic^EH6#BSb.\(s['JOu(/D1A;PEF27/5bPjKE!]cf<\NM@W<l?HH??4j554\a!E2^>rY>QjgeT"pq*3Hg'qQ25F;g2+5D$HN"mq7sJ"kg>e$1GHtp3^#G+53%h/WWG-^0*qY832p*\)-SjkJVrs-IQ)In]Ao*<@FUL-lc\5Ym@#k!'C_@:%//*4pO+H^PI&9CpZ-5<KC-2e,5jPN5T5!E!K6T1OP(!b,C)<qq.L6oNYr`1s.0-@^r=OS4\L%H`n36fa)MP]Er\iL')+XFI1'T0s/m_ntk&6&=7UG=?7d."fWT'rmS9&NJ6$toC)7gM4kWVrO;Ce@,C,>WJPs2rj1ptj0.LX^K]16B/HA!i>N8?_egKL$.4W1.FiO<=`E<82.>O'FGOVQ_e)^8-Q`]q@3W#*%[=[qn)0dIT]O2U&dJ->8j&or=FjF>\%)Qlfj>_]lLc:S0'+'mK&Xd2%'=JN5M>Mu6L+0pP65'#-=+@YKSgI"M0Z-5nrCOTA[X6M'eh+?4*"F(TL!<N0?<Z?L#NtoIuVnK8;CORDpI@Ygd*hb3jgcemQJMt[1gJ#5p1oNccAEcFu\'u$ETP7)g3I]uP6`\MNJt*:_;efTY:V.5gp-Pl-3;%pm7ibi$rS`07b)CFKMq0^hD[-U":/OcB$M@@,ia(dR[g%AjSfn[5=X5+&V:';U3KdVTH$gQ-8QBs)K7TWo`qVafhI8rW\Y$.,"3G@i;[dCT4p)Pb0)be4XD_XHN<b=Y0Z2nj'q($KjRM:4`W=KSTc,uj[5j*3&dlfWi2UOu^(ZSsb$!d&Fhd1K*^ks2XB^c-P_En&j;;)ZRjf_#&TChqoc`23_t$Y*F/UoIqVhc%n)b*f:).V<eY1ip^<ss:n`O^s)m'o!+4`8:^l(8%e.lffgAL7D9[%9TVe$1ZAIf+Ya/pGV8?k6Di**\X\A],B(YAf\g1gG#Oh;/FE&,.[=tGh/-Jp]JD5(@HTrd;G/hDPZDL*R0cHAMe@-b3(:pgJ1Wkj>NbH!nQ)u!6C.m7OiJ_%Cm142hRMm5;/)i.]o;=MK?".[4Vmq_6#_$D8hc#4Gqli%Wer_IicTR&;V<AIpPLf=4\m;U'$'2^,3[:[ACi"e@,(/aC\S\UjHJYE,bb'o[QJf+D%\[R<8e0j[5VlrYTb//2LE<O#b7&SIT=4#-@!=d0fpJeBti5CY`a)(F3Ff3ke+A2#QI6=Gqf4b0fLU0((nuSqQV`m[u7_9%Cl-G;>4k>H,<L^annnOP.(j/LRT_b3F62#`;:i?ND1?:h>djB4MGZo1E8.I2OP'APdU4MLib(CNGJ?QtfrK1R(H%KU/3rNCf6?Y4TP'0!Y%%@QM3eQGgl+j+sg*>3&k\JZ)MfFP9=0V3p3,>-[d.qq@\<&esc7[3`-Qc*E>UfA\/AbOcr(*nUTX5iaO$n[uIE'p1W;fo`NC6+9GjHmNi*=,)/S[pu5bq5R]d+qOPoQ76#Fi9GFJWqI$\`H;7\M<$er*P;1SQiS^SPU2hTRQQjAUu^Phi:Y,eq;_LVAXrpj_K[k7t[@beC?]CG>q%`HS/5.X%O\N4tDsFb_pgGKg8W&KN(da=*3E-;6a/Wpf:@UN"=!pr-G+<WYDh.;ll#0%&0#Vj&W8:?11I6$);+Obs^'R]ItK%Yf$+g1%%c_N*WnHqH@!M6=W_(Li_@]cok:4oenq<`.**YSa8$OfYpl:6a[bpE&0<QG\bO9mXXD"0@ZER3(X[K2X[fBe.c,&RoM4bE&TU9%B`h#WCe.Fl1m;4._&*G37QO;O*b54r>9!WYU>CkVhE5MuS$BL,*usP<MW#Qg=;HPQ_)?,)!75!b,XS/YK&WF7`<,lg1m^:m)cSl^Iu`C4nR=[AYepG5>p(AEU@59es=Z6BhXoHfErN-;C4Q+i3!+<Id2@H%43`f?Q/RF/:`>>lbS-2#J&QGQV&B/ir"283JKlR"S#EXm>pV\frCE87c)@2gTOO9,e;s%FWtda!EId_7+t1MV<592WrAT7,HG$RFF;[cTcEuV?c(^mOW[`J,rn/r?[_RfD/I%<=\*f/TGa-`OB`-/O"t^r_)TBE5Y;5P'a*gLhj++CsOsFBeqD`.I:'Gg%R_YCFR19;3CK6;3pQ\VMr3N^BTp7;T7rVAO+"lBQ3IKI??.G%0&s:lV+i]<A]Y$`YQ"'@(NR^E!86ud9M*M(q2N8$%jdmag!F6<*;.*[8Nqj$1[bQ!Pa^-QfF!=F(O10T5I]LlPT%f&2TiX,0Gr^%S]6^J<p!=\DOc(5"l'*\-<OO@sdcVClSCFT3P$eoP77oaj_"n^h8]t(3@N#+;b#$csHH;9'8JaqF:PjcE3om'aN/(L3=oBNc>\?kt^?t4SVF[Uks;TB4o3jrhpYad(kWm2NiYuC\D.U.9pp4`GKuJoI1,ESln@9b"IfSmW?@Wgr@>/6%'7WfG:Ug5Rq[oUXL[4oTfjNn,J4".i7bPcji&R]2)U)FcWu^C7?5%rUS5F9FdUui4d$r/?kYWf#Ho-AUPK@DK^3%+PrK)"*pNSJAHJeU:Gs/kP<18a.T[$(r&mE$#?91q2dN-$TS70`Da2NFm:N9]/lM@,oCHYV_41\Qe/ajRRrF\&0gCh@#=p.TCW["A[F+kN_b!o#LYe_GosS69"i_ceUG+fL_DKVco/=U*`&'^fXY!lB_^\e5B.WqhT^7Rj.rj3)O8Fq1&gstJ2)>:rM/:b`^iA"!7PE&.TDU\!'!'f0(h&uVO"]?q[1?&OmH1RT7S81L"1Y7rX1Es2RqlP\quSR>#C27TIh'eB&Ht5;ltNl#qXOO1u!82hs/t&6<;hK;655ZR-iYDQQh[9IVS-<rj)Z9ed^rdSQ^tiWhqbF$:%Eim+WD1"Uu;[(*Q6I*X2Qm3J(IurZBMC6BSEc2;"QRYX1pD1jGhT<q&-lm%lJ(lbS.ca)HrjXKQ0(lB>_)X`(\Or5^*_2]gV8^5XkgMC1]4-=sF-daLJNa)Np:.mH23gr`^.8D&5erHfHA3P8LGD\ld.Cn/XT%id1[9EHpn)*U4c^"B*m_)m=ggr!:P7GFW8G4P9f+7IqC6:D(rN[Z_-3.?p["3&<C!e)`f?YSLZ'n._'b"!*./A\rP`O\DfgtdRY=3!%5S`40Rm'&Li.l#c14O]d#ed6D"7n@ZkN@!LW?;DRXL9t9BE`giF]/kGaDej:Tr5U8,.QD,J5.pmOhAWNHfo2Mk2_jb(aQCk2L-]0\Fm?\s>%V>5@u&"B3Y.b%kNrtZQW9_/W(=LV/aP]G1!Cg(%W^]2<Z@sRM*/<)9oVJ:'F<C&76PT6IL>E<-[T9PnD<edZ';8WEZ((s=>*>##tSERR'jd4=s>"6?%^hP@;g'8:e@R0=I0#8A-BIsKk5g\U*DU*!>[]K=e'a"ZeN;$Y`Sqq0F&SC]6=S$DlS*pgd2`c(\fU:S2HYH5-`3B,Ek[eN:Qe$9RY1O,MR"K:%#Y()dF[rq2]g:EtQ4he48d,+ktR(#gJo%cDVqi:]m]YfIJa2\k#I1gV,4_h-B1j9k?VuQ.UBFh\7/m%u@)O->/)8?kEu1)fe+jJ/nfo`WNYn,h(a0F:WMtm4&Z?;=p^;'n'1RNF;^'ga0+O/A5HaRrI.89XnB)=,Q;-cV17'UT6s\<&ubM%M*T`V4Ts.%5FL%7jDKsLR=dmMJ\uT?LB`,&1K2&cIOM8l>dMh;[1u.4kD7#"6NNC.*\pTmDKMHcDZcGY<,K"MX.?;fAqVeXrS!uU=nQb1.38A,nPigi!CrpB6"#8<dUZVcsGD&\8^pe:060J\(/?N'=]+r`7cf7-#2;:1t+ItfV4ST$lrI$jJG5<4Z.gJj!aS=DIT$\!!OR9.0\AVh`mRJrjjOFQ&=%o1e(@e[(qJ%g9-7;0UBU*or/d&VS'*$F8U['C.Ln5E,c?"C^MdoGJnS`Pk?'qKSEW;nZiF_N*/8Yflq.:>mQc-#fs"l-RCl#CE[Q@0VkE%9GN$d&"7J:5::h!nch5K&:3Q<;(eYnOYUSCQFpt)+TKTL0g;X8=uD4F%Jf;E"Ctd+-_;pDkl<>@n-VZl^q'F=`\?G2e%+5Uh;n>@RM>!u+lj^WqXEg!,<Omn:NhVXDS@d'F3_J2dI1BHhLDP,%!1!]1WO*c7,I5<Y-S1iZ%e%@A+c*@$0t\mJSJ]5n;,jJCqC'phI?]`GPTKL1Ur>Zo_iusqo;He)`\YU$Gj1kKXMhr0buFXRiGF>MC%'Ad0s=ec7E(qMmdGUmMDq)?H3FmUI)IP1'reCR[DDZm84hc/Rb$B&_'TK9&/ld9f]05M%gsT'al)L+UFQT;9UK)7Q9@q!*[ht7;hX4j(kr#4/ALV`CnmY@W`.<LUl[I61cTQH]KHZ/!S5`OdaHfm&7149imgXQC-o!?bYtXK5ui(oYQ>`F/fi"oS<ihqe7J18S05`'VjOq43B8OeiPa74VAj^3DlC:#rCO.^oo51%)Ae[NgY>DDhA+sd#3C!PDUaGjRk$[I]h6.1F!T^<ao>!S&tu(E3A%0I!l[&IZ!jE-.o.\M1N3_IH,7H94Fn8>mJq(m%R!4DViYg,7H@2dO$qU&0VA5@bh2Xf/hQ5['L#pMZfD+C`q.1m!97!\j5'nkH&`A\m&Km[):HY5!X<edVOcajHdcN#m4e]400^c)*tuf-K6,@Uj:C;VN&,,.4QhOn@r;\,C&RULt:+mA+)"85(%#!*F6oUPD.+<[)[;CI'RWIXYJ:c>0^dVS.*X*[Z%#3XuKS3cad#l5YlX+-br3PQ/gEU%epVI]<8kTF;gmUU/`DJCq^h'QKc*>d8Sd%5k9&dfGIoSD2Q:/Y*&_B\gtfS4^Zg9-t"2G%ZFaTU,4.LrYP=f"a;NKYCKc\6#;$n_*=<U3WP?>6$&F&B=Z"IC7;@[s#Q3@cIW`N9q"t7QK3$r6\p3)qd`f:[4!nM4!\DegXC%M$"Ihrc/,6Js"-Mr!No-)rG:*%WHBpZ@@Pspo?,35FqB-%r6Wsn5f_EgDU1[B5YrPIN@1j4]YcnaU)$rL;qE7H+eO2gTbV4tM62A*PXAnYZ([u@6//%]A%1(EhO1XQ_UE;V!2Rh"%XCM#n2YdBD!ZsnF^MaKq.!:9eiq7r+g.ashn%:G=&pW_8u@M!lSqJJE7\c++D,q0-a$kh*2.ikq:![6=2,O$'+aB9eJou=6,oW?$lTl.:%Y-,-naSs+kSkmA"D**qO;>ILNT*Ap=Jh4.S.W+DEutiLE^4p.nZ#Kn^Fjc"G0PJIRJD?Ln^!9lsVqD;;&;Eg>H5;mHd0E'n1l#cVM@&=&d5&9]^Y"YY1Q!aM_fp+_qQF]T7K9GS8a0CXn:So.m+Lq]gM>c,_p';rHTLp6R3"9$Z<AKe:g(1u48i_1(`B@P]qH9(uP#nY&a9ITF.>@"A5%^556d6^Q,XZAM$`p?e%g+n<TKSO1@XiJIA]mPM$,nb.E6,M0[sr;C;Tq>4VAEUNt&T7GbG0I+Pr`/cWD;R0bW/Eflac:m$6hd!LCjON(QIEOA=X26ce&T(&TB=ZSqD!DBNe?KMt\No!s_n2^Z%$skaA\&2[k$_fgC_`c&"+ML;+G1i9%%J@?QT7n.0$BPQJA1rSHq<SlGs,PRlPR(dKuXWQ&[L4q^\/:qQ:eId=-O7(DW[&"p9ofuS]0;0Ct=+#\(L]A.K\;PFm\RV+WeME$77ssn>dmK^?fP[&m>_+b,IDg[#IUY'EM$m<bj>,D[TW)A!K7%-0G5A)lpPFfe=-nV?_:Yip%so>sNc_Z_012<#^T\[Z_!(f7TPD)e4bUT?[E_W6BD4nn%_ao*-9`rS0_GVBFfr0!moRqKS-TD3gR7]Od>PC&Y'&'a-4uM#<qj$-Bai*Yi'FpFLXY`W]mspk0h@llLiu03ul9TiBto=J`OH9blssWt]_>?`k2I?^rk`EK[;CQ9Q!(`Ot8)WtM;O=[s=9e&E(9F8,FD.69Z3;)m'_D.trin<>,BoXIb@\XTEpgYY8M"&HJ"IO_XC#L<J`HUgl<)hoWLJ"*FhJT"OZmJ0h_m2ZR\@0nndqTt<Z]NtpR`:^7u8E*R6UFYpEqT7)P7;TD!Z%G5c`X8^?fL7TF"6n+->F;UrhldQJ\kk&VLV3%GTYHjJE2]F"]7>do<%7k48I+SnfD(PN)ilI&-8)[;NR,DoPpJQW7q&DN8^\?7%`8\2Cj>j/'Vnc!5UDr@+ReE#T(iIbLQ3AVoK)2`E1&<Y*B$W'B&?kl;gm2=ms<-Q=GY01n1pLoMCBJNY39B\YM08!pkIs&#nq2+DDYtN8g!`/1[Bsc)g?/HfP]8Q&B3_hG)\iRQ.pS2Kek(n1D5^>VOXcm,Lr$c\!b]\2[L2r4!AAR'eue0c-mCrBB0oXY.?mA]$YV/oR=2>,EtXjYm2[N_C>XA%2'B3r0+YHV^!5qg-UmRhokCfcVmDsiXVQ)J&'Zu=B1VFY+,d*.G+#>r/TSG!!P%&pmBZ:[BUb5RYMZ%rF_rF/qr>VR9uq>f?9[YhtYl\N^XBTS_(B_q*U;rhF(n9Fm[5YVR2Z2T8ntB%8`JF0cEdLm;$.#$NW0lEL_)TB/?2r)t,cnelq3d"F-%EkABp\PG^?$Ln>`KZ%L73ig)0lcV#/Gb>/#k^h)TL7jDh5Z@neA@tpbLFIL*`$q^ZI6f5W'U2D1,)E4(l5"Rp]X.fuF4iL,rqZKQuL"mmH9fVGtpbb88Gk_S.q-b4r=EBo4[9^DtaW]]7$O8XYD$3Qkn-/N7^[l[APAB(&]SX(f`2=<?ac@&?=?a+WK-C0sU912^+)Il.X5nTrM@2g<l_0U&pZ/cbGo6HB\nQMY6%3b$K+oZ$]t8KZN,3E@G3&3o-j#*@C3=,RZ+m->i,afAc!KH6Zn0`+1"2o\A<g\_OM<f.p^.%LH57?/3!Sall:#We+K#6.RHC9%2Y,,an!U=[^K(Jug*plq4SRM`=/&eJ#9gl;_Aemu[uA$HpCbj6^Lm^J7p48*hb;RWSh1Jq_@a3(gjdp4TJg+TMhndDhR:?h2>,H=;5OtB6CsZ3b+j$?e(u<j.rmSK)d%iI6Y$N7LrFTlO9iVE)QuTr"=c0dkbfV[.J0nW?SI:YnE0">F5R#XDsR7kB3f=I'Ad3q<]2XKKa!T8rD<jGi#:ge0J9rg-P>^60"dsdG9_;.IGp4[PnciNaYS1Q1$4r[0'K-HX/M1DmW5IBcCj(T(8#<AfMCPi@C&j_3j=8Ud3?p9BnQ1i6./-MXF/-q29tQY78\@(10(XEBLsrRMRQFfGanOIa%duAo)ajO.:;AcB3=#qCmD&,E%I+j9Hn)b&+7//*p2p+pE1+5A9Lq[b;)5=`\t/I%S]rK6V=NgV^u_!\N4K$Ru0?m2c"bP:fi"+8:<M8ptW:TMo+Pfp[4eXhWjBsTEbM*(/4P@YJO&<'-'+]c,:6Y7gBiCZ>%>Q,D[fF*nGoL?OU3!1`&Mi8f8g+?245:CTY;B#bX^290OHSP`9hVBD/=KoO[CXd"XHYk80rb5`pGeP$:"rf.)e@GS1sOfge,N"3aN0HW!8KS%GtU#JcXKb<m0OjsTa>MD2HCC#YGk6pY1$6nNQ,rrPUOThb"d(j2IYD2,q/ftEXmVF*Rp`Q:*W8sa/Uns?qXXh+ao*L8Fa6g$(QIF!\H:em+1JIjo`)*@JepART8aCSWG]4T&!&+/K$X^rJ@&?Jr^T@5"OY/[n:\e)f]T^%<,=qcd1=[F-%Z=tFi-5sFUkX:EYL5hc!pT!E/[J:^Ve4@\X>>')e9SjP2]ZC1-i&]?JbSCa@5kil\lh4<6W1b%#0C*nM5tWmrA7Rk!,0<Mtr-QFXR@0kc#Ttl$#iUu2B%0Hb2mh6,5\7qqRQGGhAK/"N"AY(aaCV'45H95TNA_mNod),S;Y=->E4`I43ShsVf.?eNVDkjVG?<]8^](:eViuB4D+%#jIY(PDpn4/i&C[r\\EaE=EcD<11us3]f-/*!-*9]"YArSh6V"CSZl*,S]2gU<.G;QM(@DTUl6VS&3JZp*Su1croNNX[\XT9s8(hR6hZE?330U@OYObM8n9?mUfE^Z_-S'#^GY'rR5/l$hQlG[2?%r\%mq!-uRs`PqofaFG51H6GaFR!1h]Y,O:]7(^16?55Ut+2;"%jms3p+13++Tb+!s4RYJG@M'jikm`WTP$KBPiAkltNpoaj%^K+jA9U4r.ctl-_bg;\mkDc]Nq*Q`*.p;ii0(]E,[WQu6.?<N">_0FF6mD(!$:Ksm/n==R)+MO9#tK!ki.4V%TRTJ*'C:u:[L:Z.7nU75d:T%4%gEL:7a[(di0[.7u&!3_GX,i%Nkc6KW"YEmJ*$TX.8!''dkf,q7c3.hhMTeqR3Zjk,&bJbqKGr$Cla3^;\\W1&fF'T_M4^GJ,i#^+8(@Ik_)!g^qT4Q[$35^mkdgrPbKW!1kZul#%lo(3*,Hj;CnI29=(G3em3Z>SCJM8V"Zd@ir4NPW8:X3A)nktl0/Jnt(1Wq7u"mu"cJ'Bo6L:[/GJ4>L#Z(.m!0bX+$P#K_4*,iFKNYinlH65BX`Xkhm(*''E5UrA#7q%Hr16gh"WDTNs?Y&L$>Oj[_clJ:GPY?)k6=ZIKWIL8bF"8=%)Y8h6A\ieL<ph(:SioMNV>A-Kd,Rj5(ocF:]Jt:@FP8T&7lbD$B`tSJ<hskO?op]ul_&4Mf3/tLlIV6p3W,MQbRZMbiAfQt1"#QS?+Jq3rd/Q6ZJt5i)"+a<6!=8.KL+rq6R3>FoiUm'O'#27I_?>)#KF(8U*Pna[,WFEmaE_e<^F^pMcAa>OGaiUHrBnG.ctN/%QC",p:Zh\*,uUfh'NF=f)eZj2muH=Xpn`k,4bGcMNtZ:<6+9AiWp*jr>3"OI(?0J`9Cpc%SkZfAnPYUZJ"MU@YN</pY)9b7]E5LP3*`:rh^:<"7k]gJO4@Dnpg'^-d8".PHLLR&s-ck,L+XMFhM,:(K/s#4\*9W\`E;'N/PT+nu6(S[R[9C\feJ2$#t6=C]?U1N>5,(":NQ*<_3HpR6WKPNIY](]=;@>$.^E2#8@n93-4>6'Vu-bFAJQGjM=/EHWJC3XQ.9UZ&K*;VfAbPT4t@KCUucl$J^H#\TjL-*WT?[TDtkWU8qQ+'NI74*.mkZpiLSa&?qJ4ZkRWghQ-6!ebZ%^<p\+OI^W$EX:I)8h8gQQUaZ/)TWm"k;.&]71BFCJf39KP6S]i8a-MWG7;Pgr8=G&apUj37RL^_>`^+7K*p8qoW#OhL:W$T,d0=GR$WGs8W]9F4KW?*\5UjF<&8]Nr!U(m4RiVs=?irDfZ`=@YnZQX*JtM'NThXKZ5j-M?"6FLB%2OR%Gs"okRS-.]T+iWk.2*8fnICpm%6=rR&(5BHa023",aP=;6Ers06atZsIfs/?=g:*/Z*^ksC=L$P\m&,jh48Y-S)*`9s+%>J!8cg6gS`[;YQ>/S#dmPd=TKgOBF<.YI_@#-UtqX$#gCqUUjK'uIRcAFmXot'U]!P&9mfLhb83D_CHdW+Eog#2-\S-1EE,s1lm,]V^&^&f'Dtf:i[QAo6]pp%li_SV&4=/HJN<_iB6`SJq*KEiE?nY`8sDTi@-r,;=P&sZ+$53X58EcM^DZV-r\TtdGA]i7.oU<`%2H@t.aZSPcJ?m:5LId_a0a.jNK_V*M5/NG8\aZ3.je.PbK"Rs#44`=6pZ7\1nn,73QIFKb:&=_!3k`3,<]K@0W1iYJ0D*?ejG+M6>;FD*rB3.Rgnmu4ZM^`e5HXfIJZoA^1RFeJVR0QX?nfUqBj#O\8[e%`#iu66!egg9FlGijYO@ZANIQ8XR1+hRcPg1KKOCHX>1P.,mM?ihmt+'$I-Ct@HAHi5utV4UL[oT4a`Q@RY=3&I!BEkR[@C/b2p76%NI[)0EFt3N)6.$OQs44lBLC`?,N[7oFO3r9NeAXg<;?IpH"UR-T0[`!jMD2G%T=]?r-fa?IXKS6,%^/8Y,*nY"2-XfLYJZ?VMpWk*-K0aY5ts0IIRP-rV`U\_Vl7_PUhJX!Fd)H,.\<JAcN-5p>a&G:,mg&*O)UV)W&!rE$e8NV(]G7Qa(9ZcWjS*5qMJL6,6l:F6bP9O&3)d\!nBd>j)9^mjufJNi<@5/YCS@S-633/Jp'R'uKO3dMCA2cH2(?[OktH]$O]pi94XeOqEn&<i1f08?J0L5!-RK/>C:((FdWD!1p[%M^bpf*I[)Cu0)q#rbAbZmH':8W\\>K/`GD)6BJng)`r;83t0UlAFAdG<3ph9ET'e]UnOcA[,LhG.GlU)s4lW8dO>k:l_u.!3.@sQj/JAM`D+n2\\-\&l"E]+h<XM$1Q<#M%uM2_44O0a\UmCTKV_@DD?"2V0<T5PmFdSH?.X-;6^()n1Q.l<?:_q8[lffmW[?5):k[@,W03Re1lnoPJd?*.$O9''+"0#9Vka#DQ%uFS%XWnAI05lGE($j4^20RiPD(@&k&!9EWj<d2[mVZ8DeE@G<Q1:S0&j6[6UU+"2_j&bu3Y)&e.X5kg+DN_mGd.]2PqS=]`Lh,V+L4hl4c&1DcB=/LjeR!Uj2u\:@04l@i$L\JQ`a`6n:%'II](DDMY1C68`i<m'(=jch<t?Y#>;^>l!lI7g+q"tj9-o+.^Sl,02&s/]F6*1BmRMk[80(VPi\@B;1bU(JeOne<$s&p!X*hIgt7`:BLWnRc?LK2MmCZSoq7*5eH(id3H@0LqinoU%lM,&G45-mShQPHh_DL;6u?>BnE%PgeTVeY8gJH%l3bGNfL:1Eoi%.G.D=$qX1(B7^N$j%ZtWltLA[;9?'Tg__tZA%h1:+Xj>X+fJsTV`dp0iNeG<k?F<J0\@Ah6Rd9(q6g;fn?>gR?f+[9&6Mm")/G>$(r-P2b16C&;TZ?-8$[..!c3KpDh@``,fpQ(oefsQ>M%M-`+X7\nEB7Caop<c7A%[s!WFYeCn_B_jUk+9c_"7YZ6m2uX05d6lre&hM[a;O\TYq"fSI"4!2>:;^kT<98>!hSF>uA5EX&F=7"WeD]lu/,.A^tF[/4Qn-.c;$qDYSIP2:3t9`CdloN>a5;8l<?dX-8Y7<"udL]PM^d`[`ms,\`mo?""[5_Kph5/k1MV%5*I;%^6+6d=$5hq.1$Fn@S+E+lGXN%U0q.,:^4G&gnKB7ap6d71Aaa63(INL]MIgACO^$b@M=GeJ>42Ik0Y1<EUg"/@_qdu^gNW_oX&b$dYF[,XaE-Ats!QFZnf2&FF0)`&C%6ZVS4'mT?"'Cmr*3C_pls,?n,M`ARF8CBe8B:r(mc\e4rEpQ8B]j$CfX8Ls4JF$+Dl7Z(U)9Cf7k]e*j0^VqNLg?ZC,Fl7@F=OVJ&.proqai4r;q<HU4T$[q\SKek5Ad@d1.pLukl]_bBEkZ@?_!/X,Foa3:&8jJ0!ZN/>g,akEhW6fQ\0'q[?dBB-u#\F&Vc/7>+G&-+M,;s8c,a#3%=SfUq2G[bkc-bV6FLY.?P.!ZX$!@66p^1^I%5JCQm2LolL0JT`Ycl>%[n`XQlD'^e]Ws:HOpPL3q5]fi@:?!?A+K0KJ^/EKO%HVmF\02qimWTiPP\l[$n*#db(Ns)^)%X[GP(<A5N/IkG0DI*TGB;4[qgK..0FXISU?bH9j&/'ftG!+_,irL/8o"1?nG[E7$>HPD8"HobPuZ*&I5879=4>&^@jm*'-Cqo'bf)7IT"lXOhX9@b?:ia89-s8;09k(=mC._\8)i,8<l.L<m]?shU`Xfqu:f:3"QaM5jVCprdH'4(bJPjU=4SQhm\p]?2]G(CL64!q.^jIEf<RIhU<b*$=;bT*.<"e?]=%cYJ<DUVkL5IOVZAN9P\86#D9l)1tMPj:^/\N2R=gC_(]!)P2i7OS?;)dV<hntseo-1j8YZC6B;!'T`f+qmK$S@gaqOF#S&[n>Wt4)#05.<-NQ)/$!VVui2<h^dELCA$8Jqg;U(EMDp!p40@$ohop^@H6@\jAMVCFD%f'W$)^Bc'5-6UbgqnP6u+drGn206jIV&1;g-kjB")$2p+)TLQD=rX*`7iK/Zm:X*Y6^HA,%&;2to,U(c1F8=Yf"kD:s+61._*a#;f'nQp#]ZPH,9ica6gpP,`\OA46*,s0gBD'!nt.eE<nOSN&#(TdqfHl]_YpMI<:V8#HO)oI"`[kjs%-U]6H&o'7ddsAgaNWKrXI$*@dlI#F@+>b*KFE>0o,7PV_;tift#GWA=:>tdjO.hXOX%iC`D'D*Qm\_[K*&ntdH1mCj$V%qX_lljC_5h:qK]FX?3l%]Cb:#c!IS]<olW2+F%6;N"Q2[Rl],SA.F5^@#7[;_m$el:K#/MiD/>YXYW:[-HnbUU`2pg"a5QdW2PKc743(_T*Nq;]TY#cW$ej]hQ>3%Y[H%,9t,_![#GU!6<>-_BnQTNC!!,Xm5+suq661Xp$D7";O(aA]$gKg+PXh3/hJB%Y2qE&'o7LOkUaFPX<q<.^0:BI#c3A7W'DDKpO#t(V#>cuDD!fYS3RDKi/6_5,qOl4SOlI<1b/>KmY`(OE)5EV;'*Oc>)jHg97\TE=e;0h]6%16cG4@S[dH;<0n5!Mg"B9Xd'XIsG"7U%P5#WrW*+3nTc)!C0eqXZf"5NA)E^5,p8G-7L8Een%uWY9Io!+6>Y#fQMQar\?+E7=_c5^rZf3s=]\<3SN8O/(FFg2QB!TQ][KYf)<1KA*&S?BWpKhekcFE.%Ds"hPfmj*/T6E?#sA[\u-rC^]Af>&UMQ<--1,SXU8Rs-foTG".lO=ig[EEI>*q;Sa8<mq\ZH*/aqs2:@UC%u'8@?8n=*%Zg:C<=Qs`Ui*Qs0Ei%P4:_,H0fUI7XoE$^n`cC,AEn=mTuMd@-+iMARoDo&fp2P/Af[*]W7,si*OL\k/eKq&Frt]eESK3#l^=Vcr>8r,=#&K+7kb@Q.IHr5#GcNVrJkY4jnHspf!brH8))/@$H*VXIY+9\]C3=jC%bW-!+8R.SXH8P(Jhbp2FMG-PlDc3;\EWs>Qf/V>tXOhAk4cS_0k,XH9g*&p1fI&=?F[J`4Kf>rEWr*@.Y=VMiDR%RS%PP<^j7.D[52?S3a5T.Ket+jd]GsC(DU"FhB#.=lX0>O%n\ciWn1;4SJBO`6AeHEK45_S`+M!;;Q5[MBKp_T/o@Ciod%Sgn>e<OO@]!o$8sK"ue-;2k#Y41O`l5Bd!L^s0Z,HV?O6k$/q?\<oZlR`+8NQqi-K5XgQ82(i5lKkdR3gr?R-L2``n.k;PP`("_B-+PP)7?:i8o\WD]IJ1&ghKicN-BYYq9G^p3e\S(dVBX7fKQg"0EG7?"[E'fUd.+]l;'5*P1!]RQ;6`n9>q]5gf@?/`&]\#bf)-5K>*)g3NQ-G1P;\M7M*?Q4joA4dtLR#.eoBpN/3B4kR9M"o#kJRqZZi.,/CF-TF6jIb>$<Od:Fj0KAnu^eU:o7PVcdCUYq@]BYI911GLq3VEbm:WI,U:%A2jYg^a<$+Sd:`a)T"Ku&;A90<6"7@t2AIE>W:mb!]$/AqEYl3)]EGL7XU1T/m='G))^en>fZ$#C1&ST>7;fpPH`44'2>T"`f]NBfV6stshD>u#Xk[6K4^3`Nq4CfGHXgW>C3jE4NY;8ALCCGMIqDHJG>!/u>"BU0nW(rs3$DsMdRHBU":LJLStp\SKUc4?O6/UAj-*pu!n0%S%jY)%D7H=`]=DnMk)FPJ!(@+F6BG*_DKaEb)4pO\/,c^#^^Y00EBWq:Z/<*QVKd#k"ak1K"l\--e0EQb^NhcPcQL6Jktgr+BOakh^!n'DV^?46'DuBDnWl<`]_BDrGQ2V[(,qHpdF+@QP^gS][(!IEo;fVT\mMJ-VfIN9k.\b),5Mj_`X,]eY^D?k^Q=lCR6[GcA)EXQYlFk'.&G^ANIF&'WJeCE%bI3j2;IpkU"b<LYU?dS[=FJ(L\W^]!m&oub3_8ZZc(sjRfQgC(0/MnY*0'b]i-EHD.iW23!h"p83O^:A`dp$Te>%@\UuW!cE]Cl-Sf;eZcK5[<B;kN:F`4Q%#U6GS1p^'--d,!:tpc71>*L>Hn$/b]W!BH1I`*b>mZY1a(/DOqCtCol-F`,j<88UO]]Ti&2%'F_G;X[p95fq!r8&XJHn$bbMG>9L%$oArS]k?g&e89k*Me!M,l<e*Xc"!FmuQ#a0AH#"=(&&qD.`7fsDXZb=IA;LQc\K87ID5>?]tT,Pa7p3>Z<)p<U&t([F+@AuB6<<Z<5o"`psg/:2H*37jpf^qhWf]P&sZEnuVPbj#QLIVh;bkdeXS#Te7D16G%ndM@UfR%et&I]eD;F.3gt"dWV+\-52-q/p_Cd[COs4$Xa\ZE%]9a+2]j<*nk#O[ftes4J=*#'"N%$6OrQ.M2I\o]fZ73q^S1%O4kWE9<5aZ+=(h&=Xo?"55XTA]i(fM--]p3El0rs(#D>QnWZ%4-j_)g.ZK+7C4+3P*Z(0b#24\qa;a?I8[OuS=DRFj!sb@3'PH6^Ib(=liZg&DqVEPfA%^X+]&bAZ]\7'f\^$3J3>h;XF/T-0Co/nJS&J@LQn8KKJ23$A[A<f:M_ku[DH^K2\:NA=V#[X3o'cB`MF!1^`eQKaMs=NKh8mNn[1I0]Jpo@iZt;b!Ts$/e^aOTq[sIi3(3Jr5g%Fo8LN4?dV-8K9>oKYLPhHei@baoDGcn%.B]0k9sNJ&:-IB8:2r<k1EOpZ*HE4R#el!oDg))")Fa+nq<*=*kmFaTT^;6Q=r?.a]AAZo9u2G]^dB"B5VFS+o9l1S<,XA&MjG3a,JC9/`C.,7EW"8LL5YEMVkpT_.Bl<Y8rS.Y2rTd60gu&b=uU2tbk\VV5rJJ/TXt.2*Ygm1m%N[RZ%C"mdGA%5r5iAI&:bf9d<+pVo$A$&+UU7)W[;?qK"b^[-^@KIT.nZocqUjSrVo?]\6on%p+nl0gr0He9/]B6Rou8PbsRS'qm-gL42.XT>5DLFlFE"$]ZjAi5V'jE.cq#ICaeZ'SKsB9j8WOFq,Y(rNQ8%Jes-I)4<0Tn$R-6jipf'GdEZ^.m9<C'^mhCGL$bt=5Cpb#'mj^1IaBPH/6l6lfUsIs6fuFMj@>Ycdck8LUE^VULWf*OSPIo$^TqrFmE:'poPR0nGT\%kp-A^UO%H:LBn-lMaha6*ZQrSiT%3IQ;A*X-C&!96`l<mlA*!d.,JCS35q<u4-@;?7M^90XN$Kpo!5oa(fR&*Ecgf7b75XH=_ST?EDPQ!%G>I>]Z3uklcI?j7<(m]iP!GOu<GJ'`3rhI$!.,n_>6g9">Lpg%_>L!ON:sU(7$4g+^EJYMTjiIc-@`5tT_1'5mPG^R:6d(C:@uoU^>tV#&KOR%;8'?5\3hf^)aQJ[Sr)*j96EKa=qK88q$XP!4El:[nR+:e9EulIs5%n9Pm7!bZSod7Qo-C,1XuShL%cn"QF]na&MV"^UjIjVYSpio064"t&6J\S;-*K!)f9LCH@>iDS]\`QSlmmiP-/K,(Ub8SQ;YcWk*A5oUg$5O@fZknhI@4@e>&HdiW<qUr21W,j.gq\+DFG8m>#]d5OFB(f-%u9Es;nX)(MCrp5J,"?R)BObRSSCXF$?(9mi/k[a^LJGj9VT-%.A('ID:[W"`7/fuF$Fa:S[U$,U>7h/em9-=[5q+:&9m6jJujKi"3f;HBMF633/V!oU>A-[kRs(]h2n3)Do8GApg2QHEmG0.-j%L=h_ZIol:^/rR70f2D#8@a&"bL@!lHlXNgMDY6oU"n+8<Er;+dHtL?EBPSLAqsk0fh"q+DMIs?*<B0Tb>k@0C=,Jde6*^8K,\94]ju+b9gfj0%Eeh1G.T8t@:%[3!D,8:$FL4:CZ$cn/&GU;I;1QV6Js\+_r_l$d/PtWS"n7W?-hLTDR&#fB^7sdgVOjq%V:mQ2ZF?MUO-&Ln3V3&"1DQS\RU@:(\(Du:YQ?nPXM9)WV8RndVS("e]>[Skj7G'#hJ8H@[^'ti#b8R0cl_G]g"V@qG7j2)djqti*0:K+Cc.QcS-$1*n4$pt@iZ3D`sGf\c7-gUlhW\06hKcEXN@?\jnNF/lThI^U=g1U;=`&;IT-3SHqCs`bU2:c1:0r:!HlQ>a8(]7qoW84-h[`p2PD:jNaW9N9\PcPOlCb*g1(m+<]F9uiYT!c<VGZK?,@cnpY^ftF)iP+j'Y>W82:-0A6GlVYMWsC*QDX4&)EABB[$:[kAH"$\IOZO+<5)enWtu8c&qM`:iHn8:Wi\$dB-*XcFlg9I^1?Ge$EP-`sSc;ifnSs;0rr;/Eu^g![\it:arZ6TGliQhRHH*HHfaG7u-_c80hqLhS6M0<KQo!j]J=+**;eaFg(0IaEcrOS+@LGS.(\n\[b/<ieee]e[<#OE.OLib#6Oe0F$&`.j?l$)-L6-MH-9BcQ@gP\U=2aI9$8:AbFGq?W1bP;sN=tR*\F!S]ZgH=7J#g+_l\cA]_SGR"Y"<F3ITGr;ViLL9hWsCLV7M?(6QTRk29J:-up/A7b+'6PU/j3+WDN:$?1kJ^k*AB_2\#OnqFa4i2#4-;tk/e=eeb`+]2kbG%jjD6>IUfE5:ns7A$r+6^!32-<%`bV=m(QgU/&ara=cZ<hGc`n6Z/T_9-d"sp>7>ZS,N#Jji5ff:>QFDJ@.+1pcC]q#@VkG<NgUKF5uX^])LS.PnN7S/&<oeB"bU&F<r"5)9SLV5[SUi64eG5D(JQ1nV7o?I1o5WJhS%dhs,F616r(rY4N0/o;S>HKTK1c'(FTNR3>@<cbY?)g1dW1+8?X%oZE\H@C`n6"sr/*=[TJ"N=CICFJQ!uau"Kco&e=J='TmA[#phGDSiGVFjY1<,9E8pF&N0R+LbJXM4/)jZ/8pt[97K.6)t%GGW1Mp-g^@p2ZXq9%,hUUJ7ISNKjSB/#?k=oPG;RWBkIg%EC9Z_t,bU%6uj8>)t7rM#hJqb+M#PR&EL]r1_O/p$ei]rFP:Fg6Mnfm\U^fkoqlH0"tj2tVom2[**GdkXKge@\`B,9&PpU@JK3S1RP^CebFOoU&Z.8YUcG8N-guln"#6hZh9"OnYaa&PSOIC_c)S\6]A19R@:CI-B&SV?GH<`[jqDluDoI+iKZr-aPZE89^<oNPaSUKrcJHi&=a+k;Qmq1`j%_:"2L_4oVA/`q.58eCY2eI<.oC;f?`\p38;__mN*[[#j@sdMrZnj$-_F&RkC>f.:SrYUR6!<J*_JW]dk*8&0bXB-?5bVEpMqRio?;qZB0<cf73d^:j/g5Kt+CRM&F]&XsZ8K0_3\=OWU[5CDjpgq#MJBbiWH>/66'Lo,icPl!on/fd&Q9`@L_!3^.8*;@QaX\Qo^%_`0F`gQ2c3a`tldDO'\gJ!s*;RkIMGQL7E8&[9CX+&UE`m$d4J'3-2Wr@Y:H2q-efV?r&m%0?D#WIhP'f%<b3o=6;q,/=[T(i)S-7Um]lPV[2a%a<@'D'IWU%Vn3R$aSD9puK(2"Iidds/enoJ1#=;YgD!V#t-^jtdLn^XQ[s?&]F_VJ,`7qAqtnTb$cjMa*nD"C:%\V)58"A/2_5@Vc)TdUtUabXMh>1AFeM;'f8IQgrMoo;gQX-X0+F7'`VFS_>:K:&*\>B/Tcg]Aa]o9b5rZNV4l*D_!r*`**X\R.lE%&6p[Gg=QVB_:C57;G4>(3^mY)=ok;`^bPU-=G&6^M5sWU'``o9$eS-.@,T#%-m*393:VlfY]?ej;7N%a88&`MEMl6*.!*SFD9O'$YPiW5\5"e>N1Nsneph9%Ykqc8A-sqp*8oYd`Mp$tA8W+8eCObc#p2cUU5qVqdRZjd6HWnlDgt='0^^i50Nm<47+Y1,m?QFgiE7<@#R)nj1JtF799&JoYBCR$P"nqL(B$F"k*tgBA0L^4!.%q3f6:3f,]0@*'*Zk$COH:RSoUX]ZLF'r6#@#Io)5CF=4lJ>INkn-UCE$,2E#i@8j&-O9]H0faOKCaY!Ks[?G-nSTQU#sUm$X[%qaJ#I9Q9Yp9cFl'O"/@"@K/p'Q*O^o!VAVdZui*+>fhSd:,OS)R\(\Y%1G+',_*gGl&e'KLb_BfS^\e%8^j0*+/.C1YAhb$&S8(re5/I%\%g&9r;_pWrAf>Vq.@:nPE.oLi@]MnRNuk87GZN7EF=t-fA--S5u1)p#Q!lhf@Fb%hK^>j9ARb(2g?6eg'7G``Lrf1'adiAVNkG:2%mW%N8W<Kh)DE\Cf*":(\$0Jt(_XLig!L[V7kjnkrNhOAt!ZQ#t01q*qM&*`G_`K,S[C)m/qJnQq(q`2q\R_@q5ta];\8a89*Rh"kBIgmTIOR*VQgfC7O"AqQYMh,eJQp)"7/#N-gqXb"iCS.5C\[!jJ`=HN_Ug.RZ<?&OUm,Zu^INh.k'46sM%&sC-^A1$?%,V;D42GEp'qr=%jb6\DXAqT6'1-%rc``Pa@/OP_2]R^:mKAX/Ie>knfI'gnT=t.R=ZPLn,QR@HEOe"fjmHp1;&a*Fb>aE"<n%_\@R+jGknV[SFpZ7V:UKOBnj/&O`Ta!5,30&8:Xb6O\ZUUtplGEkURK<ocJm)p-:5Bs@J=SsJ3WE:&O-R/'cL9B0*CR9?ia5"!HW>9(1Io:r]X_.HbDs^']MEjb_--B#"AS33ekM;YFj>XB=C8^C'n)]9nJe'CUEK<,&O+4_^*hWDJ!Nu5WHJD*[&gGe@ZJ9Ss%[LmUE5$"8YfHq3N.F3C"?,49&D]UknqC84*5d2VAKjJ20G+kN7U9d-kC?^2:1D[ZET6Yc0(UWlU!'o1E%WrZ<iNX!m&jbG5<V!B@'fdEnQan58t7_D32U&(jUXZZ8np=B"N1>nbAl$>0tI'W/43,Ah88;3ooE"!->RLrQ7h.@7#iOoCeU,Y7[.$-`/rX-##rQ4`E"uLksg(,-dR<^1$RhM=Sp4To$t8<_+l;IQF3i/8"5C1K7O4A>b@'ImEUQ9>%4<`3lufl2//X"%l[o$OHVLk0+Hf7nB.u?82gO.c)hq%(.jq+:I<Kf<[o[%R)aNL\-kU=ImfsR6CpQd_#'qBkOC&a/rl\?+VZ[Cl58V>AT_FF2:bfh;q`NQf77qfg8^b<ip<YA(-!Igj_rKm#E4aT1ZQf1-I/sH=Bo:Fp:`;oMj1L'89dA"F:;\1=.h#=$G?H9m@e!D$M!5ddBEKY]?NF.tgClQPtKlo:_k%]E<k/_q=i\2)!FcLMg2];e+[EPR!oY'U\PR;2M?'GC"E1Z7h77&MT6p`u5I<PV(WX)!XGG0)@Fe_qrCPeJ_HUp0S2t57UGMpt+B&G]0i`h$`;U]@_FJEWtBs]hRP8%#_QpOl`lSab]I2l@UrW3Tr/us)p.D2KZG"$O@?.3W=&r5AqWN")`J7&U"Tj7fF8(cglPhs!Kf$4OlXa2hNZp<'8:UM5)k5lUK(^2@Z`Y!Lpgp@eq"]?sa?(E=]p9Pd[%t7)7TWlqCQ40tUG_2D5L=3jG?a2mCSrdQ95n*Ti/_Q+2H[7Vj^_o)8;gYV"u=/+=AQ6st.ms,VLJ$Qcf#BdESp!tT>oDnq%Kl\B%sd+"\SiEaY=:d--oKn<0TALX2N5%%#Y3f"thW)@qMm?>EeGoYAtB6TE-Y)l6XbqrUYacI5WraoCg==oD*5$XDF'*p/Q(Yl+013I/%ad1bZ#6rFrB$qc'BrdIfa&HVZ3RH\/dAua048sKu"BJAPYiYP9J!1N2-><!J&7QC4%5@i!l;WLLekm,M9+gE/,3XdC:/%6+GP.o!A;hX4:$d76(75kmqO\ug'9Kt3@VG2q8M051TXpTHfc1eL+"0^]>Zt-_`YU<O@5:PnbVl51ZXslJFuWYLAq`<\rk`/UM%4YFX%Li)E8Vo]`KA;C6pn.&&=C'J]VBX[%:$4sBqSUE\?L,BUrf"DJrQT77K?.MX:<j`FUWleL/jZ98hf9Uc:l,AOJC(.1ob<rl]%;V%a2GPBr#5p1l;/]OBU1A:KqGc<WFLF]H]/$!]'DSZ2qEdDBa'QlT_o-Z;3LR.m!!)=X?sNLn`EK6C<*/GD2&R4F&.unO*cIgY;3Rm_*IE,[fgam<WZ4ni@[AZX0!@,Njqu;@ZnjMCV$3Q#?sF:b\k?^rYF"%3V-ZO_59CBJSsKrHk=a2D$]b?>Hr$DsraYc8mA#?GRToF<CW5j6%i5P8KGZaiZ'&iWa#i<TQQW=2SW?Q?b+]Q:^<beO/RG)"jtA:=o`rg5!ZOGS_9FSA>N#Id`/r7Z-^8dgZeQb8j>C<YN?.RJ>U2p0:NF!2SN0.Z\@Z3TQ>]MLXTB9=[=S]VE8g`Nu+o=Sgl@Pl<J?]SNB1YHg'u45D(qi82]pr&(u$_<Y@^l/.UTO`REqO%5KZG#S1%*`h%eSDGSDeO"1>_VLn>0)-)po7)BKFs4e]FDZrBhMZ4Ta9<eCJ/dQdh_!=!"\,&1-P`2j1<;oJ9:T*?/&6@?SOJ0kB>AR%)Zscj#Ne,gX\FOm9?C'OnA/2D@BX]X5BZ,o6,a0oC[NEmUOtM+)7?bTE(i+`q60!mUUP;LLKb)%M.GV8h^,>NC6T>%n*[rT"k.Usbp7=t-u>qrUrlCD%)oGY?U=9m/g&g!Pjr#S'ojiD13F[NfP`7#^?3UuD,]jge:s%.2%ZG(l_EcraR$F<WXM1X`LNqe/TKSD@'@^SK6upEm3Hh;-1"s/.aBkd4LC^'ENN6IlCd^k[?PFLEM=DY+JDi:(C,Hd*h^X#7b(4?PChr"dBP)&orZc?CIkdIWE$_>pY4pPaiE6713KLa%Mm9fjt/tk*?ckXOs?R!Yjm,<r-Q(e`%`5!'=$a0g1LRl*VFF*Kc/[N?h'.*(dWh'.Z2uq0t;Pl8@FQEefW#<b5nK>KM`5%dkl/fI-A,E6>Y:eq-jp0J$]Z09ktJQC9]_g]%-a#.m8"t^nRaC4Y3dfP4qR$\'#H6S+)-)ku:tJ^Aq.#5r0JW0m'oVV^Kd!^GFX:YTMdOQVu@!\-/;]lrsWb[3RUkJ">6SAqF50iMkkdBtA@7"M?.u+7]QhI0>":U3#'G:PWfL^6hS3_nI1".4WjCff8k'dCqdg%a^W?FOf3h`7Q:mAhAQ^q7kjmLnSp$+<jL1/SF"n;,!-D(Mgphei-%@J"a5*!#Lh9_qVPKO!YI\_Z`H=q;!b-.,$s/5ZU-Pq=C%C'Ga.Ar^jJa&8NglgUC6;k!ONPJ"t@U$&>`;Laq:>G^SW#^7`[tP%lU3[O"E_O,<7Ea-a340R\qkmrJ@*BS-_5l+ts`?$_gDJs62(1QU6]*H1adK[Z/N15gm^h'YWF8kEI*eW>[cQ]HLsS("SC1jS>VRDdVR0U.Ap^[o?\h3icK,Tu^_?*<[UEkpb"ZK$Ki@C&cYLGe/q?Q+i;o#+EAB[4L\Et$'3UKI9B//6IT],M5][/%7"HZo'd,*A+6E]PMNW9WT(EL!=(cg%Sc:nNl(B_TCYRt#PsZd3;.9u=iEG7K4I7jj2R<";Ck-I93s^N?U!Be59Ir<MUMo6a/.)C[N-VT7W)Wa3CY*<5.0C96Wj`*!F+A($)%j5[tdL%oPKK.`/K1-%tF%5QSrMa/\4J)O??U_;8pA"BW`)/RH5]E)t%$O"R;)&3d#IVlBnBLi*d!f[Ne]==],K)),{[0]=1,2,4,8,16,32,64,128,256,512,1024,2048,4096,8192,16384,32768,65536,131072,262144,524288,1048576,2097152,4194304,8388608,16777216,33554432,67108864,134217728,268435456,536870912,1073741824,2147483648,4294967296},0;local l=#z;local L=function()g=g+1;return w(z,g,g);end;local w=0;for I=1,5 do w=w*256+L();end;local I=0xFFFFFFFF;local function K(z)local p=0;for y=z,1,-1.0 do I=I/2;I=I-I%1;p=p*2;if not(w<I)then w=w-I;p=p+1;end;if I<=0x00FFFFFF then I=I*256;w=w*256+L();end;end;return p;end;local function z(p,y)local h,E,d=p[y],I/2048;E=E-E%1;local r=E*h;if w<r then I=r;local E=(2048-h)/32;E=E-E%1;h=h+E;d=0;else I=I-r;w=w-r;local E=h/32;E=E-E%1;h=h-E;d=1;end;p[y]=h;if I<=0x00FFFFFF then I=I*256;w=w*256+L();end;return d;end;local function w(L,I,p)local y=1;for h=1,I do y=y*2+z(L,y);end;return(y-p);end;local function L(I,p,y)local h,E=0,1;for d=0,y-1 do local y=z(I,p+E);E=E*2+y;h=h+y*D[d];end;return h;end;local function I(p,y)local h=1;for E=7,0,-1.0 do local d=(y/D[E])%2;d=d-d%1;local y=z(p,h+(d*256)+256);h=h*2+y;if d~=y then while h<0x100 do h=h*2+z(p,h);end;break;end;end;return(h%256);end;local function p(y,h)if z(y,1)==0 then return w(y[3][h],3,8);elseif z(y,2)==0 then return 8+w(y[4][h],3,8);end;return w(y[5],8,256)+16.0;end;local y,h,E,d=0,{[0]=0},0,{[0]=0,0,0,0,1,2,3,4,5,6,4,5};local function r(x)local j={};for S=0,x-1 do j[S]=1024.0;end;return j;end;local function x(j,S)local k={};for X=0,j-1 do local j={};k[X]=j;for X=0,S-1 do j[X]=1024.0;end;end;return k;end;local function j()return{1024.0,1024.0,x(1,8),x(1,8),r(256)};end;local function S()local k,X,t,n,a,u,_,b,T,Z,C,A,m,o,J,q=x(8,0x300),x(12,1),r(12),r(12),r(12),r(12),x(12,1),x(4,64),r(115.0),r(16),j(),j(),0,0,0,0;while g<=l do local l=(y%1);if z(X[E],l)==0 then local g=h[y];local r=g/D[5.0];r=r-r%1;local g=k[r];y=y+1;h[y]=E<7 and w(g,8,256)or I(g,h[y-m-1]);E=d[E];else local I;if z(t,E)~=0 then if z(n,E)==0 then if z(_[E],l)==0 then E=E<7 and 9 or 11;I=1;end;else local g;if z(a,E)==0 then g=o;else if z(u,E)==0 then g=J;else g=q;q=J;end;J=o;end;o=m;m=g;end;if not I then E=E<7 and 8 or 11;I=2+p(A,l);end;else q=J;J=o;o=m;I=2+p(C,l);local l=I-2;if 4<=l then l=3.0;end;m=w(b[l],6,64);if m>=4 then local w=m;local l=w/2-1;l=l-l%1;m=(2+w%2)*D[l];if w<14 then m=m+L(T,m-w,l);else m=m+(K(l-4)*16)+L(Z,0,4);if m==0xFFFFFFFF then return I==2;end;end;end;E=E<7 and 7 or 10;if m>=y then return false;end;end;local w=y+I;for l=y+1,w do h[l]=h[l-m-1];end;y=w;end;end;return false;end;S();c(f,N({},{__tostring=function()h=nil;end}),nil,nil);local w,l="",#h;for L=1,l,7997 do local N=L+7996.0;if N>l then N=l;end;w=w..e(B(h,L,N));end;local l,e=c(f,w,"Luraph",nil);P(l and e and U(e)=='function',"Luraph decompression error: "..W(e).." (does your environment support load/loadstring?)");return e;end)()(...);]===]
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

