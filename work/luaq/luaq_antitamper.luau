local AntiTamper = {}

local DIGEST_SHA256_EMPTY = "\xe3\xb0\xc4\x42\x98\xfc\x1c\x14\x9a\xfb\xf4\xc8\x99\x6f\xb9\x24\x27\xae\x41\xe4\x64\x9b\x93\x4c\xa4\x95\x99\x1b\x78\x52\xb8\x55"
local DIGEST_SHA256_ABC = "\xba\x78\x16\xbf\x8f\x01\xcf\xea\x41\x41\x40\xde\x5d\xae\x22\x23\xb0\x03\x61\xa3\x96\x17\x7a\x9c\xb4\x10\xff\x61\xf2\x00\x15\xad"
local ALGO_LABEL_SHA256 = "sha256"
local ALGO_LABEL_UPPER = "SHA256"
local LABEL_AUTH_KEY = "LUAQ_LOCAL_AUTHENTICATION_KEY_V3\0"
local LABEL_ENCRYPTION_KEY = "LUAQ_LOCAL_ENCRYPTION_KEY_V3\0"
local LABEL_PAYLOAD = "LUAQ_LOCAL_PAYLOAD_V3\0"
local LABEL_GUARD_CREDENTIAL = "LUAQ_GUARD_CREDENTIAL_V1\0 9122f83d-7807-4dc8-961d-1730899feffe\0"
local LABEL_GUARD_CAPABILITY = "LUAQ_GUARD_CAPABILITY_V1\09122f83d-7807-4dc8-961d-1730899feffe"
local LABEL_REGION = "LUAQ_REGION_V1\0"
local PAYLOAD_MAGIC_PREFIX = "LUAQ%"
local SERVICE_ENCODING = "EncodingService"
local BUDGET_SECONDS = 0.016

AntiTamper.LABEL_AUTH_KEY = LABEL_AUTH_KEY
AntiTamper.LABEL_ENCRYPTION_KEY = LABEL_ENCRYPTION_KEY
AntiTamper.LABEL_PAYLOAD = LABEL_PAYLOAD
AntiTamper.LABEL_GUARD_CREDENTIAL = LABEL_GUARD_CREDENTIAL
AntiTamper.LABEL_GUARD_CAPABILITY = LABEL_GUARD_CAPABILITY
AntiTamper.LABEL_REGION = LABEL_REGION
AntiTamper.PAYLOAD_MAGIC_PREFIX = PAYLOAD_MAGIC_PREFIX

local function silent_fail()
    error(nil, 0)
end

AntiTamper.silent_fail = silent_fail

local function u32le(s, i)
    return s:byte(i) + s:byte(i + 1) * 256 + s:byte(i + 2) * 65536
               + s:byte(i + 3) * 16777216
end

local function constant_time_equal(a, b)
    if type(a) ~= "string" or type(b) ~= "string" or #a ~= #b then
        return false
    end
    local acc = 0
    local words = #a - #a % 4
    for i = 1, words, 4 do
        acc = bit32.bor(acc, bit32.bxor(u32le(a, i), u32le(b, i)))
    end
    for i = words + 1, #a do
        acc = bit32.bor(acc, bit32.bxor(a:byte(i), b:byte(i)))
    end
    return acc == 0
end

AntiTamper.constant_time_equal = constant_time_equal

local HEX_ALPHABET = "0123456789abcdefABCDEF"
local HEX_VALUE = {}
for i = 1, #HEX_ALPHABET do
    local hi = i <= 16 and i - 1 or i - 7
    for j = 1, #HEX_ALPHABET do
        local lo = j <= 16 and j - 1 or j - 7
        HEX_VALUE[HEX_ALPHABET:sub(i, i) .. HEX_ALPHABET:sub(j, j)] =
            string.char(hi * 16 + lo)
    end
end

local BASE64_VALUE = {}
for i = 0, 25 do
    BASE64_VALUE[i + 65] = i
    BASE64_VALUE[i + 97] = i + 26
end
for i = 0, 9 do
    BASE64_VALUE[i + 48] = i + 52
end
BASE64_VALUE[43] = 62
BASE64_VALUE[47] = 63

