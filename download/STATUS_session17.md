# Session 17 status — terrorlua corpus round (2026-11-22)

## Corpus scope (per user directive: terrorlua/obfuscator-samples Luraph/v15.1 + v15.2)

All 13 terrorlua samples downloaded and identity-verified by sha256 against
the raw GitHub sources (provenance guaranteed):

- v15.1 (7): 2153b779fa7a87f2, 390ea6acb88b8f9f, 5e5dcf27e9390a08,
  6a35e90516a17661 (1.6 MB), 99ba879f8b2ec51c (1.5 MB), cf96f658de290478,
  e20f3887d419069f
- v15.2 (6): 5569e537fd1553ef (=v152_1, CRLF-normalized), ec572d807889632c
  (=v152_2), bde0c0e312f47bbc (=v152_3), 776fcb7df2cee0f9 (=v152_4),
  af47cc614d349e10 (=v152_5), aba1f1ef5b0cf302 (=v152_6)

## Delivered (unchanged this round)

v15.1 x4 (2153b/390ea/cf96/e20f) — full verified decomps (session 7; paths
`download/decomp_v151_*.luau`). v152_3's earlier delivery remains quarantined
as probe-only stubs (not full source) pending a real full deob.

## Per-sample wall map (this round's exhaustive probes)

- v151_2153b: level-1 loader completes in BARE bin/luau (0.5 s); chunk
  captured (97174 B) -> results/decomp_v151_2153b/chunk_1.luau.
- v151_390ea / cf96 / e20f: loaders need datatype constants (Rect/Color3)
  then task.cancel; capture matrix: bare fails ('new'), datatypes fails
  ('cancel'), datatypes_min spins (per-build anti-tamper). Session-7
  deliveries came from the harness dumpAll path (their level-1 machines pass
  under the envlog canonical env).
- v151_6a35e9 (1.6 MB): level-1 loader CRASHES AFTER calling loadstring —
  chunk CAPTURED (249705 B, 16 VM closures found, AST ok). Sandbox DV1 run
  captures NO protos (stmts=0 — the level-2 chunk's own anti-tamper spins in
  the envlog env; dumpAll never fires). AST-only lift unreliable -> wall.
- v151_99ba87: same as 5e5dcf (needs datatypes + task, then spins). Wall.
- v151_5e5dcf: machine fully traced. NO env reads at all — the loader is a
  closed deterministic VM (state table, 179 entries). Packer cracked
  statically:
  * blob literal f9 (248710 B, "LPH/" header) located; gsub expansion
    reproduced EXACTLY (pattern e9="[ -(~]", mapping A9 10 entries x 5-char
    tokens; 31 replacements -> 248830 B = trace buffer size, byte-perfect).
  * stride-5 -> stride-4 in-place compaction CRACKED and verified against
    11 trace ground-truth words:
    word40 = (B4-41) + (B3-41)*85 + (B0-41)*85^2 + (B1-41)*85^3 + (B2-41)*85^4
    (read u32 LE at 5i + u8 at 5i+4; write u32 at 4i).
  * machine proceeds: compacted 194355 B buffer -> decoded payload blob
    66755 B (DUMPED from the machine) + ~70 decoded strings (dumped; real
    payload constants: islclosure/iscclosure/currentline/source/isvararg/
    spawn/defer/cancel/wait/Vector2/CFrame/Path2DControlPoint...).
  * remaining: the post-blob chunk-source construction spins (per-build
    anti-tamper retry). Resume: static reconstruction of the chunk text from
    the dumped blob + strings.
- v152_1: STATIC STAGE-1 DECODE COMPLETE AND VALIDATED. The session-13
  transcription (scripts/static_decode_v152_1.py, paths repaired) runs the
  Ms machine 1:1 to the Us handoff: U len 181285 B (exact), V[7] ~700-entry
  const table, stage-2 entry (I=438, U=142210, l=6, w=2056, p=144266).
  Stage-2 stream = stage1_inplace.bin[2056:144266] (142210 B) extracted.
  d033's range coder does NOT transfer (all-zero output — per-build model).
  Resume: transcribe the Us machine's arith states (E/K/jP/GP/FP/SP/ZP/HP/CP
  + rP/MP/nP) from results/states_v152_1/ (242 state files, already
  extracted) with d033_arith.c as the structural template.
- v152_2 / v152_5 / v152_6: same packer family, per-build constants; session
  14 proved their payloads BEHAVIOR-IDENTICAL to v152_3's (INST_NEW
  Folder/ScreenGui/Frame/Path2D + Parent writes across 4 independent
  bootstrap machines). One full static decode (v152_1) generalizes.
- v152_4: documented wall (session 16) — readu8(nil) per-build anti-tamper
  persists under the exact gate env.

## Tooling added this round

- devirt_decomp.js: env-mode matrix (bare/datatypes/datatypes_min/gate),
  120 s capture timeout, hard-terminate after capture, chunk_<i>.luau saved.
- run_decomp.js: same env-mode matrix.
- roblox_env.luau: +Rect/+Color3 (v15.1 deserializers construct them at load
  time); roblox_env_min.luau (bare-minimum datatype+task prelude);
  roblox_env_extras.luau (gate env mirror, faithful Roblox task model:
  create+resume-once, yieldable wait, close on cancel).
- vm_trace_payload.js: ph1 progress markers, sampled call-args logging,
  --wstart/--wlen windowed full-arg dumps, buffer registry + --dumpat hex
  dumps, dedicated writeu32 position tracker, proxy-env global read/call
  logging.
- lph_state_extract.py: per-slot state-body extraction via luau-ast
  locations (used for all 5e5dcf state reads).
- devirt_resume.js: resumable per-closure lift with checkpointing (for
  short-lived driver sessions).

## Push cadence

master -> main fast-forward pushes after each work block (4286301, and this
commit). Branch = main only, per user instruction.
