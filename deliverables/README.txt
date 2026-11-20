Prometheus deobfuscator — per-preset deliverables
==================================================

Target: https://github.com/prometheus-lua/Prometheus (levno-710 build,
cloned to work/Prometheus). Presets from src/presets.lua: Minify, Weak,
Cff, Vmify, Medium, Strong.

Layout
------
  obfuscated/sample_<Preset>.lua   obfuscated input (one shared source program)
  deobfuscated/sample_<Preset>.lua deobfuscated output for the same preset
  expected_output.txt              stdout of the original source program

Verification
------------
Every deobfuscated sample was run under Lua 5.1 and its stdout compared
byte-identical against expected_output.txt — 6/6 PASS. Each file was also
read and hand-traced against the source program (fib recursion, secret
string, table build, prints, branch).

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
