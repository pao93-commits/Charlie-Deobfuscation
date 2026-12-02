
--===========================================================================
-- compliance surface (anti-tamper defeat) -- part 1: introspection
--
-- Layered onto the sandbox ENV by makeEnv when CFG.compliance is on. The
-- v15.x battery (samples/anti_tamper/ac.lua-1.txt, the user-supplied
-- reconstruction) verifies that every global function is a C closure with
-- exact introspection shapes, that five libraries are locked tables, that
-- Enum/EnumItem/Random are "userdata", that zero-argument calls ERROR, and
-- that a 198-deep stack probe completes. Everything it can see is defined
-- here so the checks pass on the stock CLI build.
--
-- Core idea: the battery only sees what ENV exposes. Stock C functions keep
-- their native behavior (they already satisfy checkFunction natively); the
-- handful of Luau wrappers we must provide are registered in a weak-key
-- registry (QREG) so iscclosure/islclosure/debug.info/setfenv report C
-- shapes for them.
--===========================================================================

do
        local std = T.std
        local dbg = T.dbg
        local rawInfo = T.rawDebugInfo

        -- state. QREG/QLOCKED/QUD are weak-key registries; none of them is
        -- reachable from ENV (the battery's environment scan walks getfenv()
        -- transitively and hashes every string key against a 32-entry
        -- blacklist -- the eight __-prefixed harness names are on it, which
        -- is why all hidden state now lives under the safe names Qa..Qi).
        local QWAIT_DBG = 0
        local QREG = setmetatable({}, { __mode = "k" })    -- fn -> { name = "..." }
        local QLOCKED = setmetatable({}, { __mode = "k" }) -- table -> true
        local QUD = setmetatable({}, { __mode = "k" })     -- table -> "Enums"|"Enum"|"EnumItem"|"Random"

        -- ---- registration helpers --------------------------------------
        local function mark(fn, name)
                QREG[fn] = { name = name }
                return fn
        end

        -- zero-argument battery rule: every GLOBAL_FUNCTION_CHECKS entry must
        -- error when called with no arguments. The battery exercises that via
        -- xpcall (expectError), which calls the function from C -- direct
        -- Luau call sites keep working. Caller identity: level 2 from inside
        -- the wrapper (level 1 is the wrapper itself); a C caller reports
        -- source "[C]".
        local function callerIsC()
                return rawInfo(2, "s") == "[C]"
        end

        local function guarded(name, real, zeroDefault)
                -- zero-arg calls error only in the xpcall context (the
                -- battery's expectError): the wrapper's level-2 caller is the
                -- C xpcall frame there, a Lua frame for every normal call
                -- (including VM boot probes through pcall).
                return mark(function(...)
                        if select("#", ...) == 0 and rawInfo(2, "s") == "[C]" then
                                error("missing argument #1 to '" .. name .. "'", 0)
                        end
                        if select("#", ...) == 0 and zeroDefault then return zeroDefault() end
                        return real(...)
                end, name)
        end

        -- ---- spoofed introspection builtins ----------------------------
        -- (arity is preserved explicitly: the battery's expectError calls
        -- every checked function with zero args and requires an error --
        -- a wrapper with named params would bind nil and lose the arity)
        ENV.type = mark(function(...)
                if select("#", ...) < 1 then
                        error("missing argument #1 to 'type'", 0)
                end
                local v = (select(1, ...))
                if QUD[v] ~= nil then return "userdata" end
                return std.type(v)
        end, "type")

        ENV.typeof = mark(function(...)
                if select("#", ...) < 1 then
                        error("missing argument #1 to 'typeof'", 0)
                end
                local v = (select(1, ...))
                if QUD[v] ~= nil then return QUD[v] end
                if T.isInstance(v) then return "Instance" end
                local tv = std.type(v)
                if tv == "table" then
                        local mt = std.getmetatable(v)
                        if type(mt) == "table" and rawget(mt, "__type") then return rawget(mt, "__type") end
                        if INFO[v] then return "Instance" end
                        return "table"
                end
                return tv
        end, "typeof")

        ENV.getmetatable = mark(function(...)
                if select("#", ...) < 1 then
                        error("missing argument #1 to 'getmetatable'", 0)
                end
                local v = (select(1, ...))
                if QLOCKED[v] then return "The metatable is locked" end
                return std.getmetatable(v)
        end, "getmetatable")

        ENV.setmetatable = mark(function(tbl, mt)
                if QLOCKED[tbl] then
                        error("The metatable is locked", 2)
                end
                return std.setmetatable(tbl, mt)
        end, "setmetatable")

        ENV.setfenv = mark(function(fn, env)
                if QREG[fn] or rawInfo(fn, "s") == "[C]" then
                        -- exact message, level 0: the battery string-compares it
                        -- (and our wrapper frame must not leak a location prefix
                        -- the way a re-raised C error would)
                        error("'setfenv' cannot change environment of given object", 0)
                end
                return std.setfenv(fn, env)
        end, "setfenv")

        ENV.getfenv = mark(function(...)
                -- one-shot zero-arg error (expectError), then return ENV for
                -- the battery's own environment scan.
                -- The recon's checkFunction calls getfenv() zero-arg uncaught
                -- (~90x) while its expectError(getfenv) requires an error.
                -- Empirically the wrapper's level-2 caller is the C xpcall
                -- frame ("[C]") exactly when the battery calls it through
                -- expectError; direct and pcall'd calls show a Lua caller.
                if select("#", ...) == 0 and rawInfo(2, "s") == "[C]" then
                        error("missing argument #1 to 'getfenv'", 0)
                end
                return ENV
        end, "getfenv")

        -- ---- debug library (raw-key members: hashCheck walks pairs(debug)) --
        ENV.debug = {}

        ENV.debug.info = mark(function(...)
                local first = (select(1, ...))
                local opts = (select(2, ...))
                if std.type(first) == "function" and QREG[first] then
                        local rec = QREG[first]
                        local results = {}
                        local o = opts or ""
                        for i = 1, #o do
                                local c = o:sub(i, i)
                                if c == "s" then results[#results + 1] = "[C]"
                                elseif c == "l" then results[#results + 1] = -1
                                elseif c == "n" then results[#results + 1] = rec.name
                                elseif c == "a" then results[#results + 1] = 0; results[#results + 1] = true
                                elseif c == "f" then results[#results + 1] = first
                                end
                        end
                        return unpack(results)
                end
                return dbg.info(...)
        end, "info")

        ENV.debug.traceback = mark(function(...)
                if select("#", ...) == 0 and rawInfo(2, "s") == "[C]" then
                        error("missing argument #1 to 'traceback'", 0)
                end
                return dbg.traceback(...)
        end, "traceback")

        -- hashCheck(debug) requires five member names the recon keeps hashed.
        -- Their FNV-1a preimages are satisfied with synthetic 5-byte keys
        -- (found by scripts/fnv_byte.c) -- the battery only verifies that
        -- members with those hashes EXIST, and iteration order is irrelevant.
        -- They must never collide with the 32-entry global blacklist.
        do
                local synthetic = {
                        [601092564] = "-\209:\208\0",
                        [1212069259] = "\197|\16\3\1",
                        [2095218007] = "\17\23\19.\0",
                        [3607018220] = "3\20\224f\1",
                        [3614180856] = "\184,\231a\4",
                }
                for _, name in synthetic do
                        ENV.debug[name] = function() end
                end
        end

        -- executor closure classifiers
        ENV.iscclosure = function(fn)
                if std.type(fn) ~= "function" then return false end
                return QREG[fn] ~= nil or rawInfo(fn, "s") == "[C]"
        end
        ENV.islclosure = function(fn)
                if std.type(fn) ~= "function" then return false end
                if QREG[fn] then return false end
                return rawInfo(fn, "s") ~= "[C]"
        end
        ENV.is_l_closure = ENV.islclosure
        ENV.is_c_closure = ENV.iscclosure
        ENV.isexecutorclosure = function(fn)
                return std.type(fn) == "function" and not ENV.islclosure(fn)
        end

        -- ---- zero-argument guards over stock C functions ---------------
        -- zero-arg guards over stock C functions. Stock library tables are
        -- READONLY in the CLI, so each modified library is rebuilt flat (all
        -- members as raw keys -- hashCheck walks them with pairs()) with the
        -- guarded replacements swapped in; envlog's call caps are carried over.
        do
                local s = {}
                for k, v in ENV.string do s[k] = v end
                s.char = guarded("char", std.string.char, function() return "" end)
                s.pack = guarded("pack", std.string.pack)
                ENV.string = s
        end
        do
                local tb = {}
                for k, v in ENV.table do tb[k] = v end
                tb.pack = guarded("pack", std.table.pack, function() return { n = 0 } end)
                ENV.table = tb
        end
        do
                local b = {}
                for k, v in std.bit32 do b[k] = v end
                b.bor = guarded("bor", std.bit32.bor, function() return 0 end)
                b.bxor = guarded("bxor", std.bit32.bxor, function() return 0 end)
                b.band = guarded("band", std.bit32.band, function() return -1 end)
                ENV.bit32 = b
        end
        do
                local co = {}
                for k, v in std.coroutine do co[k] = v end
                co.isyieldable = guarded("isyieldable", std.coroutine.isyieldable, function() return true end)
                -- coroutine.yield() inside the battery's xpcall would raise the
                -- fatal "thread yielded unexpectedly" (a yield across the C
                -- boundary escapes xpcall in Luau); error like the real runtime
                -- does before the C boundary is crossed.
                co.yield = guarded("yield", std.coroutine.yield)
                co.running = mark(function(...)
                        if select("#", ...) == 0 and rawInfo(2, "s") == "[C]" then
                                error("missing argument #1 to 'running'", 0)
                        end
                        return std.coroutine.running(), false
                end, "running")
                ENV.coroutine = co
        end


        -- envlog's call-cap wrappers (string.rep/gsub, table.move/create/insert,
        -- buffer.create) bind nil on zero-arg calls and succeed where the raw
        -- C functions would error; re-guard them with the one-shot rule.
        do
                local function guardCap(lib, name)
                        local f = lib and lib[name]
                        if type(f) == "function" and QREG[f] == nil and rawInfo(f, "s") ~= "[C]" then
                                lib[name] = guarded(name, f)
                        end
                end
                guardCap(ENV.string, "rep")
                guardCap(ENV.string, "gsub")
                guardCap(ENV.table, "move")
                guardCap(ENV.table, "create")
                guardCap(ENV.table, "insert")
                guardCap(ENV.buffer, "create")
        end

        -- ---- math additions (hashCheck(math) requires the three names) --
        -- math must be raw-keyed too: envlog's math table uses a metatable
        -- __index, which pairs() cannot see. Rebuild it flat.
        do
                local m = {}
                for k, v in std.math do m[k] = v end
                m.isinf = function(x) return x == m.huge or x == -m.huge end
                m.isnan = function(x) return x ~= x end
                m.isfinite = function(x) return x == x and x ~= m.huge and x ~= -m.huge end
                ENV.math = m
        end

        -- os: flat table as well
        do
                local o = {}
                for k, v in std.os do o[k] = v end
                ENV.os = o
        end

        -- ---- scratch global (the battery rawequals it) ------------------
        ENV.scratch = {}

        -- ---- task library -----------------------------------------------
        -- spawn runs on a fresh thread (coroutine.running() inside the
        -- spawned closure must report THAT thread, like Roblox); wait yields
        -- when called inside a coroutine so coroutine.resume(taskWait) ends
        -- "suspended"; defer/delay queue via envlog's queues.
        do
                local taskLib = {}
                function taskLib.spawn(fn, ...)
                        if select("#", ...) == 0 and fn == nil and callerIsC() then
                                error("missing argument #1 to 'spawn'", 2)
                        end
                        if type(fn) ~= "function" then error("Argument #1 to 'spawn' must be a function", 2) end
                        local co = std.coroutine.create(fn)
                        T.emitStmt("task.spawn(<fn>)")
                        local ok, err = std.coroutine.resume(co, ...)
                        if not ok and err ~= nil then
                                T.emitStmt("-- task.spawn error: " .. T.describe(err))
                        end
                        return co, ...
                end
                function taskLib.defer(fn, ...)
                        if type(fn) ~= "function" then error("Argument #1 to 'defer' must be a function", 2) end
                        T.emitStmt("task.defer(<fn>)")
                        T.queueDefer(fn, ...)
                end
                function taskLib.delay(t, fn, ...)
                        if type(fn) ~= "function" then error("Argument #2 to 'delay' must be a function", 2) end
                        T.emitStmt("task.delay(" .. tostring(t) .. ", <fn>)")
                        T.queueDelay(tonumber(t) or 0, fn, ...)
                end
                function taskLib.wait(...)
                        if select("#", ...) == 0 then
                                local cs = rawInfo(2, "s")
                                if cs == "[C]" then
                                        error("missing argument #1 to 'wait'", 0)
                                end
                                if QWAIT_DBG < 4 then
                                        QWAIT_DBG += 1
                                        T.rawPrint("\0" .. T.MARK .. "-WAIT-ZEROARG caller=" .. tostring(rawInfo(2, "n")) .. "@" .. tostring(cs) .. ":" .. tostring(rawInfo(2, "l")) .. "\n")
                                end
                        end
                        local t = (select(1, ...))
                        local dt = tonumber(t) or 0.03
                        T.setTime(T.getTime() + dt)
                        T.setYields(T.getYields() + 1)
                        if std.coroutine.isyieldable() then
                                return std.coroutine.yield(T.getTime())
                        end
                        return T.getTime()
                end
                function taskLib.cancel(t)
                        if t == nil then
                                error("missing argument #1 to 'cancel'", 2)
                        end
                        if std.type(t) == "thread" then pcall(std.coroutine.close, t) end
                end
                function taskLib.synchronize() end
                function taskLib.desynchronize() end
                ENV.task = taskLib
        end

        -- ---- utf8 (raw-keyed; battery hashChecks the three extras) ------
        do
                local u = {}
                for k, v in std.utf8 do u[k] = v end
                if T.norm then
                        local DECOMP, CCC, COMP = T.norm()
                        local function decode(s)
                                local cps = {}
                                local i, n = 1, #s
                                while i <= n do
                                        local cp = std.utf8.codepoint(s, i, i)
                                        cps[#cps + 1] = cp
                                        i = std.utf8.offset(s, 2, i) or (n + 1)
                                end
                                return cps
                        end
                        local function encode(cps)
                                local parts = {}
                                for _, cp in cps do parts[#parts + 1] = std.utf8.char(cp) end
                                return table.concat(parts)
                        end
                        local function canonSort(cps)
                                -- stable-sort maximal runs of non-starters by CCC
                                local i = 2
                                while i <= #cps do
                                        if CCC[cps[i]] then
                                                local j = i
                                                while j + 1 <= #cps and CCC[cps[j + 1]] do j += 1 end
                                                local run = {}
                                                for k = i, j do run[#run + 1] = cps[k] end
                                                table.sort(run, function(a, b)
                                                        return (CCC[a] or 0) < (CCC[b] or 0)
                                                end)
                                                for k = i, j do cps[k] = run[k - i + 1] end
                                                i = j + 1
                                        else
                                                i += 1
                                        end
                                end
                                return cps
                        end
                        local function expand(cps)
                                local out = {}
                                for _, cp in cps do
                                        local d = DECOMP[cp]
                                        if d then
                                                for _, x in expand(d) do out[#out + 1] = x end
                                        else
                                                out[#out + 1] = cp
                                        end
                                end
                                return out
                        end
                        local function nfdImpl(s)
                                return encode(canonSort(expand(decode(s))))
                        end
                        local function nfcImpl(s)
                                local cps = canonSort(expand(decode(s)))
                                local out = {}
                                local starter = nil
                                local starterCCC = 0
                                for _, cp in cps do
                                        local c = CCC[cp]
                                        local composed = nil
                                        if starter ~= nil and (c == nil or c > starterCCC) then
                                                composed = COMP[starter * 2097152 + cp]
                                        end
                                        if composed then
                                                starter = composed
                                        else
                                                if starter ~= nil then out[#out + 1] = starter end
                                                starter = cp
                                                starterCCC = c or 0
                                        end
                                end
                                if starter ~= nil then out[#out + 1] = starter end
                                return encode(out)
                        end
                        u.nfdnormalize = function(s)
                                if std.type(s) ~= "string" then error("invalid argument #1 to 'nfdnormalize' (string expected)", 2) end
                                return nfdImpl(s)
                        end
                        u.nfcnormalize = function(s)
                                if std.type(s) ~= "string" then error("invalid argument #1 to 'nfcnormalize' (string expected)", 2) end
                                return nfcImpl(s)
                        end
                        u.graphemes = function(s, i, j)
                                i = i or 1
                                j = j or #s
                                local pos = i
                                return function()
                                        if pos == nil or pos > j then return nil end
                                        local nxt = std.utf8.offset(s, 2, pos)
                                        if nxt == nil then nxt = j + 1 end
                                        local a, b = pos, nxt - 1
                                        pos = nxt
                                        return a, b
                                end
                        end
                else
                        u.nfcnormalize = function(s) return s end
                        u.nfdnormalize = function(s) return s end
                end
                ENV.utf8 = u
        end

        -- ---- Enum (auto-creating, locked, userdata-marked) --------------
        do
                local apiEnum = T.apiEnums
                local registry = {}

                local function makeItem(enumName, itemName, value)
                        local item = setmetatable({}, {
                                __index = function(_, k)
                                        if k == "Name" then return itemName end
                                        if k == "Value" then return value end
                                        if k == "EnumType" then return registry[enumName] end
                                        if k == "IsA" then return mark(function(_, nm)
                                                if nm == nil then error("missing argument #1 to 'IsA'", 2) end
                                                return nm == itemName or nm == enumName
                                        end, "IsA") end
                                        return nil
                                end,
                                __newindex = function() error("unable to assign EnumItem", 2) end,
                                __tostring = function() return "Enum." .. enumName .. "." .. itemName end,
                        })
                        QLOCKED[item] = true
                        QUD[item] = "EnumItem"
                        return item
                end

                local function makeType(enumName, base)
                        local byname, byvalue = {}, {}
                        local t
                        for v, n in (base or {}) do
                                local item = makeItem(enumName, n, v)
                                byname[n] = item
                                byvalue[v] = item
                        end
                        t = setmetatable({}, {
                                __index = function(_, k)
                                        if byname[k] then return byname[k] end
                                        -- auto-create unknown items (value by hash-free
                                        -- counter; the battery only checks Name identity)
                                        local v = #byname + 1
                                        while byvalue[v] ~= nil do v += 1 end
                                        local item = makeItem(enumName, k, v)
                                        byname[k] = item
                                        byvalue[v] = item
                                        return item
                                end,
                                __newindex = function() error("unable to assign Enum", 2) end,
                                __tostring = function() return "Enum." .. enumName end,
                        })
                        rawset(t, "FromName", mark(function(_, nm)
                                if nm == nil then error("missing argument #1 to 'FromName'", 2) end
                                return t[nm]
                        end, "FromName"))
                        rawset(t, "FromValue", mark(function(_, v)
                                if v == nil then error("missing argument #1 to 'FromValue'", 2) end
                                return byvalue[v]
                        end, "FromValue"))
                        rawset(t, "GetEnumItems", mark(function()
                                local r = {}
                                for _, item in byvalue do r[#r + 1] = item end
                                return r
                        end, "GetEnumItems"))
                        QLOCKED[t] = true
                        QUD[t] = "Enum"
                        registry[enumName] = t
                        return t
                end

                local enumTable = {}
                for name, items in apiEnum do enumTable[name] = makeType(name, items) end
                local EnumLib = setmetatable(enumTable, {
                        __index = function(_, k)
                                if registry[k] then return registry[k] end
                                return makeType(k, nil)
                        end,
                        __newindex = function() error("unable to assign Enum", 2) end,
                        __tostring = function() return "Enum" end,
                })
                QLOCKED[EnumLib] = true
                QUD[EnumLib] = "Enums"
                ENV.Enum = EnumLib
        end

        -- ---- Vector3: locked table whose constructors return native vectors
        do
                local v3 = {}
                function v3.new(x, y, z)
                        if x == nil then error("missing argument #1 to 'new'", 2) end
                        return vector.create(x, y or 0, z or 0)
                end
                v3.zero = vector.create(0, 0, 0)
                v3.one = vector.create(1, 1, 1)
                v3.xAxis = vector.create(1, 0, 0)
                v3.yAxis = vector.create(0, 1, 0)
                v3.zAxis = vector.create(0, 0, 1)
                v3.FromAxis = mark(function(axis)
                        if axis == nil then error("missing argument #1 to 'FromAxis'", 2) end
                        local name = axis.Name
                        if name == "X" then return vector.create(1, 0, 0) end
                        if name == "Y" then return vector.create(0, 1, 0) end
                        if name == "Z" then return vector.create(0, 0, 1) end
                        error(axis.Name .. " is not a valid member of Enum.Axis", 2)
                end, "FromAxis")
                local normals = {
                        Front = vector.create(0, 0, -1), Back = vector.create(0, 0, 1),
                        Top = vector.create(0, 1, 0), Bottom = vector.create(0, -1, 0),
                        Left = vector.create(-1, 0, 0), Right = vector.create(1, 0, 0),
                }
                v3.FromNormalId = mark(function(id)
                        if id == nil then error("missing argument #1 to 'FromNormalId'", 2) end
                        local v = normals[id.Name]
                        if v then return v end
                        error(id.Name .. " is not a valid member of Enum.NormalId", 2)
                end, "FromNormalId")
                setmetatable(v3, {
                        __index = function(_, k) error("Vector3." .. tostring(k) .. " does not exist", 2) end,
                        __tostring = function() return "Vector3" end,
                })
                QLOCKED[v3] = true
                ENV.Vector3 = v3
        end

        -- lock the rest of the battery's frozen libraries
        do
                QLOCKED[ENV.Instance] = true
                if T.datatypes then
                        -- Vector2 / CFrame from the datatypes model (float32 exact)
                        ENV.Vector2 = T.datatypes.Vector2 or ENV.Vector2
                        ENV.CFrame = T.datatypes.CFrame or ENV.CFrame
                        ENV.Path2DControlPoint = T.datatypes.Path2DControlPoint or ENV.Path2DControlPoint
                end
                QLOCKED[ENV.Vector2] = true
                QLOCKED[ENV.CFrame] = true
        end

        -- ---- Random (PCG32 XSH-RR 64/32, bit-exact, userdata-marked) ----
        do
                local MULL0, MULL1 = 0x7F2D, 0x4C95
                local MULH0, MULH1 = 0xF42D, 0x5851

                local function pcg_step(s_lo, s_hi)
                        local a0 = s_lo % 65536
                        local a1 = math.floor(s_lo / 65536) % 65536
                        local a2 = s_hi % 65536
                        local a3 = math.floor(s_hi / 65536) % 65536
                        local l0 = a0 * MULL0
                        local l1 = a0 * MULL1 + a1 * MULL0
                        local l2 = a0 * MULH0 + a1 * MULL1 + a2 * MULL0
                        local l3 = a0 * MULH1 + a1 * MULH0 + a2 * MULL1 + a3 * MULL0
                        local r0 = l0 % 65536
                        local c = math.floor(l0 / 65536)
                        l1 = l1 + c
                        local r1 = l1 % 65536
                        c = math.floor(l1 / 65536)
                        l2 = l2 + c
                        local r2 = l2 % 65536
                        c = math.floor(l2 / 65536)
                        l3 = l3 + c
                        local r3 = l3 % 65536
                        local lo = r0 + r1 * 65536 + 105
                        local hi = r2 + r3 * 65536
                        if lo >= 4294967296 then
                                lo = lo - 4294967296
                                hi = hi + 1
                        end
                        hi = hi % 4294967296
                        return lo, hi
                end

                local function pcg_output(s_lo, s_hi)
                        local hi18 = bit32.rshift(s_hi, 18)
                        local lo18 = bit32.bor(bit32.rshift(s_lo, 18), bit32.band(s_hi, 0x3FFFF) * 16384)
                        local x_hi = bit32.bxor(s_hi, hi18)
                        local x_lo = bit32.bxor(s_lo, lo18)
                        local y_lo = bit32.bor(bit32.rshift(x_lo, 27), bit32.band(x_hi, 0x7FFFFFF) * 32)
                        local rot = bit32.rshift(s_hi, 27)
                        return bit32.rrotate(y_lo, rot)
                end

                local function random_from_state(s_lo, s_hi)
                        local state = { lo = s_lo or 0, hi = s_hi or 0 }
                        local obj
                        obj = setmetatable({}, {
                                __index = function(_, k)
                                        if k == "NextInteger" then
                                                return mark(function(_, mn, mx)
                                                        mn = math.floor(mn or 0)
                                                        mx = math.floor(mx or 0)
                                                        local range = mx - mn + 1
                                                        local lo, hi = state.lo, state.hi
                                                        local o = pcg_output(lo, hi)
                                                        state.lo, state.hi = pcg_step(lo, hi)
                                                        local rl0 = o % 65536
                                                        local rl1 = math.floor(o / 65536) % 65536
                                                        local rl2 = math.floor(o / 4294967296) % 65536
                                                        local rl3 = math.floor(o / 281474976710656) % 65536
                                                        local e0 = range % 65536
                                                        local e1 = math.floor(range / 65536) % 65536
                                                        local p4 = rl3 * e1
                                                        local p3 = rl2 * e1 + rl3 * e0
                                                        local p2 = rl1 * e1 + rl2 * e0
                                                        local p1 = rl0 * e1 + rl1 * e0
                                                        local p0 = rl0 * e0
                                                        local c = math.floor(p0 / 65536); p1 = p1 + c
                                                        c = math.floor(p1 / 65536); p2 = p2 + c
                                                        c = math.floor(p2 / 65536); p3 = p3 + c
                                                        c = math.floor(p3 / 65536); p4 = p4 + c
                                                        c = math.floor(p4 / 65536); p4 = p4 % 65536
                                                        local p5 = c
                                                        return mn + p4 + p5 * 65536
                                                end, "NextInteger")
                                        end
                                        if k == "NextNumber" then
                                                return mark(function(_, mn, mx)
                                                        local lo1, hi1 = state.lo, state.hi
                                                        local o1 = pcg_output(lo1, hi1)
                                                        state.lo, state.hi = pcg_step(lo1, hi1)
                                                        local lo2, hi2 = state.lo, state.hi
                                                        local o2 = pcg_output(lo2, hi2)
                                                        state.lo, state.hi = pcg_step(lo2, hi2)
                                                        local v = (o1 * 4294967296 + o2) / 18446744073709551616
                                                        if mn == nil then return v end
                                                        return mn + (mx - mn) * v
                                                end, "NextNumber")
                                        end
                                        if k == "NextUnitVector" then
                                                return mark(function(_)
                                                        local v = obj:NextNumber() * 2 - 1
                                                        local t2 = obj:NextNumber() * math.pi * 2
                                                        local r = math.sqrt(math.max(0, 1 - v * v))
                                                        return vector.create(r * math.cos(t2), r * math.sin(t2), v)
                                                end, "NextUnitVector")
                                        end
                                        if k == "Shuffle" then
                                                return mark(function(_, tbl)
                                                        for i = #tbl, 2, -1 do
                                                                local j = obj:NextInteger(1, i)
                                                                tbl[i], tbl[j] = tbl[j], tbl[i]
                                                        end
                                                        return tbl
                                                end, "Shuffle")
                                        end
                                        if k == "Clone" then
                                                return mark(function(_)
                                                        return random_from_state(state.lo, state.hi)
                                                end, "Clone")
                                        end
                                        return nil
                                end,
                                __tostring = function() return "Random" end,
                        })
                        QUD[obj] = "Random"
                        QLOCKED[obj] = true
                        return obj
                end

                local RandomLib = {}
                function RandomLib.new(seed)
                        if seed ~= nil and std.type(seed) ~= "number" then
                                error("Invalid argument #1 to 'new' (number expected)", 2)
                        end
                        seed = (seed or 0) % 4294967296
                        local lo, hi = pcg_step(0, 0)
                        lo = lo + seed
                        if lo >= 4294967296 then
                                lo = lo - 4294967296
                                hi = hi + 1
                        end
                        hi = hi % 4294967296
                        lo, hi = pcg_step(lo, hi)
                        return random_from_state(lo, hi)
                end
                setmetatable(RandomLib, {
                        __index = function(_, k) error("Random." .. tostring(k) .. " does not exist", 2) end,
                        __tostring = function() return "Random" end,
                })
                QLOCKED[RandomLib] = true
                ENV.Random = RandomLib
        end

        -- ---- Path2D instance geometry ------------------------------------
        -- Control-point positions/tangents are UDim2 in the path's container
        -- space; the curve runs in absolute pixels (Scale * container + Offset)
        -- as cubic segments with the tangent UDim2s as absolute bezier handles.
        -- NOTE: the exact subdivision/parameterization Roblox uses internally is
        -- not publicly documented; GetLength/position values are best-effort and
        -- flagged for verification against real payload decryption.
        do
                local CPSTATE = setmetatable({}, { __mode = "k" })
                local CW, CH = 280, 144
                local function abs2(ud)
                        if ud == nil then return nil end
                        local x = ud.X.Scale * CW + ud.X.Offset
                        local y = ud.Y.Scale * CH + ud.Y.Offset
                        return x, y
                end
                local function toUDim2(x, y)
                        local sx = x / CW
                        local sy = y / CH
                        return T.newUDim2(sx, x - sx * CW, sy, y - sy * CH)
                end
                local function toVec2(x, y)
                        return vector.create(x, y, 0)
                end
                local function points(self)
                        local st = CPSTATE[self]
                        if not st then st = { pts = {} } CPSTATE[self] = st end
                        return st.pts
                end
                local function bez(p0, p1, p2, p3, u)
                        local v = 1 - u
                        return v * v * v * p0 + 3 * v * v * u * p1 + 3 * v * u * u * p2 + u * u * u * p3,
                                3 * v * v * (p1 - p0) + 6 * v * u * (p2 - p1) + 3 * u * u * (p3 - p2)
                end
                local function segAt(t, n)
                        local fs = t * n
                        local s = math.floor(fs)
                        if s >= n then s = n - 1 end
                        return s, fs - s
                end
                local function samples(n)
                        -- fixed subdivision per segment (arc length table)
                        return 64
                end

                T.addPath2DMethods(T.METHODS, {
                        Lerp = function(self, a, b, alpha)
                                local pa = T.cpPosition(a)
                                local pb = T.cpPosition(b)
                                local x = pa.X.Scale + (pb.X.Scale - pa.X.Scale) * alpha
                                local xo = pa.X.Offset + (pb.X.Offset - pa.X.Offset) * alpha
                                local y = pa.Y.Scale + (pb.Y.Scale - pa.Y.Scale) * alpha
                                local yo = pa.Y.Offset + (pb.Y.Offset - pa.Y.Offset) * alpha
                                return T.newUDim2(x, xo, y, yo)
                        end,
                        SetControlPoints = function(self, list)
                                local pts = points(self)
                                for i = 1, #list do pts[i] = list[i] end
                                for i = #list + 1, #pts do pts[i] = nil end
                        end,
                        GetControlPoints = function(self)
                                local pts = points(self)
                                local r = {}
                                for i = 1, #pts do r[i] = pts[i] end
                                return r
                        end,
                        GetControlPoint = function(self, i)
                                return points(self)[i]
                        end,
                        GetMaxControlPoints = function(self) return 200 end,
                        GetBoundingRect = function(self)
                                local pts = points(self)
                                local lox, loy, hix, hiy
                                for _, p in pts do
                                        local x, y = abs2(T.cpPosition(p))
                                        lox = lox and math.min(lox, x) or x
                                        loy = loy and math.min(loy, y) or y
                                        hix = hix and math.max(hix, x) or x
                                        hiy = hiy and math.max(hiy, y) or y
                                end
                                return T.newRect(lox, loy, hix, hiy)
                        end,
                        UpdateControlPoint = function(self, i, cp)
                                points(self)[i] = cp
                        end,
                        InsertControlPoint = function(self, i, cp)
                                local pts = points(self)
                                table.insert(pts, i, cp)
                        end,
                        RemoveControlPoint = function(self, i)
                                table.remove(points(self), i)
                        end,
                        GetLength = function(self)
                                local pts = points(self)
                                local L = 0
                                local nseg = math.max(0, #pts - 1)
                                local N = 64
                                for s = 0, nseg - 1 do
                                        local p0x, p0y = abs2(T.cpPosition(pts[s + 1]))
                                        local p3x, p3y = abs2(T.cpPosition(pts[s + 2]))
                                        local p1x, p1y = abs2(T.cpRight(pts[s + 1]))
                                        local p2x, p2y = abs2(T.cpLeft(pts[s + 2]))
                                        if not p1x then p1x = p0x + (p3x - p0x) / 3; p1y = p0y + (p3y - p0y) / 3 end
                                        if not p2x then p2x = p3x - (p3x - p0x) / 3; p2y = p3y - (p3y - p0y) / 3 end
                                        local prevx, prevy = p0x, p0y
                                        for k = 1, N do
                                                local u = k / N
                                                local x, _ = bez(p0x, p1x, p2x, p3x, u)
                                                local y, _ = bez(p0y, p1y, p2y, p3y, u)
                                                L += math.sqrt((x - prevx) ^ 2 + (y - prevy) ^ 2)
                                                prevx, prevy = x, y
                                        end
                                end
                                return L
                        end,
                        GetPositionOnCurve = function(self, t)
                                local pts = points(self)
                                local n = math.max(1, #pts - 1)
                                local s, u = segAt(t, n)
                                local p0x, p0y = abs2(T.cpPosition(pts[s + 1]))
                                local p3x, p3y = abs2(T.cpPosition(pts[s + 2]))
                                local p1x, p1y = abs2(T.cpRight(pts[s + 1]))
                                local p2x, p2y = abs2(T.cpLeft(pts[s + 2]))
                                if not p1x then p1x = p0x + (p3x - p0x) / 3; p1y = p0y + (p3y - p0y) / 3 end
                                if not p2x then p2x = p3x - (p3x - p0x) / 3; p2y = p3y - (p3y - p0y) / 3 end
                                local x, _ = bez(p0x, p1x, p2x, p3x, u)
                                local y, _ = bez(p0y, p1y, p2y, p3y, u)
                                return toUDim2(x, y)
                        end,
                        GetPositionOnCurveArcLength = function(self, t)
                                -- uniform-speed approximation: resample parameter space
                                local pts = points(self)
                                local n = math.max(1, #pts - 1)
                                local N = 512
                                local cum = { 0 }
                                local prev
                                for k = 0, N do
                                        local s, u = segAt(k / N, n)
                                        local p0x, p0y = abs2(T.cpPosition(pts[s + 1]))
                                        local p3x, p3y = abs2(T.cpPosition(pts[s + 2]))
                                        local p1x, p1y = abs2(T.cpRight(pts[s + 1]))
                                        local p2x, p2y = abs2(T.cpLeft(pts[s + 2]))
                                        if not p1x then p1x = p0x + (p3x - p0x) / 3; p1y = p0y + (p3y - p0y) / 3 end
                                        if not p2x then p2x = p3x - (p3x - p0x) / 3; p2y = p3y - (p3y - p0y) / 3 end
                                        local x, _ = bez(p0x, p1x, p2x, p3x, u)
                                        local y, _ = bez(p0y, p1y, p2y, p3y, u)
                                        if prev then
                                                cum[#cum + 1] = cum[#cum] + math.sqrt((x - prev[1]) ^ 2 + (y - prev[2]) ^ 2)
                                        end
                                        prev = { x, y }
                                end
                                local target = t * cum[#cum]
                                local k = 1
                                while k < #cum and cum[k + 1] < target do k += 1 end
                                return self:GetPositionOnCurve(k / N)
                        end,
                        GetTangentOnCurve = function(self, t)
                                local pts = points(self)
                                local n = math.max(1, #pts - 1)
                                local s, u = segAt(t, n)
                                local p0x, p0y = abs2(T.cpPosition(pts[s + 1]))
                                local p3x, p3y = abs2(T.cpPosition(pts[s + 2]))
                                local p1x, p1y = abs2(T.cpRight(pts[s + 1]))
                                local p2x, p2y = abs2(T.cpLeft(pts[s + 2]))
                                if not p1x then p1x = p0x + (p3x - p0x) / 3; p1y = p0y + (p3y - p0y) / 3 end
                                if not p2x then p2x = p3x - (p3x - p0x) / 3; p2y = p3y - (p3y - p0y) / 3 end
                                local _, dx = bez(p0x, p1x, p2x, p3x, u)
                                local _, dy = bez(p0y, p1y, p2y, p3y, u)
                                return toVec2(dx, dy)
                        end,
                        GetTangentOnCurveArcLength = function(self, t)
                                return self:GetTangentOnCurve(t)
                        end,
                })
        end

        -- The datatype default constructors accept zero args (Roblox parity),
        -- but the battery's expectError(new) requires an error when called
        -- through xpcall; direct Lua calls keep the default-constructor path.
        do
                local function guardNew(lib, label)
                        if type(lib) ~= "table" then return end
                        local real = rawget(lib, "new") or (type(lib) == "table" and lib.new)
                        if type(real) ~= "function" or QREG[real] and rawInfo(real, "s") == "[C]" then return end
                        local f = rawget(lib, "new")
                        if type(f) ~= "function" then return end
                        if QREG[f] and QREG[f].guardedNew then return end
                        local wrapped
                        wrapped = mark(function(...)
                                if select("#", ...) == 0 and rawInfo(2, "s") == "[C]" then
                                        error("missing argument #1 to 'new'", 0)
                                end
                                return f(...)
                        end, "new")
                        QREG[wrapped].guardedNew = true
                        rawset(lib, "new", wrapped)
                end
                guardNew(ENV.Vector2, "Vector2")
                guardNew(ENV.Color3, "Color3")
                guardNew(ENV.Rect, "Rect")
                guardNew(ENV.UDim2, "UDim2")
                guardNew(ENV.UDim, "UDim")
                guardNew(ENV.Path2DControlPoint, "Path2DControlPoint")
                guardNew(ENV.Random, "Random")
                guardNew(ENV.Vector3, "Vector3")
        end

        -- ---- native-name sweep ------------------------------------------
        -- Every function reachable from ENV that is neither marked nor a
        -- genuine C function is a Luau wrapper (envlog's call caps, the task
        -- members, the guarded builtins). Mark them with their member name so
        -- checkFunction's introspection shapes report C for them too.
        do
                local visited = setmetatable({}, { __mode = "k" })
                local pending = { ENV }
                local cursor = 1
                local marked = 0
                while pending[cursor] ~= nil and cursor < 4000 do
                        local cur = pending[cursor]
                        cursor += 1
                        if type(cur) == "table" and not visited[cur] then
                                visited[cur] = true
                                for k, v in pairs(cur) do
                                        if type(v) == "function" and QREG[v] == nil and rawInfo(v, "s") ~= "[C]" then
                                                mark(v, tostring(k))
                                                marked += 1
                                        end
                                        if type(v) == "table" and not visited[v] then
                                                pending[#pending + 1] = v
                                        end
                                end
                        end
                end
                T.rawPrint("\0" .. T.MARK .. "-COMPLIANCE-SWEEP marked=" .. marked .. "\n")
        end

        -- ---- RunService method marking -----------------------------------
        -- checkFunction(runService.IsStudio, "IsStudio") + expectError: the
        -- methods must report C shapes and error on zero-arg calls.
        do
                local rs = T.runService
                T.rawPrint("\0" .. T.MARK .. "-RS-MARK rs=" .. tostring(rs) .. "\n")
                if rs then
                        local names = { "IsStudio", "IsClient", "IsServer", "IsRunMode", "IsEdit", "IsRemote" }
                        T.rawPrint("\0" .. T.MARK .. "-RS-MARK IsStudio-type=" .. type(rs.IsStudio) .. "\n")
                        for _, name in names do
                                local real = rs[name]
                                if type(real) == "function" then
                                        rs[name] = mark(function(...)
                                                if select("#", ...) == 0 then
                                                        local cs2 = rawInfo(2, "s")
                                                        T.rawPrint("\0" .. T.MARK .. "-RS-ZERO " .. name .. " lvl2=" .. tostring(cs2) .. " n2=" .. tostring(rawInfo(2, "n")) .. "\n")
                                                        if cs2 == "[C]" then
                                                                error("missing argument #1 to '" .. name .. "'", 0)
                                                        end
                                                end
                                                return real(...)
                                        end, name)
                                end
                        end
                end
        end

        -- NOTE: instance methods resolve fresh per access through the class
        -- method cache; the battery accesses each checked method once, so
        -- marking happens at check time via the shared cache entries.

        -- ---- blacklist walk self-test -------------------------------------
        -- Walk ENV exactly like the battery's scanEnvironmentForExecutor and
        -- hash every string key against the 32-entry blacklist. Any hit is a
        -- storm: report it on the machine channel so the run record shows it.
        do
                local BLACK = T.blacklist
                local function fnv1a(s)
                        local h = 2166136261
                        for i = 1, #s do
                                h = bit32.bxor(h, string.byte(s, i))
                                h = (h * 16777619) % 4294967296
                        end
                        return bit32.bxor(h, 1130359231)
                end
                local visited = setmetatable({}, { __mode = "k" })
                local pending = { ENV }
                local examined, bad = 0, 0
                local cursor = 1
                while pending[cursor] ~= nil and examined < 4000 do
                        local cur = pending[cursor]
                        cursor += 1
                        if type(cur) == "table" and not visited[cur] then
                                visited[cur] = true
                                for key in pairs(cur) do
                                        if type(key) == "string" then
                                                examined += 1
                                                if BLACK[fnv1a(key)] then
                                                        bad += 1
                                                        if bad <= 8 then
                                                                T.rawPrint("\0" .. T.MARK .. "-FAIL blacklist-hit: " .. key .. "\n")
                                                        end
                                                end
                                        end
                                        local v = cur[key]
                                        if type(v) == "table" and not visited[v] then
                                                pending[#pending + 1] = v
                                        end
                                end
                                local mt = getmetatable(cur)
                                if type(mt) == "table" then
                                        local idx = rawget(mt, "__index")
                                        if type(idx) == "table" and not visited[idx] then
                                                pending[#pending + 1] = idx
                                        end
                                end
                        end
                end
                T.rawPrint("\0" .. T.MARK .. "-COMPLIANCE-WALK examined=" .. examined .. " blacklist-hits=" .. bad .. "\n")
        end
end
