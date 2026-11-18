--!nocheck
-- probe_bare.luau -- which functions ERROR when called with no args (expectError contract)?
local fns = {
  {"getmetatable", getmetatable}, {"setmetatable", setmetatable}, {"tonumber", tonumber},
  {"tostring", tostring}, {"rawset", rawset}, {"rawget", rawget}, {"select", select},
  {"xpcall", xpcall}, {"assert", assert}, {"error", error}, {"pcall", pcall},
  {"type", type}, {"next", next}, {"getfenv", getfenv}, {"setfenv", setfenv}, {"typeof", typeof},
  {"string.gmatch", string.gmatch}, {"string.format", string.format}, {"string.match", string.match}, {"string.find", string.find},
  {"string.char", string.char}, {"string.byte", string.byte}, {"string.gsub", string.gsub}, {"string.sub", string.sub},
  {"string.rep", string.rep}, {"string.unpack", string.unpack}, {"string.pack", string.pack},
  {"table.concat", table.concat}, {"table.insert", table.insert}, {"table.pack", table.pack}, {"table.clear", table.clear},
  {"table.create", table.create}, {"table.move", table.move},
  {"bit32.bor", bit32.bor}, {"bit32.bnot", bit32.bnot}, {"bit32.bxor", bit32.bxor}, {"bit32.band", bit32.band},
  {"bit32.lshift", bit32.lshift}, {"bit32.rshift", bit32.rshift}, {"bit32.rrotate", bit32.rrotate}, {"bit32.lrotate", bit32.lrotate},
  {"bit32.countlz", bit32.countlz}, {"bit32.countrz", bit32.countrz},
  {"buffer.len", buffer.len}, {"buffer.fill", buffer.fill}, {"buffer.copy", buffer.copy}, {"buffer.create", buffer.create},
  {"buffer.tostring", buffer.tostring}, {"buffer.fromstring", buffer.fromstring}, {"buffer.readstring", buffer.readstring},
  {"buffer.writestring", buffer.writestring}, {"buffer.readi8", buffer.readi8}, {"buffer.readu8", buffer.readu8},
  {"buffer.readi16", buffer.readi16}, {"buffer.readu16", buffer.readu16}, {"buffer.readi32", buffer.readi32},
  {"buffer.readu32", buffer.readu32}, {"buffer.readf32", buffer.readf32}, {"buffer.readf64", buffer.readf64},
  {"buffer.writei8", buffer.writei8}, {"buffer.writeu8", buffer.writeu8}, {"buffer.writei16", buffer.writei16},
  {"buffer.writeu16", buffer.writeu16}, {"buffer.writei32", buffer.writei32}, {"buffer.writeu32", buffer.writeu32},
  {"buffer.writef32", buffer.writef32}, {"buffer.writef64", buffer.writef64}, {"buffer.readbits", buffer.readbits},
  {"buffer.writebits", buffer.writebits},
  {"coroutine.isyieldable", coroutine.isyieldable}, {"coroutine.running", coroutine.running}, {"coroutine.create", coroutine.create},
  {"coroutine.status", coroutine.status}, {"coroutine.yield", coroutine.yield}, {"coroutine.close", coroutine.close},
  {"coroutine.resume", coroutine.resume}, {"coroutine.wrap", coroutine.wrap},
  {"unpack", unpack}, {"debug.info", debug.info}, {"debug.traceback", debug.traceback},
}
for _, e in fns do
  local ok, err = pcall(e[2])
  if ok then
    print("NO-ERROR (must fix): " .. e[1])
  end
end
print("bare-call scan done")
