# LESSONS

Rules learned the hard way. Every rule is a gate, not advice.

## 1. The 20-second anti-tamper rule (permanent)

**No sample needs a 100s decode window. If it has been more than 20 seconds
and the code has not decoded, you are FAILING THE ANTI-TAMPER.**

A decode that completes correctly is fast (sub-second to a few seconds). A
run that is still spinning at 20s is not "slow" -- it is a punishment loop or
a junk storm the sample entered because the environment failed a check.
Stop, fix the environment (missing API, wrong shape, harness channel leak),
and re-run. Never widen the window to 100s; that only burns the budget on a
loop that cannot exit by design.

Corollary: instrumented runs slow the payload down. A watchdog inside the
sample can flip a passing run into a storm purely because the tracer added
overhead. Re-run with zero-source-modification gauges before trusting a
trace taken through source instrumentation.

## 2. devirt vs deobf

The deobf is the **VM interpreter** (the obfuscator's runtime). The devirt is
the **program the interpreter runs**. Comparing their sizes is meaningless:
a 200KB deobf can carry a 7-statement program, because the rest is
anti-tamper padding that runs after the program and never returns to it.
Always recover the program at the harness boundary (loadstring / entry
return / recorded statements) before trying to lift the interpreter.

## 3. Never ship `return {}`

An empty table is not a devirt. If no program was recovered, say so in the
report and leave the file out of the accepted set. A verified boundary is a
result; a stub is a lie.

## 4. No VM calling-convention residue

Program functions are top-level functions with their own parameter lists.
Never emit `local function progN(ctx) ... return function(...) end end` or
`return {prog1, prog2}` -- that is the VM's closure factory, not the
original code. Unwrap it, name the function from its body, and bind the
upvalues at module scope.

## 5. Naming is part of the devirt

`cell0`, `var1`, `r5`, `prog1`, `fn2` are obfuscator names, not recovered
names. Infer names from use: a cell indexed with `.Character` is a player,
`.ClassName`/`.CFrame` is an instance, `getrawmetatable(game)` is the
metatable, a function that installs `__index` is an installer. If a name
cannot be inferred, use a neutral descriptive name and record why.

## 6. Verify at the boundary

Every devirt output must pass:
- `bin/luau-ast` syntax,
- zero comment lines,
- zero placeholders,
- no VM residue (`progN`, `cellN`, `ctx[N]`, `return {progN}`),
- no trivial/stub export,
- real-code evidence (strings, functions, control flow, Roblox API calls),
- and a manual read against the recovered program.

A file that passes the parser but contains no program is not a devirt.