local function decode_hex(s)
    if #s ~= 32 then
        return nil
    end
    local out = string.gsub(s, "%f[%w]", nil)
    local acc = {}
    for i = 1, 30, 4 do
        local a, b = HEX_VALUE[s:sub(i, i + 1)], HEX_VALUE[s:sub(i + 2, i + 3)]
        if not a or not b then
            return nil
        end
        acc[#acc + 1] = a .. b
    end
    return table.concat(acc)
end

local function decode_base64(s)
    if #s ~= 44 or s:byte(44) ~= 61 then
        return nil
    end
    local acc = {}
    for i = 1, 40, 4 do
        local a, b, c, d = s:byte(i, i + 3)
        a, b, c, d = BASE64_VALUE[a], BASE64_VALUE[b],
                     BASE64_VALUE[c], BASE64_VALUE[d]
        if not a or not b or not c or not d then
            return nil
        end
        acc[#acc + 1] = string.char(a * 4 + math.floor(b / 16),
                                    b % 16 * 16 + math.floor(c / 4),
                                    c % 4 * 64 + d)
    end
    local a, b, c = s:byte(41, 43)
    a, b, c = BASE64_VALUE[a], BASE64_VALUE[b], BASE64_VALUE[c]
    if not a or not b or not c or c % 4 ~= 0 then
        return nil
    end
    acc[11] = string.char(a * 4 + math.floor(b / 16),
                          b % 16 * 16 + math.floor(c / 4))
    return table.concat(acc)
end

AntiTamper.decode_hex = decode_hex
AntiTamper.decode_base64 = decode_base64

function AntiTamper.make_watchdog(env)
    local clock = env.os and env.os.clock
    if type(clock) ~= "function" then
        clock = nil
    end
    local task_wait = env.task and env.task.wait
    local is_yieldable = env.coroutine and env.coroutine.isyieldable
    local running = env.coroutine and env.coroutine.running
    local pinned_thread = running and running()
    local deadline = clock and clock() + BUDGET_SECONDS or nil
    return function()
        if pinned_thread and task_wait and is_yieldable and clock
            and clock() >= deadline and is_yieldable()
            and running() == pinned_thread then
            task_wait()
            deadline = clock() + BUDGET_SECONDS
        end
    end
end

function AntiTamper.pin_reference(current, pinned)
    if rawequal(current, pinned) then
        return true
    end
    return false
end

local function check_pin(current, pinned)
    if not rawequal(current, pinned) then
        silent_fail()
    end
end

function AntiTamper.probe_backend_crypt(env, watchdog)
    local crypt_pinned = env.crypt
    if type(crypt_pinned) ~= "table" then
        return nil
    end
    local hash_pinned = crypt_pinned.hash
    if type(hash_pinned) ~= "function" then
        return nil
    end
    local output_kind = nil
    for _, algo in ipairs({ALGO_LABEL_SHA256, ALGO_LABEL_UPPER}) do
        local ok, out = pcall(hash_pinned, "", algo)
        local len = ok and type(out) == "string" and #out
        if len == 32 or len == 64 then
            if len == 64 then
                output_kind = "long"
            end
            local decode = function(s)
                if type(s) ~= "string" or #s ~= len then
                    return nil
                end
                if len == 32 then
                    return s
                end
                local decoded = decode_hex(s) or decode_base64(s)
                if decoded and #decoded == 32 then
                    return decoded
                end
                return nil
            end
            local ok1, d1 = pcall(hash_pinned, "", algo)
            local ok2, d2 = pcall(hash_pinned, "abc", algo)
            if ok1 and ok2 and constant_time_equal(decode(d1) or "\0" * 32,
                                                   DIGEST_SHA256_EMPTY)
                and constant_time_equal(decode(d2) or "\0" * 32,
                                        DIGEST_SHA256_ABC) then
                if rawequal(env.crypt, crypt_pinned)
                    and rawequal(crypt_pinned.hash, hash_pinned) then
                    local clock = env.os and env.os.clock
                    if type(clock) ~= "function" then
                        clock = nil
                    end
                    return function(data)
                        watchdog()
                        if not rawequal(env.crypt, crypt_pinned)
                            or not rawequal(crypt_pinned.hash, hash_pinned) then
                            silent_fail()
                        end
                        local t0 = clock and clock()
                        local raw = {pcall(hash_pinned, data, algo)}
                        local ok = table.remove(raw, 1)
                        local t1 = clock and clock()
                        if not ok then
                            silent_fail()
                        end
                        local digest = decode(raw[1])
                        watchdog()
                        if not rawequal(env.crypt, crypt_pinned)
                            or not rawequal(crypt_pinned.hash, hash_pinned) then
                            silent_fail()
                        end
                        local elapsed = t1 and t0 and t1 - t0
                        return digest, elapsed
                    end
                end
            end
        end
    end
    return nil
end

function AntiTamper.probe_backend_service(env, watchdog)
    local game = env.game
    if type(game) ~= "table" then
        return nil
    end
    local ok, service = pcall(game.GetService, game, SERVICE_ENCODING)
    if not ok or type(service) ~= "table" then
        return nil
    end
    local cloneref = env.cloneref
    if type(cloneref) == "function" then
        local ok2, cloned, member = pcall(function()
            local c = cloneref(service)
            return c, c.ComputeStringHash
        end)
        if ok2 and cloned and type(member) == "function" then
            service = cloned
        end
    end
    local compute = service.ComputeStringHash
    if type(compute) ~= "function" then
        return nil
    end
    local enum_sha256 = env.Enum and env.Enum.HashAlgorithm
        and env.Enum.HashAlgorithm.Sha256
    if enum_sha256 == nil then
        return nil
    end
    local vectors_ok = true
    for _, v in ipairs({{"", DIGEST_SHA256_EMPTY},
                        {"abc", DIGEST_SHA256_ABC}}) do
        local okv, out = pcall(compute, service, v[1], enum_sha256)
        if not okv or not constant_time_equal(out, v[2]) then
            vectors_ok = false
            break
        end
    end
    if not vectors_ok then
        return nil
    end
    return function(data)
        watchdog()
        if not rawequal(service.ComputeStringHash, compute) then
            silent_fail()
        end
        local out = compute(service, data, enum_sha256)
        if not rawequal(service.ComputeStringHash, compute)
            or type(out) ~= "string" or #out ~= 32 then
            silent_fail()
        end
        watchdog()
        return out
    end
end

function AntiTamper.select_hash_backend(env, watchdog)
    local crypt_backend = AntiTamper.probe_backend_crypt(env, watchdog)
    local service_backend = AntiTamper.probe_backend_service(env, watchdog)
    if crypt_backend and service_backend then
        local block = string.rep("\0", 65536)
        local okc, dc = pcall(crypt_backend, block)
        local oks, ds = pcall(service_backend, block)
        if not okc or not oks then
            silent_fail()
        end
        if not constant_time_equal(dc, ds) then
            silent_fail()
        end
        if (ds or 0) > 0 and (dc or math.huge) < ds * 0.85 then
            return crypt_backend
        end
        return service_backend
    end
    if crypt_backend then
        return crypt_backend
    end
    if service_backend then
        return service_backend
    end
    silent_fail()
end

function AntiTamper.format_gate(blob)
    if type(blob) ~= "string" or blob:sub(1, 5) ~= PAYLOAD_MAGIC_PREFIX then
        silent_fail()
    end
    return blob:sub(6)
end

function AntiTamper.auth_gate(derive, key_material, nonce, signature)
    local auth_key = derive(key_material, LABEL_AUTH_KEY)
    local expected = derive(auth_key,
                             LABEL_PAYLOAD .. key_material .. "\0"
                             .. nonce)
    if not constant_time_equal(expected, signature) then
        silent_fail()
    end
    return true
end

function AntiTamper.digest_gate(module_fn, call_arg)
    local ok, result = pcall(module_fn, call_arg)
    if not ok or type(result) ~= "string" or #result ~= 32 then
        return false, function()
        end
    end
    return true, result
end

function AntiTamper.wrap_call_indirection(value)
    return {value}
end

function AntiTamper.unwrap_call_indirection(cell)
    return cell[1]
end

function AntiTamper.type_probe()
    local results = {}
    local probes = {true, false, 2153218089, "s", {}}
    local nullprobe
    for i = 1, #probes do
        local v = probes[i]
        local ok = pcall(function()
            return v()
        end)
        results[#results + 1] = ok
    end
    local ok = pcall(function()
        return nullprobe()
    end)
    results[#results + 1] = ok
    return results
end

local function selftest()
    local equal = constant_time_equal(DIGEST_SHA256_EMPTY, DIGEST_SHA256_ABC)
    local same = constant_time_equal(DIGEST_SHA256_ABC, DIGEST_SHA256_ABC)
    print("constant_time_equal distinct:", tostring(equal), "same:", tostring(same))

    local env = {os = os, task = {wait = function() return 0.03, 0 end},
                 coroutine = coroutine}
    local watchdog = AntiTamper.make_watchdog(env)
    local ok, err = pcall(watchdog)
    print("watchdog no-env run:", tostring(ok), tostring(err))

    local ok2, backend = pcall(AntiTamper.select_hash_backend,
                               {os = os}, function() end)
    print("hash backend with no crypt/game (expects silent fail):",
          tostring(ok2), tostring(backend))

    local good = function()
        return string.rep("A", 32)
    end
    local bad = function()
        return "tampered"
    end
    local okg, r1 = AntiTamper.digest_gate(good, nil)
    local okb, r2 = AntiTamper.digest_gate(bad, nil)
    print("digest_gate valid:", tostring(okg), #r1,
          "tampered:", tostring(okb), type(r2))

    local okf = pcall(AntiTamper.format_gate, "LUAQ%6pRwy")
    local badf = pcall(AntiTamper.format_gate, "NOTLUAQ%...")
    print("format_gate valid:", tostring(okf), "invalid:", tostring(badf))

    local probes = AntiTamper.type_probe()
    print("type_probe all-error (expect false false false):",
          probes[1], probes[2], probes[3])
end

AntiTamper.selftest = selftest

if select("#", ...) == 0 and not game and not crypt then
    selftest()
end

return AntiTamper
