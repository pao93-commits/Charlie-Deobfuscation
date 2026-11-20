Prometheus deobfuscator — per-preset deliverables
==================================================

Target: https://github.com/prometheus-lua/Prometheus (levno-710 build,
cloned to work/Prometheus). Presets from src/presets.lua: Minify, Weak,
Cff, Vmify, Medium, Strong.

Layout
------
Two sample sets, one per source program:

  obfuscated/sample_<Preset>.lua   obfuscated input, small shared program
                                   (clean.lua, ~30 lines)
  deobfuscated/sample_<Preset>.lua deobfuscated output for the same preset
  expected_output.txt              stdout of the small source program

  obfuscated/big_<Preset>.lua      obfuscated input, 125-line shared program
                                   (tests/clean3.lua; also kept here as
                                   expected_source_big.lua)
  deobfuscated/big_<Preset>.lua    deobfuscated output for the same preset
  expected_output_big.txt          stdout of the 125-line source program

Verification
------------
Every deobfuscated sample was run under Lua 5.1 (PUC 5.1.5) and LuaJIT 2.1;
stdout must be byte-identical to the matching expected_output*.txt.
small set: 6/6 PASS. big set: 6/6 PASS. Each small-set file was also read
and hand-traced against the source program (fib recursion, secret string,
table build, prints, branch). The big_Minify output was hand-traced line by
line: all 22 statements recovered, and the values re-derived by hand
(nums = 3,6,10,13,25,26,28,31,34,38; acc=1128, idx=9, clamp=35;
alpha:55 beta:5 beta:7 calls=13; branch-high).

Per-preset result
-----------------
  Minify  -> deobfuscated/sample_Minify.lua   near-exact source recovery
             (fib, secret, loop, branch; names re-readable)
  Weak    -> deobfuscated/sample_Weak.lua     Cff dispatcher unwrapped and
             pretty-printed; all original statements visible with constants
             ("hunter2_mobile_infantry", "hello", fib arithmetic, branch)
  Cff     -> deobfuscated/sample_Cff.lua      same treatment as Weak
  Vmify   -> deobfuscated/sample_Vmify.lua    full VM decompilation: register
             bytecode decompiled to structured readable Lua (main + fib
             closure, loops, branch)
  Medium  -> deobfuscated/sample_Medium.lua   full VM decompilation like
             Vmify (the whole program is Vmify bytecode; the Cff-flattened
             glue around it is bypassed by the VM decompiler)
  Strong  -> deobfuscated/sample_Strong.lua   dispatcher + EncryptStrings
             decoder (LCG PRNG, byte-shuffle table, per-char decrypt) and
             prototype rebuilder all pretty-printed and readable; program
             strings remain in the runtime-decrypted pool (by design of the
             EncryptStrings step)

big-set (125-line input) per-preset result
------------------------------------------
Source: tests/clean3.lua — fib/gcd/lcm recursion, closure counters, varargs,
multi-returns, hand-written insertion sort, while+break, repeat-until,
nested numeric loops, string ops, three-way branch. All six presets
obfuscated from this one source; stdout round-trip 6/6 PASS under both
interpreters.

  Minify  -> deobfuscated/big_Minify.lua     full program reconstruction;
             hand-verified line by line (see Verification)
  Weak    -> deobfuscated/big_Weak.lua       Cff undo + pretty print; every
             original constant present ("alpha","beta","prometheus","upper",
             "sub","concat", 37/41/48/36/900)
  Cff     -> deobfuscated/big_Cff.lua        same treatment as Weak
  Vmify   -> deobfuscated/big_Vmify.lua      deob + pretty: VM runtime with
             constant pool carrying the original strings; stdout verified
  Medium  -> deobfuscated/big_Medium.lua     minified deob (single line): VM
             wrapper + encrypted pool; stdout verified. The pretty variant of
             THIS set still trips the AntiTamper line-equality trap (the trap
             lives inside the Cff-flattened dispatcher), so the readable
             deliverable is the minified deob, exactly like the toolchain
             emits it
  Strong  -> deobfuscated/big_Strong.lua     dispatcher with
             NumbersToExpressions-mangled opcode thresholds + string decoder
             prelude, pretty-printed, 0 tamper literals left; stdout verified

The readable vmdecompiled variant for the big set was produced after a
binding-scope crash fix in vm/vmemit.lua (see tests/results.md) — it loads
and runs end-to-end, but a register-aliasing defect in the structured
reconstructor (repeat-until constant materialized into a live variable
register) makes part of the output wrong; per the no-unverified-output
policy it is withheld from the deliverable set (kept as
tests/out3_vmdec_*.lua).

Test matrix (both sample sets x all presets, from tests/suite.sh)
-----------------------------------------------------------------
  deob (minified) variants : 12/12 stdout PASS
  pretty variants          : 10/12 stdout PASS
  vmdecompiled variants    :  2/2 stdout PASS

The two pretty failures are the Medium deob outputs. Medium applies
AntiTamper, whose guard verifies that two of its own pcall probes fail on
the same source line; the minified output passes (everything on line 1),
pretty-printing breaks that equality and the guard raises "Tamper
Detected!". The guard lives inside the Cff dispatcher together with the
flattened VM runtime, so it cannot be textually removed without full Cff
devirtualization of the VM runtime's upvalue machinery. The fully readable
Medium deobfuscation is deobfuscated/sample_Medium.lua (VM decompiled).

Toolchain (also in the Charlie-Deobfuscation repo, prometheus branch)
---------------------------------------------------------------------
  deob.lua      driver: parse -> static passes -> Cff undo -> VM undo
  lib.lua       unwrap, fold, pool resolution, walkers
  static.lua    ConstantArray / EncryptStrings / AntiTamper undo
  cff.lua       Cff block-graph extraction, structuring, devirtualization
  structure.lua CFG structurer (dominators, loops, conditionals)
  vm.lua + vm/  VM devirtualization and the vmdecomp.lua decompiler
  pretty.lua    pretty-printer
  tests/        samples, suite.sh / regen.sh / runvm.sh, logs, results.md
