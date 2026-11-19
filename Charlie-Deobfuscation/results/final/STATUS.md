# Session 7 status — corpus deobfuscation state (2026-11-19)

## Delivered (6/15): full, verified deobfuscation

| Sample | Output | Verification |
|---|---|---|
| v15.0 son | `results/final/decomp_v150_son.luau` | compile ok, 0 comments, 0 placeholders, runs (SCRIPT_KEY path) |
| v15.1 2153b | `results/final/decomp_v151_2153b779fa7a87f2.luau` | compile ok, runs, prints `--`, assert passes |
| v15.1 390ea | `results/final/decomp_v151_390ea6acb88b8f9f.luau` | compile ok, runs, prints `blah blah` |
| v15.1 cf96 | `results/final/decomp_v151_cf96f658de290478.luau` | compile ok, runs, prints `CHECKSUM: 0` |
| v15.1 e20f | `results/final/decomp_v151_e20f3887d419069f.luau` | compile ok, runs, prints `CHECKSUM: 1` |
| v15.2 #3 | `results/final/decomp_v152_3.luau` | compile ok; recovered from native VM trace: 4 instances (Folder/ScreenGui/Frame/Path2D) + 2 Parent writes, behavior-matched |

All six outputs are synced into `results/out_sample_*.luau` (the files the
session reads). Verification tool: `scripts/verify_final.py` (compile +
comment scan + placeholder scan + stubbed-env run).

## VM-level analysis built this session (new toolchain)

- `scripts/vm_trace.js` — instruments a captured VM chunk: wraps all state
  dispatchers + builtin slots, logs every state call, rebuilds decoded
  buffers, captures table writes via watched table.create, runs the payload
  closure with an identity-tracked proxy env.
- `scripts/rebuild_blob.py` / `blob_reads.py` / `blob_parse_map.py` — offline
  reconstruction of the decoded code blob from the trace.
- `scripts/extract_tables.py` — pulls the parsed program tables.
- `scripts/native_run2.js` — native VM-chunk execution with identity-tracked
  auto-proxies (per-property read/write/call logging).
- `scripts/capture_matrix.js` / `arg_probe.js` / `diag_load.js` — per-sample
  capture attempts across env strategies; missing-global diagnosis.

## Format knowledge gained (v15.1 chunk VM, 2153b)

1. Payload loader (level-1 VM) produces chunk source + bytecode buffer.
2. Chunk `ly(buf)`: u32 XOR decode (fixed key + rotating key table, 16170
   words) → 64683-byte blob → varint value streams.
3. Varint encoding: single byte < 128 = value; byte >= 128 starts a 4-byte
   record: `(b1-128) + (b2-128)*128 + (b3%128)*16384 + (b3-b3%128)*2097152 +
   (b4-128)*2097152` (verified: bytes 217,213,154,74 -> 55749337).
4. Four parallel value streams (t1979=13186, t1982=13189, t1985=13187,
   t1990=13185 values) + t6 (1096 u32 keys/words).
5. String constants: RC4 (S-box swap machine in chunk slot [104]) — decrypted
   strings were captured live from the trace (banner, env probes "task",
   "islclosure", "getinfo" fields, etc.).
6. The chunk framework probes the environment (executor functions, debug
   library, typeof checks) before running the script; mismatches fall into an
   infinite bit32 junk loop (anti-tamper). The loop blocks chunk-level
   dynamic execution for most builds.

## Remaining (9/15): blocked by per-build anti-tamper

v147, v148, v149, v150_dispatch, v152_1, v152_2, v152_4, v152_5, v152_6.

For each of these, every environment strategy tried (bare / datatypes /
datatypes+roblox / executor stubs / realistic closure stubs / vararg buffers
0B-64KB) either errors early (payload truncates its own error messages) or
enters the tamper loop before `loadstring` is reached, so no VM chunk can be
captured for them yet. The v15.2 loader additionally probes vararg buffers
with content checks (zeros rejected).

Path forward (well-defined):
1. Per-build env-probe satisfaction: instrument the loader (level-1 VM) the
   same way vm_trace instruments chunks, find the exact probe inputs, supply
   them. Unblocks capture.
2. Then static stream decode per version (the v15.1 varint + RC4 knowledge
   transfers structurally), or trace-based reconstruction once the script
   body executes natively.

## Commits

All tooling, artifacts, and outputs are committed to
`pao93-commits/Charlie-Deobfuscation` (branches master=luraph-deob,
main=results+tooling). Token stays in `luraph-deob/.env` (gitignored,
verified absent from git history).
