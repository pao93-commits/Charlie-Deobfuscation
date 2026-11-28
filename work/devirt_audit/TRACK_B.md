# TRACK B SCOPE: bytecode/data lifter (the 188 SKIP + 455 VM-only classes)

Status 2026-11-28. The devirt engine (closure extraction) covers the
chain-VM families only. Two classes remain that carry their program as
DATA, not closures -- they need a VM-state lifter:

## Class 1: loader variants (v14.x, ~160 files)
- chunk structure: chain VM with EMPTY program-closures table `{}`; the
  outer call passes a payload string/buffer (e.g. v14.2 0f0748's arg29 =
  ASCII85 `LPH}...` payload) plus varargs.
- the VM deserializes that data into its instruction stream at boot.
- lifter input: the captured payload (byte-exact) + the chunk's own
  deserializer (readable in the deob chunk).

## Class 2: table-literal VMs (v14.4 / v14.5 / v14.5.1 / v14.6.x, 73 files)
- chunk structure: `return({...}):entry()(...);` -- handlers in a table
  literal, program embedded as NUMERIC CONSTANTS in handler code
  (lesson 34: no string blobs, no loadstring refs).
- lifter input: the handler table itself (already readable Lua!) --
  the lift = transcribe the handler semantics into an evaluator and
  reconstruct the program from the numeric constant streams.

## Class 3: v15.x setmetatable VMs (v14.8 / v15.0 / v15.1 / v15.2, 37 files)
- v15.x Family A: chunk + SEPARATE data buffer (e.g. v15.2
  bde0c0e312f47bbc: 148346B buffer, work/v152/runs/*_vmbuf_1_1.hex).
  Entry contract: first entry arg = the buffer (K.F); session keychain
  H = {1=len, 2..9=32-bit keys} (lesson 29).
- v15.x Family B: inline VM, entry `:X()(...)`, boots standalone --
  program data is inside the sample.
- deserializer facts already established (from the readable chunks):
  - reads via T[0](m, off) = readu8; varint groups are offset-128
    7-bit: value = sum((b-128) << 7k) for continuation bytes >=128,
    e.g. `128*(b2-128)` and `(b3-128)*16384+(x+h)`.
  - first byte doubles as a TAG (the `h>77` branch in hZ).
  - negative-size failure `buffer.create(size out of range)` with zero
    data = wrong stream (lesson 31) -- a good format oracle.

## Next-session plan
1. Transcribe the v15.2 deserializer (hZ/_Q/AQ/E handlers, ~10 opcode
   functions) into a Python reader; validate against the known-good
   contract: H[1] must equal the program-data size the VM expects.
2. Dump instruction stream + constant pool for bde0c0e312f47bbc
   (148KB buffer) -- the ground-truth corpus for the lifter.
3. Build the opcode->Lua lifter for the v15.x generation (largest
   shared family), then repeat for the table-literal generation
   (v14.4-14.6.x) whose handlers are already readable Lua.
4. Emit lifted programs as *_lifted.lua; verify with luau-ast + strict
   rules S1-S8 + manual reads; 3-3-3 commits.

## Status update 2026-11-28 (ground-truth session)

Steps 1+2 COMPLETE for v15.2 (bde0c0e312f47bbc ground truth):

1. Deserializer/maker/interpreter facts established (see v152/SEMANTICS.md):
   3-level maker chain, opcode array h + operand arrays m/D/Q, the 142947B
   data buffer in u[5], 255/255 opcodes resolved byte-exactly (0 conflicts),
   stdlib slot map extracted (buffer/bit32/coroutine/string slots).
2. Runtime captures: 95-step deterministic trace with per-step register
   snapshots + FULL post-run arrays. Decrypted region = pcs 3..148.
   Executed prefix = VM init only; program protos never run (LESSONS 93).
3. Lifter v1 (trace-driven) shipped: bde0c0e312f47bbc_lifted.lua (honest
   NO_REAL_CODE -- it is the init phase, correctly flagged by S8).
4. NEXT: Python replay of the block decryptors (ops 57/76/78, mix =
   band(bxor(N,shl(N,13)),536870911) chain, bits 0/7/14/21 -> m/D/Q/h) with
   trace-recovered seeds; then the handler-primitive transcription; then
   the per-proto static lift emitting real program code.
