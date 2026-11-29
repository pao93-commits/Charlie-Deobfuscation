# v14.0.2 Round Status

Corpus: 11 samples (`Luraph/v14.0.2`), fetched byte-exact (sha-verified).

NEW SUPPORT: v14.0.2 = the oldest 14.x generation in the corpus -- a THIRD
VM family shape:

* banner reads "This file was GENERATED using Luraph Obfuscator v14.0.2"
  (not "protected");
* structure = wrapped-function VM: `return(function(~46 params) BODY end)
  (ARG-TABLE)(...);` where ARG-TABLE carries env values (math.pi,
  string.len, bit32, setfenv, getfenv, unpack, ...) plus per-session numeric
  key tables (the trailing `{0x9b6c, 2910198417, ..., 3274932993}`);
* big encoded payload blobs present (46KB-1.18MB string constants).

## Results

| stem | size | deob chunk | boot | integrity | pretty |
|------|------|-----------|------|-----------|--------|
| ac32944701213c0b | 96654 | 96575B | VMT-BOOTED ok=true ret=function | PASS | SYNTAX-OK |
| 9ecabc12f9737771 | 172658 | 172579B | VMT-BOOTED ok=true ret=function | PASS | SYNTAX-OK |
| e3b153c2c0450fa4 | 177887 | 177808B | VMT-BOOTED ok=true ret=function | PASS | SYNTAX-OK |
| 3a4a0bdf21fe12a0 | 252177 | 252098B | VMT-BOOTED ok=true ret=function | PASS | SYNTAX-OK |
| d871ce7efa584d31 | 266181 | 266102B | VMT-BOOTED ok=true ret=function | PASS | SYNTAX-OK |
| 36243ccee994307c | 270147 | 270068B | VMT-BOOTED ok=true ret=function | PASS | SYNTAX-OK |
| 5db38ab0b45524a3 | 331094 | 331015B | VMT-BOOTED ok=true ret=function | PASS | SYNTAX-OK |
| f46662c77bbbb5cf | 449286 | 449207B | VMT-BOOTED ok=true ret=function | PASS | SYNTAX-OK |
| 6e2efd1af81e205e | 493364 | 493285B | VMT-BOOTED ok=true ret=function | PASS | SYNTAX-OK |
| 27bcbdabad710bca | 1227265 | 1227186B | VMT-BOOTED ok=true ret=function | PASS | SYNTAX-OK |
| c9b317c1f9531fa4 | 1227266 | 1227185B | VMT-BOOTED ok=true ret=function | PASS | SYNTAX-OK |

11/11 PASS (R1-R8), 11/11 pretty SYNTAX-OK. Every boot <1s (FAST-DECODE
RULE holds). Boot evidence: the shape-E deferral drops the trailing `(...)`
so the boot call `F(ARG-TABLE)` runs and returns the program entry function
(`VMT-BOOTED type=function`).

## Tooling

* boot harness shape E: `%}%s*%)%s*%(%s*%.%.%.%s*%)%s*;%s*$` -> `});`
* integrity R3: TAIL_E (`})(...);`, entry shown as `:bootcall`)
* banner regexes generalized: `was (protected|generated) using Luraph`
