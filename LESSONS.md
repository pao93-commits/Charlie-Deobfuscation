# LESSONS (read at the start of every turn)

## HARD RULES (user-mandated, never violate)

1. **FAST-DECODE RULE (anti-tamper detector)**: decode is ALWAYS fast on normal
   runs (v14.9 = <100s for the full self-deob lifecycle). If a run takes a long
   time (e.g. ~540s / hundreds of seconds for a 212KB sample), SOMETHING IS
   WRONG — almost certainly the instrumentation (marker injection, env vars,
   deferred-entry modification) triggered a Luraph ANTI-TAMPER response that
   burns billions of decoy iterations instead of doing real work.
   => Treat slow decode as a FAILURE SIGNAL, not normal behavior:
      - stop the run, do not wait it out;
      - switch to a QUIET runner (minimal footprint, no markers, no env vars);
      - classify the anti-tamper loop's code as DECOY and strip it from output
        while preserving real code;
      - re-run: decode must return to "fast" (<~100s class) to count as PASS.
      - NEVER report a slow run as success; never wait for a multi-minute run.

2. **NO .deobf vs .devirt EXPLANATIONS**: user has heard them; stop explaining.
   Produce ONE readable output per sample; do not discuss file-length diffs.

3. **OUTPUT = READABLE CODE**: every committed output must be human-readable
   deobfuscated Lua, same quality as previous versions' outputs. Not dumps,
   not VM-tied spaghetti. No "deobfuscated by ..." headers anywhere.

4. **3-3-3 RULE**: process in batches of 3; per sample 3 manual checks
   (bin/luau-ast syntax OK, boot ok=true, byte-exact block); commit after
   every batch; push origin master:main regularly.

5. **REGEX INTEGRITY RULES**: declared loadstring length == actual byte length;
   tail `}):X();` present; "Luraph" markers present where expected; output
   non-blank and not a raw dump. Apply to v14.7–v14.9 back-catalog AND v15.1.

6. **TOKEN SAFETY**: PAT lives in /home/z/my-project/luraph-deob/.env (TOKEN=...).
   Never print, never pass via argv/URL. Use headers / credential scripts only.

7. **ENV LIMITS**: background processes get killed => foreground timed runs
   only; fit in ~115s windows (or a single <=560s call when unavoidable, but
   prefer bounded short runs). v14.9-class samples decode in <100s — anything
   slower is a bug per Rule 1.

## PROCESS LESSONS (bug history — do not regress)

8. LOADSTRING_SRC slicing: source starts at offset b2+2 (after final `\1`);
   b2+1 is the known off-by-one (extra \1 in front, last byte dropped).

9. Runner result forwarding: deferred VM entry must forward results via
   `table.unpack(rvp, 2, rvp.n)` (RETURN_RESULTS), else the outer chain fails
   "attempt to call a nil value". But keep the footprint minimal (Rule 1).

10. Extraction/idempotency: FORCE_RERUN=1 for re-runs; re-extract instead of
    reusing stale chunks; verify with bin/luau-ast before committing.

11. Post-entry "junk storm" phases (z/M/C/v, R/W/v constant-arg 10M+ call
    phases) are DECOY behavior — they are not real work; do not try to wait
    them out, classify and strip.

## STANDING FIX LIST (open, from user)

12. Fix devirt + envlog errors (find and fix all bugs).
13. Auto-rename must be BROADER: functions etc., not just variables.
14. Back-catalog re-test: v14.7–v14.9 outputs against regex integrity rules.
15. v15.0 corpus: check whether any outputs exist; if not, process after v15.1.

## CURRENT GOAL

16. v15.1 corpus: EVERY sample devirtualized to readable code, verified
    manually (3 checks) + regex rules, decoy/anti-tamper code removed with
    preservation verified, ALL samples succeed, commit per batch of 3.
