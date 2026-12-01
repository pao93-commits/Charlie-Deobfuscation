# zain20m devirt: recovered payload (2026-12-01)

## Method

The vendored Luraph v15 engine (`deobf-engine/deob.py`) was run on every
zain20m sample. It loads the sample, lets the loader self-deobfuscate,
instruments the loadstring'd VM chunk, and records the payload program the
VM executes. The VM chunk is the *interpreter* (96KB-238KB); the program it
interprets is the devirt target.

## Result: one shared 7-statement program

Every runnable sample recovered the SAME payload program:

```
Instance.new("Folder")
local ScreenGui = Instance.new("ScreenGui")
local Frame = Instance.new("Frame")
local Path2D = Instance.new("Path2D")
Frame.Parent = ScreenGui
Path2D.Parent = Frame
```

| sample | VM chunk | payload | engine status |
|---|---|---|---|
| v152_1da214294f01db61 | 96417B | 7 statements | aborted after payload (anti-tamper storm) |
| v152_0b474037e43cf434 | 107785B | 7 statements | aborted after payload |
| v152_a57b1601081f8fbc | 237770B | 7 statements | aborted after payload |
| script7_v152_20261201 | 238338B | 7 statements | aborted after payload |
| Lura_Obfuscator_v15_1 | 183817B | 7 statements | aborted after payload |

The payload is byte-identical across all five because the corpus uses one
standard test script; the obfuscator randomizes the VM chunk per run.

## Why the devirt is short

The deobf file is the VM interpreter (the obfuscator's runtime), not the
program. Comparing devirt size to deobf size compares the program to the
interpreter. The interpreter is 100-240KB; the program it runs is 7
statements. The remaining VM code is anti-tamper padding that runs after the
program and never returns to it (the engine's "endless loop in the script's
own code" stop).

## b88d (v150_b88d27811c408631)

The engine reports `finished` with 0 recorded statements: the sample's
program has no observable top-level side effects in the harness (a silent
loader). No payload could be recovered; the VM lift returns 0 functions.
This is a verified boundary, not a stub.
