<<<<<<< HEAD
# LESSONS.md -- permanent rules learned the hard way

Every entry here is a standing rule. Violating any of them counts as a failed
round regardless of what else passed.

## 1. The 20-second anti-tamper rule (HARD LIMIT)

> "no sample needs a 100s decode window, if its been more than 20 seconds and
> the code hasnt decoded it means you are failing the anti tamper!!!"

- If a self-decode / payload decode has not completed within **20 seconds**,
  assume the obfuscator's anti-tamper instrumentation has fired (it detected
  our hooks, our speed, or our environment) and the decode will never finish.
- Action: kill the run, switch to a quieter runner (fewer/no hooks, native
  gauges instead of source modification), retry. Do NOT raise the timeout to
  60s/100s/900s to "let it finish" -- that is failing, not waiting.
- Background processes get killed by the sandbox; run in the foreground, but
  the decode window itself must still stay under 20s.

## 2. Devirtualization is NOT a behaviour trace

- "deobf" output = the obfuscator's own self-deobfuscation capture (LPH-deob
  chunks). "devirt" output = the reconstructed program source.
- A `.devirt.luau` file must be **structured source**: functions, real control
  flow (if/while/for), folded expressions. PC-trace renders
  (`-- [[pc 4225 mode 43]]`, `L[22] = L[63]` walls) are a behaviour trace and
  are REJECTED. Never ship them as `.devirt.luau`.

## 3. Output hygiene (enforced by scans, see scripts/devirt_gate.py)

- No comment lines anywhere in `.devirt.luau` output.
- No placeholders (TODO, XXX, 【】, undefined, NaN).
- Every identifier must be safely renameable (no collisions, no reliance on
  obfuscator-reserved names).
- CFF dispatchers must be inverted -- no `while true` + `pc==N` dispatch
  remains in devirt output.
- Over-spreading is banned: `local a=6; local b=7; local c=a+b; print(c)`
  must fold to `print(a+b)`. Copy-propagation + constant folding +
  single-use inlining run on every devirt output.

## 4. Commit discipline

- Every tested + approved change is committed **immediately** -- batch
  commits are forbidden.
- Every commit that produces or touches outputs MUST include the `.devirt`
  files themselves (plus their `.deobf` companions when present). Never
  commit tooling without the artifacts it generated.

## 5. Corpus mechanics (v14.x / v15.x)

- LOADSTRING_SRC extraction: source starts at offset `b2+2` (leading \1
  separator byte included, final byte dropped == off-by-one). Always verify
  extracted chunk length == the declared loadstring length and run
  `bin/luau-ast` (SYNTAX-OK) before committing.
- GitHub raw API returns a JSON envelope for this PAT: fetch large files via
  sparse clone `obf-samples-sparse/<owner>/<repo>/` instead.
- Push model: local `master` -> `git push origin master:main`.
- Random-N validation: after a pipeline works on chosen samples, re-run it
  end-to-end on a random subset (seeded) with zero intervention before
  declaring a round complete.

## 6. VM tiers seen in this corpus

- v14.7/v14.8/v14.9: multi-stage loadstring chain; payload VM decodes itself
  (LPHDEOB1 protocol); post-entry junk storms (z/M/C/v constant-arg
  multi-10M-call phases) are the documented background phase -- bounded boot
  + captured deob chunk is the verified boundary per version.
- v15.0/v15.1: single-file `return setmetatable({...}):ENTRY()(...)` machine
  table; 4 dispatch modes (43/15/40/86), ~100 semantic opcodes total, opcode
  stream self-decrypts via cascade arms; full static decode achieved via
  `v15_fullstate.py` + `v15_cascade4.py`; semantics per op in
  `work/l2/v150/5ae_opmap.json`.
=======
# LESSONS.md -- project lessons (read at every round start, update+commit every round)

## Hard rules (do not break)

1. **Token hygiene**: the GitHub PAT lives ONLY in `.env` (`GITHUB_TOKEN=`).
   Never print it, never pass it via argv/URL; use `scripts/gh_api.py` or the
   git credential helper (`scripts/git-cred-token.sh` via `TOKEN=` env var).
2. **Devirtualization, not deobfuscation**: the user wants the VM payload
   stage artifacts (byte-exact loadstring sources the sample itself produces),
   NOT behavior traces and NOT beautified obfuscated input.
