# v14.4.2 Round Status

Corpus: 160 samples (`Luraph/v14.4.2`), fetched byte-exact (sha-verified).
Polymorphism-coverage slice of 20 processed this round (every 8th sample).

RESULT: 19/20 slice samples integrity R1-R8 PASS; 1 sample (7d4dba1d)
documented TRUNCATED-UPSTREAM (not fixable -- see below). 18/19 pretty
renders SYNTAX-OK (7d4dba1d unparseable; 8f18781d is 5.4-dialect, luau-ast
cannot parse -- chunk itself is readable code, verified boot via lua5.4).

## Slice family map (20 samples)

Shape mix: 9x F loader chains + 11x B2 table-literal chain-call VMs
(`return({...}):entry()(...);` -- the v14.4 table-literal generation).

| stem | shape | deob artifact | boot |
|------|-------|---------------|------|
| 39242633ad87888e | B2 (:dh) | banner-strip 84008B | ok=true ret=function |
| 6a0c4eef3b54eae0 | B2 (:sE) | 133807B | ok=true ret=function |
| 7d4dba1daf43d44a | ? | TRUNCATED-UPSTREAM (4000B, cut mid-table-constructor: `...Gb=function(g,o,Y,T,r,s,y,a,O,m,i,` EOF; parse error at 3921) | n/a |
| 85b653cdcb176263 | B2 (:PF) | 443029B | ok=true ret=function |
| 98790c186b599b31 | B2 | 308277B | ok=true ret=function |
| b3e1c8bd125f163e | B2 | 148548B | ok=true ret=function |
| c3fa89795303e35a | B2 | 335353B | ok=true ret=function |
| d2f26a7813a388a9 | B2 | 287193B | ok=true ret=function |
| dfb8119c2209f30e | B2 | 57353B | ok=true ret=function |
| e9ad33b1eb2f37ad | B2 | 109831B | ok=true ret=function |
| f6e29e6ab5e94243 | B2 | 67848B | ok=true ret=function |
| 0106a363738e6579 | F | decoded chunk 479692B (:m_) | ok=true ret=function |
| 1091ddb946299767 | F | 409646B | ok=true ret=function |
| 2327280b241047d5 | F | 409975B | ok=true ret=function |
| 2bd0a08216815f9f | F | 387815B | ok=true ret=function |
| 446d0c9f33cd129c | F | 367061B | ok=true ret=function |
| 50066dc8440aa91d | F | 315316B | ok=true ret=function |
| 58526c4d5505cb39 | F | 372290B | ok=true ret=function |
| 8f18781d687d8965 | F | decoded chunk 517232B (:Sh) -- **5.4 DIALECT** | ok=true ret=function (lua5.4) |
| a325fe36ee7a4c93 | F | 67838B | ok=true ret=function |

## NEW CAPABILITY this round: Lua 5.4-dialect samples

8f18781d uses NATIVE Lua 5.4 operators (`>>` at offset ~296756 -- Luau's
parser rejects it: "Expected identifier when parsing expression, got '>'").
Luau tooling (quiet runner, boot check, luau-ast) all fail on it.

New scripts/v14x_quiet_runner54.py: a Lua 5.4 quiet runner +
deferred-boot generator (bit32 shim on native integer ops, getfenv/setfenv
shims via the env table, byte-identical longbracket embed, FLUSHED io
writes per LESSONS 51). Capture: chunk 517232B byte-exact (name "Luraph").
Boot: entry :Sh deferred, VM-FINISHED ok=true ret=function under bin/lua5.4.

TAIL-DEFER BUG FIXED (5.4 runner): the first tail regex consumed the
load-bearing `})` of `return({...}):X()(...);` producing
`end},{__entry="X"});` (invalid). Correct defer for table-literal VMs =
embed __entry INTO the table literal: `return({... , __entry="X"});`
(with a double-comma guard for trailing-comma tables). The 5.4 boot
prelude also treats a nil boot-call return as program-completed (shape G).

## FULL-CORPUS SWEEP COMPLETE (user-directed expansion, 2026-11-28)

The original 20-sample slice is now expanded to the FULL 160-sample corpus.
RESULT: 158/160 integrity R1-R8 PASS + pretty renders 156/158 (2 goto-VMs
= documented pretty N/A per the v14.4 precedent, LESSONS 45/55); 2 samples
published-broken upstream, both documented with evidence (runs/):
  - 318f4427491a166a: ends mid-ASCII85 payload, [==[LPH} blob never closed
  - 7d4dba1daf43d44a: 4000B file ends mid-parameter-list
1 goto-dispatch VM (460e7dbd608f71d5) booted via the 5.4 harness (VMT-OK
entry=mf, VM-FINISHED ok=true, BOOT-OK; evidence in run_evidence/).
Shape mix across all 160: 83x C chain-call VMs + 76x F loader chains +
1 truncated. Quiet decode FAST everywhere (Rule 1). Processed in 3-3-3
batches (47 batches, one commit each).

v14.4.2 is now a FULL-CORPUS version (160/160 processed).
