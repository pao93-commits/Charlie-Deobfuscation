# v14.4 Round Status

Corpus: 21 samples (`Luraph/v14.4`), fetched byte-exact (sha-verified).

NEW SUPPORT: v14.4 complete -- 21/21 integrity R1-R8 PASS, 20/21 pretty
SYNTAX-OK (one goto-dispatch VM unparseable by Luau, see below), every boot
bounded <1s. 13 versions now supported.

## Family map

8 shape-F loader chains (decoded VM chunks captured byte-exact via the
global loadstring wrap, all boot standalone):
2609c0ab 75675B / 29187a6c 108552B / 37b8b9b1+721da9ae 113344B (twins) /
75f41cbc 108552B / a6656682 339136B / e3ce4df4+2af311a7 458639B (twins,
program-phase stop = "attempt to modify a readonly table", boot PASS).

13 shape-B table-literal VMs (banner-stripped, entries :eW/:nm/:rW/:MD/:LY/
:mJ/:K2/:jS/:tB/:AW/:Ez/:NP), all VM-FINISHED ok=true ret=function.

## NEW: goto-dispatch VM support (dfd32e022849228b)

dfd32e02's VM dispatches via goto/labels -- Luau DELIBERATELY has no goto
("Incomplete statement"), so bin/luau-ast segfaults and bin/luau cannot
load it. The sample is VALID Lua 5.4 (verified). Solution: a Lua 5.4 boot
harness (`scripts/v14x_boot54_harness.lua`) with:
* a bit32 shim built on 5.4's native integer operators (32-bit masked
  band/bor/bxor/bnot/lshift/rshift);
* getfenv/setfenv shims (removed in 5.4; the VM's env-introspection slots
  need them);
* an env-table load (`load(SRC, SRC, "t", E)`).
Result: VMT-OK entry=:AW, VM-FINISHED ok=true ret=function, BOOT-OK.
Integrity R2 falls back to `lua5.4 loadfile` for such chunks (flagged via
syntax_engine). The pretty render is skipped for this chunk (Luau cannot
parse goto); the readable artifact = the banner-stripped chunk itself.

## Integrity notes

* e3ce4df4/2af311a7 (twins): program phase stops at a readonly-table write
  (a CLI-env divergence); boot evidence unaffected.
* a6656682: the first capture attempt silently failed (pre-makedirs-fix
  state); re-captured byte-exact 339136B.
