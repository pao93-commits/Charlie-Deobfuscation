-- luaq_sha256.luau -- pure-Luau SHA-256 (raw 32-byte digest output)
-- Verified against FIPS 180-4 test vectors; used to satisfy the Luaq kit's
-- hash-backend probing (crypt.hash(data, 'sha256') -> 32 raw bytes).
local bit = bit32

local K = {
    0x428a2f98, 0x71374491, 0xb5c0fbcf, 0xe9b5dba5, 0x3956c25b, 0x59f111f1, 0x923f82a4, 0xab1c5ed5,
    0xd807aa98, 0x12835b01, 0x243185be, 0x550c7dc3, 0x72be5d74, 0x80deb1fe, 0x9bdc06a7, 0xc19bf174,
    0xe49b69c1, 0xefbe4786, 0x0fc19dc6, 0x240ca1cc, 0x2de92c6f, 0x4a7484aa, 0x5cb0a9dc, 0x76f988da,
    0x983e5152, 0xa831c66d, 0xb00327c8, 0xbf597fc7, 0xc6e00bf3, 0xd5a79147, 0x06ca6351, 0x14292967,
    0x27b70a85, 0x2e1b2138, 0x4d2c6dfc, 0x53380d13, 0x650a7354, 0x766a0abb, 0x81c2c92e, 0x92722c85,
    0xa2bfe8a1, 0xa81a664b, 0xc24b8b70, 0xc76c51a3, 0xd192e819, 0xd6990624, 0xf40e3585, 0x106aa070,
    0x19a4c116, 0x1e376c08, 0x2748774c, 0x34b0bcb5, 0x391c0cb3, 0x4ed8aa4a, 0x5b9cca4f, 0x682e6ff3,
    0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208, 0x90befffa, 0xa4506ceb, 0xbef9a3f7, 0xc67178f2,
}

local function rotr(x, n)
    return bit.bor(bit.rshift(x, n), bit.lshift(x, 32 - n))
end

local H0 = {
    0x6a09e667, 0xbb67ae85, 0x3c6ef372, 0xa54ff53a,
    0x510e527f, 0x9b05688c, 0x1f83d9ab, 0x5be0cd19,
}

local W = {}

local function sha256(msg)
    local len = #msg
    -- padding: 0x80, zeros, 8-byte big-endian bit length; total a multiple of 64
    local zeros = (64 - (len + 9) % 64) % 64
    local pad = 9 + zeros
    local bits = len * 8
    local pre = {}
    pre[1] = "\128"
    for i = 1, zeros do pre[1 + i] = "\0" end
    pre[pad - 7 + 0] = string.char(bit.rshift(bits, 56) % 256)
    pre[pad - 7 + 1] = string.char(bit.rshift(bits, 48) % 256)
    pre[pad - 7 + 2] = string.char(bit.rshift(bits, 40) % 256)
    pre[pad - 7 + 3] = string.char(bit.rshift(bits, 32) % 256)
    pre[pad - 7 + 4] = string.char(bit.rshift(bits, 24) % 256)
    pre[pad - 7 + 5] = string.char(bit.rshift(bits, 16) % 256)
    pre[pad - 7 + 6] = string.char(bit.rshift(bits, 8) % 256)
    pre[pad - 7 + 7] = string.char(bits % 256)
    local padded = msg .. table.concat(pre)

    local h = { H0[1], H0[2], H0[3], H0[4], H0[5], H0[6], H0[7], H0[8] }
    for base = 1, #padded, 64 do
        for t = 1, 16 do
            local o = base + (t - 1) * 4
            W[t] = bit.bor(
                string.byte(padded, o) * 0x1000000,
                string.byte(padded, o + 1) * 0x10000,
                string.byte(padded, o + 2) * 0x100,
                string.byte(padded, o + 3))
        end
        for t = 17, 64 do
            local x = W[t - 15]
            local s0 = bit.bxor(rotr(x, 7), rotr(x, 18), bit.rshift(x, 3))
            local y = W[t - 2]
            local s1 = bit.bxor(rotr(y, 17), rotr(y, 19), bit.rshift(y, 10))
            W[t] = (s1 + W[t - 7] + s0 + W[t - 16]) % 4294967296
        end
        local a, b, c, d, e, f, g, hh = h[1], h[2], h[3], h[4], h[5], h[6], h[7], h[8]
        for t = 1, 64 do
            local S1 = bit.bxor(rotr(e, 6), rotr(e, 11), rotr(e, 25))
            local ch = bit.bxor(bit.band(e, f), bit.band(bit.bnot(e), g))
            local temp1 = (hh + S1 + ch + K[t] + W[t]) % 4294967296
            local S0 = bit.bxor(rotr(a, 2), rotr(a, 13), rotr(a, 22))
            local maj = bit.bxor(bit.band(a, b), bit.band(a, c), bit.band(b, c))
            local temp2 = (S0 + maj) % 4294967296
            hh, g, f, e = g, f, e, (d + temp1) % 4294967296
            d, c, b, a = c, b, a, (temp1 + temp2) % 4294967296
        end
        h[1] = (h[1] + a) % 4294967296
        h[2] = (h[2] + b) % 4294967296
        h[3] = (h[3] + c) % 4294967296
        h[4] = (h[4] + d) % 4294967296
        h[5] = (h[5] + e) % 4294967296
        h[6] = (h[6] + f) % 4294967296
        h[7] = (h[7] + g) % 4294967296
        h[8] = (h[8] + hh) % 4294967296
    end
    local out = {}
    for i = 1, 8 do
        local v = h[i]
        out[#out + 1] = string.char(bit.rshift(v, 24) % 256)
        out[#out + 1] = string.char(bit.rshift(v, 16) % 256)
        out[#out + 1] = string.char(bit.rshift(v, 8) % 256)
        out[#out + 1] = string.char(v % 256)
    end
    return table.concat(out)
end

local function tohex(s)
    return (string.gsub(s, ".", function(c)
        return string.format("%02x", string.byte(c))
    end))
end

return { sha256 = sha256, tohex = tohex }
