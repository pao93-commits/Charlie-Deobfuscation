# LESSONS.md -- project lessons (read at every round start, update+commit every round)

## Hard rules (do not break)

1. **Token hygiene**: the GitHub PAT lives ONLY in `.env` (`GITHUB_TOKEN=`).
   Never print it, never pass it via argv/URL; use `scripts/gh_api.py` or the
   git credential helper (`scripts/git-cred-token.sh` via `TOKEN=` env var).
2. **Devirtualization, not deobfuscation**: the user wants the VM payload
   stage artifacts (byte-exact loadstring sources the sample itself produces),
   NOT behavior traces and NOT beautified obfuscated input.
3. **Strict regex rules**: every shipped output passes
   `/home/z/my-project/scripts/output_rules.py` (placeholder tokens, comments,
   non-Luau residue, obfuscation/VM/harness residue, anti-parser tricks,
   anti-tamper signatures, structural integrity, encoding sanity).
4. **Manual check**: read every output before shipping; no "looks fine" from a
   script alone.
5. **3-3-3 rule**: batches of 3 samples; per sample 3 checks
   (syntax OK / boot ok=true / byte-exact chunk); commit after each batch.
6. **Environment**: background processes are killed. Foreground Bash window
   ~115s; single run may use up to 560s. Use `timeout` on every run.
7. **Push**: `git push origin master:main` (repo = pao93-commits/Charlie-Deobfuscation).
8. **Raw GitHub API returns a JSON envelope for this PAT** -- use the sparse
   clone at `/home/z/my-project/obf-samples-sparse/` instead.

## LOADSTRING_SRC marker protocol

`\1@LOADSTRING_SRC@\1<n>@<len>@\1<src>` -- source starts at `b2+2` after the
final `@` (one `\1` separator). An off-by-one (`b2+1`) once shipped corrupted
chunks; it was caught by `bin/luau-ast` (SYNTAX-OK check). Always re-verify
extracted chunk length equals the declared loadstring length.

## Anti-tamper / runner behavior

- Fast decode == normal. Slow decode == the runner was detected (instrumented).
  Fix = quieter runner; treat anti-tamper loops as decoys, do not chase them.
- v14.9+ entry methods (`:C()`/`:l()`/`:F()`/`:s()`/`:Z()`/`:i()`) run the whole
  VM boot+deserialize and RETURN the program entry; the runner must forward
  results (`V149_RETURN_RESULTS=1`, `table.unpack(rvp, 2, rvp.n)`).
  The v14.8 runner bug: deferred-entry path ended `return nil`, discarding
  results.
- Entry-name tail shapes: `}):X();` and `}):X()(...);` (chain-call family).

## Version families seen so far

- **v14.7/v14.8**: gsub+base85 bootstrap decoder -> buffer.fromstring ->
  loadstring "Luraph" payload -> VM table with `:X()` entry -> `end)()(...)`.
  v14.8 decode phase can take ~700s (sandbox loop).
- **v14.9**: same family, decodes fast (<100s). 7/7 corpus done.
- **v15.0/v15.1**: setmetatable({std-lib table}, {i=..., B=..., x=[=[LPH...]=]})
  arith-coding / bit-packed VM (base85 arithmetic decoder in `i`).
- **v15.2**: same as v15.1 shape (`i=function(m,p,C)local B,n,o,q,...` with
  arithmetic range decoder; `L=[=[LPH+...]=]` payload) plus new-gen polymorphic
  "This file was protected" family (no version header): nested closure VM,
  `debug.info` caller checks, AES-ish `n`/`m` table deserializer, buffer-based
  bit reader, string-remap tables (e.g. `M={["'"]="RW+Oe",...}`).

## Toolchain

- `bin/luau --codegen` = executor; `bin/luau-ast` = syntax check;
  `bin/lua5.4` for 5.4-only pieces.
- `scripts/v148_make_runner.py` = generic runner/probe generator (S0-native
  env + stub layer + loadstring hook). Probe mode dumps every DecompressBuffer
  input; final mode replays captured parts.
- `scripts/output_rules.py` = strict regex gate (run on every output).
- `scripts/beautify.py` + `luaq_autorename.py` for readable output.

## Pipeline order for one sample (established)

1. make runner (probe) -> run <=110s -> find loadstring#N with len > 1000 and
   len != sample size (the deob'd VM payload);
2. extract via marker protocol byte-exact -> `bin/luau-ast` SYNTAX-OK;
3. rerun in final/forwarding mode -> `vm finished ok=true` (boot);
4. `output_rules.py` on extracted chunk + report;
5. manual read of head/tail + handlers; commit batch.
