# Round-trip verification (fresh run 2026-11-20)

Runtime: Lua 5.1.5 (LuaJIT 2.1 for the suite). Pipeline: deob.lua -> deobf/ ;
pretty.lua -> deobf_pretty/. Verification: stdout of the deobfuscated file must
be byte-identical to the clean sample; the pretty variant is re-parsed,
re-printed and re-verified the same way. `tamper=` counts leftover
"Tamper Detected!" literals (Prometheus AntiTamper machinery).

## deob + pretty matrix (both sample sets x all presets)

| sample | deob stdout match | pretty stdout match | tamper left | note |
|---|---|---|---|---|
| out_Cff.lua | PASS | PASS | 0 | |
| out_Medium.lua | PASS | FAIL | 0 | (1) |
| out_Minify.lua | PASS | PASS | 0 | |
| out_Strong.lua | PASS | PASS | 0 | AntiTamper closure removal (this session) |
| out_Vmify.lua | PASS | PASS | 0 | |
| out_Weak.lua | PASS | PASS | 0 | |
| out2_Cff.lua | PASS | PASS | 0 | |
| out2_Medium.lua | PASS | FAIL | 0 | (1) |
| out2_Minify.lua | PASS | PASS | 0 | |
| out2_Strong.lua | PASS | PASS | 0 | AntiTamper closure removal (this session) |
| out2_Vmify.lua | PASS | PASS | 0 | |
| out2_Weak.lua | PASS | PASS | 0 | |

**12/12 deob, 10/12 pretty.**

(1) Medium applies `Cff` with `ExcludeVm=true`, which flattens the AntiTamper
prologue into the block dispatcher; the tamper strings live in the dispatcher's
own string pool and are decrypted at runtime, so no textual removal is possible
without full Cff devirtualization (blocked, see README). The check itself still
passes at runtime in the minified deob output (stdout verified); only the
pretty variant re-triggers the anti-beautify trap. The fully readable Medium
deobfuscation is `vmdecompiled/out_Medium.lua` (the entire program is Vmify
bytecode, so the decompiled program IS the whole deliverable).

## Full VM decompilation (vmdecomp.lua)

| sample | decompiled output | stdout match |
|---|---|---|
| out_Vmify.lua | vmdecompiled/out_Vmify.lua | PASS |
| out_Medium.lua | vmdecompiled/out_Medium.lua | PASS |

out2 set: decompiles, loads and runs end-to-end as of this session (generic-for
TAKE-spread fix + upvalue dead-store fix below), producing 3 of 5 output lines
correct; the remaining defects (string-reverse loop materialized with a
forward-implicit step, and one print argument list split into two calls) keep
the outputs withheld rather than shipped unverified.

out_Strong/out2_Strong: "no VM runtime detected" — Strong's `Cff` (no
ExcludeVm) flattens the VM runtime itself into the block dispatcher, so there
is no standalone runtime function to template-match. Blocked behind the same
Cff devirtualization gap as the dispatcher undo.

## Manual verification