3. **Strict regex rules**: every shipped output passes
   `/home/z/my-project/scripts/output_rules.py` (placeholder tokens, comments,
   non-Luau residue, obfuscation/VM/harness residue, anti-parser tricks,
   anti-tamper signatures, structural integrity, encoding sanity).
4. **Manual check**: read every output before shipping; no "looks fine" from a
   script alone.
5. **3-3-3 rule**: batches of 3 samples; per sample 3 checks
   (syntax OK / boot ok=true / byte-exact chunk); commit after each batch.
6. **Environment**: background processes are killed. Foreground Bash window
   ~115s; single run may use up to 560s. Use `timeout` on every run.
7. **Push**: `git push origin master:main` (repo = pao93-commits/Charlie-Deobfuscation).
8. **Raw GitHub API returns a JSON envelope for this PAT** -- use the sparse
   clone at `/home/z/my-project/obf-samples-sparse/` instead.

## LOADSTRING_SRC marker protocol

`\1@LOADSTRING_SRC@\1<n>@<len>@\1<src>` -- source starts at `b2+2` after the
final `@` (one `\1` separator). An off-by-one (`b2+1`) once shipped corrupted
chunks; it was caught by `bin/luau-ast` (SYNTAX-OK check). Always re-verify
extracted chunk length equals the declared loadstring length.

## Anti-tamper / runner behavior

- **THE 20-SECOND RULE (user directive, permanent): if a sample has not decoded
  within 20 seconds, you are failing the anti-tamper. No sample needs a 100s
  decode window.** A >20s hang means the runner got tripped (env probing,
  call counters, timing checks). The response is to switch to a QUIETER runner
  (cleaner env, no debug hooks, entry invoked once, results forwarded) --
  never to raise the window to 100s and wait. Bounded call-counter probes are
  for evidence runs only, never attached during the decode itself.
- Fast decode == normal. Slow decode == the runner was detected (instrumented).
  Fix = quieter runner; treat anti-tamper loops as decoys, do not chase them.
- v14.9+ entry methods (`:C()`/`:l()`/`:F()`/`:s()`/`:Z()`/`:i()`) run the whole
  VM boot+deserialize and RETURN the program entry; the runner must forward
  results (`V149_RETURN_RESULTS=1`, `table.unpack(rvp, 2, rvp.n)`).
  The v14.8 runner bug: deferred-entry path ended `return nil`, discarding
  results.
- Entry-name tail shapes: `}):X();` and `}):X()(...);` (chain-call family).

## Version families seen so far

- **v14.7/v14.8**: gsub+base85 bootstrap decoder -> buffer.fromstring ->
  loadstring "Luraph" payload -> VM table with `:X()` entry -> `end)()(...)`.
  v14.8 decode phase can take ~700s (sandbox loop).
- **v14.9**: same family, decodes fast (<100s). 7/7 corpus done.
- **v15.0/v15.1**: setmetatable({std-lib table}, {i=..., B=..., x=[=[LPH...]=]})
  arith-coding / bit-packed VM (base85 arithmetic decoder in `i`).
- **v15.2**: same as v15.1 shape (`i=function(m,p,C)local B,n,o,q,...` with
  arithmetic range decoder; `L=[=[LPH+...]=]` payload) plus new-gen polymorphic
  "This file was protected" family (no version header): nested closure VM,
  `debug.info` caller checks, AES-ish `n`/`m` table deserializer, buffer-based
  bit reader, string-remap tables (e.g. `M={["'"]="RW+Oe",...}`).

## Toolchain

- `bin/luau --codegen` = executor; `bin/luau-ast` = syntax check;
  `bin/lua5.4` for 5.4-only pieces.
- `scripts/v148_make_runner.py` = generic runner/probe generator (S0-native
  env + stub layer + loadstring hook). Probe mode dumps every DecompressBuffer
  input; final mode replays captured parts.
- `scripts/output_rules.py` = strict regex gate (run on every output).
- `scripts/beautify.py` + `luaq_autorename.py` for readable output.

## Pipeline order for one sample (established)

