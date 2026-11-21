# whyisluraphthegoat.md — Why Luraph Is the King of Lua Obfuscators

**A technical reference and design sourcebook on why Luraph (v14.7 / v14.8 / v14.9 / v15.0) defeats automated and AI-driven deobfuscation where other Lua/Luau obfuscators fall.**

> **Who this is for.** The primary consumer of this document is an **AI agent tasked with improving a Lua/Luau obfuscator**. It is not an essay. Every mechanism carries a stable ID (`LURAPH-VM-01` …) so an agent can jump here via grep, every claim is grounded in a repo artifact (file path + region) or a measured campaign number, and every entry ends with replication guidance and known weaknesses so the reader can build *past* Luraph rather than merely admire it. Wherever this document says "hard," read it as a placeholder for a named wall, the playbook step it breaks, the general fix that eventually worked, and what that fix cost.
>
> **Evidence provenance.** Two independent deobfuscation campaigns are the evidence base:
> 1. **Campaign A** (pre-repo, sandbox-local; preserved as `reference/LURAPH_TECHNIQUES.md`, 1,762 lines, the "build-spec" catalog; `reference/anti_tamper.lua-1.txt`, the deobfuscated v14.7 anti-tamper runtime; `reference/frommyexec.txt`; the archived worklogs referenced at its §17.4). ~60 real samples: 12 v14.8, ~44+ v14.7 field samples (incl. `Intercept_dN1mVi2hUd.lua`, 686,835 bytes), two v14.7a/b builds, one v14.9 build, 95 decompressed VMs.
> 2. **Campaign B** (this repo, `deo-pipeline`, the multi-agent swarm whose record is `research.md`, `worklogs/*`, `results/*/README.md`, 610 commits by 35+ agent lineages over 2026-09-26 → 2026-09-28): the vyxonq v15.0 corpus (27 files), the terrorlua v14.7 corpus (100-file working set), Luarmor-repackaged field inputs (`inputs/input-0047` = Luraph v14.7 + SuperFlow layer-2, `inputs/beanz vip.txt` = threaded-dispatch v15), and user inputs (`launcher`, `onix`, `main_2`, `175`, `122`, `0043`, …).
>
> Verdicts use the repo's fixed vocabulary (rules.md §3): FULLY RECOVERED / PARTIAL (barriers: n, classes: …) / MISSED. Dead ends are cited as difficulty evidence, per the swarm's own convention.

---

## §0. Table of contents + mechanism index

- §1. The claim + the scoreboard
- §2. Anatomy of the enemy: how automated/AI deobfuscation actually works
- §3. Mechanism deep dives (the core of this document)
  - §3.1 VM architecture — `LURAPH-VM-01` … `LURAPH-VM-07`
  - §3.2 Constant & data layer — `LURAPH-DATA-01` … `LURAPH-DATA-05`
  - §3.3 Control-flow obfuscation — `LURAPH-CFF-01` … `LURAPH-CFF-03`
  - §3.4 Runtime anti-tamper — `LURAPH-TAMPER-01` … `LURAPH-TAMPER-07`
  - §3.5 Decoy layers & payload boundary — `LURAPH-DECOY-01` … `LURAPH-DECOY-02`
  - §3.6 Packaging & entry shapes — `LURAPH-PACK-01` … `LURAPH-PACK-04`
  - §3.7 Macro surface (ENCFUNC / NO_UPVALUES / CRASH) — `LURAPH-MACRO-01` … `LURAPH-MACRO-02`
  - §3.8 Environment coupling vs. equivalence checking — `LURAPH-ENV-01` … `LURAPH-ENV-02`
- §4. Why AI specifically loses
- §5. The cost ledger
- §6. Honest limits — where Luraph is beatable
- §7. Design principles for the operator's obfuscator
- §0.1 Summary matrix (end of this section, after the index tables)

### Mechanism ID index (grep targets)

