# v14.5.1 Round Status

Corpus: 36 samples (`Luraph/v14.5.1`), fetched byte-exact (sha-verified,
65143B-466761B).

NEW SUPPORT: v14.5.1 COMPLETE -- 36/36 integrity R1-R8 PASS, 36/36 pretty
renders SYNTAX-OK, every boot bounded fast. 15 versions now supported.

## Family map

Shapes: 9x C chain-call VMs (banner-stripped, `return(T):entry()(...);`
tail -- deferred as shape D by the boot harness) + 27x F loader chains
(decoded VM chunks captured byte-exact, tail `}):entry()(...);`).

| stem | shape | deob artifact | boot |
|------|-------|---------------|------|
| 05db8e18a059f0dc | C (:t8 class) | banner-strip 976364B | ok=true ret=function |
| 18749b1de831e0da | C | 136665B | ok=true ret=function |
| 1d0d48c80737879d | C | 82531B | ok=true ret=function |
| 2ecc918cd22e121f | C (:t8) | 475071B | ok=true ret=function |
| 7f29143776c0faba | C (:_Z) | 65064B | ok=true ret=function |
| ab2f2217356d7ea4 | C (:TS) | 129277B | ok=true ret=function |
| bd3cbff0c26c40fb | C (:to) | 169426B | ok=true ret=function |
| d032e5f27043f912 | C (:EQ) | 417229B | ok=true ret=function |
| d7aaca75785d6aaf | C (:l4) | 466682B | ok=true ret=function |
| 0713517ceea073fc | F | decoded chunk 422996B (:T_) | ok=true ret=function |
| 096b0f995b3bcd4e | F | 377412B | ok=true ret=function |
| 0999fbc75b1cdade | F | 452267B | ok=true ret=function |
| 1964c013e8b81ea3 | F | 391887B | ok=true ret=function |
| 27265606a2a969b4 | F | 413064B | ok=true ret=function |
| 2b6993f90c51a750 | F | 407813B | ok=true ret=function |
| 37f7e23e817c6bad | F | 455844B | ok=true ret=function |
| 3c57657ec985a88d | F | 569450B (:it, probe recovery) | ok=true ret=function |
| 3fd063ac19800c58 | F | 474198B | ok=true ret=function |
| 401bb41dfedc4d83 | F | 490985B | ok=true ret=function |
| 43101dbbd9a47a89 | F | 426041B | ok=true ret=function |
| 462e8267c47eb8db | F | 470624B | ok=true ret=function |
| 48ece34e87ec28ff | F | 595496B | ok=true ret=function |
| 5b4cb6e5ae011641 | F | 388194B | ok=true ret=function |
| 636e9eb9f83cbb27 | F | 575552B | ok=true ret=function |
| 80fd044294d9027c | F | 495392B | ok=true ret=function |
| 875437da738c31e2 | F | 465373B | ok=true ret=function |
| 8db93a7a3493f1f8 | F | 376701B | ok=true ret=function |
| 8f45a198f6cfb367 | F | 427404B (:Cz, probe recovery) | ok=true ret=function |
| a99a4c060256157a | F | 513552B | ok=true ret=function |
| b8cd2028e7accb9f | F | 483490B | ok=true ret=function |
| bb7014851d6470cd | F | 203005B | ok=true ret=function |
| bffcf8b3e4464364 | F | 415021B (:yb, probe recovery) | ok=true ret=function |
| ce01c82aa0990d9e | F | 393015B | ok=true ret=function |
| eb1b5fff08f19fa8 | F | 374978B | ok=true ret=function |
| f016d28cd1d3b361 | F | 430267B | ok=true ret=function |
| f45a938a61dcefa1 | F | 480002B (:Jb, probe recovery) | ok=true ret=function |

## NEW PROCESS LESSON this round: buffered-tail loss on timeout kill

5 samples (0713517c/3c57657e/8f45a198/bffcf8b3/f45a938a) showed the same
signature in quiet runs: QDUMP header declares len N, extracted chunk < N
by 1-2KB, no QEND marker, deterministic across reruns, 100% CPU burn.

ROOT CAUSE: NOT a broken chunk. The chunk print COMPLETED; the quiet run
then entered the DATA-DRIVEN program phase (unbounded Roblox wait loops in
the real payload) and the OS kill dropped the unflushed stdio buffer --
the LAST ~1-2KB of chunk + QEND marker never reached the log.

DIAGNOSTIC: prefix-match the extracted chunk against a marker-protocol
probe run (v148_make_runner + EXIT path) -- the probe prints the full
chunk and exits before the program phase. All 5 recovered byte-exact from
probe runs (422996/569450/427404/415021/480002B).

VERDICT RULE: quiet-run chunk size < declared len + clean prefix match in
probe output => recover from probe, not a sample bug (extends LESSONS 47).
Deferred no-arg boot of all 5 chunks = ok=true ret=function (the
whirlpool is the real program looping on task.wait -- honest unbounded
program, not anti-tamper: decode itself was fast per Rule 1).