1. make runner (probe) -> run <=110s -> find loadstring#N with len > 1000 and
   len != sample size (the deob'd VM payload);
2. extract via marker protocol byte-exact -> `bin/luau-ast` SYNTAX-OK;
3. rerun in final/forwarding mode -> `vm finished ok=true` (boot);
4. `output_rules.py` on extracted chunk + report;
5. manual read of head/tail + handlers; commit batch.

## Engine round (this session) -- new lessons

1. **Unified engine**: `scripts/luraph_engine.py` is the one entry point
   (single sample or `--batch dir --label L --json-out S --secs N --deadline D`).
   Idempotent: run outputs cached by content-hash tag; batch merges status JSON
   and skips already-verified samples; `--deadline` keeps batches inside the
   sandbox window. Output rules now live in repo `scripts/output_rules.py`.
2. **Runner bugs fixed this round**:
   - task.spawn/spawn ran INLINE -> infinite beacon preludes hung runs; now
     enqueued (SPAWNQ) and drained post-chunk with a wait-yield budget.
   - task.defer was mapped to `wait` -> deferred callbacks silently dropped.
   - stdout is block-buffered: a chunk dump printed at the end loses its last
     <4KB on timeout SIGKILL (byte-exact check failed). Fix: print a >=4KB
     filler + `\1@LOADSTRING_END@\1` right after the LOADSTRING_SRC dump.
   - v15.x library-shell samples `return setmetatable(...)` without calling
     their decode entry: shell-driller calls each function field with (self)
     and (self, payload) for embedded big LPH strings.
3. **luau-ast quirks**: prints JSON AST on success (never the literal
   "SYNTAX-OK"; success = rc==0 and stdout starts `{"root":`); REJECTS lone `;`
   empty statements; does NOT parse `goto`/`::label::` -- neutralize
   (length-preserving) for AST/location passes only, keep original text in
   deliverables.
4. **Sanitizer**: `scripts/sanitize_numerals.py` strips anti-parser underscore
   numerals AND comments (literal-aware, `mask_strings_only`). Whitespace-only
   transform, semantics preserved.
5. **Rules modes**: `--vm` downgrades VM-inherent constructs to warnings
   (getfenv/loadstring/handler tables/capture cells/LCG/native names/empty
   stubs/LIT_GARBAGE/LIT_PLACEHOLDER `<?>` in charset data/LIT_LPH bytecode
   blob data/heuristic BALANCE_* false positives). `--vm-source` additionally
   for direct-VM whole-source artifacts. Hard bans stay hard.
6. **Input-echo discard**: v15.x shells sometimes loadstring their own source
   back; near-identity chunks (len within 64B, 90% ratio on 20KB prefix) are
   NOT deob artifacts -- discard (the user rejects beautified-input echoes).
7. **Family map additions**: v14.0.2/v14.6.x = direct-VM (no second
   loadstring; artifact = sanitized+beautified sample source); v14.0.3/v14.1
   small samples decode in <1s (ASCII-banner payloads ~2.9KB); v14.4.x uses
   goto/::label::; Centurion v6.2 (Zain root) is NOT Luraph -- out of scope.
8. **py dependency**: zstandard required for the DECOMP family (installed).
9. Round result: 322/322 samples verified corpus-wide (see work/engine/INVENTORY.md).

## Output quality bar (user directive round, applies to EVERY artifact)

10. **No toolchain error() calls in outputs.** An `error(...)` in a `.devirt`
    output must be the original program's own logic, never a devirtualizer
    bail-out, never a placeholder. The devirt-error scan flags these.
11. **Zero comment lines in outputs.** Evidence, provenance and limitation
    notes move to a sibling `<stem>.report.txt` (or the round STATUS), never
    into the `.luau`. The no-comment scan (literal-aware) enforces this.
12. **No over-spread.** Single-use temporaries fold back into their use site
    (`local a=6; local b=7; local c=a+b; print(c)` -> `print(13)`): constant
    folding, copy propagation, single-use local inlining. The over-spread
    scan flags unfolded chains (incl. `local x = nil` decls never assigned
    before a single use).
13. **Everything renameable.** Systematic renaming must be safe: no
    string-keyed dynamic access of a name that is also a local, no reserved
    collisions. The renameability scan enforces this.
14. **CFF inverted.** A lifted output must not keep a `while true do
    local op/pc = ... if op == K then ... end end` dispatcher; recover the
    structured form. The CFF scan flags remaining dispatch loops.
15. Every output still passes `bin/luau-ast` (rc==0) before commit.
16. **Autonomous fixing**: when a scan fails, fix the artifact (or the engine)
    immediately and keep going; do not stop to ask the user.

## Nested-VM devirtualization engine (2026-11-30 round)

17. **luau-ast rc==0 is NOT a syntax proof.** Luau's parser RECOVERS from
    errors and luau-ast still emits JSON with rc==0 and empty stderr (a
    shipped artifact once contained mid-token corruption that every AST
    check passed).  The strict check is `scripts/syncheck.py` (loadstring
    compile, no execution).  Run it on every shipped output.
18. **Nested-VM capture recipe (familyA chunks with NESTED_VM entries):**
    the program lives inside a 39+-opcode instruction-array interpreter.
    Engine = scripts/build_nested_capture.py (string-patches the nested VM's
    decode sites with recorders, quiet stub env, VM data buffer replayed from
    the captured hex) + scripts/parse_dispatch_tree.py (if-expression-aware
    dispatch-tree parser; Luau if-EXPRESSIONS have no `end` and break naive
    keyword balancing).  Capture: decode quads (DQ), executed fetch quads
    (DF), permissive globals (unknown globals -> callable/indexable shim so
    the program keeps running; Instance stubs return the shim too).
    20s rule holds: boot+capture completes in seconds.
19. **Helper identity table (v152 nested VM, from the outer table slots):**
    r=bit32.bxor, X=bit32.band, D=bit32.rshift, S=bit32.lshift, U=buffer.readu8,
    B=buffer.readu32, w=buffer.writeu8, l=buffer.writeu32, K=table.pack,
    n=unpack, Y=table.move, I=select, V=next, m=coroutine.wrap,
    v=table.create, c=bit32.bnot.  The instruction decode is therefore FULLY
    STATIC: u/o/x/_ fields = 7-bit bxor fields of the evolving stream word
    (op 28/68 single/bulk decode; `u[f]=bxor(u[f], band(rshift(M,21),127))`
    shape).  Dispatch map: work/zain20m/runs/v152_1da2_dispatch_map.json.
20. **Self-modifying stream:** the same slot decodes to DIFFERENT
    instructions over time (stream state evolves); the executed fetch quad
    (J, u, o, x, _) at fetch time is the only ground truth.  Lift the
    EXECUTED trace, not a static slot map.
21. **Luau CLI pitfalls (capture runner):** global env metatable hooks
    recurse unless every stdlib used inside the hook is an UPVALUE captured
    BEFORE setmetatable (type, tostring, rawset, getmetatable); `;;` is
    ILLEGAL in Luau (empty statements); buffers are 0-indexed; io library is
    absent (embed file contents in the script, long-bracket with a computed
    level).

## Nested-VM decode model CRACKED (2026-12-01 round, all trace-verified)

22. **The nested payload VM's full decode model** (v152_1da2 pilot; engine =
    scripts/nestedvm_{dump,sim,emit,ship}.py):
    - bulk (op 68/18/72): seed M = bxor(x[J], band(bxor(T, band(rshift(T,29),
      7)), 0x1FFFFFFF)); per slot M = band(bxor(M, lshift(M,13)), 0x1FFFFFFF);
      M = bxor(M, rshift(M,13)); M = band(bxor(M, lshift(M,14)), 0x1FFFFFFF);
      then u ^= (M>>21)&127, o ^= M&127, x ^= (M>>7)&127, _ ^= (M>>14)&127.
      REPLAYED 8799/8799 EXACT against recorded events.
    - lazy (op 28/65): per-slot decode with the T-derived key; body 28 =
      f = bxor(T, band(rshift(T,14),262143), band(rshift(T,28),15)).
    - string decoders (op 6/9/25) mutate N[6] (string descriptor table),
      NOT the instruction arrays -- proved by a 0/91-mismatch full-trace
      replay. Do not "fix" phantom toggles.
