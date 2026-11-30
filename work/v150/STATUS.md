# v15.0 devirtualization lane -- STATUS

## What exists now

### Tooling (committed)
- `scripts/lua_subset.py` -- recursive-descent Luau-subset parser (lexer,
  statements, expressions). Reusable for any machine-generated Luau.
- `scripts/v15_beauty_parse.py` -- mechanical per-(mode,op) handler-body
  extraction from a beautified v15 machine-table VM source. Walks the mode
  trees with an explicit op-SET constraint evaluator; chain-prefix
  accumulation makes each elseif see only the ops earlier branches did not
  take; else-fallthrough artifacts are gated (implicit leaves recorded only
  when the complement is <= 2; silent fallthroughs recorded as no-ops).
- `scripts/v15_devirt.py` -- Stage A: static full-program walk. Inputs:
  decrypted stream arrays (j/M/V/C), the op table, and the pump log
  (fetch-time overrides + executed edges). Key fixes embedded:
  * running-mode propagation through switch ops (h-reads: M for 43/15,
    j for 40/86)
  * op-range boundary filter (dispatch reads vs storm operand reads)
  * executed edges as ground truth (multi-map; dynamic jumps get all traced
    targets)
  * COND vs DYNJUMP classification (IfElse -> COND)
- `scripts/v15_struct.py` -- Stage B: CFF inversion + structured render.
  Dispatcher state writes dropped, state machine spliced linearly in
  executed order, decrypt arms + junk traps + storm iterations removed,
  upvalue-close boilerplate collapsed to `__uvc(_)`, bare returns wrapped
  `do return end`, helper preamble (bit32 ops + d0/H0/Q/__uvc + D).
- `scripts/devirt_gate.py` -- the all-scans commit gate (syntax, zero
  comments, placeholders, over-spread, CFF, renameability).

### Output (committed, gate-PASS)
- `samples/v15_0/output/5ae248d6527b5c01.devirt.luau` -- 115 lines,
  SYNTAX-OK via bin/luau-ast, zero comments, zero state-machine residue.
  5ae = the ONLY 4-mode machine-table sample in the corpus (verified by
  scanning every v15_0/zain20m file for `if h==43/15/40/86` + `local o=j[e]`).

## Corpus arch map (measured, not guessed)

| group | files | arch | lane |
| --- | --- | --- | --- |
| 4-mode machine-table | 5ae248d6527b5c01 | h==43/15/40/86, o=j[e]/V[e] | THIS lane (done end-to-end) |
| outer-VM (8 handlers) | most v15_0/v151/v152/zain20m samples + upload 05428ed6 | G-state machine, handlers m/Q/nf/Zf/Gf/Hf/Wf/af | parallel track (outer-VM lift, in progress) |
| closure VM | 9eccab05cff67267 | self-contained byte VM (base-85 I4 decoder + header check) | THIS lane (stage 1 done, stage 2 = boot decode) |

## 9eccab05 stage-1 result (this session)

The base-85 decoder is fully static and implemented:
  body = sub(enc, 6)  (r=5, 1-based sub keeps from 5... verified: sub(M,5))
  body = gsub(body, "z", "!!!!!")
  for each 5-char group: l = (n-33) + (G-33)*85 + (k-33)*7225 +
                          (M-33)*614125 + (r-33)*52200625  (bytes 1..5)
  output += pack("<I4", l)
Decoded size: 34200 bytes (from 42756 encoded). The blob is STILL
runtime-encrypted (high entropy). Stage 2 = quiet-runner boot + decode
capture (20-second rule applies), then the VM's own opcode layer.

## Next stages (priority order)

1. 9eccab05 stage 2: quiet-runner boot, capture the decrypted bytecode
   (<20s), then decode the closure-VM opcode set and lift.
2. Folding/compaction pass (copy-prop + const-fold + single-use inline)
   for all future devirt outputs; port the luaq_compact ruleset.
3. Semantic register renaming pass (usage-based names; rN stays fallback).
4. Outer-VM arch: coordinate with the parallel track's outer-VM lift;
   the 8-handler transcription is their active work (f32d6c3, 5d267c7).
5. v14.7/v14.8/v14.9 deob chunks: audit scans (all 10 PASS the gate
   already), deeper devirt where the VM tier allows.

## Rules in force (see LESSONS.md)

- 20-second anti-tamper hard limit; never widen decode windows.
- devirt != behaviour trace; structured source only.
- every commit carries its .devirt/.deobf files.
- every tested+approved change commits immediately.

## Audit snapshot (this session's final gate run)

`devirt_gate.py samples/v15_0/output samples/v14_8/output samples/v14_9/output`:
23 PASS / 7 overspread ERRORs / 1 renameability warn across 37 output files.

The 7 overspread findings are in the parallel track's semantic-lift devirt
outputs (289c2cb8, 4945198c, 917b1ddb, f44daa11): single-use split
arithmetic temps (widthUnits/heightUnits = x / nN) and nil/string copy
temps (exitTo = nil, str2 = STR). They are flagged for that lift's
compaction stage -- a line-oriented fold on those files is UNSAFE (see the
new LESSONS entry): forward-declared locals (`local fn21 = nil` later
`fn21 = function`) get destroyed by naive single-use inlining.

## Folding tool

`scripts/devirt_fold.py`: conservative iterative folding to fixed point
(`local a=6;b=7;c=a+b;print(c)` -> `print(13)`), per-def segment analysis
for same-name sibling-scope temps, dependency-ordered value resolution,
const binary folding. SAFE on self-generated (struct-rendered) outputs;
unsafe on foreign lifts (reverted after it broke 917b syntax) -- the AST
renderer must own folding for those.
