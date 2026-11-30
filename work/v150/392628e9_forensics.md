# 392628e9da400b8a -- forensic analysis: the machine is counterfeit

Sample: 253,339 B, Luraph v15.0 banner, `return setmetatable({...},{}):pW()(...)`
Verdict: **BROKEN -- un-devirtualizable from the published bytes**. This file
has the outer shape of a v15.0 machine but its interpreter is fake. Evidence
(machine-readable form: `392628e9_forensics.json`, produced by
`scripts/v150_392628_forensics.py`):

## 1. The entry member does not exist

The tail calls `:pW()(...)` literally. The machine table's 279 members
contain 189 named functions and 57 bracket slots -- none named `pW`. The
metatable passed to `setmetatable` is `{}` (no `__index`), so the very first
runtime action is `attempt to call missing method 'pW' of table`
(Script:3 -- reproduced in every sim run).

## 2. The "interpreter" references a slot map it does not have

The machine defines 57 slots ([7]=getmetatable, [61]=string.char,
[27]=string.pack, ... -- 15 real globals, 4 inline functions, 41 pointers
into 41 undefined global tables like `[55]=EVEDGU.HTLNQVUinD`).
The 189 function bodies reference slot indices **1,194 times, 755 of them
(63.2%) pointing at slots that do not exist** ([415], [331], [427], [056],
[943]...). 183 of the 189 bodies have at least one impossible reference.
Working v15.0 builds in this corpus (f44, 2bc, 5ae, ...) reference only
existing slots (their 2-24% outliers are register-array indexing, not
machine slots).

## 3. The "interpreter" reads undefined globals 7,118 times

A real Luraph v15.0 machine is fully closed: f44daa11's 180 machine
functions read **zero** globals (everything is slots/params/locals -- also
proven by luau-ast's local resolution). This sample's 189 machine functions
read **7,118 globals** across 52 single-letter names (D 250x, n 237x,
p 237x, B 233x, C 217x...) that are assigned nowhere in the file. The code
cannot execute even if the entry existed.

## 4. Every dispatch loop is a decoy

14 `while true do` loops. 8 fetch an opcode variable; in every one of them
the if-tree tests **different** variables than the one fetched (e.g. fetch
`N=g[g]`, then test `I<50`, `I>=97`, `O>=49`, `K>=16`), with contradictory
branches (`I<50` guarding `I>=97` -- dead code) and handler bodies that call
the nonexistent slots of finding 2. The engine's vmmap.py resolves 0 real
opcode handlers (the working f44 resolves 8 dispatch loops / 519 handler
blocks). 6 more loops don't even fetch an opcode (`while true do if V<=8
then return b;...`).

## 5. The payload data is present but uninterpretable

14 high-entropy embedded strings, 286,577 bytes total (a 109,511-char
long-bracket string at offset 49,571; quoted strings of 58,841 / 49,980 /
20,212 chars...). This is the encrypted VM data -- but the code that
decrypts and runs it (the real entry + the 41 split-global helper tables)
is absent: those bodies were supposed to live in the members that are junk
here. No decryption oracle exists in the file; the ciphers are per-build
and keyed on environment probes.

## 6. Nothing was lost in transit

Upstream (`terrorlua/obfuscator-samples`, Luraph/v15.0/392628e9da400b8a.lua)
is 253,339 B -- byte-identical to our copy (sha16 c7ff39155ae43308). The
protection was built (or published) without the real interpreter.

## What "devirtualize" means for this sample

Every other v15.0 sample boots, traces and lifts because its machine table
holds a real interpreter. Here the interpreter never shipped; the encrypted
payload cannot be decrypted from the published bytes alone (no code, no
key schedule, unknown per-build cipher). The committed artifacts carry the
honest BROKEN record: the trace stub with the runtime error, the devirt
stub with this summary, and this file + the JSON with the full evidence.