23. **ops >= 76 = ONE Q-load class (range dispatch).** The dispatch tree is
    a binary RANGE search: every u >= 76 executes `t[_[J]]=Q[x[J]]`. The
    "garbage" high op values (999618, 8819, ...) in a decoded array are
    LEGITIMATE instructions -- never filter them as noise.
24. **ops 53/67 = +1 trampoline jumps** (J = o[J]+1; J = t[_[J]]+1),
    trace-verified 5/5; op-27 (`break`) = the CALL-RETURN mechanism, not a
    jump. The dispatch-map parser lost the +1s and merged 19/67.
25. **Cumulative dumps: dedupe keeps the FIRST occurrence** of a record
    (proto entry state), not the last -- later dumps re-print accumulated
    buffers; the last occurrence of a proto record can carry post-execution
    array state.
26. **Ad-hoc analysis scripts are the #1 source of false failures**: three
    "replay mismatches" were self-inflicted (post-values passed as pre,
    wrong event indexing, mental-XOR errors). When a verified model
    "fails", rewrite the check clean before touching the model.
27. **Two-layer architecture (familyA v15.x)**: the OUTER k-state machine
    (while E do if k<=14) = the program VM: it decodes the VM data buffer
    varint-style via the nf handler (k 7..10) and executes via af (the
    wide op classes like 198/585 sub-dispatch on E). The NESTED VM
    (entry [12]) = a decryption subroutine the outer VM calls mid-boot
    (91 fetches, returns via op-27); most of its instruction array =
    decoy padding. The outer program stream = ~16267 instructions in one
    bounded run; capture = the 8 handler call sites instrumented.
