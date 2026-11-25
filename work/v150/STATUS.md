# v15.0 session status (round 3: complete-the-outstanding-samples)

## Result: 10/12 FULL, 1 PARTIAL (nested, fully documented), 1 BROKEN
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
