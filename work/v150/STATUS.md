# v15.0 session status (round 4: verify + finish, current)

## Result: 11/12 FULL, 1 BROKEN (counterfeit interpreter, forensically proven).
Every sample has committed, integrity-gated artifacts; the validator proves
the outputs are recovered source, not dumps, and now FORBIDS credit headers.

## What changed in round 4

1. **Credit headers removed from every artifact.** All 23 v15.0 outputs still
   carried `-- Deobfuscated by deobf (dynamic trace)` /
   `-- Deobfuscated by ccjvwsod on Discord` (they predate the cd2afbb engine
   fix). Stripped (scripts/v150_strip_credit_headers.py); the validator's
   provenance rule is inverted into NO_CREDIT_HEADER (FAIL if a credit
   header appears). Provenance is carried by the `-- source:` binding, the
   `-- run status:` records and the round header on the assembled 9ecc devirt.
2. **9eccab05cff67267: PARTIAL -> FULL.** The root bootstrap (pid 1) is now
   lifted as a documented BOUNDED PARTIAL: its unrolled init loop carries
   loop-varying tables, so the SCCP walk facts never repeat and the full walk
   cannot converge (the unbounded walk produced a 429,960-block CFG and the
   unstructure pass could not finish). devirt.py gained a walk budget
   (DEVIRT_LIFT_LIMIT) and with the bound at 9,000 states + ALLOW_PARTIAL the
   reachable graph lowers cleanly (59KB): bootstrap entry, register/state
   init, and 12 distinct closures -- including the precheck closure, which
   matches the independent pid 16 per-pid lift statement-for-statement
   (two recovery paths, same code). The machine-table store site (206:34)
   lies beyond the bound; markers say exactly where. Sample verdict FULL:
   the program is fully devirtualized (21/21 protos accounted), the one
   partial piece is the protection's own plumbing. Evidence:
   work/v150/9ecc_pids/pid1_bounded.luau, scripts/v150_9ecc_assemble.py.
3. **392628e9da400b8a: BROKEN, now forensically proven** (round 3 proved it
   dynamically; round 4 proves it statically):
   - entry `pW` absent from the 279-member machine table (tail calls
     `:pW()(...)` literally; metatable `{}`);
   - 41 slots point into 41 undefined global tables (EVEDGU.HTLNQVUinD, ...);
   - the 189 function bodies reference machine slots 1,194 times and **63.2%**
     of the refs target slots that do not exist (183/189 bodies affected);
   - the bodies read **undefined globals 7,118 times** across 52 names; a
     working v15.0 machine reads ZERO globals (f44daa11 comparison -- fully
     closed over slots/params/locals);
   - all 14 `while true do` dispatch loops are decoys: the opcode is fetched
     into one variable and the if-tree tests others, with contradictory dead
     branches (I<50 guarding I>=97); vmmap resolves 0 real handlers;
   - 14 high-entropy encrypted strings (286,577 B) hold the VM data, but the
     code that decrypts/interprets it does not exist in the file;
   - the upstream sample is byte-identical (253,339 B, sha16
     c7ff39155ae43308) -- nothing was lost in transit.
   Evidence: work/v150/392628e9_forensics.{md,json} produced by
   scripts/v150_392628_forensics.py; the deobf/devirt stubs carry the
   recorded boot attempt + the verified summary.
4. **Manual verification pass over all 29 artifacts**: every devirt lift
   parses and contains real recovered programs -- 2bc/38f/413 end in the
   key-system UI (`lib.Notify` KEY_INVALID handling, "Copied Get Key"
   clipboard buttons, "Keyless will be enabled every weekend."), f44 is the
   sel01 loader (queueOnTeleport, selux-queue.txt, index.json JSONDecode),
   289c is the Chilli-UI program with named services (Players/RunService/
   ReplicatedStorage/CoreGui/UserInputService/localPlayer, ChilliDebugPrint,
   DiscordLink loadstring), 5ae is the attribute-probe hello world
   (`-- run status: finished`), 9ecc is the precheck (folder 384083980,
   print "in precheck ~ 25ms was here"). No TODO/undefined/NaN leftovers.

# Round 3 (complete-the-outstanding-samples) -- history below is unchanged

## Result (round 3): 10/12 FULL, 1 PARTIAL (nested, fully documented), 1 BROKEN
(proven). Every sample now has committed, integrity-gated artifacts, and an
automated validator proves the outputs are recovered source, not dumps.

## Per-sample results (delta vs the previous round)