28. **Capture runner**: CAPTURE-DONE abort right after the fetch cap gives
    second-scale runs (the post-decode junk storm is unrunnable and
    useless for static lifts); __LASTN global + chain-end dump gets the
    final VM buffer; record call args + handler returns for the outer VM.
>>>>>>> origin/main

---

# LESSONS from the parallel track (merged)

# LESSONS.md -- project lessons (read at every round start, update+commit every round)

## Hard rules (do not break)

1. **Token hygiene**: the GitHub PAT lives ONLY in `.env` (`GITHUB_TOKEN=`).
   Never print it, never pass it via argv/URL; use `scripts/gh_api.py` or the
   git credential helper (`scripts/git-cred-token.sh` via `TOKEN=` env var).
2. **Devirtualization, not deobfuscation**: the user wants the VM payload
   stage artifacts (byte-exact loadstring sources the sample itself produces),
   NOT behavior traces and NOT beautified obfuscated input.
3. **Strict regex rules**: every shipped output passes
   `/home/z/my-project/scripts/output_rules.py` (placeholder tokens, comments,
   non-Luau residue, obfuscation/VM/harness residue, anti-parser tricks,
   anti-tamper signatures, structural integrity, encoding sanity).
4. **Manual check**: read every output before shipping; no "looks fine" from a
   script alone.
5. **3-3-3 rule**: batches of 3 samples; per sample 3 checks
   (syntax OK / boot ok=true / byte-exact chunk); commit after each batch.
6. **Environment**: background processes are killed. Foreground Bash window
   ~115s; single run may use up to 560s. Use `timeout` on every run.
7. **Push**: `git push origin master:main` (repo = pao93-commits/Charlie-Deobfuscation).
8. **Raw GitHub API returns a JSON envelope for this PAT** -- use the sparse
   clone at `/home/z/my-project/obf-samples-sparse/` instead.

## LOADSTRING_SRC marker protocol

`\1@LOADSTRING_SRC@\1<n>@<len>@\1<src>` -- source starts at `b2+2` after the
final `@` (one `\1` separator). An off-by-one (`b2+1`) once shipped corrupted
chunks; it was caught by `bin/luau-ast` (SYNTAX-OK check). Always re-verify
extracted chunk length equals the declared loadstring length.

## Anti-tamper / runner behavior

- **THE 20-SECOND RULE (user directive, permanent): if a sample has not decoded
  within 20 seconds, you are failing the anti-tamper. No sample needs a 100s
  decode window.** A >20s hang means the runner got tripped (env probing,
  call counters, timing checks). The response is to switch to a QUIETER runner
  (cleaner env, no debug hooks, entry invoked once, results forwarded) --
  never to raise the window to 100s and wait. Bounded call-counter probes are
  for evidence runs only, never attached during the decode itself.
- Fast decode == normal. Slow decode == the runner was detected (instrumented).
  Fix = quieter runner; treat anti-tamper loops as decoys, do not chase them.
