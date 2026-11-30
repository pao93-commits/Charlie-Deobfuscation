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
