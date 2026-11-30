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
