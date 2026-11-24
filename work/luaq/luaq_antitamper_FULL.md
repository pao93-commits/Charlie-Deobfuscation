# The FULL Luaq v2.8.1 anti-tamper system

Everything below is recovered from the sample itself (`upload/luaqsample.txt`,
Luaq Obfuscator v2.8.1): VM-level decode of the sealed chunk (59 protos),
the offline devirtualization (sessions 1–5: `renamed/deflattened/recovered/
compacted.luau`), the kit-string decryption, and — decisive for the
behavioral claims — fully instrumented executions of the ORIGINAL obfuscated
module under mock environments (`scripts/luaq_stream_harness*.py`), where the
real battery ran, passed, failed and was deliberately poked to map its edges.

Companion artifacts:
* `work/luaq/luaq_antitamper.luau` — the isolated, runnable kit-primitives
  reconstruction (labels, vectors, watchdog, backends, gates + selftest)
* `work/luaq/kit_strings.json` — the 60 decrypted kit strings
* `work/luaq/compacted.luau` — final deobfuscated source (`pin_12_globals`,
  `build_closures_3`, `msg___tostring`, `probe_call_*`, …)

## 0. Where it lives and what it protects

```
root (3 instrs)
├── root.1 "pin_12_globals" (133 instrs)   ← THE ANTI-TAMPER BATTERY
│   └── root.1.1 .. root.1.12              ← its 12 pin/probe children
└── root.2 "the stream client" (1050 instrs) ← what the battery guards
```

Boot chain inside `H`: root runs → `root.1(env, continuation)` executes the
whole battery → its return value passes the **digest gate**
(`p,V = K(o,q)` in the beautified module) → only then is `root.2` (the
licensing/stream client that pulls the server-side code) built. Any failed
check anywhere in the battery → the module exports a **silent empty
function** — no error, no traceback, nothing for the caller to catch or
learn from.

## 1. The 12 pinned globals (the "pin_12_globals" pass)

The battery's first move re-reads the environment and parks every function
it will ever use in single-element wrapper cells (`{fn}` — see §2). The
exact pin list, in order, from the lifted source:

| # | pin | members additionally pinned |
| - | --- | --- |
| 1 | `pcall` | |
| 2 | `xpcall` | |
| 3 | `type` | |
| 4 | `rawequal` | |
| 5 | `rawget` | |
| 6 | `rawset` | |
| 7 | `setmetatable` | |
| 8 | `getmetatable` | |
| 9 | `tostring` | |
| 10 | `select` | |
| 11 | `table` | `pack`, `unpack`, `freeze`, `isfrozen`, `clone` |
| 12 | `coroutine` | `create`, `resume`, `status`, `yield`, `wrap`, `close` |

These 12 (with their 11 pinned members = 23 pinned callables) are the only
env touchpoints the battery and the boot crypto trust. Everything else in
the kit goes through them.

## 2. The `{fn}` call-indirection cells

Every pinned callable — and every battery child closure — is stored as a
**single-element table** `{fn}`, never as a bare value (`K1 = {1};
K1[1] = …` in the lifted code; `wrap_tmp_N` in the recovered source).
Effects:

* **Anti-hooking granularity**: replacing a global later does nothing; the
  cell still holds the original reference. Every use re-checks identity
  with the pinned `rawequal` (`p.o(I[Q], F)` in the kit) **before AND
  after** each call — a hook installed between two re-checks cannot
  survive a single hash call.
* **Anti-tamper surface reduction**: there is no global variable holding
  a kit function anywhere; you cannot enumerate or swap the kit from the
  outside without breaking the rawequal lattice.

## 3. Hash backend selection (the gate to everything)

The battery refuses to run until it has a SHA-256 it can trust. It probes
two backends, in order, and only accepts one that passes FIPS test vectors:

### 3a. `crypt.hash` (executor path)

* pinned `env.crypt` + `crypt.hash`; algo label probed as **both**
  `"sha256"` and `"SHA256"` (accepts either spelling)
* output shape probed: 32 raw bytes **or** 64 chars (hex or base64 —
  a 44-char base64 with `=` at position 44 is decoded too;
  `decode_hex`/`decode_base64` in the isolated lib)
* verified against the FIPS vectors `sha256("")` and `sha256("abc")`
  (the raw digests are baked into the kit strings), compared
  **constant-time**
* if both spellings work, the shorter-output one wins

### 3b. `EncodingService:ComputeStringHash` (Roblox path)

* `game:GetService("EncodingService")`, then — if the env exposes
  `cloneref` (executor fingerprint!) — the service is re-bound through
  `cloneref(service)` and `ComputeStringHash` is re-pinned from the clone
* requires `Enum.HashAlgorithm.Sha256` to exist and passes the same two
  FIPS vectors; output must be 32 raw bytes

### 3c. Cross-backend discipline

