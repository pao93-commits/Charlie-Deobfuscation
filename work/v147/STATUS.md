# v14.7 session status (this round)

## Wins

1. **68df8a04 RUNS TO COMPLETION (`ok=true`, rc=0)** — second fully-working
   sample after 0e656c33 (batch 1). It is the inline (non-VM) sUNC
   environment-test family. Fixes that landed it:
   - `game.Players.LocalPlayer.Name` must be a real STRING (the payload
     derives values from the player name; a stub triggered the
     "name dtc [ripped from apt]" name-detection tamper error).
   - Full UNC/sUNC executor API surface whitelisted (restorefunction,
     hookmetatable, getreg, getrenv, getgc, isexecutorclosure, fire*,
     rconsole*, setfpscap, thread identity, file API...). Each missing API
     triggered a "sUNc detection [rblx]" deliberate error.
2. **Trap robustness**: the S0 `__index` trap now uses captured upvalues
   (safepcall/safeprint/safetostring/saferawset). The trap body previously
   re-entered itself through global `pcall`/`print` lookups and crashed with
   "C stack overflow" during setup.
3. **Tooling**:
   - `v147_decode_payload.py`: name-agnostic OFFLINE payload decode (runs the
     sample's own bootstrap under bin/luau with loadstring replaced by a
     capturing global). Verified byte-identical with runtime captures.
   - `v147_triage.py`: 25-second classification (DECOMP(n) / SELFDECODING /
     VM-JUNK).
   - `fetch_v147_subset.py`: random subset fetcher (size band).
   - VM trace: generalized vm-entry deferral (any `}):X();` tail), TOTAL /
     HEARTBEAT call counters, jump-table + opcode-table + register dumps via
     source injection (probe mode only).

## Corpus triage (43 samples classified)

- ~90% VM-tier: bootstrap (base85 + arithmetic-coded LZ or
  EncodingService:DecompressBuffer zstd) -> loadstring VM payload
  (`local d=...; return({...138 methods...}):ENTRY();`) -> interpreter
  dispatch loop -> **inner bytecode loop that never exits**.
- 1 inline-sUNC (68df8a04, RUNS FULLY).
- 1 truncated upstream (2d67b51f, skip policy).
- 47c3c5af: Lua 5.3/5.4 dialect (`>>` operator), parses under bin/lua5.4.

## The inner loop (open issue)

- Program is exactly 73 slots; halt-jumps at slots 34/67 target out-of-range
  178/157 (halt-by-jump-into-pcall design).
- The dispatch cycles C=7..71 executing 3.6 BILLION+ iterations in 30 min
  (~2M iters/s traced) with NO monotonic counter in the observed registers
  (values cycle bit patterns 32/64/40/16/4/2/8).
- Eliminated causes (clean solo tests): decode sweep, S0 prepop visibility,
  _G->S0, vm-entry deferral, batch-2 FIELDS/behaviors (batch-1-exact runner
  storms identically), codegen (47x on synthetic loops but no effect here),
  getfenv-hiding (Roblox removed getfenv in 2022), metamethod-unsafe key
  logging.
- The ONLY config that ever halted the loop: probe mode WITH a depth guard
  on the trap (nil at depth>=2) — a FALSE halt (the guard breaks legitimate
  nested trap reads). Guard removed.
- Working hypotheses: (a) payloads are infinite game-loop scripts
  (miner/flooder class) where non-termination is CORRECT behavior and the
  dispatch loop is the script's main loop spinning because our task.wait
  returns instantly instead of actually yielding; (b) a condition-locked
  punishment loop. Dual 4-hour bound tests are running on 0e656c33 and
  3221bf7b to discriminate.

## Next session openers

1. Check the 4h bound-test outputs (/tmp/longhault_0e656.txt,
   /tmp/longhault_3221.txt — note: /tmp dies with the sandbox; re-run the
   finals instead, they are in work/v147/runs/).
2. If the loop is the script's main loop: criterion change — success =
   "payload reaches its main loop" (detect via sustained dispatch activity +
   no error) instead of "payload returns".
