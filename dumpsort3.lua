local scriptDir = debug.getinfo(1, "S").source:sub(2):match("(.*[/%\\])") or "./"
package.path = scriptDir .. "?.lua;" .. scriptDir .. "vm/?.lua;" .. scriptDir .. "prometheus-src/?.lua;" .. package.path
local Parser = require("prometheus.parser")
local Enums = require("prometheus.enums")
local Ast = require("prometheus.ast")
local Lib = require("lib")
local S = require("static")
local CffDec = require("cffdec")
local Kind = Ast.AstKind
local f = io.open(arg[1], "rb") local src = f:read("*a") f:close()
local ast = Parser:new({LuaVersion = Enums.LuaVersion.Lua51}):parse(src, arg[1])
local guard = 0
while guard < 8 do
  guard = guard + 1
  local st = ast.body.statements[1]
  if st and st.kind == Kind.ReturnStatement and st.args[1] and st.args[1].kind == Kind.FunctionCallExpression
    and st.args[1].base.kind == Kind.FunctionLiteralExpression and #st.args[1].base.args == 1
    and st.args[1].base.args[1].kind == Kind.VarargExpression then
    ast.body = st.args[1].base.body
  else break end
end
pcall(function() Lib.reanalyze(ast) end)
xpcall(function() select(2, S.undoConstantArray(ast)) end, function(e) return debug.traceback(e,2) end)
pcall(function() Lib.resolveStringPool(ast) end)
pcall(function() S.inlineConstTables(ast) end)
pcall(function() Lib.flattenDo(ast.body) end)
pcall(function() Lib.foldConstants(ast) end)
local M = CffDec.analyze(ast)
local Unparser = require("prometheus.unparser")
local up = Unparser:new({LuaVersion = Enums.LuaVersion.Lua51, PrettyPrint = false})
local seen, queue = {}, {tonumber(arg[2])}
while #queue > 0 do
  local id = table.remove(queue)
  if id and not seen[id] and M.blocks[id] then
    seen[id] = true
    local e = M.blocks[id].edge
    if e then
      for _, k in ipairs({"A", "B", "t"}) do
        if e[k] then queue[#queue+1] = e[k] end
      end
    end
  end
end
local ids = {}
for id in pairs(seen) do ids[#ids+1] = id end
table.sort(ids)
for _, id in ipairs(ids) do
  local blk = M.blocks[id]
  local e = blk.edge
  local edesc = "-"
  if e then
    edesc = e.type .. " A=" .. tostring(e.A) .. " B=" .. tostring(e.B) .. " t=" .. tostring(e.t)
  end
  print("=== block " .. id .. " edge: " .. edesc)
  if e and e.c then
    local ok, s = pcall(function() return up:unparseExpression(e.c) end)
    print("  edge.c: " .. (ok and s or tostring(e.c.kind)))
  end
  for i, st in ipairs(blk.stats) do
    local ok, s = pcall(function() return up:unparseStatement(st, 0) end)
    print("  [" .. i .. "] " .. (ok and s:gsub("%s+", " ") or ("<" .. tostring(st.kind) .. ">")))
  end
end