- v14.9+ entry methods (`:C()`/`:l()`/`:F()`/`:s()`/`:Z()`/`:i()`) run the whole
  VM boot+deserialize and RETURN the program entry; the runner must forward
  results (`V149_RETURN_RESULTS=1`, `table.unpack(rvp, 2, rvp.n)`).
  The v14.8 runner bug: deferred-entry path ended `return nil`, discarding
  results.
- Entry-name tail shapes: `}):X();` and `}):X()(...);` (chain-call family).

## Version families seen so far

- **v14.7/v14.8**: gsub+base85 bootstrap decoder -> buffer.fromstring ->
  loadstring "Luraph" payload -> VM table with `:X()` entry -> `end)()(...)`.
  v14.8 decode phase can take ~700s (sandbox loop).
- **v14.9**: same family, decodes fast (<100s). 7/7 corpus done.
- **v15.0/v15.1**: setmetatable({std-lib table}, {i=..., B=..., x=[=[LPH...]=]})
  arith-coding / bit-packed VM (base85 arithmetic decoder in `i`).
- **v15.2**: same as v15.1 shape (`i=function(m,p,C)local B,n,o,q,...` with
  arithmetic range decoder; `L=[=[LPH+...]=]` payload) plus new-gen polymorphic
  "This file was protected" family (no version header): nested closure VM,
  `debug.info` caller checks, AES-ish `n`/`m` table deserializer, buffer-based
  bit reader, string-remap tables (e.g. `M={["'"]="RW+Oe",...}`).

## Toolchain

- `bin/luau --codegen` = executor; `bin/luau-ast` = syntax check;
  `bin/lua5.4` for 5.4-only pieces.
- `scripts/v148_make_runner.py` = generic runner/probe generator (S0-native
  env + stub layer + loadstring hook). Probe mode dumps every DecompressBuffer
  input; final mode replays captured parts.
- `scripts/output_rules.py` = strict regex gate (run on every output).
- `scripts/beautify.py` + `luaq_autorename.py` for readable output.

## Pipeline order for one sample (established)

