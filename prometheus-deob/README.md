# prometheus-deob

A deobfuscator for **Prometheus** (https://github.com/prometheus-lua/Prometheus),
the Lua 5.1 / LuaU obfuscator. It is written for the *current* Prometheus AST
and instruction set, and it is built so that the same pipeline handles every
preset (`Weak`, `Medium`, `Strong`, `Cff`, `Vmify`) and every generated layout:
nothing in it assumes a particular opcode numbering, seed or operand order.

```
prometheus-deob/
  deob.lua                 entry point (CLI)
  deob/
    bootstrap.lua          locates Prometheus and loads parser/unparser/AST
    astutil.lua            AST walking, constant folding, node helpers
    sandbox.lua            instrumented sandbox execution + local capture
    evaluate.lua           expression evaluation over captured values
    strings.lua            string / constant recovery pass
    cff.lua                removes Prometheus control flow flattening
    control.lua            CFG structuring (dominators, loops, if/else)
    ir.lua                 statement IR and Lua printer
    astir.lua              AST -> IR translation
    vm/
      recognize.lua        recovers opcode semantics and operand slots
      lift.lua             lifts the virtualised program back to Lua
```

## Requirements

* Lua 5.1 or LuaJIT (Prometheus itself requires one of these).
* A Prometheus checkout. The tool reuses Prometheus's own parser, unparser and
  AST, so it lives next to `Prometheus/src`, or you can point at it:

```bash
PROMETHEUS_SRC=/path/to/Prometheus/src lua deob.lua sample.lua
# or
lua deob.lua sample.lua --prometheus-src /path/to/Prometheus/src
```

The repository this lives in keeps the two checkouts side by side
(`Charlie-Deobfuscation/` and `Prometheus/`), which is found automatically.

## Usage

```bash
lua prometheus-deob/deob.lua sample.obfuscated.lua
```

Outputs (next to the input unless `-o` is given):

| file | contents |
| --- | --- |
| `sample.deob.lua` | readable deobfuscated source (lifted VM program, or unf flattened code) |
| `sample.dis.txt` | virtual machine disassembly (when a VM was found) |
| `sample.deobfuscated.lua` | intermediate form: all native code kept, strings decrypted |

Options:

```
-o, --output DIR       output directory
--stages               also write the intermediate AST stages
--steps N              sandbox instruction budget (default 60000000)
--seconds N            sandbox wall clock budget (default 20)
--prometheus-src DIR   Prometheus src directory
--quiet                suppress the progress report
```

## How it works

The obfuscator and the deobfuscator disagree about what a program *is*: Prometheus
turns code into data, and the data is interpreted by Lua that ships in the same
file. Rather than reimplementing every decoder Prometheus can generate, the tool
executes the chunk's **startup** code in a restricted sandbox and reads the
result. That makes the approach independent of the generated details.

1. **Parse.** The sample is parsed with Prometheus's own parser, so the AST has
   real binding identities.

2. **Structural clean-up.** The `WrapInFunction` wrapper is removed. The
   `AntiTamper` sanity check (a leading `do ... end` block containing a busy
   loop and a `repeat ... until valid` chain) is removed. `NumbersToExpressions`
   artefacts are folded back to literals.

3. **Sandboxed capture.** A `__deob_capture__(id, "name", value, ...)` call is
   inserted after every statement of every block (before `return`, which must
   stay last), the chunk is re-parsed and run inside an environment with no
   `io`, `os`, `debug`, `load` or `require`, stubbed host globals, and an
   instruction and wall-clock budget. Whatever the chunk computed before it
   was stopped is kept: the constant array, the string proxy table, the decoder
   closures, the reconstructed VM prototype graph.

4. **String recovery.** Every index/call/concat expression that resolves to a
   literal through the captured values is replaced by that literal. This is
   what removes `ConstantArray` wrappers (including rotate/shuffle), the
   `EncryptStrings` proxy, and `SplitStrings` pieces — by running the decoder,
   not by pattern-matching it.

5. **VM recovery.** Prometheus randomises the opcode IDs and the operand slot
   order per build, but the handler bodies come from fixed templates. The tool
   finds the dispatch table (every `if <opcode> == <number>` leaf), matches each
   leaf body against the canonical handler bodies by alpha-equivalence, and
   reads the operand slots from `a, b, c, d = I[..], I[..], I[..], I[..]`. This
   works whether the interpreter is native (`Medium`) or flattened by `Cff`
   (`Strong`).

6. **Lifting.** The virtualised program is symbolically interpreted: each
   instruction defines a register expression, single-use temporaries are
   inlined, live values are materialised, and the resulting basic blocks go
   through the shared structurer (dominators, postdominators, natural loops) to
   rebuild `if` / `while` / `break`. Anything that cannot be structured is
   emitted as a faithful state machine, so the output is always valid Lua.

7. **Flattening removal.** If no VM was found (the `Weak` preset), the
   `Cff` container is rebuilt instead: an in-order walk of the dispatch tree
   recovers the blocks in ascending id order, the block ids follow from the
   midpoint thresholds and the `pos = <id>` assignments, and the same structurer
   turns the recovered CFG back into `if`/`while` code.

## Preset coverage

| preset | what happens |
| --- | --- |
| `Minify` | parsed, folded, printed |
| `Weak` | `Cff` removed, `ConstantArray` strings decrypted, `WrapInFunction` removed |
| `Cff` | `Cff` removed |
| `Vmify` | VM recovered and lifted |
| `Medium` | strings decrypted, VM recovered and lifted |
| `Strong` | strings decrypted, VM recovered from the flattened interpreter, lifted |

## Limitations

* Lifting is best effort by design. The output is meant to be *read*, not to be
  a bit-exact rebuild: multi-result calls, `and`/`or` short circuits and
  numeric `for` loops appear in their lowered form (`if`/`while` with the same
  semantics) rather than as pretty sugar.
* Upvalues captured by `CLOSURE` are followed through the prototype capture
  descriptors; writes through `SETUP` are emitted against the captured cell, so
  they stay correct but may read as `cell[1] = ...`.
* The sandbox executes the chunk's startup code. A sample that blocks before
  building its data (or that needs a service the sandbox stubs out) yields
  fewer captures; the tool then reports it and still emits the native form.
* Blocks unreachable from the function entry are not emitted.
* The tool targets the symbol-bound Prometheus AST (master / v0.4 and later). An
  older checkout is rejected with a clear message rather than misbehaving.

## Attribution

Reuses the Prometheus parser, unparser and AST.

Based on Prometheus by Elias Oelschner, https://github.com/prometheus-lua/Prometheus
