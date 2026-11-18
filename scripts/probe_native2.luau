--!nocheck
-- probe_native2.luau
local out = {}
local function p(name, f)
  local ok, v = pcall(f)
  out[#out+1] = name .. " -> " .. (ok and tostring(v) or ("ERR: " .. tostring(v)))
end

p("recursion depth err", function()
  local depth = 0
  local sentinel = setmetatable({}, { __index = function(t, k) depth = k; return sentinel[k + 1] end })
  local ok, err = pcall(function() return sentinel[1] end)
  return "err=" .. tostring(err) .. " maxdepth=" .. tostring(depth)
end)
p("bounded 198 recurse", function()
  local depth = 0
  local sentinel = setmetatable({}, { __index = function(t, k)
    depth = depth + 1
    if depth >= 198 then return nil end
    return sentinel[depth]
  end })
  local ok, err = pcall(function() return sentinel[1] end)
  return "ok=" .. tostring(ok) .. " err=" .. tostring(err) .. " depth=" .. tostring(depth)
end)
p("getmetatable(vector)", function() return tostring(getmetatable(vector.create(1,2,3))) end)
p("setmetatable(vector)", function() return setmetatable(vector.create(1,2,3), {__index=function() return 42 end}) end)
p("vector lib members", function() local t = {}; for k in vector do t[#t+1] = k end; return table.concat(t, ",") end)
p("vector.zero", function() local v = vector.zero; return tostring(v) end)
p("vector magnitude lib", function() return vector.magnitude(vector.create(3,4,0)) end)
p("vector dot lib", function() return vector.dot(vector.create(1,0,0), vector.create(0,1,0)) end)
p("vector abs lib", function() return type(vector.abs) end)
p("vector.cross lib", function() return type(vector.cross) end)
p("typeof(vector)", function() return typeof and "has typeof" or "no typeof" end)
p("utf8.nfcnormalize", function() return type(utf8.nfcnormalize) end)
p("utf8.graphemes", function() return type(utf8.graphemes) end)
p("debug.info(luafn)", function()
  local function foo(a, b) return a end
  local s, l, n = debug.info(foo, "sln")
  return tostring(s) .. "," .. tostring(l) .. "," .. tostring(n)
end)
p("debug.info(native tbl lib fn, 'sn')", function()
  local s, l, n = debug.info(table.insert, "sn")
  return tostring(s) .. "," .. tostring(l) .. "," .. tostring(n)
end)
p("error type()", function() return type(error) end)
p("numparams of print", function() local a = debug.info(print, "a"); return tostring(a) end)
p("coroutine.running", function() local c, ismain = coroutine.running(); return type(c) .. "," .. tostring(ismain) end)
p("coroutine.close running thread", function()
  local co = coroutine.create(function() coroutine.yield() end)
  coroutine.resume(co)
  return coroutine.status(co) .. "," .. tostring(coroutine.close(co))
end)
p("table.pack n", function() local t = table.pack(1, nil, 3); return tostring(t.n) end)
p("select # with nils", function() return select("#", 1, nil, 3) end)
p("os.clock type", function() return type(os.clock()) end)
p("string.pack I4 be", function() return string.byte(string.pack(">I4", 2871532381), 1, -1):gsub(".", function(c) return string.format("%d,", c) end) end)
p("game undefined", function() return type(game) end)
p("Enum undefined", function() return type(Enum) end)
for _, line in out do print(line) end