1. make runner (probe) -> run <=110s -> find loadstring#N with len > 1000 and
   len != sample size (the deob'd VM payload);
2. extract via marker protocol byte-exact -> `bin/luau-ast` SYNTAX-OK;
3. rerun in final/forwarding mode -> `vm finished ok=true` (boot);
4. `output_rules.py` on extracted chunk + report;
5. manual read of head/tail + handlers; commit batch.

## Engine round (this session) -- new lessons

1. **Unified engine**: `scripts/luraph_engine.py` is the one entry point
   (single sample or `--batch dir --label L --json-out S --secs N --deadline D`).
   Idempotent: run outputs cached by content-hash tag; batch merges status JSON
   and skips already-verified samples; `--deadline` keeps batches inside the
   sandbox window. Output rules now live in repo `scripts/output_rules.py`.
2. **Runner bugs fixed this round**:
   - task.spawn/spawn ran INLINE -> infinite beacon preludes hung runs; now
     enqueued (SPAWNQ) and drained post-chunk with a wait-yield budget.
   - task.defer was mapped to `wait` -> deferred callbacks silently dropped.
   - stdout is block-buffered: a chunk dump printed at the end loses its last
     <4KB on timeout SIGKILL (byte-exact check failed). Fix: print a >=4KB
     filler + `\1@LOADSTRING_END@\1` right after the LOADSTRING_SRC dump.
   - v15.x library-shell samples `return setmetatable(...)` without calling
     their decode entry: shell-driller calls each function field with (self)
     and (self, payload) for embedded big LPH strings.
3. **luau-ast quirks**: prints JSON AST on success (never the literal
   "SYNTAX-OK"; success = rc==0 and stdout starts `{"root":`); REJECTS lone `;`
   empty statements; does NOT parse `goto`/`::label::` -- neutralize
   (length-preserving) for AST/location passes only, keep original text in
   deliverables.
4. **Sanitizer**: `scripts/sanitize_numerals.py` strips anti-parser underscore
   numerals AND comments (literal-aware, `mask_strings_only`). Whitespace-only
   transform, semantics preserved.
5. **Rules modes**: `--vm` downgrades VM-inherent constructs to warnings
   (getfenv/loadstring/handler tables/capture cells/LCG/native names/empty
   stubs/LIT_GARBAGE/LIT_PLACEHOLDER `<?>` in charset data/LIT_LPH bytecode
   blob data/heuristic BALANCE_* false positives). `--vm-source` additionally
   for direct-VM whole-source artifacts. Hard bans stay hard.
6. **Input-echo discard**: v15.x shells sometimes loadstring their own source
   back; near-identity chunks (len within 64B, 90% ratio on 20KB prefix) are
   NOT deob artifacts -- discard (the user rejects beautified-input echoes).
7. **Family map additions**: v14.0.2/v14.6.x = direct-VM (no second
   loadstring; artifact = sanitized+beautified sample source); v14.0.3/v14.1
   small samples decode in <1s (ASCII-banner payloads ~2.9KB); v14.4.x uses
   goto/::label::; Centurion v6.2 (Zain root) is NOT Luraph -- out of scope.
8. **py dependency**: zstandard required for the DECOMP family (installed).
9. Round result: 322/322 samples verified corpus-wide (see work/engine/INVENTORY.md).

## Output quality bar (user directive round, applies to EVERY artifact)

10. **No toolchain error() calls in outputs.** An `error(...)` in a `.devirt`
    output must be the original program's own logic, never a devirtualizer
    bail-out, never a placeholder. The devirt-error scan flags these.
11. **Zero comment lines in outputs.** Evidence, provenance and limitation
    notes move to a sibling `<stem>.report.txt` (or the round STATUS), never
    into the `.luau`. The no-comment scan (literal-aware) enforces this.
12. **No over-spread.** Single-use temporaries fold back into their use site
    (`local a=6; local b=7; local c=a+b; print(c)` -> `print(13)`): constant
    folding, copy propagation, single-use local inlining. The over-spread
    scan flags unfolded chains (incl. `local x = nil` decls never assigned
    before a single use).
13. **Everything renameable.** Systematic renaming must be safe: no
    string-keyed dynamic access of a name that is also a local, no reserved
    collisions. The renameability scan enforces this.
14. **CFF inverted.** A lifted output must not keep a `while true do
    local op/pc = ... if op == K then ... end end` dispatcher; recover the
    structured form. The CFF scan flags remaining dispatch loops.
15. Every output still passes `bin/luau-ast` (rc==0) before commit.
16. **Autonomous fixing**: when a scan fails, fix the artifact (or the engine)
    immediately and keep going; do not stop to ask the user.

## Nested-VM devirtualization engine (2026-11-30 round)

17. **luau-ast rc==0 is NOT a syntax proof.** Luau's parser RECOVERS from
    errors and luau-ast still emits JSON with rc==0 and empty stderr (a
    shipped artifact once contained mid-token corruption that every AST
    check passed).  The strict check is `scripts/syncheck.py` (loadstring
    compile, no execution).  Run it on every shipped output.
18. **Nested-VM capture recipe (familyA chunks with NESTED_VM entries):**
    the program lives inside a 39+-opcode instruction-array interpreter.
    Engine = scripts/build_nested_capture.py (string-patches the nested VM's
    decode sites with recorders, quiet stub env, VM data buffer replayed from
    the captured hex) + scripts/parse_dispatch_tree.py (if-expression-aware
    dispatch-tree parser; Luau if-EXPRESSIONS have no `end` and break naive
    keyword balancing).  Capture: decode quads (DQ), executed fetch quads
    (DF), permissive globals (unknown globals -> callable/indexable shim so
    the program keeps running; Instance stubs return the shim too).
    20s rule holds: boot+capture completes in seconds.
19. **Helper identity table (v152 nested VM, from the outer table slots):**
    r=bit32.bxor, X=bit32.band, D=bit32.rshift, S=bit32.lshift, U=buffer.readu8,
    B=buffer.readu32, w=buffer.writeu8, l=buffer.writeu32, K=table.pack,
    n=unpack, Y=table.move, I=select, V=next, m=coroutine.wrap,
    v=table.create, c=bit32.bnot.  The instruction decode is therefore FULLY
    STATIC: u/o/x/_ fields = 7-bit bxor fields of the evolving stream word
    (op 28/68 single/bulk decode; `u[f]=bxor(u[f], band(rshift(M,21),127))`
    shape).  Dispatch map: work/zain20m/runs/v152_1da2_dispatch_map.json.
20. **Self-modifying stream:** the same slot decodes to DIFFERENT
    instructions over time (stream state evolves); the executed fetch quad
    (J, u, o, x, _) at fetch time is the only ground truth.  Lift the
    EXECUTED trace, not a static slot map.
21. **Luau CLI pitfalls (capture runner):** global env metatable hooks
    recurse unless every stdlib used inside the hook is an UPVALUE captured
    BEFORE setmetatable (type, tostring, rawset, getmetatable); `;;` is
    ILLEGAL in Luau (empty statements); buffers are 0-indexed; io library is
    absent (embed file contents in the script, long-bracket with a computed
    level).

## Nested-VM decode model CRACKED (2026-12-01 round, all trace-verified)

22. **The nested payload VM's full decode model** (v152_1da2 pilot; engine =
    scripts/nestedvm_{dump,sim,emit,ship}.py):
    - bulk (op 68/18/72): seed M = bxor(x[J], band(bxor(T, band(rshift(T,29),
      7)), 0x1FFFFFFF)); per slot M = band(bxor(M, lshift(M,13)), 0x1FFFFFFF);
      M = bxor(M, rshift(M,13)); M = band(bxor(M, lshift(M,14)), 0x1FFFFFFF);
      then u ^= (M>>21)&127, o ^= M&127, x ^= (M>>7)&127, _ ^= (M>>14)&127.
      REPLAYED 8799/8799 EXACT against recorded events.
    - lazy (op 28/65): per-slot decode with the T-derived key; body 28 =
      f = bxor(T, band(rshift(T,14),262143), band(rshift(T,28),15)).
    - string decoders (op 6/9/25) mutate N[6] (string descriptor table),
      NOT the instruction arrays -- proved by a 0/91-mismatch full-trace
      replay. Do not "fix" phantom toggles.