* if **both** backends validate: a 65,536-byte zero block is hashed
  through both — the digests must agree (constant-time compare), and the
  faster one is chosen (crypt wins only if its measured time is ≤ 0.85×
  the service's; `os.clock` timing captured around every call)
* if **neither** validates: `silent_fail()` — the module dies silently
  (§8)

Every subsequent hash call re-verifies with `rawequal` that
`env.crypt`/`crypt.hash` (or `service.ComputeStringHash`) are still the
pinned references before AND after the call, and the digest is decoded
and length-checked. A hook that swaps the function for even one call is
caught by the post-call rawequal.

## 4. The watchdog (timing anti-tamper / anti-instrumentation)

`make_watchdog` (isolated lib, verified against the kit source):

* budget **16 ms** (`BUDGET_SECONDS = 0.016`) measured with pinned
  `os.clock`
* past the deadline: yields via `task.wait()` — but only when
  `coroutine.isyieldable()` AND `coroutine.running()` still equals the
  thread that built the watchdog (a pinned-thread check that defeats
  resumption-into-another-thread tricks)
* the watchdog call `P()` is sprinkled through **every loop** of the
  battery and boot crypto — this is why the 271 KB blob decrypt (1.2 s,
  1,730 sha256 calls in the sandbox) yields ~40 times and never trips
  executor instruction limits

Observed behavior under instrumentation (session 2): the gate is
**timing-sensitive** — under heavy call-logging the digest gate flaked,
requiring a retry loop in the harness. This is intentional: a debugger or
tracer that slows the battery past its tolerance changes the outcome.

## 5. The semantic probe batteries (root.1's children)

### 5a. pcall error-value fidelity (`probe_call_true`)

`pcall(probe_call_true)` must return exactly `(false, true)` — i.e. the
raised value `true` passed through **unwrapped**. The battery checks `not
ok and err == true`; only then does it invoke the continuation
(`arg_bind[1]()`). This kills pcall wrappers that normalize or re-raise
error values (common in loggers/hooks — and in naive sandbox shims).

### 5b. Callability/type probes (`probe_call__2795077677`, `probe_call_nil*`)

The kit calls `true`, `false`, a number, a string, a table, and `nil`
(including through the `{fn}` cells) and records which calls error —
fingerprinting the runtime's error semantics (`(nil)(r8, r2, r6)` etc.
in the lifted code). The A/B probes used to map the transport rules in
session 6 ("returned table" / "returned boolean") are the same machinery.

### 5c. Arithmetic metamethod battery (`build_closures_3`)

A table `{value = 25}` with a full `__add/__sub/__mul/__div/__mod/__pow/
__unm` metamethod set (each method is a distinct pinned closure that
reads `.value` through the pinned `rawget` lattice) is driven through:

```
25+5=30   25-4=21   25*2=50   25^2=625   -25
25+5-5*5/5//5%5^5 .. 5   (mixed-precedence chain, then concat)
```

plus a second `{0}`-valued cell exercised through `__call`. Any
metamethod dispatch that misses (wrong `__index` path, missing method,
tampered arithmetic) breaks the chain and the digest.

### 5d. `__call/__tostring/__concat/__len` battery (`msg___tostring`)

A value with `__call` (invoked with 12, 17, 29), `__tostring`,
`__concat`, `__len` — all four must dispatch through the pinned
`getmetatable`/`rawget`/`tostring` exactly once and in the right order.
This is what catches environments that proxy metamethods (envlog's
original RevealR-style proxies, executor hookmetatables, etc.).

### 5e. FloatCurve fingerprint (the Roblox-class gate)

Immediately before the network path, the kit builds a **FloatCurve**:

* `Instance.new("FloatCurve")` — the instance must exist
* `FloatCurveKey.new(time, value, Enum.KeyInterpolationMode.Linear)` —
  the key datatype with enum-typed interpolation
* `SetKeys(...)` — must **sort by Time** and return the count
* `GetValueAtTime(t)` — **linear interpolation** between adjacent keys
* `Length` — key count through `__index`
* `typeof(curve)` / `tostring(...)` ring — a type/tostring storm
  follows (the harness logged hundreds of calls)

This is the check that classifies the runtime as a genuine Roblox-class
environment. In the instrumented runs the mock (sorted SetKeys, linear
lerp, stable `Enum.KeyInterpolationMode.Linear`, `typeof` support) is
what let the original client reach the transport at all. Every constant
here is probed, not trusted.

### 5f. `cloneref` probe

Presence of `cloneref` is itself an executor fingerprint (§3b): the
re-binding of the EncodingService through the clone must still yield a
working `ComputeStringHash`. Studio has no `cloneref`; executors do.

## 6. Boot-level crypto gates (before the battery even runs)

