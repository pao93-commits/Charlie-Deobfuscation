--[[
        Deobfuscated reconstruction of a Fulcrum-protected Luau script
        ================================================================

        Original file : "0e11fb40f3cfd3d0.txt" (551,401 bytes)
        Protection    : Fulcrum obfuscator [ https://polsec.net ]
                        (control-flow flattening VM, 4 LCG stream-cipher string
                        decoders, opaque predicates, register-shuffle plumbing,
                        nested payload layers)
        Identified as : PolSec whitelist/session LOADER (a DRM stub, not end-user
                        functionality).  Script id  = 0e11fb40f3cfd3d0
                        License id  = 02fe5b87bb1efe24
                        The real protected payload is NOT inside this file - it is
                        served by https://api.polsec.net after license validation.

        Reconstruction method (all claims below were verified by emulation):
          1. The file was executed under the Luau CLI with instrumentation:
             statement-level probes over all 909 statement fragments of the
             flattened VM, spies wrapped around the four string decoders, and
             logging of every environment read/write and every built-in call.
          2. The live path executes exactly 1,112 VM states (51 outer dispatch
             rounds + one nested-layer hand-off).  Every statement below that is
             marked [VERIFIED] was observed to execute in that run.
          3. Opaque predicates (m[209]==501810, m[220], m[99], ...) were folded to
             their constant results; pure register-shuffle plumbing was dropped.
          4. Sections marked [INFERRED] belong to the authenticated session layer,
             which cannot execute without PolSec's server; their structure is
             reconstructed from the decoded string table and VM state fields.

        Runtime note: this loader targets *exploit-executor* environments
        (getgenv / request / http_request).  Under plain Roblox the transport
        chain is nil and it fails closed with the warning below (as traced).
]]

-- =============================================================================
-- 1. DECODED STRING TABLE  [VERIFIED]
--    Every string below was recovered from the encrypted byte tables at runtime.
--    Provenance (decoder / keys / seed) is listed in the appendix at the bottom.
-- =============================================================================

local STR = {
        -- bootstrap
        format      = "format",
        warning     = "Polsec is a Lua whitelisting service, and attempting to deobfuscate, reverse-engineer, or otherwise bypass its protections is against the service\u{2019}s Terms of Service. Continuing to do so could potentially get the owner or other involved parties in trouble, including account or service consequences. Stop attempting to deobfuscate or bypass Polsec and leave the protected code alone.",
        loaded      = "Loaded",
        isLoaded    = "IsLoaded",
        type        = "type",
        getfenv     = "getfenv",
        getmetatable = "getmetatable",
        print       = "print",
        polsecNS    = "PolSec",
        fingerprint = "3d11f28bc936d772710b7559b531e3f4c4e8183feeda216be9fe5f52bdbf9cae", -- 64-hex integrity/session hash
        getgenv     = "getgenv",
        licensePair = "02fe5b87bb1efe24:0e11fb40f3cfd3d0", -- <license>:<script>
        game        = "game",
        stringLib   = "string",
        waitEvent   = "Wait",
        trialKey    = "trial",
        globalTbl   = "_G",
        scriptKey   = "script_key",

        -- executor fingerprinting
        __newindex  = "__newindex",
        __index     = "__index",
        requestBound = "requestBound",
        nativeRequest = "nativeRequest",
        httpRequest = "http_request",
        http        = "http",
        request     = "request",
        identifyexecutor = "identifyexecutor",
        isnewcclosure = "isnewcclosure",
        isfunctionhooked = "isfunctionhooked",
        setfenv     = "setfenv",
        setmetatable = "setmetatable",
        exec_Hydrogen = "Hydrogen",
        exec_Delta    = "Delta",
        exec_Cryptic  = "Cryptic",
        exec_Xeno     = "Xeno",
        exec_Basalt   = "Basalt",
        exec_Velocity = "Velocity",
        exec_Solara   = "Solara",
        exec_SkibX    = "SkibX",
        exec_Pluto    = "Pluto",
        exec_Real     = "Real",

        -- session state machine fields
        session     = "session",
        setup       = "setup",
        authSent    = "authSent",
        acks        = "acks",
        inflight    = "inflight",
        answered    = "answered",
        reported    = "reported",
        allocation  = "allocation",
        last        = "last",
        gone        = "gone",
        terminal    = "terminal",
        restart     = "restart",
        big         = "big",
        gui         = "gui",
        encodeCache = "encodeCache",
        hash        = "hash",
        consts      = "consts",
        r1          = "R1",
        r2          = "R2",
        f2          = "F2",
        l2          = "l2",
        l4          = "l4",
        c           = "c",
        b           = "b",
        d           = "d",
        n           = "n",
        a           = "a",
        e           = "e",

        -- networking
        players     = "Players",
        localPlayer = "LocalPlayer",
        kick        = "Kick",
        getService  = "GetService",
        httpService = "HttpService",
        task        = "task",
        spawn       = "spawn",
        wait        = "wait",
        delay       = "delay",
        library_yield = "yield",
        coroutine   = "coroutine",
        wrap        = "wrap",
        pcall       = "pcall",
        pairs       = "pairs",
        tonumber    = "tonumber",
        os          = "os",
        clock       = "clock",
        warn        = "warn",
        loadstring  = "loadstring",

        -- session request
        methodGet   = "GET",
        statusCode  = "StatusCode",
        url         = "Url",
        method      = "Method",
        body        = "Body",
        sessionUrl  = "https://api.polsec.net/loader/session/",
        socketFlag  = "?socket=1",
        slash       = "/",
        jsonDecode  = "JSONDecode",
        jsonEncode  = "JSONEncode",

        -- runtime socket channel  [RECOVERED from runtime decode trace]
        runtimeHttpUrl  = "https://api.polsec.net/runtime/socket/http",
        runtimeDiagUrl  = "https://api.polsec.net/runtime/socket/diagnostic",
        contentType     = "Content-Type",
        appJson         = "application/json",

        -- messages
        unableToConnect = "PolSec: unable to connect. Please execute again.",
}

-- =============================================================================
-- 2. ORIGINAL STRING DECODERS  (reference)
--    The obfuscated file ships four variants of the same LCG stream cipher.
--    Per byte i:  P = (P*kH + kV) % 2^24
--                 mask = P + (P//256 + kN) * (P//65536 + kL) * kG
--                 out[i] = (b[i] <op> mask) * kR  (mod 256)
--                 P = P + b[i] * kI
--    Operation order is preserved exactly (Luau doubles; results are
--    bit-identical to the original implementation, chunking included).
-- =============================================================================

local function decodeK(bytes, keys, seed) -- out = ((b - mask) * k2) % 256
        local P = seed
        local out = table.create(#bytes)
        for i = 1, #bytes do
                P = (P * keys[7] + keys[3]) % 16777216
                local s1 = P // 256
                local s2 = P // 65536
                local mask = P + (s1 + keys[1]) * (s2 + keys[4]) * keys[6]
                out[i] = ((bytes[i] - mask) * keys[2]) % 256
                P = P + bytes[i] * keys[5]
        end
        return string.char(table.unpack(out, 1, #bytes))
end

local function decodeAf(bytes, keys, seed) -- out = (b * k3 - mask) % 256
        local P = seed
        local out = table.create(#bytes)
        for i = 1, #bytes do
                P = (P * keys[4] + keys[1] * keys[4]) % 16777216
                local s1 = P // 256
                local s2 = P // 65536
                local mask = P + (s2 + keys[6]) * (s1 + keys[2]) * keys[5]
                out[i] = (bytes[i] * keys[3] - mask) % 256
                P = P + bytes[i] * keys[7]
        end
        return string.char(table.unpack(out, 1, #bytes))
end

local function decodeAb(bytes, keys, seed) -- out = ((b + mask) * k1) % 256
        local P = seed
        local out = table.create(#bytes)
        for i = 1, #bytes do
                P = (P * keys[6] - keys[7]) % 16777216
                local s1 = P // 256
                local s2 = P // 65536
                local mask = P + (s2 + keys[2]) * (s1 + keys[5]) * keys[4]
                out[i] = ((bytes[i] + mask) * keys[1]) % 256
                P = P + bytes[i] * keys[3]
        end
        return string.char(table.unpack(out, 1, #bytes))
end

local function decodeAg(bytes, keys, seed) -- out = (b * k3 + mask) % 256
        local P = seed
        local out = table.create(#bytes)
        for i = 1, #bytes do
                P = (P * keys[7] - keys[4] * keys[7]) % 16777216
                local s1 = P // 256
                local s2 = P // 65536
                local mask = P + (s2 + keys[2]) * (s1 + keys[6]) * keys[5]
                out[i] = (bytes[i] * keys[3] + mask) % 256
                P = P + bytes[i] * keys[1]
        end
        return string.char(table.unpack(out, 1, #bytes))
end

-- =============================================================================
-- 3. THE LOADER  (reconstructed control flow)
-- =============================================================================

local env = getfenv() -- [VERIFIED] the VM caches getfenv() and indexes every
                      -- built-in and global by decoded name through this table

local envGet, envSet = env, env

-- ---- 3a. bootstrap ----------------------------------------------------------
-- [VERIFIED] default license key: `script_key` is looked up in the global
-- environment; when absent it is initialised to "trial".
if envGet[STR.scriptKey] == nil then
        envSet[STR.scriptKey] = STR.trialKey
end

-- [VERIFIED call; wait shape inferred from STR.loaded/STR.waitEvent]
-- the loader refuses to continue until the game has finished loading.
if not game:IsLoaded() then
        game.Loaded:Wait()
end

-- [VERIFIED] publish the tamper-warning into the PolSec namespace.  The VM
-- fetches the namespace container via getgenv() (executor shared env; falls
-- back to _G where getgenv is unavailable) and stores the warning under
-- env["PolSec"].  The license:script pair and integrity hash are decoded next
-- to it and kept for the session handshake.
local genvFn = envGet[STR.getgenv]
local polsecNS = (typeof(genvFn) == "function" and genvFn()) or envGet[STR.globalTbl]
polsecNS[STR.polsecNS] = STR.warning

-- ---- 3b. executor fingerprinting / anti-tamper  -----------------------------
-- [VERIFIED string set; branch structure inferred]
-- The loader probes the environment for the exploit globals below, asks
-- identifyexecutor() for its name, and checks the hook-detection primitives.
-- Results feed the session handshake (the decoded names are the exact keys of
-- the fingerprint table sent to PolSec).
local fingerprint = {
        [STR.request]      = envGet[STR.request],
        [STR.httpRequest]  = envGet[STR.httpRequest],
        [STR.http]         = envGet[STR.http],
        [STR.nativeRequest] = envGet[STR.nativeRequest],
        [STR.requestBound] = envGet[STR.requestBound],
        [STR.identifyexecutor] = envGet[STR.identifyexecutor],
        [STR.isnewcclosure] = envGet[STR.isnewcclosure],
        [STR.isfunctionhooked] = envGet[STR.isfunctionhooked],
        [STR.setfenv]      = envGet[STR.setfenv],
        [STR.__index]      = STR.__index,
        [STR.__newindex]   = STR.__newindex,
}
local executorNames = {
        STR.exec_Hydrogen, STR.exec_Delta, STR.exec_Cryptic, STR.exec_Xeno,
        STR.exec_Basalt, STR.exec_Velocity, STR.exec_Solara, STR.exec_SkibX,
        STR.exec_Pluto, STR.exec_Real,
}

-- session state machine fields (decoded in one batch; [VERIFIED] as strings,
-- [INFERRED] as table layout)
local sessionState = {
        [STR.session] = nil, -- socket handle once connected
        [STR.setup] = false,
        [STR.authSent] = false,
        [STR.acks] = {},
        [STR.inflight] = {},
        [STR.answered] = false,
        [STR.reported] = false,
        [STR.allocation] = nil,
        [STR.last] = nil,
        [STR.gone] = false,
        [STR.terminal] = false,
        [STR.restart] = false,
        [STR.big] = nil,
        [STR.gui] = nil,
        [STR.encodeCache] = {},
        [STR.hash] = STR.fingerprint,
        [STR.consts] = STR.licensePair,
}

-- ---- 3c. session connection  ------------------------------------------------
-- [VERIFIED] HTTP transport selection: HttpService is fetched first (used for
-- JSONDecode), then the exploit request globals are probed in this order:
-- request -> http_request -> http(.request / requestBound / nativeRequest).
-- [RECOVERED] request table captured at runtime (harness trace, REQ-KEYS 1):
--   { Method = "GET", Url = "https://api.polsec.net/loader/session/
--       02fe5b87bb1efe24/0e11fb40f3cfd3d0?socket=1" }
-- The table has EXACTLY two keys: no Headers, no Body, nothing else.
-- [RECOVERED] id-path = license id .. "/" .. script id (both decoded strings,
--   in this order, separated by STR.slash).
-- [VERIFIED] response handling reads StatusCode, then JSONDecode on Body.
local httpService = game:GetService(STR.httpService) -- [VERIFIED call]

local function buildSessionRequest()
        local req = {}
        req[STR.method] = STR.methodGet
        req[STR.url] = STR.sessionUrl
                .. "02fe5b87bb1efe24"   -- license id  (decoder ab, seed 9587724)
                .. STR.slash
                .. "0e11fb40f3cfd3d0"   -- script id   (decoder K,  seed 5548448)
                .. STR.socketFlag
        return req -- [RECOVERED] no Body key, no Headers key in the captured table
end

-- ---- 3d. runtime socket transport  [RECOVERED by harness capture] ----------
-- After the session JSON is decoded the loader opens its message channel over
-- plain HTTP long-polling (NOT websocket.connect - the global websocket is
-- never touched in the traced run):
--
--   POST https://api.polsec.net/runtime/socket/http
--     Headers = { ["Content-Type"] = "application/json" }   -- only header
--     Body    = JSONEncode(session fields mirrored + license/script + state)
--
-- captured example body (mock session {"a":9,"b":"sig"}):
--   {"a":"9","c":{},"b":"sig","d":{"a":0,"c":0,"b":1,"e":{"a":
--    "02fe5b87bb1efe24","d":"sig","c":"9","b":"0e11fb40f3cfd3d0"},"d":1}}
--
-- The empty response {} leaves the loader polling; on connect failure it
-- reports once to the diagnostic endpoint:
--   POST https://api.polsec.net/runtime/socket/diagnostic
--   Body {"a":"<license>","k":"connection","c":"R1","b":"<script>",
--         "e":"<session field a>","d":"connect","g":<computed hash>,"f":<last status>}
-- then warn(unableToConnect) and return nil.
-- [INFERRED] the payload handed to loadstring arrives as a message on this
-- socket channel (field names allocation/big/gui/terminal/restart describe
-- message classes); the real server response is required to confirm which.

local function pickTransport()
        -- [VERIFIED order of probes; each read is env[name]]
        local t = envGet[STR.request]
        if t == nil then
                t = envGet[STR.httpRequest]
        end
        if t == nil then
                local http = envGet[STR.http]
                t = (http ~= nil and (http[STR.request] or http[STR.requestBound])) or nil
        end
        return t
end

-- [VERIFIED] exactly 3 connection attempts with task.wait(1) and task.wait(2)
-- between them; each attempt is wrapped in pcall and rebuilds the request.
local connected = false
local sessionData = nil
for attempt = 1, 3 do
        local req = buildSessionRequest()
        local transport = pickTransport()
        local ok, err = pcall(function()
                -- [VERIFIED] this call is what raised "attempt to call a nil value"
                -- in the traced run (no exploit transport available)
                local resp = transport(req)
                if resp[STR.statusCode] == 200 then
                        sessionData = httpService[STR.jsonDecode](httpService, resp[STR.body])
                        connected = true
                end
        end)
        if connected then
                break
        end
        if attempt < 3 then
                task.wait(attempt) -- 1s, then 2s  [VERIFIED]
        end
end

-- ---- 3d. failure path  [VERIFIED] -------------------------------------------
-- On final failure the loader spawns a session-monitor closure, warns on the
-- main path, and returns nil - the module produces no functionality of its own.
if not connected then
        task.spawn(function()
                -- [INFERRED] reconnect/monitor closure; the decoded Kick/LocalPlayer/
                -- Players strings belong to escalation branches of this layer.
        end)
        warn(STR.unableToConnect) -- [VERIFIED] fires on the main path, not inside spawn
        return nil
end

-- ---- 3e. authenticated session layer  [partially RECOVERED] ----------------
-- Corrected by runtime capture + staged-response sweeps (seq1/seq2 harness runs):
--   * NO websocket is used. The "socket" is an HTTP long-poll channel:
--     POST https://api.polsec.net/runtime/socket/http, Content-Type
--     application/json, bodies JSON-encoded envelopes of the session state.
--   * ONLY THREE endpoints exist in the entire binary (all with decoder
--     provenance): the session GET, /runtime/socket/http, and
--     /runtime/socket/diagnostic.  There is no other data ingress, so the
--     loadstring source MUST arrive over one of these - by elimination and by
--     structure, over the long-poll responses.
--   * Message processor (probed, VM register-file evidence):
--       - type-checks the response envelope ("table" in reg 25)
--       - scans message classes; "gone" observed live in reg 11 (session-expiry
--         class); allocation/big/gui/terminal/restart present in the string set
--       - timing via os.clock + math.min (reg 13/15/18, observed 0.96 window)
--       - THREE integrity comparisons per cycle against key "c", expected value
--         held in reg 22, which is a PARAMETER (eX) threaded from the outer VM
--         layer (probe 21657) - i.e. seeded by genuine session state
--       - hash primitives R1/R2/F2/l2/l4 + consts + encodeCache compute/verify
--         values (diagnostic body shows "c":"R1","g":<computed hash>)
--   * 21 synthetic message shapes (dicts, arrays, strings, class names in 4
--     field positions, envelope mirrors) ALL rejected: gate returns false and
--     the machine polls again; after 7 cycles it reports to the diagnostic
--     endpoint and warn(unableToConnect).  The gate never opened offline.
--   * auth (authSent) carries the fingerprint hash (3d11f28...) and the
--     license:script pair (02fe5b87bb1efe24:0e11fb40f3cfd3d0).
--   * messages tracked per id (inflight/answered/acks/last), large payloads
--     chunked ("big"), allocation/terminal/restart control lifecycle, "gui"
--     drives user-visible states; payload compiled with loadstring (hook
--     installed would capture its argument - never fired in any offline run).
-- Not recovered offline (requires genuine server conversation): the eX/expected
-- derivation and the R1/R2/F2/l2/l4 signature math - the gate is keyed to
-- session state, by design no fabricated message satisfies it.

return nil -- [VERIFIED] module returns nil when the session cannot be opened

--[[ ========================================================================
APPENDIX A - string provenance (decoder, seed, keys) for every decoded string
--------------------------------------------------------------------------
ag  seed=3947505   keys=[3701,125,43,928237,221,29,1836457]          warning (384 B)
K   seed=1039311   keys=[33,77,1881425,29,53075,135,2292857]         Loaded
ab  seed=8992420   keys=[185,83,53111,65,123,47473,1133885]          IsLoaded
ab  seed=7038764   keys=[235,183,56613,237,121,265373,2227441]       type
K   seed=16024219  keys=[107,179,2751899,245,20479,77,387025]        getfenv
K   seed=16072409  keys=[255,129,2371837,61,34247,243,3630277]       getmetatable
ag  seed=5082081   keys=[64441,217,187,545701,125,227,3611349]       print
ab  seed=312836    keys=[105,199,51841,237,65,2884813,225667]        PolSec
af  seed=12576586  keys=[2666533,53,19,2538825,79,137,51729]         fingerprint hash
af  seed=6341699   keys=[1066255,5,91,992249,181,79,45771]           getgenv
ab  seed=2402040   keys=[119,241,38911,19,183,1416013,1517583]       license:script pair
af  seed=6981183   keys=[1496569,241,73,3837493,67,57,3979]          game
K   seed=3981851   keys=[79,117,3325307,93,29619,239,1356065]        string
K   seed=16679414  keys=[85,51,660921,9,6325,255,3763069]            Wait
af  seed=14088154  keys=[547547,193,115,1649705,157,131,30777]       trial
ab  seed=9278946   keys=[201,17,28237,119,53,3196181,951173]         _G
ag  seed=7871571   keys=[5237,131,9,3456191,207,191,1534573]         script_key
K   seed=16204749  keys=[231,201,801219,65,12961,217,1556961]        Hydrogen
K   seed=4892450   keys=[121,109,3948711,179,435,245,3550081]        __newindex
ag  seed=5538106   keys=[35341,101,215,3473181,11,155,1005201]       requestBound
ab  seed=14334625  keys=[13,47,22745,1,7,1038513,371375]             Delta
K   seed=5548448   keys=[59,23,2376345,187,4311,245,2171797]         0e11fb40f3cfd3d0
K   seed=939158    keys=[157,61,21623,179,63783,51,3453913]          encodeCache
K   seed=14448815  keys=[181,175,3156391,21,58805,203,2081093]       hash
K   seed=12826355  keys=[131,159,2635727,109,30643,19,2847673]       b
af  seed=11545146  keys=[43019,195,113,1693553,149,231,16473]        l2
ag  seed=8376794   keys=[61595,161,175,1947013,13,73,1580805]        isnewcclosure
af  seed=10586830  keys=[2439555,63,193,3127025,147,151,32447]       d
af  seed=6723495   keys=[3656407,103,225,3595261,109,51,41451]       session
ag  seed=9051744   keys=[37569,209,69,229189,117,135,2466129]        Cryptic
ag  seed=3923809   keys=[51631,81,195,117955,149,55,3015161]         Xeno
af  seed=808025    keys=[3378805,15,145,663261,79,53,58079]          nativeRequest
ag  seed=1116120   keys=[2973,135,113,2245855,85,125,1578997]        send
af  seed=14769471  keys=[8449,237,91,483073,209,123,62637]           setfenv
ab  seed=11278934  keys=[97,37,56173,113,61,2898497,1173781]         R2
af  seed=2880084   keys=[2987197,219,107,1835013,69,85,28939]        pcall
K   seed=4082711   keys=[3,207,1831733,83,24307,53,3479605]          consts
K   seed=330579    keys=[53,3,432231,31,44599,229,2091449]           restart
ag  seed=4032365   keys=[62823,31,89,939131,55,217,3000989]          Basalt
ag  seed=2133054   keys=[61593,181,219,1487565,191,183,2943949]      setmetatable
ab  seed=4157198   keys=[159,43,45567,139,189,22885,2071505]         loadstring
K   seed=4076740   keys=[29,251,1392241,147,50077,203,3799353]       Players
af  seed=11994689  keys=[724927,73,195,3608833,61,39,54801]          pairs
ag  seed=10227863  keys=[44051,47,97,2284723,27,171,1677493]         Velocity
ag  seed=8471855   keys=[62245,75,159,2417093,43,169,2004061]        a
af  seed=12593219  keys=[1212187,53,213,365473,105,131,26163]        identifyexecutor
ab  seed=10698103  keys=[193,149,27995,127,63,3667101,2786307]       wrap
af  seed=787310    keys=[2672981,101,251,12213,181,223,10585]        Solara
af  seed=5464126   keys=[2981731,235,219,3406789,211,79,41373]       e
ag  seed=9059639   keys=[61911,29,201,2457411,31,165,2654213]        __index
K   seed=16159028  keys=[199,159,2215843,45,29755,165,3589057]       SkibX
ab  seed=7674608   keys=[143,129,30097,71,255,1964185,1808907]       http_request
K   seed=8024520   keys=[149,139,53451,15,34339,29,3343097]          LocalPlayer
ab  seed=5213206   keys=[65,187,27453,31,81,986949,331157]           yield
K   seed=7622994   keys=[37,43,1027291,67,20317,249,1513541]         Pluto
af  seed=7710520   keys=[3495561,227,225,1472853,199,223,64781]      http
ag  seed=4992243   keys=[26533,179,173,3869435,139,123,2750489]      request
ab  seed=1684111   keys=[41,197,49197,99,105,593897,309259]          isfunctionhooked
ab  seed=79255     keys=[251,51,5975,167,63,3058553,2452749]         Real
ab  seed=9587724   keys=[51,141,49049,167,111,3995041,1960887]       02fe5b87bb1efe24
ab  seed=272692    keys=[43,237,15841,63,207,1510985,2431143]        GetService
ab  seed=3127377   keys=[167,251,52057,85,153,2270805,270921]        coroutine
ag  seed=7362335   keys=[3509,95,75,618891,139,109,675605]           Kick
ab  seed=9269415   keys=[197,105,24759,51,95,3245889,3424931]        l4
ab  seed=2574417   keys=[79,113,62511,145,189,2069261,319553]        warn
K   seed=2881635   keys=[191,131,2795199,233,7947,93,2564245]        task
K   seed=16583651  keys=[169,211,2303463,77,30243,223,1479025]       HttpService
ag  seed=5727093   keys=[10841,3,251,591771,177,165,1344789]         acks
ab  seed=11888451  keys=[87,163,26393,41,211,1213381,1056637]        authSent
af  seed=2906136   keys=[1821245,137,177,3257589,63,27,44245]        gui
ab  seed=1599532   keys=[187,173,34749,237,41,915369,2375337]        R1
ag  seed=3479523   keys=[8187,187,63,2760549,241,65,1964497]         F2
K   seed=8201585   keys=[189,201,1638559,77,16901,235,2764221]       last
ab  seed=14471749  keys=[45,133,13973,139,47,3916569,1031401]        reported
af  seed=3443509   keys=[3526867,203,13,2216401,57,67,56623]         n
af  seed=986383    keys=[2511843,149,93,887421,203,189,24347]        setup
ab  seed=115049    keys=[151,45,62421,143,63,2716473,529697]         wait
K   seed=4741861   keys=[163,235,1316855,89,8297,61,2207725]         answered
af  seed=2050646   keys=[1492481,141,69,582233,175,225,35967]        delay
ab  seed=5186122   keys=[11,207,25825,93,17,3077157,1447223]         allocation
K   seed=7856254   keys=[13,149,2715807,21,47819,213,633525]         gone
K   seed=11303854  keys=[7,119,3385033,95,42463,181,2950445]         connect
ag  seed=11997761  keys=[26437,81,151,1884433,81,239,1609457]        big
ag  seed=4100647   keys=[33003,25,147,320879,115,95,633549]          clock
af  seed=10919719  keys=[369345,205,145,3968661,127,251,55645]       terminal
ag  seed=13718049  keys=[12269,147,179,3760755,123,133,3186049]      inflight
ag  seed=2185043   keys=[48073,137,43,1077195,119,143,603069]        tonumber
af  seed=15401646  keys=[510917,117,35,857205,55,127,3971]           os
K   seed=329747    keys=[65,47,1588433,59,54223,159,3828237]         unable-to-connect msg
K   seed=7251637   keys=[81,23,506677,253,30259,27,3009]             GET
af  seed=14313363  keys=[1854171,49,251,1752585,251,155,13391]       StatusCode
ag  seed=2211842   keys=[20473,149,45,884545,233,203,1258081]        Url
ab  seed=2683383   keys=[39,129,8975,21,27,102129,2523765]           Method
ag  seed=13381761  keys=[61131,161,61,860501,223,145,1996529]        Body
ag  seed=12916758  keys=[19107,43,181,226601,183,81,3211349]         session URL
af  seed=7152235   keys=[2128379,33,159,1396613,117,137,50959]       ?socket=1
K   seed=1851256   keys=[73,49,1615785,57,16837,239,2091549]         /
af  seed=12318568  keys=[3031819,57,155,3673133,173,163,16825]       JSONDecode
ag  seed=778043    keys=[569,71,31,3454237,177,105,572313]           spawn
af  seed=6775615   keys=[322971,103,129,2793657,9,19,45011]          c
K   seed=330579    keys=[53,3,432231,31,44599,229,2091449]           restart

-- decoded later at runtime (not in the load-time table above):
ab  seed=12954698  keys=[51,255,18395,243,187,436421,315375]         JSONEncode
ab  seed=2052600   keys=[245,225,5707,235,175,417881,3048819]        Content-Type
ag  seed=2813994   keys=[17003,101,247,757487,91,185,483585]         application/json
ag  seed=7579052   keys=[23103,107,87,3635049,117,213,795365]        runtime socket http URL
K   seed=9074635   keys=[73,69,279469,45,50929,213,1475661]          runtime socket diagnostic URL
(plus: single-char VM field names c/b/d/n/a/e and the empty string)
======================================================================== ]]
