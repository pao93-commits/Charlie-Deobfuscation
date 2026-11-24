# Luaq session 3 report (3b-3f): complete reconstruction + anti-tamper isolation

Session picks up from session 3a (all 3,932 instructions lifted to
register-level IR). Goal: a complete, comment-free, runnable refactoring
of the payload plus the isolated anti-tamper component of the loader.

## Pipeline (all automated, all under `scripts/`)

```
luaq_lift2.py      3932 instructions -> lifted_ir.json + lifted2.luau
                    (two-pass: wrapped-constant cells discovered first)
luaq_reconstruct.py flat IR -> restructured.luau (goto elimination)
luaq_structure2.py  CFG structurer: blocks, prune, chain-collapse,
                    loops, if-lifts, exact state-machine fallback
luaq_autorename.py  semantic renamer -> renamed.luau
luaq_make_validate.py + gen/validate_restructured.luau
                    execution validation harness
```

## Lifter bugs found and fixed this session

1. Conditional k-jumps were lifted as UNCONDITIONAL gotos.
   244 instructions across 15 magics (62427 `if not p[F] then k=k+E`,
   38032, 15370, 51114, 59993, 34953, 39660 ...) previously lost their
   condition. `if_()` now tracks per-branch k-after and emits
   `if C then goto Lt end` with the fallthrough continuation intact.
2. Wrapped-constant cell writes `O[E][1]=p[F]` (13 sites, magics
   15803/26425/51566) rendered as garbage `1 = r1`. These are the
   __call-indirection anti-tamper cells: reads now render `K{n}[1]`,
   writes `K{n}[1] = v`, with the initial constant boxed in the
   function prelude (`local K1 = {1}`).
3. Proto C param-map off by one. The VM reads `P.C[o]=b()+1`
   (H.luau:151-157); the offline parser stored raw varints, so
   parameters bound `r{c}` instead of `r{c+1}`. root.1's first
   parameter landed in r13 instead of r14, leaving pc1's `r14={param}`
   wrapping nil and pc122 erroring `attempt to call a nil value`.

## CFG structurer

`luaq_structure2.py` replaces the line-based attempt:

- multi-line logical-statement joining
- basic-block segmentation (labels carry ALL their pcs)
- entry-reachability pruning (VM decoy regions die here, including the
  dead 9768-mega region at root.2 pc294)
- jump-chain collapsing + goto-to-next retargeting the fall link
- natural loops -> `while true do ... end`
- forward conditional jumps -> if-lift / if-else regions
- loop-exit jumps -> `if C then break end`
- irreducible residue -> exact state machine
  (`local st = N; while true do if st == ... end end`)

State-machine fix: if-goto blocks must set the fallthrough continuation
BEFORE the conditional override, otherwise the false path re-dispatches
the same state forever (the original state-126 spin).

## Results

- `work/luaq/restructured.luau`: 59 protos, 6,448 lines, ZERO gotos,
  ZERO labels, ZERO comments, parses clean under `bin/luau-ast`.
  Functions forward-declared (P_root previously returned nil-nil
  because children were file-later locals = globals at call time).
- Execution validation: `P_root(env)` returns its 2 closures;
  `P_root_1(env, continuation)` runs the full stdlib-pinning builder,
  pcalls the `P_root_1_12` type-probe (calls `true`, `2153218089`,
  `nil` under pcall), calls the continuation parameter, and returns the
  46-char encrypted result string -- matching lifted IR semantics end
  to end.
- `work/luaq/renamed.luau`: the auto-renamed final source (6,508 lines,
  parses clean, execution validation identical). Registers renamed by
  dominant dataflow kind (`env_read`, `wrapped_pcall`, `wrapped_type`,
  `fn_...`, `num_...`, `const_...`, positional `tmpN`); functions by
  content (`pin_12_globals`, `probe_call_true`, `msg_luaq_stream_raw`,
  `return_consts_2`, `vm_mega__13`, ...).
- 1 VMSTMT marker statement remains (root.2.13 pc3, magic 55945):
  the E-iterator state cell write `I[18][1]=o[I[18][1]]` of the
  closure-call protocol. The instruction's while-loop body lifts fully;
  only that cell-write statement is marked. The two 9768 mega markers
  sit in statically-dead regions and are correctly eliminated.

## Payload identified

The plaintext strings that surfaced under renaming identify the
payload: a Luaq remote licensing / session client
(`https://lol.sillyfa.de:5959`, `/v4/session/open`, `/v4/session/read`,
`challenge_expired`, `context_rejected`, the "Luaq stream transport"
message family, `LUAQ_RAW_V1`, `LUAQ_STREAM_`, `LUAQ_SEAL_RESOLVE`,
`LUAQ_META_STRING`, JSON content-type headers) built on a
stdlib-pinning runtime where every function is wrapped in a
single-element `{fn}` table (the `__call` indirection layer).

## Anti-tamper isolation

`work/luaq/luaq_antitamper.luau` (also delivered to the session
download directory): the loader's anti-tamper battery as a standalone,
comment-free, self-testing module -- silent_fail (`error(nil,0)`),
constant-time compare, the watchdog (coroutine-identity pinning +
os.clock 16ms budget + task.wait + coroutine.isyieldable), the
crypt.hash and EncodingService:ComputeStringHash backend probes with
FIPS SHA-256 vectors and cloneref executor fingerprinting, the
performance-based backend selection, the reference re-pinning checks
(rawequal before AND after every use), the blob format gate, the auth
signature gate and the digest gate with its silent empty-function
failure, plus the payload-side `{fn}` call indirection and type probe.

## Verification commands

```
./bin/luau-ast work/luaq/renamed.luau
python3 scripts/luaq_make_validate.py
./bin/luau /tmp/validate2.luau
./bin/luau work/luaq/luaq_antitamper.luau
```
