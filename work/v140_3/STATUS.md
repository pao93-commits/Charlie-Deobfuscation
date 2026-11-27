# v14.0.3 Round Status

Corpus: 19 samples (`Luraph/v14.0.3`), fetched byte-exact (sha-verified).

NEW SUPPORT: v14.0.3 complete -- 19/19 integrity R1-R8 PASS, 19/19 pretty
SYNTAX-OK, every boot bounded <1s (FAST-DECODE RULE holds). 11 versions now
supported.

## Shapes

* shape E (15 samples): wrapped-function VMs `return(function(...)BODY end)
  (ARG-TABLE)(...);` -- banner-stripped artifacts, boot = shape-E deferral
  (drop trailing `(...)`), boot call returns the program entry function.
* shape F (4 samples: 572f6b7e, 1e5f4519, 7c6c1049, ec601898): LOADER chains
  `...does your environment support load/loadstring?)");return X;end)()(...)`
  -- the quiet run captures the DECODED VM CHUNK byte-exact via the global
  loadstring wrap (152877B / 174220B / 257700B / 257700B) + a small nested
  runtime payload (~2.9KB); the decoded chunks boot standalone via the
  shape-E deferral (no buffer contract -> R8 n/a).
* shape G (1 sample: e079018d): plain top-level Roblox script with a
  `",...);` call tail (arg table + chunk varargs).

## Dead remote dependencies (2 samples)

636ef1e9 and e079018d embed `loadstring(game:HttpGet('https://raw.
githubusercontent.com/Tesker-103/Pythonincog.github.io/refs/heads/Maiin/
Java'))()` -- the upstream script is DELETED (HTTP 404; verified by fetch).
The VM/script cannot run anywhere today. The boot harness gained
`V15X_GAME_SHIM=1`: game = UNIV-style self-returning table with HttpGet
returning "" (dead-dependency neutralization), plus script/workspace UNIV
and a require shim. Results:

* 636ef1e9: BOOT-PASS (VMT-BOOTED, program entry returned);
* e079018d: BOOT-PASS -- the WHOLE script ran to completion and printed its
  own success banner: `Kiosk successfully booted` (VMT-BOOTED type=nil =
  program ran to completion; the harness now records clean nil returns as
  BOOT-OK for plain-script tails).

The dead payload was saved as evidence (404 body; original runtime payload
captures for 2385cb8d and 43bce581 = 2930B/2928B nested scripts in
evidence/).

## Tooling

* boot harness: shapes F (loader chains), G (varargs tails), nil-return
  completion, V15X_GAME_SHIM knob (UNIV game + HttpGet-neutralization +
  script/workspace + require).
* integrity: TAIL_F + TAIL_G, R8 n/a when no buffer contract observed.