23. **ops >= 76 = ONE Q-load class (range dispatch).** The dispatch tree is
    a binary RANGE search: every u >= 76 executes `t[_[J]]=Q[x[J]]`. The
    "garbage" high op values (999618, 8819, ...) in a decoded array are
    LEGITIMATE instructions -- never filter them as noise.
24. **ops 53/67 = +1 trampoline jumps** (J = o[J]+1; J = t[_[J]]+1),
    trace-verified 5/5; op-27 (`break`) = the CALL-RETURN mechanism, not a
    jump. The dispatch-map parser lost the +1s and merged 19/67.
25. **Cumulative dumps: dedupe keeps the FIRST occurrence** of a record
    (proto entry state), not the last -- later dumps re-print accumulated
    buffers; the last occurrence of a proto record can carry post-execution
    array state.
26. **Ad-hoc analysis scripts are the #1 source of false failures**: three
    "replay mismatches" were self-inflicted (post-values passed as pre,
    wrong event indexing, mental-XOR errors). When a verified model
    "fails", rewrite the check clean before touching the model.
27. **Two-layer architecture (familyA v15.x)**: the OUTER k-state machine
    (while E do if k<=14) = the program VM: it decodes the VM data buffer
    varint-style via the nf handler (k 7..10) and executes via af (the
    wide op classes like 198/585 sub-dispatch on E). The NESTED VM
    (entry [12]) = a decryption subroutine the outer VM calls mid-boot
    (91 fetches, returns via op-27); most of its instruction array =
    decoy padding. The outer program stream = ~16267 instructions in one
    bounded run; capture = the 8 handler call sites instrumented.
28. **Capture runner**: CAPTURE-DONE abort right after the fetch cap gives
    second-scale runs (the post-decode junk storm is unrunnable and
    useless for static lifts); __LASTN global + chain-end dump gets the
    final VM buffer; record call args + handler returns for the outer VM.

## 7. Line-oriented folding is unsafe on foreign lifts (added this session)

Naive single-use inlining destroys forward-declared locals
(`local fn21 = nil` ... `fn21 = function() ... end` ... `fn21()`) and any
temp whose def/use lines sit inside multi-line statements. It broke
917b1ddbe4c97928.devirt.luau syntax on the first try (caught by the gate's
luau-ast scan; reverted). Folding must run either (a) on self-generated
struct-rendered outputs whose statement shapes are known, or (b) AST-based,
inside the lift itself. The devirt_gate findings on the parallel track's
lift outputs stay flagged until their compaction stage does it properly.
