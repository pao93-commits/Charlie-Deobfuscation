local scriptDir = debug.getinfo(1, "S").source:sub(2):match("(.*[/%\\])") or "./"
package.path = scriptDir .. "?.lua;" .. scriptDir .. "prometheus-src/?.lua;" .. package.path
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
local function nm(s) return s and s.name or "-" end
print("pos=" .. nm(M.pos) .. " ret=" .. nm(M.ret) .. " args=" .. nm(M.args)
  .. " env=" .. nm(M.env) .. " cu=" .. nm(M.cu) .. " gc=" .. nm(M.gc)
  .. " spill=" .. nm(M.spill) .. " call=" .. nm(M.call) .. " pack=" .. nm(M.pack)
  .. " unpack=" .. nm(M.unpackPacked) .. " free=" .. nm(M.free) .. " gcfree=" .. nm(M.gcfree)
  .. " proxy=" .. nm(M.proxy) .. " alloc=" .. nm(M.alloc))
