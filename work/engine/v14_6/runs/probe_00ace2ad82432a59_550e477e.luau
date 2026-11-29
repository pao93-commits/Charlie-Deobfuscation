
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
local SRC = [=[-- This file was protected using Luraph Obfuscator v14.6 [https://lura.ph/]

return({Kz=function(Q,Q,B,C)C[Q]=Q-B;end,qz=function(Q,Q,B,C,c)local t=(Q[26][B]);B=(#t);Q=0x59;repeat if Q==0X64 then(t)[B+0X3]=(0B1001);break;else t[B+0x1]=(c);(t)[B+2]=C;Q=0X64;end;until false;end,RZ=bit32.lshift,g=function(Q,B,C,c)(C)[13]=(function(t,E,g)g=g or 1;E=E or#t;if(E-g+0B1)>7997 then return C[12](g,E,t);else return C[0X9](t,g,E);end;end);if not(not c[0X033E8])then B=c[13288];else B=Q:Z(B,c);end;return B;end,WZ=bit32.rshift,Fz=function(Q,Q,B,C)Q=(nil);C=nil;B=(nil);return B,Q,C;end,yZ=function(Q,B,C,c,t,E,g)local w;B=(nil);E=(nil);t=(0X4__4);while true do if t==0X44 then t=Q:lz(c,t,C);continue;elseif t==0X53 then(c)[0x25]=(nil);(c)[0X26]=(function(...)local P=c[0X11]('#',...);if P==0x0_ then return P,c[0b1];end;return P,{...};end);if not C[4198]then t=22+(Q.RZ((Q.HZ((Q.WZ(C[0X238],(C[0x592__E])))))-C[0X46bF],(C[15033])));C[0x1066]=t;else t=C[4198];end;elseif t==0b10110 then c[39]=function(P,H,G)local N,Z,o=P[0X1],P[0x8],(P[0XA]);local b,F,i,d,f=P[0b111],P[0B10_0],P[0X9],P[0b1011],P[0B101];G=(nil);G=(function(...)local r,I,J,k,x,l=1,c[0X18](N),0X1,(c[0B10000]());local N,u,y,p,_,m,v,T,W,S,e,X,j,n,A,a,L=1,(0X0);repeat local h=o[r];if h>=50 then if not(h>=0x4B)then if h<0X3E then if h<0X38 then if not(h<0B1101__01)then if not(h>=0B1101__10)then for D=b[r],F[r]do I[D]=(nil);end;else if h~=0X37 then x=f[r];v=F[r];_=(b[r]);if v==0X0_ then else J=(x+v-0X1);end;L,S=(nil);if v~=0b1 then L,S=c[0X26](I[x](c[0xd](I,J,x+0X1)));else L,S=c[0X26](I[x]());end;if _==0B1 then J=(x-0B1);else if _==0 then L=L+x-0X1;J=(L);else L=x+_-0X2;J=(L+0X1);end;v=0X0;for D=x,L do v+=0B01;I[D]=S[v];end;end;else x=false;a+=l;if l<=0X0 then x=(a>=n);else x=a<=n;end;if x then I[F[r]+0X3]=a;r=b[r];end;end;end;else if not(h<0B110011)then if h==0X34 then I[f[r]]=(I[b[r]][Z[r]]);else x=b[r];I[x](I[x+0X1]);J=(x-0X00_1);end;else I[f[r]][I[F[r]]]=(I[b[r]]);end;end;else if not(h>=0X3b)then if not(h<0X0039)then if h~=0x3a then I[f[r]]=-I[b[r]];else u=(F[r]);m,j=c[0X26](...);for D=0X1,u do(I)[D]=j[D];end;N=u+0B1;end;else(H[F[r]])[I[b[r]]]=I[f[r]];end;else if h<60 then I[f[r]][Z[r]]=d[r];else if h~=0X3d then if not(I[b[r]]<Z[r])then r=(f[r]);end;else(I)[f[r]]=I[F[r]]%d[r];end;end;end;end;else if h>=0X0044 then if h<0X47 then if h>=69 then if h~=0B1000110 then if not(p)then else for D,O in p do if D>=0X1 then O[0B1]=(O);O[2]=I[D];O[3]=(2);p[D]=nil;end;end;end;x=(b[r]);return I[x](I[x+1]);else(I)[F[r]]=(I[f[r]]>=I[b[r]]);end;else x=F[r];v=0X000;for D=x,x+(f[r]-0B1)do(I)[D]=j[N+v];v+=1;end;end;elseif h<0X49 then if h~=0X4_8 then I[F[r]]=i[r]+d[r];else(I)[F[r]]=c[0X18](b[r]);end;else if h~=0B1001__010 then I[f[r]]=I[b[r]]-Z[r];else I[F[r]]=d[r]%i[r];end;end;else if h<0X41 then if h<0X3F then if I[F[r]]then r=f[r];end;else if h==0b1000000 then J=f[r];I[J]();J-=1;else(I)[f[r]]=(F);end;end;else if not(h<0X42)then if h==0x43 then x=nil;v=nil;_=nil;L=0X013;while true do if L>0X3d and L<120 then v=0X0;L=-4294967234+(c[0x4][7]((c[0b100][8]((h>=L and h or L)~=L and L or h,(13)))));continue;else if L>0B1010__110 then v*=_;break;else if L>0x13 and L<0x56 then _=4503599627370495;L=-4294967073+(c[4][0X9]((c[0B100][0b1010](h))-h-L));continue;else if not(L<0X3D__)then else x=(-125);L=(0B10000__11+((c[0b100][0XB]((c[4][0X8](h,(L)))))-h<h and L or h));continue;end;end;end;end;end;S=nil;L=(0X10);while true do if L==0x10 then _=c[0B100];L=-4390932+((c[4][0x5__]((c[0X4__][0xc](h,(L)))+h,(L)))+h);else if L==0B101111 then S=(0B101_);L=(-0x30+((((h~=h and L or L)~=L and h or h)<h and h or L)+h));else if L==66 then _=(_[S]);break;end;end;end;end;A=nil;L=0B111111;repeat if not(L<=0B10010)then if L>0X3F then S=(S[A]);break;else S=(c[4]);L=-0x070+((c[0B100][9](L-L+L))+h);end;else A=(0X006);L=0X6+(c[0b100][0X9__]((c[0x4][9](h>=h and L or L,L,L))<=L and h or h,h,h));end;until false;W=nil;L=98;repeat if L>98 and L<0X73 then S=S(A,W);L=-0X14d8D+((c[0X4][0Xc](h+L,(0X9)))+L-L);continue;elseif L<0b11000_10 then W=(h);L=-0X7b+(h+L+h+L-L);elseif L>100 then A=h;break;else if not(L>89 and L<0X64)then else A=(o[r]);L=(89+(c[0x4][0X6]((c[0x4][0B1010__](h-h-L)))));end;end;until false;S=(S>A);L=(0B101100);while true do if L<44 then if not(not S)then else S=h;end;break;else if S then S=(h);end;L=15+(c[4][0X9](h+h+h+h,L));continue;end;end;A=(30);L=(0B10101);while true do if not(L<0X70)then S=(h);break;else _=_(S,A);L=-0X217_4d+((c[0B100][0B1__101_]((c[0X4][0B111]((c[4][0x7](h)))),(L)))-h);end;end;_=_>=S;L=0X3__F;while true do if L~=0X12 then if not(_)then else _=h;end;L=-4294967281+((c[4][0X7](L-L))-L+h);else if not(not _)then else _=h;end;break;end;end;S=(h);_+=S;L=(0X5a);repeat if L~=0b11_10001 then S=(o[r]);L=(112+(c[0x4][0xe]((c[0X4][0B1011]((c[0B100][0xB](h,h)),L,h))+h)));continue;else _-=S;S=o[r];break;end;until false;L=0X79;while true do if L>4 then if L>19 then _+=S;S=h;L=(-4294967410+((c[0X4][11]((c[4][0b1001]((c[0X4][0b111__](h)))),L))+L));continue;else v+=_;break;end;else _+=S;L=(0X41__+((c[0X4][0b1010]((c[0X4][0B110]((c[0X4][5](h,(L)))))))-h));end;end;L=0b110011;repeat if not(L>24)then if not(L<=23)then _=b;L=(-4294967248+(c[0b10_0][7]((c[4][6](L+h-h)))));continue;else x[v]=_;break;end;else if L>0X33 then if L==118 then o[r]=x;x=I;L=(-4294829986+(c[0X4][7]((c[0b100][0xd]((c[0X4][0XD](h,(0b11001)))~=L and h or h,(0B10101))))));continue;else v=f[r];L=-0b00101011+((c[4][0XA](L))+L-h>=L and L or h);end;else x+=v;L=(-0X51+(c[0X4][0XB]((h-L>=L and h or h)+h,h)));end;end;until false;else if not(not I[b[r]])then else r=f[r];end;end;else I[F[r]]=(I[f[r]]+d[r]);end;end;end;end;else if not(h<0b1010111)then if h<93 then if not(h>=90)then if h>=88 then if h~=0X59 then x=b[r];v=(F[r]);else x=(b[r]);v=I[f[r]];I[x+0B1]=v;I[x]=v[Z[r]];end;else I[f[r]]=I[b[r]]-I[F[r]];end;else if not(h>=0X5B)then x=(nil);v=nil;_=(0X29);while true do if _>=0X74 then v=0b0_;break;else x=63;_=-0B111+((c[0x4][11]((c[0X4][0B1__10](_+_,F[r],F[r]))))+_);end;end;L=(4503599627370495);S=(nil);A=(nil);_=(0X11);while true do if _>0x30 and _<0X4__E then L=(c[4]);_=(-4294483860+(c[0b1_00][0Xc]((_<=_ and _ or _)-_-_,F[r])));continue;elseif _>0X4f and _<98 then S=(c[4]);_=(-212+(((c[0X4][0Xd](_,F[r]))~=F[r]and _ or F[r])+h+_));elseif _>98 then S=(0X9);_=-66+((c[0b1__00][10](_+_))+_+F[r]);elseif _>60 and _<0x4__f then L=(L[S]);_=-4907+(c[0x4_][0X8]((c[0X4][0Xb]((c[0x4][0B1__101](_,F[r]))+F[r])),F[r]));continue;else if _<107 and _>0X55 then A=o[r];break;elseif _<0X55 and _>78 then S=S[A];_=(153+((c[0b100][0x6](h-_+F[r],F[r],F[r]))-_));continue;elseif _<48 then v*=L;_=0X21+((c[0X004][0b1110]((c[4][0x5](h>=_ and h or _,F[r]))))+F[r]);else if _>17 and _<0B111100 then A=0xc;_=-737201+(c[0b100][0B1100]((c[0X4][6](h,h,h))-F[r]+F[r],F[r]));end;end;end;end;W=(nil);_=(41);while true do if not(_>=0b1110100)then W=(o[r]);_=(0B1110100+(c[0X4][0B1000]((c[0b100][6](h,F[r]))-F[r]==_ and _ or h,F[r])));else A-=W;break;end;end;W=h;A-=W;W=F[r];_=(0x57);while true do if not(_>0X21)then if _>0Xc then if not(_<=30)then S+=A;_=(-0B10110+((c[0X4][14]((c[0X4][0xA](F[r]+_))))+_));continue;else A=(o[r]);break;end;else A=o[r];_=98+(c[0X4][0Xa]((c[0X4][0b110]((c[0B100][6]((c[4][11](h,F[r])),F[r],F[r])),_))));end;else if not(_>0b1001010)then A=o[r];_=(-0X1__ffdF+(c[4][0Xc](F[r]-_+h-F[r],F[r])));else if _>=0b1111011 then S+=A;_=(-4294967142+(c[0X4_][7]((c[4][0x9](h-_))>h and _ or h)));continue;else S=S(A,W);_=(-0X80+((c[0X4][0XB]((c[0X4][10](_))))+_+h));end;end;end;end;_=0X0030_;while true do if _==0x30 then S+=A;_=0X72+((h-h+_~=h and F[r]or h)-_);elseif _==0X4F then A=(F[r]);S+=A;_=(0B1100010__+(c[0X4][0X8]((c[0X4][0XE]((c[0X4][0XB](_,_,_))))==_ and F[r]or F[r],F[r])));elseif _==0X62 then A=(F[r]);_=0B10110011+((c[4][0Xa]((c[0B10_0][0B1000](F[r],F[r]))-F[r]))-h);elseif _==89 then L=L(S,A);v+=L;x+=v;_=(-0X1F9c+(c[0b0100][0xC]((c[4][14](h+_>h and h or h)),F[r])));continue;elseif _==100 then(o)[r]=x;x=I;v=F[r];_=0B1110011+(c[4][14]((c[0b100][0b1001](_+F[r],F[r],F[r]))-_));elseif _==0B001110011 then L=(i[r]);_=(0Xa9+((c[0B100][0XE]((c[0X4][7](_))+F[r]))-_));continue;else if _~=54 then else S=(d[r]);break;end;end;end;_=(65);repeat if not(_>=0X41)then(x)[v]=(L);break;else L+=S;_=(29+(c[0X4][0b1010]((c[4][0Xc](F[r],F[r]))+_+h)));continue;end;until false;else if h==0X5c then I[f[r]]=I[F[r]]+I[b[r]];else x=nil;v=nil;_=(nil);L=75;repeat if L==75 then x=-4294967186;v=0X0;L=-0x01d+((c[4][0x6](L<=h and L or F[r],h))+F[r]>=h and F[r]or L);else if L==0B101110 then _=4503599627370495;break;end;end;until false;v*=_;S=nil;L=(87);repeat if L==0X4a then S=0X9;break;else _=(c[0x4]);L=74+(((c[0b100][0B1011](L+F[r],L,L))==L and h or L)-L);continue;end;until false;_=_[S];A=nil;L=111;repeat if not(L<0B1101111)then S=(c[0B100]);L=-89+((c[0X4][0xB](L+h-h,F[r]))>L and L or h);continue;else A=0xB;break;end;until false;S=(S[A]);W=(nil);e=nil;L=0X38;while true do if L==0B111000 then A=c[0B100];L=(-2147483666+(c[4][13]((F[r]-h<=L and h or h)+L,F[r])));continue;elseif L==0X37 then W=(0XB);L=-4294967253+((c[0X4][7]((c[0B100][0XE](F[r]))>=L and h or h))+h);else if L==0B101010 then A=A[W];W=(c[0X4]);L=-0Xc+((c[0B1_00__][0x8]((c[0B100][10](L)),F[r]))+L-L);else if L==1 then e=(12);break;end;end;end;end;W=(W[e]);T=(nil);L=124;repeat if L>0x0e then if L~=43 then e=(c[4]);L=-4294967005+(c[0B100][0B111_]((c[0X4][0B10__01](L))+L-F[r]));continue;else T=(0x7);L=-0XB+(c[4][0B1010]((c[0X4][0x5]((c[0X4][0B1000](h,F[r])),F[r]))-F[r]));continue;end;else e=e[T];break;end;until false;T=c[0X4];X=(nil);L=(0x6D);while true do if L<=39 then X=(F[r]);break;else if L==0X6D then X=0B111__;L=(-0X5+((c[4][0B101]((c[0B100][0XE]((c[0X4][0b1011](F[r],h,L)))),F[r]))+L));continue;else T=(T[X]);L=(-97+((c[0X4][0xb](L-L,L,h))-h+L));continue;end;end;end;L=(92);while true do if L==0x5C then T=T(X);L=(0XA+((c[0x4][0xb](F[r]+F[r]~=L and L or h,L))-h));else if L~=0b1011 then else e=e(T);break;end;end;end;T=(F[r]);L=0X6c;while true do if L<0X6C then e=(F[r]);W=(W<=e);break;else if L>91 then W=W(e,T);L=-4294967080+((c[0X4][7](L-h+L))+F[r]);continue;end;end;end;if W then W=o[r];end;L=(0X27);while true do if L>0x5A_ then W-=e;A=A(W);break;else if L>0X27 and L<113 then e=o[r];L=0X70+(c[4][0b01010]((c[0X4__][0X8__]((c[0B100][7](h>=F[r]and L or L)),F[r]))));continue;else if not(L<0B1011010)then else if not(not W)then else W=(F[r]);end;L=0B1100+((h-L-F[r]>=F[r]and L or L)+L);end;end;end;end;S=S(A);_=_(S);v+=_;x+=v;(o)[r]=x;x=(I);L=20;while true do if L==0B1_0100 then v=(F[r]);_=k;L=(-0X5C+((c[0X4][0X8](L,F[r]))+h-F[r]+h));continue;else if L==0x63 then S=i[r];L=(-94+((c[4][0X9](F[r]+L+F[r],L))+L));else if L~=0B1100110 then else _=_[S];(x)[v]=(_);break;end;end;end;end;end;end;end;else if not(h>=96)then if not(h<94)then if h~=0x5F then(I)[f[r]]=(I[F[r]]..I[b[r]]);else if not(not(i[r]<=I[b[r]]))then else r=F[r];end;end;else y={[4]=a,[1]=n,[0X5]=y,[0x3]=l};J=b[r];x=c[0x3](function(...)(c[28])();for T,e in...do c[0x1C](true,T,e);end;end);x(I[J],I[J+0X1],I[J+0X2]);a=x;r=(f[r]);end;else if h>=0B11__00010 then if h==99 then x=(f[r]);I[x]=I[x](I[x+1],I[x+2]);J=x;else I[b[r]]=(H[F[r]]);end;else if h==97 then x=(H[b[r]]);I[f[r]]=x[0x1][x[0X3]][I[F[r]]];else(c[0X4])[b[r]]=(I[f[r]]);end;end;end;end;else if not(h>=81)then if h>=0X4E then if not(h>=79)then(I)[F[r]]=(i[r]~=d[r]);elseif h~=0b1010000 then I[F[r]]=I[b[r]]~=i[r];else if not(p)then else for T,e in p do if T>=0B1 then(e)[0B01]=(e);(e)[0b10]=I[T];(e)[3]=(0x2);(p)[T]=(nil);end;end;end;x=f[r];return I[x](c[0xd](I,J,x+0X1));end;else if h>=0X04C then if h==0x4D then x=H[F[r]];x[0X1][x[0X3]]=(I[b[r]]);else(I)[f[r]]=(b);end;else a=(y[0B0100]);n=(y[0X1]);l=(y[3]);y=(y[0B101]);end;end;else if h<0x54 then if h>=82 then if h==0X53 then if not(p)then else for T,e in p do if T>=1 then e[1]=(e);e[0X2]=(I[T]);e[0X3]=(2);p[T]=nil;end;end;end;return I[b[r]];else I[f[r]]=(I[F[r]][I[b[r]]]);end;else(I)[b[r]]=I;end;else if not(h>=85)then(I)[b[r]]=I[f[r]]>I[F[r]];else if h==0X56 then x=(nil);v=nil;_=nil;L=111;repeat if L==0X6F then x=-0x138;L=-23+(c[4][6]((c[0X4][0Xe](L))+L-h));elseif L==0x2_ then v=0;_=4503599627370495;L=-4294967173+(c[0x4][5](((L>h and L or L)<=L and b[r]or L)-L,b[r]));continue;else if L==0x79 then v*=_;break;end;end;until false;_=c[4];S=0B00110;A=nil;L=0X0;while true do if not(L>=0X5F)then _=_[S];S=c[0b100];L=0X3f+((c[0x4][10]((c[0X4][11](L-L))))+L);else A=(0x6);break;end;end;W=nil;L=(0X4b);repeat if L==46 then W=(b[r]);break;else S=S[A];A=b[r];L=0B101110+(c[4][0Xe]((c[0x004][0xA](L))+L>b[r]and b[r]or L));end;until false;A-=W;L=0x3__f;while true do if not(L>0B10100)then if L~=18 then if not A then A=(h);end;break;else A=A==W;L=(0X47+((((L<L and b[r]or b[r])==L and h or b[r])==b[r]and b[r]or L)+b[r]));end;else if not(L>0X3f)then W=(b[r]);L=0x2A+((c[0x4][0XB]((c[0x4][0Xa](h)),L))-b[r]-h);else if A then A=(b[r]);end;L=(-2147483664+(c[4][0XD]((c[0X4][6]((c[0X4__][14](b[r]>b[r]and L or L)),L)),b[r])));end;end;end;L=0X006c;repeat if not(L>0X5b)then A=(h);L=-0B0111000+(((c[0X4][0XC__]((c[0B100][0B1110](L)),b[r]))<=L and L or h)+L);continue;else if not(L<=0X06c)then S=(S~=A);if S then S=(h);end;if not S then S=o[r];end;break;else S=S(A);L=(-0XF+((c[0X4][7](h+b[r]-L))+h));end;end;until false;A=h;S+=A;A=(h);S+=A;_=_(S);L=(0B1_001__00);while true do if L>36 and L<0x76 then _+=S;L=(67+((c[4][5](b[r],b[r]))+b[r]+b[r]==L and L or L));elseif L<0x33 then S=(o[r]);L=-0B1011101+(c[4][0Xc]((c[0x4][0X5](L-L+L,b[r])),b[r]));continue;else if not(L>0B11__0011)then else v+=_;x+=v;break;end;end;end;(o)[r]=(x);x=(I);v=b[r];L=(0B111);repeat if L==0x7 then x=(x[v]);L=(0B11110__10+(b[r]-h+L+L+L));continue;elseif L==58 then v=(Z[r]);L=(0B1_10111+(c[0x4][0XA]((c[0X4][0x9](L-L+L)))));elseif L==0X51 then x=(x==v);L=0B1__111100+(c[0B100][0B001000]((c[4][0X0B](h))+b[r]~=L and b[r]or L,b[r]));continue;else if L~=0b1111100 then else if x then _=(0X1a);while true do if _<0b11__0001 then _=0x3_1;x=f[r];else if _>0X1a then r=(x);break;end;end;end;end;break;end;end;until false;else I[f[r]]=H[F[r]][I[b[r]]];end;end;end;end;end;end;else if not(h>=0X019)then if not(h>=12)then if h<0X6 then if h<0X3 then if not(h<0B1)then if h==0X2_ then for T=x,v do _=I;L=T;T=nil;(_)[L]=(T);end;else if I[b[r]]==i[r]then else r=F[r];end;end;else I[f[r]]=I[F[r]];end;else if not(h<0X4)then if h~=0X5 then x=(F[r]);(I)[x]=I[x](c[0Xd](I,J,x+0B1));J=x;else(I)[F[r]]=i[r]+I[b[r]];end;else(I)[b[r]]=c[0X4][F[r]];end;end;else if h>=0X9 then if not(h<10)then if h~=11 then(I)[f[r]]=(I[b[r]]/Z[r]);else x=F[r];I[x](c[0xd](I,J,x+0X1));J=(x-0x1);end;else I[b[r]]={};end;elseif not(h<7)then if h==0X8 then if p then for T,e in p do if T>=0X1 then e[0B1]=(e);(e)[0b10]=(I[T]);e[0B0011]=0B10;p[T]=nil;end;end;end;return;else(I)[b[r]]=I[F[r]]*i[r];end;else I[b[r]]=Z[r];end;end;else if not(h>=18)then if not(h<0Xf)then if not(h>=0X0010)then J=(F[r]);I[J]=I[J]();else if h==0x11_ then x=({...});for T=0B1,b[r]do I[T]=x[T];end;else if not(not(I[f[r]]<I[b[r]]))then else r=(F[r]);end;end;end;else if not(h>=0xd)then I[F[r]]=(I[b[r]]*I[f[r]]);else if h~=0xE then I[b[r]]=(nil);else(I)[F[r]]=I[b[r]]==i[r];end;end;end;else if h>=0X15 then if h>=0B10111 then if h==0X18 then m,j=c[0b10_0110](...);else I[b[r]]=(not I[F[r]]);end;else if h==0b101__10 then I[f[r]]=H[F[r]][d[r]];else local T=f[r];if p then for e,X in p do if e>=T then X[0X1]=(X);X[0B10]=(I[e]);X[0X3]=0X2;p[e]=nil;end;end;end;end;end;else if h>=19 then if h~=0X14 then I[F[r]]=d[r]*I[f[r]];else I[F[r]]=(k[i[r]]);end;else(I)[f[r]]=I[b[r]]%I[F[r]];end;end;end;end;else if not(h<0x25)then if h>=0b0101011 then if h>=0X2E then if not(h<0X30)then if h==0X31 then x=b[r];J=x+F[r]-1;(I[x])(c[13](I,J,x+0X1));J=(x-0X1);else if I[b[r]]==I[F[r]]then r=f[r];end;end;else if h~=0B101111 then y={[4]=a,[0x1]=n,[0B101]=y,[3]=l};x=(f[r]);l=(I[x+0X2]+0x0);n=I[x+0X1]+0B0;a=I[x]-l;r=(F[r]);else(I)[f[r]]=(c[6](I[F[r]],d[r]));end;end;else if h>=0X2c then if h==0B1__0__1101 then I[b[r]]=I[f[r]]<I[F[r]];else x=(F[r]);(I)[x]=I[x](I[x+0B1]);J=(x);end;else(I)[f[r]]=(c[0x6](I[b[r]],I[F[r]]));end;end;else if not(h<0x28)then if not(h<0b101001)then if h~=0X2A then I[b[r]]=o;else x=f[r];v,_,L=a();if not(v)then else(I)[x+0x1]=(_);(I)[x+0X2]=(L);r=b[r];end;end;else I[b[r]]=(#I[F[r]]);end;else if h>=0X26 then if h==0X27 then x=(b[r]);(I[x])(I[x+0x1],I[x+0x2]);J=x-0B1;else x=(b[r]);v=F[r];_=I[x];c[0x1B](I,x+0B1,J,v+0x1,_);end;else(I[f[r]])[d[r]]=I[F[r]];end;end;end;else if h>=0B11111 then if not(h>=0x22)then if h>=0x20 then if h==33 then x=(i[r]);v=(x[6]);_=(#v);L=_>0X0 and{};S=c[0X27](x,L);(c[22])(S,k);(I)[F[r]]=(S);if L then for o=0X0_01,_ do S=v[o];x=(S[1]);A=S[0B11];if x==0x0 then if not p then p=({});end;W=(p[A]);if not(not W)then else W={[0x1]=I,[0X3]=A};p[A]=(W);end;L[o-0x1]=(W);else if x==0B1 then(L)[o-1]=I[A];else L[o-0x1]=H[A];end;end;end;end;else if I[b[r]]==Z[r]then r=f[r];end;end;else x=(H[f[r]]);(x[0B1][x[0X3]])[I[F[r]]]=(I[b[r]]);end;else if h>=0x23 then if h==36 then if I[f[r]]~=I[b[r]]then r=F[r];end;else(I)[F[r]]=i[r]^I[b[r]];end;else x=b[r];v=m-u-0x1;if not(v<0X0)then else v=-1;end;_=0;for H=x,x+v do(I)[H]=j[N+_];_+=1;end;J=(x+v);end;end;else if not(h<0x1__c)then if h<0B11_10_1 then(I)[f[r]]=P;elseif h~=0x1E then x=b[r];J=x+f[r]-1;(I)[x]=I[x](c[13](I,J,x+0B1));J=x;else if p then for P,H in p do if not(P>=0B1)then else H[0X1]=(H);H[0X2]=I[P];(H)[0B11]=(0X2);p[P]=(nil);end;end;end;return c[0B1101](I,J,F[r]);end;else if h>=0x1_A then if h==0X1B then if not(not(i[r]<I[F[r]]))then else r=(b[r]);end;else I[b[r]]=I[f[r]]/I[F[r]];end;else r=F[r];end;end;end;end;end;end;r+=0x1;until false;end);return G;end;if not C[0X6c8D]then t=Q:iz(t,C);else t=(C[27789]);end;else if t==0X7d then c[0X28]=(function()local P,H,G,N;N,H,G=Q:Fz(H,N,G);local Z,o,b,F,i;H,F,i,o,G,b,N,Z=Q:sz(N,Z,c,F,H,G,i,b,o);N=nil;G=(nil);Z=(0X71);repeat if Z>0X1C then N,Z=Q:fz(o,c,N,Z);else if not(Z<0X71)then else G=c[0X18__](o);break;end;end;until false;local d,f,r=(c[0X18](o));for I=86,0X92,0XE do f,P,r=Q:oz(r,f,H,N,b,I,d,o,c);if P==0xbb38 then break;else if P~=25085 then else continue;end;end;end;(H)[0x5]=(f);Z=(0x9);repeat if Z<=0X9 then Z=(0B1010100);H[0x9]=(i);else Q:Rz(H,G);break;end;until false;(H)[0X7]=F;for I=0x28,0X9D,33 do if not(I<0B1001001)then return H;else for I=0X1,o do local J,k,x,l;x,l,k,J=Q:Hz(l,x,J,k,c);local u,y,p,_;l,u,_,p,y=Q:jz(_,u,k,l,y,p,x,c);P,k,Z=(nil);l,P,k,Z=Q:Ez(N,Z,f,k,p,J,x,F,_,u,G,l,P,I);if P==0B0111 then Q:Zz(I,Z,H,c,i);elseif P==0X2 then(f)[I]=(Z);elseif P==0X4 then Q:gz(f,I,Z);elseif P==0X3 then Q:Kz(I,Z,f);else if P~=1 then else Q:vz(i,Z,I,c);end;end;l=42;repeat if l<=1 then Q:Tz(F,k,b,c,r,I,p,H);break;else l,o=Q:rz(_,I,H,o,c,N,l,y,d);end;until false;end;end;end;end);B=function()local P,H,G;G,H,P=Q:bz(P,G,c,H);local N;N,H,G=Q:lZ(P,c,H,N,G);return N;end;if not C[32327]then C[9978]=(-0X78_+((((Q.HZ(C[0X7__35b]))>=C[20149]and Q.D[0X3]or C[0X4374])>C[0X402A]and C[6676]or C[27789])+C[9412]));t=-0X00__399D29F9+((Q.jZ((Q.jZ(C[27789]+Q.D[3],(C[0X4fd]))),(C[4198])))+C[0X5__E96]);(C)[0X7E47]=(t);else t=(C[0X7E47]);end;continue;else if t~=0X38 then else E=function(...)return(...)();end;break;end;end;end;end;g=nil;t=0x62;repeat if not(t<=0b1011001__)then if t>=0X64 then(c[4])[0B1000]=Q.WZ;break;else g=B();if not(not C[0x0a11])then t=(C[2577]);else t=Q:FZ(C,t);end;continue;end;else(c[0B100])[0Xa]=Q.HZ;if not(not C[0X6a6B])then t=Q:iZ(t,C);else C[0X7cCE]=(0Xb5+((Q.qZ((Q.LZ((Q.jZ(C[0x149],(C[0X4EB5]))),(C[0X4b]))),C[0x5829],C[0X24c4]))-C[32626]));(C)[24021]=(-0X243933D3+(Q.zZ((Q.LZ(C[24214]-Q.D[0X8]+C[4350],(C[0X5829]))))));t=(0B1__0001__10+((Q.LZ((Q.qZ((Q.qZ(C[0X4FD__],C[0X26FA],C[0x26fA_])),C[24774],C[15033])),(C[15601])))+C[15033]));(C)[27243]=(t);end;end;until false;t=(0X7a);while true do w,t=Q:_Z(t,C,c);if w==0X1598__ then continue;else if w==60893 then break;end;end;end;return E,B,g,t;end,Cz=function(Q,Q,B,C)Q[C]=B;end,MZ=function(Q,B,C,c)if c==0X3C then(B[0B100])[0X5]=(Q.o.lshift);return 0xd047,c;else B[0X4][0x9]=Q.U;if not C[0X1_5_30]then c=(0B101011+((Q.EZ((Q.RZ((Q.jZ(C[0X4FD],(C[0X2AaF]))),(C[329])))))-C[0X1_843]));C[0X1__530]=(c);else c=(C[0X1530_]);end;return 0XBE88,c;end;return nil,c;end,Vz=function(Q,Q,B)Q=B[0B111__01]();return Q;end,DZ=function(Q,B,C,c,t,E,g,w)if g>0X43 and g<116 then g=Q:Xz(g,w,E,c,t,B);return C,21642,E,g;elseif g>114 then g=(67);(t)[0X1a]=(nil);return C,21642,E,g;elseif g>0b0101001 and g<114 then(t)[0x2_5]=(nil);(t)[0X19]=(nil);return C,0X3A61,E,g;else if g<0b101001 then g,E=Q:JZ(E,g,B,t);return C,21642,E,g;else if not(g<0X43 and g>0B11111_)then else g=0X74;C=E[t[0X22]()];end;end;end;return C,nil,E,g;end,az=function(Q,B,C,c,t,E)local g;E=(64);for w=0X1,c do local c=(0x64);while true do g,c=Q:ez(B,c,C,w,t);if g==43031 then break;else if g~=0X5198 then else continue;end;end;end;end;return E;end,Yz=function(Q)end,cz=function(Q,B,C,c,t,E)if E==0b1011010 then(C)[0b110]=(B);E=(113);for g=0X1,c do local w;for P=11,0xFF,0X7b do if P==0B10000110 then if not(t[0x19][w])then local H,G;for N=0B11100,0X09A,0X7e do if N==0X1c__ then H=w/0B100;else if N~=0X9A then else G=({[3]=H-H%0B1,[1]=w%0b100__});t[0X19][w]=(G);end;end;end;B[g]=(G);else if t[0X1f]~=t[0x4]then else for H=0B1010111,130,0x2B do if H>0x57 then if 0X5__e*t[0X4]then t[0B11101],C=t[0X20],(0B0010001);end;else if not(H<0X82)then else Q:Mz(t);continue;end;end;end;end;(B)[g]=t[25][w];end;break;else if P==0Xb then w=t[0B100010]();continue;end;end;end;end;return 0X4A0a,B,E,C;else B=t[0X18](c);E=(90);end;return nil,B,E,C;end,sz=function(Q,B,C,c,t,E,g,w,P,H)local G;C=(0x6d);repeat if C<=0B00101101__0 then G,B,C,E=Q:cz(B,E,g,c,C);if G~=0X4A0a_ then else continue;end;else if C<=0X68 then g=c[0X22]();C=39;continue;elseif C<0X71 then C=(0X68_);E=({nil,Q.s,nil,nil,Q.s,nil,Q.s,Q.s,nil,nil,nil});continue;else(E)[0x1]=c[0X22__]();break;end;end;until false;H=(nil);P=nil;C=0X39;repeat P,G,C,H=Q:yz(H,P,E,c,C);if G==0X896a then break;else if G~=0X3E__77 then else continue;end;end;until false;t=c[0b11000](H);w=c[0X18](H);return E,t,w,H,g,P,B,C;end,H=unpack,Z=function(Q,B,C)B=-1924384401+(Q.QZ((C[24774]+Q.D[0X7]~=C[0X5829]and Q.D[6]or Q.D[0b110])-C[0x60C6],Q.D[8],Q.D[0B111]));(C)[13288]=B;return B;end,Wz=function(Q,Q,B,C,c,t,E,g)if c<0Xdb then(E)[Q]=B;return 0xaE8b,t;else t=(C-g)/0x8;return 12910,t;end;return nil,t;end,HZ=bit32.countlz,nz=function(Q,Q,B,C)Q[0B100101][C+0X3]=B;end,Q=function(Q,B,C,c)if c>0x1d then(B)[0X8]=({});if not C[0x58_29]then C[17268]=(-4294967226+(Q.zZ((Q.HZ((Q.HZ(C[21151]))-Q.D[0X9])))));(C)[6211]=(-3229787670+(Q.jZ((Q.jZ(Q.D[0B111],(C[21151])))+Q.D[0X6]-Q.D[0X9],(C[0X529f]))));c=-565694801+((Q.WZ(Q.D[0b1000]<Q.D[1]and Q.D[0x2]or c,(C[21151])))+Q.D[0b01000]~=Q.D[5]and Q.D[0B110]or Q.D[0X2]);C[22569]=(c);else c=C[0X5829];end;return 38661,c;else if c<0X36 then(B)[9]=(unpack);B[10]=(Q.M.pack);return 0X0_9CA0,c;end;end;return nil,c;end,A=function(Q,B,C,c)(c)[0X20]=function()local t;t=Q:I(c);if t then return Q.H(t);end;end;if not C[0X2512]then B=-0x53+((Q.ZZ((Q.LZ((Q.qZ(Q.D[0x2__],C[4240],C[15033])),(B))),C[16749]))+C[0x60C6]);(C)[9490]=(B);else B=(C[0X2512]);end;return B;end,lz=function(Q,B,C,c)B[36]=function()local t,E,g=(0X22);while true do g,E,t=Q:Dz(g,B,t);if not(E)then else return Q.H(E);end;end;end;if not(not c[0x3__e63])then C=(c[0X3e63]);else C=0X6B+((Q.qZ((Q.RZ(c[4240],(c[1575])))-Q.D[0X5],c[1277],Q.D[5]))-c[0X46BF]);c[15971]=C;end;return C;end,W=function(Q,B,C,c)while true do if B~=0X7B then Q:j(C);break;else(C)[0X4]=({});if not(not c[0X529f])then B=(c[0X529F]);else(c)[0X7f7_2]=-3332850818+(Q.RZ(Q.D[0B1001]-Q.D[0X1]+Q.D[0X7]-Q.D[0X7],(Q.kZ("<\z i\u{038}","\a\0\0\0\x00\0\x00\0"))));B=2223449808+((Q.HZ((Q.RZ(Q.D[0X6],(0X0__3)))+Q.D[2]))-Q.D[0X8]);(c)[0x529f]=(B);end;end;end;(C)[0x7]={};(C)[0X8]=(nil);C[0X9]=(nil);(C)[10]=nil;B=(0x36);return B;end,iz=function(Q,B,C)(C)[0x2488]=-0X24DF2a00+(C[21151]-C[1093]-C[0X1066]-C[9490]~=C[1575]and Q.D[0X4]or Q.D[0x2]);B=-0X22+((Q.EZ(C[4198]))+C[0X4eB5]+C[0X5829]+C[4240]);(C)[0X6c8D]=(B);return B;end,Bz=function(Q,Q,B,C)B[C]=(C+Q);end,rz=function(Q,B,C,c,t,E,g,w,P,H)if P==0X7 then if not(E[0B10100])then H[C]=E[0X1a][B];else local G,N;G,N=Q:uz(N,E,G,c,B);G[N+2]=(C);(G)[N+3]=(0X8);end;elseif P==0X2 then(g)[C]=(B);else if t==E[0X4]then t=(E[36]);else if P==0X4 then(g)[C]=C+B;else if P==3 then(g)[C]=C-B;else if P~=1 then else local Q=(#E[37]);E[0x25][Q+0x1_]=H;local c=(0x16);repeat if not(c<125)then(E[0X25])[Q+3]=(B);break;else c=125;(E[0B00100101])[Q+0B10]=(C);end;until false;end;end;end;end;end;w=(0B1);return w,t;end,_z=function(Q,Q,B,C)Q=C[0X18](B);return Q;end,Xz=function(Q,B,C,c,t,E,g)if E[0B1000]==C then else local w=94;repeat if w<=37 then if w~=0X25 then if C then local C=(31);repeat if C<0X72 then C=Q:Az(E,t,C);else if C>0X1f then(E[0X4_])[1]=c;break;end;end;until false;end;break;else w=Q:az(t,E,g,c,w);end;else if w==64 then w=(0X1F);for Q=0B1,#E[0B100101],0X3 do(E[0x25][Q])[E[37][Q+0B1]]=c[E[0X25][Q+0b10]];end;continue;else(E)[0B100101]=E[0X18](g*0X3);w=0B100101;end;end;until false;end;B=0X29;return B;end,oz=function(Q,B,C,c,t,E,g,w,P,H)local G;if g<=0x64 then G,C,B=Q:hz(C,B,H,P,c,g,t);if G~=6373 then else return C,0X61fd,B;end;else G=Q:Uz(E,w,g,c);if G==0XD66b then return C,47928,B;else if G~=0xd83_c then else return C,25085,B;end;end;end;return C,nil,B;end,tz=function(Q,B,C,c,t)c[20]=(t);for E=0B1,C do Q:wz(C,E,c,t);end;B=(c[0X2__2]()-30673);return B;end,a=function(Q,Q)return Q;end,S=function(Q,Q,B)B=(Q[0X2aAf]);return B;end,Qz=function(Q,Q,B,C)(Q)[C]=(B);end,Gz=function(Q,B,C,c,t,E,g)if g==0X11c then Q:nz(B,E,t);else if g==0B1100__0010__ then B[37][t+0X02]=c;else if g==0x68 then t=#B[0b100101];B[0X25][t+1]=C;end;end;end;return t;end,UZ=function(Q,B,C,c,t,E,g,w)if not(C>0B00100011)then return E,{c[39](E,c[8])},C;else E=c[0B1001_11](E,c[0X8])(Q,w,Q.l,t,g,c[0X21],c[0X1d],c[31],Q.D,c[0X27]);if not B[0X6057]then C=0X47+((Q.HZ(B[0X28E0]+B[0x1773]))+B[20149]-B[9978]);(B)[24663]=C;else C=Q:hZ(B,C);end;return E,36363,C;end;return E,nil,C;end,ZZ=bit32.bor,ez=function(Q,Q,B,C,c,t)if not(B<=0X64)then if C[0X23_]~=C[0X007]then t[c]=C[0x28]();end;return 43031,B;else if C[36]~=C[0X1]then elseif not(-238%C[0b110__0])then else(C)[0B100010],C[33]=-(-0b1_00110),(Q>=C[0X8]);end;B=(0X73);return 20888,B;end;return nil,B;end,_=string.unpack,k=bit32.countrz,Nz=function(Q,Q)(Q)[0x19]={};end,d=function(Q,Q,B)B=(Q[15033]);return B;end,X=function(Q,B,C,c)(c)[0B11110]=(nil);(c)[0B11111]=nil;(c)[0X20]=(nil);c[33]=(nil);(c)[0X22]=nil;(c)[0X23]=nil;B=(0x1B);repeat if B>0b100000__ and B<0B1010010 then B=Q:r(B,c,C);continue;elseif B>82 then c[35]=function()local t,E,g;for w=43,193,22 do if w<0x41__ then g=Q:N(c,g);else if w<0x57 and w>43 then t,E=Q:b(c,g);if t~=-0X2 then else return E;end;else if not(w>0x41)then else return Q:p(g);end;end;end;end;end;break;elseif B>0x5 and B<0X1B then(c)[0B100010_]=function()local t,E;t,E=Q:x(c);if t~=-0x2 then else return E;end;end;if not(not C[6676])then B=(C[0x1A14__]);else B=(-0X2+((Q.D[0X0_1]~=C[0x7f72]and C[0X149]or C[0x010FE])-C[0X4D5a]+C[9412]-C[0X4Fd]));C[0x1a14]=B;end;continue;elseif B<84 and B>0X3e then c[0X21]=function()local t,E,g=0X1e;while true do if t==0X1E then E,g=c[0x013]('\<d',c[0b10111],c[2]);t=(0X65);continue;else if t~=0X65 then else c[0X2]=(g);break;end;end;end;return E;end;if not C[0X149]then B=0X1b_+((Q.WZ((Q.QZ(C[0X5842],C[22569]))+C[24631],(C[0x627])))-C[15601]);C[0x149]=B;else B=Q:V(C,B);end;continue;else if B<0B100000 and B>0B1001 then B=Q:t(B,C,c);continue;else if B<0X9 then c[31]=function()local t,E;for g=0X6_F,0X19f,0X6F do if g<0XDE then t,E=c[0X13](Q.h,c[0X17],c[0x2]);continue;elseif g>0b1101111 and g<0x14D then c[0X2]=(E);else if g>0XDE then return t;end;end;end;end;if not C[18111]then B=(-7427367299+((Q.zZ((Q.LZ(Q.D[0X3]+C[0X1843],(C[20149])))))+Q.D[7]));C[0x46Bf]=B;else B=Q:e(C,B);end;else if not(B>27 and B<0x3e)then else B=Q:A(B,C,c);end;end;end;end;until false;(c)[0X24]=nil;(c)[0X25]=nil;return B;end,Rz=function(Q,Q,B)(Q)[0B10_10]=B;end,V=function(Q,Q,B)B=(Q[329]);return B;end,y=setfenv,C=function(Q,B,C,c)while true do if B==0X58 then(c)[0Xb]=(Q.M.byte);if not(not C[24774])then B=C[24774];else B=Q:L(B,C);end;continue;else if B==87 then(c)[0xc]=(function(t,E,g,w)if not(t>E)then else return;end;w=E-t+0X1;if w>=8 then return g[t],g[t+0x1],g[t+0X2],g[t+0x3],g[t+0X4],g[t+0x5],g[t+0B110],g[t+0x07],c[12](t+0B1000,E,g);else if w>=0x7 then return g[t],g[t+0X1],g[t+0X2],g[t+0B11],g[t+0X4__],g[t+5],g[t+0X6],c[0B1100](t+0X7_,E,g);elseif w>=0X6 then return g[t],g[t+1],g[t+0B10],g[t+0B11],g[t+4],g[t+5],c[0B1100](t+0X6,E,g);else if w>=0x5__ then return g[t],g[t+0X01],g[t+0x2],g[t+0x3_],g[t+0b100],c[0B0_01100](t+0B101,E,g);elseif w>=0X4 then return g[t],g[t+0b1],g[t+2],g[t+0x3],c[0X0C](t+0X4__,E,g);elseif w>=0B11 then return g[t],g[t+1],g[t+2],c[0xc](t+3,E,g);else if w>=0B10 then return g[t],g[t+1],c[0XC](t+0x2,E,g);else return g[t],c[12](t+0x1,E,g);end;end;end;end;end);if not(not C[0X004__16d])then B=C[16749];else B=0X46+(Q.qZ((C[24774]-Q.D[0X7__]>Q.D[0x6]and Q.D[0B1001]or C[24774])+Q.D[0B110],C[32626],C[0x5829]));C[0X416D]=B;end;continue;elseif B==0X4a then B=Q:g(B,c,C);continue;else if B==33 then(c)[0B1110]=Q.M.gsub;if not C[1575]then B=Q:K(B,C);else B=C[1575];end;elseif B==0XC__ then B=Q:G(C,B,c);continue;else if B==123 then B=Q:v(B,c,C);continue;else if B==0X1E then(c)[0x11]=(select);c[0X12]=Q.c;if not(not C[0x1090])then B=Q:P(B,C);else B=0B110010+(Q.zZ((Q.zZ(B+C[19802]-C[0x627]))));C[0X1090]=B;end;continue;else if B==0X65 then(c)[0B10011]=Q._;if not(not C[0x0_2AaF])then B=Q:S(C,B);else(C)[22594]=(0X33+((Q.WZ((Q.D[0X7]<C[0x4_eB5]and Q.D[0B1]or C[0X119C])==C[15601]and Q.D[6]or C[4508],(C[0B1__001011])))+C[22569]));B=(-0X70B8717f+(Q.ZZ((Q.zZ(Q.D[3]==Q.D[0x2]and C[0x60C6]or Q.D[3]))<=Q.D[8]and C[16749]or B,Q.D[0X2],C[15601])));(C)[10927]=(B);end;continue;else if B~=0X0 then else c[0X014]=(nil);break;end;end;end;end;end;end;end;end;c[0b1010_1]=nil;c[0x1__6]=(nil);B=(123);while true do if B==0x7b then c[0B10101]=Q.gZ;if not(not C[0X3ab9])then B=Q:d(C,B);else(C)[0X2_4c4]=-0x2d88_383+(Q.LZ(C[0x119C]-C[0X33e8_]-C[0X119c]+Q.D[0b1],(C[75])));B=(-0X5_D+((Q.EZ(C[6211]))-C[13288]+C[32626]+C[22830]));C[0X3ab_9]=(B);end;continue;elseif B==0X1e then c[0X16]=Q.y;if not C[26963]then(C)[24214]=-4294920631+(Q.QZ((Q.ZZ((Q.EZ(C[0X7f72]))-C[4508])),Q.D[0X1]));B=(89+((Q.zZ(C[22569]))-B-C[9412]<C[0x7f72]and C[15033]or C[1575]));C[0X6953]=(B);else B=C[26963];end;else if B==0X65 then for Q=0,255,0X1 do(c[0X7])[Q]=c[0x5](Q);end;break;end;end;end;c[0X17__]=(function(Q)Q=c[0Xe](Q,'z',"\z !\!!!\u{0021}");return c[0Xe](Q,'.\x2E\x2E.\z.',c[0X15]({},{__index=function(Q,C)local t,E,g,w,P=c[0b1011](C,0X1_,5);local H=((P-0B100001)+(w-0x21)*0x55+(g-0X21)*0X1c39+(E-0b10__00_0_1)*0x95E_Ed+(t-0b100001_)*0X31C84_B1);P=c[0b1__010]('\z>I\52',H);(Q)[C]=(P);return P;end}));end)(c[0X12]([[LPH@idh.25lu6e)_oT38cShk!'pW`5lk=Y!c0]pz!5N235lk.T!_tR<"_)1f1GV5s83m;I1dM=gDK'#oCI&#;1dM142!P',!a.?G#'+-rF(KGZ!_kL;!bjJW!DPia@rc-hFCd`=H9hUN1opZW!!!#7G!J=o:I,%T1opZWzn3K>ABJ`!VA2HRRH8Inh6Sq(0@d3t[!E_VkE+<<mCdA,F1dM.FX8i5#!!!!)5caqcz!'igRATDg0EZ8Eez!!#:cCTIL9zn@q6i5sYNH5ljSD!a7EH!I6s4D)=N^FCAWpAO-At1dM.e5lu9f5lkdf!_>/Lz!!$t'5ll$m!I$g2;D^Z?<ic9$zn392??Sk%MC,A3W6U:`_5lt.F5m2:TE+Kskz!!!##zz5ls_:5lkR`!Hpa090iSu5ljtO!CB'RAi)dT5r:k3Eaa0)ATU3=D*\2;)[-3Az!'pWb5lu*aX8i5#!!!#g5X>TqASbpfF?oq@5lsh=5lu3d5ljG@!Cn(8z!!!##z!!!Qq)[??Cz!'pX(5lt(DX8i5#!!!!U5X>TdDfT]'F?oq)5lk[c#'b)s@;KaG!d$7b!HK+bz!!!!b!G"J#Eb0<7D.Q!66pUm"1dMChDf0]7@V'RG!b*uP!_"q3$tj-nD.RftFCAWpAO->jX8i5#!!'fh5X>E>5ll*o#'4m,Bl7QL!EZ?&zi,:kH#A7UiAn>k'X8i5#!!"]u5T:(2z!!#:dAMc[XF(KH*ASuZW!G+P!Eb02U!H]8\XCs`s!!!!b"Cl+RE^9nMF(f9"FK>HBzE'ZbkDDW<6z!!!!b"'\,u5m_%>Ec6)BBl7L`z!!"]?6$laQF`JTuF^ZD(DK]`7Df0E'DKI"3De3u4DJsV>F*2G@DfTqBCi<`m+E)9CCi<`mF*)G:DJ(LCFD,6+AS,k$AKZ8:FWb+5AKZ,5@:F%a+EVNEF`V+:9QbAaE+gV?+=BiZ87,+f?WBp'5tk9I;^W])@:O=r/fWdiJcGcN!!#:f@UX.b5mD4LD.7's5ljOrI$%%\z)dJ`S]Dqp3!'pa"Bl7HI!H(1u<+ohcA7]4mB-;#)@WGmtGp$gB+ED%5F_Pl-A0>f.+A?odFWbX>@<?+"Ec#kM+Aclc@<6!&DfB9*+CQC6F`;;<Ec`FGBk(piF=oi_D..NrBL)]01`LsVB^>^!!!')#z!)Pp"'B)->z5m2CP@;nL7@W-9+hT'&WzX8i5#!!!!A5TA9/,j#(,!!#:hF*(i4F`ThM=#?uYz!'ifNz!!#5K5mqCJH"gi+A78q`AO->>)dE\J#ljr*!'pg1Dfp)1AO-TDDf^#@Bl7QL"DMacDa=bIBl7KmAS,XoARn)P+>#0L>:">r>p+0!FEMVA+EM+9An>k'-t[U>@ruF'DC@+i/h%o`ATW'8DBL6H-n[,).3N2>A1SjEATVd#FCB9"@VfU(HQZN:-$(89+?^i"/hS8p/0K9^?XIMbA7^!.4WnBKFCo*%Fsnak/hSS%+FP[f+@-6BDfor>EdC"VEcQ)?@<?'H!c^%9*<6'>z5lsG25m:e1@Wc<L!Dl&bE+*6lX8i5#!!!!E5X>N9>=2[^$$0cuEcbZ0Eap&M^]4?6s8W*b$T][^A1K*53XlF%)aL4X!WW3#!3?/#z8O,Rs&depO#mh_,5U@g3.P*2)/hSb//g)8Z+<VdZ/hS\+.PE1p,pklB/d_mk#p:WG+<VdX0.8%k,pjs(5X7R],q(/p0/"t,-n$;b,pOWZ-n$_u.P*,'+<VdL+=o0!-mgPR#mh^s+>52e/gWbJ5X7S"5X6VH+<W9b-9sg]-71&d-71uC5X7S"-6jog/1rP-/hSb//h//45X6_M+<W3[/d_mk+=]#e/g`hK5X7S"5Umm!-m^De+<W-^-71uC5X7R],q(5o/g)8Z+<VdL+<VdL+<W9f.OZMf-n7JI-7U,\.P(o5#pUuD00hcf5X7Ra+=\]d+=nid0.ne/,:+Z`5X7R]-mh2E5X7S"5X7S"5X6PD/1rP-/hS\.-9sg]5X7S"5U[a-,mjr$+<VmO+<s-:5X7Ra00gg+/gDYp0.8A(/2&J(0/"e+/hAY(.R66a5X7S"5X7S"5UAZ\5X7S"5X7RZ/gEVH5X7S"-8$De$4.gt0-DAa5X7S"5X7S"-m_,'+=\]b.OIDG5X6PI-9sg]5VFE0/hA;65X7S"5X6VK5X6YE/0H&d/1`D+/g)8d,sX^\,9SHC#pUQ8/g`hK5X7S"5X7S"5V+<3,sX^\5X6PH+<VdL/1*VI,="L@.Ng>j5X7S"5UJ$7,="LZ5VFHL5U@gD5X6YE0.\Lu/0HSs$6U`M+<VdT5UIg),pklB5UJ-8+=oc&-pU$_5V+$#+<VdL+<Vmo5VFZ85UIU,5X7S"5V+3+,sX^\5X6_?+<VdL.R66a5X6YI,pb/d/da6S+<rNj,="LZ-6jol0-`_I5VF6+5X7R]5X7R_/g)8Z+=nj)5U\670.J(e,sX^F+<VdQ5X7S"5X6V<+<VdL+<W't5UIm//hSb&-8#WJ0/"tD5UJ$)+=JR%5U.g&+<W=&0-Deq-9sg]5U.U@5U@X$-n$B,-7U,k5X7S"5X6YK+<s-:5U.U@5X6YB,sX^\5X7R]/2&D$5VF>h,pb/j5U.C(-9sg],9SX)5X7R\-9sg]-8-to+<W3g-n$_u/0H&f0.&qL5X7S"5X7S"/1Mtp/h\M95U.a*5X7R_,:G/s/hS\%,:Yr3$:#mi-70if-9sg]-7U,\+<W<a5X7S"5X7S"5X7S"5X7S"-9sg@0.8,35X7S"5X7S"5UJ$)+=KK?5X7S"5X7S"5X6tR5X7S"5U.m..LILL/0uSb/g`%j+<Vd[5X7R_/g)8f-pU$_5X6YL-nd5,0-_kf0.&qL5X7S"5X7S"5X7S"5U[`t/1*VI5X7S"5X6YI+=KK?-7UZ6-nbo[,q:-)-m10.5X7R_+=]WA5X7S"0-DA[+<W-[5X7S"5X7R]/hB77+=n`g+>,!+5X7S"5U.C(,:Xud0.\>55X7Ra+<VdV5X6YL.OHVP+>+uo/gEVH5X7S"5V+$#+=\^'5UA$6-9sgC-nHJ`+<W3`,sWb'5X7S"5X7S"5U\67/0H&g5X7S"5X7S"5UJ$)+<VdL+=09<5X6qS$:$'`/gWbJ5X7S"5X6_?+<VdL+<W9Z+<W't5X7S"5X7R_+<VdL+<VdZ.OZSi5X7S"5X7S"5X7S"-7CDf+>,<".R5:&+<W=&5U@O*0+&gE5Umm/-9sg]5X7R]/g)8Z+<VdL+<VdL+<W9i-9sg].P<&55X7S"5X6YI+=nul/1r%f+<W9f.OZVl/gWbJ,9S9t.Nfib5X6V</0bK.-7g8m5X7S"5X6eA+<VdL+<VdL+<VdL+<VdL+<VdZ,="LZ5X7S"5UnB45X7S"5U\0K5X7S"5UIU),q(Ag+<VdL+>,!+,p4``$4.gt0-D`05X7S",9S*O+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL,sWe0/0bK.+<W'\+>,!+5X7Ra+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<Vmo-8$ho$4.gt+>+un+=nj)5X6kC+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL-pT+3/0bK.#p:?8/g)bm5X6eA00hcU+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<Vd[5UJ*7-jg7e#qdkR+<s,t/g)H*-7g\m/0H&X+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<Vd[5X6kQ0+&!l#p:??-m0WW5UA$*/g)Q-5X7S",qgel+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<Vd[5X6kQ.LHIg#mi7<+<Vsq-7g8h5X7S"5X7S"-m0p',qgkn+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL+<VdL,="LF+=IR'#mgn\+<r?Y/g`hK,;()e5X7S"-8$c55X7S"5X7R\/g)Vs/g)8Z+<VdL+<VdL+<VdL+<VdV/hSG"/g`hK/0HSQ#mgnE#s]s_/gWbJ5U@s(/2&+u5X7S"5X7S"5X6kQ,sX^\5X6V</g`hK5Umm$5UJ*9-9s%3.Ng$&5UJ*+.LHIg#mgn\+<W<[+=\^'5X7R\/0H&X.OZW/5X7R]/g)B(5X7S".Nfs$5X6V<-pU$I+=o,f+<W=&5X7Ra+=IR'#mgnE#p;JX/g)bk5X7S"5X6YE/1r%f+<VdL+<VdL+<VdL+<VdL+<VdL/hAJ#,pklB5X7R]/hSOZ#mgnE#mgn\-7CJh+<W9i,sX^\5X7S"5X7S"5X7S"5X7S"5X7S"5X7S"5X7S"5X7R_/g)Pj$4."F#mgnE#p:?A,;1N!+<VdL+<VdZ/hAP)/1`>'/1rP-/g)8Z+<VdL+<VdX0-^f25m1Y7DfcquEZ%sZ!!!!b"*8To5mV1GG%#E"Eb?<lz!!!!b"CcXuAO-Q1B3B4lDfZj4[_C`$!!!!b#S6t9z!#t"cs8W-!s8O#VJ8J*_!!!!b!#m'mLJ%UI!!#:d<&>QZz!!!!b!H:=.@r-()AO-N7DKBB0F?p7MDdd0tFE2)5B0cV^BfJBZ@B9G/!!!"lBg=rh@rHL-FDQ7h%!-!%D.RftFCAWpAK*l@7kXiB!!#:d68TY+N^o01s8W*b"aOfnCh,g9@rH6p@<=d9;]>c<z!!#;@-Z`j@An>k'-Qlo-DJjB7+Cf(nDJ*N'ASu[*Ec5i4ASuT4De:,)Bm+'*+E(_(ARfg$O0;TAz)m3*_\GuU0!'pg2H#R>5AjHTACi3ZnX8i5#!!!!V5X>E`X8i5#!!!!Q5T?6iH*[JN!!!tJEU$s4!!!!<)ZTj<z5m2(:G]Z4^CghC,Ch[cuA7]@eDIm?E!`:d?#B"KhEa`g+5m_XR@:NkX@:O(=#@ChPDId=')t3h-z!#pS>n](V0!!#;$ATDg0EZf(6+D#S6DfQt6@;]UlBl7QL"F"NfF;nu%pp'l"!!#:d8i.Ka3*\HCs8W*<TTjRLz5mV(FDI[d&Df2WVzpl@[+#%qd]FCT!cz!!&ZX5mq1FEcP`/FDPZ/AO-N/F)to5F;mLGz!!#:jDIIBnGA(E,5lu'`)[69Bz!'pf_F`Lo0BL)c6F*1qX!`LqWz!;rHS)o$S(*<6'>!'pj&ATVX(AoFaN!!"\j!,t4i#BFs)DJ=!$X8i6n\<A/q5sYWj@<?0%M6@l!!<<*")iWqP63$uc!#nC/EYJKR!!)KV!<<W1UuMUr]EnQ<4,3ro$"+H\!<30JBYOaZ46Ha5"(44b"31IN)2nXt!$u=I"CO=[%#4sn'PIL@$70Ap"(44b!LF!u)70MH!'@prLCIW*BE6'S-#!;Z?kd8S:Gi([BP8]*^B7j]oEYEs4-'Nj$t)0S$E"AA47<HI$Xaj2#QOidV[)r(?ot7gT*\m>BE4Y7-"tU-?oq`Y#[eOW#64`ck5ptV?ost_V[QrpVZr1h?lA#-!!!^H!)GG<#\[ltBJ3a-BE7K*-"tm5?l9(I!'@@d`slE<`sh,@?oth#Nt5V4BE1gbcO4E"-"rVG?ot7fY6nZ!rr\l'?p!ffcNmnre,o[N-"tU/?kd8Sh[LlF='u_U!)GH'$>=)j_up&?4!1p=?kd8SNr^P?hZ[CLQNZa]?p"AqQO@1_NsXtW?l>aA!!#*!h[X$UhZN$M?os,Fmg3A>]E8-644aMR$",j8"m6+u44aYf$t(5l!&5d5k6#*RQNE3R?kd8S[fn'kcN.E8rs.Eh?l?f^!!"jc)SdAt&Nd0+`t)Q>[g1Lh?kd8S:GgB(BP89Z!rr<_k6C)Y?ot7mLCdiThZpV$?kd8SQNJOI`rocaBE4Y--"r&;?os\a`sQ2gBE3em-"u`P?l>+/!!!^H!1s<=B_MR9'PIL0#:4'8!alo,!WW3^mfBm$?kd8S:Ggr7BP8]*pB4kM!8dug43n)&"CO;=pBP(fLBE$6)=de.!#0)HY6lRhf)oDBV[2/j?kd8S:GgB)BP8]*cOXCtBE6ou-"s1W?s2Xp?slD'?iV#D!!#Cu!*BO-?iV&O!!#*i!J_%j4/W7C!FS"h!fmat'PIKE&1)#a$"+XX!WW3HB`A9E3tJLq?oth,^C"?_BE5LP-"u0=?kd8SY6Pq+!!"<Ymg<Ga^BJ7X40J^P&7?2c!65<jBV,N;49#JF!al^U!5AdWOok[a'PIJZ-"r>A?os,E^B@q+pC4#-?l>C9!!#*)rsN3r5JI\94.cQ2%:C(M!rr<=RfWQi47<6K%:D8Y"g8AC4805g%q%KF"6U2&4,4$L#[e?[!3ZSQBV,H94%HI^?lAM<!!#*A#G2N748/r_#@KX&%*&ic)57-3!'@pu[gld[BE3es-"rnT?oth%rrc^kk5h1V?l<\Z!!<*""Tnc(i<:)%!!$I.#QPVGmgfsc!!iQ1!!!!ti!c7nfGao1`<"cq#loe@"W9].!!",A3&:Og!+HKn!!!9)2uk?,5UQOc!!iQ)!"$FOYQj#%3Y28k@K7MN!"],Y+oj:s2?4R:@L+Xf)%$?D!>kn=ro""u)uosN!!iR!!!iQ1!!!!:$31&]O;.0jfGOr\h#R\-jT1&9o`;#m$im`q"W<7$!!!!a!*CTK8,tsV&9JfN!WW40#T*OW&@Vcb@MgKn!!iQY)0>iY-NH[;@L,L)!!iR$)%$?D@PBbA0dmk=@Q52))70GF!!iQ)!+H4)!!!Q1:]MmD==4)>!#[Qm!%]Mu!%.a`!+I&f!#?-L"!D&$-ia5Q!&,:2!!$I68,rjt"Af'u0E>3&!([)-9E5%q0Rs;Y$5O2.##G::!*CTK8-!*)8,rkO!`/js+95Lk!([)-ErZ2L#Y4q"Nri,X!&ss\),^G7)4CR+!"f2B!+GpF!!!9)+=n?0!($Z&OoZFO!!!!)!$E$gk6<=m(cW@A#Y4q5_Z9`;)(GUd#S@dh.30QX%93DQkQMjJ#ljr0Y6L?s!%.c&"98Gk!s",[!%7i/">o!@#ab`B!/LaX!:U'jL]d_Q!s"Dc2"q(XQinc:L]d\Xn,iZH"<$8K!!"k5"phF9!2p##\-)eV!5J^n!4W.3!2p##\-*\F1&q;%!13lh!:U'jQimEA!s"ts1tMm:W!"IJQimC,Ua,p?#4DrX"9;p3!71j"a92JC"iphf"TJrL]Fb,D!2p##YQOs!!<BV41B=W^!#b\A!!#+4%@7=`"?X@)2s:B+^CZ_:kQEuV$^V+^"<#\i!!"kU"UJcs?t`Y!rri[91ku/=BJNt/=>Yd9#[gOi?sjl%'EA+\!.Y1P!:U'jJ-5lA!<@oY1oCB\O9?p2J-5iPn,iZH"9?4=!0@=?VZd?n"=F2*"98Gk!s",[)4V`J!#?Ed%G1e$lkKL#"iphf"J6,-mfUo>!&!mm!5J^Q(oIMh"<#>_!!!#W!<DTl!:U$ip]M-&"98E2!.Y4Q>la?s`%EhGYQOq+W!!+)"9A2u!4W.f!3cS+)<<1G!)!:l!!_lo^]XWo0*oW%2"q+Ycib+$`s10!/C4M"!#?F7"kWr_cihu(cic2?"UN``;E3;3fE=%g!smff)4VQE!&X-I#WOZ%#7*Rm3']_cQNfE?);Gr,!!)3a!71j6!!(@K)2'C<!"ZjJ!!!3>a92Jj!4W.3)9aN0!)!:l!&WR;#hT8f!$Kns1uAKCfE<)A)uot3!!!".35>Xs&&8;J!!=@R"98N0Qid=\a9;5G`rcOL"OI8O)8la[!!)Kj!2'GpciO3G">h2+YQPj!)#sX:0EAlk!%7ig">kl9#g`\lZl]8J0$G@:^]XZ,!s"Dc!,)A"">lGH#bV;J!0@<`):U&7!&W"*#ab`B!/LaX!:U'jL]eU>(]XP/!!!!Ba92LR!=8bQ"99<m'EA+sa92M&!u^/K!!#=ca9:f1)2o@3!!)Kj!/LaXL]RR<">n.&#ab`4N#M`s4n&Tp"3:T_PTTr+1q*JkTEHVBO9>Oi!0@<`46Hd6"crjK`s/FEO9@Ys#PSC`"9@on!13lh^]=G.">l/C#cIkDRK3Bg)3bX3!+Hel"99js"OI8O-NLpb!#aQ;!!!nL*<6(K.,Y4.5QCfB"<!.0!!"eT^]XW;W!!+9"9=el!6>9\]EA37!9aIan,tuV!:U+/A,lTkT+%%kkQF!I%l`\T40JsW#Nu:PcOH3GkQEu&%[RFa"?Y3AQNu^W)8lj^!#_RK!!"jJ"pc>.hZO352"q%W0H%G*!!#=chuq7;)>"+5!!(pZ!.Y4Qp]LSQ"Y>0-!!#p\"FpZ+"[7G?!8J>-ZkWQ@@PH^C!'gMahujqY+TML!rrrbU">mjq#hT8:cOU<>"<!.C!!"AHp]CKrn,i[c!rsGDJ-6a['*&"4TE5,7">^%n"98G#"9?4?!4W(1a94:!^]XW;W!!+9"9=5\!6>9\o)\ml!2p##YQOqK!4W.f!3cS+!2p##YQPiF*rl9g!0@<`!:U'jO9>Q^!<AJi)6=,E!!)cs!3cT'!5J^;!71fJa92LY"9?dO)>kTW!!)Kj!13lhJ-#_D">m:`#cIkR!13lh!:U'jQimDN!W\kr1_0kj"=F2:"99=P)uosC^B`Bo!!_lohuj$4]G^ds"A8^p!+2H*a97h7)8lm_!&FVj"98G#"9?4?!71cIa93BV)uos=BE5gN1uAKCa93jj\-)dLoF:j$!9aIan,tuV!:U+/X9JY)63,X@j:W?C)?9agYQOq+!4W+2\-)f9"9?4?)>XL:!!&r#!5J^;fE2,p">^%n"98G#"9?4?!0@6^a94:!^]XWToE5-o63,pHr"0gi"onX$O9'k5J-%RZ!XOS`1p6qA!K[@>[g*2+!Z?qB!!!!i!0@=?pAkPe"=F2*"98Gk!s",[!)NZW">m"Y#ab`B!/LaX!:U'jL]d]c!0@=$N">sh0?=:B%e'T$BE7f1!6>9CJ-?hG)?9a\TEG7/+fGMDT`G.l"9>Y/!:U$i\-*#&%);uG-NL@R!!&r#!3cS+L]RRd"9tb3^]XWb!3cS+)=de.!!)3a!:U+V!!)Kk)8$@X!#_O6!!!#/!s%6^1g^OP"9A2t!:U+k(t\ud"?$ekn,s-W"98E>N"Z0k!:U'jTEG7n!W]/%2"(JOYQPi>"TSN,mfUo>!&!UB!5J_832ckV!AqOp#d=>-33WFf!?(eO!!!"L!s$+>@Mm/h!&FVj"99=h'EA+K)!;(L"BWqQa99Qe"iphf"Kr@@mfUo>!%rpD!5J^q&-1&[$bulF!!'M2!5J^Ak68p0!#aJs!!$C,(uPMs^]XYi"B,<Q"98G#"9>Y/!-eLR">^%^"99<S!!"18!s"Ga+fGJCf`<q%"UM=7)8%!j!!&r#!5J^;Qi[9/">^%n"98G#"9?4?)1r4q!'BWZQNu^W4,4?5#Nu:Pf*I]JkQEuV&=3Xc"<!@(!!#=ccihN!)7g.T!%.c."98Gk!s"Dc!8%;PQin:Y#ljr*W!!+)"99hM\-+SfYQOqDN"c6l$cj:V(D%,@"eYqT#VuIr"98Y0"NU]G#-S0V"98`.kQCl'e,o[N1a`R%"=F22"98Gk!s"Dc!3cJ(Qio7\"ULb()63c<!%dmJ!!!#g"9<rU!8%DSL]nYQ!!"jB!XNI;3+ut^V[!KH;E/W71sZ70GSu/D!!"R#"TSN&n,r`I"T[`h!0@@8L]mbY!4W+2O9GXZ"9=em!.Y4QTEQ\CO9GUa\,u_m"W9].!%.c>"98Gk!s"ts!4W(1W!"!F&HDeC!!iQ]f)u?j#lkeB)3P@-!!%NQ!13oiL]mdO"Xa;3"TSP4!s"Dd!/LdYQj!Kb"9>(u-NK53!#bYA!!#48"9?RF)>XF8!%!F)Y6==t1oCK?"Gd4-L]ssbp]NGJ"m?)F"XSs.Y69@Z!$D8t"T\#p!0@?acia?9"W=ZU!!"sn"G-s\)>"::!!)3a!:U+V!!)Kk)57?9!'C2dQNu^W4,462#Nu:Pf+'b'"?VYS`rYB,480#I#Nu:._u]o=+m8t-5r>2=#k.mP<s\R&+b0XpYlQ#(!s%9\1qs5#O97>s"pgRu)7p(Q!&USU#Z+DY:f%Gu=9(15!si9P\cMj3;NLph!k8:ghZX;$!WXVKa9"3-!sm6T2!4oGfE,O_!6>3u*sg3p;TJpd!mgudbR=IO);>T#!&V.n#hT8'huj%J!A`:1huqC0!8mkXfE;2A!s%6^%05Sp!*oTW"LJa@^]FMG">^%^"98G#"9>Y/!0@9_\-+SfYQOqDqZ[$#)W2%F+34X*n-%AEfF0@Y'7^:3!.Y.7!\c^>%$q4_"?YcQ2s:B+T*gnikQF!!$^V+^"?VYR`rYB,):Ail!!&Yo!.Y50pBCnZ"T\;u!0@?ap]LSa"Y>`=!!$L/!.Y4jj9Yed!2p##\-)f9!<Bn<1B=of!!&r#!4W.3fDtuf"<#,i!!"kU!XRum@fQM]"ChE3a937qk6938=3q)k"NU]`M[KLb+n,U73<8OO!;HZsa92Kn"W@1B!!!"l!W]/%1ku,<YQQ<RTEG64]*nZ>./3pq"TUZG#(QlQ',eXp!!!o/"98EY^B"Ur"=F3E!rt1X!=8H&)*@m!-NKeB!!)Kj!2'GphuWnW">^%N"98FX"9>Y/+h.XT8K$4m!!!#g!s!iS!"]-d">lGJ#`o0,q>pWs!8mkXO9@E?!sk7s-NJr*!#^G'!!"AHTEG5pn,iZ`"9@'U!2p#W57"Ir)5@34!!]V0J->ojPQ:aa()Xdqa93Bd#QOi]LBImM"=F2*"9::1!=4Ja;NLp8"Gd0uap.nH!0@9_O9@DL"pgS!-NJr*!#^_"!!"k="m?*Y">n.'kQLY`1tMur"FpY4QNcRUL]n[N#QOiJhuj#l)>ajC!*mSJJ-F!s6-oc'"4./icifjM^C(pk"onW[VZmFR!E,![ciMJo1q*JkfE"l0fE'V*1sZ:1huO_>"98F0!!q3[!&+E*"9@?]!8mt[8-%iV1m\XWn,rs9$hsi)1j94U"Z1E/L]ne!kQE:jV[*Rt">o!?#l"N\-lCS>)9NHi!%.c&"98Gk!s",[!;HTqO9@D4!=5%q);GGs!%.c>"98Gk!s"ts!13lhW!"rl"UM=8-NKeB!#^@n!!!#o!<CIL!6>9CfE<bP"98EYpBCoU";sl5!)be$GThS<!6G6urs&gc!E(n5!Jgb5cNXZ:!=8an!<=tF#7-t'1a`R-!?$e.!!"_*"OI:Y#T;V*!!"V/"P<k0"@<+@"Iff;dK9IL!:U'jQimE9!<Abq1oCN`W!"IJQimC,q@*E)2o#RE&c`g!$NL0"!!!!'mfU?.!&X][#fm-*mg9?I";Vj;"kWqq49,@/!/LdY!$D8t"T\<#!0@@%PRINl2Ad:H"?sU(!9+/"U^$l"()YX6humNi!71ia)#"3d"C0:VfEBP(()WqPfE<(F%0-A.p]1BY"9@?_!:U+BkQCkc)9`Kh!$UP,!+@_9!snAs1ku5?p]34T!XO;X)8Zpb!($[9"mcR6KEV>U!:U'jL]d_!!<A2a2"(GNQinc:L]d\Xn,iZH"9>Y.!0@=$$31&+\,u`H">o9E#fm,Kp]1BA"C`5#"99=6'EA+i57#mC;TJpl!n[Q2VZ@(]!Z@I;!!"t)"M,0F)3P7*!#_40!!#Xl!!!5l"2G$>1m\4Ka93B<$ig8-0E@1;2!4lFQinc:L]d\Xn,iZH"9A2t!0@=$nco-p@NaS3!'gMahujp^"TSN?Z4I!91lhbFYQQ<RTEG5pn,iZ`"9=5\!2p#Wf)Z/]"<"6E!!!"t"9>Y/!;HQp\-+SfYQOq+W!!+)"9@?\!4W.LZ31.-1lh_EQimEY!s"ts!13ffW!!=V#-\41-NKeB!!)Kj!2'H4P7.Ek1B>2n!!&r#!5J^;huWo"";uh,!!"jr":2L<1lheG^]@?C!Pe`O!Ar+'#fm#aRgB&p-NJr*!!)Kj!/LaX5QHlK1lhkIQinc:L]d\Xn,iZH"<$J9!!"SF"98EWn-&Lh(_cBAcN;/j61>$/#Ohj6nd#3q!"].?">^%^"98G#"9>Y/!:U!h\-+SfYQOq+W!!+)"<"6O!!!nk%0-A.0EBH&@L1Th!&bB*cib6)"98E%W!!+)"9:[e\-+SfYQOq+W!!+)"9:sm\-*[C!!"sn"S)p#)8ZRX!!"\Q^]\*Ha92K$&/`1c)1qqi!%Iu<%+k\#MZj(\)8ZXZ!&FVZ"98G#"9>Y/!)N[*"<$8&!!!5l"2G$>#3Q02"98Yp"4./N)8ZUY!&FVr"98EE!6>9C^]XYa">o!?#hT8-!6>9C);5`(!&q[rZNU=HMZs.]()ZcLkQEHp"98EQfE;0S()WqPhujpU$31&DZOQs8!4W+2\-)f9"9?4?&&8;J!!\2aa92Jj!4W.3);5Z&!&FVb"9::9"ph^A!2p##^]XYQ!<C1D1B>2n!#bVD!!!#g!s"Dc!,qq*">m"]#bV;J!0@<`!:U'jO9>Q.!13mGcN=HG"=F22"98Gk!s"Dc!/LXUQio8G#7-t*)6s\O!$T\k!-'jI"UN`_;Rcb["5!]!hu`uD!=8bi!rsM6!rsbMn,i[c!s"tp!.Y1VLBiV<!#_dF!!!nj"98E%0EC#6@M%`+!&bB*hul@H^]a3C)9NQl!#?F7"ipfaiWB/\1B=W^!!&r#!3cS+?i[\>1B=W^!!&r#!3cS+DudBN1B=W^!#ac1!!"JKP83Qi);5Q#!!(@K!13p;!/LdY!$D8t"TX&V!0@?acia?9"Xa;+"TTF8"TSN&VuZn6">^%f"98G#"9>q7)3PL1!$SiS!)XoT!s!Tia9)D[);>2m!!)Kj!/LaXn,`TO"9umOQimC:!/LaX):Acj!&V.f#k.sNn-%qXaqP_N$NL0.fEBP(ciaR9$J5I]@fQMM";VjC$d]#UcihDma94g0a98dS)4Ld0!)emZQi`WV1ku,<TE8#Q!MBLe!]9?I#cIf&O9)9]Vuef:":2L=)9Wlt!"(.Y+YgA*75[(gh#S)foATokj9,G_5!T+4"rX3@!!$L/!"`TN(]XOA!$E0W!WW3`G`W:%#@\fH!'gMa8/]VT!!$IN8,tmT!(\!G"98E%5QH<8-NJ)c@RtG<!'gO/!&+D'!?$Op!!!!)!%8Tg7kch<(a)!b!9=.uj9#A^@N[?)5QCd<)<:o#!!!Q1BE/kLE$kWn!'t"r"@,7dY66Og88nPH_uTi<@N[?)5QCd<)0>iY@N\JI5QCd\)&rVV@N\2A5QCdT)%$?D5u=`f(dV9-"?9j]?iV(>!<<+/88nP/=9*RG?iY]X):SZe!'Ve2S-'YO!<<*8#Y-:Q!!!iH(]XPF(a&erU&b5o!#P]\!&st/!@Ikd!+JK<!!"tYGStN%!!!9):dJ4P"!C2(""7P8+94q85QCdn5Y(kT#QR[:#Y.u??iV?)+@lJr&-0'=)5I95!#\`9!%.bc!+JK<!!$C,GQ;CWJ,q"tDu]l/!,tj:Du^cE!WW3a2uj:'aoVPC&HE(:@K6r>!!iQA('mDQ)&`JT!)NZ?!*B5O!@Ikd!#^@j!!$IN8,tmT!([uL!!#;UY65D#0EC)6)6s;D!#\*'!#>jt"u'L72uipa!'ih@mfO\(mfOt7)$Bp>*<8&A@PC%I@Q6mY)2eRs!'V5"lN%l,!!"AHDua?<Du]l/!-eK?!.Y(t!,qpI88nPHo)Sgk!!3.ZiWU2f!!"c&#QP`i!!!l>!!!lE!!"DI(]Xd/"!@Rr;udI3Qj']"J--r#!3#ua!!!9^&-)\M!!!!'Nsc3n;?-t&#lk52#4DX*!#[6d!&kGr!#Z[T!!/>c!s!r4"W9].!!%NcO;*3H@K6Z6"r@gN1B7[\@K6Z6#)<Hq!&FT\!!iQ)!#ZCL!!:[O[/gI3L#N7R/-#YU!!!!8i#()[W"*8B(]Zf$!#QR\!!!T2&--/>(]XOA!$D7Q!%;=W!#S$&(^_-!!!!'@)%$APiWU3q!WW4!!&ssMQObK(,<.Zt!Xq%B3"!\3+@'0K5X5`;3'^CB2uipi!&+WG%6+=lLC-9H*<7K1@L+Xf!"],i#6+up!+Q!/0H%e1!!!5l""4-RY65[B)%loL)+4H)&=<pR'7^eu&h*Jb)2&"j!!b2;Y6539"?8@Y$31&i2uj:'.f]PMCETe`),pS9%hJ^@#4DX2!+H3V!!!Q1-lGta!+Gp6!"T>8!+Gp>!#\E0!#ZIN!!b2;Y67c(2ujFJ+Kko7!'$/C)+4H)#4DXJ!!\Jg2ujs!+<VO)!!!6H+Q!3)+:'*!#UfZj8cShr0KAM'$EjRl3#U]V!!"5t0^f*(!&-)-\cF4_"<"3?!!!$O"9<u3"W7^K!$g,#i!t8R)$Bp>&HE(:(C1QP<<*RA(D%,X;ZI@/!iZ2("os87"W7^K!#_.6O:SPs)$Bp>&HE(:5nNJe#\!cN!!!Q1+;P6<!@VFX!#SW7(]XfW!Smb[I8Ljo"ostK"W9].!&5T-!!iQ)!#?.'"rLel+92BI!%9B@!!"AH&-*S)!!!m9!!!cGk6)W2(a&eY#QQ7jA,lU85_'[_@OMcf@PAW!!!iQI((f@--lE?l!"f2:!+Gp>!!!9)(c).'!+H3F!#\Z7!%]5m!%.aX!+H3F!#Z[T!!:OK[/gI3LuJRU,QIfE&-++g!!!j&!#SrY9E5&1"98E6!"]->!#P\9#QPtb$31&=ckb7RYSCUQ(]Zf$!#QR^!!!l]!!!9)!!!-B'd4G-!;YUX)4Up3!"XS\!!$I.L]IK6#QTY]-3/8j12qId)8la[!($[1N!:0L"onWUPQLmk)2nUs!"TV@!+GpF!&b)_(f124#WIhVn/9R^#4DXZ!%u1m!&.jnGQ88!!!!n4"TSO3!+5db#QS68:]LK)#Zq'EliI.e)4Ud/!&AM<-t30q!"X#K!+HLa!"X;S!#[ft!!]V0:]L^7#?Us1mfQqt0%:%):gsE4!"WH;!+GqA!&b)_BEVE;!&@AQ-lJ6M!!$I6GQ;1aJ,oW\J,oWM)>jR:!)!:l!#Yn>!!rWR!!]V00E;<l#<2]$Mus%[9)nql)3b1&!&b)_?j':+!+H49!#`BL!!"q`>6#Ph!<<+/#Z(M1!*B43=9&==WW<)"@L,d1@K9L1%p/f3@K9d9)1)>`@K9d9%q#A;@K:'A2@':r"BYX(1/M($)>jO9!)!:l!+H3>!+HKN!#\r?!)!:l!!_lo0E>P^2ujIK!!!mg!<<+/!,qoKDu]kU9E5&O0T#o3)<1bu!&b)_J,odl!!#Q7#QS<FJ,oWf$31&iGQ?Fu),^G7@M!ba%sS'S;CHd7))D6m#4DXZ!%t&J!&-0IGUR#<Dua>YGQ88!!!$I.J,oWfRfNKh@M"=r!&b)_L]IX'!!!nj!<<*;OoYO_#4DX"!+Gp>!"TV@!!_lo(]YFG!!$I>Du^Df!!#=cE6A8"ZN:+,2_a7o!#b)(!!"rS3rg/(!rr<$#lpUW"W;[f!!",A-rU*o!#[m!!'LV&![o!9g]=S])/K9Q4UAe(-p8-V!\c;^.#\0E)uosX#g<=Q";sl5!"l.AJ.Jjd>Tak+)-d.A&HE@B#4DX2!!]V0+939P!!$7H(a']$!!!rLFKYfb3WK-[&-)tT#R[a<)'T%\="">6$GQX%#Zi\k3"!D%3"Q<3(r$+i)?9b=-jVL6^B-(p#8e;m!Z>JJ!"`oW#T7sh!!@?I9a:ZdiWTno&--/>(]XOA!$E.!!!!m1!!#=c(k_o-)ZTjh(]XP&!#Q+^U]CGq#(IHi('spD+?0o<+;nDa!#>jt"rJUB(_@Ggrrj6<!#P]F!#P\9&-*h((]XOR.KBGQIi&/a!#P]*QkHnMQlT0<&/Z/ghZb2_&-sBY(]Y[W!$D7W#i>h',Z5Hb)1)>`"IoMsV#n%*#QThC"W;+V!'\aGcj$-N@2Jte('re%-m'9S!+HKf!!",A0J`\W!#ZaV!+Hcf!'gMa+:%rI!)a(6-rU*o!#Yn>!"f2B!&Uk^#T-GV&/[_6(ePYY!!!9jh#WW>f`@?>`<"ou"UP0liWU3i!<<*d!#Q+^$ig85!!!!B(]_AQ@Mg3f!!iQQ!#P\i+ojS&2?4R:@ONo1!$D8$1B9*/@PBJ9!%7h,(-$4t-NGh#'`\4N)&`JT4P16r(!ma7"98E_#QOj6!#P\9#QPtu(]XOR$31&+$NQFN"W=BB!!!i9!!!]=!3ZVapBq64'G(8J#8nce!!iQ)!!#Oi:d>!\:`4?T!&XET&.egQ!$DK4$7GlYh[(t:@fQKO+Xd>I!?j,snGsdm!7:fj5QFq)"98EF8-"2A)&*&N)%$?D?,.G9%G2Nu8,uHs:]LJ^!)PEg3WK-]FgV5Q!/9D9),pS9@L*MF5QCcq)+4H)'<iM@"c*g(!!iR6!"],1#QP\m&-)\s!"]h^$31&D.KBGS!!!!&3<]j\M#n1ff&?iN_u]o=#4DXR!$)%^+AX+&Y67/l+FG'6!<<*9&.egZZiU4-)+4H);@#6I5tLGH3)U#Q8/[Wo!!$I.=9&=4!+5e'!,*7G!rr<oz0E;Y%e,]OL@MgKn!"],a#/:4!!+Q!/-ibXq&/h8E!!".F#T/L')70DE!#Yn>!+GpV!!!Q10F#8n2uj/t!^H`+!%8s-$ig8\\-9YNL`R<;T*$b\36qXS5rdI$3#T()!!!lf!!!T2#QQ^M!sfGp^B+ZX!NZ>>^C1u8!!!54![%Ik#UfZW[fS5`0!kZ[+9<u0QOXnO!WW3<1]RM28.\m'+Ac0<5Zh,(#i>ho1.YeT)=.A(!+GpN!!!Q1-jK,B0E;st!!#;]^B-Am#Z+>q5YtQ#ErZ25!!!!)!!!"/!!$+O-s0SO&6N%@0N^"B=O.$s6!2_D=;c2\!&llP!#\*'!'N<^""4A_!]U0.&3p45,QIfFdK(3"%iL!$!!#"Z&.f_s!WW3)mfQ)\/n4l@2]t]m)7onL!'OH)""5%>!<<*#9+\90)8ZFT!!WW7%0[4S"TXtM"W@4=!!$I.&--/F(]XcT![%Io(]XPF(a&f+!"]->!"]->#T*OG[fRZP//S?e@NZcn)0>iY//S?e@ON?!-NF\X+oi/S*Y8;O(]XO9@K6r>@L*eN#4DX:!%\re!+HK^!%.aX!#Z+D!*,ZpW"S"o-NF\X@K6r>@L*eN#4D^<!#]MO!#^+`!!+YS!<;!])%6KF#\_irYR_TS!!!T2#QPYH&-,]1&.hb?&-)e9&JYTPS`0ej1]RL\-n(\n@Lt3n!#P\q#6+up!+Q!/0Gt9!!#_:-!!!6X0WtXb-nm&Y&24)%X8r;$@fQK_>UV9S;ZJ3G#;@jP"'d6.-t3`A!!!9)3!S7H5QDZp!!#6N$a:K;*b#[/!!",A0F"um2umFg!%8]l!!$I.#QS<>&-)q'!uM"Bmfag62BXCR)-[(@!"],i#6,,t!+Q!/0H#0:!!1IJ"os87"W9E&!"f2B!+GpF!!!9)+92rQ-t<5W(`+#+!)ik7!#Z+D!)AUskT8@c!^X3p"9=5:"W9E&!($Ys6l@f]!"f2:!+Gp>!!!9)(b?3u!#Z+D!#Z[T!#Z1F!!iQ)!+H3F!'gMa&/c\m!%,K$i#I7e!BC_lU#H4nPQCgb4V4e#:fgI)=:258=BGf)B[6ng=E)Rk#>fZc!uYnT!)!:l!!!Q1+B&7_!!!9)-jK,B0E;=7!]U0<+93N2!#P\?mfO[4-l=?4#4DXJ!%r'f+;n\i!*jJfE!L?,Y6A0UBQu[bhZ49+1B7C[&4hin4\4H2&/c_n!)aXn5V#)2&3Qj$&.0::!!"r#.f^GR!!!T2#QP($&.egJ!#P]F!$D7Z=o\OsJ/ciOn.#F(!1VsO)2&"j!#`-E!!!GC#N-GT#mRR9-id0G-icO]mfOs_-n)h3&h"kF)(Yaf8ac`m+<r!O^B.X_+=J+l!<<*;6i[3M+R]C\="#1>;ZJ3G&HEXJ63%ip)%$?D4t$CT)&`JT#4DXB!#[!]!(lV]&0N2?+MRsr+<Uq]mfOCT8ac`m0NTqV-lFK7!"p[c-q5U--pdn^EuA]m!!2HZ^];V*b!-U>,Y0<mi'4%&20:RtdQbA:,@@TSk<H*QRsNJldm&ZCD:YQm\j%DtoP$C0(g08:<g,SOE4+ODH1!ONB\D,">qju0+Ed8jA=JH*/oXT49n7`qKWG.Rz9Y`ps/BULK)or!Ys8W-!s/Z2#z5JX?#z!#WMQz!.[\W5lq^d5m'o58O3WJ.$*+BXsWQU"9/?#s8W-!X8i5#z!#r]Ps8W-!s8P@krg4d#LfDN-5sYV3I)`5fz!(t&.z!!#-s5n-K@*<c[ONi\m*s7GJ?#tm8qW_7J770K[lz!%bpez5f)&;X8i5#!!!!K^oRM9z3ku],U]:Aos8W*b#n(MuADIJ\PPM9[z!:[b)z!.3HcX8i5#!!!!5^`,e,s8W-!s8P@hTrFt/gQ4]-RThgPXV\J,lTkc8f)j9lh<O8*X8i5#!!!!V^d/.KIB0JVX8i5#!!!!l^`.V"s8W-!s8O%-rr<#us8W,Lmf<D)!3tMe)8$%O!%@n%!'^G`5XPMO86T]1!bVOIYQMW@6"m.sBI.=>85<i"+$os@9GsW,!!#Nf%A4cp)(>Q9!<>=a!0@4CT)pZr!BW5!O9&If!I3N5!g!f2$fD:.PQCgb5%jpY)>jL8!!R%Lk5dk^f)]P2BI>JqItn%ikQ-bN-ib+n!!!l^!!"/J!#Z"0!>#8%!<Dls!#\0)!'^G`O9$d1J,oX3[fN*%O9%GP!B5N04,3it!g!FbYQ9"$$Ner^Qj^tG)4LX,!!]>&BE/p=!<<*e!!&Ae.0+l!!'^G`O9%ErhZ86.4"mc<QiT8ZcN0+.=KhgNfF%cU#G;3]%iG]S!#ZaV!#]5G!#AXL!#aJk!!!mX!!!lmz!;k^Y)%6KF$BQ"l(T7]Iz!s&;Y"W89[!$MUJ&Q8Z8!+Ug!L^'La)%$?D!!<4UiWU2.!!!hn$@iph(]XO9)&*&N#QOi))$Bp>+UA&S%gW.8<pp%p$lLMp!*]^/rrE=b!>#5e!!iQB+ohTG]],0B1_01));return B;end,R=bit32.bor,Lz=function(Q,Q,B,C,c)Q[C]=B[26][c];end,gZ=setmetatable,fz=function(Q,Q,B,C,c)C=B[0X18](Q);c=28;return C,c;end,j=function(Q,B)B[5]=Q.oZ;B[0B110]=Q.F;end,J=function(Q)local B,C,c,t={};t,c=Q:z(B,t,c);t=Q:W(t,B,c);t=Q:E(t,c,B);t=Q:q(B,t);t=Q:C(t,c,B);t=Q:T(t,c,B);t=Q:X(t,c,B);Q:Jz(B);local E,g,w;g,E,w,t=Q:yZ(E,c,B,t,g,w);local P;P,t=Q:sZ(P,t,B);while true do if t>0x18 and t<0B1110110_ then B[0X4][6]=Q.QZ;if not(not c[0X1773])then t=Q:fZ(c,t);else c[0x7636]=-0X24_D__F2A53__+(((Q.EZ(c[18111]))+c[0X119C]>Q.D[0B111]and Q.D[0X2]or Q.D[0x4])+c[18111]);(c)[0X781d]=(0B101_10111+((Q.WZ((Q.HZ(Q.D[0B111]-c[4198])),(c[0X73__5B])))-c[0X26CF]));t=-12+(c[9490]-c[0X24C4]+c[0X251_2]-c[11225]+c[0X10fe]);c[0x1773]=t;end;elseif t<0B1011101 then(B[0X4])[14]=Q.k;break;else if t>0x005D then P=function(...)return(...)[...];end;if not c[0X65E2]then(c)[11225]=-1691718670+(c[9352]+Q.D[0B1001]+c[0X238]-Q.D[0X2]-c[0X1066]);(c)[0x2364]=-3582854285+(Q.ZZ((Q.ZZ(Q.D[0B01001]))+c[24021]-c[0X3_c3c],c[0X10__fe],c[0x5Dd__5]));t=(-0X1e+(Q.LZ((Q.HZ(c[9978]+c[0B01001011]))>=c[17268]and c[15601]or c[0X119C],(c[18111]))));(c)[26082]=t;else t=(c[0x65E2]);end;continue;end;end;end;t=0X9;while true do if not(t<=0B1001)then w,C,t=Q:UZ(c,t,B,P,w,g,E);if C==0X8E0b then continue;else if not(C)then else return Q.H(C);end;end;else(B[0X4])[0X0C_]=Q.o.lrotate;if not(not c[0X1aD8])then t=c[0x001ad8];else t=(3582854317+((c[0X2364]-c[0X119c]~=c[0x781D]and c[9935]or c[4350])+c[31950]-Q.D[9]));(c)[0X1Ad8]=t;end;end;end;end,iZ=function(Q,Q,B)Q=B[0X6A6b];return Q;end,Tz=function(Q,B,C,c,t,E,g,w,P)if w==0X7 then if t[0X14]then Q:Sz(t,P,C,g);else Q:dz(C,t,g,c);end;elseif w==0X2 then Q:Cz(B,C,g);else if w==4 then Q:Bz(C,B,g);elseif w==0x3 then B[g]=g-C;else if w==1 then local B;for w=0X35,0B1100011,0X1__7__ do B=Q:Oz(c,B,C,g,E,w,t);end;end;end;end;end,Az=function(Q,B,C,c)c=114;if C==B[0X027]then else Q:Iz(B);end;return c;end,u=function(Q,B,C)B[10464]=0X4_1+(Q.HZ((Q.EZ((Q.EZ(B[0X402A]))))~=Q.D[0X1]and B[15601]or B[0X5829]));C=-0b1111__10+((Q.qZ((Q.QZ(C,B[0X4_fD]))-B[0X04B]))==B[10927]and Q.D[3]or B[0X4374_]);(B)[0X0445]=(C);return C;end,Dz=function(Q,Q,B,C)if C==0X22__ then Q=B[34]();C=(0b11001);elseif C==25 then C=(0x2_4);B[0B10]=(B[2]+Q);else if C~=36 then else return Q,{B[18](B[0B10__111],B[2]-Q,B[2]-0B1__)},C;end;end;return Q,nil,C;end,Hz=function(Q,B,C,c,t,E)c=E[0X23]();t=(nil);C=nil;B=0X73;while true do if B<115 then C=Q:kz(C,E);break;else B=54;t=E[0X23]();end;end;return C,B,t,c;end,I=function(Q,B)local C,c=B[0X13]('<\1058',B[0b10111],B[0X2]);local t=0x16;repeat if t~=0X7D then(B)[2]=(c);t=0x7_d;else return{Q:a(C)};end;until false;return nil;end,wz=function(Q,B,C,c,t)local E,g,w;for P=0X1D,0xc__3,0X3B do if P<88 then g=nil;else if P>88 then if not(w>0X41)then if c[0X7]~=c[0x22]then else for H=0b10101,76,0x37 do if H>21 then c[8]=(B);else if H<0B10_01100 then Q:xz(t,c);continue;end;end;end;end;local B=0x4D;repeat if B>0X48 then B=0b1001000;if w~=0X1B then g=c[0X24]();else g=c[32]();end;continue;else if B<77 then break;end;end;until false;else local B=0X7d;while true do E,g,B=Q:mz(B,c,g,w);if E==0xaadC then break;else if E~=11057 then else continue;end;end;end;end;break;else if not(P>0X1d and P<0x93)then else w=Q:Vz(w,c);continue;end;end;end;end;if t then c[0X1__a][C]={g,w};else(c[26])[C]=(g);end;end,bz=function(Q,B,C,c,t)B=nil;for E=99,0xDC,0X079 do if E<0X0Dc then Q:Nz(c);else if not(E>99)then else B=c[0B0100010]()-32731;end;end;end;(c)[0x1a]=c[0X18](B);t=(nil);C=nil;return C,t,B;end,jz=function(Q,B,C,c,t,E,g,w,P)C=P[0B1__00011__]();E=nil;g=nil;B=(nil);t=95;while true do if not(t<95)then E,t=Q:zz(c,E,t);else g=w%8;B=(c-E)/0x8;break;end;end;return t,C,B,g,E;end,QZ=bit32.bxor,jZ=bit32.lrotate,z=function(Q,B,C,c)c={};(B)[0x1]={};(B)[2]=(0X1);(B)[3]=Q.i;B[4]=nil;(B)[0X5]=nil;(B)[6]=nil;C=0B11110_1_1;return C,c;end,Y=function(Q)end,e=function(Q,Q,B)B=Q[18111];return B;end,f=coroutine.yield,s=nil,zz=function(Q,Q,B,C)C=0B1__10010;B=Q%0x8;return B,C;end,N=function(Q,Q,B)B=Q[0x22]();return B;end,U=bit32.band,vz=function(Q,B,C,c,t)local E;for g=0X68,284,0B1011010 do E=Q:Gz(t,B,c,E,C,g);end;end,n=function(Q,B,C)B[0B1001011]=0XA+((Q.qZ((Q.LZ(Q.D[0B100],(B[0X5_829]))),B[6211],B[0X60C6]))-B[0x0529F]>=Q.D[2]and B[24774]or C);C=(-3557297700+(Q.zZ((Q.ZZ((Q.jZ(Q.D[0X1],(C))),B[0X7F72],Q.D[0X6]))-B[21151])));B[4508]=(C);return C;end,hZ=function(Q,Q,B)B=(Q[0X6057]);return B;end,Uz=function(Q,Q,B,C,c)if C<=0X72 then(c)[11]=(Q);return 0Xd83C;else c[8]=(B);return 0XD66b;end;return nil;end,yz=function(Q,B,C,c,t,E)if E<0B1000100 then E=0X44;c[0X3]=t[0b100010]();return C,15991,E,B;elseif E<83 and E>0X39 then E=83;B=(t[0B100010]()-94456);return C,0X3e77,E,B;else if E>68 then C=Q:_z(C,B,t);return C,0X896A,E,B;end;end;return C,nil,E,B;end,T=function(Q,B,C,c)c[0X18__]=Q.KZ;(c)[0B11001]=Q.s;c[0X1a]=(nil);c[0x1B]=(nil);(c)[0X1c]=nil;B=(0X70);while true do if B<0B1110000 and B>0B1111 then c[0X1c]=Q.f;break;else if B>0X22 then(c)[0x1A]=Q.s;if not C[0X4fd]then B=Q:B(C,B);(C)[1277]=(B);else B=Q:O(B,C);end;continue;else if not(B<34)then else c[0x1b]=Q.nZ;if not(not C[0X40__2A])then B=(C[16426]);else(C)[29057]=-19+((Q.qZ((Q.EZ(C[13288]))))-C[22594]==C[24214]and C[0X33e8]or C[32626]);B=-0x89+(Q.zZ((Q.QZ((Q.zZ(C[0X416d]))-C[24631]))));(C)[0X402A_]=(B);end;end;end;end;end;c[0b011101__]=(nil);return B;end,sZ=function(Q,B,C,c)c[0x04][0x7_]=Q.zZ;c[0x0__4][0xb]=Q.R;B=(nil);C=0B1110110;return B,C;end,m=function(Q)end,D={46658,1891135804,567077076,618605153,22937320,565694830,3615699222,2223449779,3582854348},gz=function(Q,Q,B,C)Q[B]=(B+C);end,x=function(Q,B)local C,c=0B0,0B1;for t=0X79,0X12a,0X5d do if t<0B11010110 then repeat local E;for g=0X63,311,0X6A do if g==0B1100_011 then Q:Y();elseif g==0x1__37 then E=B[0Xb_](B[0B10__111],B[2],B[0b10]);C+=((E>0B1__111111 and E-0B10000000 or E)*c);else if g==205 then Q:m();end;end;end;c*=0X80__;(B)[0X2]=B[0b10]+0x1;until E<0B10000000;else if t>0X79 then return-2,C;end;end;end;return nil;end,JZ=function(Q,Q,B,C,c)B=114;Q=c[0B11000](C);return B,Q;end,i=coroutine.wrap,kZ=string.unpack,c=string.sub,L=function(Q,B,C)B=(-0x21B7d0f4+((Q.QZ((Q.WZ(C[0X5__8__29],(C[0X529f]))),Q.D[0X6],B))-C[17268]+B));(C)[24774]=(B);return B;end,oZ=string.char,fZ=function(Q,Q,B)B=(Q[0X1773]);return B;end,FZ=function(Q,B,C)B[15420]=(-27+((Q.EZ(B[0X1a14]))-B[0x007_181]-B[568]<=B[4240]and B[0X7_f72__]or B[0X445]));C=(0b11_11011+((Q.WZ(B[6211],(B[0x00445])))+B[32626]-B[0X1843]-B[0X7F72]));B[2577]=C;return C;end,O=function(Q,Q,B)Q=B[1277];return Q;end,t=function(Q,B,C,c)(c)[0x1d]=(function()local t,E;t,E=Q:w(c);if t==-0b10 then return E;end;end);if not C[7404]then C[29531]=-3615699209+((Q.RZ((Q.qZ(C[24214],C[20149]))+Q.D[0x4],(C[10927])))~=C[0X2a_AF]and Q.D[0X7]or C[0x627]);(C)[0X10fe_]=0X1b+(((Q.EZ(Q.D[8]+C[0X1843]))>=C[24214]and C[20149]or C[19802])~=C[4240]and C[24214]or Q.D[0X5]);B=(0B111110+(Q.HZ((Q.zZ((Q.HZ(C[24774]-C[0X4b])))))));(C)[7404]=B;else B=(C[0x1Cec]);end;return B;end,Zz=function(Q,B,C,c,t,E)if t[0B10100]then Q:qz(t,C,B,c);else Q:Lz(E,t,B,C);end;end,K=function(Q,B,C)C[0X4d5__A]=(0X7__+(Q.HZ(Q.D[0b1000]+C[16749]+Q.D[9]>=B and C[0X1843]or C[0x5829])));C[0x3cf1]=-8+(Q.HZ(((B>Q.D[6]and C[21151]or C[0X003_3E8])~=Q.D[1]and Q.D[1]or C[22569])==C[6211]and C[17268]or C[0X1843]));B=(-4294967282+(Q.zZ((Q.EZ(C[0x529F]+Q.D[0X7]-Q.D[0B1])))));C[1575]=B;return B;end,qZ=bit32.band,lZ=function(Q,B,C,c,t,E)local g;for w=21,0B10001101,120 do if w<141 then c=Q:pz(C,c);continue;else if w>21 then E=Q:tz(E,B,C,c);end;end;end;local w;t=nil;local P=0X1F;repeat t,g,w,P=Q:DZ(E,t,B,C,w,P,c);if g==14945 then break;else if g==21642 then continue;end;end;until false;return t,c,E;end,Iz=function(Q,Q)(Q[0X4])[4]=(Q[0X1A]);end,P=function(Q,Q,B)Q=B[4240];return Q;end,Pz=function(Q,Q,B,C)C[B+0X1]=(Q);end,mz=function(Q,B,C,c,t)if B==0B1111101 then B=56;if not(t<0XeA)then c=(C[29]()==0X1);else c=C[33]();end;return 11057,c,B;else if B==0X38 then Q:Yz();return 0XA__aDc,c,B;end;end;return nil,c,B;end,v=function(Q,B,C,c)C[16]=(getfenv);if not c[22830]then c[20149]=-4294967205+((Q.zZ((Q.qZ(c[16749]))==Q.D[1]and Q.D[0b10]or c[0x416d]))+c[0x627]);B=3582854342+((Q.EZ(c[17268]-c[22569]))+c[6211]-Q.D[0X9]);(c)[22830]=B;else B=c[22830];end;return B;end,LZ=bit32.rrotate,p=function(Q,Q)return Q;end,l=function(...)(...)[...]=nil;end,Ez=function(Q,B,C,c,t,E,g,w,P,H,G,N,Z,o,b)local F;o=nil;t=nil;C=(nil);for i=24,318,0B1000001 do if not(i<=89)then F,C=Q:Wz(b,g,G,i,C,N,o);if F==12910 then break;elseif F~=44683 then else continue;end;else if i>=0X59 then t=((w-E)/0X8);continue;else o=G%0B1000;continue;end;end;end;(P)[b]=t;Z=(0X7B);while true do if Z==0B1111011 then c[b]=(C);Z=(0X1E);else if Z==0X1e then Q:Qz(B,H,b);break;end;end;end;return Z,o,t,C;end,hz=function(Q,Q,B,C,c,t,E,g)if E<=0x56 then Q=C[0X18](c);B=0X94;return 6373,Q,B;else(t)[0X4]=(g);return 6373,Q,B;end;return nil,Q,B;end,q=function(Q,Q,B)(Q)[0B10__000]=nil;Q[0X11]=(nil);(Q)[0X12]=nil;Q[19]=(nil);Q[20]=(nil);B=88;return B;end,r=function(Q,B,C,c)(C)[0x1e]=9007199254740992;if not(not c[0x445])then B=(c[1093]);else B=Q:u(c,B);end;return B;end,o=bit32,h="<I4",zZ=bit32.bnot,dz=function(Q,Q,B,C,c)(c)[C]=(B[0X1A][Q]);end,E=function(Q,B,C,c)local t;repeat t,B=Q:Q(c,C,B);if t==0X9ca0 then break;else if t==0x9705 then continue;end;end;until false;c[0XB]=nil;c[0Xc]=(nil);(c)[13]=nil;(c)[14]=(nil);c[15]=(nil);return B;end,M=string,EZ=bit32.countrz,F=bit32.bxor,b=function(Q,Q,B)if not(B>=Q[0B1111])then else return-0X2,B-Q[0X1e];end;return nil;end,kz=function(Q,Q,B)Q=B[0b0010001_1]();return Q;end,Oz=function(Q,Q,B,C,c,t,E,g)if E==0X6__3 then(g[37])[B+0X2]=(c);(g[0x25_])[B+0X3]=(C);elseif E==0b110101 then B=#g[0b100_10_1];else if E~=0X00_4c then else if t~=148 then else(g[0X25])[B+1]=(Q);end;end;end;return B;end,w=function(Q,Q)local B,C=0B11101;while true do if B>0X1d then if Q[0B1100]~=Q[7]then(Q)[2]=(Q[0b10]+0X1);end;return-0x2_,C;else if not(B<0x58)then else B=0b1011000;C=Q[0xb](Q[23],Q[0X002],Q[0X2]);continue;end;end;end;return nil;end,KZ=table.create,G=function(Q,B,C,c)(c)[0Xf]=(4503599627370496);if not B[4508]then C=Q:n(B,C);else C=(B[0x119C]);end;return C;end,cZ=function(Q,B,C)C=(-3676362089+((Q.QZ(B[0X4fd]-B[0X7e47__],B[15420],B[0X4374_]))-Q.D[0x4]+B[1277]));B[9935]=C;return C;end,Mz=function(Q,Q)(Q)[0X20]=(-0x62);end,nZ=table.move,Jz=function(Q,Q)(Q)[0x26]=nil;Q[0X2_7]=(nil);(Q)[0X28]=nil;end,B=function(Q,B,C)(B)[0X238]=(-0X75898a11+(Q.QZ((Q.jZ(B[0X4374],(B[0B1001011])))-B[0X33e8_]-Q.D[2],Q.D[0b1001])));(B)[24631]=0x8e+(((Q.LZ((Q.jZ(B[0X60c6],(B[0x627]))),(B[0X3cf1])))<=B[0x2_4C4]and B[0X5e9_6]or B[6211])-B[0X5842__]);C=0xc+(Q.WZ((Q.RZ((Q.D[1]>=B[26963]and Q.D[0X6__]or B[32626])-B[24774],(B[0X529F]))),(B[21151])));return C;end,xz=function(Q,Q,B)if not(B[15])then else local C=(0x9);repeat if C==0b1001 then C=0x54;(B)[0B1],B[8]=B[0X22],(209^0b0__1011011)^B[0X24];else if C~=0X54 then else(B)[0B101]=(Q);break;end;end;until false;end;end,Sz=function(Q,B,C,c,t)local E=B[0X1a][c];B=(#E);for c=0x35,0x79,0X44 do if not(c<0x79)then(E)[B+0X2]=t;E[B+0X3]=(0B1011__);else Q:Pz(C,B,E);continue;end;end;end,uz=function(Q,Q,B,C,c,t)C=B[0b11010][t];Q=(#C);(C)[Q+0X1]=(c);return C,Q;end,pz=function(Q,Q,B)B=Q[29]()~=0;return B;end,_Z=function(Q,B,C,c)local t;if B>0x11 then t,B=Q:MZ(c,C,B);if t==53319 then return 60893,B;else if t~=0xBE88_ then else return 0X1598,B;end;end;else(c[0B1__00])[0Xd]=Q.o.rrotate;if not(not C[9935])then B=C[0x26CF];else B=Q:cZ(C,B);end;end;return nil,B;end}):J()(...);]=]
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