All twelve deobf_pretty outputs were additionally read and hand-traced this
session (see session notes): out_Minify/out2_Minify are full program
reconstructions (values re-derived by hand: 52/92/55, 6/30/87, 136/54/18,
"ezilautrived", branch routing); out_Weak/out_Cff dispatch blocks carry the
original statements with recognizable constants and control flow;
out_Vmify/out_Medium program content is verified via vmdecompiled/*.

## Set 3: big (125-line source, 2026-11-20)

Source: clean3.lua (125 lines > 50-line requirement). Obfuscated with all six
presets (obf3_<Preset>.lua). Pipeline: deob.lua -> out3_<Preset>.lua;
pretty.lua -> out3_pretty_<Preset>.lua; vmdecomp.lua -> out3_vmdec_<Preset>.lua
(Vmify/Medium only).

| obfuscated input | deob stdout | pretty stdout | tamper left |
|---|---|---|---|
| obf3_Minify.lua | PASS | PASS | 0 |
| obf3_Weak.lua | PASS | PASS | 0 |
| obf3_Cff.lua | PASS | PASS | 0 |
| obf3_Vmify.lua | PASS | PASS | 0 |
| obf3_Medium.lua | PASS | FAIL | 0 |
| obf3_Strong.lua | PASS | PASS | 0 |

### vmemit.lua binding-scope fix (this round)

The first big-set vmdecomp run crashed in the unparser's binding analysis:
"Local binding is not accessible at this point: v4". Debugging with an
instrumented bindinganalysis + Ast.LocalSymbol trace showed the failing
symbol was minted in vmemit.lua handleNumericFor (loopSym). When the
structured attempt dies inside the numeric-for reconstruction, the
regOverrides[loopReg] = loopSym mapping survived on the decompiler instance;
the dispatcher fallback then re-parsed the same opcodes and emitted
VariableExpression(loopSym) with no ForStatement to declare it. Fixes in
vm/vmemit.lua:
  1. handleNumericFor / handleGenericFor clear regOverrides + regs on the
     failure path (pcall around the body parse, cleanup, then rethrow);
  2. the dispatcher fallback resets regOverrides/regs to the param state
     before re-parsing from scratch.
After the fix vmdecomp completes on the big set; set-1 regression (vmdecomp
out_Vmify/out_Medium vs clean.lua stdout) still PASS. The big-set structured
output itself runs end-to-end but contains a register-aliasing defect
(repeat-until bound constant materialized into a live variable register), so
its readable variant stays withheld (no-unverified-output policy).

## Structured vmdecomp for the big set (2026-11-20)

out3_Vmify/out3_Medium now decompile to FULLY STRUCTURED Lua (436 lines each,
no pc-dispatcher). stdout verified against exp3_lua51.txt: PASS. Pretty
variants: PASS. out_Vmify/out_Medium (set 1): PASS. out2_* (set 2): PASS.
Delivered as deobfuscated/{big,sample}_<preset>_structured[_pretty].lua
(18/18 deliverable checks pass; see tests/final_check.sh).

Root causes fixed in vm/vmemit.lua this round:
1. Expression regions dropped pending cells on the register restore - later
   statement-mode reads observed stale values. Fix: pending cells become
   "shadows" materialized lazily on the next variable read; a write to the
   register on the same execution path (statement-chain prefix) invalidates
   the shadow; sibling-branch writes do not.
2. Captured variable references inside folded header expressions were not
   frozen - a later op in the same region rewrote the referenced register
   and the folded reference observed the new value. Fix: pending/var reads
   are snapped (extraSyms local) when the referenced register is rewritten
   later in the region.
3. The VM short-circuit pattern (GE/JFALSE/GT/MOVE/JMP without CLEAR) was
   not matched - the while-cond region errored ("non-expression op") and the
   child fell back to the dispatcher. Fix: consumeAndOrRelaxed; the left
   operand is captured BEFORE the right side is consumed (the right's ops
   rewrite the left's register).
4. handleIf dropped loopCtx - breaks inside nested ifs were lost (empty if
   bodies). Fix: loopCtx threaded through handleBranch/handleIf.
5. Structured parses ended 2 instructions short (the dead RETURN1 tail was
   not consumed), so every child failed the endPc check and fell back to the
   dispatcher. Fix: parseInner consumes the dead tail.
6. The repeat handler's truncateTo dropped the pre-body statements (clamp=0
   was lost). Fix: re-consume [mark.pc, pc) after the truncate.
7. Shared body blocks / multi-site child literals tripped "A block occurs
   multiple times in the AST". Fix: deep-copy re-encountered bodies and
   multi-site child literals (symbols stay shared).
8. For-prelude dependency closures crossed statement boundaries and swallowed
   unrelated statements (local row = ""). Fix: exprClosureBoundary returns
   the closure SET; non-closure ops are consumed as statements; hygiene ops
   stay in the region.

Cff presets: the CFF undo now rewrites dynamic env accesses as _G[...]
(the VM env is the chunk env), keeps the machinery line when rebuilt bodies
legitimately reference machinery params, exempts the rebuilt function's own
args param and the register-file table, and skips the helper hoist when the
machinery line stays. The devirt output still fails the binding stage on
shared machinery blocks, so the driver falls back to the static-only deob
(stdout verified for Weak/Cff/Strong).