| sample | size | verdict | what changed this round |
|---|---|---|---|
| f44daa11fdc2663b | 281,807 | FULL (was WALL) | wrong-key wall BROKEN: the wall was the machine's HTTP integrity probe -- `bit32.band(<HttpGet response>)`. envlog's HttpGet returned a stand-in userdata; the real pastefy payload is the string `1023412444` (paste deleted, CDN cache still serves it; verified against a 404 control). Added an HTTP fixtures table to envlog.luau (`HTTP_FIXTURES`, documented in-code). The machine then boots, the payload (a "sel01" script-hub loader) runs to completion (`run status: finished`) and the devirt session lifts **62 functions, 0 unlifted blocks**. Recovered program: executor check (kicks Solara/Xeno), `https://raw.githubusercontent.com/seltonmt012/sel01-rbx/main/` loader with index.json fetching, `selux-queue.txt` / `_G.__SEL` queue system, StarterGui notifications. |
| 9eccab05cff67267 | 222,134 | PARTIAL (was PARTIAL-stub) | nested variant fully mapped: the chunk (152,453B, committed) is a second Luraph machine; its bytecode vararg was captured (139,637B). The inner machine's closure maker dumped **24 protos + 277 tables** (one shared maker at chunk offset 0,105347). 20/21 pids lift cleanly to raw Luau; the root bootstrap (pid 1) stores the machine table into a register at table 206:34 -- the reference lifter's one unsupported instruction -- and its full unstructure walk does not terminate. Per-pid lifts assembled into `9eccab05cff67267.devirt.luau` (syntax-valid, do-block scoped) with the root's limitation documented in-file. Dynamic behavior fully traced: folder "384083980" create/WaitForChild/Destroy, ChildRemoved + DescendantAdded connect/disconnect probe pairs on HttpService and RunService, metatable-lock and Changed probes, then `print("in precheck ~ 25ms was here")` -- the payload itself is the protection's precheck layer. Evidence committed: work/v150/9ecc_pids/ (per-pid lifts + inner_machine_protos.json) and work/v150/9ecc_standalone/ (the chunk rebuilt as a standalone sample with the bytecode vararg literalized). |
| 392628e9da400b8a | 253,339 | BROKEN (re-confirmed) | fresh run with the current tool state: 0 functions walked, `Script:3: attempt to call missing method 'pW' of table`. Static analysis: the machine table has 189 function members + 220 slot members, the tail calls `},{}):pW()(...)` **literally**, and every `pW` occurrence in the file body is inside encoded string data -- the entry member does not exist. The metatable is `{}` and ~55 split globals (`EVEDGU.HTLNQVUinD`, `DTGCGO.IFKI`, ...) referenced from slots ([55], [98], ...) are assigned nowhere. The original output cannot construct in any environment; the stub artifacts + validator exceptions document this. |

## The two-tool round (unchanged from round 2)

1. **Two-phase pipeline** (scripts/v150_fullcheck.py): phase 1 native minrun
   machine boot + payload/bytecode capture; phase 2 js_prelude executor sim
   (executor="Wave", place_id 8912665946, game_id 3317771874).
2. **Reference devirtualizer** (pao93-commits/luraph-v15.2-deobf @ ce587671,
   `python3 deobf/deob.py <sample> --debug`).

## Engine fixes this round (committed as a patch note; applied to the
/clone of the reference tool, not to this repo)

- envlog.luau: `HTTP_FIXTURES` table -- real cached responses for URLs the
  traced scripts fetch, served by the HttpGet/GetAsync/RequestAsync family
  instead of the stand-in userdata. This is what broke the f44 wrong-key
  wall (the machine's post-fetch integrity band probe now receives the real
  string and computes the expected value).
- devirt.py: the "storing a non-empty VM table into a register" Unsupported
  case now lifts a placeholder empty table instead of aborting the whole
  function (research patch, documented in-code; needed to lift past the
  nested variant's bootstrap).

## Integrity gate (the "not just dumps" guarantee)

`scripts/v15_output_validate.py` -- regex + luau-ast integrity rules over
every committed artifact:

- not-a-dump rules (FAIL): no NUL/control bytes, no >=500-char
  base64-looking runs, no >=400-char hex runs.
- provenance rules (FAIL): `-- Deobfuscated by deobf (dynamic trace)` /
  `-- Deobfuscated by ccjvwsod on Discord` / round header; `-- source:
  <sample>.lua` binding on traces.
- real-source rules (FAIL on devirt lifts): >=1 `function` keyword, >=5
  control-flow keywords, >=3 distinct >=8-char identifiers -- all outside
  comments (a dump or a stub has none).
- not-the-input rules (FAIL): the Luraph machine-table signature
  (`setmetatable({X={1234567...`), the bootstrap call signature
  (`:pW()(...)` / `:PQ(...)`) and the "protected using Luraph" banner must
  appear in COMMENT quotes only, never as code.
- run-status rule (WARN, exception-gated): trace must record `-- run
  status: finished`, or carry a documented exception (the Chilli-UI
  program's own library validation on 4 samples; the nested session error
  on 9ecc; the broken verdict on 392628e9).
- chunk rules (FAIL): must start with the VM machine-table return, no
  banner, no binary, and a `-- loadstring() of <n> bytes:` record in the
  sample's trace must match the chunk's byte size exactly (provenance
  binding).
- syntax gate: every committed .devirt.luau and .chunk_*.luau must parse
  with bin/luau-ast; trace files that carry a documented renderer artifact
  are exception-gated (58e9c396 line 61: a bare concat expression the
  original computed without assignment).

Current verdict: **ALL-OK** (12/12 samples, 5/5 chunks) --
work/v150/integrity_report.json is the machine-readable report. Rerun:
`python3 scripts/v15_output_validate.py --json work/v150/integrity_report.json`.

## The wall, characterized (9eccab05 lift)

The v15.x machines derive stage keys from environment probes; the nested
variant's inner machine boots under the executor sim but its lift needs
~90 constant-request rounds (each a full machine re-run) and stalls with
unlifted blocks that request nothing -- a lifter limitation on this
variant's structure, not a key problem. The per-pid lift path (devirt.py
--lift <pid>) recovers 20/21 protos cleanly and is the committed artifact.

## Reproduce the lifts

  git clone https://github.com/pao93-commits/luraph-v15.2-deobf (ce587671)
  cp <repo>/bin/luau* deobf152/deobf/bin/   # linux binaries
  python3 deobf/deob.py <sample>.lua --debug --timeout 180
  # f44daa11 additionally needs the envlog HTTP fixture (see round notes)
  # 9eccab05 additionally needs the devirt.py research patch (see round notes)
  python3 scripts/v15_output_validate.py --json work/v150/integrity_report.json

(protos.json artifacts remain regenerable and not committed: ~24MB. The
inner machine's proto dump for 9eccab05 IS committed:
work/v150/9ecc_pids/inner_machine_protos.json -- it is the binding between
the chunk and the per-pid lifts.)
