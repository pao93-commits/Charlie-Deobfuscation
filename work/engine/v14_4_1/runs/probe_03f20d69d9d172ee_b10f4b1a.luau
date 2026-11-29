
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
local SRC = [==[-- This file was protected using Luraph Obfuscator v14.4.1 [https://lura.ph/]

return({kk=function(L,M,I,d,C)repeat if I==0X7 then(M)[0X1B]=L.s;M[28]=C or function(C,s)local k,o={M,M[15]};o=L:_k(s,k,C);return L.G(o);end;if not(not d[14547])then I=(d[14547]);else I=(-0X21cE046d+(d[4283]-L._[0X002]-d[20190]+d[31657]+L._[3]));d[14547]=I;end;else if I~=58 then else(M)[0X16]=(M[0x16]or function(d,C)local s,k,o={M,M[0XF]},(39);while true do if k==0x27 then k=0X05a;if not(C>=32)then else return 0X0;end;if C<0 then return s[1][24](d,-C);end;else if k==90 then o=L:Tk(C,s,d);return L.G(o);end;end;end;end);break;end;end;until false;(M)[24]=(M[24]or function(d,C)local s,k={M,M[0Xf],M[11]};if not(C>=0X20)then else return 0;end;if C<0 then return s[1][0x16](d,-C);end;local o,q=(65);while true do if o>44 then q=(d%s[0x2]/s[0X1][10][C]);o=(0X2c);else if o<65 then if s[0x1][0X7]~=s[0x001][0X0d]then else k=L:xk(s);if k~=nil then return L.G(k);end;end;return q-q%1;end;end;end;end);(M)[0X1D]=(function()local d,C=({M});C=L:sk(d);return L.G(C);end);M[30]=function()local L={M};local d,C,s,k=L[0x1][0X12](L[0x1][21],L[1][0x14],L[1][0X14]+0x3);L[0x1][20]=(L[1][0X14]+0X4);return k*16777216+s*0x10000+C*0X100+d;end;(M)[31]=nil;M[0x20]=nil;(M)[33]=(nil);M[0X22]=(nil);return I;end,j=function(L,L,M,I,d,C,s,k,o)if s<0Xf7 and s>33 then o=((o-C)/0X10);elseif s<140 then k=k+d[2][23][C][M]*L;else if s>0x8C then I=(I-M)/0x10;return 0X00f99C,k,o,I;end;end;return nil,k,o,I;end,F8=(function(L)local M,I={};I=L:Q(I,M);local d;d=L:K(d,M);local C,s;d,s,C=L:g(C,I,d,M,s);local k;d,C,s,k=L:t(k,d,C,s,M,I);k,d=L:L(M,I,d,k);local o;o,d=L:e(d,M,s,o,I);d=L:O(I,M,d,C,s);C=(nil);C,d=L:V(d,C,I,M);d=L:kk(M,d,I,o);d=L:Kk(d,I,M);d=L:tk(M,I,d);s=nil;s=L:hk(s,M);o=(nil);local q;d=(0X63);while true do if not(d<=13)then if d<102 then s,d=L:G8(s,d,I,M);else o,d=L:Q8(I,d,o);end;else if d~=0X8 then q=s();if not(not I[25857])then d=(I[0X6501]);else d=-0x2f+((((I[15929]>=I[0X1968]and I[16943]or I[26551])>=I[0X6816]and L._[6]or L._[0X6])~=I[0X010F4]and I[0X10Bb]or I[0X7d])<=I[2498]and I[20186]or I[0x37Cc]);I[25857]=d;end;else q=M[0X28](q,k)(s,L.T,M[0X20],o,M[0x22],M[29],M[30],L._,C,M[0x28]);break;end;end;end;return M[0X28](q,k);end),Z=function(L,M,I)M=(-5534143095+((L._[0x001]+L._[5]==L._[0x4]and L._[3]or L._[0X2])+L._[0X4]+L._[0x3]));(I)[0X700a]=M;return M;end,_={9057,1633255787,2200405520,1700481896,113195132,1042655051,3152409056,1257270048,2549525485},qk=function(L,L,M,I)M=((I-L)/0x8);return M;end,jk=function(L,L,M,I)M=0x27;L=#I;return L,M;end,yk=function(L,L,M,I,d)I=(0X68);d=L[0X1][0x23][M];return d,I;end,mk=function(L,M,I,d,C)local s,k=(72);while true do if s<72 and s>7 then C[0X1][0Xe][k+2]=(d);(C[0x1][0Xe])[k+3]=M;break;else if s>58 then k,s=L:Hk(k,C,s);else if not(s<58)then else C[1][14][k+0X1]=I;s=0x3a;end;end;end;end;end,l=function(L,M,I,d,C)I[22]=d and d.lshift;if not(not C[0x9C2])then M=L:m(M,C);else(C)[0x3e39]=2200405759+((C[2591]==L._[5]and C[0X05a35]or C[4340])-C[12974]-M-L._[3]);M=-3152408902+(((C[0X7ba9]+C[0X700a]>=C[14284]and C[23789]or C[14231])==L._[1]and L._[0x7]or L._[0X7])-C[12974]);(C)[0x9C2]=M;end;return M;end,vk=function(L,L,M,I,d)I[d]=M[1][35][L];end,Ok=function(L,L,M,I)L=(#M);(M)[L+1]=(I);return L;end,z='bxor',g=function(L,M,I,d,C,s)repeat if d==42 then C[1]={};if not I[0X3F18]then d=L:D(d,I);else d=(I[16152]);end;elseif d==1 then C[0X2]=L.x;if not(not I[0x700a])then d=I[0X700A];else d=L:Z(d,I);end;else if d==108 then(C)[3]=L.s;C[4]=9007199254740992;if not(not I[0X1fe1])then d=L:M(I,d);else I[14284]=3152409110+((L._[7]-L._[7]+I[0X3797]<I[16152]and L._[8]or I[0X3F18])-L._[0x7]);I[4283]=-3592180429+((L._[0x8]-L._[5]+d<L._[5]and L._[1]or L._[0X6])+L._[0X9]);d=-8966+(((I[16152]>I[16152]and L._[0X5]or d)-L._[8]==L._[7]and I[16152]or L._[2])<=L._[0X6]and L._[0x1]or L._[1]);(I)[0x1fe1]=d;end;elseif d==0X5b then C[0X5]=L.k;if not I[20190]then d=(2109745166+(L._[0X1]+L._[6]-I[16152]-I[8161]-L._[0X7]));I[20190]=(d);else d=L:F(I,d);end;else if d~=126 then else L:E(C);break;end;end;end;until false;C[0X7]=(nil);M=nil;(C)[0X8]=nil;s=nil;C[0x9]=nil;return d,s,M;end,fk=function(L,M,I,d,C,s,k,o,q,b,m,n,Q,f,O,l,h)local _;if q<0XA3 and q>0X7d then L:lk(o,m,d,I,M,n,l);elseif q<0X90 and q>0X6a then if b==3 then if not(d[0X1][0X1B])then L:vk(Q,d,k,m);else L:uk(m,M,Q,d);end;else if b==6 then(O)[m]=(Q);elseif b==0 then O[m]=m+Q;else if b==0x7 then O[m]=m-Q;else if b~=0X5 then else local o=(#d[1][0xE]);d[0X1][0XE][o+0X1]=(k);d[0X1][14][o+0x2]=(m);(d[0X1][0Xe])[o+3]=Q;end;end;end;end;else if q>0X90 then if C==3 then if not(d[1][27])then(h)[m]=d[0x1][0x23][f];else local k,o,b=0X6D;while true do if k<0X68 and k>0X27 then o[b+0X2]=m;break;elseif k<109 and k>0X5a then b,k=L:jk(b,k,o);elseif k>0X68 then o,k=L:yk(d,f,k,o);else if not(k<0x005A)then else k=90;o[b+1]=(M);end;end;end;(o)[b+3]=(0xa);end;elseif C==0X6 then for M=0X6,208,112 do if M==0X6 then if d[1][0X19]==d[1][0x1]then _=L:Sk(I,d);if _~=nil then return{L.G(_)};end;end;else if M~=0X76 then else(s)[m]=f;break;end;end;end;elseif C==0 then s[m]=m+f;else if C==0X7 then L:Pk(m,f,s);else if C==5 then local L,M=38;while true do if L==0X26 then M=#d[0X1][0XE];L=0x4D;elseif L==0x4D then(d[1][0XE])[M+1]=h;d[0x1][14][M+2]=(m);L=(0x48);else if L==72 then d[1][0Xe][M+0X3]=f;break;end;end;end;end;end;end;else if not(q<0X7d)then else s[m]=f;end;end;end;return nil;end,o=function(L,M)M[0X1A]=L.n;end,Y="r\115hift",d=function(L,M,I,d,C,s)if I==0X62 then I=L:a(I,M,s);elseif I==0x59 then I=L:X(I,s,M,C);else if I==0X64 then(M)[0x15]=(function(C)local k={M,M[0X13]};C=k[1][6](C,"\122","!!!\33\!");return k[1][6](C,"..\...",k[2]({},{__index=function(C,o)local q,b,m,n,Q=k[0x1][18](o,1,5);local f=((Q-33)+(n-33)*85+(m-33)*0x1C39+(b-0x21)*0x95EeD+(q-33)*52200625);b=f%0X100;f=(f/256);f=f-f%1;m=f%0X100;f=(f/256);f=f-f%1;n=f%256;f=(f/0X100);f=(f-f%0X1);q=(f%256);Q=(k[0X1][8][q]..k[1][0X8][n]..k[0x1][0X8][m]..k[1][8][b]);f=f/256;f=(f-f%1);C[o]=(Q);return Q;end}));end)(M[0x5]([=[LPH&WKdJaNsB-4DerunDN=p5F*1s]!KR7`R0!?gz!07.KR0N]lz!07.qNra'bom,2;s8W-!Nsp)@FDYT2@<>peCh8Y2D..NrBTE@-Df0&nFH6H&Nr`UK"_D^pDfUmCB5M(!@q^o(=/#Zpz@"OFBAnc-nNs9<9F(KB6Nra*l!!%QLs8TidNr`^N!I'S*9^i%C!07.WU&Y/n!!!!1J<'_@Ns/ltA8-4J!?dF+?XIAaNr`4@#'b)s@;Kb@!E"m^?XI;OCi#.66Z8"d7?7IANs]6$DIn$+DId='Nr`jR!HsM*<,[fuAWI"%?Z9q-Nr_tCJcGcNzNr_nA$31&+zNr`CXz!!!"LNs&fsCilBOz^u'['!EtNbEK:K7?Ys@r@<>peCh8Y3@<6L$Ecd?G?XI5PA<-b)Nr_b3#]t!+FE2)5B9*'ZR0<Qjz!1EcK(`iYVs8S,\:6,KuF^gaAz!!!"[!@*X/?XIYgA<-b*Ns&p;FCgL6DP@+2zJ:N[aFCAWpAXNQ!z!!&GOz!!!"[!Df*cz!!!"[!HX;+Eaa0)ATWt9?XIV\NsoZ4FDYT2@<>peCh8Y.;PF-kz!!&&\DiY$CH#R>_MT8!Xs8W-!Nr`dP#'>-0AT)1K"onW'zR0Wcmz!075&AT3\28WNpSDiXotNri'pNsdus-"JMT><33#?'u'#z!!&&\FcQPXNr_e4!HaA'CQAX<@ps1iU&Y/n!!!!aJ<'_DNsB$!Bl7HmG`Mu;BOPqB#'4m,Bl7RE!I9_,EfU8S5FDfXz!!&&\6_XP\zi.$dpCi<`mF*)G:DJ,"6?XIYmCl\UCNs]6$FDl5BEbTE(Ns'?3G]]Y[z"B0l4!H=)#6B;.UU&Y/n!!!#WJ<'_3Ns937Ec#6,U&Y/n!!!",L8"YJzi.@['z!8rEh#'+-rF(KHfz!:V(]Ns/ltF*1rdz!;Jd0U&Y/n!!!",J>*#Dzi.Ia(z!2+k'"DqRhBTE0`Ns9`EE+*6lNs9Z:Ch7*uNs9KED.7'sNraL"z!!$baU&Y/n!!!"4J>*#DzIXn-mz!$HfQ#[^qKDf0&nFR]),pV6h5"@3/)">9l\"==iL",%[Equd-*>m:E3!1(J'"9`"<"9`"4e/ZsM:<Wt`"99u0*)$Jt,YS>/,YS>7,YS=D"C66T*$s&:$lh)<"<8`J#6Y08TEP`,:(7=?!sA`H-,Tio"99\M"C7As$lh)<"<8_G"q2J.'EfC%UB:oE1_^&q?)Rd',YS>G,YS=D":/68"C7)k"C*8M"^E<C>XThf">g6U"9^h5_Zg5H?(_EZ/2S%D"=+*Q1aW#"/2U$'"=tk:"9^P-dfBRS>sAGp+"SB7!%]rH9EYJ$?)Rr1*$qWe"=,;Z"!ejC'H@6NI1uea,QoY#">gfd"9\i4,Qn6UO9J#t9E\$77jJ4:-2RjF<(A2:"C:-j9I*:7<$Y-?6l[][1^$MU"?\!J"p>&N/-ILMqZSf-8gH5E1aE2,?&o%4*&J?4*$rK-$lh)<"9`"*C`Fr.6j,"C1^$MU"?\!J"p>'7Y6&5[9E]/W9EYJ$7V$<\9E]G_9E]_g9EYJ$?"X9C7U0IL9E\l7.g/6C.g.[39`tS]-,Toi"C2!1"<T07"99u0*)$Jt,YS=D"C9md$lh)<"<8_O!t6/+'EfC%K*Vl*1_^'4-1_?E"C5D/,YS>?,YS>G,YS>O,YS=D"C9%K<$W)%<(pIh9LKCZ"9\rd)[&8c"9]et"9`!O$lh)<"<8_g"q2J.'EfC%qZI<I1_^'4,r5Z,?'#'i4=.lL"9\r\/0m%t"9`$*!<`N11^#oe_Zg5H#:qDO1aF%D!%]rH9E[I'9E[`d:5&]O"C9jd*!?6m1`T0l4=!T'6mPG/"9`#6!Xp&*'EfC%b5r(l1_^'4-&Vp0"C7;o4=!T'6mPG/"9\rd"9`#f!<`NI/0"cm/2S>?"?[r'"=,6F6mPG^,YTI\9EYK(Nrp@)!%]rH9E[I'8gHeM9EYJ$?)I`,"C5mV!!EI2=_3o8!X&X3TE,/u?'kZ!"U$q="9`#/!NQG.4=gU<?(_5!#8@h.1b9.gWs:1\/-H)]33*8u'-sU\,ZZ09,Z+uN#94C."9`!g/1_;W/-H"WWrjnR/1`&M,UBDq3\1C:>rN`+?3CBZ2B2i&>uln!g_;f.)Cu!m"=t>r"9\j533*8u'-sU\,ZZ09,VCW!/6WH-/5n)&7lDn$"C3>W"C2cK!!%hk!X&X3:]po,8A#)L%T]YC"9`!@$nO4<(BcT0"9`!O":Rm*":PA8Ws8bi'EePE5R[cjSH/j%-NjP\)AE;g)B8k_)@Q`O"pEZb"?[(q"C41o"@F00#6[.7'J:O3!rr>r^]FWA5m.T!:1Y+B0*D[d.0KbV>m:G=+%4<p!rr>+_#a`B?)Rc,"C7Z$1ctfF"['*p6p(ST?!&pG!ODql"9J]/"C3G6!lG:J/-H)]O97Tn$3UJ7>o(p#oFi=**&KbYWs:bn"[kHU"C3rK"9J_,#6[.?ZNUIo*!?CML]Ss1"^<5T"C3V_"98i5":,D="99,="C48$"9:8@'MJYa"9^hT"9\rdWs:I^1^#W`1e+eT>:]m[?'#'i":,^B#6[./$j6PU//1b\"9`!1Ws8bi1n+dS4?Okl&0qA]>p,=;"?\fA#m<@Y,QnZ0"9`#6!@/okdg.3-/gLi.!%]r@9EYJ$>u(S+?)@Y/#V6WOWrkIb4?P_^1dmN56mNa?/jr)i1H[c&!X,h54@pe$<]3&C"C41u!!4/Y`k_]b"C;3>'O\6N"9\]E,SWoT"9_16$m[,d"9`!1L]\nI*!?CM\,m?i9EYJ$?)RnI!sCJ<"9`#O!Xp>#_ZP\t,U493"C7r-"9]cVA5"gb"9`#O!^o.C%''Uq>YIgb8dqa&4Btib<([R(<(]Om9Jg!Z<%9.u>Y7Be"C5p["@G;P#6[.W1gV=.'EeC]//1b\Ws8bi1^!qe!36>-4?Okl&0rgu"</Th"C2"["Y<n0/GfZ5/0lc?":Qh-qZX#&"?\LD"C7&h";E70"9`"*'I5mG'I6?T"9`#o!<`NA"9\iQ"9\j5\,c^8(BbF'9EYJ$?+9nD,UF[Q,U493"C:0kScJsO,Qn6U?S#/H/6)3D)^L%><*WC%qZf/],ZIG?"9`!1"9`":'EeD8>SKj7A5#Z""9\s/<)aPW<)b=e"9`"Sj92Op)QX's!j`&7'I4Ad"9\j5:9+U&4<t=<6S.g0"?\Ld`rR=d%fcbf"W^#lQGEV*"C9X\'EeCm4;:Hlb6S556j*Vt1c.#iqZeZ//h@,.>lYQA!&QeH9Ea)S"?]'T":$b71bL<^"C2!Y"9J]?"99u0,YS?q#R!7P"9\r\"9`!1/1^gk#S[CA1cuaO"PX%^4@B;T#;e7o!M]oO1bL<^"C2K?"98i="99.:#6[./WsJnk,RbqK/-H)]IKTdZ5MQ:0"&6EI#lk&2&J^MG!X&X35Qh3q37Jf+'NCkI"9`!Y$j9]9,U=lC":Q7Q'EeCE"9`"T$j6P=$j9?/'EeCE"9`!1*!?6U'EeCU,Qn)m/1`+5#Fb_s4>\;d&0(fU>sQ"&"?\4D//SKu"98i5"C3?2"99,=*!6>M"U$q5"9`"#'EeC],Qn)u/2SZZ!Lj)m4?N`L>qQB_#6Img.7j\;Ku=#q"C7Z-"9`"t$JYYm9EaDWe,`5G"9_3L!<`O2!"@oh@&jH](ut]Bg]7N\?)Rfe"9A?#"T/9J"9\j5i"#qn+05P!!Rq-D"9dK\-Nk[t!8ISXQj#D'!<`O2^]CeDPQFM]]E4T)9EYJ$+05OF!mC[="9\j5@#P-i:8IuU!fR1S"IoPS!DEV!"@eUWS-"WN9E_-moDqVg"9_2a!i,mV!_``u!e^VK"9\isU]RV!bQ1B?"9`"k!OMou!_`a0!i,lk"9\iLX9,I)bQ1B?Zi[$)9E`!0PQFM]"9`"B"9`#W!=\T$@+,/C!V?ChO;%g#>p/J7'MJZ%!Rq-D"9\isli@4l>sAGp?)SJ@ciH&c!<`O2-m\-[-&Voe!UKh>j8gOm!@<X,j8nTJ;WIi]"C44p"C7r=liH/J6KA.MkR9B1!<`O2+=-:S-*%18!TX7lj8gOm!@9f1"C44p"C:L2a9i&-Muj+b?18CN"9@3Xg]7OFg]8\]!@=cL,jYOXRg8!Tj8f\U!<hlm2WOlA"C:d'"9]MD"9`"t#NPoY$46n="C:4)"9`#/'-uW>-(>,B"C85@j8i16j8l:d"?c#Og]<KE+Ts(O!@=cL"9`#?$fh>U!X]&5"C8eD"MOmpquHp'?-j"e!e^SJ"M=f;!_`_""<PJ_"S`T9ZiUBW"pCFt"9`#o$mam7,qB*$?-j,;!PAG,"9dK\-NjPT?-j$+j8gRe"U"s6hZDj>k5ktn"9`!X,ietPlN@=n>pkR4]E(\/"H3C0"9\j5L^59e!@<@%"9`$1!@6_,-0k[:"C48$_uX8h!R(QI:0e"P!AFWZJ.X]h!<`O2('FaV"IoPK!DEWd!X&Q-,jYOX/*$`l!@$k2"Ln^qj8fAd?&&OC!N6,."9\j5\-+)<!@<X,"9`!X"9]MDWs8big]8\]!@=cL"9`!1,jYOXRg8!Tj8f\U!<f"s2WOlA"C7B'FQ3NbRfda_3J.JDHsh!u"C9@TX8rH!,n.-]@,hI(!<c.l_uY6Z":WKT?qUV*?'k[u>Y67MA73R_$uB<uChu]h"EX_KFJB%#lN@=n?&o!p<++G^<)cI8$s[1m"9\j5?OSJn_Z;;>8gFNB*]+!&>t>A,?3CZN@%.3#*!6<P,[f()"9`"+%"nXho)]&R!<WH5PQ>0M#6Y083".oWo)h*;8gFg5@"SPL6qS^59OQl^9MA&("9`#N!L*VL!D4UGS,m#M#7RC/@+,,Z"C9=T%+G;clN>'+*%N#I!O)n<"9\j5n-c0!"?"s8"9`#'"lo]U"UYA8"C7&l"QfjjS,rfr?.T31"9A?#"T/9J"9\j5fEgO=b69W]!NQG.4R<+(!Pesa"=3%/,qB*$>q`8\ZiXY$"KV[;!apWaX9-<A@%.8"!mC^RUB\pDZiV8S"fqdL!amM]"C4RJ!k\S."Pa'C!_`_""<YhhbQ>-P9EYJ$>l`@U_u`U8g]E]A9EYJ$+3Xch"C6`dbQ>EY*O>pN!mC^Ris!X._u^sc"j@%T!DEV!"C2#W!ji#&"Pa'C!_`_""<YhhbQ>-P9EYJ$?(V.M"fqc1X9,I)qZf0`!e^WV!_`_""C7T%"9_3$!ji$1!]5i:X9.tr)h\7q"C4O!!fI.LKEAL^/5-2Z!e^VK"9\j57g.BH2XCGI"C9@[,jYOXRg89\j8feP!TX9>">Ss<Ws8biliGlBhZG#)KE<,P">kc59Eb4tgBS1@!fR0h2[#oWMulZUZNUIoMupTn"?_nM"9`!Q"9]MD"9^L8!<`N2g]7N\?"^2C"?`1UMuoRR+U$j,Xof"6"9`"t#YkL[g]7N\?!$(f+:85S"C8G>%)`3TdfIAg]E0pk!X&X3J-[Fe!@98W!TX8*li@7I"?,<A"9`"r"p>&F"KMb14PTr_j8gR-"=3=7,s1Goj8feP!@7"4,qB*$>la3lj8feP!@7"4,qJ<_j8feP!@7"4-%cB^!UKh>j8gOm!@=3?liH/J6KA.MT*@47!<`O2^]?7p!;lj#quJ/J"9`#V#)iVr!DEV!Muk@0"9`#E!@7"4-0k`q!UKh>j8n<BP6<W$!<`O2!8IV9!Do-a"9`#-"p>&F"9\iKS-#2^";MmbS-!*I!Ls2o'at3J>l^ArKE4aLU]MN0"9\iKX9&OF#76n%N"(^T(f]i@oE@4M#UJI3-0#.3"C:a,,jYOXRg8!Tj8gIk!<e,_2WOlA"C5]A#6[0E!@6_,-0k^[liADj"9\j5!:0aI!>"5l,jYOXRg89\j8feP!<`O2!$pn3,qJ$WliAa"!@7"4,s1Goj8feP!<`O2Nr]@d?'YaAj8gQr#6Y08`WcAJ"?"s8"9`#-#Qt8H"H3Bb:-A`E!WrQ6S-!)V#,D;':2Qd.S,tO3!X&X3!1X+D!DEWl!i,ij"9\iKX9&NZ"ppe$j8l^l$3UJ7?&f(6j8gR-"9\j5p&rkG]E(\/"OmH""9\j5V?d#"HqXY_"9=)VquIK^*!F:e2V\<9"C6NYg]>n*9EYLR!@J$*!IRQD$j6Rk!<`O20\c]9!DEXW!Rq-D":XVt@+,,Z"<ZD"e,]\I'a+YF?ebYr.idmVHqXYW"9A&pli@eN*!?CMY5nb/?1%n"f)[eR!<`O2(lSO/!DEV!Muk@0"9`#]"k3Q`9Ea,ObQ1B?"9_3D!=[`a?mF/%g]:6K#6Y08VZJ.)!@@%7"9`"s#i#Hn!DEV!g]8c*"9`#n!@6_,,qB*$?*48Tj8gQr#6Y08k6V9h#R%L9"9`#m"=3%/,s)54?-`d-!!i]6%1s`u)'+^Q!X&X30E_Ma.(fkn+"5&F49R;?/-JZMWs8bi1^!qe5QhK*"9]\H"=++'"9\j/*30;I4<t%4!%bGZ"?\LD"C3&o80J*=";_1T"99\M,UW]t"=+*Y6m]_T6j*Po6p+']#XfmG"9`!`-Nl:P"9`";$310:"^T]q!X&X3O9Gai?&/Zk%$VK!bQ7nM?2+O*A1_"r>TMi/"Cs+="(YXW9*>B'BOk?gK*GT@"$+g5>akpXb6D5#!]d"X"Cs+="_:jY_ZF)<!BJm9>g!71o)f*u?)Rd7>TK"/"Cs+5#@q'[o)]$t?)Rj1qZ]&*>akmWb5qfW/c,`_>TM8s"Cs+E"CtaXRfm!&"$&/B)`be?>h]9>lN79#/[GZb"C7)j"Cs*b#\70\M[<XH#W_2V>_<>C_ZO/U#W^oM"9`#G!F1Na3U6oTK*"&c#[A$'K*,We:/th0*P2AXMZGhj"C/873Pu),UBEU;!X&X3^]IcA!BH>J"Cs*:!G#FUlN(8N"?ELd"9`!W>dFVpqZ0s6"?H&Y>\c?p#6\Qhdfs>f*HM>d?'kZrA1dZaA6^.u!F2r;3K"%D"C:a&"Cs+U#\70\K*PZQ"Z_JG"9`!aA6^/@!aOad3Vrtb@l\l=A1cgIA6^.e"U"s6GImo])-d;L3s8g##<@tM>l+R_Ws2hP#<B[)>k8.[_Z9mN/].a&>TLui"Cs*J"U"s6:/h@&"9_s3"9`6eUBP15*Ld*5"C7W$"Cs*Z!b>OV]*;Nh"$*C`>a#4LqZL.33C<oP?2"C'"<M)a>TM8o>a#CQZN4=s#!%SG"Cs+]!sAa4Q2qHq!///i'Eh_F$liZ]"WS4K*!BY-*!?CM:_X$4/2SVG"=s[K"=t6Z$nMM_"<7P.,Rc4MdfD!>8-B%u>qY1Lj9A6K&d/>C2[grXdfC]s!X&c/!uM2q!VsM4"9`!I"9`!A`"o]n>+??2"C2!9"C;3>"A].'"=+*P!!*pe_#a`B>t>)$>sP1te.4Im"p>'70I.&`*!@N5_ZhA#1`RJD8fRs:>lYiI!X'2??3CBN!sA`P-0kX9"C3>Y!!*/u^]FWA>p'7Q>o9@KPR\h3)$C(J#Qu,L*!?Z["<7Oe"9\i-,Qn6U-3aGN&Ym/D"9`"t!X&X3O9,gr"g\@8"C9X\'FY`o"9`#?!N[8o"ZG]J"9`#g!=X2VZNUI7?!&(O!NQ;B>YG879M>Ql"C2!94A5k\"C2co4:_i_WrkaP1e\Do9WJ7`9EYK(<Xc#23\2h<!<oe5"9`#7!A#Ki"=sZW"=+s>4=!$_"9\j5D[[=R"9\j57MI0QZNUc<"$.tIWrkC>/2U1X!<`O2<tkdD"KMb14<1[2"?[q4"C2co1_1!OWrkaH*(0h.!us^&":R+\"9\j57O/s+1aFnO"9\j5:C[@)n\G80"C8eI"9`#?"p>&/F9D^PF9D_Pn,WXp(BajD?'kX,"9<NH":0)Pa8n2@"9`!GO9>\D1^!qen,X4+!/pr;!=UI]Hj!.H"9`$*!Xo23HkZ\`KE22Y#_W3]"C4O("U$qe])r0u>cS)44ChEA!?hS&?6KFS/-?$]"U$qE])r0u4KA\i4@B;T>rO\F2%0Tj?*F>4";_1D"C7)i'EeD`"9]!XI!eO;"9`!1I)#ai"9\j5NWD<H2,j\]>uq.3(BgcD"?\LD"9:Oe":.,j#6[.W"9`!11`.A='EeD`"9]!X"9`#7"Khb.2)GF=>qQ6_(Bb-L!"9PE!#,P=>lY!1#S[CE!#use.g-7`.0P;2S-95;$@HqP/-H(UF9D^PF;+iXHisRX!!EE1Hj$)E2LGW1?+0h;"C5>E$nDH["AK"-"9;[0"9;s8"C4P,"9;C("9;[0":/68"9;s8"C5)F$nDHc"AK#(<&?-/"C6K[":/N@"9<7S$nDHc"AK#(<&?-/"C3,Q"9;s8":/N@"9<6@"C63["9;C("9;[0":/68"9;tC$nDH["AK"-"9;[0"C5Z@#6[-t"9\]="9\uE"9`!1Ws8bi*";fI+TqoN#^caX!/(B+!=UI]F9G;@"FLdi'EeDh!<`N2KE22Y!/pr;!=UI]"9_eRHuq1r"9`#U!do)H/0"cmF;+iXHisRXLB/"f"<A4#)3)H6"9`"d!<`O2J,ocU?$OR3X9UD3"&qrf"9\i5<!8Qh2H3XL9EYJt-NjPT>pe;1"?\LD":$2'"AXpW1^$Po49SDJ6j-7B9E\+U!<`O2-3OH;"9],bqZ[H;@*8ZU'J91d'GOsH"XFdU"H*<a4=gU<>uh(2,QnJT!:dl,"9`"l!<`O2L]Kor!=Ar4"C7)j,Qn*0"?\%7"9`#7"sfQ:$3UJ7?&/M,$qpd4/1&ID"9\rL"9\uM"9`!1*!?6e/.>2T$oB9R"sb0=*!?CM4q%R#"9\i-'H@NT":QP%b6A(P#8@jT!#u+E>ttM*?-!-W1aUTO/:[m2"9\j5-F3kD>YHuI!t#/V"9;C(<$qeO"C6fc"9`!Y*9[J3"9\j5+!^sh9E\$:"9\j5?R,aS9E\$:"9\j5YQH-R!)*Mh-NjPT?!g8.!-EU!9E^"LCeOs7"<V_Z"9<NH"C7Z%"9]fg9EY?;HlPf_"9`!1KE42/"9\iLFA)f;FF62E"9\j5O9'H69E]G?!X+/W9M>Ql"<V_Z"9<NH"C2"T9M>SB!F/;$"9]fg"9`"3HpgX2KE3o'"9\iLF9D_Pmf?)b!-ET&9E^"L*)$J<"C9mcKE4J7"9\iLFA)f;F9D_PB<qb(>ZA$51gF:l"Vb3PZNV=RC]jlHDgZ@p"G?eT9EYJ$+*:0Z!-ETf9EYJ$?2jpN"9;*u9IBrG"C2d*(((0I"C3Z+"9:7]1a`D/"C9jb9I)+k6j-3e6j*K`<")G'$sY+%"p>'7BIj8d4@BTO"KMbQ>YG8'>l^o1//(u.";![P"9:hP"9;*u"C2",$qpf)#:*PZWs:0hA-<$@T)iI*:3B5U(^(PM!X]&5"C:-kj:Lqc#NQ[5!"(Re/LasO'ceH/"dfRoV5d[fIu(_ecY$LdIoc59O>.:!IumEN]YT]IIfLA4[<W$2Iltob,V;<bJ)P]qCt0RB&6$AHh'Nh5aUWjKR!0;GI:fRF!VVQ]U4@*%f75L/]*aT+'_2!U*OK")T\5AI/N$VWMn+W47GUB8"(@8MqMAKZ]-rOn2agE?I2\g\z!0)Mi#`;L`c-^a1(68\U=7]oND471"z!/uGh%Xr$XR<dO/C=1_-S?kPV!<<*"!!$tgU&b5o!!!!1J<((d%IES__`--fiT-^6z!$Hfd!<<*"!!#]CNt[%Aadt<@W[D#/!Y4>.eWCZ?=J>frzFF^(dz!-j$T"V>i/DMsPgOMe'h![N\q54%4+dONZ\jlE-:z!+LJ>"c,>gaU"UAz!!%P1&#-=EDqMHVc`8"1OW=\tU&b5o!!!!YJ>*&EzKn,luz!(;@nq#RS5!X&X3p]1L#?17jt"C:3l"9`!149RVH4B"7U"?]Ze4Ndac@fuoU4;9&K1W0;F?o'>J4Yn?'4Ym3D?-!'MQi]/["9`"d!X&X3!!EE44?U4V3I<jk3!;@E!BGc5"?]Ze4A.](!<`NH4HfdK4<+J,UB(c3'OWH($5?l8ZN1aX'GCU3,Qn5T'EePE+9Vg5"9],aMZI#j)%6WN?%r@_"C2!1":I=S,<6tO4B)GG;`Q'*4B2MH4#t1Z"9]c."O%(B!=Q47*#T`;"?\4<":#nL"C60R"C3\a,V5\k)[&8S,QpaC"9`!9g_u[r?'Gg%"=+*Q5;jJa"C3&S!!!$"]=],5));if not(not s[9744])then I=L:H(s,I);else(s)[16943]=(0X37+((L._[6]+s[24523]-L._[6]==s[12974]and s[6504]or s[24523])+s[0x5071]));I=-0X2735A3b8+((s[0X2Da7]-s[0xa46]>=s[31657]and s[0Xa1F]or L._[0X7])-L._[0X006]+L._[0X4]);(s)[0x2610]=I;end;else if I==115 then I=L:l(I,M,d,s);else if I==54 then M[0x17]=(nil);return 0X1Cc2,I;end;end;end;end;return nil,I;end,B=bit,M=function(L,L,M)M=(L[8161]);return M;end,X=function(L,M,I,d,C)for s=0x0,255 do L:U(s,C,d);end;if not(not I[12974])then M=(I[0x32aE]);else(I)[0X5a35]=(0X68+(I[0X5071]+L._[2]-I[20722]+L._[6]>L._[0x5]and I[0X3f18]or L._[1]));M=0X112+(I[16152]-I[0X5fCb]-I[0x50F2]+I[6504]-I[0XF1c]);I[12974]=(M);end;return M;end,Vk=function(L,M,I,d)local C;for s=0x48,185,0x5C do C,M=L:Wk(I,d,M,s);if C==14566 then break;end;end;return M;end,_k=function(L,L,M,I)return{M[0X1][23][I%M[2]][L%M[0X2]]};end,T8=function(L,L,M,I)M[0X1][0X23][L]=({[0]=I});end,v=function(L,L,M,I,d,C,s)if not(I>0x5)then d=(s+(L+C)*M);I=0X020;elseif not(I>9)then return{d},s,d,I;else I=(0X3E);s=(0);end;return nil,s,d,I;end,m=function(L,L,M)L=M[2498];return L;end,T=function(...)(...)[...]=nil;end,u=function(L,L,M)M=(L);return M;end,x8=function(L,M,I,d,C)for s=0X1,M do local k,o,q=(0X1a);while true do if k==26 then k,o=L:wk(o,k);elseif k==49 then k=(0X5c);q=d[1][29]();elseif k==92 then o,k=L:_8(q,o,k,d);else if k==11 then if d[0x1][17]==M then return{};elseif I==0X004d then return{};else if not(C)then(d[1][0X23])[s]=o;else L:T8(s,d,o);end;end;break;end;end;end;end;return nil;end,h=function(L,M,I)M=(0X17);if I[16]==I[0X7]then if not(I[0XA])then else L:I(I);end;end;return M;end,A=function(L,M,I,d)(M)[7]=({});if not(not I[26789])then d=I[26789];else d=0x5E9C1479+(L._[5]-I[8161]-I[8161]-L._[4]-I[0X1Fe1]);I[0X68A5]=(d);end;return d;end,Bk=function(L,L)return{L};end,G8=function(L,M,I,d,C)M=function()local s,k=({C,C[0X26],C[15]});s[1][0X3]=({});local C,o,q=82;repeat if C<0X52 then C=84;q=(213);elseif C>82 then(s[0X1])[0X23]=s[1][17](o);break;else if C>0X009 and C<84 then C=0X9;o=s[1][0X24]()-0x4a13;end;end;until false;local b,m,n=(s[0x1][29]()~=0X00);for Q=0X69,409,76 do if Q==0Xb5 then k=L:x8(o,q,s,b);if k==nil then else return L.G(k);end;elseif Q==105 then s[1][0X1b]=b;elseif Q==333 then n=s[1][17](m);else if Q==257 then m=L:s8(m,s);else if Q==409 then(s[0X1])[14]=s[0X1][0x11](m*0X3);end;end;end;end;for o=1,m,1 do L:k8(o,s,n);end;C=12;repeat if C>=0X7B then if b then for o=0xd,0X001e,17 do if o~=30 then L:c8(q,s);else L:B8(s,n);end;end;end;break;else C=L:z8(C,s,n);end;until false;b=n[s[0X1][36]()];if q~=0XD5 then L:Y8(q,s);end;s[0X1][0X23]=nil;for C=28,0X119,0X6a do k=L:n8(C,s,b);if k~=nil then return L.G(k);end;end;end;if not d[0X67b7]then I=-3152408961+(d[0X7C3]-d[0x32Ae]+L._[0x007]+d[20190]-d[9744]);d[0X67b7]=I;else I=(d[0x67B7]);end;return M,I;end,Qk=function(L,M,I)M=(0x61+(((I[28682]>I[0X5FCB]and I[0X50f2]or I[15929])==I[0X2610]and I[28682]or L._[0x2])+I[0X1FE1]<I[0x37Cc]and I[0x5071]or I[0Xa1f]));(I)[0X7D]=M;return M;end,c=string.char,Y8=function(L,L,M)while true do local I=(0X22);repeat if I<34 then(M[0X1])[36],M[1][41]=M[0x3],-85 or M[1][25];break;else if not(I>0x19)then else I=25;(M[0X1])[0X1D],M[1][34]=-M[0x1][0X1D],(0X0e7);end;end;until false;end;if not(30)then else for I=0X46,106,0x24 do if I==0X6a then(M[0X1])[29]=L;else M[0X1][0X12]=L;end;end;end;end,y=function(L,M,I,d,C,s,k)local o;while k>0X0 and d>0x0 do for q=0X72,0X11a,0X3f do if q>114 then if q~=0Xb1 then break;else end;else end;end;local q,b=k%16,(d%0X10);if I[2][8]~=I[3]then for m=0X0021,0XF9,107 do o,C,k,d=L:j(s,b,d,I,q,m,C,k);if o==63900 then break;end;end;s=s*16;end;end;M=0X5;return s,C,M,k,d;end,V=function(L,M,I,d,C)repeat if M==87 then L:o(C);break;else C[25]=(function(s)local k,o=({C,C[15]});k[10]=(s);o=L:f(k);return L.G(o);end);(C)[23]=C[0X13]({[0]={[0X000]=0X0,1,2,3,0X4,5,6,7,8,9,10,0Xb,0Xc,13,0xe,15},{[0]=1,0,3,0X2,0X5,4,0x7,0X6,0x009,0X8,11,10,13,0XC,0Xf,14},{[0]=2,3,0x0,1,0X6,7,4,5,10,11,8,0x9,14,0Xf,0Xc,13},{[0]=0x3,0X2,0X1,0X0,0X7,6,0X5,4,11,10,0x9,0X8,15,0XE,13,12},{[0]=0x4,5,6,7,0X0,0X1,2,0X3,12,13,14,15,8,9,0XA,0XB},{[0]=0X5,4,0X7,6,1,0,0X3,2,0xD,0XC,0Xf,14,9,8,0XB,10},{[0]=0X6,0x7,4,5,2,3,0,0X001,0XE,0xf,12,0Xd,10,0XB,0X8,0X9},{[0X0]=0X7,6,5,0X4,0X3,2,1,0X0,15,14,13,0Xc,11,10,0X9,8},{[0x0]=0X8,0X9,0X0A,0xB,12,13,0Xe,15,0,0X1,2,0X3,0X4,5,0X6,0X7},{[0]=0X9,8,11,10,13,12,15,0Xe,1,0,0x3,0X2,5,4,0X7,0x6},{[0x0]=0Xa,0xb,8,0X9,0xE,15,0XC,0Xd,0X2,0X3,0X000,0X1,6,0X7,0x4,5},{[0]=11,0XA,0X9,0X8,15,14,0XD,0xc,3,0X002,1,0X0,7,6,5,4},{[0]=12,0xd,0xE,0XF,0X8,0X009,10,11,4,0X5,0X6,7,0,0X1,2,3},{[0]=13,0xc,15,14,0x9,8,0Xb,10,5,4,7,6,1,0,0X3,0X02},{[0x0]=14,0Xf,0XC,13,0xA,0Xb,8,9,0X6,7,4,0x5,0x2,0X3,0x0,1},{[0X0]=15,14,13,12,0XB,0xa,0x9,0X8,7,6,5,0X4,3,2,1,0x0}},{[L.C]=function(s,k)local o,q=({C[19],C});for b=106,0X122,46 do if b<=106 then q=o[1]({[0X0]=k,[k]=0},o[2][25](k));else if b<=0X98 then if o[0x2][0xc]~=o[2][0Xd]then s[k]=q;end;else return q;end;end;end;end});for s=0X0,0Xf,1 do L:w(s,C);end;if not(not d[0X5244])then M=d[21060];else M=-2549525344+((L._[0X1]-d[0X5CeD]+L._[0X007]<L._[0X6]and L._[0X9]or L._[0X9])-d[2498]);d[21060]=(M);end;end;until false;I=function(d)local s=({C});for k=55,76,0X0015 do if k==0x37 then L:p(s,d);else if k~=76 then else L:W(s);end;end;end;end;(C)[27]=nil;(C)[28]=nil;M=(7);return I,M;end,E=function(L,M)M[6]=L.K8;end,D8=bit32,R=function(L,M,I,d,C)C=I and I[L.z];if not M[0X4EDA]then d=0X020+(((d~=L._[0x1]and M[0X700a]or M[4283])>=M[0X0a46]and M[14284]or L._[0X3])+M[0Xa1F]~=L._[1]and M[0Xa1f]or L._[0X6]);M[20186]=d;else d=L:N(d,M);end;return C,d;end,Ak=function(L,M)local I;for d=0x59,168,0X15 do if d==89 then I=L:gk(M,I);else if d==110 then return{M[1][5](M[0X1][21],M[1][20]-I,M[0X1][0X14]-1)};end;end;end;return nil;end,wk=function(L,L,M)M=0X31;L=(nil);return M,L;end,x=select,z8=function(L,M,I,d)M=(0x7B);for C=0X1,#I[0x1][0x0e],0X3 do L:b8(I,d,C);end;return M;end,s=nil,dk=function(L,L,M,I)M[L+0X2]=I;end,Hk=function(L,L,M,I)L=(#M[0X1][0XE]);I=(0x7);return L,I;end,Xk=function(L,L,M,I)(L)[I]=(I+M);end,p=function(L,L,M)(L[0x1])[0X15]=M;end,b8=function(L,L,M,I)(L[1][14][I])[L[1][0xe][I+0X1]]=M[L[1][0xE][I+0x2]];end,tk=function(L,M,I,d)(M)[36]=nil;(M)[37]=(nil);d=120;while true do if d==0X78 then(M)[35]=nil;if not I[0x47B8]then d=L:Dk(d,I);else d=I[0X47b8];end;else if d==0X77 then L:Ek(M);break;end;end;end;M[0x26]=(function()local I,C=({M});C=L:Ak(I);if C==nil then else return L.G(C);end;end);return d;end,b=unpack,Dk=function(L,M,I)M=(218+((L._[0X2]-L._[4]~=I[0X5244]and I[0x9c2]or L._[6])-I[0X0010BB]-I[20186]));I[0X47b8]=(M);return M;end,rk=function(L,L,M,I,d)local C,s,k=0X72;while true do if not(C>=114)then M[0X1][0X3][I]=k;break;else s=(I/4);k=({[0x2]=I%4,[0X1]=s-s%0X1});C=(0X29);end;end;(d)[L]=k;end,t=function(L,M,I,d,C,s,k)(s)[10]=nil;I=(81);while true do if I<43 and I>14 then s[0X9]=L.b;(s)[10]=({[0x0]=1,0X2,4,8,0X10,0X20,64,0X080,0X100,512,1024,2048,4096,8192,0X4000,0x8000,65536,131072,262144,524288,0X100000,2097152,0X400000,0X800000,0x1000000,0X2000000,0X4000000,0X8000000,268435456,536870912,0X40000000,2147483648,4294967296});break;elseif I>0X2b and I<0X7C then I=L:A(s,k,I);elseif I>0X0015 and I<0X51 then s[0X8]={};if not k[0XA1F]then k[0X0050F2]=-0x4Af06B1d+(L._[8]+k[0X4Ede]+I-k[0X010bB]+k[14284]);I=0X3e25A6c1+((L._[6]==k[448]and k[0X700A]or k[16152])+I-L._[6]+k[0X700A]);(k)[2591]=I;else I=k[2591];end;elseif I>0x51 then d=L.c;if not(not k[0X1c0])then I=(k[448]);else I=-2200405477+(k[4283]+k[0x10bb]-k[4283]-L._[8]==k[0X3797]and I or L._[0X3]);k[448]=(I);end;else if I<0X15 then C=(L.B or L.D8);if not(not k[0x7ba9])then I=k[0X7bA9];else k[0X10F4]=46+((k[8161]-k[0X50F2]+L._[7]>k[8161]and k[0Xa1f]or L._[4])-k[0X37cc]);(k)[0X7c3]=-2087210078+((k[8161]>=L._[0X9]and L._[8]or L._[3])-k[14231]-k[28682]-L._[5]);I=(-8930+((I-k[26789]+k[0X01c0]<k[0x50F2]and L._[0X1]or k[20722])-k[0X3797]));k[0X7Ba9]=I;end;end;end;end;s[11]=(2.147483648E9);M=(nil);(s)[0Xc]=(nil);(s)[0XD]=nil;return I,d,C,M;end,uk=function(L,M,I,d,C)local s,k;for o=0x6e,350,120 do if o<0Xe6 then s=C[1][0X23][d];elseif o>0XE6 then L:dk(k,s,M);else if o>110 and o<0x15e then k=L:Ok(k,s,I);end;end;end;(s)[k+0x3]=(1);end,Jk=function(L,L)L=(119);return L;end,S=function(L,M,I,d,C,s,k,o,q,b)if not(o>32)then if I[0x2][13]~=I[2][7]then else I[2][0x4],I[2][0X12]=243,(I[0X3]);I[2][10]=-I[0X2][12];end;q[k]=s;o=0x52;elseif o<82 then C,d,o,M,b=L:y(o,I,b,d,C,M);else(I[0X2][23][k])[I[0X1]]=s;o=0X09;end;return b,o,C,d,M;end,xk=function(L,L)while L[0X1][18]do return{L[0x003]};end;return nil;end,Nk=function(L,L,M,I,d)M=0X7;d=I[0X1][0x11](L);return d,M;end,J=function(L,M,I)M=-1633255734+(L._[6]+I[8161]+I[0X1968]+I[14231]~=I[2591]and L._[2]or L._[0x4]);I[0x5071]=M;return M;end,Kk=function(L,M,I,d)M=0X0075;while true do if not(M>80)then d[33]=function()local C=({d[0X001E],d[0Xf],d,d[11]});local s,k=C[1](),C[0X1]();local o=(47);repeat if o==47 then if C[2]~=C[0X3][0X7]then else while C[0X3][4]do return;end;end;o=(0X42);elseif o==0X42 then if k==0 then return s;else if not(k>=C[4])then else k=L:Gk(k,C);end;end;o=0X39;elseif o==0X39 then o=(68);else if o==0X44 then return k*C[0X2]+s;end;end;until false;end;if not(not I[0X7D])then M=(I[0X7D]);else M=L:Qk(M,I);end;else if M==117 then(d)[31]=(function(C,s,k)local o,q,b,m={d},(12);while true do if not(q<=12)then if q~=30 then q,m=L:ck(m,q);else b=L:Bk(m);return L.G(b);end;else m=(s/o[1][10][k])%o[0x1][10][C];q=0X7b;end;end;end);(d)[32]=function(...)return(...)[...];end;if not I[26646]then M=(0X50+((L._[0X5]+I[11687]+I[26789]<=I[16152]and I[0X4eDa]or I[0X422F])-I[0x422F]));I[0X6816]=(M);else M=L:bk(I,M);end;else(d)[0x22]=(function()local I,C={d[30],d};C=L:nk(I);if C==nil then else return L.G(C);end;end);break;end;end;end;d[0X23]=(nil);return M;end,ck=function(L,L,M)M=30;L=L-L%1;return M,L;end,Fk=function(L,M,I,d,C)if M==62 then I,d=L:Mk(I,d,C);else if M~=0X42 then else return{I},I,d;end;end;return nil,I,d;end,B8=function(L,L,M)L[0X1][1][0X1]=(M);end,k=string.sub,L=function(L,M,I,d,C)M[14]=(nil);d=(25);repeat if not(d<=0X19)then if d==51 then M[13]=(function(s,k,o)local q=({M});if k>o then return;end;local b=(o-k+1);if b>=0X8 then return s[k],s[k+0x1],s[k+2],s[k+3],s[k+4],s[k+0X5],s[k+6],s[k+0X7],q[0X1][0XD](s,k+0X8,o);elseif b>=0x7 then return s[k],s[k+0X1],s[k+2],s[k+3],s[k+0x4],s[k+0X5],s[k+6],q[1][0Xd](s,k+0x7,o);else if b>=6 then return s[k],s[k+1],s[k+2],s[k+3],s[k+4],s[k+5],q[1][13](s,k+6,o);elseif b>=5 then return s[k],s[k+0X1],s[k+2],s[k+3],s[k+0X4],q[0X1][0xd](s,k+0x5,o);elseif b>=4 then return s[k],s[k+1],s[k+2],s[k+3],q[0x1][13](s,k+4,o);elseif b>=0X3 then return s[k],s[k+0x1],s[k+2],q[0X1][0Xd](s,k+3,o);else if b>=0X02 then return s[k],s[k+1],q[1][13](s,k+2,o);else return s[k],q[1][0XD](s,k+0X1,o);end;end;end;end);(M)[0Xe]=nil;break;else(M)[12]=4503599627370496;if not I[23789]then(I)[6504]=-82+(((I[0X1FE1]==d and I[20190]or I[20722])==I[0X010bB]and L._[0X4]or L._[0X8])+I[0X10f4]~=L._[4]and I[0x4EdE]or L._[6]);d=(-1633255747+((L._[6]-L._[0X7]>=I[0x700a]and I[0xa46]or I[0x10bB])-I[1987]+L._[0X2]));I[0X5CEd]=d;else d=(I[23789]);end;end;else C=({});if not I[0Xa46]then d=L:i(I,d);else d=(I[2630]);end;end;until false;(M)[15]=4.294967296E9;return C,d;end,Zk=function(L,L,M,I,d,C)if d[2]~=d[0X1][0X1]then I=I+((C>0X7F and C-0X80 or C)*L);end;M=(0X31);return I,M;end,O=function(L,M,I,d,C,s)local k;d=(0X62);repeat k,d=L:d(I,d,s,C,M);if k~=7362 then else break;end;until false;I[24]=s and s[L.Y];I[25]=nil;(I)[0X1a]=(nil);d=88;return d;end,k8=function(L,L,M,I)I[L]=M[0X1][0X29]();end,Pk=function(L,L,M,I)I[L]=(L-M);end,Ek=function(L,M)M[0X24]=(function()local I,d,C,s={M,M[30]},0,(0x1);for k=62,112,4 do s,d,C=L:Fk(k,d,C,I);if s==nil then else return L.G(s);end;end;end);M[0X25]=(function()local L,I,d={M},0X5A;repeat if I>0X5A then return d;else if I<113 then I=113;d=L[1][36]();if d>=L[0X1][12]then return d-L[1][4];end;end;end;until false;end);end,i=function(L,M,I)I=-2616751439+(M[16152]+L._[0X4]+L._[9]-L._[0X2]-M[20722]);M[2630]=I;return I;end,_8=function(L,M,I,d,C)if not(M<=153)then if not(M>162)then I=C[0X1][34]();else I=C[0X1][29]()==1;end;else I=L:Vk(I,C,M);end;d=(11);return I,d;end,Gk=function(L,L,M)if M[0X3][17]==M[0X3][1]then else L=(L-M[2]);end;return L;end,H=function(L,L,M)M=(L[9744]);return M;end,Lk=function(L,L,M,I,d)M=L[0X1][17](d);I=L[1][17](d);return M,I;end,Z8=string.byte,w=function(L,M,I)local d=24;while true do if d>23 then d=L:h(d,I);else if d<0X18 then(I[0x13])(I[0X17][M],I[25](M));break;end;end;end;end,Tk=function(L,L,M,I)return{(I*M[0X1][10][L])%M[2]};end,q=function(L,M,I)I[0x5FCB]=(-1042655012+(I[0X2Da7]+L._[0X6]+I[2630]-I[0XA1F]-I[20190]));M=(1292255443+(I[0x3797]+I[0x2da7]+L._[0X8]-L._[9]-M));(I)[3868]=M;return M;end,r=function(L,L,M)return{{M[0x1][16](M[1][0x7],L,0X1)}};end,sk=function(L,L)local M=L[1][0X12](L[0x1][0x15],L[0X1][0X14],L[1][0X14]);(L[0X01])[0X14]=(L[0x1][20]+0X001);return{M};end,c8=function(L,L,M)if L~=213 then else M[0x1][0X1][3]=M[1][35];end;end,K8=string.gsub,n=next,M8=setmetatable,D=function(L,M,I)I[14231]=(-4182781166+((L._[0x03]+L._[0X1]+L._[7]~=L._[9]and L._[2]or L._[4])+L._[9]));M=(852474943+(L._[8]+L._[6]-L._[0X7]-M+L._[1]));I[16152]=M;return M;end,zk=function(L,L,M)if not(L==0 and M==0)then else return{0};end;return nil;end,Mk=function(L,M,I,d)repeat local C,s=(0X1D);while true do if C==0X1D then C=0x58;else if C~=88 then else s=d[1][0X12](d[1][21],d[1][20],d[1][20]);break;end;end;end;C=26;repeat if C<49 then M,C=L:Zk(I,C,M,d,s);else if C>26 then I=(I*128);break;end;end;until false;d[1][20]=(d[0x1][20]+1);until s<128;return M,I;end,K=function(L,L,M)(M)[0X5]=nil;M[0X6]=nil;L=0x2A;return L;end,f=function(L,M)return{{[L.C]=function(I,d)local C,s={M[10],M[0X01],M[2]};s=L:P(d,C,I);if s==nil then else return L.G(s);end;end}};end,a=function(L,M,I,d)(I)[0x14]=0X1;if not d[0Xf1C]then M=L:q(M,d);else M=d[0XF1c];end;return M;end,Ik=function(L,M,I,d,C,s,k,o,q,b,m,n,Q,f,O,l,h)local _,J;for v=0X1A,0x5F,6 do if v==44 then m=l%0X8;elseif v==50 then J=L:qk(n,J,h);break;elseif v==0x1a then k=o[0X1][37]();elseif v==0X20 then h=o[1][0x025]();else if v~=0X26 then else n=(h%0X8);end;end;end;local v=(I%8);local A=(I-v)/8;I=nil;for p=73,396,124 do if p<0X141 and p>73 then(M)[C]=(k);elseif p<197 then s[C]=J;I=((l-m)/8);else if p>197 then f[C]=(I);break;end;end;end;for M=0X6a,0XA3,0x013 do _=L:fk(O,I,o,v,Q,d,f,M,n,C,m,J,A,s,q,b);if _==nil then else return k,{L.G(_)},m,n,h;end;end;return k,nil,m,n,h;end,s8=function(L,L,M)L=M[1][0X24]()-0X7cDC;return L;end,U=function(L,L,M,I)(I[8])[L]=M(L);end,Q=function(L,L,M)L=({});(M)[0X1]=(nil);(M)[0X002]=nil;M[3]=nil;M[4]=(nil);return L;end,ik=function(L,L,M,I,d)I=nil;L=nil;M=(nil);for C=84,175,0X5B do if C==0Xaf then M=d[1][0X11](I);else if C==0x54 then I=(d[0X1][0X24]()-0Xa072);L=d[1][0x11](I);end;end;end;return L,M,I;end,Rk=function(L,M,I,d,C,s,k,o,q)C={nil,L.s,L.s,nil,nil,nil,nil,L.s,L.s,L.s,L.s};o=d[0x1][0X11](M);s=nil;I=(nil);q=(nil);local b=(72);repeat if b<72 then I,q=L:Lk(d,I,q,M);break;else if not(b>7)then else s,b=L:Nk(M,b,d,s);end;end;until false;k=d[0X1][0X11](M);if d[1][36]~=d[0X1][12]then for L=0X77,166,0X2f do if L==119 then(C)[8]=q;else if L~=0XA6 then else C[1]=(o);(C)[3]=s;end;end;end;end;return o,s,I,k,q,C;end,Wk=function(L,M,I,d,C)if C~=72 then return 14566,d;else if I>0x8f then d=L:ok(M,d);else d=L:pk(d,M);end;end;return nil,d;end,Ck=function(L,M,I,d,C)if I==0 then if d~=0X0 then local s=0x65;repeat if s<0x65 then C=0;break;else if s>0x0 then s,I=L:Yk(s,I);end;end;until false;else return I,{M*0x0},C;end;else if I~=0X7fF then else if d==0X0 then return I,{M*(0/0)},C;else return I,{M*(7805528/0x0)},C;end;end;end;return I,nil,C;end,F=function(L,L,M)M=(L[0X4eDe]);return M;end,ak=function(L,L,M,I,d,C,s,k)if s>83 then s=0X38;C[M+0X1]=(k);elseif s<0X7D and s>0x38 then C=I[1][0X23][L];s=0x16;else if s>55 and s<0X53 then C[M+2]=d;s=55;else if s<55 then s=(0X7D);M=#C;else if s>0X16 and s<56 then(C)[M+3]=0X3;return M,51996,C,s;end;end;end;end;return M,nil,C,s;end,Sk=function(L,L,M)while-M[1][0x1D]do return{M[0X001][29]};end;M[0X1][34]=L;return nil;end,n8=function(L,M,I,d)if M==0x1C then L:C8(I);else if M==0Xf0 then return{d};else if M~=0X86 then else I[0X1][3]=nil;end;end;end;return nil;end,Yk=function(L,L,M)M=1;L=(0X0);return L,M;end,P=function(L,M,I,d)local C,s,k;for o=0x7a,0Xa7,0X2d do if o==0Xa7 then k=L:u(M,k);else if o==0X007A then s=(I[0X1]);end;end;end;local o,q,b,m=0x1,(27);while true do if q<=27 then C,b,m,q=L:v(s,o,q,m,k,b);if C~=nil then return{L.G(C)};end;else k,q,o,b,s=L:S(s,I,b,o,m,M,q,d,k);end;end;return nil;end,W=function(L,L)(L[0X1])[0x14]=0X1;end,C='_\95i\110d\101x',N=function(L,L,M)L=M[20186];return L;end,ek=function(L,L,M,I,d,C,s,k)C=k[1][37]();M=k[0X1][37]();s=nil;I=(nil);L=nil;d=nil;return C,s,I,M,L,d;end,nk=function(L,M)local I,d,C,s,k,o,q=M[0X1](),(M[0X1]());for b=17,77,30 do if b>47 then k,o,q=(-1)^M[0x2][31](0X1,I,0),M[2][31](0Xb,d,21),M[2][0X1F](0X15,d,0)*2147483648+M[2][31](31,I,1);elseif b<47 then C=L:zk(I,d);if C==nil then else return{L.G(C)};end;else if b<77 and b>0X11 then s=1;end;end;end;for M=56,0Xcb,36 do if not(M>0X38)then o,C,s=L:Ck(k,o,q,s);if C==nil then else return{L.G(C)};end;else if not(M<128)then return{k*(0X2^(o-1023))*(q/(0x2^52)+s)};else end;end;end;return nil;end,C8=function(L,L)L[0x1][14]=(nil);end,I=function(L,L)(L)[0X4],L[4]=L[1],8;end,G=unpack,e=function(L,M,I,d,C,s)(I)[16]=nil;C=nil;(I)[0X11]=(nil);(I)[0X12]=(nil);M=0X1c;repeat if M==0X1C then I[16]=function(k,o,q)local b={I};q=(q or 0X1);o=o or#k;if not((o-q+0X1)>7997)then return b[0X1][9](k,q,o);else return b[0X1][13](k,q,o);end;end;if not(not s[0x2dA7])then M=(s[11687]);else M=0X18+(s[23789]+s[16152]+L._[0X9]+s[0X4EDe]==L._[5]and M or s[0X005cEd]);s[11687]=(M);end;elseif M==0X4B then C,M=L:R(s,d,M,C);elseif M==46 then I[17]=(function(d)local k,o=({I});o=L:r(d,k);return L.G(o);end);if not(not s[20593])then M=s[0X5071];else M=L:J(M,s);end;else if M==0x35 then(I)[0X12]=L.Z8;break;end;end;until false;I[0x13]=L.M8;I[20]=(nil);(I)[0X15]=(nil);(I)[0X16]=(nil);(I)[23]=(nil);return C,M;end,gk=function(L,L,M)M=L[0X1][0X24]();L[1][20]=L[0X1][20]+M;return M;end,hk=function(L,M,I)I[39]=function(...)local d={I};local C=d[0x001][0x2]('#',...);if C==0x0 then return C,d[0X1][0X7];end;return C,{...};end;(I)[0X28]=(function(d,C,s)local k={I,I[39],I[40]};local o,q=d[7],(d[10]);local b,m,n,Q,f,O=d[0X8],d[0X2],d[0X3],d[0x6],d[11],(d[0x1]);s=(nil);s=function(...)local l,h,_,J,v,A,p,H,N,B,r,w,g=k[0x1][0x11](o),0X0,1,(getfenv()),0x1,0X1;repeat local o=b[v];if o<48 then if not(o<24)then if o<0X24 then if not(o<30)then if o>=33 then if o>=34 then if o==35 then if l[f[v]]~=l[Q[v]]then v=(m[v]);end;else(l)[m[v]]=l[Q[v]]<=l[f[v]];end;else r=({[0X2]=H,[0X5]=N,[4]=B,[3]=r});local T=m[v];B=(l[T+2]+0X0);N=(l[T+1]+0);H=(l[T]-B);v=Q[v];end;else if not(o<31)then if o~=0x20 then local T=f[v];A=T+2;for F in k[0X001][26],l do if F>A then(l)[F]=(nil);end;end;l[T](l[T+0X1],l[T+0X2]);A=T-0x1;for T in k[1][26],l do if T>A then l[T]=nil;end;end;else(l)[m[v]]=(w[_]);end;else l[f[v]]=(nil);end;end;else if not(o>=0X1b)then if not(o>=25)then local T=m[v];A=(T+Q[v]-0X1);for F in k[1][26],l do if not(F>A)then else(l)[F]=nil;end;end;(l[T])(k[1][0X10](l,A,T+1));A=(T-0X1);for T in k[1][0X01A],l do if T>A then l[T]=(nil);end;end;else if o~=0x1a then local T,F=Q[v],(l[f[v]]);l[T+1]=F;(l)[T]=F[n[v]];else for T=Q[v],f[v]do(l)[T]=nil;end;end;end;else if not(o<0X1C)then if o~=0X1D then local T=(Q[v]);for F in k[1][0X1A],l do if F>A then(l)[F]=(nil);end;end;l[T](k[0x1][0X10](l,A,T+0x1));A=(T-1);for T in k[1][0X1A],l do if T>A then(l)[T]=nil;end;end;else l[Q[v]][O[v]]=l[m[v]];end;else(l)[m[v]]=(q[v]*l[f[v]]);end;end;end;else if not(o>=0X2A)then if o<39 then if not(o<0X25)then if o~=0X26 then l[Q[v]]=C[m[v]][O[v]];else if not(g)then else for T,F in k[0x1][26],g do if not(T>=1)then else(F)[2]=F;F[0x3]=(l[T]);F[1]=3;g[T]=nil;end;end;end;return k[1][0X0010](l,A,f[v]);end;else if g then for T,F in k[0X1][26],g do if T>=0x1 then(F)[0X2]=F;(F)[3]=(l[T]);(F)[1]=3;g[T]=(nil);end;end;end;return;end;else if not(o<40)then if o~=0X0029 then(l)[f[v]]=(-l[Q[v]]);else if g then for T,F in k[1][26],g do if not(T>=1)then else F[2]=F;(F)[3]=l[T];(F)[0x1]=3;(g)[T]=(nil);end;end;end;local T=m[v];return l[T](k[0x1][0X10](l,A,T+0X1));end;else A=Q[v];for T in k[0X1][0X01A],l do if not(T>A)then else(l)[T]=nil;end;end;l[A]();A=A-1;for T in k[0X1][0X1A],l do if not(T>A)then else l[T]=(nil);end;end;end;end;else if not(o<0x2D)then if not(o>=46)then(l)[Q[v]]=J[O[v]];else if o==0X2F then local T,F,c=m[v],0,(p-h-1);if not(c<0)then else c=(-1);end;for X=T,T+c do(l)[X]=(w[_+F]);F=(F+1);end;A=(T+c);for T in k[1][0X1A],l do if not(T>A)then else l[T]=nil;end;end;else l[f[v]]=l[m[v]]+l[Q[v]];end;end;else if not(o<43)then if o~=44 then local T,F,c=m[v],Q[v],(f[v]);if F~=0 then A=T+F-0x1;for X in k[0X1][26],l do if X>A then(l)[X]=(nil);end;end;end;local X,S;if F==1 then X,S=k[2](l[T]());else X,S=k[2](l[T](k[0X1][0X10](l,A,T+0X1)));end;if c~=0X1 then if c~=0 then X=(T+c-2);A=(X+1);else X=(X+T-1);A=X;end;F=(0);for c=T,X do F=F+0X1;l[c]=(S[F]);end;else A=(T-1);end;for T in k[1][0x1a],l do if not(T>A)then else(l)[T]=nil;end;end;else local T,F,c=0x006e;repeat if T==110 then c=(89);T=183+(((T+T<T and T or o)==o and o or o)-T);else if T==0X75 then F=(0x0);break;end;end;until false;local X,S=4503599627370495;T=(0X7d);repeat if T<=55 then if T~=42 then X=X+S;T=0X56+((o+T<=o and o or T)-o-T);else S=(o);break;end;else if not(T>=125)then S=(b[v]);T=-0X39+(((o>=o and T or o)-T~=T and T or T)+T);else F=(F*X);X=b[v];T=(218+((T<=o and o or o)+o-T-T));end;end;until false;T=0X07;repeat if T==0x7 then X=(X-S);T=14+((o-o~=o and T or T)+o-T);else if T~=0X3a then else S=(o);break;end;end;until false;X=X-S;T=(106);repeat if not(T<=0X2c)then if T~=65 then S=o;T=(0X6D+(T-o-o-T+o));else X=X>S;T=(0x58+(o-T-o-o+T));end;else if X then X=o;end;break;end;until false;T=102;while true do if T<0X66 and T>8 then S=o;T=(-0X006F+((o~=o and o or o)-T+o+o));elseif T<0XD then X=(X-S);break;else if T>13 then if not X then X=b[v];end;T=(-0X1F+((T+o>T and T or o)+o<o and T or o));end;end;end;S=b[v];T=(41);repeat if T==41 then X=(X-S);T=(0X4E+(T+T-T+T-o));else if T==0X74 then S=(b[v]);X=(X+S);T=0X17+((T-T==T and T or o)+o-o);else if T==0x43 then S=o;T=3+(T-o-T+o==T and o or T);else if T~=70 then else X=(X-S);break;end;end;end;end;until false;T=(64);while true do if not(T>31)then c=c+F;break;else F=F+X;T=-121+(T+T+o-T+o);end;end;(b)[v]=c;c=l;F=(Q[v]);T=(57);while true do if T==57 then X=(J);T=-191+(o+T+o+T+T);else if T==68 then S=(O[v]);X=(X[S]);T=0X7F+(o-T-o+T-o);else if T~=0x53 then else c[F]=X;break;end;end;end;end;end;else l[m[v]]=C[f[v]][l[Q[v]]];end;end;end;end;else if not(o<12)then if not(o<0X12)then if not(o>=0X15)then if o<19 then(l)[m[v]]=(l[Q[v]]^l[f[v]]);elseif o~=20 then(l)[f[v]]=l[Q[v]]-n[v];else(l)[m[v]]=(k[0x1][28](l[Q[v]],l[f[v]]));end;else if not(o<0X16)then if o==0x17 then H=(r[2]);N=(r[0x5]);B=r[4];r=(r[0X3]);else if not(not(l[Q[v]]<l[m[v]]))then else v=f[v];end;end;else k[1][0X1][f[v]]=(l[m[v]]);end;end;else if not(o<15)then if not(o>=16)then l[Q[v]]=(l[f[v]]-l[m[v]]);else if o~=0X11 then local J=f[v];A=J+m[v]-0X1;for T in k[0X1][26],l do if T>A then l[T]=(nil);end;end;l[J]=l[J](k[1][0x10](l,A,J+1));A=J;for J in k[0X1][26],l do if not(J>A)then else l[J]=nil;end;end;else l[Q[v]]=k[0X1][0X011](f[v]);end;end;else if o>=13 then if o~=14 then l[f[v]]=(q[v]%n[v]);else h=(Q[v]);p,w=k[2](...);for J=1,h do l[J]=w[J];end;_=(h+1);end;else l[Q[v]]=(l[m[v]]==l[f[v]]);end;end;end;else if not(o<6)then if o>=9 then if o>=10 then if o==0XB then l[f[v]]=(b);else if not(l[m[v]])then else v=(Q[v]);end;end;else r={[0x2]=H,[0X5]=N,[0X4]=B,[0X3]=r};A=(f[v]);H=(l[A]);N=l[A+1];B=l[A+0X02];v=Q[v];end;else if o<7 then(l)[Q[v]]=d;else if o==0X8 then A=f[v];for d in k[1][26],l do if d>A then l[d]=nil;end;end;(l)[A]=l[A]();for d in k[0X1][0x1A],l do if not(d>A)then else l[d]=(nil);end;end;else local d=(f[v]);A=(d+0X2);for h in k[1][0x1a],l do if h>A then(l)[h]=nil;end;end;l[d]=l[d](l[d+1],l[d+2]);A=d;for d in k[1][26],l do if not(d>A)then else(l)[d]=(nil);end;end;end;end;end;else if o<0X3 then if o>=1 then if o==2 then if not(g)then else for d,h in k[1][26],g do if d>=0X1 then(h)[2]=h;(h)[0X3]=(l[d]);h[1]=0X3;g[d]=nil;end;end;end;return l[m[v]];else(l)[Q[v]]=l[m[v]]*O[v];end;else l[f[v]]=C[m[v]];end;else if o>=0X4 then if o==5 then if not(not(O[v]<l[m[v]]))then else v=Q[v];end;else local d=f[v];local h,_=H(N,B);if h then(l)[d+0X1]=(h);l[d+2]=(_);v=Q[v];B=h;end;end;else(l)[Q[v]]={};end;end;end;end;end;else if not(o>=72)then if not(o<60)then if not(o>=66)then if not(o>=0X3f)then if not(o>=61)then l[f[v]]=(n[v]);else if o==62 then local d=(C[Q[v]]);(l)[f[v]]=d[2][d[1]][l[m[v]]];else local d,h,_,J=(69);repeat if not(d<=63)then if not(d<96)then J=4503599627370495;d=98+(((d<=o and o or d)+d<=d and o or o)-d);else h=-32;_=(0);d=(-0x67+(d-o+o+o+d));end;else if d<=18 then J=(b[v]);break;else _=_*J;d=-43+(o-o+o+d>d and o or d);end;end;until false;local r=(b[v]);J=(J-r);r=(b[v]);d=47;repeat if d==0X2F then J=J-r;r=b[v];d=-89+(o-o+d+d+o);elseif d==66 then J=J<=r;d=(-141+(d+d+o-o+d));else if d==0X39 then if not(J)then else J=(o);end;if not J then J=(b[v]);end;d=(68+(((o>=o and d or o)-o>=d and d or o)-o));else if d~=68 then else r=o;break;end;end;end;until false;d=0X9;repeat if d==84 then r=(o);break;else J=J-r;r=b[v];J=J-r;d=(0X4b+(d-o+d-d>d and d or d));end;until false;d=0X41;while true do if d==65 then J=(J<r);d=-0X93+(o+d+o+d-o);elseif d==44 then if not(J)then else J=(o);end;d=(-105+(((o>d and d or o)<o and d or o)+d+d));else if d==0x001b then if not J then J=(o);end;r=b[v];break;end;end;end;J=J-r;r=(o);J=J+r;_=(_+J);h=(h+_);(b)[v]=h;h=l;_=Q[v];d=65;repeat if d==0X41 then h=(h[_]);_=(O[v]);d=(-0X93+(d+o+d-d+d));elseif d==44 then J=(l);d=0x47+(d+d-d-d-d);else if d==27 then r=m[v];d=(42+((d<o and d or o)-o+d+d));else if d~=62 then else J=(J[r]);break;end;end;end;until false;(h)[_]=(J);end;end;else if not(o<64)then if o==0X41 then p,w=k[0X2](...);else(l)[Q[v]]=Q;end;else l[Q[v]]=not l[m[v]];end;end;else if o>=0X45 then if not(o<70)then if o==0X47 then(l)[m[v]]=l[f[v]]..l[Q[v]];else local d=(f[v]);A=d+0X1;for h in k[0X1][0X1A],l do if h>A then l[h]=(nil);end;end;l[d]=l[d](l[d+0X1]);A=d;for d in k[1][0x1A],l do if d>A then l[d]=nil;end;end;end;else l[m[v]]=(k[0X1][0X1c](l[f[v]],q[v]));end;else if not(o>=0X43)then l[Q[v]]=l[f[v]]>l[m[v]];else if o==68 then(l)[m[v]]=l[f[v]]/q[v];else(l)[f[v]]=(#l[m[v]]);end;end;end;end;else if o>=54 then if not(o>=57)then if o<0x37 then if not l[f[v]]then v=(Q[v]);end;else if o~=56 then l[m[v]]=(k[1][1][Q[v]]);else l[m[v]]=m;end;end;elseif not(o>=58)then l[m[v]][O[v]]=q[v];else if o==0X3B then if not(g)then else for d,h in k[0X1][26],g do if not(d>=0X1)then else h[2]=h;h[3]=(l[d]);h[0x1]=(0X3);(g)[d]=nil;end;end;end;local d=(Q[v]);return l[d](l[d+0x1]);else l[f[v]]=(l[m[v]]%q[v]);end;end;else if o>=0X33 then if o<52 then(l)[Q[v]]=(l[f[v]]*l[m[v]]);else if o~=53 then l[f[v]][l[Q[v]]]=l[m[v]];else local d=(false);H=H+B;if not(B<=0x0)then d=(H<=N);else d=H>=N;end;if d then l[f[v]+0X3]=H;v=m[v];end;end;end;elseif o<0X31 then l[Q[v]]=l;else if o==50 then local d=C[Q[v]];l[f[v]]=(d[2][d[1]]);else l[f[v]]=(q[v]+l[m[v]]);end;end;end;end;else if not(o<84)then if not(o<90)then if o>=93 then if not(o>=95)then if o==0X5e then local d={...};for h=0X1,m[v]do l[h]=(d[h]);end;else v=f[v];end;else if o~=0X60 then(l)[Q[v]]=f;else l[Q[v]]=(l[m[v]][O[v]]);end;end;else if o>=91 then if o==92 then(l)[f[v]]=l[Q[v]]+n[v];else if l[f[v]]~=q[v]then v=m[v];end;end;else l[Q[v]]=l[f[v]]%l[m[v]];end;end;else if o<0x57 then if o<85 then local d,q,h,_=-0XD,0X38,4503599627370495,(0X0);_=_*h;local J;while true do if q==56 then h=b[v];q=-64+(Q[v]+q+o-o+q);elseif q==55 then J=o;q=-0X2E+(q+q-o+Q[v]+q);elseif q==0X2A then h=(h+J);J=Q[v];q=(0X4e+(q+Q[v]-o-o+q));elseif q==0X1 then h=h>J;if h then h=(o);end;break;end;end;if not(not h)then else h=Q[v];end;J=b[v];h=h>=J;q=91;while true do if q<0x7E then if h then h=Q[v];end;q=(-0X93+((q-o<q and q or Q[v])+q+q));elseif not(q>91)then else if not(not h)then else h=(Q[v]);end;J=o;break;end;end;h=(h+J);q=107;while true do if q>85 then J=o;q=(-0x3B+((o>=q and o or q)+Q[v]-o+q));elseif q>0X4e and q<85 then if not(h)then else h=o;end;break;elseif q>0x004F and q<0X6B then J=o;h=(h-J);J=(b[v]);q=(-0x178+(q+o+q+q+q));elseif q<78 then h=(h<J);q=(-0X11+((q+q+Q[v]==o and q or q)+q));elseif q<79 and q>48 then h=h-J;q=((o+o<q and q or q)>q and q or q)+Q[v];end;end;if not(not h)then else h=b[v];end;J=Q[v];h=(h-J);_=(_+h);d=d+_;b[v]=(d);d=(l);q=(0X47);while true do if q>17 then if not(q<=0X47)then h=(Q);q=(-0X69+(q-q+q-q>q and q or q));else _=(Q[v]);q=(0X8e+(q-Q[v]+q-q-o));end;else(d)[_]=h;break;end;end;else if o==0X56 then l[f[v]]=(n[v]^l[Q[v]]);else local d,q,h,_,J=0X1C;while true do if d>0X35 and d<0X42 then if h then h=(b[v]);end;break;elseif d>66 then _=(0);d=(0X6b+(Q[v]-d+Q[v]-Q[v]+Q[v]));elseif d<47 and d>28 then h=4503599627370495;d=(0X7+(d+o-d+d~=d and d or d));elseif d<57 and d>47 then _=(_*h);d=9+(d-d-d+d>o and Q[v]or Q[v]);elseif d<0X35 and d>0x2e then q=o;d=0x039+(d-d+d-o+d);elseif d>0X39 and d<75 then h=(h~=q);d=(-94+((Q[v]+o-d==Q[v]and d or d)+o));elseif d<0X1c then h=(Q[v]);d=-38+((d-o+o<Q[v]and Q[v]or o)==d and d or o);elseif d>0X10 and d<0X2E then J=(95);d=19+((d>=o and d or d)+o+d-o);end;end;d=0X41;while true do if d==0X041 then if not(not h)then else h=o;end;d=51+(d-d+d-d-Q[v]);elseif d==44 then q=o;d=-0x3A+(d+d-d+Q[v]>=d and o or o);elseif d~=27 then else h=(h==q);break;end;end;d=(0X15);while true do if not(d>15)then h=(h~=q);break;else if not(d<112)then if not(not h)then else h=o;end;q=Q[v];d=(-70+((d-o==d and Q[v]or d)-d~=Q[v]and o or d));else if not(h)then else h=o;end;d=-143+(o+o-d+o+d);end;end;end;d=95;while true do if d<105 and d>50 then if not(h)then else h=(b[v]);end;d=-52+((d-d+Q[v]>=Q[v]and Q[v]or d)+d);elseif d<0X5F then if not h then h=(Q[v]);end;q=o;d=-30+(((Q[v]+Q[v]<d and o or d)~=d and o or d)+d);elseif d>0x5F then h=(h-q);break;end;end;q=b[v];d=(88);while true do if not(d<=74)then if not(d>87)then h=h+q;d=(-13+(o+d-o-o~=Q[v]and d or d));else if not(d>=0X7B)then h=h-q;q=o;d=(0X005+((Q[v]+d>o and o or o)-d+o));else h=(h+q);break;end;end;else if not(d>0XC)then q=b[v];d=116+(d-o-o-d==d and o or Q[v]);else if not(d<=0X21)then q=b[v];d=-115+((o+o-Q[v]<o and d or d)+d);else h=(h-q);d=-21+(((d~=o and d or o)<=d and d or o)+d-d);end;end;end;end;d=(82);while true do if d==0X52 then _=(_+h);d=0X2+((Q[v]-d~=d and d or Q[v])+o<d and d or Q[v]);elseif d==9 then J=(J+_);d=(0X54+((Q[v]+Q[v]-d==o and o or o)-o));elseif d==0x54 then b[v]=(J);d=(28+((o-d==o and o or Q[v])+d-d));elseif d==35 then J=l;break;end;end;_=Q[v];d=(0x5e);while true do if d<94 then J[_]=(h);break;elseif not(d>37)then else h=(f);d=-0x30+(Q[v]+d+o+d==d and o or o);end;end;end;end;else if o<88 then local d,q=f[v],m[v];local b=(l[d]);for h=0x1,A-d do(b)[q+h]=l[d+h];end;else if o==0x59 then if not(g)then else for d,q in k[0x1][0X1A],g do if d>=1 then q[2]=(q);q[0X3]=l[d];q[0X1]=(3);g[d]=nil;end;end;end;return l[m[v]]();else if not(g)then else for d,q in k[0X1][0X1A],g do if not(d>=0X1)then else(q)[2]=q;(q)[3]=l[d];q[1]=0x3;(g)[d]=(nil);end;end;end;local d=(f[v]);return k[0x1][0x10](l,d+Q[v]-0X2,d);end;end;end;end;else if not(o<0x4e)then if o>=0X51 then if not(o>=82)then(l)[m[v]]=(l[f[v]]/l[Q[v]]);else if o~=83 then(l)[m[v]]=(l[f[v]]<l[Q[v]]);else l[f[v]]=(l[Q[v]]>=l[m[v]]);end;end;else if not(o>=0X4f)then local d=(O[v]);local q=(d[0X4]);local b=#q;local O=b>0X0 and{};local h=k[0X3](d,O);(l)[m[v]]=(h);if not(O)then else for _=1,b do d=q[_];h=d[0X2];local q=(d[1]);if h==0X0 then if not(not g)then else g={};end;local d=g[q];if not(not d)then else d={[1]=q,[2]=l};g[q]=d;end;(O)[_-1]=d;else if h~=1 then(O)[_-1]=(C[q]);else O[_-1]=l[q];end;end;end;end;else if o~=80 then local d=(C[Q[v]]);(d[2])[d[1]]=l[m[v]];else if l[m[v]]==l[Q[v]]then v=f[v];end;end;end;end;else if not(o>=75)then if o>=73 then if o~=74 then(l)[Q[v]]=(l[f[v]]==n[v]);else l[m[v]]=l[f[v]][l[Q[v]]];end;else local d=C[f[v]];(d[0x2][d[1]])[l[Q[v]]]=(l[m[v]]);end;else if o>=0x4c then if o==77 then local d=m[v];for C in k[1][0X1a],l do if C>A then l[C]=(nil);end;end;(l)[d]=l[d](k[0X1][0X10](l,A,d+0X1));A=d;for d in k[1][26],l do if d>A then l[d]=nil;end;end;else(l)[m[v]]=(l[Q[v]]);end;else local d=(m[v]);A=d+0X1;for C in k[1][26],l do if not(C>A)then else(l)[C]=nil;end;end;l[d](l[d+1]);A=d-1;for d in k[0X1][26],l do if d>A then(l)[d]=nil;end;end;end;end;end;end;end;end;v=(v+1);until false;end;return s;end);I[41]=function()local d,C,s,k,o=({I,I[11],I[0x27]});k,o,s=L:ik(k,o,s,d);local I,q,b,m,n,Q;q,b,m,Q,n,I=L:Rk(s,m,d,I,b,Q,q,n);I[11]=(k);local f,O,l;for h=121,0X107,20 do if h>161 then return I;elseif h>141 and h<181 then for _=1,O,0X001 do local J=d[1][0X24]();if d[1][3][J]then l[_]=d[1][3][J];else L:rk(_,d,J,l);end;end;elseif h<141 then f=L:Jk(f);else if h<161 and h>0X79 then if d[1][32]==d[2]then return f;end;if d[2]~=d[3]then for f=0x2,0X10b,53 do if f==0XD6 then(I)[7]=d[0X1][36]();elseif f==0X2 then I[0XA]=m;elseif f==55 then I[2]=(Q);else if f==0X10B then(I)[9]=d[1][0X24]();else if f==161 then for h=0X1,s do local s,_,J,v,A,p;s,J,v,_,A,p=L:ek(A,_,v,p,s,J,d);J,C,p,A,v=L:Ik(n,_,q,h,k,J,d,b,m,p,A,o,Q,I,s,v);if C~=nil then return L.G(C);end;end;else if f==0X06C then(I)[0X6]=o;end;end;end;end;end;end;O=d[0x1][0x24]();l=d[1][0X011](O);(I)[0X4]=(l);end;end;end;end;M=(nil);return M;end,ok=function(L,L,M)M=L[1][0X21]();return M;end,bk=function(L,L,M)M=(L[26646]);return M;end,Q8=function(L,M,I,d)d=function(...)return(...)();end;if not(not M[0X21Aa])then I=(M[0X21aa]);else I=113195150+(M[28682]+M[0xA46]-M[0X1c0]-M[14231]-L._[5]);(M)[8618]=I;end;return d,I;end,pk=function(L,L,M)L=M[0X2]();return L;end,lk=function(L,M,I,d,C,s,k,o)if k==3 then L:Uk(o,d,s,C,I);elseif k==0X6 then(M)[I]=(C);elseif k==0 then L:Xk(M,C,I);elseif k==7 then M[I]=(I-C);else if k==0X5 then L:mk(C,o,I,d);end;end;end,Uk=function(L,M,I,d,C,s)local k;if I[1][0X1b]then local o,q,b=0X53;while true do b,k,q,o=L:ak(C,b,I,s,q,o,d);if k==51996 then break;end;end;else M[s]=I[0X1][35][C];end;end}):F8()(...);]==]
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

