# INTEGRATION.md -- deo-pipeline integration record (session 12)

Goal of this pass: recover the private `pao93-commits/deo-pipeline` lineage,
diff it against this pipeline, integrate everything worth taking ADDITIVELY
(new dirs, explicit flags; the v15 path is behavior-identical unless a cfg
flag is set), and re-run the regression gate.

## 1. deo-pipeline access

`https://github.com/pao93-commits/deo-pipeline` returns **403** for the current
fine-grained token (repo list via the API confirms the token cannot see it:
12 repos visible, deo-pipeline absent -- renamed, deleted, or outside the
token's repository scope). The lineage was reconstructed from the public
descendants instead (all cloned and vendored):

- `vendor/luauvmp/` -- luau-vmp-deobf (binxgtl fork; pao93 original Jul-Aug
  2026 + fork continued to 2026-09-27). 97 modules / 19k lines: capture,
  devirt, dispatch specialization, constant facts, deflatten, lifter family
  plus 64 test files. This is the deo-pipeline ancestor family.
- `vendor/larpcorrupt/` -- the ORIGINAL upstream framework
  (larpcorrupt/luraph-v15-v14.x-deobfuscator, Deobf/): harness/traceout
  family, v14.7/14.8/14.9 engines, backend (CFG, loops, structuring, idioms,
  names), codegen, V14_FIX_NOTES v1..v24. Windows binaries (bin/, 12M),
  deobf.rar, sample work dirs and __pycache__ intentionally excluded.
- `vendor/tw152/` -- Tweety0ff/luraph-v15.2-deobf reference: envlog.luau
  (4711 lines incl. the offline bit-exact Path2D model + replay cache),
  build_luau.py, setup.sh, analysis docs.
- `vendor/4fundsagent/` -- 4fundsagent-source/luraph-deobfuscator: the full
  v14.7 case study (blog + artifacts: k_table_variant_01.json,
  opcode_handlers, prototype_graph, 3-tier outputs).

## 2. What the diff concluded

The Node pipeline (DESIGN.md) already absorbed the ancestor ARCHITECTURE:
instrumented execution + symbolic handler re-execution instead of static
opcode tables; envlog anti-tamper compliance chain; stepper/stategraph/
lifter/structuring. The concrete gaps the ancestors still fill:

1. **Path2D replay cache** (tw152): offline runs replay recorded engine
   answers for Path2D methods byte-exactly instead of recomputing geometry
   with the sandbox's approximate model. THE known v15.2 stage-key lever.
2. **v14.x static specialization** (luauvmp tools/recover_luraph_dispatch_v147.py
   + probe_luraph_v147_stream/structure.py + run_luraph_v147_corpus.py;
   larpcorrupt v14 engines; 4fundsagent v14.7 artifact data): fallback when
   dynamic capture trips anti-tamper, and the SoA proto-layout knowledge
   (p[7]=opcodes .. p[6]=captures, eager deserialization boundary hook,
   LCG string unbiasing, static anti-tamper discard in v14.7).
3. **Score-gated probe stripping + partial-devirt lessons** (larpcorrupt
   v20/v23/v24 notes): recognizes scheduler/ScreenGui/Frame/Path2D probe
   fingerprints, scans 8 alternate payload roots, never guesses unresolved
   states, keeps best-effort lifts.

## 3. What was integrated NOW (gated, regression-safe)

**Path2D replay cache, ported into this pipeline** (the tw152 design,
re-implemented natively -- not a copy -- on top of this repo's envlog):

- `runtime/envlog.luau`: `__P2D` receiver (previously a stub) now carries
  `{records={...}}`; a wrapper over the Path2D method surface (installed ONLY
  when `cfg.p2d.records` is non-empty or `cfg.p2d_record` is set) either
  replays recorded answers byte-exactly or, in record mode, emits
  `\0MARK-P2D <json>` protocol lines. Misses fall through to the local model
  unchanged. All datatype member probes are pcall-shielded (the models ERROR
  on unknown members, e.g. "X is not a valid member of Path2DControlPoint").
  Keys are canonical: `name|argkey...` with numbers as f64-hex, strings as
  byte-hex, UDim2 as f32-hex scale/int offset, control points as
  `c:<pos>;<left>;<right>`, lists as `l:<elem>;...`.
- `src/core/runner.js`: `luaP2DLit` emits a valid Luau literal for the
  records (nested arrays; negative-zero preserving); `parseProtocol` collects
  `P2D` frames into `res.p2d` (`p2dFail` counts unparsed lines).
- `tools/p2d_collect.js`: record run -> `<out>.json` (cfg.p2d shape).
- `tools/p2d_roundtrip.js`: integration smoke: record -> mutated replay
  (proves short-circuit) -> original replay (proves exact reproduction,
  including -0). Verified ROUNDTRIP-OK under the fresh binary.

Gates: with `cfg.p2d`/`cfg.p2d_record` unset the wrapper is not installed and
behavior is byte-identical to before; `scripts/verify_final.py` passes 6/6.

**Fresh bin/luau** (local, binaries are not tracked on main; master's bin/ is
the session-10 build): Luau 0.739 rebuilt via `scripts/build_luau_ours.py` --
lveclib vector-metatable left writable (verified: `getmetatable(vector.create())`
writable directly) + Repl `__lph_setro` hook (verified: callable; envlog uses
it to mutate real stdlib clones in place preserving pairs() order).

**Known limitation (documented, by design)**: replay answers are keyed by call
args; state-dependent methods (no args, e.g. GetLength after SetControlPoints)
assume a deterministic replay of the recorded call sequence -- the same
assumption the tw152 cache makes. Identity-sensitive proxies are re-created on
replay (correct VALUES, fresh identities).

## 4. Next steps (in order)

1. v15.2 x4 (1,2,5,6): static decode of the mapped chain -- drive
   ks/rP/MP/nP offline against `rs` (session 10 mapping); the P2D replay
   cache + records are the second lever if any residual stage key still
   reads Path2D answers.
2. v14.x x3: test larpcorrupt v14 engines empirically (Linux, our bin/luau);
   luauvmp static dispatcher specializer as fallback; 4fundsagent artifact
   data for the v14.7 SoA layout.
3. v150_dispatch: trap-before-dispatch remains; revisit after 1/2 with the
   freed pipeline capacity.
4. Request token scope for `pao93-commits/deo-pipeline` (or confirm rename)
   to complete the originally ordered diff.
