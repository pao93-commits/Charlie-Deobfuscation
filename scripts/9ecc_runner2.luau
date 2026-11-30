-- 9eccab05 quiet runner v2: env-trap style (Luau CLI freezes the string
-- table, so we build a per-chunk env with hooked string.* and loadstring).
-- 20-second rule: bounded boot; nothing lands in 20s = anti-tamper fired.
local __T0 = os.clock()
local real_loadstring = loadstring
local real_sub = string.sub
local real_gsub = string.gsub
local real_char = string.char
local real_byte = string.byte
local real_rep = string.rep
local real_setfenv = setfenv
local real_getfenv = getfenv

local function emit_rows(tag, s)
    print("\0" .. tag .. "\0BEGIN")
    for i = 1, #s, 4000 do
        print("\0" .. tag .. "ROW\0" .. real_sub(s, i, math.min(i + 3999, #s)))
    end
    print("\0" .. tag .. "\0END")
end

local __HOOKS = {loadstring = 0, gsub = 0}

local env = {}
for k, v in pairs(_G) do env[k] = v end
local envstring = {}
for k, v in pairs(string) do envstring[k] = v end
env.string = envstring

envstring.gsub = function(s, pat, repl, ...)
    local r = real_gsub(s, pat, repl, ...)
    if type(s) == "string" and #s > 5000 and type(r) == "string" and #r > 5000 then
        __HOOKS.gsub = __HOOKS.gsub + 1
        print("\0GSUB\0#" .. __HOOKS.gsub .. " len " .. #s .. " -> " .. #r
            .. " pat=" .. real_sub(tostring(pat), 1, 30)
            .. " repl=" .. real_sub(tostring(repl), 1, 30)
            .. " t=" .. (os.clock() - __T0))
        if type(r) == "string" and #r > 20000 then
            emit_rows("GSTR", r)
        end
    end
    return r
end

env.loadstring = function(s, name)
    if type(s) == "string" and #s > 100 then
        __HOOKS.loadstring = __HOOKS.loadstring + 1
        print("\0CAP\0loadstring#" .. __HOOKS.loadstring .. " len=" .. #s
            .. " name=" .. tostring(name) .. " t=" .. (os.clock() - __T0))
        emit_rows("CHUNK", s)
        return real_loadstring(s, name)
    end
    return real_loadstring(s, name)
end

env.getfenv = function(f) return env end
env.setfenv = function(f, t) return real_setfenv(f, t) end

local sample = real_sub([==[__SAMPLE__]==], 1)

print("\0BOOT\0begin")
local f = real_loadstring(sample)
print("\0BOOT\0loaded t=" .. (os.clock() - __T0))
if f then
    real_setfenv(f, env)
    local ok, err = pcall(f)
    print("\0BOOT\0ran ok=" .. tostring(ok) .. " err=" .. real_sub(tostring(err), 1, 200)
        .. " t=" .. (os.clock() - __T0))
end
print("\0HOOKS\0loadstring=" .. __HOOKS.loadstring .. " gsub=" .. __HOOKS.gsub)
print("\0RUNNER-DONE\0")