These run in the outer kit (still part of the anti-tamper surface —
they are what the battery's digest ultimately authenticates):

* **Format gate**: the payload blob must start with the magic
  `LUAQ%` (char 6 of the blob = the base93 seed) — `"NOTLUAQ%…"`
  fails before anything is decrypted
* **Auth gate**: `Y` (base93 signature) is compared **constant-time**
  against a digest derived through the label
  `LUAQ_LOCAL_AUTHENTICATION_KEY_V3\0` over the key material + nonce
* **MAC validation** on every decrypted group packet (per-proto
  `pos43` MACs) — this is what made the offline key brute-force
  unambiguous in session 2: wrong keys produce MAC failures, not
  garbage
* **Key labels** (all decrypted from the kit strings, constant-time
  compared):
  `LUAQ_LOCAL_AUTHENTICATION_KEY_V3\0`,
  `LUAQ_LOCAL_ENCRYPTION_KEY_V3\0`, `LUAQ_LOCAL_PAYLOAD_V3\0`,
  `LUAQ_GUARD_CREDENTIAL_V1\0 9122f83d-7807-4dc8-961d-1730899feffe\0`,
  `LUAQ_GUARD_CAPABILITY_V1\0 9122f83d-7807-4dc8-961d-1730899feffe\0`,
  `LUAQ_REGION_V1\0`, `LUAQ_ACCESS_V2\0`

## 7. The digest and what it feeds

`pin_12_globals` returns an encrypted 32-char string (the lifted source
returns a 32-byte high-byte string constant; the validation harnesses
saw the 46-char encrypted form — same value, different run encoding).
That string is the **local license/session key**:

* it authenticates the whole battery — every probe's result is folded
  into its computation, which is why an INERT line added to `H` (a
  no-op statement!) breaks the gate deterministically (verified in
  session 2): the digest covers the kit's own code material
* inside `H` it unlocks `root.2` (the stream client) through
  `j(V, "LUAQ_GUARD_CREDENTIAL_V1\0 9122f83d-…")` — the second-stage
  key derivation
* from it the **capability token** derives
  (`QPVnoEhb-cqoh9zLQFOopH2PR_xH3lGiVAZZfa6rjb4` — deterministic
  across every instrumented run of this sample) and the session keys of
  the /v4/session protocol (challenge/open/read)

## 8. The failure path: poison + silent empty export

Two-layer design, both recovered byte-exact from the module and confirmed
by live patching:

1. **The poison** (inner): `local function q() E = false; p(pp, 0); end`
   — sets the kit's liveness flag `E` to false (disarming every later
   gate), then `error(pp, 0)` where `pp` is an **empty table** raised
   with level 0: an error value with no string content, no position
   info, nothing to log usefully. Every check in the battery calls this
   on mismatch.
2. **The digest gate** (outer): `p, V = K(o, q)` — `K` pcalls the
   module; success requires `p == true` AND `V` a **32-char string**.
   On failure the boot chain does **not** error: the module exports
   `return function() end` — a silent, permanently empty function.

Net effect: a tampered environment, a hooked function, a swapped
backend, an added debugger line, or a timing violation produces a module
that "works" and does nothing. The failure is observable only as
missing behavior.

## 9. Bypass notes (what our instrumented harnesses do)

Documented because they are the reproduction instructions for every
claim above (`scripts/luaq_stream_harness2.py`):

* **SHA-256 backend**: pure-Luau FIPS-verified sha256 exposed as
  `crypt.hash` (32 raw bytes) passes §3a on the first vector pair
* **FloatCurve**: the sorted-SetKeys + linear-lerp + `typeof` mock
  (§5e) passes the Roblox-class gate
* **pcall fidelity**: the mock pcall must pass error values through
  unwrapped (§5a) — naive logging wrappers fail here
* **digest gate**: micro-patched at the single anchor
  `p,V=K(o,q);` — a fake 32-char digest is injected on failure to let
  `root.2` (the stream client) run and emit its real network signal
* **poison**: micro-patched to a logged no-op (keep the kit alive
  while observing)
* remaining battery checks all pass **unpatched** — the pin lattice,
  metamethod batteries, watchdog and backend re-verification run for
  real in every capture

## 10. Cheat sheet: what trips what

| you do this | this catches it |
| --- | --- |
| hook/swap `crypt.hash`, `ComputeStringHash` (even between calls) | §2/§3 rawequal before-and-after re-pinning |
| fake sha256 that fails FIPS vectors | §3 vector check |
| wrapper pcall that re-raises or stringifies errors | §5a error-value fidelity |
| metamethod proxy / hookmetatables | §5c/§5d batteries |
| non-Roblox runtime reaching the stream path | §5e FloatCurve fingerprint |
| edit ANY line of the module (even inert) | §7 digest (code material) |
| debugger/tracer slowing the battery | §4 watchdog timing tolerance |
| swap globals after boot | §1 pins + §2 cells |
| tamper the payload blob / try wrong keys | §6 format/auth/MAC gates |
| do all of the above "successfully" | §8 you get an empty function — by design |
