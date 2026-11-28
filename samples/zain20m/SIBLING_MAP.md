# SIBLING MAP — Zain20m/Samples vs terrorlua corpus (evidence table)

Established 2026-11-28. Method: entry-method name from the machine tail
`return setmetatable(T,{}):ENTRY(...)`, first slot map `[N]=global` pairs,
sample size, and (where both captured) byte-exact comparison of the captured
deob chunk and the VM data buffer (QBUF hex sha256).

## Matched re-obfuscations (13 Zain20m files -> corpus siblings)

| Zain20m file | size | sibling (terrorlua/obfuscator-samples corpus, committed) | entry | proof |
|---|---|---|---|---|
| v151_c8a474915a0b1450.lua | 280465 | samples/v15_1/2153b779fa7a87f2.lua | :u | deob chunk byte-identical (97174B :ly, sha 90274fbe6cc43bb4) AND VM data buffer byte-identical (194767B, sha 5bfde3e72c64126b) |
| v151_7869f6b5d0cf4d71.lua | 356666 | samples/v15_1/cf96f658de290478.lua | :qA | entry + slot map (82=buffer.writeu32,116=ipairs,70=function) identical |
| v151_cd2b54d7b73cd1d4.lua | 286362 | samples/v15_1/390ea6acb88b8f9f.lua | :rH | entry + slot map (43=bit32.bxor,39=string.gsub,46=bit32.countrz) identical |
| v151_d8c554f2cbb0a361.lua | 345246 | samples/v15_1/e20f3887d419069f.lua | :ou | entry + slot map (1=buffer.writei8,2=bit32.band) identical |
| v151_c46dbb8c87224124.lua | 1542310 | samples/v15_1/99ba879f8b2ec51c.lua | :WS | entry + slot map (27=table.clear) identical |
| v150_2f074bca313cb43b.lua | 804427 | samples/v15_0/2bc5f887389dbacd.lua | :hR | entry + slot map (33=coroutine.wrap,113=buffer.len,110=buffer.fromstring) identical |
| v152_0b474037e43cf434.lua | 220628 | samples/v15_2/bde0c0e312f47bbc.lua | :P | deob chunk byte-identical (107785B, sha 67225ed6d22a3547) AND VM data buffer byte-identical (148346B, sha 5b2b52eeac139a43) |
| v152_8fa8120f5d01d8fa.lua | 280035 | samples/v15_2/5569e537fd1553ef.lua | :Ms | entry + slot map (85=vector.create,125=buffer.readstring) identical |
| v152_e7082320ce2a7cd6.lua | 185845 | samples/v15_2/776fcb7df2cee0f9.lua | :mT | entry identical |
| v152_b9f854d8e1c38442.lua | 439987 | samples/v15_2/aba1f1ef5b0cf302.lua | :Mb | entry identical |
| v152_5553de203bf78a18.lua | 278149 | samples/v15_2/af47cc614d349e10.lua | :pA | entry + slot map (69=xpcall) identical |
| v152_b757595a3aab4eaf.lua | 287385 | samples/v15_2/ec572d807889632c.lua | :yv | entry + slot map (87=function) identical |
| v152_cd22e25b687585c8.lua | 287384 | samples/v15_2/ec572d807889632c.lua | :yv | same program, third obfuscation copy |

All samples differ from their siblings only by the obfuscation run (sizes
+105..106B = the added credit header lines).  For every matched pair the
sibling's committed corpus evidence (deob chunk, VM pools, integrity, manual
reads) applies to the Zain20m copy's program.

## New programs (no corpus sibling) — fresh processing

| Zain20m file | size | entry | capture status |
|---|---|---|---|
| v151_3a1209e60ebc143c.lua | 1988768 | :u variant | familyA captured: deob chunk 239478B :Ot byte-exact + VM data buffer 1522189B hex |
| v150_b88d27811c408631.lua | 264394 | :QQ | familyB banner-stripped 264213B byte-exact |
| v152_1da214294f01db61.lua | 204487 | (no tail entry) | familyA captured: 96417B byte-exact + VM buffer 136000B |
| v152_a57b1601081f8fbc.lua | 1324054 | :Z | familyA captured: 237770B byte-exact + VM buffer 1001210B |
| (attachment) Lura Obfuscator v15.1.txt | 2440473 | :a | familyA captured: 183817B :YX byte-exact + VM buffer 1889695B |
| v150_523224e4b6b16a73.lua | 235927 | :Ea | boot blocked (see below) |
| v150_07f021a365329e4c.lua | 404035 | :fR | boot blocked |
| v150_1c6e7b81ba633d0c.lua | 252764 | :iP | boot blocked |
| v150_4de7b308c0427826.lua | 1072719 | :uu | boot blocked |
| v150_9b2c68bc72b9ae20.lua | 224285 | :wK | boot blocked |
| v151_73eb4f7664c1e174.lua | 1458958 | :JL | boot blocked |
| (attachment) loadstring8.txt | 1572158 | :Or | boot blocked |

## Boot-blocked tier (anti-tamper, FAST-DECODE evidence)

These re-obfuscations trip the environment fingerprint in every quiet env
variant tried: (a) plain quiet runner -> `attempt to index nil with
'cancel'` at the machine line (a dynamically-resolved global is nil in CLI);
(b) V15X_TASK_SHIM=1 (`task={cancel=fn}`) -> ZERO output in a bounded 100s
run = whirlpool storm (FAST-DECODE RULE: stop, never wait);
(c) V15X_GAME_SHIM=1 (UNIVG for game/script/workspace/require) -> same
'cancel' error; (d) deobf-engine executor env -> "endless loop in the
script's own code (no environment access)" = same storm class.

Conclusion: this obfuscation config REQUIRES the real Roblox task library
during machine boot and storms under every shim.  Per LESSONS Rule 1 the
correct handling is: never wait it out, never widen the shim surface;
process via the corpus siblings where they exist, keep the bounded evidence
committed, and re-visit only with a real Roblox-env harness.

## Attachment round 3 (session adds, 2026-11-29)

| file | size | entry | verdict |
|---|---|---|---|
| loadstring22.txt (== upload loadstring2.txt, md5 2829a4bb) | 634054 | :p | payload deob chunk 273647B byte-identical to loadstring3.txt (sha16 5dcd50ba503c7c31, :kR) -> SIBLING of the loadstring3 program; VM data buffer QBUF 452265B captured byte-exact |
| message3333.txt | 727699 | :RK | boot-blocked tier (task.cancel -> Instance.new miss -> endless-loop storm; env-probe evidence in work/zain20m/runs/message3333_*.txt) |
| luarmorsample1.txt | 731908 | Luarmor V4 wrapper + inner :cE machine | inner bootstrapper extracted (731001B, sha16 fc6c5a5dfd3aac6a); readable part = banner + superflow_bytecode only; boot-blocked tier (cancel / storm at 115s+555s with task shim) |
