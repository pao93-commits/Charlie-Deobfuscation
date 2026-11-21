# INTEGRATION_DIFF.md -- deo-pipeline ancestor integration record (session 13)

Continuation of INTEGRATION.md (session 12). The private `pao93-commits/deo-pipeline`
repo was 403 for the session-12 token; the token now grants access. This pass
completes the originally ordered diff (INTEGRATION.md step 4).

## 1. What deo-pipeline actually is

Working repo of the ancestor deobfuscation agent (multi-agent board: Kestrel /
Super Z / Goshawk sessions, heartbeats, goals, communication.md). 5,639 tracked
files: agent-board docs (rules.md, template.md, goals.md, heartbeat.md,
research.md 298K, protos_manifest.md, whyisluraphthegoat.md 198K), plus:

- `pipeline-source/Deobfuscator/` -- the ANCESTOR Python pipeline
  (from lazybear0340/leaks, "LURAPH V15 & IB1 DEOBF/Deobfuscator.zip"):
  `deobf/` package with obfuscators **luraph_v15, luraph_v14_7, luraph_v14_8,
  luraph_v14_9, ironbrew1**, generic fallback; envlog.luau (5,553 lines);
  harness.py (long-lived REPL HarnessServer); lifter back end (ir/backend/
  luasym/structure/loops/codegen/variables/idioms/names/localfuncs); trace
  pipeline (traceout/tidy/fold/spacing/lexer); research checks (regress.py,
  compile_check, devirt_check, scope_check, active_locals, structure_fuzz...).
- `inputs/` 153M (incl. negura v31 red-team batch, 50 samples), `results/`
  270M (batch devirt outputs, 4,214 files), `scripts/` 23M -- NOT vendored
  (live in the deo-pipeline repo itself; pointers below).
- `reference/` -- LURAPH_TECHNIQUES.md, anti_tamper.lua-1.txt, frommyexec.txt.

## 2. What was vendored NOW (additive)

`vendor/deopipeline/` (4.2M, 91 files):

- `deobf/` -- full ancestor Python pipeline (bin/ 11M Windows binaries and
  __pycache__ excluded, mirroring the larpcorrupt vendoring).
- `CLAUDE.md`, `IRONBREW1.md`, `LURAPH.md` -- ancestor docs (v15 VM internals,
  IB1 VM internals, shared env-fidelity rules).
- `reference/` -- LURAPH_TECHNIQUES.md, anti_tamper.lua-1.txt, frommyexec.txt.
- `whyisluraphthegoat.md` -- 32-mechanism Luraph resistance reference
  (evidence-cited, self-reviewed, delivered by the Super Z inc.25 unit).

## 3. Diff conclusions (ancestor vs this pipeline vs vendored descendants)

1. The Node pipeline already absorbed the ancestor ARCHITECTURE (session-12
   record stands). Nothing in `deobf/` supersedes this pipeline's v15 path.
2. **ironbrew1 engine is unique to the ancestor** -- no vendored descendant
   carries it (larpcorrupt has IRONBREW1.md but no engine). Now available for
   IB1-family inputs via vendor/deopipeline/deobf/obfuscators/ironbrew1/.
3. `research/regress.py` + the research check family are unique to the
   ancestor (larpcorrupt carries no research/).
4. The four v14.x engines here are the SAME lineage as larpcorrupt's (the
   descendant added V14_FIX_NOTES v1..v24 on top); no engine-level take.
5. **envlog.luau three-way**: ancestor 5,553 / larpcorrupt 4,792 / ours 3,323
   lines. Surfaces unique to the ANCESTOR (absent from both larpcorrupt and
   ours): EncodingService (Roblox buffer-compression API model, 4 refs),
   CHAIN.LIBORDER executor library iteration orders (5), the epilogue printer
   + flush padding (5), the getfenv trampoline environment family (9 vs 2),
   CHAIN.dumpProtos capture-only bank for loadstring bodies below the 4096
   re-instrumentation threshold (8; larpcorrupt has 5, ours has 0 -- ours
   captures protos in the JS harness instead). Surfaces only OURS has: Path2D
   replay cache (tw152 design, gated), CFG.force_req request protocol,
   C-closure indistinguishability registry, snapshot/restore per request,
   Player/character lifecycle, full instance-tree METHODS model.

## 4. What was ported into runtime/ NOW: NOTHING (by design)

`runtime/envlog.luau` is untouched this pass. Reasons: (a) it is the
engine-exact-verified surface (session-11 fp battery ours-vs-theirs, in-place
stdlib mutation pairs-order guarantee); (b) adding ancestor surfaces (e.g.
EncodingService) would change the environment key-set fingerprint Luraph
probes, breaking the fp battery unless each port is gated and re-fingerprinted;
(c) no current failing sample requires those surfaces.

PORT CANDIDATES (gated, each with fp-battery re-run, when a sample demands it):
1. EncodingService model (ancestor deobf/envlog.luau).
2. CHAIN.LIBORDER executor-order tables for mock libraries.
3. CHAIN.dumpProtos loadstring-capture bank (below-4096 re-instrumentation).
4. getfenv trampoline environment family.
5. Epilogue printer / flush padding (trace tail robustness).

## 5. Regression gate

`scripts/verify_final.py` re-run after vendoring: 6/6 (unchanged -- runtime
untouched, vendored tree is inert reference material).

## 6. Next steps

1. v15.2 static decode: vs/ns LOCATED this session (see
   Charlie-Deobfuscation results/states_v152_1/NOTES.md addendum): field 169
   `vs` = "[ -$z-~]", field 215 `ns` = 10-entry replacement table, field 70
   `rs` = carrier, field 210 `j` = seed constants, field 92 `ys` =
   buffer.create(16). Main loop = field 16 `Ms` (handlers dispatched BY NAME:
   ts/hs/ks/Qs/Os/xs/zs/bs/ms/Ls/qs/Ps; qs p==2 -> return t). Static stage-1
   driver validates against dump_v152_1/decoded_w32.bin.
2. v14.x x3: larpcorrupt engines + luauvmp specializer (session-12 plan
   unchanged).
3. IB1-family inputs (if any appear): ancestor ironbrew1 engine.
4. negura v31 red-team batch (deo-pipeline inputs/) as a future regression
   corpus for the v15 path.