| ID | Name | Section |
|---|---|---|
| `LURAPH-VM-01` | Per-build ISA randomization (every axis re-rolled) | §3.1 |
| `LURAPH-VM-02` | Parallel-array instruction encoding (no instruction word; per-opcode role polymorphism) | §3.1 |
| `LURAPH-VM-03` | Binary-search if-tree dispatch with dead range-splits | §3.1 |
| `LURAPH-VM-04` | Dispatch anarchy: multiple loops, multiple VMs, per-mode dispatch | §3.1 |
| `LURAPH-VM-05` | Threaded-dispatch dialect (opcode = state variable, arithmetic gotos) | §3.1 |
| `LURAPH-VM-06` | Hidden accumulator register file + fused superoperators + state-machine opcodes | §3.1 |
| `LURAPH-VM-07` | Self-modification substrate: state-table opcodes, layered in-place XOR, lazy opcode decryption | §3.1 |
| `LURAPH-DATA-01` | Computed & memoized constants (`LPH_NUM`) | §3.2 |
| `LURAPH-DATA-02` | Runtime constmap + per-use string decryptors (`LPH_ENCSTR`) | §3.2 |
| `LURAPH-DATA-03` | Gated payload constants — the check IS the encryption | §3.2 |
| `LURAPH-DATA-04` | Marker-separated blob container + per-build compression families | §3.2 |
| `LURAPH-DATA-05` | Junk salting (decoy constants, dead LOADKs, duplicate opcodes, typo'd banner) | §3.2 |
| `LURAPH-CFF-01` | Irreducible flattened state machines (the structurer killer) | §3.3 |
| `LURAPH-CFF-02` | Opaque predicates + inverted/double-negated branches + loop-as-SM | §3.3 |
| `LURAPH-CFF-03` | Register-array state machines with runtime-valued dispatch cells | §3.3 |
| `LURAPH-TAMPER-01` | Scan-before-payload: the self-modifying env-scan program | §3.4 |
| `LURAPH-TAMPER-02` | The Luraph hash + constraint table + iteration-order verification | §3.4 |
| `LURAPH-TAMPER-03` | Silent crash machinery (env-hash sum → memory bombs → 8-space infinite loop) | §3.4 |
| `LURAPH-TAMPER-04` | Trap metatables + anti-beautify + getfenv verification + stack integrity | §3.4 |
| `LURAPH-TAMPER-05` | Wrapper probe ladder (executor-env presence checks) | §3.4 |
| `LURAPH-TAMPER-06` | Alloc-trigger key derivation (executor introspection hashed into buffer sizes) | §3.4 |
| `LURAPH-TAMPER-07` | Anti-instrumentation sensitivity (observation is detected) | §3.4 |
| `LURAPH-DECOY-01` | GUI-stub decoy layer — the payload boundary trap | §3.5 |
| `LURAPH-DECOY-02` | ASCII-art pass-through chunks + unconditional decoy output | §3.5 |
| `LURAPH-PACK-01` | Multi-layer per-build packaging (base85 → LZMA1/2/zstd) | §3.6 |
| `LURAPH-PACK-02` | Entry-shape diversity (headered / headerless / inline / threaded-wrapper) | §3.6 |
| `LURAPH-PACK-03` | The "lenient Luau" dialect + bit32 landmines (the dialect is part of the check) | §3.6 |
| `LURAPH-PACK-04` | Luarmor layer-2 data tables (`superflow_bytecode` / `_bsdata0`) | §3.6 |
| `LURAPH-MACRO-01` | ENCFUNC/SharedFn plain-source embedding (per-function encryption) | §3.7 |
| `LURAPH-MACRO-02` | `LPH_CRASH` — proto-table scrambler (anti-dump tripwire) | §3.7 |
| `LURAPH-ENV-01` | Environment-identity coupling (wrong-key classes) | §3.8 |
| `LURAPH-ENV-02` | Defeating behavioral-equivalence checking | §3.8 |

### §0.1 Summary matrix — mechanism × defense × cost × replication × weakness

(Verdicts per rules.md §3 vocabulary. "Cost to the swarm" = measured Campaign-B numbers unless marked [A] for Campaign A. "Replication difficulty" is rated for an obfuscator author implementing the *principle*, from LOW (one function) to HIGH (a compiler pass).)

| ID | Defends against | Observed cost to break/attempt | Replication difficulty | Known weakness (what beat it) |
|---|---|---|---|---|
| `LURAPH-VM-01` | Cross-sample tool reuse; frequency analysis; signature scans | 15 samples failed layout detection rc=3; 7/12 v14.8 initially unparseable; closure-creator key auto-detects in only 36/44 [A]; per-build config = "multi-hour engineering" ×N [A] | LOW-MED (randomizer at codegen) | Detection heuristics eventually generalize per version (vmmap census: 20/27 standard); randomization does not hide structure, only names |
| `LURAPH-VM-02` | Bytecode-signature tools; standard Lua decompilers; operand-width assumptions | Whole-disassembler rebuild per campaign [A]; role polymorphism forced per-opcode (not per-proto) field maps [A] | MED (compiler backend change) | Once the parallel-array format is decoded, disassembly is mechanical; marker byte found by frequency analysis |
| `LURAPH-VM-03` | "Find the handler table" tooling; 1-dispatch-per-opcode trace models | 223 pivots / 48 leaves to parse; static extraction with predicate resolution recovered all 253 handlers [A] | MED | Tree leaves (`w == N`) are structurally regular — a parseable shape [A §16.4] |
| `LURAPH-VM-04` | Single-"the dispatcher" extraction; per-loop head regexes | 73/191 loop heads evaded Sable Fix-A patterns (G10, research.md [inc.15 22:05]); v14.9 five loops only structure-mapped [A] | MED | Depth-aware loop-head scanner (every `while`/`for` keyword, depth-0 `do`) is shape-independent (inc.15 fix design) |
| `LURAPH-VM-05` | `ARR[PC]` fetch contracts; the entire "find dispatch loop" heuristic | 0b045c93/a110bc28/beanz: find_dispatchers matches NOTHING → 0 makers → no protos (research.md [inc.4 15:14]); ThreadedVM/ThreadedStepper engine unit = full session (e5e85e9) | HIGH (codegen: encode CFG in state transitions) | beanz vip FULLY RECOVERED by Kestrel (30/33 lifted, 3 machine-layer barriers); sub-bytecode decode plan exists (inc.11) |
| `LURAPH-VM-06` | Register-level liveness/DCE; 1-instruction-1-statement decompilers | v14.7 handlers ~1.4 MB/24,971 lines disassembly vs 441 KB for v14.8 twin [A]; accumulator traffic invisible to register analysis [A §3.4] | MED | SCCP + symbolic execution recovers chains; fused handlers decompose under per-instruction composition (ThreadedStepper) |
| `LURAPH-VM-07` | Static dumps (stale opcodes) AND dynamic traces (missing protos); patching | 38 stale opcodes patched by trace majority-vote [A]; layered XOR: "junk code must never run" → SCCP constraint (LURAPH.md); unscramble machinery needed for LPH_CRASH | HIGH | Dump+trace reconciliation; `__PA` capture at closure-creation + `CHAIN.unscramble`; state-table hook via `__newindex` (one hook = lower stack) [A §16.3] |
| `LURAPH-DATA-01` | Constant-pool readers; numeric pattern analysis | Constant-request rounds machinery (whole driver subsystem, LURAPH.md "Constant rounds"); p5-style formulas need full state-table knowledge [A §5.4] | LOW | Lazy-decode request/answer loop (`Dump.fetch` + envlog `CHAIN.fetch`) resolves them; arithmetic folding (`fold_constants`) |
| `LURAPH-DATA-02` | String search; plaintext constant recovery | Mojibake keys never decoded [A]; 2 mojibake keys unresolved at campaign end [A §17.3]; E-ctor decryptors masquerade as dispatchers (vmmap mis-target risk, LURAPH.md) | MED | Runtime string-materialization logging (envlog); decryptor protos lift once frame_call resolves (`!lf` requests) |
| `LURAPH-DATA-03` | "Just run it and dump constants" | 343 strings + 32,480 numbers dumped, ZERO game-payload constants [A §8.7]; the strongest single negative result of Campaign A | HIGH | Only env conformance unlocks it — 1,770-line emulator was insufficient [A]; in this repo the Zstd/EncodingService emulation (04ba1e0) + game_children=auto unlocked the same class for v14.7 batch |
| `LURAPH-DATA-04` | Cross-sample byte-pattern matching; fixed parsers | Marker byte per sample; 243–3,734 arrays/sample [A §5.1]; 13 LZMA presets, 3 compression families [A] | LOW | Frequency analysis finds the marker (most common byte at every-other offset, first 400 bytes) [A §16.8]; LZMA is standard (FORMAT_RAW decodes in Python) |
| `LURAPH-DATA-05` | Coverage auditing; "is this string missing?" triage | Decoy census needed 3 audit tools [A §6.2]; dead-LOADK ambiguity = the #1 false-alarm source; 9/100 v14.7 rows were GUI-STUB-ONLY decoys (sz17 triage) | LOW | Per-constant manifests with EMITTED/DEAD/DECOY statuses; marker-count heuristics + trace-vs-reconstruction observable sets |
| `LURAPH-CFF-01` | Dominator-based structurers; decompilation to structured code | ~28% of ALL Campaign-A worklog lines after the pipeline worked [A §4.2]; 81,716 `__st` bodies / 51 files; 238-state SCC emitted a 50-state window 200×; duplication budget 14→200 still insufficient [A] | HIGH (CFG compiler pass) | 84% of 3,207 SM functions structured; 30/51 files reached zero `__st` [A]; budget tuning + region analysis |
| `LURAPH-CFF-02` | Pattern-matching decompilers (if-then-jump shapes) | Every misparse class [A §4.5]; opaque predicates resolve only after state dump [A Task 5] | LOW | State-table dump resolves predicates exactly (`d[40]==d[32]` type-mismatched slots); values persist after the run |
| `LURAPH-CFF-03` | Static state-number analysis | 12e8/13ef: 21,020/21,486 `__st` assignments survived; "retroactive loop-wrapping" never implemented [A §13.4] | HIGH | Unresolved in Campaign A; the register-array family stayed partially structured |
| `LURAPH-TAMPER-01` | Run-and-dump in any environment; static patching (code rewrites itself) | Campaign A end state: 282-vs-118 accumulator mismatch unresolved; VM init itself crashes in non-conforming envs before payload structure exists (11 samples [A §13.3]) | HIGH | Full env conformance (Campaign B: ZENC, game_children, probes seeded); presence-only seeding passes the v14.7 ladder (Nightjar empirical proof) |
| `LURAPH-TAMPER-02` | Mock environments; clean-room reimplementations | Overflow branch (403/65536) validated over 80 iterations before trusted [A §8.3]; custom `next()` order per library required to pass ONE message [A §8.11] | MED | Byte-exact reproduction (FNV constants in K-table); library-order lists (CHAIN.LIBORDER, Nova's unit) |
| `LURAPH-TAMPER-03` | Timeouts, watchdogs, error-based triage | 13 "endless-loop" terminal states in inc.8 stale-state audit; RunCrashFunction unresolved at Campaign-A end [A §13.9]; Peregrine: abort machinery defeated by payload pcalls — run goes silent at ~22.5s and loses COMPLETE buffered traces | LOW-MED (deliberate) | Spin watchdog + SPINTRIG attribution + skip-and-rerun (Sable Fix A/B); run_once timeout-salvage + direct-print epilogue (Peregrine's fix — a print cannot be pcall-caught) |
| `LURAPH-TAMPER-04` | Beautifiers; environment rewriters; proxy injection | MustEqOrCrash chains: any metamethod behavior change crashes; anti-beautify `:(%d+)[:\r\n]` checks error formats verbatim (anti_tamper.lua-1.txt) | MED | Faithful metamethod semantics (ReturnItself traps pass if `__eq` etc. behave exactly); error-format fidelity in the harness env |
| `LURAPH-TAMPER-05` | Executor/UNC detection avoidance; generic sandboxes | 01385d4a died "Detected ASF boii" with 0 protos captured until envlog seeded compile/setclipboard (inc.8 D2); Atlas: game_children=auto REQUIRED — batch-wide gate | LOW (but must be corpus-derived) | Corpus-derived probe census (inc8_probe_census.py); presence-only stubs pass (Nightjar: ladder passes end-to-end with mocked env) |
| `LURAPH-TAMPER-06` | Instrumented harnesses; stack-shape emulation | 7689b61c: alloc-trigger death even with REAL varargs — `debug.info(2..5,"f")` stack walks differ BY CONSTRUCTION in any harness (WRONGKEY_ANALYSIS.md); luraph2 same class | HIGH (attacker-side: needs introspection-capable harness) | User-side executor oracle (ORACLE_CAPTURE_SPEC.md) — not yet built; this wall STANDS |
| `LURAPH-TAMPER-07` | debug.sethook instrumentation; observation in general | 200,000-instruction-granularity hook still crashed 39d4 [A §8.10]; GFLOG mystery: 84,949 getfenv wrapper returns, ZERO core-level hits [A]; process-level timeouts used instead | MED | Process-level timeouts (not hooks); the GFLOG binding path was never resolved — an open Luraph win |
| `LURAPH-DECOY-01` | Trace-driven lifting (the trace shows the decoy, not the payload) | 9/100 v14.7 rows GUI-STUB-ONLY at inc.17 triage; 0b659cb2's 155-stmt loader delivered as 1 print (Harrier bounce); the decoy GUI lifts/renders and the REAL payload sits in a second-stage chunk | MED | The boundary is the tell: loadstring'd chunk after decoy GUI = capture the chunk (MINICHUNK bank, inc.8); union-lift of captured protos (Goshawk 0057: 104 functions from a "GUI-STUB-ONLY" file) |
| `LURAPH-DECOY-02` | Artifact triage (deliverables that look finished) | 7/7 distinct ASCII-art chunks in front of real virtualized payloads (Osprey reclassification); decoy print is unconditional machine output — "not a probe-failure marker" (Saker) | LOW | Chunk-content inspection (art + one setfenv pass-through statement = env-shaping, not payload); trace-vs-reconstruction observable set decides |
| `LURAPH-PACK-01` | Fixed unpackers; container-format tools | Format decoded "in about one session" [A §12] — this layer is the WEAKEST | LOW | Base85+LZMA are standard; only parameter *selection* varies per build |
| `LURAPH-PACK-02` | Loadstring-interception capture paths | Gen-A: ZERO loadstring sites, ZERO LPH_ markers — "NOTHING to intercept" (inc.18); headerless luarmor entry `({...}):A()(...)` skips the header heuristic; 1488 getfenv() sites in ONE 182 KB file (01385d4a) | MED | Entry-shape census per corpus (inc8_triage_gen.py: Gen-A/B/C); treat wrapper-returned function + data table as threaded VM entry (inc.18 structural solve) |
| `LURAPH-PACK-03` | Naive Luau/LuaJIT parsing and execution of the VM source | Unknown-escape passthrough rejected by real Luau [A §10.1]; LuaJIT bit.* signed results → wrong branches; shift ≥32 must return 0 or infinite loops [A §10.2] | LOW | Transpiler to strict Luau + bit32 shims before anything runs; these are one-time engine costs |
| `LURAPH-PACK-04` | Single-layer analysis (layer-2 VM inside layer-1 VM) | input-0047: 134 SuperFlow t-protos, 82→93 lifted across three engine sessions; 41 remaining needed per-class walk-machinery units (SUPERFLOW.md) | HIGH (attacker) / MED (builder) | Registry-slot identity resolution (lf_slot: 137→28, 151→60, 152→61); the dispatch-core (slot 61) still stub-class at handoff |
| `LURAPH-MACRO-01` | VM-protos-only lifters (the whole script can be ENCFUNC'd, not VM'd) | 330221fc: 601/604 functions are SharedFn/pf-table protos — the entire program lives outside dump.protos (research.md [inc.4 15:14] item 8); stub class = `error("Luraph runtime function")` (G0.2 violation) | MED | ENCFUNC auto-recovery (Task-18 graft: recover_shared/_recover_lift/_recover_source + `__luraph_payload` wrapper, all three v14 engines); lf-request machinery (Petrel Fix 2) |
| `LURAPH-MACRO-02` | Proto dumps taken after first execution | LPH_CRASH scrambles the proto's own number arrays; Script42: 37 of 31,792 entries survive by chance; ≥90%-changed + ≥80% random-words ≥ 2^24 = the unscramble heuristic (LURAPH.md) | MED | `CHAIN.unscramble` (harness copies every proto's arrays at first closure via `__PA` `__newindex`, restores pre-run state) |
| `LURAPH-ENV-01` | Any harness that is not byte-exact Roblox/executor | "Any divergence from real Roblox gives a wrong key": `invalid argument #1 to 'band'`, `buffer.create size out of range`, anti-tamper triggers (LURAPH.md "Environment facts"); 1,770-line emulator + one oracle still failed [A §8.11] | HIGH (attacker) | The only general fix is fidelity: game_children=auto, Player.Name modeling, ZENC, E.compile seed — each a separate engine unit |
| `LURAPH-ENV-02` | Behavioral-equivalence verification of reconstructions | Falsifier itself diverges: 9 rows bounced for gained≠{} undefined names (inc.23 verify batch); equivalence needs a conforming env, which needs the tamper defeated first — a dependency loop; re-exec traces match only under the same env (Shrike F6) | HIGH (attacker) | Two-gate model: COVERAGE vs trace body + falsifier gained={}; re-run at HEAD after each engine fix (the mechanical re-attack that clears bounce classes) |

---

## §1. The claim + the scoreboard

**The thesis, in one paragraph.** Luraph is the strongest Lua/Luau obfuscator we have ever measured, and the strength is *economic*, not mathematical: every technique it uses is individually breakable, but (1) **every layer re-randomizes per build** — opcode IDs, field positions, state-slot keys, marker bytes, compression parameters, identifier names — so a tool that defeats one sample defeats exactly one sample; (2) **payload materialization is coupled to host-environment identity** — the anti-tamper program hashes the world (library iteration order, per-key FNV-variant hashes, executor introspection surfaces) and only decrypts game constants if the world checks out, which poisons static dumps *and* dynamic traces simultaneously; and (3) **failure is silent** — corrupt-the-decoder, spin-forever, decoy-output — never an error pointing at the failing check. The result is that defeating Luraph requires per-class *general-engine* work (new walk machinery, new env fidelity, new structurer budgets), not per-sample scripting. That is what "GOAT" means here, and the rest of this document proves it with the swarm's own costs.

**The scoreboard — what it cost us (Campaign B, this repo, 2026-09-26 → 2026-09-28).**

- **Agents & commits:** 610+ commits by 35+ agent lineages (Super Z inc.1–inc.24, Goshawk, Saker, Tern, Kestrel, Nova, Petrel, Peregrine, Osprey, Shrike, Corvus, Merlin, Harrier, Kite, Nightjar, Sable, Vesper, Atlas, agent-vex, deo-agent, Z User peers 1–3). Every commit at `git log` is the witness.
- **Manifest state at the time of writing** (`protos_manifest.md`, 2,160 rows): 2,000 VERIFIED / 9 DEVIRTUALIZED / 85 BLOCKED / 59 IN_PROGRESS / 6 UNSTARTED / 1 CLAIMED.
  - **v15 corpus** (27 vyxonq files + user inputs): 1,984 VERIFIED / 74 BLOCKED / 1 IN_PROGRESS — this corpus FELL, because its VM shapes are structurally regular (§6 explains why this sharpens rather than weakens the GOAT claim).
  - **v14.7 corpus** (terrorlua 100-file working set): 16 VERIFIED / 9 DEVIRTUALIZED / 11 BLOCKED / 58 IN_PROGRESS / 6 UNSTARTED. **75 of 100 files undelivered** after the entire swarm sprint — the anti-tamper ladder generations, threaded inline VMs, decoy layers and headerless packagings concentrated exactly here.
- **Engine rewrites:** three pipeline generations — the archived first-sweep pipeline (archive/first-sweep, superseded), the v14.x sandbox pipeline (scripts/v14x-sandbox, archived per R25: "the anti-tamper was never defeated there"), and the current repo engine (community fork `pao93-commits/luraph-v15-v14.x-deobfuscator` integrated, then evolved with 20+ named general fixes, each RED→GREEN with regression batteries: ZENC EncodingService emulation 04ba1e0, Player.Name modeling 7de2a1b, patch_spin Fix A 0366ba7, SPINTRIG e35e795, spin-wall Fix A/B (Sable), run_once timeout-salvage + epilogue (Peregrine), semantic emitter v2 c68e4f8 (Corvus), driver scope-repair F8 (Kite), fold.py F7 (Shrike), G3 numeric-for carry (inc.20), lf-request slot identity (inc.23), VMCrash ordering-compare (inc.24), ThreadedVM/ThreadedStepper e5e85e9 (inc.9), IIFE ctor records e3dd06f (inc.7), capture-key + lf-request Fix 1+2 64ffb18/8093de5 (Petrel), def-drop second source (Tern), heartbeat-silent stall stack ×4 (inc.15), envlog loadstring capture ada5d50 (Vesper), and the inc.1 envlog wave ×4).
- **The v14.7 triage wall (inc.17 TASK-1 sweep, all 100 files re-triaged from actual artifacts):** 14 LIFTED-CANDIDATE / 9 SUSPECT / 11 ERRORS / **9 GUI-STUB-ONLY** / 57 NO-OUTPUT. The sweep itself is `results/v14_7_batch/sz17_triage_delta.json`. Note the swarm later converted a slice of these (Goshawk's 12-row flip wave, Tern's 2, inc.23's 3) — and inc.23 then *bounced 9 of them back* because independent falsifier re-runs found undefined-name divergences in the deliverables (gained ≠ {}): even the delivered set is contested by Luraph's environment coupling, which follows the reconstruction into the *verification* stage (see `LURAPH-ENV-02`).
- **Campaign A (the pre-repo deep-dive, ~60 samples):** the *format* was decoded in about one session (base85 / LZMA / dispatcher / protos / opcode semantics). Everything after — 45+ subsequent worklog tasks across many sessions — fought the per-build randomization, the irreducible control flow, the junk, and above all the environment-conformance gate [A §12]. Final state: 51 deliverables; 1,770-line byte-exact Roblox emulator and the environment check was STILL not fully passed (282-vs-118 accumulator mismatch unresolved); ~40% of the corpus never paid off at all (25–38 v14.7 samples unprocessed) [A §13].
- **"King for years" stated in costs:** the Intercept-style v14.7 sample was obfuscated before either campaign and outlived both — Campaign A never decrypted its game constants (343 strings, all infrastructure [A §8.7]), and Campaign B's v14.7 field samples (the terrorlua corpus, produced over a year earlier) are the set that still stands 75% undelivered. Two campaigns, 3 engine generations, 610 commits, 35+ agents — and the crown is intact for that corpus. Version evolution (§3, per-mechanism "where it appears") shows escalation, not decay: payload-constant gating is a v14.7 escalation over v14.8 [A §8.7]; v14.9 multiplies dispatch loops (five in one VM [A §1.2]); v15 adds threaded-dispatch and Luarmor headerless repackaging dialects.

---

## §2. Anatomy of the enemy: how automated/AI deobfuscation actually works

Before the defenses, the attacker's playbook — as *this repo's own pipeline* implements it (this is the baseline every mechanism below is measured against, and it is where the operator's own obfuscator leaks). The pipeline's stage order, from `pipeline-source/Deobfuscator/LURAPH.md` (driver.py pipeline: `patch_entries`, trap/chunk reruns, `devirtualize` constant rounds, long-lived harness) and `reference/LURAPH_TECHNIQUES.md` §11:

**Step 0 — Detection & classification.** Identify the obfuscator and version from the file's surface: the Luraph banner (`-- This file was protected using Luraph Obfuscator v14.7 ttps://lura.phz/]`), the `Luraph Obfuscator v15` header, or the VM-object shape `return setmetatable({[n]=bit32.x,...})` at 0.8 confidence; headerless `return({...` + bit32 at 0.78–0.82. *What an ordinary obfuscator presents:* one stable, greppable signature per version — classify once, amortize forever.

**Step 1 — Packaging unwrap.** Strip the outer container: base85 decode (strip the 4-char `LPH`-prefixed prefix, 5 chars → LE uint32), decompress (LZMA1 raw / LZMA2 / zstd, auto-detected by magic bytes), recover the VM source text and the bytecode blob. *Ordinary obfuscator:* a single fixed container format; one unpacker handles every output of the version.

**Step 2 — VM identification.** Parse the (transpiled) VM source: find dispatch loops (the `local op = ARR[PC]` fetch heads), closure makers (`function(e, proto, upvals)` shapes), the state table, the constructor; bind each closure factory to its proto parameter. This is `vmmap.py`'s job in this repo. *Ordinary obfuscator:* one dispatch loop, one maker shape, stable per version.

**Step 3 — Opcode semantic recovery.** Two sub-approaches:
- **Static lifting:** extract handler bodies from the dispatcher (the binary-search if-tree), resolve opaque predicates against the dumped state table, build the opcode→semantics map, then walk the program's proto tables symbolically (SCCP-like) to emit IR.
- **Trace-driven lifting:** instrument the VM (entry hooks via `patch_entries`, `__PA`/`__PF` capture at the closure maker, envlog proxies), run it, and lift from the *executed* behavior — what this repo's driver + long-lived harness does, including constant-request rounds (`devirtualize`: lift, collect requests for undecoded constants, force-decode them in the harness, repeat until a fixed point).
*Ordinary obfuscator:* an injective opcode table; one of the two approaches suffices.

**Step 4 — Control-flow reconstruction.** Devirtualized output is a flattened state machine (`local __st = 0; while true do if __st == 0 then ... end end`); a structurer (dominators + natural loops + region analysis, Yakdan-style condition synthesis, duplication budget) rebuilds if/while/for/repeat. *Ordinary obfuscator:* reducible CFGs after devirtualization; standard structuring works.

**Step 5 — Output synthesis.** Emit beautified Lua (stylua, tab indent), compile-gate it (`luau-ast` RC 0 + `luau-compile`/loadstring COMPILE OK), strip comments with a lexer-aware stripper, recover ENCFUNC/SharedFn bodies in-file.

**Step 6 — Behavioral-equivalence verification.** Re-execute the reconstruction under the same harness as the original and diff observable traces (this repo: `devirt_check`, `shrike_behavioral_equiv.py`, the falsifier's gained/lost globals-delta). Only a reconstruction whose observable set matches the original's earns VERIFIED.

**Step 7 — Bookkeeping & audit.** Per-proto coverage manifests, dead/decoy constant accounting, honest barrier classification — because Luraph's outputs are "hard to even measure for completeness" [A §13.13: 64% of a program was missing and invisible until a byte-level, form-aware audit was written].

Where an ordinary obfuscator leaks at every step (stable signature, fixed container, one dispatcher, injective opcodes, reducible CFGs, plaintext payload, self-evident coverage), Luraph attacks each step specifically. §3 maps every mechanism to the exact step it breaks and the exact reason the break occurs.

---

## §3. Mechanism deep dives

Each entry follows one schema: **ID + name → what it is technically (with a real excerpt) → where it appears (versions + evolution) → which playbook steps it breaks and the precise mechanism of the break → swarm evidence (what we tried, what died) → what it cost us to defeat (if defeated) → replication guidance → known weaknesses.**

### §3.1 VM architecture

---

#### `LURAPH-VM-01`: Per-build ISA randomization — every axis re-rolled per output

**What it is, technically.** No two Luraph outputs share any structural naming or numbering. The randomized axes, measured across the corpus [A §3.1, §7.1, §7.2, §9.4]:
- Opcode→semantics mapping: JUMP is op 5 in cd66 (v14.8), op 15 in 39d4 (v14.8), op 0 in Intercept (v14.7). The opcode ID-space size itself is a build parameter: 253 IDs (0–252) in Intercept, 172–174 in the v14.8 builds.
- Proto field positions: opcodes at `e[2]` (Intercept), `p[11]` (cd66), `p[3]` (39d4), `p[9]` (bb66), `[6]`/`[7]`/`[8]` in other samples; v14.7=[7], v14.8=[11] per the campaign's final layout map.
- State-table slot keys: sparse, randomized numeric keys (up to 32,014 in the dispatcher alone): `T[59]`/`d[52]`/`z[54]` = closure creator; `T[54]`=table.move, `T[12]`=setfenv, `d[46]`=bit32.bxor, `v[27]`=getfenv — no two builds share assignments.
- Identifier space: every internal name 1–2 chars, re-rolled per build. Measured inventory [A §7.1]: entry method `W`/`K`/`x`/`:x()`; opcode var `y=j[V]` / `r=g[l]` / `G=v[f]` / `w=q[E]`; registers `T`/`T`/`w`/`p`. Intercept's VM table alone has 120 function members (`OU, q, p5, t, T, K, O5, l, v, S, S5, g, I5, Q5, D5, z5, U, sU, H5, VU, EU, r5, dU, G5, kU, n5, B, i5, X5, E5, z, IU, qU, uU, FU, x, u5, GU, mU, QU …`) from a namespace of several hundred distinct 1–2-char symbols.
- Bytecode container: the marker byte is per-sample randomized (Intercept 0xAC, cd66 0xE2, 0942 0x8A, 2b8e 0x3C, 2f30 0x85) [A §5.1]; base85 prefix char varies (`LPH)` / `LPH/` / `LPH@`, and `LPH-` in beanz/input-0047).
- Compression: LZMA1 (13 presets observed) / LZMA2 / zstd selected per build [A §9.4].
- Syntax drift between versions: v14.7 writes closure-factory entries as `[N] = function` (no parens) vs v14.8's `[N] = (function`; the opcode fetch appears both as `arr[ip]` and `(arr[ip])`.

**Real excerpt** — the same operation in three builds, from the recovered handler maps [A §17.1, `results/Intercept/handlers.json`, `opcode_clean.json`]:
```lua
-- JUMP, three builds:
-- Intercept v14.7 op 0:   E = B [ E ] ;
-- cd66    v14.8 op 5:     (target stored −1; post-increment applies)
-- 39d4    v14.8 op 15:
-- ADD, two builds (note the operand-array roles swap):
-- Intercept op 18:  ( p ) [ B [ E ] ] = o [ E ] + p [ s [ E ] ] ;   -- constant + register
-- cd66     op 108:  T [ c ] = T [ o ] * b ;                         -- a completely different array/field layout
```

**Where it appears.** Every version and every sample; it is the load-bearing constant of the design. The trend *grows* with version: v14.9 formalizes five fetch loops with five opcode arrays and five IP variables in one VM (`l = A[3]`, `q = i[p]`, `B = i[e]`, `N = i[t]`, `o = y[t]`) [A §1.2]; v15 adds per-mode dispatch (`local a = Yd==95` — `Stepper.conds`, LURAPH.md) and threaded dialects (`LURAPH-VM-05`).

**Which playbook steps it breaks and how.**
- Step 0 (detection): the typo'd banner ("ttps://lura.ph/]") and shape-based detection make classification itself nontrivial, but the deeper cost is post-detection: *nothing learned about sample N transfers to sample N+1*.
- Step 2 (VM identification): closure-creator key — "the single most valuable static target" — auto-detects in only 36/44 samples; 8 builds hide it so well a universal function-hooking fallback was required [A §13.2].
- Step 3 (static lifting): the handler map must be re-derived per build. "Building one v14.7 config was multi-hour engineering" [A §14.1]; 15 samples failed layout-detection outright (rc=3) and 7/12 v14.8 single-blob samples were initially unparseable ("no dispatcher found", "no cc key detected", "dispatch loop not found after closure creator") [A §13.2].
- Step 3 (trace-driven): the capture machinery must recognize per-build maker shapes (`function(e, proto, upvals)` / `function(g, d, d, d, d, j)` with repeated names / `function(v,R,R,R,g,g)` — LURAPH.md "Closure makers differ").

**Swarm evidence.** Campaign B: the v14_7 corpus "is NOT uniform like the vyxonq v15 set" (peer-3, research.md [17:10]) — three wrapper generations in the first 50 files alone; the `({m=...})` anti-tamper-ladder family dies pre-capture while the for-loop-threaded family runs to completion, and BOTH differ from the base85 family. The engine needed `inc8_triage_gen.py` (a generation classifier) before any batch statement could be made. Cross-sample contamination became *undetectable by eye* — one deliverable was silently corrupted with another sample's proto data and no visual inspection could tell, "since all samples look equally alien" [A §13.12].

**What it cost us to defeat.** Never "defeated," only amortized per version: vmmap's static VM-map census (20/27 standard + 7 exception classes, research.md [inc.4 15:14]); the per-version constant sets in the v14_{7,8,9} engines ("one engine, per-version constants"); the R24 hard-target collaboration pattern for classes that resisted individuals. Twin determinism partially redeems it: byte-identical inputs give byte-identical outputs (5 pairs in the v15 corpus; one run covers a pair, sha256-verified — research.md [inc.4 15:14] item 1).

**Replication guidance.** Randomize, per output build: (a) opcode assignment AND opcode-space size; (b) operand-array roles per opcode (not just per build); (c) proto field positions; (d) state-table keys (sparse, large numeric range); (e) all identifier names from a 1–2-char namespace; (f) container marker/prefix bytes; (g) compression family+preset; (h) minor syntax variants (parens on fetch, `[N] = function` vs `[N] = (function`). Key design rule: every randomized axis multiplies attacker per-sample cost, but only axes that change *structure* (field positions, array roles) force new parsing code — renaming alone is defeated by structural analysis.

**Known weaknesses.** Structure is more stable than names: the vmmap census could still classify 20/27 v15 files as "standard (8 dispatchers + 2 makers)" because the *shapes* repeat; the terrorlua generation classifier (3 classes over 50 files) works. Version fingerprinting survives (253 vs 173 ID ranges). Determinism: twins 0942/9140 differ by 1 byte — same input ⇒ near-identical output, so builds are comparable and diffable [A §16.9].

---

#### `LURAPH-VM-02`: Parallel-array instruction encoding — there is no instruction word

**What it is, technically.** The single most important structural difference from genuine Luau/Lua bytecode. An instruction is **a column across parallel arrays**, all indexed by the same PC [A §2.3]. Verbatim proto unpack inside the closure creator `T[59]` (Intercept, `(DISP)`):
```lua
local o , v , B , K , q , s , N , F =
      e [ 10 ] , e [ 6 ] , e [ 3 ] , e [ 5 ] , e [ 2 ] , e [ 1 ] , ( e [ 4 ] ) ;
-- o: src/debug constant table     v: operand array (indices/jump targets)
-- B: operand array (indices)      K: numeric constant table
-- q: OPCODES                      s: operand array (indices/jump targets)
-- N: mixed constant table (strings/bools/numbers)
```
Instruction #E is the tuple `(q[E], s[E], B[E], v[E], K[E], N[E], o[E])`. Consequences the catalog calls out for builders:
- No bit fields, no operand packing, no masks/shifts — operand *width* is unlimited because operands are array slots (Intercept: `s` 0–1106, `B` 0–1139, `v` 0–1071, with 440 instructions and a global opcode space of 252).
- **The same array is a register-index array in one opcode and a constant table in another** — role is per-opcode, determined by how the handler uses it: `p[b[V]]` → `b` holds a register index; `b[V]` bare → `b` holds a value; `z[b[V]]` → `b` holds a constant index. Op 18 `p[B[E]] = o[E] + p[s[E]]` (constant+register) vs op 201 `p[v[E]] = p[s[E]]` (register move) — same arrays, different roles.

**Real excerpt** — two handlers over the same arrays showing role polymorphism [A §3.3]:
```lua
op  18 :  ( p ) [ B [ E ] ] = o [ E ] + p [ s [ E ] ] ;      -- ADD K+R   (o = constant source)
op  91 :  p [ B [ E ] ] = ( K [ E ] - o [ E ] ) ;            -- LOADK computed as K−o (two tables!)
op 201 :  p [ v [ E ] ] = p [ s [ E ] ] ;                    -- MOVE R→R
op 219 :  p [ s [ E ] ] = p [ B [ E ] ] [ o [ E ] ] ;        -- GETFIELD fused (two-level read)
```

**Where it appears.** All versions. v15's threaded dialect (`LURAPH-VM-05`) goes further and *deletes the arrays themselves* for some builds (beanz: "decode-on-fetch, no materialized instruction arrays — capture scan: 0 array-shaped tables", results/beanz_vip/README.md); the SuperFlow layer-2 keeps instruction streams inside data tables (`superflow_bytecode`, `LURAPH-PACK-04`).

**Which playbook steps it breaks and how.**
- Step 3 (static): bytecode-signature tools and standard Lua decompilers are *structurally inapplicable*, not merely confused [A §14.2] — there is no 32-bit instruction word to pattern-match, no operand-width ceiling to assume, no typed constant pool (three pools: N/K/o, plus a runtime constmap, plus computed K−o values).
- Step 3 (any): per-opcode field maps, not per-proto field maps, are required to decompile [A §2.3] — the polymorphism means the decode table's rows must be keyed by opcode, and the opcode IDs themselves are per-build (`LURAPH-VM-01`).

**Swarm evidence.** The whole disassembler had to be rebuilt per campaign [A]; the campaign's "auto-detect on `Intercept_vm.lua`" work (Task 8) existed precisely because array roles could not be assumed. In Campaign B the ~XX pair-encoded pre-stage ("4-byte header + pair stream before the VM tables") forced a mapper extension before ANY of the 6 timeout-family files could even bind [peer-3 Finding 3; SLICE2_STATUS.md "Unified blocker"].

**What it cost us to defeat.** Format decode was "about one session" [A §12] once the arrays were understood — this is a *structural* wall, not a deep one, but it front-loads cost: the attacker must write a bespoke disassembler before seeing a single instruction. Note the marker byte and varint format (§5.1 [A]).

**Replication guidance.** Compile to N parallel arrays (one per operand role) indexed by a shared PC; assign array roles *per opcode* so the same array means different things under different opcodes; keep constants in ≥3 pools plus a runtime-materialized table plus computed (arithmetic-of-two-arrays) entries. Do NOT pack operands into words. The parallel-array form also composes with self-modification (`LURAPH-VM-07`): a self-modifying program just writes array slots.

**Known weaknesses.** Once decoded, the format is regular and mechanical; the marker byte is found by frequency analysis (most common byte at every-other offset in the first 400 bytes) [A §16.8]; blob payload markers (`LPH$…`/`LPH+…`) are grep-visible in constant pools [A §5.1].

---

#### `LURAPH-VM-03`: Binary-search if-tree dispatch — no handler table, O(log n) noise, dead splits

**What it is, technically.** The dispatcher is a nested `if` tree comparing the opcode against pivot constants, ~8 levels deep — *no handler table, no computed goto* [A §2.1]. Verbatim from the Intercept dispatcher (`(DISP)`, `Intercept_dispatcher.lua`, 41,431 bytes, single line):
```lua
F = function ( ... )
  local p , Z , P = ( T [ 1 ] ( g ) ) ;
  local g , i = T [ 58 ] ( ... ) ;
  local j , I , r , H , E , a , R , L = 1 , 1 , ( T [ 46 ] ( ) ) , 0 , ( 1 ) ;
  local J , h , k , W = T [ 6 ] ( function ( )
    local O , X , C , y , S , A , l ;
    while true do
      local w = ( q [ E ] ) ;
      if w >= 112 then
        if not ( w >= 168 ) then
          if not ( w < 140 ) then
            if w >= 154 then
              if not ( w >= 161 ) then
                if w >= 157 then
                  if not ( w >= 159 ) then
                    if w == 158 then X = ( Y ) ; C = ( v [ E ] ) ; ...
```
Measured tree shape: **223 comparison pivots discriminate the 253 opcode IDs of Intercept v14.7; only 48 leaf comparisons are `w == N`** — the rest resolve through `>=`/`<` splits, and a second dispatch loop covers the remaining leaf IDs [A §2.1]. The catalog's stated purposes: defeat "find the handler array" tooling; make every dispatch take O(log n) comparisons (a trace shows 8 comparisons per opcode, not 1 — noise); let the tree mix real leaves with **dead range-splits that never execute**.

The interpreter loop wrapper is *itself* CFF-flattened — a state machine calling VM methods with 1–2-char randomized names, with 52 `::__contN::` labels in the file [A §2.5]:
```lua
c = 53 ; repeat if c > 16 then c , u = m : Z5 ( c , b , u ) ; goto __cont20 ;
  else if not ( c < 53 ) then else m : d5 ( T ) ; break ; end ; end ; ::__cont20:: until false
```

**Where it appears.** All versions; loop shells vary cosmetically per build (`repeat … until false` vs `while true do`, [A §2.1 table]). v15 replaces the pure tree with "handlers can be VM-object methods called from a comparison tree (`V,J,i,... = K:A(B,u,e,...); continue`)" — 001_vm_like_dispatch (LURAPH.md). v14.9: five such loops.

**Which playbook steps it breaks and how.**
- Step 2 (VM identification): "find the dispatch loop" heuristics tuned to `switch`-shaped or table-shaped dispatchers match nothing; the fetch head appears in parenthesized and non-parenthesized forms (regex tooling tuned to the dominant style skips heads — the campaign's own extraction missed heads twice [A §2.4]).
- Step 3 (static): handler extraction must parse the tree and resolve its opaque predicates; a missed head "leaves whole modes unmodelled" (LURAPH.md: "regexes patching heads must accept all forms").
- Step 3 (trace-driven): 8 comparisons of noise per opcode inflate traces (300,000 trace lines for 273,968 payload instructions [A §8.1]) and bury the semantic signal.

**Swarm evidence.** The tree's dead splits and duplicated opcodes ("~253 operations where ~218 exist, and ~15% of tree nodes guard nothing that ever executes" [A §3.7]) made early constant-coverage audits ambiguous. The PC-increment formatting trap — `E=E+(1)`, the ONLY unspaced statement in a uniformly space-separated file, the transpiler's expansion of `E += 1` — twice corrupted the entire handler map (173 handlers overwritten with `V = V + 1.0` when the strip regex missed it) [A §13.6].

**What it cost us to defeat.** A static extractor with predicate resolution recovered all 253 handlers [A Task 5]; the tree is parseable because its leaves are structurally regular (48 `w == N` leaves).

**Replication guidance.** Emit dispatch as a hand-balanced binary-search if-tree over pivot constants; include dead range-splits (pivots guarding opcodes that never occur in any real proto); wrap the loop itself in a CFF-flattened state machine with labels; randomize loop shell (`repeat until false` vs `while true`) per build; and deliberately glue the PC increment's formatting against the file's uniform spacing style (a regex tuned to the dominant style will skip the most important statement).

**Known weaknesses.** Leaf regularity (parseable shape); body-comparison collapses duplicate handlers (`LURAPH-VM-01`-adjacent, [A §16.4, §16.7]); a depth-aware, string-masked scanner over *every* `while`/`for` keyword defeats the head-hiding game (inc.15's fix design for `LURAPH-VM-04`).

---

#### `LURAPH-VM-04`: Dispatch anarchy — multiple loops, multiple VMs, per-mode dispatch

**What it is, technically.** There is no single "the dispatcher" in a Luraph build:
- **Several VM implementations per file.** v15: "Usually two VM implementations: the payload and Luraph's bootstrap (~28 protos; computed jumps `pc = r9 + 1`); fetched.lua has three" (LURAPH.md). A closure op picks the child's maker via the VM object (`g[C[C[4]]](g, upvals, C)`), so *script protos can run on different interpreters* (`VMModel.siblings`).
- **Multiple dispatch loops per VM.** v15: "Usually 4 dispatch loops per VM, one per mode (`if k==93 then while ...`, or a boolean local `local a = Yd==95`), each with its own opcode array and randomized handlers; modes only switch forward" (LURAPH.md). Luraph emits only the opcodes a script uses — a tiny payload can have a single mode with the dispatch `while` directly in the loop function.
- **Anti-tamper mini-interpreters.** The Intercept VM contains additional fetch patterns besides the main loop (`local z = (s[E])` ×3, `local e = (v[E])` ×2, `local z = (K[E])` ×1) — "separate mini-interpreters that step the same PC variable over different arrays. These run the anti-tamper programs whose protos are not part of the user-program opcode space" [A §2.7]. v14.9 formalizes it: **five full dispatch loops with five opcode arrays and five IP variables in one VM** [A §1.2, §2.7].

**Where it appears.** v14.7 through v15, escalating with version (one main + N mini → five formal loops → v15's per-mode + multi-VM + threaded dialect). The trend is deliberate architecture, not accumulation.

**Which playbook steps it breaks and how.**
- Step 2 (VM identification): handler extraction must be per-loop ("a single 'the dispatcher' does not exist in newer builds" [A §2.7]); a missed loop head leaves whole modes unmodelled — Sable's Fix-A spin patterns covered 118/191 loop heads in the 06b17c89 chunk and the **73 evading heads** were exactly: table-index conditions (`while D[13]do`), constant-truthy whiles (`while -226+115/22 do`, `while 171 do`), and generic-for heads (`for N,i in b do`) — research.md [inc.15 22:05].
- Step 3 (both): mode-switching "only forward" means a trace sees interleaved mode transitions that static walks must model as state; per-mode opcode arrays mean the opcode map is per-mode, not per-VM.

**Swarm evidence.** The G10 class: 10 files where run 3 "spins in VM code the tracer cannot see" with `--cfg spin_trig=true` producing NO `\0SPINTRIG` marker — "the spinning region contains zero instrumented points, so `sw.f` never runs, the heartbeat stops" (research.md [inc.15 22:05]). The 047c2508 family: the payload VM's dispatcher had runtime-built registry closures (`s[51]=function...end` assigned inline inside the dispatcher body) — "no proto, no pf," invisible to maker-pattern matching (research.md [inc.14 cp1] item 4).

**What it cost us to defeat.** The general fix (inc.15, design banked): a depth-aware loop-head scanner that finds EVERY `while`/`for` keyword after string/comment masking and inserts the inert watchdog snippet after the head's first depth-0 `do` — "shape-independent; no condition form can evade." Multi-VM: `VMModel.siblings` + child_vms walk propagation in the engine.

**Replication guidance.** Ship ≥2 VM implementations per file (bootstrap + payload, sharing none); give each VM several dispatch modes with separate opcode arrays, forward-only mode switches; run the anti-tamper program on its OWN mini-interpreter whose opcode space is disjoint from the user program's; randomize loop-head condition forms across the legal grammar (table-index conditions, constant-truthy conditions, generic-for heads) so instrumentation regexes tuned to common shapes miss some.

**Known weaknesses.** All loop heads are still `while`/`for`/`repeat` keywords — a reserved-word scanner catches every one (the inc.15 fix); mode-locality is visible in traces (mode switches are observable transitions).

---

#### `LURAPH-VM-05`: Threaded-dispatch dialect — the opcode IS the state variable, transitions are arithmetic

**What it is, technically.** In the threaded builds there is **no `ARR[PC]` fetch at all**. The opcode is a local state variable, initialized before the loop from a lazily-decoded constant, and each handler computes its successor(s) by arithmetic on that variable [A; research.md [inc.4 15:14] item 4]. Real excerpts from `inputs/v15_batch/0b045c93aab6ee09.lua` (142,261 bytes):
```lua
-- the dispatch state variable, initialized from the lazy constant pool:
... , k , e , ra , u , Q , Fa , Ia , ca , d , na , s , B , W , fa , w , t , i , T
aa = H.M[-0x30dc] or H:N(0x6321e3, 0xe5b0, -0x30dc)
while true do if aa <= 0x229 then if aa > 0xe7 then if aa > 0x16d th ...
```
```lua
-- arithmetic goto: state 119 -> 23, division chosen so C/aa = target
aa = 0x9966 / aa
-- branch: two successors
aa = W > U and 0x58 or 0x2fe
aa = F > Ea and 0x77 or 0x31d
```
Operands live in boxed upvalues `qa[k][1][qa[k][3]]` plus locals; "the control-flow graph is fully static, embedded in the transitions; the 'instruction pointer' IS the opcode value." `find_dispatchers`' contract (`local op = ARR[PC]` head) matches nothing → 0 makers → no hooks → no protos → trace-only output [inc.4 15:14].

The hybrid refinement (research.md [inc.7 17:20], [inc.11 17:20]): the outer method frame is threaded, and *inside* it the made closures run an ordinary array-fetch interpreter over sub-bytecode data the AST never mentions — fetch state 119: `r60 = r64[r52]; r75 = r60[7192]; r900002 = r52 + 1; if (r75 CompareLt 127) -> 23 else -> 19`; handler state 120: `r9 = r60[57806]; r2 = r9 - 14; ... r1[r2] = r9; -> 119`.

**Where it appears.** v15: 0b045c93 and a110bc28 (1 MB) in the vyxonq corpus; `beanz vip.txt` (Luraph v15, LPH- packed: root `return setmetatable({<140 handler functions>, a3=[==[LPH-...]==]},{}):G3()(...)`, decode-on-fetch with **zero materialized instruction arrays**); the v14.7 corpus's for-loop threaded family (`return({Ge=function(u,u,A,_,w)local l,p; for m=0x6f,0b11100100,107 do ...` — 04e4bcd7, Atlas 17:55); the 047c2508-family inline VMs. a110bc28 is "a DIFFERENT threaded dialect" with no ctor adapters of 0b045c93's shapes (research.md [inc.1 17:10] item 6) — the dialect itself varies per build.

**Which playbook steps it breaks and how.**
- Step 2 (VM identification): the standard fetch-head contract matches nothing; the mapper reports "found dispatch code but no closure makers" — which is *exactly right*: the dispatch is in-file, the closure-maker heuristic expects loadstring'd chunks (research.md [inc.18 22:00] item 2).
- Step 3 (static): handlers are not leaves of a parseable tree; they are *states* in a machine whose transitions are arithmetic (`aa = 2737/aa` = state 119 → 23; "divisions chosen so C/aa = the target" [inc.9 01:30] item 6). Extracting semantics means executing the transition arithmetic, not pattern-matching handler bodies.
- Step 3 (trace-driven): capture works only because the methods' *inner closures* are still capture-able (291 protos captured on 0b045c93); the sub-bytecode arrays must then be decoded through the machine (inc.11's decode plan).

**Swarm evidence.** 0b045c93 needed THREE engine units to progress: inc.7's lf2/lf4 IIFE-record fix (e3dd06f), inc.9's ThreadedVM/ThreadedStepper (e5e85e9 — "classification: fetch-site detection = pure-array fetch `X=A[B]` + opcode `Y=X[K]` + pc bump, possibly inside multi-assignments `Q,la,T,R,...=81,3,75,B[n],...`"), and inc.11's sub-bytecode mapping (52 instruction arrays, opcode field 7192, plaintext payload strings *in the arrays*: `UserInputService`, `TweenInfo`, `https://raw.githubusercontent.com/Henriqsz7/Loader/...`). a110bc28's barriers (stack-VM state explosion ×2, symbolic next-pc ×2, below-frame store) remained untouched by the 0b045c93 fixes.

**What it cost us to defeat.** Partially: beanz vip = FULLY RECOVERED (30/33 lifted; 3 loud machine-layer barriers; 219 functions, 0 unlifted, 1,303 constants decoded live — Kestrel, results/beanz_vip/README.md). 0b045c93 = PARTIAL (machine-form lift of 939 lines; the payload-form lift needs the sub-bytecode decode). a110bc28 = lifted at 87/84/3 after chunk passing (v15 README cross-validation section).

**Replication guidance.** Encode the dispatch as a threaded state machine: the program counter IS the opcode value; transitions are per-handler arithmetic expressions whose *result* is the next opcode (constant divisions: target = C/aa; conditional pairs: `cond and K1 or K2`); hold operands in boxed upvalue tables; and — the beanz escalation — decode instructions on fetch with no materialized array anywhere. For the hybrid form: an outer threaded frame whose closures each interpret their own array sub-bytecode through a *different* fetch form. This forces the attacker to build a *machine executor* (ThreadedStepper-class machinery), which is a categorically bigger engine unit than a dispatcher parser.

**Known weaknesses.** The made closures are still ordinary functions — capture at closure-creation still works (291 protos); the sub-bytecode arrays sit in captured tables and are enumerable (`threaded_subbytecode_scan.py`, 52 arrays/59 protos); plaintext strings in the sub-bytecode leak the payload's API surface once captured; the arithmetic transitions are statically computable when the current state is concrete.

---

#### `LURAPH-VM-06`: The hidden accumulator register file, fused superoperators, and state-machine opcodes

**What it is, technically.** Three cooperating obfuscations of the *register model*:

1. **A second, hidden register file made of interpreter-local variables** (`X, C, l, y, A, i, g, h` in Intercept; `i, h, g, x, J` in v14.8) — invisible to any register-level analysis [A §3.4]. Multi-step expressions are built there, then flushed:
```lua
op 25/24/11/17: X = ( p ) ; C = ( B [ E ] ) ; l = ( o [ E ] )   -- set base, key, value
op 110/177    : l = l [ y ]                                    -- chain index
op 26/43/31   : y = o [ E ] ; l = l [ y ]                      -- chain const key
op 90/155     : l = l + ( y ) ; X [ C ] = ( l )                -- fused add + store
op 83         : A = ( A [ X ] ) ; y = ( y [ A ] ) ; C [ l ] = ( y )
```
"A single source-level expression like `game:GetService("Players")` compiles to 3+ VM instructions through these accumulators." Register-level DCE/liveness passes cannot see the accumulator traffic, so naive dead-register analysis misclassifies live chains.
2. **Fused/superoperator handlers** — two source-level operations in one instruction [A §3.5]:
```lua
op 29: local e , Z = s [ E ] , p [ B [ E ] ] ;
       p [ e + 1 ] = ( Z ) ; ( p ) [ e ] = ( Z [ o [ E ] ] )    -- store copy AND indexed read
op  2: ( p [ v [ E ] ] ) [ p [ s [ E ] ] ] = ( N [ E ] )        -- index + store const
```
3. **State-machine opcodes** — opcode IDs whose handler body is a full flattened state machine with magic transition constants [A §3.6]:
```lua
op 126: local z , Q , G , U , V = ( 111 ) ;
        while true do
          if z <= 4 then
            if not ( z < 4 ) then Q = T [ 5 ] ; break ;
            else Q = 4503599627370495 ; z = ( - 32212 ... ) ; ... end
op 147: local z , Q , G , U , V , _ = "\0\0\0\0\0\0\0\x10" , - 4294966926 , ( 37 ) ; ...
```
Recurring magic numbers: **4503599627370495 = 2^52−1** (double-precision integer boundary sentinel) and 2^32-domain wraparound negatives (`-4294966926`, `-4294967296`) where the transition computes `z = -(2^32 − X) + <runtime value ≈ 2^32 + target>` so the actual next state is only computable after you resolve the runtime value.

Plus register-file hygiene traps [A §2.2]: CALL handlers nil every register above the call base before and after the call (`for z in __GI ( p ) do if not ( z > j ) then else p [ z ] = nil ; end ; end` — the shipped iterator `local function __GI(x) if type(x)=="function" then return x end return pairs(x) end`); range-nil opcodes (`for e = B[E], v[E] do (p)[e] = nil`); v15's register-resident arrays (`R[base + R[x]]` — two 256-entry RC4 S-boxes at registers 6 and 262, LURAPH.md).

**Where it appears.** All versions; v14.7 handlers are quantitatively heavier than v14.8's — the same per-instruction disassembly yields ~1.4 MB / 24,971 lines (0b659cb, 106 protos) vs 441 KB / 18,414 lines for a v14.8 twin: "the obfuscated arithmetic inside handlers roughly tripled" [A §3.6]. bb66 wraps most of its 122 handlers one level deeper than other v14.8 builds.

**Which playbook steps it breaks and how.**
- Step 4 (control-flow reconstruction) and Step 3: one-instruction-one-statement decompilers miscount (fused ops); dead-register analysis misclassifies (accumulators); the state-machine opcodes put *irreducible control flow inside a single opcode handler*, so the structurer's work is not confined to the program CFG — it must also run on handler bodies.
- Step 6 (equivalence): register-frame hygiene (nil-writes around calls) makes lifted locals' liveness windows differ from source expectations — faithful lifts must reproduce the nil-writing behavior (a faithful-lift principle the engine learned the hard way: "don't fix it in the lifter," LURAPH.md on dropped boolean stores).

**Swarm evidence.** The G3 engine unit (inc.20) exists because of this family: "Luraph v14.7 handlers keep REAL dataflow in plain loop-function locals that cross dispatch-instruction boundaries. t76's handler 109 assigns `Z=e; C=(V[o]); X=e`; handler 110's numeric-for reads `for d=Z,C,1` on a LATER instruction" (research.md [inc.20 22:30]) — the numeric-for-unknown-bounds class, 45→4 after the cross-instruction temp-local carry fix. The `stack-VM` third VM of Script42 (registers as an operand stack, `R[M]` with stack pointer M reset by every step unless carried) needed `Stepper.carry` and stack-depth guards (LURAPH.md).

**What it cost us to defeat.** SCCP + symbolic execution with per-instruction composition (the ThreadedStepper/JitStepper designs); the accumulator locals are modeled as machine locals (`("tmp", n)` specials keyed at JIT_TMP+n — "CRITICAL: the JIT_TMP offset keeps the machine namespace out of the script register slots, they otherwise collide and silently corrupt register reads" [inc.9 01:30] item 2).

**Replication guidance.** Compile expressions into accumulator chains across hidden interpreter locals (set-base/set-key/chain-index/fused-store op sequences); fuse common pairs (copy+read, add+store, index+store); give ~10–15% of your opcode IDs state-machine handler bodies with 2^52−1 sentinels and 2^32-wraparound transitions; nil register ranges around calls; keep local arrays in registers when small. Cost model: v14.7's handler-weight tripling over v14.8 is evidence the *same* architecture scales in difficulty by an emission parameter.

**Known weaknesses.** Accumulator chains decompose under symbolic execution (each instruction's contribution is still sequential); state-machine opcodes resolve once their runtime values are concrete; the magic constants (2^52−1, 2^32 family) are recognizable fingerprints.

---

#### `LURAPH-VM-07`: The self-modification substrate — state-table opcodes, layered in-place XOR, lazy opcode decryption

**What it is, technically.** Three mechanisms that make the running program rewrite the VM:

1. **State-table access opcodes.** Two opcodes give the running program direct read/write access to the VM's own state table [A §2.8]:
```lua
op  88:  T [ 5 ] [ v [ E ] ] = p [ s [ E ] ]      -- write register → VM state slot
op 180:  ( p ) [ v [ E ] ] = T [ 5 ] [ B [ E ] ]  -- read VM state slot → register
```
`(T[5]` is the state table; 150 references in `Intercept_vm.lua`.) "This is the substrate the anti-tamper program uses to reconfigure the VM at runtime — including rewriting opcodes and swapping handler behavior. A builder that wants Luraph-grade self-modification needs exactly this pair: a state array the ISA can touch."
2. **Layered in-place decryption** (LURAPH.md, "Layered in-place decryption"): per dispatch mode, two decryptor kinds (range XOR of the next N instructions' operands; string decrypt in a buffer), NOPs after running. **Up to 16 XOR layers per slot; they commute and dominate the slot, so ONE overlay per proto (visiting order) is correct. Junk code must never run (it would corrupt layers) → SCCP.**
3. **Lazy opcode decryption (the anti-dump core).** Luraph v14.7 lazily decrypts SOME opcode entries at runtime. "The proto dump (captured at closure creation) holds stale/encrypted opcodes for exactly those instructions. The trace records the REAL executed opcodes. Evidence: pid 1 ip 232 dump_op=135 but trace_op=169 (constant-load); 428/435 opcodes match, only the constant-loading ones mismatch" [A §8.6, WL OPCODE-FIX-1]. 38 stale opcodes were patched in Intercept using trace majority-vote ground truth.

**Where it appears.** v14.7 (lazy opcode decryption measured); the DecryptConstant metatable machinery (below) is the v14.7 anti-tamper's runtime constant equivalent (reference/anti_tamper.lua-1.txt); v15 keeps the layered-decrypt machinery ("a handler may rewrite its own operands/opcode and `pc -= 1` (re-dispatch); the lifter's Stepper re-steps such instructions" — LURAPH.md).

**Which playbook steps it breaks and how.**
- Step 3 (static): a dump taken at closure-creation is **poisoned, not merely encrypted** — specifically on the LOADK-class instructions, the ones that carry the strings. Static-only analysis reads garbage exactly where it matters most.
- Step 3 (dynamic): a trace-only attack sees only executed instructions — unexecuted protos never decrypt.
- The composition [A §12.4]: "Self-modification is protected by lazy decryption. Dumps taken at closure-creation are stale precisely on LOADK-class opcodes, so a static dump is poisoned and a dynamic trace is incomplete — only the *combination* recovers truth." And [A §12.5]: "The ISA defends the state table and vice versa. Opcodes 88/180 let bytecode read/write VM state — which is how the scan rewrites itself — which means an attacker hooking the state table sees self-modification traffic, and an attacker *not* hooking it sees stale opcodes."
- Step 2→3 patching: "a self-modifying checker cannot be patched statically, because the check code you read at time T is not the check code that runs at time T+1" [A §8.2].

**Swarm evidence.** The v14.7 anti-tamper runtime's constant layer (reference/anti_tamper.lua-1.txt, the deobfuscated source) implements lazy decryption *at the metatable level*: a `DecryptConstantMt.__index` handler that decrypts-on-first-read and wipes the source entry:
```lua
local DecryptConstantMt = {
    ["__index"] = function(NP_295, NP_296)
        local ID_297 = NP_295[0][NP_296]
        if not ID_297 then return nil end
        DecryptConstant(Alternative_Stack[ID_297])
        Alternative_Stack[ID_297] = nil      -- wipe-on-read: dump-after-run is empty
        return NP_295[NP_296]
    end,
}
for ProtoData in DeserializedData do
    setmetatable(ProtoData[3], DecryptConstantMt) -- consts
    setmetatable(ProtoData[10], DecryptConstantMt) -- prototypes
    setmetatable(ProtoData[5], DecryptConstantMt) -- decrypted constants
end
```
And the string table is an LCG: `Idx=226; for ID_282=0,255 do StringTable[bit32.bxor(Idx,98)] = string.char(Idx); Idx = (97*Idx+33) % 256 end`, with per-string rolling key `(97*string.byte(ID_285,1,1)+33)%256` and XOR-chain decryption. The engine's whole "constant rounds" subsystem (request paths, `Dump.fetch`, live harness answers, decoder-side-effect restoration — LURAPH.md) exists to fight this one mechanism: "each instruction decodes once; a second decode of a child proto gives garbage" (memoization warnings), "decoder side effects stay until the next dump restores the snapshot."

**What it cost us to defeat.** Trace+dump reconciliation (38-opcode majority-vote patch [A]); the constant-request rounds machinery (multi-round live fetching, one nesting level per round without the long-lived harness); `Dump.late` for restored protos; the `\0PROTOS`/`__PA` capture protocol that snapshots every proto's arrays at first closure creation (`CHAIN.unscramble` restoring pre-run state when LPH_CRASH scrambled them — "N function(s) scrambled").

**Replication guidance.** (1) Expose state read/write opcodes so bytecode can reconfigure the VM; run your anti-tamper *through* them so its checks rewrite themselves between observations. (2) Layer XOR decryptors over instruction streams (≤16 layers; commuting, order-independent per slot; junk that runs would corrupt layers — so flatten junk under opaque guards that static analysis cannot resolve). (3) Lazy-decrypt the constant-loading opcodes exactly (dump-time readers get stale bytes precisely on the strings); implement decrypt-on-first-read + wipe-on-read for runtime constants via metatables. (4) Randomize the LCG (a·Idx+c mod 256) per build.

**Known weaknesses.** The trace records executed opcodes — majority-vote reconciliation patches the stale ones; the harness's capture-at-first-closure (`__PA` `__newindex`) snapshots arrays *before* most mutation; memoized decode means forcing a decode twice gives garbage — the attacker's snapshot/restore defeats it (envlog: "snapshot every table/buffer reachable from the captures ... restore the snapshot and re-insert only the requested constants").


### §3.2 Constant & data layer

---

#### `LURAPH-DATA-01`: Computed & memoized constants — numbers that do not exist until arithmetic runs

**What it is, technically.** Numeric constants are never stored as immediates [A §5.4]:
- **Computed LOADK:** `op 91: p[B[E]] = ( K[E] - o[E] )` — a constant materialized as the *difference of two table entries*; op 51 the sum. Only the runtime subtraction reveals the value.
- **Memoized obfuscated constants:** whole functions exist to compute a magic number once and cache it in a state slot. Verbatim from the VM source `(VM)`:
```lua
q = function ( m , D , c , x , b )
  ( D ) [ 20 ] = ( c . readu32 ) ;
  if not ( not b [ 11671 ] ) then x = b [ 11671 ] ;
  else x = 2743486102 + ( m . o [ 6 ] + x + b [ 3352 ] - b [ 32374 ] - m . o [ 7 ] ) ;
       ( b ) [ 11671 ] = x ; end ;          -- cache slot 11671
  return x ; end

pU = function ( m , D , c )
  c = - 2781321018 + ( ( m . JU ( ( m . bU ( D [ 1661 ] , D [ 7083 ] , D [ 11941 ] ) ) ) )
    + D [ 11486 ] + m . o [ 9 ] ) ;
  D [ 10366 ] = c ;                          -- cache slot 10366
  return c ; end
```
"The formula pulls inputs from sparse state slots (1661, 7083, 11941, 11486, 3352, 32374, `m.o[6]`, `m.o[9]`) — you must know the state table to evaluate it. Result is cached so the arithmetic executes exactly once per run (timing side-channel-proof and cheap)."
- **2^32-domain wraparound negatives:** `-4294967296`, `-4294954211`, `-4294966926`, `-2781321018` — meaningful only after adding 2^32 (or 2^33).
- **Float coercion:** the v14.8 PC increment is `V += 1.0` — "numbers are kept in float form so integer-assumption tooling misformats them" [A §5.4].
- In v15: `LPH_ENCNUM(n)` = "constant arithmetic/bit32 ops assembling an IEEE double" (LURAPH.md) — the engine's countermeasure is `call_builtin` emitting real `bit32.*` calls + `codegen.fold_constants` folding arithmetic, bit32 on constant ints, and `table.pack(c)[1]`.

**Where it appears.** All versions; the user-pinned macro `LPH_NUM` ("obfuscated numeric constants, lazily decoded from constant pools (`aa = H.M[k] or H:N(a,b,k)`-class patterns feeding arithmetic rebuilds)" — research.md [inc.1 15:57]).

**Which playbook steps it breaks and how.**
- Step 3 (static): constant-pool readers see operands, not values; K-tables "mix genuine constants with hash/constraint data and with arithmetic noise" [A §5.2 — `[28] = -4294954211`, `[73] = 2687`, `[628] = -738188066` alongside junk-ASCII decoys `[620] = "j<b><=I5>>"`].
- Step 3 (dynamic): the memoization means a trace sees the computation exactly ONCE — miss it and it never comes back; the cache slots also serve as opaque-predicate inputs (`LURAPH-CFF-02`).

**Swarm evidence.** The whole driver-side constant-request machinery exists for this class: "Devirtualization asks the harness for new constants up to `--devirt-rounds` times (stops when none turn up) to decode code that never ran" (LURAPH.md); request paths `seq,name,key,...` with `slot@v` lazy-slot decoding steps; "without the long-lived harness, constant rounds converge one nesting level per round."

**What it cost us to defeat.** The rounds machinery + live fetching (one chain takes one round with the harness); `Dump.same_operand` keying by decoder `__index` identity; arithmetic folding in codegen.

**Replication guidance.** Emit every numeric constant as arithmetic over two pool entries (differences, sums, bit32 chains assembling IEEE doubles); memoize the expensive ones into sparse state slots so they compute exactly once; keep the PC and other counters in float form; scatter 2^32-wraparound negatives. Fold cost: attacker needs an arithmetic re-evaluator plus a per-run value oracle.

**Known weaknesses.** `fold_constants`-style constant folding + symbolic execution collapses the chains; the cache slots persist after the run (state dump reveals them — [A §16.6]).

---

#### `LURAPH-DATA-02`: The runtime constmap and per-use string decryptors — strings that string-search cannot find

**What it is, technically.**
1. **The runtime constmap** [A §5.3]: a runtime constants table passed as the *first closure argument* of dispatch-closure protos, with **letter-encoded keys** (base letter + optional suffix — families `X`, `X5`, `XU`; plus the literal key `slnaf`):
```
1  A    FUNC  function: builtin#85
1  A5   FUNC  function: 0x7fa889654700
1  C    STR   readf32
1  F    TABLE_GLOBAL bit32
1  I    STR   readu16
...
```
Intercept: 315 entries across 2 constmaps (155 + 160) — 123 strings, 165 function refs, 24 tables, 3 bools, **0 numbers**. "Because the keys are generated per build, the table is invisible to string search and must be dumped at runtime."
2. **String encryption** (`LPH_ENCSTR`): XOR-obfuscated, runtime-decoded strings present as mojibake in dumps (`"걅Ṻ췖삥쭌듟큝"`, `"봢눋퉰켔딂찉뗧뛆"`, `"쳺섋č쏥쏅먧쮩뽢"` — the last two suspected decode keys/markers, never decoded [A §17.3]). In v15 each use makes a closure of one decryptor proto and calls it with constants and the caller's register frame (`FrameArg`), storing the plaintext into a caller register (LURAPH.md). In the threaded dialects the D/h/o `while true` "string-decryptor loops that masquerade as dispatchers" (NaN-check branches, ">I2" formats, `#s` scans) are per-use decryptor state machines [inc.4 15:14 item 4].
3. **Strings hidden in the mechanics** [A §7.3]: the VM source text contains exactly ONE occurrence each of `setfenv`, `getfenv`, `pcall` and ZERO of `debug`/`xpcall`/`loadstring`; every other stdlib binding is materialized at runtime via the state table and constmap — "so string-grepping the VM source finds almost nothing." The base85 zero-group literal hides as `"\z  !!!\33\z  !"` → `"!!!!!"`; the anti-beautify pattern's `:` hides as `\58`.

**Where it appears.** All versions; v15 escalates per-use decryptor closures with frame capture (the `frame_call`/`apply_frame_calls` machinery + `!<proto path>!<args>` request protocol, LURAPH.md).

**Which playbook steps it breaks and how.**
- Step 0/1 (detection & triage): nothing greppable — signature scans and string searches find infrastructure only.
- Step 3 (static): constants are absent from every static pool; the constmap exists only at runtime; the mojibake keys are per-build.
- Step 3 (trace-driven): the decryptor closures consume caller register frames — the plaintext lands in registers, not in any table an attacker dumps by default.

**Swarm evidence.** Campaign A never decoded the two mojibake keys (unresolved at campaign end [A §13.11]). Campaign B had to build the `!lf<N>!`/`!r<path>.<slot>~lf<id>!` request-answer machinery to run dump-only helper functions live (Petrel Fix 2, 8093de5) and extend `frame_call` to SharedFn callees over OpaqueFn-with-pf_tid (inc.9) before decryptor sites resolved. The engine's envlog had to log string-materialization calls (`--strings --debug` shows decrypted strings; `--cfg ztrace=1` logs buffer ops).

**What it cost us to defeat.** Envlog's proxy-level call logging + the live-request protocol; the "343 strings recovered from the forced dump" (all infrastructure [A §8.7]) came from exactly this machinery.

**Replication guidance.** Keep zero stdlib names in VM text (bind everything through the state table/constmap); encrypt the strings that matter with per-build mojibake-class XOR; materialize them per use through dedicated decryptor closures that take the caller's frame; letter-encode your runtime constant table's keys; hide critical literal characters via escapes (`\58` for ':', `\z`-escapes, `\33`).

**Known weaknesses.** Runtime dumping captures the constmap (311 extracted corpus-wide [A §17.2]); decrypted strings appear in traces (`--strings`); the letter families (A/A5/AU) are stable enough to parse once seen, and `slnaf` is a fixed marker key [A §16.11].

---

#### `LURAPH-DATA-03`: Gated payload constants — the check IS the encryption

**What it is, technically.** The definitive v14.7 escalation [A §8.7]: after forcing the full constant dump of the Intercept sample (all state tables, all K-tables, all constmaps), **343 string constants and 32,480 number constants materialized — and every single string was Luraph/Roblox infrastructure** (anti-tamper messages, API surface for the checks, stdlib names, format strings, the two mojibake keys). **Zero game-payload constants.** The payload's constants are only ever decrypted if the environment checks pass (and possibly via a second, different mechanism). For comparison, v14.8 samples carry game strings (`Path2D` APIs, `LastTimeRankUpdate`, `Rank`, `Leader`…) in plaintext K-tables — the gating is a v14.7 escalation. The anti_tamper.lua-1.txt source shows the mechanism concretely: the `DeserializeData` call, the DecryptConstant metatable, and the constant-encryption setup all execute *after* the environment scan, inside the `Iterations > 50` guard (see `LURAPH-TAMPER-01/03`).

The v15 Phase-A equivalent is the **K[7] gate** [Atlas archive digest]: per-proto-kind gate, value 206 for the `[64]` interpreter family, written by the container's `G→TP→C` nested CFF cascade (TP performs the self-modifying VM-table write `w[2]=v`; the write target IS the gate slot). NOT a whole-blob hash: the cap_blob_flip series shows only bytes 0–1 are structural. `K[7]:=207` → payload silently returns nil; forcing the gate makes the payload run (dynamically proven).

**Where it appears.** v14.7 field samples (Intercept-class) and v15 Phase-A. v14.8 = plaintext constants (the weak predecessor — evidence of deliberate escalation).

**Which playbook steps it breaks and how.** This attacks the *precondition* of Step 3: **you cannot "just run it and dump constants" — running in a non-conforming environment never decrypts the payload** [A §8.1]. It converts "static analysis + one decryption routine" (what every other obfuscator needs) into "emulate a Roblox client byte-exactly" [A §14.3].

**Swarm evidence.** Campaign A's strongest negative result: the emulator was 1,770 lines, passed the message-49 validator at 100%, and the payload still never materialized (the 282-vs-118 accumulator mismatch — §`LURAPH-TAMPER-01`). Campaign B: the equivalent walls are the wrong-key classes — `buffer.create size out of range` (LPH_ENCBUF key derivation failing: luraph2, 7689b61c) and the LPH_ENCBUF decode shim gate ("with a fake buffer the runtime silently dies (pcall-swallowed) before the VM boot" — Saker's gate-2, research.md [10:10]).

**What it cost us to defeat.** For the v14.7 batch: environment fidelity, not decryption — ZENC EncodingService emulation (04ba1e0), Player.Name modeling (7de2a1b), game_children=auto, probe seeding. Each was a separate general engine unit; the class only fell when the environment passed.

**Replication guidance.** Couple payload-constant decryption to the environment check's *output* (not merely to its success): the check computes key material from the world (see `LURAPH-TAMPER-02/06`); constants decrypt only under the correct key; on divergence the decryptor produces out-of-range sizes or garbage that decodes to decoy content — never an error naming the check. Gate per-proto (not whole-blob) so partial forcing can't unlock the file.

**Known weaknesses.** The gate is only as strong as the environment model: once the attacker's env is conformant, constants decrypt normally (Campaign B's v14.7 conversions). Open question [A §17.3.10]: whether the payload gate can be bypassed by forging the constraint table rather than the environment — unresolved.

---

#### `LURAPH-DATA-04`: The marker-separated blob container + per-build compression families

**What it is, technically.** The decoded blob is a flat binary stream of `MARKER value MARKER value …` arrays with a small header (3–4 bytes) and varint sizes; 243–3,734 arrays per sample [A §5.1]. Measured heads:
```
Intercept: 96 B7 02 00 | AC 2D AC 01 AC 7B AC 65 AC 12 AC 57 AC 10 …  → header 96 B7 02 00, marker 0xAC
cd66:      E9 90 05 00 | E2 26 E2 3D 30 E2 0C …                        → marker 0xE2
others:    0942 = 0x8A, 2b8e = 0x3C, 2f30 = 0x85
```
The outer layers: base85 (5 chars → LE uint32: `T=(c5-33)+(c4-33)*85+(c3-33)*7225+(c2-33)*614125+(c1-33)*52200625`, packed via `"<I4"`) → LZMA1 (lc=3/lp=0/pb=0 — *standard*, FORMAT_RAW-decodable) / LZMA2 / zstd (magic `28 B5 2F FD`), preset per build. The v14_7 vmobj generation decompresses via `EncodingService:DecompressBuffer(buf, Enum.CompressionAlgorithm.Zstd)` — a *Roblox service call*, not a local function (peer-3 Finding 2). Blob payloads wrap in `LPH$…`/`LPH+…` marker strings when they travel through constant pools.

**Where it appears.** All versions (parameter selection varies per build: 13 LZMA presets, 3 compression families [A]). The two-blob mode (3 of 12 v14.8: VM source + bytecode as separate blobs) vs single-blob mode (the entire VM as a Lua table with methods, one LPH blob of *uncompressed* marker-separated bytecode).

**Which playbook steps it breaks and how.**
- Step 1 (unwrap): per-sample marker + per-build compression *selection* + a Roblox-service decompressor make the "fixed unpacker" assumption fail; the Zstd class additionally requires answering a service call the harness must emulate (buffer.create sized to the COMPRESSED stream — 181,404 bytes in 02779a — then reading the RETURN VALUE buffer).
- Step 0: base85 alphabet indexing can be a live-fetched constant itself (the D/E decryptor family's `index b'0123456789ABC...xyz!#$%&()*+-;<=>?@^_`{|}~'` barrier, research.md [inc.1 17:10] item 5).

**Swarm evidence.** The 09a6ea82 "Luraph decompression error: nil (does your environment support load/loadstring?)" class = decompression keyed on a loadstring-presence fingerprint (peer-3 Finding 1a). The Zstd class needed the ZENC engine unit (04ba1e0: fnv1a-16 key of input bytes; deterministic decompression, capped 6 reruns) before ANY vmobj-wrapper file could boot — PROOF: 02779a VM boots, 14 fns walked, payload recovered (`print("The Darkones AntiSpy Has Been Activated")`).

**What it cost us to defeat.** One session for the format [A §12]; the Zstd emulation was a separate unit. This is Luraph's WEAKEST layer and the catalog says so: "Standard compression. LZMA1 lc=3/lp=0/pb=0 is decodable by Python's `lzma` FORMAT_RAW with zero porting... Only format *selection* varies per build, not the algorithm" [A §16.2].

**Replication guidance.** Vary only parameters, not algorithms (this layer is a speed bump, not a wall): marker byte, prefix char, compression family/preset. Put the decompressor behind a host-service call so harnesses must emulate the service surface.

**Known weaknesses.** Frequency analysis finds the marker; standard libraries decode all three compression families; the service-call indirection falls to one emulation unit (ZENC).

---

#### `LURAPH-DATA-05`: Junk salting — decoys, dead LOADKs, duplicate opcodes, the typo'd banner

**What it is, technically.** Salt at every layer [A §6]:
1. **In the VM source:** dead branches under opaque predicates, memoized-else branches, unused VM-table members, 2^52-sentinel state machines.
2. **In the user bytecode:** dead states in every flattened SM; **dead LOADK instructions** (constants loaded into registers overwritten before any read — "the #1 source of 'missing strings' false alarms").
3. **In the constant pools:** decoy strings no instruction ever references (measured: cd66 21, 39d4 20, bb66 2) + junk-ASCII strings in numeric K-tables.
4. **In the opcode space:** duplicate IDs and never-executed range-splits — 30 of 31 consecutive IDs (222, 224–252, with 223 a *different* op — the off-by-one trap inside the duplication) all bound to `p[B[E]] = Y[v[E]][p[s[E]]]`; v14.8 ops 129–150 (22 IDs) all the same conditional jump.
5. **The banner:** `-- This file was protected using Luraph Obfuscator v14.7 ttps://lura.phz/]` — "note `ttps` — missing 'h' — and the trailing `]`. A signature-hunter keys on the wrong string." Plus a 4 KB ASCII-art logo decoy in the Intercept program.
6. **The "VM-internal bookkeeping web":** write-only `v = arr` / `v = j` copies with zero indexed reads corpus-wide — pure anti-tamper state (the `vm_web_clean.py` stripper exists for it).

**Where it appears.** All versions. Where it *bites* is triage: one sample decompiled 594 KB → 30 KB (94.9% dead); another (0dce09ed) was 5,748× a `h[arr[T]]` VM-dispatcher *transcription* — the whole "output" was trace-failure fallback junk [A §6.2].

**Which playbook steps it breaks and how.**
- Step 7 (audit): "Dead LOADK noise made every coverage audit ambiguous: 'is this string missing because the decompiler failed, or because it was dead?'" [A §6.2] — resolving it required per-constant manifests with EMITTED/DEAD_LOAD_DROPPED/DECOY statuses and three audit tools.
- Step 3: frequency analysis miscounts (duplicate IDs); "a disassembler that assumes injectivity produces a 253-row table where a third of the rows are lies" [A §3.2].
- Step 6 (equivalence): dead states are not statically distinguishable from live ones (opaque predicates guard both) — the compromise was preserving unreachable states as `if false then` blocks to keep string coverage at 100% even for junk.

**Swarm evidence.** Campaign B: the "decoy-stub epidemic" quantified — WS deliverables with 1–2 lines across 9 files while the real payloads sat behind them (research.md [inc.22-era finding 3, Vesper triage]); the sz17 sweep's GUI-STUB-ONLY class (9 files) and the false-positive caveats ("Marker counts alone cannot decide GUI-STUB-ONLY — the trace-vs-reconstruction observable set decides").

**What it cost us to defeat.** Per-constant status manifests; the `if false then local _ = "str" end` coverage-injection pattern (user-approved); DCE safety proofs (DEOBFUSCATION_SAMPLES.md: 0 NEW_LOSSES corpus-wide).

**Replication guidance.** Salt every layer with data indistinguishable from the real thing *by shape*: decoy constants referenced by nothing, dead LOADKs, duplicate opcode IDs with off-by-one traps inside runs, dead tree splits, write-only state copies, a typo'd banner, an ASCII-art logo. The metric: an attacker's completeness audit must become a research project.

**Known weaknesses.** Body-comparison collapses duplicate handlers; referenced-by-nothing decoys fall to per-constant reference audits; determinism makes the junk diffable across builds.


### §3.3 Control-flow obfuscation

---

#### `LURAPH-CFF-01`: Irreducible flattened state machines — the structurer killer

**What it is, technically.** The user program is compiled with all structured control flow destroyed: every basic block ends in a jump, state dispatch is threaded through computed jumps, and the resulting CFG is **irreducible** — cycles with multiple entries that no dominator-based structurer can express as if/while/for without duplication [A §4.1]. After devirtualization it materializes as:
```lua
local __st = 0
while true do
  if __st == 0 then __st = 242
  elseif __st == 1 then __st = 865
  ... end
end
```
Measured scale: **81,716 `__st` state bodies across the 51-file corpus; single functions with 629 states** (Intercept `F.fn_0`, the VM core), 253 states (12e8 `f_1`), 21,020 and 21,486 `__st` assignments in 12e8/13ef. State numbers are non-sequential and interleaved with dead states.

The v15 VM-internal equivalent (LURAPH.md): control flow flattened through a jump register (`r135 = target; goto dispatcher; pc = r135 + 1` — handled as "jump registers" carried in the state and dropped once consumed); opaque predicates `if r9` repeated inside the else of `if r9`, `if 110 < r55` with constant registers, compares of never-assigned registers.

**Where it appears.** All versions, at *every* nesting level: user bytecode (dead states), handler bodies (state-machine opcodes, `LURAPH-VM-06`), the interpreter loop wrapper (52 `::__contN::` labels, `LURAPH-VM-03`), the for-loop headers (`LURAPH-CFF-02`).

**Which playbook steps it breaks and how.**
- Step 4 (control-flow reconstruction) — THE single biggest cost multiplier of Campaign A: "~28% of all worklog lines after the pipeline worked were structurer engineering" [A §4.2]. The structurer (dominators + natural loops + region analysis, Yakdan-style condition synthesis, duplication budget 14→200, total factor 22→60) still failed on:
  - 12e8 `f_1`: a 238-state SCC = one 63-state pure-jump cycle **entered mid-cycle** from cjump 21 (`if v_25 then 15 else 22`) plus 6 external chords (58→5, 89→38, 30→31, 29→95, 160→161, 170→226). The walk re-emits a 50-state window 200×.
  - "register-array SMs": dispatch through `Q[N]`/`M[N]` array cells with **runtime** transitions (`if not (Q[2] ~= nil) then __st = A else __st = B`) — the state variable itself is memory, not a register, so static analysis must know the value history (see `LURAPH-CFF-03`).
  - 359 condition-synthesis rejections (shared dispatch trees), 84 both-out divergent joins corpus-wide.
- Step 3: even after SM elimination, "binary-search dispatch in structured clothing" persists in live code (46 such loops in the Intercept deliverable alone [A §4.3]) — each symbolically executes to straight-line code only with an AST-level symbolic executor (`collapse_dispatch.py`).

**Swarm evidence.** Campaign B inherited this as walk machinery cost: the "unresolved VM states" WalkIncomplete class (3 barriers per v15 PandaKryptic file); the numeric-for-unknown-bounds class (cross-instruction temp-local carry, inc.20's G3); the "1 function walked" refusal classes; walk_stable's convergence signature (v15: "refuses partial graphs").

**What it cost us to defeat.** Structurer engineering: duplication budgets, retroactive loop-wrapping (never implemented — the 12e8/13ef register-array family survived), 84% of 3,207 SM functions structured, 30/51 files at zero `__st` [A §17.2]. The final deliverables carry the residue as `if false then` dead blocks (the coverage-preserving compromise).

**Replication guidance.** Compile ALL control flow to a state-number dispatch; make state numbers non-sequential; interleave dead states; create multi-entry cycles (enter loops mid-body from outside); route some transitions through memory (array cells) rather than registers; put dispatch loops in the user code after flattening. Target the *structurer's* complexity class, not the reader's: the weapon is irreducibility (duplication budget explosion), not confusion.

**Known weaknesses.** 84% structurable; the multi-entry-cycle trick needs "retroactive loop-wrapping" that was never built but is *conceptually* known; binary-search dispatch collapses under AST-level symbolic execution; state counts are finite and the machines terminate in practice.

---

#### `LURAPH-CFF-02`: Opaque predicates, inverted branches, and loop-as-state-machine

**What it is, technically.**
- **Opaque predicates from state-table slots** [A §4.4]: `if d[40] == d[32] then …` — two state slots compared, **type-mismatched by construction** (function vs number vs table), so the outcome is fixed for the whole run, deterministic, and *unresolvable statically until you dump the state table*. Measured slot values: 24 ≈ 2^52, 27 = 2^31, 29 = 2^32, 34 = 142, 39 ≈ 2^53, 40 = false, 7 = 68670 — "powers of two dominate: cheap to produce, annoying to reason about."
- **Inverted and double-negated branches** [A §4.5] — handlers systematically invert conditions and empty the taken branch, putting the real action in `else`:
```lua
op  9: if not ( not ( o [ E ] < p [ s [ E ] ] ) ) then else E = B [ E ] ; end
op 82: if p [ v [ E ] ] ~= p [ B [ E ] ] then else E = ( s [ E ] ) ; end
op 95: if p [ B [ E ] ] == p [ s [ E ] ] then else E = ( v [ E ] ) ; end
```
"`if X then else JUMP end` = 'jump if X'. Every pattern-matching decompiler written against `if cond then jump` shapes misparses these."
- **For-loop-as-state-machine** [A §4.6] — even loop headers get flattened. The entry method `OU`, verbatim:
```lua
OU = function ( m , m , D , c , x , b , T , u , e )
  x = nil ; T = nil ;
  for Y = 113 , 125 , 4 do
    if Y == 113 then m = e [ 52 ] ( ) ; goto __cont1 ;
    else if Y == 121 then x = e [ 52 ] ( )
    elseif Y == 125 then T = x % 8 ;
    else if Y == 117 then u = e [ 52 ] ( ) ; goto __cont1 ; end ; end ; end ;
    ::__cont1::
  end
```
"A three-iteration loop over states 113/117/121/125 with `continue` labels — the original source was almost certainly three sequential calls to `e[52]()`; the compiler flattened the sequence into a loop. The step value (4) and start (113) are randomized per build."
- **Memoized branches** [A §3.7]: `if not (not b[1558]) then c = m:iU(c, b) else c = m:vU(b, c) end` — first call computes and caches into state slot `b[1558]`, subsequent calls take the cached path: the branch direction is data-dependent on the first execution only.

**Where it appears.** All versions; the memoized-branch and state-slot-predicate forms are v14.7/v14.8 signatures; v15 keeps compares-of-never-assigned registers and repeated-predicate chains (LURAPH.md "Opaque predicates").

**Which playbook steps it breaks and how.**
- Step 3 (static): opaque predicates are unresolvable until the state table is dumped (which requires running — which the anti-tamper resists: the circular interlock [A §12.1]); pattern-matching decompilers misparse inverted branches; SCCP must model memoization (first-execution data dependence).
- Step 4: loop headers as SMs defeat loop-detection heuristics and inflate the structurer's work.

**Swarm evidence.** The engine's SCCP + `check_decision` machinery (refusing Missing in conditions — "a condition must decide") exists because of this class; the SPINTRIG lossy-skip/nil-mul walls (research.md [inc.16 22:50]) are opaque-guarded regions whose guard values diverge in the harness — "since these payloads are real working scripts, a FAITHFUL environment must let #241 return -> the non-termination is itself evidence of upstream divergence (wrong-key / wrong decoded data feeding the interpreted sub-program's terminator)."

**What it cost us to defeat.** State-table dumps resolve the predicates exactly (the values persist after the run [A §16.6]); the engine models VMCrash for genuine crash paths (inc.24: "an ordering comparison against Lua nil errors at runtime... the real VM on that path CRASHES" — modeling it as a loud barrier is more faithful AND more complete than refusing the proto).

**Replication guidance.** Generate opaque predicates from pairs of state slots with mismatched types (compare a function-typed slot against a number-typed slot — always false, never statically resolvable); prefer powers of two for slot values; invert every branch and leave the taken side empty; flatten sequential code into numeric-for loops over randomized state ranges with goto-continue labels; memoize branch decisions into state slots.

**Known weaknesses.** State dumps resolve them deterministically; type-mismatched slots are a *recognizable fingerprint* once cataloged; inverted branches normalize under AST rewriting.

---

#### `LURAPH-CFF-03`: Register-array state machines with runtime-valued dispatch cells

**What it is, technically.** The hardest CFF variant, distinct enough to deserve its own entry [A §4.2]: 12e8/13ef-class machines dispatch through `Q[N]`/`M[N]` array cells whose *transitions* are computed at runtime — `if not (Q[2] ~= nil) then __st = A else __st = B`. The state variable is memory-resident and its value history determines control flow: static analysis must know what each cell held at each point. 21,020 and 21,486 `__st` assignments *survived* all elimination attempts in those two samples.

**Where it appears.** v14.7 field samples (12e8, 13ef); conceptually related to v15's register-resident arrays (`R[base + R[x]]`) and the jump-register threading (`r135 = target; goto dispatcher`).

**Which playbook steps it breaks and how.** Step 4 directly: the structurer's duplication budget (raised 14→200) and total factor (22→60) were "still insufficient — exponential state sharing. 150 OOM-killed batches forced the budget back down" [A §13.10]. The required technique — retroactive loop-wrapping — was never implemented [A §17.3.7].

**Swarm evidence.** Campaign B's analogues: the "unresolved VM states" WalkIncomplete class (v15 barriers), the "register-array SMs" in the threaded decode plans, the symbolic-bounds numeric-for remainder (inc.20's census: 283/372 OK with 283/283 AST RC 0 — the symbolic-bounds remainder root-probed and filed to Petrel's lf-request lane).

**What it cost us to defeat.** NOT defeated in Campaign A. Partial mitigation in Campaign B: cross-instruction temp-local carry (inc.20 G3) + symbolic-bound emission units + the walk-stable convergence signature.

**Replication guidance.** Route state transitions through table cells written by other parts of the program (state = memory, not register); make transition targets data-dependent (nil-checks on cells); combine with multi-entry cycles. This is the single most structurer-resistant construction measured.

**Known weaknesses.** The value history is finite and concrete at runtime — a sufficiently patient concrete/symbolic hybrid walk recovers it; the family is rare enough (2 of 51 Campaign-A files) that attackers deprioritize it, which is itself a win.


### §3.4 Runtime anti-tamper

The layer that "separates Luraph from every structural obfuscator in our corpus" [A §8]. Ordered by campaign time cost.

---

#### `LURAPH-TAMPER-01`: Scan-before-payload — the self-modifying environment-scan program

**What it is, technically.** The anti-tamper program runs BEFORE the payload. Measured execution order in Intercept (300,000-line trace, per-pid instruction counts) [A §8.1]:

| Proto (pid) | Instructions traced | Role |
|---|---|---|
| 1 | 435 | anti-tamper scan chunk (smallest) |
| 3 | 1,204 | anti-tamper / env-scan |
| 7/9/15/17/19/27/32/36/43 | 47–355 each | check helpers |
| 39 | 21,341 | program infra |
| **37** | **273,968** | main user program |

"The scan chunk executes BEFORE the closure creator ever instantiates the payload protos, and the payload's constant materialization is gated on its outcome (`smt > 0` = deserialization reached). Consequence: you cannot 'just run it and dump constants' — running in a non-conforming environment never decrypts the payload."

The scan is a multi-proto **self-modifying** program (protos p5, p6, p7, p8, p14 …) with its own mini-dispatch loop (`LURAPH-VM-04`): p14's jump logic uses opcode `0` = jump to `B[pc]+1 — the scan program's opcodes are *data* that the scan mutates as it runs (it rewrites its own operand arrays through the state-table write op 88)` [A §8.2]. The p5-style value providers hardcode expected values: `p5 = function ( m , m , D , c ) c = 118 ; m = D [ 22 ] ( D [ 37 ] , D [ 7 ] ) ; return c , m ; end` — expected **118** (also K-table entry `[218] = 118`), compared against the *computed* environment measurement. "In the byte-exact mock environment the computed value came out 282 vs expected 118 — and the delta was still being decoded at campaign end. The value is an accumulator over environment properties (raw-key counts, library sizes, per-key hash sums)."

The v14.7 wrapper-level equivalent (Gen-A): `local l5v=game.Players; if not l5v then error(<scrambled>)` — a ladder of `if <cond> then <errfn>(<scrambled-msg-IIFE>) end` sites, where the error messages themselves are built by scrambler IIFEs (mixed numeric/hex/binary arithmetic + string splicing) so the check's *text* is not greppable. Real excerpt from `inputs/v14_7_batch/01385d4abb32dd0a.lua`:
```lua
local zJM=getfenv()["\x73\x74\x72\x69\x6e\x67"]["\x62\x75\x66\x66\x65\x72"];local BhP=getfenv()["\x73\x74\x72\x69\x6e\x67"]["\x73\x75\x62"]; ...
local DE4=getfenv().error;local Lzb=game.Players;if not Lzb then DE4(((function() Mcu="U";Jst="DAB";mRg=(-0b1+-0b1- -2);t2P=":";daI=(((0xa9*0b10101001+0b100_010)*0x6fb_3+53_485)%0x1);KPo="iAB";ITN="T";Iz2=getfenv()["\x73\x74\x72\x69\x6e\x67"]["\x62\x79\x74\x65"](t2P); ...
```
Decoded ladder (inc.8 D2 writeup, `scripts/inc8_decode_probes.py`): (1) `if not game.Players` → "Detected ASF boii"; (2) `if Name:find(" ") or Name:find("-")` → "name dtc [ripped from apt]" (player-name charset check); (3) `if not getfenv()["compile"]` → "sUNC detection [1]"; (4) `if not getfenv()["setclipboard"]` → "sUNC detection!! [2]". **Semantics: executor-env probes (sUNC/UNC indicator globals); the harness must SEED them.**

The v15 Phase-A equivalent: handler [59] — `getfenv()` FUNCTIONAL verification: `c[K14][K13](n,U)%K18==K10` plus composition `f(f(U,N),n)%K40==K53`; **failure = silent state transition (no error!)**; results written back into the caller's state table via `w:iP` (table.pack + table.move) = gated constants [Atlas digest].

**Where it appears.** Every version; v14.7 = the IIFE-scrambled wrapper ladder + the in-VM scan chunk; v15 = FEMLOADER wrapper-env fingerprint (7689b61c), the Phase-A handler-59 class, the alloc-trigger (below).

**Which playbook steps it breaks and how.**
- Pre-Step-3 precondition break: capture machinery dies before any proto exists ("the VM *init itself* crashes in non-conforming environments before any payload structure exists to dump" — 11 samples [A §13.3]; "0 functions (0 walked)" + "no closure makers" on ALL Gen-A files until the ladder was beaten, Atlas 17:55).
- Step 6: a wrong-key run doesn't error — it silently produces decoys or nil returns, so equivalence checking compares against *corrupted ground truth*.
- Static patching (Step 2/3 interlude): "a self-modifying checker cannot be patched statically, because the check code you read at time T is not the check code that runs at time T+1" [A §8.2].

**Swarm evidence.** The whole D2 anti-tamper lane: inc.8's generation map (Gen-A IIFE-ladder / Gen-B vmobj / Gen-C base85, from file bytes); Atlas's `game_children=auto` discovery (the synthetic DataModel answers nil for service dot-access by default → "death at `Script:3: Dd F ii` with 0 protos captured"); Nightjar's empirical pass proof (the ladder passes end-to-end with presence-only probe stubs — "the probes are PRESENCE-ONLY checks, no functional verification"); Saker's T1 unit (E.compile seed — the dynamic trail: RED = 147 ops, dies at op 131 with `sUNC detection [1]`; GREEN = 4,027 ops, full runtime to completion).

**What it cost us to defeat.** The v14.7 ladder: envlog fidelity units (game_children=auto, Player.Name modeling, compile/setclipboard seeding — corpus-derived, not hardcoded, per the probe census doctrine). The in-VM scan: NOT defeated in Campaign A (282-vs-118 unresolved); Campaign B's equivalent class (wrong-key/ENCBUF) still stands on 7689b61c/luraph2 pending the executor oracle.

**Replication guidance.** Run your checks BEFORE payload instantiation; write them as self-modifying programs on their own mini-interpreter (opcodes as data, mutated through state-write instructions); accumulate environment measurements into a single expected-vs-computed value (never branch visibly per check — one accumulator, one comparison); scramble your error messages with arithmetic IIFEs so triage-by-message fails; make failures silent state transitions, not errors.

**Known weaknesses.** Presence-only seeding passes the executor-probe class (no functional verification, empirically proven); the accumulator's *inputs* are enumerable by ptrace (inc.5's iscclosure/debug.info census), so the wall is "write the emulator," not "unknowable"; the scan's own protos are capturable (pid 1/3 walked, 435+1,204 instructions).

---

#### `LURAPH-TAMPER-02`: The Luraph hash, the constraint table, and iteration-order verification

**What it is, technically.** Three fingerprint primitives, all reproduced byte-for-byte [A §8.3–8.5]:
1. **The Luraph hash — FNV-1a variant with conditional recomputation:**
```
init  : 2166136261            (FNV-1a 32-bit offset basis)
prime : 16777619              (FNV-1a 32-bit prime)
branch: on hash overflow (prob 403/65536) — conditional RECOMPUTATION of the step
```
All constants sit in the scan proto's K-table: `[103] = 2166136261`, `[43] = 16777619`, `[69] = 65536`, `[100] = 403`, `[71] = -4294967296` (the 2^32 wrap), `[40] = -2474617875`, `[107] = 1`, `[108] = -1`. "The overflow branch makes the hash data-dependent in a way that a clean-room reimplementation gets wrong unless you port the branch exactly — an independent reimplementation was validated over 80 iterations with a zero-difference sum before being trusted."
2. **The constraint table — keyed by hashed names, packed binary values:** lookup key = `bit32.bxor(hash(key), 1730073131)`; decoded entries `2405494981 → "nfdnormalize"`, `2054065462 → "graphemes"`, `3845609218 → "nfcnormalize"`; values are packed 8-byte big-endian integers (the K-table carries `">i8"` plus packed octets `"\000\000\000\000\000\000\001N"`). **The hash loop processes only the first 2 bytes per key** before the constraint lookup — "enough to discriminate, cheap to run, and a trap for reimplementors who hash whole strings."
3. **Library table iteration-order verification:** function `v_76(T, hashes)` verifies the **iteration order** of standard library tables (utf8, math — 2–3 constraints each). "This is an order-of-magnitude harder to fake than key-existence checks: Lua/Luau `next()` order depends on the runtime's internal hashing/layout, so a mock environment must reproduce the *exact* iteration sequence of the target runtime, not just its contents."

**Where it appears.** v14.7 scan chunk (Campaign A); the v14.7 anti-tamper runtime's env-scan is the same family (anti_tamper.lua-1.txt: the first ~51 next()-iterated string keys of getfenv() hashed with the FNV variant and summed — see `LURAPH-TAMPER-03`).

**Which playbook steps it breaks and how.** It breaks the *harness* — Step 3's precondition and Step 6's ground truth simultaneously. A mock env with correct contents but wrong iteration order fails; a clean-room hash that skips the 403/65536 overflow branch fails; a reimplementation that hashes whole strings fails.

**Swarm evidence.** Campaign A: the conformance environment "had to implement a custom `next()` order per library to pass message-49" [A §8.11]. Campaign B: Nova's library-order fidelity unit ("Native luau library layouts == executor L rows for string/math/table/bit32/os/coroutine... A fresh Lua-built COPY iterates in a different order — wrapLib's rebuild was silently breaking order fidelity... insertion order does NOT survive (tested: hash layout wins)" — research.md [Nova 15:50]); and the ring-comparison method: "after the order fidelity unit, the endless-loop ring moved from 12 to 13 steps/cycle. Ring comparison (optrace --last N) is the cheapest way to prove a fingerprint input changed without a full lift."

**What it cost us to defeat.** Byte-exact reproduction (80-iteration validation); CHAIN.LIBORDER ordered-next emulation; ring-buffer tracing to prove fingerprint-input changes.

**Replication guidance.** Hash the world with an almost-standard algorithm plus one nonstandard branch (probability-gated recomputation — reimplementors get it wrong); constrain via hashed keys with a 2-byte-hash shortcut that traps whole-string hashers; verify library ITERATION ORDER, not just contents; pack constraints as binary so string tools can't read them.

**Known weaknesses.** Constants are in the K-table (2166136261 and 16777619 are FNV fingerprints); the 80-iteration validation shows the branch is portable once noticed; order lists can be captured from a real runtime once and replayed.

---

#### `LURAPH-TAMPER-03`: Silent crash machinery — env-hash sums, memory bombs, and the 8-space infinite loop

**What it is, technically.** What happens when a check fails — verbatim from the deobfuscated v14.7 anti-tamper runtime (reference/anti_tamper.lua-1.txt, the authoritative excerpt):
```lua
local EnvHashes = {
    [1642754488] = 25, [3105969070] = 50, [48342080] = 50, [793184576] = 25,
}
local function RunCrashFunctionIndirect()
    DeserializeData = RunCrashFunction
    pcall(string.find, pcall(string.rep, " ", 1048576), pcall(string.rep, ".?", 1048576))
    pcall(unpack, {}, 0, 2147483647)
    return RunCrashFunction()
end
-- ... env iteration loop: for each string key < 20 chars, FNV-1a-variant hash
-- (with the 134217728 threshold branch), Sum = Sum + (EnvHashes[HashStart] or 0)
if Iterations > 50 then
    if 50 <= Sum then RunCrashFunctionIndirect() end
```
And the crash function itself:
```lua
local function RunCrashFunction()
    local ID_144 = string.rep(" ", 8)     -- an 8-space string
    -- ... bit-extract helpers (software bnot/band via %, /, 2^n math) ...
    while ID_172() do ID_172() end        -- structured memory-bomb loops first
    local ID_181 = InterpreterData[11]    -- then: poison the interpreter's own data
    local ID_182 = {}
    for ID_183 = 1, #InterpreterData[11] do ID_181[ID_183] = ID_182 end
    while true do end                     -- THE designed infinite loop
end
```
The catalog's Campaign-A notation [A §8.9]: "an infinite loop driven by `string.byte("        ")` — an 8-space string whose byte-at-index walk never terminates the loop condition (designed loop). No error is raised; the process just spins." The sequence: **memory bombs first** (2×1 MiB string.reps + an unpack over 0..2147483647 — resource exhaustion), then **interpreter-data poisoning** (every entry of `InterpreterData[11]` replaced with a shared empty table — the payload's deserialization now reads junk), then the **bare `while true do end`**.

The `RunCrashFunctionIndirect` wrapper additionally does `DeserializeData = RunCrashFunction` — the *deserializer slot itself* is replaced with the crash function, so any subsequent "deserialize" call re-enters the crash path.

**Where it appears.** v14.7 anti-tamper (this source); the symptom classes in both campaigns: "endless loop / tracer-invisible" terminal states (13 files in inc.8's stale-state audit); the SPINTRIG spin family (pid-attributed spins inside the instrumented payload VM chunk, research.md [inc.16 22:50] — 7/10 files of the G10 class); the loader-level variant: on `\x1BLuaP` header-check failure, `r = 15.0` instead of 5 so "the base85 decoder strips the wrong prefix length and silently decodes garbage. **The failure mode is corruption, not error** — no stack trace, no clue" [A §8.8].

**Which playbook steps it breaks and how.**
- Step 3 (trace-driven): the spin is invisible to statement-level tracers (pure VM arithmetic, no environment access — ptrace of 00a98a1f's spin: "the loop has NO environment access — pure VM arithmetic; last env-visible op before the spin region: `[index] Frame.AbsolutePosition.X`" [inc.16 22:50]).
- The abort machinery itself is defeated by payload pcalls: "R.error(ABORT) is swallowed by the payload's own pcall; the coroutine.yield(ABORT) escape only exits the RUNNER's pcall — a VM spinning inside its OWN coroutine (resumed by its dispatcher in a loop) swallows both forever" (Peregrine, research.md [22:35]).
- Step 6: the harness loses COMPLETE buffered traces — "the run goes SILENT at ~22.5 s, the harness stall kill destroys the process at ~42 s, and a COMPLETE buffered trace + PROTOS dump is lost."

**Swarm evidence.** The G10/SPINTRIG family (7 files spin-attributed, 3 stall-silent); Peregrine's total-loss class; the 050ae8b8/0766d4e2/09d126eb "Luraph Script:(internal)" chained error class; the endless-loop "monitor" loops that are *benign by design* (the AntiSpy monitor — distinguishing designed-forever loops from crash loops became its own audit problem).

**What it cost us to defeat.** Sable's Fix A/B (spin attribution + skip-and-rerun: `if __SKIPP[__PID[k]] then return end`), SPINTRIG (e35e795), and Peregrine's two-part fix: run_once timeout-salvage (if captured stdout contains `\0ENVLOG-END`, salvage the body) + the direct-print epilogue ("a print cannot be pcall-caught"). The cost of skip-and-rerun: the skipped closure now returns NIL → the caller's arithmetic dies (`attempt to perform arithmetic (mul) on nil and number`) — "the skipped regions need LIFTING, not skipping" [Shrike F2].

**Replication guidance.** Fail via: (1) resource exhaustion (large string.reps under pcall, unpack over huge ranges); (2) data poisoning (overwrite your own deserializer/interpreter structures so subsequent work reads junk — and set the deserializer SLOT to the crash function); (3) a bare infinite loop with zero environment access so statement-level tracers see nothing; (4) never raise an error that names the failing check. Where possible, corrupt decode parameters instead of looping (silent garbage out).

**Known weaknesses.** Process-level timeouts + stdout salvage recover the trace; spin watchdogs attribute the pid (SPINTRIG) once loop heads are instrumented (the 73-evading-heads gap was the bypass, fixed by the depth-aware scanner); the memory bombs are pcall'd and harmless to a supervising process; the 8-space loop is a *known fingerprint* now.

---

#### `LURAPH-TAMPER-04`: Trap metatables, anti-beautify, getfenv verification, stack integrity

**What it is, technically.** All verbatim in reference/anti_tamper.lua-1.txt:
- **Trap metatables** — metatables whose every metamethod is the crash function:
```lua
local function CreateTrapMt()
    local TrapTable = {
        ["__index"] = RunCrashFunctionIndirect, ["__newindex"] = RunCrashFunctionIndirect,
        ["__eq"] = RunCrashFunctionIndirect, ["__call"] = RunCrashFunctionIndirect,
        ["__tostring"] = RunCrashFunctionIndirect, ["__metatable"] = false,
    }
```
(`__metatable = false` — the trap hides itself from getmetatable probes.) Trap tables are installed via `setmetatable({}, setmetatable(CreateTrapMt(), CreateTrapMt()))` and later swapped into `setfenv` slots.
- **TrapTableCheck** — must-eq-or-crash verification that metamethod *behavior* is exactly Lua-standard: a trap whose metamethods are all `ReturnItself` (identity passthrough) is subjected to arithmetic/concat/call/index chains (`TrapTable + TrapTable - TrapTable * TrapTable / TrapTable % TrapTable ^ TrapTable`, `TrapTable .. TrapTable`, nested calls, `TrapTable[TrapTable]`), with each result's identity enforced by `MustEqOrCrash(TrueIfEq(TrapTable, ...), true)`. Any environment that rewrites metamethod semantics (beautifiers, proxies) breaks an equality and crashes.
- **Anti-beautify checks** — the three injected probes `RemoveFirstArgument`, `GetIndex`, `CallFunctionNoArgs` must FAIL, and their error strings must match `":(%d+)[:\r\n]"` — the standard Lua error format with line numbers:
```lua
local RfaSuccess, RfaResult = pcall(RemoveFirstArgument)
if RfaSuccess then RunCrashFunctionIndirect() end      -- success = tampered env
-- then RunAntiBeautifyChecks(RfaResult): string.match/gmatch/find/sub/
-- char(byte()) and gsub-with-callback must ALL agree on the same line number,
-- enforced by MustEqOrCrash chains across all five extraction methods
```
"RunAntiBeautifyChecks: uses the error-line format string `":(%d+)[:\r\n]"` to re-parse runtime error messages and detect beautified/rewritten environments" [A §8.9].
- **getfenv(0..2) verification + trap/restore** — for each level: if it returns a table, record it, then `rawset(FenvResult, "tostring", RunCrashFunctionIndirect)` — *swap tostring with the crash function* — install a trap table as the level's env via `pcall(setfenv, FenvIdx, TrapTable)`, run, and RESTORE afterwards ("Restore stuff": `pcall(setfenv, FenvIdx, EnvStore[FenvIdx][13091]); rawset(..., "tostring", EnvStore[FenvIdx][55579])`). Any code that runs between trap and restore and touches a missing global or calls tostring *through the tampered env* crashes.
- **Stack integrity** — `if Stack then if type(Stack) ~= "table" ... elseif getmetatable(Stack) ~= nil ... RunCrashFunctionIndirect() end; setmetatable(Stack, nil)` — the anti-tamper checks the caller's stack object is a plain table (anti-stack-modification, i.e., anti-debug-stack-patching).
- **ConstantNumbers integrity + reader-position advance** — a self-describing checksum over the constant array: `#ConstantNumbers ~= -6783953710 + (bit32.bxor(bit32.lshift(ID_261, 6), ConstantNumbers[5]) - ConstantNumbers[7] + ConstantNumbers[5])` → crash; then the reader position advances by amounts derived from `bit32.countlz` expressions (calling `ReadDouble`/`ReadByte`/`ReadI4` N times where N is computed from the constants themselves) — "Increase the reader position forwards an arbitrary amount. Validate that ConstantNumbers actually exists and has right values."

**Where it appears.** v14.7 anti-tamper (this runtime); the error-format probe also appears in the v15 7689b61c decrypted string pool (`":(%d+)[:\r\n]"` among the fingerprint strings, WRONGKEY_ANALYSIS.md); "The metatable is locked" string in the Intercept constant pool [A §8.9].

**Which playbook steps it breaks and how.** This attacks Step 3's instrumentation directly: envlog wraps globals, hooks pcall/getfenv, and injects proxy environments — every one of those actions trips a trap (getfenv returning a proxy = trap installed; a wrapped error message = format mismatch; metamethod observation = behavior change). The engine's shared rules exist because of this layer: "entry hooks without locals, never wrap `getfenv`/`pcall`" (CLAUDE.md Environment fidelity, cited in LURAPH.md).

**Swarm evidence.** The engine's env-fidelity doctrine ("Any divergence from real Roblox gives a wrong key. Symptoms: `invalid argument #1 to 'band'`, `buffer.create size out of range`, or 'anti-tamper triggered' right after the Path2D block (after `ScreenGui:Destroy()`)" — LURAPH.md Environment facts); the Path2D probe block and `tidy.strip_preamble` removing it; the harness constraint that instrumentation globals (__PF/__PA/__PK) stay below the env-scan's recognition threshold (Petrel: "Instrumentation globals are exposed to this scan — keep their number below the recognition threshold or ensure ordering keeps real globals first").

**What it cost us to defeat.** Not "defeated" — *lived with*: the harness env is engineered to be observation-transparent at the exact surfaces this layer checks (no metamethod rewrites, faithful error formats, faithful getfenv levels, plain stack tables). Every envlog fidelity unit in the ledger exists partly for this layer.

**Replication guidance.** Install crash-traps on every metamethod of throwaway tables; verify metamethod behavior end-to-end with identity chains; probe your own injected helper functions and require they fail with correctly-formatted errors; hash the error-format behavior across all string library extraction methods; swap tostring/setfenv traps into all three getfenv levels and restore; checksum your own constant arrays with bit32 expressions; advance deserialization by self-computed amounts so a static reader desynchronizes.

**Known weaknesses.** The traps are detectable once the runtime is deobfuscated (this file is the proof — the whole runtime reads cleanly); faithful environments pass everything (the checks test *Lua semantics*, which a correct harness has); the trap/restore window is observable in traces.

---

#### `LURAPH-TAMPER-05`: The wrapper probe ladder — executor-environment presence checks

**What it is, technically.** The Gen-A wrapper prelude's `if <cond> then <errfn>(<scrambled-msg>) end` sites (see `LURAPH-TAMPER-01` excerpt) are **executor-identity probes** — checks for sUNC/UNC indicator globals (executor capability flags): `compile`, `setclipboard` (04edb2ab's rungs decode as garbled variants `getfenv()["com"]`, `getfenv()["setcoard"]` — Nightjar), plus `game.Players` presence and the player-name charset (`Name:find(" ") or Name:find("-")`). The messages ("Detected ASF boii", "name dtc [ripped from apt]", "sUNC detection [1]/[2]") are themselves anti-triage: scrambled so a defender can't grep the corpus for "detected."

**Where it appears.** Gen-A (2 of the first 50 terrorlua v14.7 files: 01385d4a, 04edb2ab); the same *class* appears as the FEMLOADER fingerprint in v15 (7689b61c) and the PandaKryptic `luraph_runtime4` anti-sandbox check (gc-memory, task.wait timing, typeof/DataModel/Enum-Material/CFrame/Vector3/Heartbeat probes, a spy-marker hunt through `debug.getconstants`/`getupvalue` (SimpleSpy, HttpSpy, NotDSF markers), HWID-tamper detection, executor/client-id fingerprinting — "a full conformance-bill shopping list," v15_batch README).

**Which playbook steps it breaks and how.** Pre-capture gating: "expect '0 functions (0 walked)' + 'no closure makers' on ALL G6 files until the ladder is beaten" (Atlas). The wrapper generation determines the death *class*: `({m=...})` IIFE-ladder dies pre-capture; the for-loop-threaded family runs to completion but lifts 1 function; the base85 family reaches chunk capture.

**Swarm evidence.** The batch-wide gate discovery (game_children=auto REQUIRED — "the terrorlua v14.7 batch files open with `local l5v=game.Players; if not l5v then error(<scrambled>)`... death at `Script:3: Dd F ii` with 0 protos captured," Atlas 17:55); the probe census doctrine (inc8_probe_census.py: "Executor-indicator seeding should be CORPUS-DERIVED, not hardcoded... Current corpus needs: compile, setclipboard"); the empirical pass proof (Nightjar: presence-only stubs, zero calls of the probe globals — "behavior modeling is only needed if a payload CALLS them later").

**What it cost us to defeat.** Two envlog units (game_children semantics + probe seeding) and a census tool; cheap individually, but they gate the ENTIRE corpus — and they must be re-run whenever the corpus extends (D6's +20 extension).

**Replication guidance.** Gate your wrapper on the *runtime identity* your buyers actually run in (executor indicator globals, DataModel service semantics, player-name shapes); scramble the failure messages; order the ladder so the cheapest checks kill generic sandboxes first; keep the ladder's visible footprint minimal ("only ONE simple `if not` site in 209 KB" — Atlas).

**Known weaknesses.** Presence-only (no functional verification — Nightjar's fixed-spy proof); corpus-derived census enumerates the required globals; the ladder guards the REAL payload entry, so skipping the wrapper = the GUI-decoy-alone outcome (the operator's own flagged failure mode — the fix is fidelity, never skipping: "Environment probes must be answered by envlog FIDELITY, never by skipping the wrapper," inc.8 D2).

---

#### `LURAPH-TAMPER-06`: Alloc-trigger key derivation — executor introspection hashed into buffer sizes

**What it is, technically.** The LPH_ENCBUF class: the encrypted VM bytecode buffer's `buffer.create` size is *derived from fingerprint material*. From the ptrace of 7689b61c (WRONGKEY_ANALYSIS.md, verbatim evidence):
- The wrapper passes THREE live values into the loadstring'd chunk (`fn(GAMES, isHere, homeEntry)`) — "varargs are part of the v15 VM state, so standalone execution of the extracted chunk can never key correctly."
- The chunk fingerprints executor-grade introspection surfaces right after Luraph's standard probe block: **`iscclosure`/`islclosure` on RunService:IsStudio/IsClient/IsServer, Enum:IsA, MouseBehavior:FromName/FromValue** (executor globals, not standard Luau); **stack-level `debug.info(2..5, "f")` walks after every probe — the chunk hashes its own call-stack shape (caller functions at levels 2-5)**; `Enum.MouseBehavior` identity/EnumType/FromValue/Default traversal and `RunService:IsServer()` results folded into the same key material.
- The decrypted string pool confirms the fingerprint set: `IsStudio, IsClient, IsServer, MouseBehavior, LockCurrentPosition, LockCenter, EnumType, FromValue, NextInteger, NextNumber, NextUnitVector, Shuffle, Clone, ":(%d+)[:\r\n]", sl/naf` (debug.info option strings).
- **The death itself is Luraph's alloc-trigger trap** (envlog `\0ALLOCTRIGGER <proto> death create`): "a `buffer.create` whose size is derived from the fingerprint material — correct env -> in-range buffer with key material; divergent env -> out-of-range -> loud death." `Script:4: invalid argument #1 to 'create' (size out of range)`.

**Where it appears.** v15: 7689b61c (FEMLOADER wrapper + embedded 547,350-byte chunk), luraph2 (stage-2, same class); v14.9's ALLOC trigger attribution machinery (`\0ALLOCTRIGGER` in the v14.9 engine adaptations, LURAPH.md).

**Which playbook steps it breaks and how.** This kills the *harness itself*, structurally: "the harness call stack (harness chunk + entry hooks) structurally differs from a real executor run, so these reads differ BY CONSTRUCTION" — no amount of value-seeding fixes a stack-shape hash. Even whole-file runs with REAL varargs still die (`ALLOCTRIGGER 31 death create`). It converts the attack into "build an introspection-capable harness" (hook-transparent frames or a real executor).

**Swarm evidence.** Reproduced twice standalone + whole-file (45 statements then death; identical WalkIncomplete refusal `223:491: OpaqueFn in an expression`); the capability gap named as shared with luraph2 ("extended executor oracle / introspection-capable Luau build"); the oracle spec written (ORACLE_CAPTURE_SPEC.md — model iscclosure/islclosure answers, a stack shape for debug.info level walks that matches a real executor's thread view, the executor library surface, the exact Enum/RunService values real clients return; "the key-derivation inputs must be BIT-identical to a real executor's, else the LPH_ENCBUF key check fails again downstream"); the honest risk note: "if the derivation also hashes executor-INTERNAL state (closure counts, GC layout) that cannot be modeled faithfully, the honest fallback stays the user oracle ask."

**What it cost us to defeat.** STANDING WALL — not defeated. The 7689 row verdict: MISSED (wrong-key class, root-caused). This is one of the mechanisms that keeps the crown.

**Replication guidance.** Derive allocation sizes (not just keys) from introspection material: iscclosure/islclosure over specific surfaces, stack-level debug.info walks (hash the *shape* of levels 2–5, not just values), Enum/RunService traversals; feed the derived value into a `buffer.create` so divergence produces an out-of-range error far from the check; include varargs in the key state so extracted-chunk replay can never key correctly (only whole-file runs through the chunk-re-run path).

**Known weaknesses.** The fingerprint surface is enumerable (ptrace); a user-side executor oracle (real stack shapes + executor-truth answers) would satisfy it — the ask is documented, not impossible; the death is loud ("size out of range"), which localizes the class better than silent corruption does.

---

#### `LURAPH-TAMPER-07`: Anti-instrumentation — observation itself is detected

**What it is, technically.** Measured, partially unexplained [A §8.10]:
- **Hook sensitivity:** "a `debug.sethook` instruction-count watchdog — even at 200,000-instruction granularity — changed execution enough to crash 39d4; removed in favor of process-level timeouts. LuaJIT's hooks also don't fire inside JIT-compiled loops. The VM's control flow is on a knife edge where *any* observation perturbs it."
- **getfenv volume:** instrumenting state[27] (the getfenv slot) recorded the environment being returned **84,949 times** (plus 13,038 `string.byte` calls, from 397 environment records before nil-guard patches).
- **The GFLOG mystery:** "a core-level `getfenv` monitor never fired, yet the state[27] wrapper returned the environment 84,949× — the anti-tamper env does not flow through core `getfenv`; it binds the function another way. Never fully resolved."
- **Nil guards hiding state slots:** "VM comparison opcodes contain nil guards whose absence crashes the whole scan — patching comparisons like `k[C] < d[r[C]]` → `(k[C] or 0) < (d[r[C]] or 0)` raised env records 397 → 98,255 (the guards hide nil-typed state slots until the right execution stage)."

**Where it appears.** v14.7/v14.8; the campaign's engine felt it as the "knife-edge" property and the Campaign-B analogue: instrumentation globals exposed to the env-scan (Petrel's threshold note), the harness's stack-depth fingerprint constraint ("the snippet is inert... no locals — the stack-depth fingerprint constraint stands," inc.15's falsifier list), and the driver's "a trap that is the script's own LPH_CRASH: skipping it makes the rerun record fewer statements, so the driver keeps the trapped run" (LURAPH.md).

**Which playbook steps it breaks and how.** Step 3 (trace-driven), directly: every instrumentation decision (hooks, proxies, injected locals, wrapped functions) is a perturbation the program can sense — either by explicit checks (the env-scan hashing instrumentation globals), by volume drowning (84,949 wrapper re-entries), or by knife-edge timing/control-flow changes.

**Swarm evidence.** Both campaigns converged on the same countermeasure class: process-level timeouts instead of hooks; inert instrumentation (table-ops snippets with no locals); keeping instrumentation-global counts below recognition thresholds; same_trace validation ("the served trace must match the main run's, else a fresh run per round" — LURAPH.md long-lived harness).

**What it cost us to defeat.** Not defeated — *constrained around*. The GFLOG binding path remains an open Luraph win [A §17.3.4].

**Replication guidance.** Make your VM's execution sensitive to observation: read instrumentation-visible state (globals count, stack depth, function identities) into your key material; re-enter a hot path tens of thousands of times so instrumentation volume becomes a cost; bind your environment through a path core-level hooks don't see (bind the function reference, not the global); guard comparisons with nil-guards that hide state slots until the right stage.

**Known weaknesses.** Process-level supervision is invisible to in-process checks; inert snippets with no locals preserve stack fingerprints; the 84,949× volume is itself a signal that found the wrapper (state[27]) once instrumented.


### §3.5 Decoy layers & the payload boundary

---

#### `LURAPH-DECOY-01`: The GUI-stub decoy layer — the payload boundary trap

**What it is, technically.** The wrapper builds a *decoy* first: a complete, plausible GUI (ScreenGui/Frame/TextButton/UIScale/UISizeConstraint with randomized transforms — "the semantic trace of 045bbb06 run 1 = the DECOY GUI verbatim... the operator's GUI-STUB-ONLY class reproduced end-to-end at HEAD," research.md [Saker 10:20]). The REAL payload sits behind a second-stage boundary: a loadstring'd VM chunk (or an inline VM boot) that only runs after the decoy path completes. The attacker's trace-driven machinery happily captures and renders the decoy; the deliverable looks finished; the payload never lifts. Campaign B's quantification: **9 of 100 v14.7 rows classified GUI-STUB-ONLY** at the inc.17 triage; the "decoy-stub epidemic": deliverables of 1–2 lines in 8 files (001163f7, 01385d4a, 02779a14, 04edb2ab, 078856d5, 0b659cb2, 092b94d4, 03f2590c; plus 16df9c45 at 5 lines) while substantial deliverables (≥60 lines) existed elsewhere in the same corpus.

The boundary anatomy (research.md [inc.14 cp1], machine-confirmed on 047c2508): "the main wrapper carries no VM; the decoy GUI code lifts/renders via the semantic-trace path; the REAL payload lives entirely in the loadstring'd chunk (`return({...}):E()` VM — ~40 handler methods on a method-called object, repeat-until-false numeric dispatcher, runtime-built registry `s[51]=function...end` inside the dispatcher body)." Two-gate model (Saker T1): "Gen-A GUI-STUB rows are gated TWICE: gate 1 = the probe ladder (REMOVED by this unit); gate 2 = the boot needs WORKING `string.buffer` semantics (LPH_ENCBUF decode) — with a fake buffer the runtime silently dies (pcall-swallowed) before the VM boot."

**Where it appears.** v14.7 Gen-A and the ~XX pair-encoded family (the timeout/stall slice: 8/10 slice-2 files); v14.8's plaintext-K era predates the full escalation (game strings visible), but the art-chunk class (below) is the v14.8/v15 equivalent.

**Which playbook steps it breaks and how.**
- Step 6 (equivalence): the decoy's observable set is *legitimate behavior* — a reconstruction that renders the decoy and nothing else PASSES naive equivalence (the 1-print semantics were real behavior in our env; 01385d4a's `print("i am the new lur15.0 guys!")` was "verified" before the operator's revocation). The trap inverts the verification logic: what the trace shows is NOT what matters; what the trace does NOT show is.
- Step 3 (trace-driven): the trace never reaches the payload because the harness env fails gate 2 — "the 1-print semantics are real behavior IN OUR ENV: the VM boots, executes the print, then stops without further observable ops... the payload continuation is gated INSIDE the VM bytecode" (research.md [inc.18 22:00] item 3).

**Swarm evidence.** The operator's own D1 revocation of "FULLY RECOVERED" READMEs (02779a14, 04edb2ab stale; 078856d5 and 0b659cb2 bounced by Harrier for exactly this); the bounce record: 0b659cb2's 155-statement MSPLSAKEN/Obsidian loader delivered as 1 print (Corvus root cause 1: the `ac > max(12, oc*6)` heuristic overwrote attributed full trace bodies with the print-only subset "whenever the body exceeded 12 lines — i.e., for every real payload"); 02779a's 64-stmt anti-spy scan+Kick+monitor delivered as 1 print. And the inverse trap — GUI-STUB-ONLY false positives: "01385d4a and 04edb2ab are VERIFIED (1-line semantics whose harness stdout equivalence is recorded — the original's whole observable output IS one statement); Marker counts alone cannot decide GUI-STUB-ONLY — the trace-vs-reconstruction observable set decides" (inc.17 sweep caveats).

**What it cost us to defeat.** The boundary is now a *classified* pattern with dedicated machinery: MINICHUNK banking (every `loadstring() of` marker ≥ the capture threshold gets banked verbatim — Vesper's ada5d50 threshold unit); chunk re-run through rounds; the union-lift path (Goshawk on input-0057: "104 lifted so far, 104/104 luau-ast clean AND 104/104 loadstring-compile GREEN — real payload functions from a file whose previous 'recovery output' was the raw 330 KB chunk (the GUI-STUB-ONLY class)"); the decoy-vs-payload marker distinction (PAYLOAD_RE/DECOY_RE in the sz17 sweep).

**Replication guidance.** Ship a decoy that is *real, working, plausible code* (a GUI, a monitor loop, a print) that runs first and unconditionally; put the payload behind a second-stage boundary (loadstring'd chunk, inline VM boot) gated on environment correctness (so wrong-key runs execute ONLY the decoy and terminate cleanly); size the decoy to the corpus's "small deliverable" band so triage heuristics mis-file it. The design goal: the attacker's *trace* must look complete while the payload is absent.

**Known weaknesses.** The boundary is structurally visible (a loadstring'd chunk AFTER a decoy GUI is a signature — MINICHUNK banking exists to catch it); captured protos from the chunk lift regardless of the decoy (the union path); the observable-set discipline (trace-vs-reconstruction delta, not trace-alone) catches both directions; a decoy that terminates cleanly in a conforming environment is *itself* evidence of gating (the payload should have run).

---

#### `LURAPH-DECOY-02`: ASCII-art pass-through chunks + unconditional decoy output

**What it is, technically.** Two refinements of the decoy concept:
1. **The art-chunk class** (Osprey's reclassification): `<4096 B` loadstring'd chunks that sit IN FRONT of real virtualized payloads. Chunk content = a unique ASCII-art long-comment (7/7 DISTINCT sha256 across the sweep — no dedup collapse) + ONE statement:
```lua
return setfenv(function(...) return <name>(...) end,
  setmetatable({ [<name>] = ... }, { __index = getfenv((...)) }))
```
"a pass-through re-exporting the VM entry under a getfenv-chained env (env-shaping machinery)." The REAL payload then executes INSIDE the wrapper VM. The v15 LPH_NO_UPVALUES loader ships the same shape with the big Luraph ASCII-art logo + the format string (anti_tamper.lua-1.txt, verbatim):
```lua
' --[[%s]] return setfenv(function(...) return %s(...) end,
  setmetatable({ ["%s"] = ... }, { __index = getfenv((...)) })) '
```
2. **The unconditional decoy print**: Saker's dynamic trail finding — with probes seeded, the Gen-A machine "runs the full flattened obfuscation runtime to completion (`ok=true`), prints the decoy, returns nil. **The decoy print is unconditional machine output, NOT a probe-failure marker.**" The "i am the new lur15.0 guys!" print is *designed* to be mistaken for the payload by an attacker who stops at first observable output.

**Where it appears.** v14.7 (0014079c, 0484d91e, 074d7b81, 099a5aff, 02a4a61a adopted by Osprey; the LPH_NO_UPVALUES loader in every v14.7 anti-tamper runtime); the banner typo + 4 KB ASCII logo are the static-layer cousins [A §5.5, §6].

**Which playbook steps it breaks and how.**
- Step 1 (unwrap) & Step 7 (audit): an attacker who banks "the chunk" as the recovered payload delivers the art + pass-through and stops — "chunk capture alone does NOT flip these rows; the payload is virtualized" (Osprey). The 2,438-byte ASCII-banner chunk of 078856d5 was "unrecovered" precisely because it looked like a terminal artifact.
- Step 6: the pass-through statement is *behaviorally real* (it re-exports the VM entry), so a reconstruction of just the chunk passes narrow equivalence.

**Swarm evidence.** The chooser picking "the 28-BYTE decoy minichunk as 'recovery output'" over the real chunk (Peregrine's decoy-recovery wrinkle); the 078856d5 bounce (2,436-byte ASCII-banner chunk unrecovered + the forever-loop structure dropped).

**What it cost us to defeat.** Content inspection (art + one setfenv pass-through = env-shaping, not payload); the "chunk capture alone does not flip rows" doctrine; trace-vs-reconstruction observable-set discipline.

**Replication guidance.** Emit decoy chunks that (a) are unique per build (art with a random seed), (b) contain one plausible pass-through statement, (c) sit in front of the real virtualized payload; make your decoy output unconditional so it appears even in conforming environments (an attacker cannot use "output appeared" as a completion signal).

**Known weaknesses.** Seven distinct shas but ONE shape (comment + setfenv re-export) — a classifier learns it in one exposure; the pass-through is recognizable as env-shaping machinery; unconditional decoys print even when everything works, which *tells* the attacker the print is not the payload.

### §3.6 Packaging & entry shapes

---

#### `LURAPH-PACK-01`: Multi-layer per-build packaging

**What it is, technically.** The end-to-end chain, measured from file to first user instruction [A §11]:
```
file (686,835 B, v14.7 Intercept)
 ├─ line 1: comment banner (typo'd "ttps://lura.ph/]")
 ├─ line 3: return( { …120 function members… } ):x()( ... )
 │     └─ the table IS the VM; :x() bootstraps, result called with varargs
 ├─ base85 decode of the LPH blob
 │     ├─ strip 4-char prefix ("LPH"+char), start at offset 5
 │     ├─ z → "!!!!!" (hidden as "\z  !!!\33\z  !" via \z escapes + \33)
 │     └─ 5 chars → LE uint32, pack "<I4" → 4 bytes
 ├─ [two-blob only] LZMA1 (lc=3, lp=0, pb=0 — STANDARD, FORMAT_RAW decodable)
 │   or LZMA2 or zstd (magic 28 B5 2F FD), preset per build
 │   ├─ blob1 → VM source (709,920 B)   ├─ blob2 → bytecode (508,012 B)
 │   └─ loader magic check \x1BLuaP → tamper silently shifts prefix strip (r=15 vs 5)
 ├─ loadstring(VM, chunkname "Luraph" .. "   ")      (two-blob mode)
 ├─ VM table entry :x()( ... )
 │     ├─ T[1..N] state slots bound (table.move, setfenv, getfenv, unpack, buffer.readu*, …)
 │     ├─ closure creator installed at randomized key (T[59] / d[52] / z[54])
 │     ├─ bytecode buffer parsed: 4-byte header, varint sizes, MARKER-separated arrays
 │     └─ protos built lazily; deserialization progress in `smt` state slot
 ├─ ANTI-TAMPER SCAN (pids 1/3 first: 435 + 1,204 instructions)
 ├─ (checks pass) → payload protos materialize, constants decrypt, smt > 0
 └─ user program runs in setfenv sandbox
```
The chunkname detail is operational: `"Luraph" .. string.rep(" ",3)` — the spin/nil-mul error messages surface as `[string "Luraph    "]:1` (research.md [inc.16]), a fingerprint the swarm used to attribute errors to the VM layer.

**Where it appears.** All versions; two deployment modes measured (two-blob: VM source + bytecode as separate compressed blobs — 3 of 12 v14.8; single-blob: the entire VM as a Lua table, uncompressed marker-separated bytecode — 9 of 12 + Intercept).

**Which playbook steps it breaks and how.** Step 1 (unwrap): per-build parameter selection at every layer (prefix char, alphabet z-literal hiding, compression family/preset, marker byte, header size 3–4 B); the loader magic check makes tampered unpacking silently corrupt (r=15 vs 5 — "the failure mode is corruption, not error").

**Swarm evidence.** The Zstd/EncodingService class (peer-3's ZENC unit); the base85-alphabet live-fetch barrier (the D/E decryptor family); the `\x1BLuaP` header check noted "passes already (the VMs boot); it becomes relevant only if we ever synthesize chunks for replay — keep the header bytes verbatim in any instrumented-chunk rebuild" (inc.8 D2 item 3).

**What it cost us to defeat.** One session (Campaign A's cheapest layer); the Zstd service emulation was one more unit. The loader check forces byte-verbatim chunk rebuilds in instrumentation — a constraint the engine respects.

**Replication guidance.** Layer: base85 (custom alphabet with escape-hidden zero-literal) → compression (family *selected* per build among ≥3 standard algorithms — variety, not novelty) → marker-separated arrays; carry a magic-header check whose failure mode shifts decode parameters silently; name your loadstring chunk something identifiable to misdirect error-triage.

**Known weaknesses.** Standard algorithms throughout (the catalog's own §16.2: "Only format *selection* varies per build, not the algorithm"); frequency analysis finds the marker; magic bytes are greppable once known.

---

#### `LURAPH-PACK-02`: Entry-shape diversity — headered, headerless, inline, threaded-wrapper

**What it is, technically.** Four measured entry shapes across the corpora:
1. **Headered + loadstring-wrapped** (the terrorlua v14.7/v15 standard): banner comment + `Luraph Obfuscator v15`-class header, wrapper functions, loadstring'd inner chunks.
2. **Headerless Luarmor re-packaging** (rules §6): "Luarmor re-packages the same VMs headerless (direct `({...}):A()(...)` entry + `LPH-` packed-string blob + `superflow_bytecode`/`_bsdata0` data tables)" — see `LURAPH-PACK-04`. Detection drops to 0.78–0.82 by shape (headerless `return({...` + bit32).
3. **Gen-A inline (zero loadstring)**: `return({m=function(self,...) return function(...) <ladder> <HUGE table literal> end}):m()(...)` — "ZERO loadstring sites, ZERO LPH_ markers, ZERO long strings... The table literal (file tail) carries number pairs `{0x1e8,510},...` + tiny helper closures (bit32.band masks, repeat-if stubs) — the Luraph v14.7 VM data table + inline interpreter closures" (inc.18). **"There is NOTHING to intercept — the loadstring/MINICHUNK capture machinery can never see this generation's VM."** 1,488 getfenv() sites in the 182 KB file.
4. **Threaded wrapper** (beanz): root `return setmetatable({<140 handler functions>, a3=[==[LPH-...]==]},{}):G3()(...)` — the VM object as a method table called directly, payload as an LPH- blob field, decode-on-fetch.

**Where it appears.** All four in the combined corpus; the generation mix is per-source (different uploaders = different Luraph deployment eras/configs). The engine's `deob.py` detect() windows had to widen for wrapped samples (14/27 undetected pre-fix, archive/first-sweep README).

**Which playbook steps it breaks and how.** Step 0 (detection) and Step 2 (identification): entry-shape heuristics tuned to one shape miss the others; capture machinery built on loadstring interception (the `\0CHUNK` rerun path) has NO hook in the inline generation; headerless packaging defeats header-based version classification (shape-based detection at lower confidence).

**Swarm evidence.** The generation census (inc8_triage_gen.py: Gen-A 2 / Gen-B 14 / Gen-C 29 of the first 45); "the terrorlua v14.7 batch is NOT uniform like the vyxonq v15 set" (peer-3); the Gen-A structural solve (inc.18's "treat the wrapper-returned function + data table as a THREADED VM entry... the machinery EXISTS in luraph_v15/devirt.py" — the ThreadedVM recognition transferred from v15 0b045c93 to v14.7 Gen-A); the headerless luarmor lane (input-0047's whole layer-2 campaign).

**What it cost us to defeat.** Per-generation capture lanes: loadstring interception (chunk machinery), inline-VM capture (threaded recognition + union tprotos), headerless (shape detection + registry-slot identity). No single capture path covers all four.

**Replication guidance.** Ship at least two entry shapes from the same compiler backend; make one of them loadstring-free (VM data + closures inline in a table literal) so interception-based capture is structurally blind; re-package the same VM headerless for a second ecosystem (the Luarmor model — the *same* VMs, different wrapper) so version fingerprints fragment.

**Known weaknesses.** The table-literal + closures form is itself a recognizable generation (the census tool classifies 100% of the first 50); threaded recognition transferred across versions once built; headerless detection still fires at 0.78–0.82 by shape.

---

#### `LURAPH-PACK-03`: The "lenient Luau" dialect + bit32 landmines — the dialect is part of the check

**What it is, technically.** The VM source is a dialect that real Luau rejects but Lua-5.1-based exploit runtimes accept [A §10.1]: unknown-escape passthrough (`'\114ead\11732'` → `"readu32"`, `\i` → `i`, `\e` → `e`) *plus* Luau features (`continue`, compound assignment `x *= h` / `E += 1`, floor division `//`, `\u{X}` and `\z` escapes, `goto`/labels). "Luraph targets Lua 5.1-based exploit runtimes with Luau-style extensions, not Roblox's own Luau." The bit32 semantics landmines, each a measured crash [A §10.2]:
- Results must be **unsigned 0..2^32−1**; LuaJIT `bit.*` returns signed → "opaque predicates took wrong branches."
- Shifts with |disp| ≥ 32 must return **0**; LuaJIT masks disp&31 → `rshift(x,32)` returned `x` → "39d4's state machine entered an infinite loop."
- Rotation names: `rrotate/lrotate` vs LuaJIT `ror/rol`.

Plus the v14_7 chunk-class wrinkle: one payload family is "LUA-5.2-FAMILY SOURCE WITH goto/::labels:: — NOT Luau-parseable, real Luau has no goto at all... This class needs a goto→structured-Luau translator before the chunk hook can instrument it" (peer-3 Finding 1a).

**Where it appears.** All VM sources; the env-scan fingerprints exactly this Luau surface ("buffer.fromstring, buffer.readu8/readu16/readu32/readf32, string.pack/unpack/packsize with `">i8"`/`"<I4"`, table.create/move/find/clear, utf8.nfcnormalize/nfdnormalize/graphemes, typeof, Random, Instance/Signal/Enum metatables. The env-scan (§8) fingerprints exactly this Luau surface, so the *dialect* is itself part of the check" — [A §10.3]).

**Which playbook steps it breaks and how.** Step 1→2: the attacker's parser/transpiler must handle a dialect that no stock parser accepts (Campaign A transpiled the lenient-Luau to strict form before every analysis step); execution environments that differ in bit32 semantics take wrong branches or infinite-loop — the divergence is *silent control-flow corruption*.

**Swarm evidence.** The engine ships a transpiler path for the v14.x sources; the shim wars are Campaign-A history ("bit32 semantics: One shift-count masking difference = infinite loop, requiring byte-level shim work before anything ran" [A §13.7]); the goto-chunk class is an open barrier family in the v14_7 corpus.

**What it cost us to defeat.** A dialect-tolerant front end + bit32 shims; the goto→Luau translator was queued but the class remained open at triage time.

**Replication guidance.** Emit VM source in a dialect between Lua 5.1 and Luau (unknown-escape passthrough + goto + continue + compound assignment); *depend on* bit32-exact behaviors that differ across real runtimes (unsigned results, shift≥32, rotation names) so wrong-runtime execution corrupts control flow silently; fingerprint the runtime surface (buffer/string.pack/utf8/typeof) inside your checks.

**Known weaknesses.** The dialect is finite and documentable (this section); shims are one-time engine costs; the fingerprint surface doubles as the attacker's conformance checklist once enumerated.

---

#### `LURAPH-PACK-04`: Luarmor layer-2 — `superflow_bytecode` / `_bsdata0` data tables

**What it is, technically.** input-0047 (Luraph v14.7, headerless Luarmor packaging, 603,270 bytes) opens with a data-table preamble — real excerpts from the file head:
```lua
_bsdata0={2791592166,"DRLRLA..4.C_R_5BB554A1B0D-E3ERE-A0-R1BL-23L30E11352A-RRD.L-__CRECC_._C1-05R4D5E.433C4D3-3E3.3CB_15E-B.D13L1.E4ECL03D4DE2R0DR20RELCLA",37404760,"\178\77\37\91\27\114\32\24\159\232\99\244\201\199\168\151\107\0\71\67\190\154\205\19\64\157\115\99\170",22410200,1555771984,1790418722,2851531,2645682,31886008,"700e86b934b8c073bf50d7bbc9749844d7892a980daa1770afecee617d1724db..."...}
```
and at offset 818:
```lua
superflow_bytecode={"\179\213\38\22\169\23\217\110\251\81\224\221\113\210\106\147\255\252\19\174\152...}
```
Architecture (SUPERFLOW.md, verified): root1 = VM scaffolding (r14 state table, 27 opcode handlers at r14[418..444], constants, decoded instruction-stream tables r14[204..490] = sub-program data, entry `return r14[0](r14)`); proto 2 = SuperFlow main (materializes sub-programs into r14 slots and runs r14[0]); the SuperFlow programs materialize at runtime as Luraph protos captured under t-keys (134 of them). Registry closures verified by slot: **slot 28** = frame-unpack (`y[28]=function(s,J,b) local u=...; s=s or 1; J=J or #b; ... return y[24](b,s,J) end`), **slot 60** = call trampoline (`function(...) return (...)() end`), **slot 61** = the SuperFlow dispatch-loop core (`(B)[0x3D]=function(s,J,b)` at input offset 539258, state layout `u=s[4]; b=s[7]; n,X,L,z,I,Q,e,o=s[3],s[9],s[8],s[1],s[11],s[2],s[6]`, inner loop `while true do local p=X[T]` — X=s[9] is the sub-program's instruction array, T the pc, p the opcode selector, register ops target local table b).

**Where it appears.** The Luarmor-repackaged v14.7 field inputs (input-0047 class); rules §6 documents the packaging family.

**Which playbook steps it breaks and how.** This is a *second* VM under the first: Step 2 must identify TWO nested VM layers; Step 3's walk machinery must lift 134 t-proto sub-programs whose registers live in a local table; Step 6 must compose scaffolding + main + 134 state machines + runtime functions. The data-table preamble (opaque number/string tables, no code) defeats "find the VM by parsing code" heuristics — the VM is *data* until materialized at runtime.

**Swarm evidence.** The whole input-0047 arc (SUPERFLOW.md): 92/134 → 93/134 → 82/134 lifts across three engine sessions; the run-4 census of remaining loud classes (index-False 11, numeric-for symbolic 8, timeout 7, below-stack 5, compare-None 5, WalkIncomplete 4, not-decoded 4, bit32-symbolic 3, while-limit 3, carried 2 — "Each class needs its own walk-machinery unit; none is sample-fitted"); the registry-slot identity work (lf_slot 137→28, 151→60, 152→61); Kestrel's slot-61 body location + state layout decode; the fetch-theory verdict ("the 'needs a constant that is not decoded yet' class records NO dump.misses and ZERO fetch attempts... That class is NOT fetch-limited").

**What it cost us to defeat.** Partial: 93/134 programs lifted at best; the dispatch-core (slot 61) interpreter model was scoped as "a full engine unit (>= the size of inc.9's ThreadedVM), not a patch — do not attempt it at the tail of a session" (Kestrel). The row stands as a long-running multi-session campaign.

**Replication guidance.** Re-package your VM output as data tables (numbers + packed strings, zero code) that a thin loader materializes at runtime; keep a second, nested VM (sub-programs) whose interpreter is reached only through registry slots resolved at runtime; make the sub-program register file a LOCAL table so per-proto lifting needs frame modeling.

**Known weaknesses.** The registry slots resolve by capture (lf_slot mapping); slot identities were recoverable verbatim from the VM object source (the frame-unpack body occurs exactly once in the file); the t-proto lifts are per-program and the census of failure classes is enumerable — each fell to a dedicated walk-machinery unit over time.


### §3.7 Macro surface

---

#### `LURAPH-MACRO-01`: ENCFUNC/SharedFn plain-source embedding — per-function encryption that sidesteps the VM entirely

**What it is, technically.** The `LPH_ENCFUNC` class (the swarm's coined name for a macro the user's list didn't include — "our coined 'LPH_ENCFUNC' (330221f's SharedFn/pf-table class, 601/604 protos) is plausibly a FIFTH macro the user's list didn't name" — research.md [inc.1 15:57]): the payload calls a Luraph runtime closure from the VM object (dump `{"lf":n,"pf":proto}`) with the server's key and the encrypted function (`buffer.fromstring`), then wraps the returned proto (`vmobj[P[P[4]]]` → `RuntimeMaker`). The functions ship as **plain Lua source, encrypted**, materializing as SharedFn `luraph_runtimeN` (numbered by first use). Two recovery shapes (LURAPH.md): the slot's own proto (OpaqueFn with a pf table id → `t<id>` in dump.protos) lifts with the standard lifter; a closure the decryptor returned as a value is the verbatim maker source from the input (`function(upvals) return <closure> end`, luau-ast-verified).

The strategic fact: **the whole script can be ENCFUNC'd rather than VM-closure'd** — 330221fc: "601 of its 604 lifted functions are SharedFn/pf-table protos (materialize as t<table-id> markers, NOT in dump.protos) — the whole script was LPH_ENCFUNC'd rather than VM-closure'd. The coverage tool needs a shared-function section to account this class" (research.md [inc.4 15:14] item 8). The default engine behavior before the fix: `error("Luraph runtime function, not devirtualized")` stubs — a §2 red-line violation (G0.2's zero-stub rule).

**Where it appears.** v15 (330221fc, the pf-table capture paths, the threaded VM's `{{"lf":2}}`/`{"lf":4}` ctor IIFE records); the v14 engines got Task-18 ENCFUNC auto-recovery grafted into all three (recover_shared/_recover_lift/_recover_source + `__luraph_payload` wrapper, no stubs). Related: the `__luraph_payload` wrapper exists because "SharedFn definitions share the main chunk's scope, and main chunk + runtime functions can overflow Luau's 200-active-locals register limit otherwise (175: 213 live locals in the payload — compiles fail with `Out of local registers`, a capacity limit of the original's 200-register main frame, not a lifter error)."

**Which playbook steps it breaks and how.** Step 2/3: the functions live OUTSIDE dump.protos — a lifter that walks only captured VM protos recovers a tiny fraction of the program and emits stubs for the rest; the runtime closures are bound through registry tables built at runtime (lf entries with no proto tag, no source binding — "the registry is built at runtime; its helpers' bodies are NOT statically present in any source we hold," Petrel Fix 2's disease statement). Step 6: stubs violate the zero-stub red line; silent stubs would be worse (§2.5).

**Swarm evidence.** The stub class was a standing G0.2 violation until Task-18; Petrel Fix 1 (capture-key resolution: `_recover_lift("t<tid>")` missed pid-keyed captures — "0014079c: t1515 lives under key '38'" — resolver tries t<tid>, pid_of_table→pid key, then self-ref index; nested-lift rollback so failed recovery leaves no speculative registrations); Petrel Fix 2 (the `!lf<N>!` live-request machinery — "chunk outer-env REGISTRY tables hold bare `{"lf":N}` function values... `recover_shared` had no path -> stubs; `frame_call` required a ClosureExpr"); inc.7's IIFE ctor records fix (`b=(function() local q,i,s=type,getmetatable,pairs return function(u,v,w) ... end end)()` — "the regex probes missed them because the value is a CALL expression, not an assignment `f.b=`"); inc.23's slot-identity fix (lf ids are per-run dump-walk encounter order — "an `!lf<N>!` request answered by a LATER run names the wrong function or none").

**What it cost us to defeat.** Auto-recovery in all four engines + the lf-request protocol + slot-identity resolution + IIFE record binding. The class then converts: 071ece4a's "1+26 constant requests decoded LIVE (was 0); the lift now renders the real root body" (Petrel Fix 2 evidence).

**Replication guidance.** Offer a per-function encryption macro that emits encrypted plain-source functions materialized through runtime decryptors bound to registry slots built at execution time (never statically present); mix VM-closure'd and ENCFUNC'd functions in one program so coverage accounting needs two different ledgers; let the decryptors take the caller's register frame.

**Known weaknesses.** The plain-source functions are recoverable verbatim once the decryptor path is modeled (that IS the recovery: luau-ast-verified verbatim maker source); registry slots resolve from captured tables; the lf-id instability was fixable by slot-keyed identity.

---

#### `LURAPH-MACRO-02`: `LPH_CRASH` — the proto-table scrambler (anti-dump tripwire)

**What it is, technically.** From LURAPH.md (the engine's own documentation of the macro): "`LPH_CRASH()` expands to code that stores the VM's own proto table in a register, scrambles it with bit32 ops and spins forever. The lifter raises `VMCrash` when `value_of` sees `self.proto`; the path ends as `Crash` -> block kind `crash` -> `SCrash` (terminal, renders `LPH_CRASH()`)." The scramble corrupts the proto's own number arrays — "the scrambled arrays are those of the proto it ran in: the harness copies every proto's number arrays when its first closure is made (`__PA` `__newindex`), and `CHAIN.unscramble` puts them back before the dump ('N function(s) scrambled') when every entry changed, or ≥90% with ≥80% of the new values random words ≥ 2^24 (Script42: 37 of 31,792 entries equal by chance; a proto that ran to the end has ~all entries legitimately decoded, but to small values)."

The unscramble heuristic's precision matters: restored protos ≥ live-ran protos (by size, per holding table) → the whole VM goes back to its pre-run state; else each restored proto gets a private pristine copy (fetched.lua: its `LPH_JIT` code needs the live data). "A restored proto's lazy constants decoded at run time stay valid for the operand the lifter decodes (each instruction decodes once): the dump lists them as 'late' keys, `Dump.late` answers them."

**Where it appears.** v15 (Script42, fetched.lua, soundabuse samples); license/hook checks in customer scripts ("A trap that is the script's own `LPH_CRASH()` (license/hook checks): skipping it makes the rerun record fewer statements, so the driver keeps the trapped run and un-skips the pid" — the driver's LPH_CRASH-vs-anti-tamper-trap disambiguation, LURAPH.md).

**Which playbook steps it breaks and how.** Step 3 (both): a dump taken AFTER the crash proto runs holds scrambled arrays — the attacker must detect the scramble (statistically: ≥90% changed, ≥80% random words ≥ 2^24) and restore pre-run state from the capture-at-first-closure snapshot. The spin component adds `LURAPH-TAMPER-03`'s invisibility. The license-check use case means paying customers' scripts carry it by default.

**Swarm evidence.** The `__PA` snapshot protocol + `CHAIN.unscramble` are engine infrastructure built for exactly this; the VMCrash→SCrash terminal render convention ("the established convention in delivered tprotos," inc.24) — crash paths lift as loud `LPH_CRASH()` barriers rather than silent divergence.

**What it cost us to defeat.** The capture-at-first-closure snapshot + statistical unscramble + `Dump.late` for late-decoded constants + the private-pristine-copy logic for mixed state.

**Replication guidance.** A macro that: (1) grabs the running VM's own proto table (via the state substrate, `LURAPH-VM-07`), (2) bit32-scrambles its numeric arrays in place, (3) spins forever. Target the DUMP, not the run: the attacker's post-hoc dump is the asset to corrupt. Scramble statistically indistinguishably from lazy-decryption noise (random words ≥ 2^24) so the defender must build a discriminator.

**Known weaknesses.** The capture-at-first-closure snapshot predates the scramble (a race the attacker wins by hooking closure creation); the statistical signature (≥90%/≥80%/2^24) is now documented — the discriminator exists; crash paths render as loud barriers, which is *more* honest than the defender wanted.

### §3.8 Environment coupling vs. equivalence checking

---

#### `LURAPH-ENV-01`: Environment-identity coupling — any divergence gives a wrong key

**What it is, technically.** The master mechanism that binds all the anti-tamper entries: the payload's key material is a function of the host environment's exact identity. LURAPH.md's environment-facts section is the engine-side statement of the doctrine: "Luraph mixes much more than Path2D into its stage keys. **Any** divergence from real Roblox gives a wrong key. Symptoms: `invalid argument #1 to 'band'`, `buffer.create size out of range`, or 'anti-tamper triggered' right after the Path2D block (after `ScreenGui:Destroy()`)." The conformance bill [A §8.11] — what an environment must reproduce byte-exactly to pass — is the measured scope of the coupling: C-registry emulation (`debug.info → "[C]", -1, name, 0, vararg` for every VM-bound function; iscclosure/islclosure answered correctly), Roblox `Random` replayed from a tape, **Path2D exact curve math** ("zero-tangent 2/3 smooth handles, 408-sample f32 chord-length parameterization, GL32-style arc-length integration, tangent lookup. The oracle block demanded length 119.61338806152344 in a 130×231 frame space (f32-exact)"), the full 26-function Luau buffer library with frexp-exact bit packing, real `string.pack/unpack/packsize` ("stubs sent the VM's deserializer into an infinite loop"), bit32 unsigned semantics, nil-safe iteration and library-scan `next()` order, pcall VM error rewriting and exact Luau error formats, `getfenv()` with no argument → `debug.getinfo(2, "f")` semantics, and the Instance/Signal/Enum/EnumItem/DataModel surface with metatable identities. "The point for a builder: **the check's strength is measured by the size of the emulator the attacker must write.** Ours was 1,770 lines and one oracle still failed."

**Where it appears.** Every version, escalating: v14.8 = plaintext constants but env-gated execution; v14.7 = env-gated constant *materialization*; v15 = executor-grade introspection (alloc-trigger, `LURAPH-TAMPER-06`).

**Which playbook steps it breaks and how.** All of them, transitively: a wrong-key run produces decoy output (Step 6 verifies against corrupted ground truth), missing constants (Step 3 starves), crashes (Step 2/3 die pre-capture), or silent loops (Step 3's tracer sees nothing). The symptoms deliberately point AWAY from the check ("right after the Path2D block" — after the probe stage, i.e., the divergence happened earlier).

**Swarm evidence.** The engine-fix ledger IS the counter-evidence list — every environment-fidelity unit exists because of this mechanism: game_children=auto (Atlas), Player.Name modeling (7de2a1b), ZENC (04ba1e0), E.compile seed (Saker T1), setclipboard/identifyexecutor seeding, library-order fidelity (Nova), Path2D offline answers, collectgarbage (f84ddb4 — "the c3a3/ccc9/d2cb runs died at the `userdata <= number` compare (Script:21) — that was the missing `E.collectgarbage`"), register-budget/signal-args/TweenInfo-ctor fixes (inc.1's wave of 4). And the standing failures: 7689b61c/luraph2 (introspection surfaces, `LURAPH-TAMPER-06`), 09a6ea82 (decompression keyed on loadstring-presence fingerprint), the "Luraph Script:(internal)" ladder class (050ae8b8, 0766d4e2, 080228d5, 09d126eb, 10b74ce5).

**What it cost us to defeat.** Continuous fidelity engineering across the entire swarm's engine sessions — never "done," always one divergence away from a wrong key. The strongest statement of the mechanism's power: after ALL of the above, the 282-vs-118 accumulator of Campaign A was still unresolved, and Campaign B's alloc-trigger class still stands.

**Replication guidance.** Hash the widest possible environment surface into your key material (library contents AND iteration order, numeric identities, error formats, stack shapes, introspection answers, curve math, GC behavior); make each divergence produce a *different, plausible-looking* failure (never the same symptom twice — the symptoms themselves are the misdirection); gate constants, not just execution (materialization coupling); put the observable failure far from the actual check.

**Known weaknesses.** The surface is finite and enumerable by ptrace; each enumerated divergence fell to a fidelity unit; the "size of the emulator" metric means a sufficiently-resourced attacker eventually passes (Campaign B's v15 corpus largely did — but at the cost of building the emulator first).

---

#### `LURAPH-ENV-02`: Defeating behavioral-equivalence checking — the falsifier's own environment diverges

**What it is, technically.** The last line of Luraph's defense operates *after* the attacker has a reconstruction: behavioral-equivalence verification (playbook Step 6) re-executes the reconstruction and diffs observables. But the reconstruction runs in the attacker's harness — the same environment whose divergence Luraph already fought. The verification inherits every fidelity gap: undefined names leak into the re-execution (the falsifier's `gained` set), canonical statements drop (the `lost` set), termination mismatches appear (loop-vs-halt). The mechanism is a *dependency loop*: to verify a reconstruction you need a conforming environment; to get a conforming environment you must defeat the anti-tamper; to defeat the anti-tamper you needed the reconstruction's ground truth.

**Where it appears.** Campaign B's verification stage, pervasively — it is why R17 exists as a separate peer-review gate at all.

**Swarm evidence (the strongest form: our own bounced rows).**
- inc.23's R17.4 verify batch: **9 DEVIRTUALIZED rows BOUNCED → IN_PROGRESS** — "8 rows show gained != {} (undefined names in the re-executed deliverable: EncodingService + scope-leaked Frame2/Frame3-class names) plus dropped canonical statements (00a98a1f: 184 original-only incl. task.spawn x2, Path2D curve calls); 0b18f203 is missing the `<hash>` trace artifact so the falsifier cannot run at all." The constructive fix: "re-run at HEAD (I demonstrated on 00a98a1f: 151 -> 161 lines, `local Frame2 = ...` properly declared, the falsifier families clear)."
- The emitter-defect class (Shrike F3): "the full-body render DROPS the trace preamble's script-level statements... `local HttpService/RunService/Players = game:GetService(...)`... are ALL absent from the 794-line semantic. Consequence: the deliverable references PlayerGui/HttpService/RunService as UNDEFINED names — silently rescued by the envlog unknown-global proxy (which is why re-execution 'works'), but nil in real Roblox -> silent divergence (red line 5's worst case)."
- The env-model gap in the falsifier itself (inc.18: "0484d91e falsifier catch + falsifier env-model gap filed"); Petrel's 094683eb bounce (the Discord-webhook exfil beacon — a decrypted runtime constant appearing in the trace but not the reconstruction: "the URL appears in NO raw input and NO other corpus trace -> a decrypted runtime constant = part of the obfuscated program").
- The two-gate compromise: "gate work (Harrier tool) is the only honest flip path" (finding 4 of the decoy epidemic — "barrier census is ZERO across every WS deliverable: the stub class here does NOT announce itself via barriers — it hides as tiny/decoy outputs and subset emissions").

**Which playbook steps it breaks and how.** Step 6 directly: equivalence evidence is env-relative; under a divergent harness it produces false passes (unknown-global rescue) AND false fails (gained ≠ {} from emitter gaps) — both observed. The attacker must build a *third* artifact class (calibrated gates + falsifiers + per-row equiv traces) just to know whether their deliverable is real.

**What it cost us to defeat.** The falsifier battery (shrike_behavioral_equiv.py with identifier-rename abstraction and literal keeping; the globals-delta gained/lost metric; sz23_verify_batch.py); the calibrated package gate (harrier_package_gate.py, Merlin's calibration); the re-run-at-HEAD discipline after every engine fix. And the honesty rule that makes it survivable: "lifecycle and verdict are INDEPENDENT axes: a row can be DEVIRTUALIZED (delivered) with sample verdict PARTIAL" (rules §3).

**Replication guidance.** This one is free for the obfuscator author: environment coupling (your `ENV-01`) automatically attacks the *verification* stage too. To maximize it, ensure that divergent-environment executions still produce *plausible* observables (decoys, partial GUIs, single prints) so equivalence checks against corrupted ground truth PASS — a false-positive generator. The operator's own AI reader should treat a passing equivalence check as weak evidence unless the harness's fidelity is itself audited.

**Known weaknesses.** Re-run-at-HEAD after each engine fix clears the emitter-gap families mechanically (demonstrated: 151→161 lines, falsifier families clear); the gained/lost globals-delta is a sound detector once the env model is honest; the machine-layer/decoy vs payload classification (MACHINE_RE gate regexes + coverage decomposition) eventually separates noise from loss.


---

## §4. Why AI specifically loses

The operator's framing: their own obfuscator is advanced, and an AI can deobfuscate it; Luraph resists an entire multi-agent swarm. This section isolates the *differential* properties — mechanism by mechanism — because "hard for AI" is not one property, it is at least six, and each maps to a different failure mode of mechanical lifting.

**4.1 What "an AI can deobfuscate" actually means.** A capable model given an obfuscated file will do well exactly when the work is *pattern completion*: recognize the wrapper, recall the transformation, invert it. That is the regime where LLMs beat tools — they generalize from a few examples of a *stable* transform. Every property that breaks pattern-matching pushes the task out of that regime; every property that breaks trace generalization pushes it out of the execute-and-observe regime; every property that breaks equivalence checking removes the feedback signal that lets an agent know it is right. Luraph breaks all three, plus forces the expensive fourth regime (general reasoning = new engine code).

**4.2 Property-by-property analysis.**

| Property | Mechanisms | AI failure mode |
|---|---|---|
| **Per-instance novelty** | `VM-01` (randomization), `DATA-04` (marker/prefix), `PACK-01/02` (entry shapes) | Pattern completion needs a *stable* transform. With opcode maps, field layouts, slot keys, marker bytes and entry grammar re-rolled per build, the model's learned prior from sample N actively misleads it on sample N+1 (the 222-vs-223 off-by-one inside an alias run is the miniature version of this trap). The model must derive each mapping from first principles *per file* — which is where token budgets and attention span fail before the derivation completes. |
| **No fixed structure to latch onto** | `VM-02` (parallel arrays), `VM-03` (if-tree dispatch), `VM-05` (threaded), `VM-06` (accumulators) | A model's cheapest move is "find the dispatcher, read the handlers." Luraph removes every anchor: no instruction word, no handler table, no fetch head, registers hidden in locals, expressions fused. The model must *invent the right abstraction* (parallel-array disassembler, state-machine executor) before any code reading pays off — that is engine design, not comprehension. |
| **Static data lies, dynamic data is partial** | `VM-07` (lazy decrypt + self-modification), `MACRO-02` (scrambler), `DATA-03` (gated constants) | An AI that reads the file reasons over *poisoned* data (stale LOADK opcodes, decoy constants, scrambled arrays); an AI that runs it observes *incomplete* data (only executed paths, only the decoy layer). Both modes individually fail; only the combination — with a reconciliation discipline — recovers truth. Models naturally prefer one mode and trust it. |
| **The environment is part of the ciphertext** | `TAMPER-01…07`, `ENV-01` | The deepest one. The file cannot be understood in isolation because its semantics are a function of the *host*. An AI in a harness computes on a wrong-key execution and confidently outputs a plausible decoy reconstruction (the GUI-stub trap, §3.5 — our own "verified" 1-print rows before the operator's revocation). The model has no internal signal that its ground truth is corrupted; the honest agents had to *build a conformance environment first* (1,770 lines, Campaign A) before any reasoning about the payload was meaningful. |
| **Verification itself is poisoned** | `ENV-02`, `DECOY-01/02` | The feedback loop that makes iterative AI work productive — run it, check it, fix it — is subverted: equivalence checks pass on decoys and fail on correct-but-env-divergent reconstructions. Our swarm needed a *separate falsifier discipline* (gained/lost globals deltas, re-run-at-HEAD) to distinguish real from apparent success; a solo AI agent with a naive "it runs, it prints" loop would mis-terminate constantly. |
| **Cost asymmetry per retry** | `CFF-01/03`, `VM-06` | When the model does attempt full reconstruction, irreducible CFGs and exponential structuring budgets mean each attempt costs enormous compute for bounded progress. The duplication budget's OOM-killed batches (150 of them [A]) are the tool analogue of a model running out of context on a single function's state machine. |

**4.3 The walls where automation stopped and reasoning had to start.** The concrete frontier, from the swarm's own record — each of these is where mechanical lifting (run the engine, apply known fixes) ended and *general-engine reasoning* (design a new abstraction) had to begin:

1. **The threaded-dispatch recognition wall.** `find_dispatchers` returned 0 makers; every standard heuristic failed; progress required *inventing* ThreadedVM classification (fetch-site detection heuristics + a Stepper that executes state transitions) — a research-grade engine unit, not a patch (inc.9, e5e85e9).
2. **The env-conformance wall.** No engine fix advances a wrong-key run; the work was enumerating fingerprint inputs by ptrace and *designing an emulator surface* (message-49, the conformance bill). Campaign A's closing state — one oracle still failing after 1,770 lines — is the canonical example of automation's ceiling: the next step was an *ask to the human* (the executor oracle).
3. **The sub-bytecode decode wall.** Captured protos exist, the machine renders, but the payload is data *inside* the machine's arrays; the decode plan (drive the stepper with the pc forced concrete per instruction; compose per-instruction chains; registers r1..r77 are a RegFile table) is an interpretation of the machine's design, not a transform of its bytes (inc.11).
4. **The structurer wall.** The 12e8 238-state multi-entry SCC: the required technique (retroactive loop-wrapping) was *named but never built* across both campaigns [A §17.3.7] — the problem was understood and still not mechanical.
5. **The boundary-classification wall.** Deciding whether a delivered 1-line semantic is "the whole program" or "a decoy behind a gate" required the trace-vs-reconstruction observable-set discipline and, ultimately, the operator's domain knowledge (the D1 revocations). Pattern matching cannot make that call; it requires reasoning about *what a script author would put behind a gate*.

**4.4 Why the operator's obfuscator falls where Luraph doesn't — the differential checklist.** From the swarm's scars, an obfuscator that an AI can deobfuscate almost certainly exhibits several of: a stable transform across outputs (one prompt teaches the model the pattern); plaintext or statically-decryptable constants (one decryption routine, key recoverable from the stub); a single VM shape (one dispatcher to find); reducible control flow (standard structuring); payload present in the file regardless of environment (run-anywhere semantics); loud failures (the AI's iteration loop gets a usable error signal); deterministic, greppable signatures (detection and triage for free). Luraph's design denies each of these *specifically* — and §7 turns that denial list into build guidance.

---

## §5. The cost ledger

The numbers, all from repo artifacts:

**Campaign B (this repo, the swarm):**
- **610+ commits**, 35+ agent lineages, 2026-09-26 → 2026-09-28 (the swarm clock; sessions are ephemeral, the repo is the witness — rules.md §9).
- **Manifest ledger (2,160 rows):** 2,000 VERIFIED / 9 DEVIRTUALIZED / 85 BLOCKED / 59 IN_PROGRESS / 6 UNSTARTED / 1 CLAIMED.
  - v15 corpus: 1,984 VERIFIED / 74 BLOCKED / 1 IN_PROGRESS — fell, at the price of building the general engine first.
  - **v14.7 100-file working set: 16 VERIFIED + 9 DEVIRTUALIZED delivered; 75 files open** (58 IN_PROGRESS / 11 BLOCKED / 6 UNSTARTED) — after the entire sprint.
- **Engine units (named, general, each RED→GREEN with regression batteries):** 20+ across the swarm's sessions (the ledger in §1). Campaign A adds its own: DCE safety (3 tools), transpile, shim wars, per-sample configs, disassembler rebuild, structurer engineering (~28% of all post-pipeline worklog lines), 5× audits.
- **Engine rewrites:** 3 generations (first-sweep pipeline → v14.x sandbox pipeline → current repo engine). The middle one is archived with the verdict "the anti-tamper was never defeated there" (R25).
- **Regression discipline:** the v15/v14 fixtures are the battery (byte-identical-or-improve on every engine change; e.g. "v15 sample 001 output byte-identical after the ports").
- **Failures per success:** the v14.7 slice evidence — Vesper's 50-file D1 triage (all 50 re-opened, most as SUSPECT/NO-OUTPUT), then the re-run waves, then inc.23's 9-row bounce of *already-delivered* rows. The delivered fraction of the terrorlua corpus was earned at roughly: ~2 engine units per delivered row class, ~3 falsifier iterations per delivered row, and at least one operator revocation cycle.
- **Daemons and dead sessions:** the heartbeat/worklog record documents sandbox reaping, rollbacks (§7 rollback protocol exists because it happened), context-limit handoffs (Rule 13 fired repeatedly — inc.23's, Tern's, Saker's, inc.24's are all in the record), and the Hindsight memory bank lost to a sandbox reset.

**Campaign A (pre-repo, ~60 samples):**
- **51 deliverable deobfuscations** from ~60 samples (535,762 → 382,122 lines, −28.7%, final round).
- **The format fell in ~1 session; the next 45+ worklog tasks fought the randomization, irreducibility, junk, and the environment gate** [A §12].
- **1,770-line conformance emulator, 100% on the message-49 validator, and the environment check still not fully passed** (the 282-vs-118 accumulator; payload constants never materialized on the flagship sample) [A §8.11].
- **~40% of the corpus never paid off**: 25–38 v14.7 samples unprocessed ("non-standard LZMA presets or trace entry-pattern mismatches") [A §13.2].
- **300,000-line trace** on the flagship sample; **965,636-byte proto dump**; 1,417 dead protos removed; 311 constmaps extracted; 81,716 flattened state bodies; 3,207 SM functions → 84% structured.

**The version-by-version cost of "dethroning ONE version":** v15 (structurally regular) — one evolved engine, mostly VERIFIED, but only after the full env-fidelity stack; v14.8 (the Campaign-A focus) — full pipeline + structurer engineering, 51 deliverables, env gate standing; v14.7 field samples (the terrorlua corpus) — three wrapper generations + threaded dialects + decoy layers, 75/100 standing after a multi-agent sprint; v14.9 — five dispatch loops, "only structure-mapped, not semantics-mapped" [A §17.3.9]; Luarmor layer-2 (input-0047) — a multi-session sub-campaign still at 93/134 sub-programs. That escalation curve — each deployment era adding exactly the classes that defeated the previous engine — is the operational meaning of "the crown has lasted years."

---

## §6. Honest limits — where Luraph is beatable

A GOAT case that hides its losses is worthless; these losses are the operator's roadmap to build PAST Luraph. Everything in this section was lifted/recovered and HOW:

**6.1 Whole corpora fell.** The v15 vyxonq corpus: 1,984 VERIFIED rows / 74 BLOCKED. Why it fell: its VM shapes are structurally regular (8 dispatchers + 2 makers in 20/27 files — the vmmap census), so the general engine amortized; the capture machinery (entry hooks, `__PA`/`__PF` closure capture, constant rounds with the long-lived harness) works generically on the standard shape; and the environment checks, while real, were answerable by the accumulated fidelity stack. **The lesson for the attacker: structural regularity is the vulnerability.** The same engine that eats v15 needed three new inventions for the threaded v15 dialects (beanz) and headerless layer-2 (0047).

**6.2 Individual strongholds fell — with the general fixes named:**
- **beanz vip (threaded-dispatch v15, decode-on-fetch, zero instruction arrays): FULLY RECOVERED.** 30/33 lifted (3 loud machine-layer barriers), 219 functions, 0 unlifted blocks, 1,303 constants decoded live, output byte-identical across re-runs (Kestrel, results/beanz_vip/). The threaded dialect is beatable once ThreadedVM machinery exists — the capture of the *made closures* (ordinary functions) is the seam.
- **The decoy layers fell to boundary discipline.** Goshawk's input-0057 union lift: 104 payload functions from a "GUI-STUB-ONLY" file (104/104 compile-clean). The chunk + captured protos lift regardless of what the decoy showed.
- **The Zstd/EncodingService wrapper class fell** to one emulation unit (ZENC, 04ba1e0) — 02779a boots, payload recovered (`print("The Darkones AntiSpy Has Been Activated")`).
- **The probe ladder fell** to presence-only seeding (Nightjar's empirical proof + Saker's E.compile seed: trail 147 → 4,027 ops).
- **ENCFUNC fell** to Task-18 auto-recovery + the lf-request protocol (071ece4a: 26 constant requests decoded live, was 0; the real root body renders).
- **The state-table interlock fell** to a single well-placed hook: "The state table is hookable. Wrapping it with a `__newindex` metatable revealed the closure creator, dumped all protos, and resolved every opaque predicate [A §16.3]."
- **The structurer mostly won:** 84% of 3,207 SM functions; 30/51 files zero `__st`; the final Intercept deliverable 3,779 lines with 0 `__st`, 0 comments, 0 goto.
- **Determinism betrays the obfuscator:** byte-identical twins (5 pairs in the v15 corpus, sha256-verified) mean one run covers both; four distinct bytestreams produced byte-identical devirt output (the PandaKryptic quartet, deterministic-lifter cross-validation).
- **The 1,770-line emulator passed 100% of its validator** — the environment gate is a size-of-emulator problem, and emulator size is a finite, enumerable target (the conformance bill is now a checklist).

**6.3 What still stands at session close (the honest frontier).** 7689b61c and luraph2's alloc-trigger key derivation (executor introspection + stack-shape hashing — awaiting the user-side oracle); the 282-vs-118 accumulator (Campaign A, never resolved); the two mojibake keys; the GFLOG binding path; the 12e8/13ef register-array structuring (retroactive loop-wrapping unbuilt); the v14.9 five-loop semantics map; 75 of 100 v14.7 working-set files; 41 of 134 SuperFlow programs; the ~40% of Campaign A's corpus that never produced output. **None of these is closed by a known technique today** — each is an open engine unit or an unresolved research question.

**6.4 Where Luraph is architecturally weak (build-past-here).** The catalog's own verdicts, plus Campaign B's additions:
1. **The VM ships as readable Lua source** — "Once decompressed, the full ISA, state table, and check logic are on disk. This is the #1 weakness" [A §16.1]. A `string.dump`-ed or native stage would remove the #1 attack surface.
2. **Standard compression** — parameter variety only [A §16.2].
3. **The state table is hookable** [A §16.3] — the one-hook-takes-the-lower-stack property.
4. **Structurally regular leaves** (48 `w == N` comparisons) [A §16.4].
5. **Traces reveal semantics** (300,000 lines exposed stage ordering, jump targets, register traffic) [A §16.5].
6. **Opaque predicates resolve on state dump** [A §16.6].
7. **Duplicate handlers collapse under body comparison** [A §16.7].
8. **Marker byte via frequency analysis** [A §16.8].
9. **Deterministic, diffable builds** [A §16.9].
10. **The goto-CFG is structurable in most functions** [A §16.10].
11. **Constmap key families are stable** (`A/A5/AU`, `slnaf`) [A §16.11].
12. **The check layer documents itself** — its 343 plaintext strings map exactly onto the checks they feed [A §16.12].
13. **v14.8 hands over game strings in plaintext** [A §16.13].
14. **The banner typo** [A §16.14].
15. **Made closures are ordinary functions** — capture works on every dialect (Campaign B: 291 protos on the threaded build, 33 on beanz, 372 on 047c2508).
16. **Instrumentation transparency is achievable** — inert snippets, process-level timeouts, presence-only seeding all passed their respective checks (Campaign B).


---

## §7. Design principles for the operator's obfuscator

Ordered by expected resistance-per-engineering-cost (cheapest first). Each principle is tied to its mechanism IDs; each "harden beyond Luraph" note exploits a §6 weakness. The operator's AI reader should treat this as a build order.

**P1 — Gate payload materialization on environment identity, not file integrity.** (Ties: `TAMPER-01/02/06`, `ENV-01`; resistance: extreme; cost: high.) Hash the world — library key sets AND iteration order, table sizes, per-key FNV-variant hashes (with the probability-gated recomputation branch — the detail clean-room reimplementors get wrong), C-function identities, error formats, stack shapes, allocation sizes — and derive your DECRYPTION KEY from the result. Constants, not just execution, decrypt only on pass. "This converted the attack from 'break the crypto' to 'emulate a Roblox client' — a 1,770-line emulator was not enough" [A §15.1]. Measure your own check the same way Luraph does: the strength is the size of the emulator the attacker must write. *Harden beyond:* don't document your checks in plaintext strings (`LURAPH`'s check layer's 343 strings map onto its checks [A §16.12]); vary the fingerprinted surface per build; include executor-internal state in the key if you can.

**P2 — Re-randomize the ISA per build.** (Ties: `VM-01`, `DATA-04`, `PACK-01`; resistance: high vs. reuse, low vs. per-file analysis; cost: low.) Opcode IDs and ID-space size, operand-array roles (per-opcode, not per-build), proto field positions, state-slot keys, identifier names, marker bytes, prefix chars, compression family/preset. Every randomized axis multiplies per-sample cost; only *structural* axes (field positions, array roles) force new parsing code. *Harden beyond:* Luraph's shapes repeat across builds (the vmmap census classified 20/27 as "standard") — randomize the *shape grammar* itself (dispatch form, maker signature, entry form) so shape-level classifiers break too.

**P3 — Kill the instruction word.** (Ties: `VM-02`; resistance: structural; cost: one compiler backend decision.) Parallel arrays with per-opcode role polymorphism: no binary signature, no operand-width ceiling, structurally inapplicable standard tools. Go further than Luraph where cheap: the threaded form (`VM-05`) deletes the arrays entirely (decode-on-fetch) and forces the attacker to build a machine *executor*, not a disassembler. *Harden beyond:* made closures remain ordinary functions (capture's seam, §6.2) — consider hiding even those behind state-table indirection.

**P4 — Compile control flow to irreducible state machines.** (Ties: `CFF-01/03`, `CFF-02`; resistance: the single biggest measured cost multiplier (~28% of Campaign A's post-pipeline work); cost: one CFG compiler pass.) Multi-entry cycles entered mid-body, runtime-valued dispatch cells (state in memory, not registers), non-sequential state numbers interleaved with dead states, binary-search dispatch in the residual code, loop-headers-as-SMs. Target the structurer's duplication budget class. *Harden beyond:* the multi-entry-cycle family was 84%-structurable once the attacker built the machinery — push irreducibility into *handler bodies* (state-machine opcodes) so the structurer must run at every level, and route transitions through runtime-written memory cells everywhere, not in two samples.

**P5 — Run the checks as a self-modifying pre-payload program.** (Ties: `TAMPER-01`, `VM-07`; resistance: high; cost: medium.) Own mini-interpreter, opcodes-as-data mutated through state-write instructions, executed before payload instantiation, accumulating one expected-vs-computed value (never one visible branch per check). Static patches age out because the check rewrites itself; dumps are stale on exactly the constant-loading opcodes. *Harden beyond:* Luraph's scan protos are capturable (pid 1/3 walked) — make the scan distribute itself across the payload's own protos so capture cannot quarantine it.

**P6 — Decrypt check-critical data lazily, wipe on read.** (Ties: `VM-07`, `DATA-03`, `MACRO-02`; resistance: high; cost: medium.) Lazy opcode entries (dump-time readers get stale bytes on the strings), metatable decrypt-on-first-read + source-wipe (`DecryptConstantMt`), proto-array scrambling on crash paths statistically indistinguishable from decode noise. The composition is the point: static dumps poisoned AND dynamic traces incomplete. *Harden beyond:* the capture-at-first-closure snapshot wins the race against the scrambler — interleave the scramble with the *first* instruction of each proto rather than a designated crash macro.

**P7 — Fail silently; corrupt, don't error.** (Ties: `TAMPER-03`, `DATA-03`, `DECOY-01`; resistance: high (anti-triage); cost: low.) On check failure: shift decode parameters (garbage out), exhaust resources under pcall, poison interpreter data, then a bare infinite loop with zero environment access. Never raise an error that names the failing check; never produce the same symptom twice. The failure's *distance* from the check is a design parameter — put observably wrong behavior stages after the divergence point.

**P8 — Hide strings in the mechanics.** (Ties: `DATA-02`, `VM-03`; resistance: medium; cost: low.) Zero stdlib names in VM text; per-use decryptor closures taking the caller's frame; letter-encoded runtime constmaps; escapes for critical literal characters (`\58` for ':'); mojibake keys; memoized constants computed from sparse state slots.

**P9 — Break your own formatting consistency at the critical path.** (Ties: `VM-03`; resistance: cheap and measured — the glued `E=E+(1)` corrupted entire handler maps twice [A §13.6]; cost: trivial.) The one statement regex tooling will skip should be the one that matters. Randomize minor syntax forms (parens on fetches, `[N] = function` vs `[N] = (function`).

**P10 — Salt every layer with shape-plausible junk.** (Ties: `DATA-05`; resistance: medium (audit cost); cost: low.) Decoy constants referenced by nothing, dead LOADKs, duplicate opcode IDs with off-by-one traps inside runs, dead tree splits, write-only state webs, typo'd banners, ASCII art, unique-per-build decoy chunks. Goal: the attacker's completeness audit becomes a research project (Campaign A needed three audit tools and per-constant status manifests).

**P11 — Make observation detectable and expensive.** (Ties: `TAMPER-07`; resistance: medium-high; cost: medium.) Sensitivity to debug hooks at any granularity; hot-path re-entry tens of thousands of times; environment bound through paths core hooks don't see; nil-guards hiding state slots until the right stage; instrumentation-visible globals counted into the env hash. *Harden beyond:* GFLOG — Luraph's env-binding path that core-level getfenv monitors never saw is an *open win*; reproduce that property deliberately (bind function references, not globals).

**P12 — Ship the decoy as the primary observable.** (Ties: `DECOY-01/02`; resistance: high against naive pipelines; cost: medium.) A real, working, plausible decoy (GUI, monitor loop, unconditional print) that runs FIRST; the payload behind a second-stage boundary (inline VM boot or loadstring'd chunk) gated on environment correctness, so wrong-key runs terminate cleanly after the decoy and look finished. Size the decoy into the corpus's "small deliverable" band. *Harden beyond:* Luraph's boundary is structurally visible (chunk-after-decoy is now a known signature — MINICHUNK banking); alternate the boundary (sometimes network-gated, sometimes event-gated, sometimes key-gated-on-user-input) so the classifier fragments.

**P13 — Diversify entry shapes from one backend.** (Ties: `PACK-02`, `PACK-04`; resistance: medium; cost: medium.) Headered + loadstring'd, headerless data-table repackaging, inline zero-loadstring table-literal, threaded method-table wrapper, nested layer-2 sub-VMs with runtime-built registries. No single capture path covers all; version fingerprints fragment.

**P14 — Depend on exact dialect/runtime semantics.** (Ties: `PACK-03`; resistance: medium (one-time shims); cost: low.) Lenient-Luau dialect (unknown-escape passthrough) that stock parsers reject; bit32-exact behaviors that differ across real runtimes (unsigned results, shift≥32, rotation names) so wrong-runtime execution corrupts control flow *silently* — then fingerprint that surface in your checks.

**P15 — Couple allocation sizes to fingerprints.** (Ties: `TAMPER-06`; resistance: the strongest standing wall in this repo; cost: medium.) Derive buffer.create sizes from introspection material (iscclosure over specific surfaces, stack-level debug.info walks hashing the SHAPE of levels 2–5, Enum/RunService traversals); include varargs in key state so extracted-chunk replay can never key correctly. This defeats harnesses *by construction* — the harness's stack is not the executor's stack.

**P16 — Measure every check against a real attacker.** (Ties: all of `TAMPER-*`; resistance: meta-principle; cost: discipline.) Luraph's overflow branch (403/65536) was "precisely the detail a clean-room reimplementation got wrong" — because it was presumably tested against real reimplementations. The swarm record in this repo is a free red-team ledger: every engine unit that beat a Luraph class is a class to redesign. In particular: the state-table hook, the made-closure capture seam, the structurer's 84%, the deterministic twins — those are the next version's TODO list.

**The closing design rule.** None of these principles is unbreakable alone, and Luraph's own history proves it — every layer fell at least once across the two campaigns. The GOAT property is the *composition*: per-build novelty × environment coupling × silent failure × decoy boundaries, each multiplying the others' costs, escalating with every version, and never amortizing for the attacker. Build the composition, not the trick.

---

## Appendix A — Evidence index (primary artifacts, for the AI reader's grep)

| Artifact | What it proves |
|---|---|
| `reference/LURAPH_TECHNIQUES.md` | Campaign-A build-spec: bit layouts, opcode maps (253 verbatim handlers, §17.1), cipher constants, anti-tamper protocols, measured effects; the per-mechanism excerpt source for most §3.1–§3.4 entries |
| `reference/anti_tamper.lua-1.txt` | The deobfuscated v14.7 anti-tamper runtime, 546 lines: RunCrashFunction, EnvHashes, trap metatables, anti-beautify, getfenv swap/restore, DecryptConstantMt, the LPH_NO_UPVALUES loader + setfenv format string |
| `pipeline-source/Deobfuscator/LURAPH.md` | Engine-side VM internals: closure makers, VM modes, LPH_* macro behaviors, LPH_CRASH/unscramble, constant rounds, environment-facts doctrine |
| `inputs/v14_7_batch/01385d4abb32dd0a.lua` | Gen-A wrapper verbatim: the scrambled probe ladder, getfenv()-bound string library, 1,488 getfenv sites |
| `inputs/v14_7_batch/02779a141d5f7738.lua` | Gen-C vmobj head: `return({nC=bit32.rshift,s="Z\x73td",...})`, h-table constraints, CFF dispatcher |
| `inputs/v15_batch/0b045c93aab6ee09.lua` | Threaded-dispatch verbatim: `aa=H.M[-0x30dc] or H:N(...)`, arithmetic gotos `aa=0x9966/aa`, branch successors `aa=W>U and 0x58 or 0x2fe` |
| `inputs/beanz vip.txt` | Threaded wrapper + `a3=[==[LPH-K8i*...]==]` decode-on-fetch blob, `G3=function` driver |
| `inputs/input-0047.lua.txt` | Luarmor layer-2: `_bsdata0={...}` / `superflow_bytecode={...}` data tables, `LPH-` blob, slot-61 dispatch core at offset 539258 |
| `results/v15_batch/7689b61c356fe6d1/WRONGKEY_ANALYSIS.md` | The alloc-trigger root cause: executor introspection hashed into buffer.create sizes; stack-shape divergence BY CONSTRUCTION |
| `results/input-0047/SUPERFLOW.md` | Layer-2 campaign ledger: registry-slot identities, per-class failure censuses, 93/134 arc |
| `results/beanz_vip/README.md` | The threaded-v15 FULLY RECOVERED counter-example (§6.2) |
| `results/v14_7_batch/sz17_triage_delta.json` + the research.md [inc.17 23:40] table | The 100-file v14.7 triage: 14/9/11/9/57 class distribution |
| `results/v14_7_batch/SLICE2_STATUS.md` | The ~XX pair-encoded family census + the unified blocker map |
| `research.md` (index at `grep -n "^## \["`) | The swarm's full evidence chain: ~100 dated entries; every "swarm evidence" citation in §3 resolves to a `[<agent> — <timestamp>]` header there |
| `protos_manifest.md` | The 2,160-row verdict ledger (status census in §1) |
| `archive/first-sweep/` + `archive/first-sweep/sandbox_worklog.md` | The pre-engine v15 sweep + Campaign-A worklog pointers (R25: read-only, inspiration) |

*Evidence conventions: `[A §x.y]` = Campaign A via `reference/LURAPH_TECHNIQUES.md` (whose own evidence legend — `(VM)`, `(DISP)`, `(BC)`, `(HANDLERS)`, `(TRACE)`, `(PROTO)`, `(STATE)`, `(CONSTMAP)`, `(WL)`, `[handoff]` — governs); `research.md [<agent> <time>]` = Campaign B entry; bare file paths = repo artifacts at HEAD at the time of writing (2026-09-28).*
