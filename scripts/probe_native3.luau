--!nocheck
-- probe_native3.luau
local out = {}
local function p(name, f)
  local ok, v = pcall(f)
  out[#out+1] = name .. " -> " .. (ok and tostring(v) or ("ERR: " .. tostring(v)))
end

-- vector metatable patch attempt
p("vector mt writable", function()
  local mt = getmetatable(vector.create(1,2,3))
  local before = rawget(mt, "__index")
  rawset(mt, "__index", function(v, k)
    if k == "Magnitude" then return vector.magnitude(v) end
    if k == "Dot" then return function(self, o) return vector.dot(self, o) end end
    if k == "Abs" then return function(self) return vector.abs(self) end end
    return nil
  end)
  local v = vector.create(3,4,0)
  return "Magnitude=" .. tostring(v.Magnitude) .. " Dot=" .. tostring(v:Dot(vector.create(1,0,0))) .. " Abs=" .. tostring(typeof and "x" or "x")
end)
p("vector .X still works after patch", function() return vector.create(7,8,9).X end)

-- exact stack probe pattern from ac.lua-1
local STACK_PROBE_LIMIT = 198
local reached = 0
do
  local metatable = {}
  local depth = 0
  local sentinel = setmetatable({}, metatable)
  local function descend()
    depth += 1
    if depth == STACK_PROBE_LIMIT then
      reached = depth
      return
    end
    return sentinel[depth]
  end
  metatable.__index = descend
  metatable.__newindex = descend
  local ok, err = pcall(descend)
  out[#out+1] = "stack probe 198: ok=" .. tostring(ok) .. " err=" .. tostring(err) .. " depth=" .. tostring(depth)
end

-- deeper limit probe
p("max metamethod depth", function()
  local metatable = {}
  local depth = 0
  local sentinel = setmetatable({}, metatable)
  metatable.__index = function(t, k)
    depth = depth + 1
    local ok, v = pcall(function() return sentinel[depth] end)
    if not ok then return nil end
    return v
  end
  local ok, err = pcall(function() return sentinel[1] end)
  return "depth=" .. tostring(depth) .. " err=" .. tostring(err)
end)

p("coroutine.wrap depth", function()
  -- does the probe pattern work inside coroutine.wrap (like runApiFingerprint)?
  local metatable = {}
  local depth = 0
  local sentinel = setmetatable({}, metatable)
  local function descend()
    depth += 1
    if depth >= 198 then return end
    return sentinel[depth]
  end
  metatable.__index = descend
  local f = coroutine.wrap(function() return pcall(descend) end)
  local ok, err = f()
  return "ok=" .. tostring(ok) .. " err=" .. tostring(err) .. " depth=" .. tostring(depth)
end)

p("task.wait yields", function() return "skip" end)
p("xpcall arg passing", function()
  local ok, e = xpcall(function(a, b) error("boom" .. a) end, function(m) return "H:" .. m end, 1, 2)
  return tostring(ok) .. "," .. tostring(e)
end)
p("xpcall non-error handler result", function()
  local ok, e = xpcall(function(a) return a * 2 end, function(m) return "H" end, 21)
  return tostring(ok) .. "," .. tostring(e)
end)
p("error with level 0", function() local ok, e = pcall(error, "plain", 0); return tostring(e) end)
p("type(bool)", function() return type(true) end)
p("typeof missing", function() return typeof(vector.create(1,2,3)) end)
for _, line in out do print(line) end