3. Decode the >=87 opcode tree statically (dispatch tree at OQ lines
   ~500-1500 in work/v147/3221_vm_pretty.lua) to read the loop's exit
   condition directly.
4. More triage: only ~1 in 40 random samples is non-VM; if criterion (2) is
   adopted, VM-tier samples count as RUNNING.

## Round results (sandbox session after the 4h tests died with /tmp)

1. Constraint learned: the sandbox kills background processes between tool
   calls — every long run must fit inside ONE shell call (<=10 min). Pairs
   of finals run via `(A & B & wait)`; solo when rate matters.
2. All 8 remaining DECOMP-family finals classified at 230-240s, solo/paired:
   00fb1d53, 10b74ce5, 2d543049, 32034263, 41b558f1, 45497178, db7f682e
   (plus 3221bf7b from the prior round) — ALL silent storms (0 bytes of
   output, EXIT=124, zero env/stub activity during the storm). Combined
   with the earlier trace evidence (no monotonic counter, cycling register
   bit patterns, no stub calls under c%%2000 logging), criterion-2
   ("reaches main loop") is REJECTED: a real main loop would touch the
   environment; these never do. The storm is junk-class (bounded-huge or
   infinite-by-design), not a live game loop.
3. 031e16cd triaged: VM-JUNK (same storm class).
4. 47c3c5af dialect RESOLVED: the outer bootstrap parses and runs under
   bin/luau fine (the old "no >> in Luau" note was stale for this build).
   The 73,685-byte VM payload fails to load under Luau with TWO dialect
   gaps: native bitwise operators (>>, &, <<) and C99 hexfloat literals
   (0x1.4cP7 -> 166.0). bin/lua5.4 (5.4.6, prior-session build) handles
   BOTH natively (verified: 6>>2=1, 5&3=1, 0x1.4cP7=166.0) and load()
   accepts an env argument (mode "t", env table) — so a Lua 5.4 runner
   port (load-with-env instead of getfenv/setfenv) is the path for this
   sample; its payload is still VM-tier (`:X()` entry) so completion odds
   match the storm statistics.
5. Success tally unchanged: 0e656c33 + 68df8a04 complete (ok=true); 1 more
   needed. Plan: (a) port the runner to bin/lua5.4 for the dialect family,
   (b) fetch+triage fresh random samples hunting inline/bounded-VM ones
   (0e656c33 proves VM-tier CAN complete when its padding is bounded).

## WIN: success #3 -- GOAL MET (01385d4abb32dd0a runs fully)

- Fetched 8 fresh samples; triage: 4 DECOMP, 3 VM-JUNK, **1 SELFDECODING
  (01385d4a)** -- the same inline sUNC environment-test family as 68df8a04.
- First run: `sUNC detection [1]` deliberate tamper error after the
  game.Players/LocalPlayer reads; the LAST global read before the error was
  `compile` -- the sUNC check #1 requires the `compile` global to exist.
  Two-part fix in scripts/v147_make_runner.py: BEHAVIOR["compile"] (real
  compiler: loadstring(src, name) preserving (f, e) returns) + `compile =
  true` in ROBLOX_GLOBALS (the trap's global-read path consults the
  whitelist, not BEHAVIOR -- a BEHAVIOR entry alone is unreachable for
  global reads).
- After the fix: the full sUNC environment test executes (200+ additional
  API/global reads logged, all tolerated) and **payload finished ok=true,
  RESULT OK (rc=0)**.
- v14.7 tally: **3 random samples run end-to-end unattended**
  (0e656c33, 68df8a04, 01385d4a) -- the session goal is reached.
- Reusable finding for future rounds: the sUNC-family checks are ordered;
  each missing executor API aborts with "sUNC detection [N]"/"[rblx]" where
  N points at the check whose LAST-read global is the missing API. Whitelist
  the global (ROBLOX_GLOBALS) AND give it a sane BEHAVIOR.
