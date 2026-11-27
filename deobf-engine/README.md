# Vendored Luraph v14.x/v15 deobfuscator engine

Upstream: https://github.com/Tweety0ff/luraph-v15-v14.x-deobfuscator
(Deobfuscator/deobf package; also mirrored at larpcorrupt/...). Vendored here
because the session sandbox drops un-tracked paths, and our GitHub token can
only write to this repo -- upstream fixes therefore live in this folder.

Run it exactly like upstream:

    python3 deobf-engine/deob.py <sample.lua>                    # full pipeline
    python3 deobf-engine/deob.py <sample.lua> --detect           # fingerprint only
    python3 deobf-engine/deob.py <sample.lua> --debug            # all intermediates
    python3 deobf-engine/deob.py <sample.lua> --trace-fallback   # trace when lift fails

`bin/luau` + `bin/luau-ast` are the Linux builds this engine needs
(luau 0.739 with the writable vector metatable; rebuild with
`python3 deobf-engine/build_luau.py`).

## Files it produces

| file | what it is |
| --- | --- |
| `<name>.deobf.luau` | the **behaviour trace**: everything the script actually did during the harness run, rendered back to readable Luau (tidy/fold). Only executed code paths appear, so loops that ran N times are unrolled N times. |
| `<name>.devirt.luau` | the **lifted VM output** (devirtualization): the payload source reconstructed statically from the captured VM protos. Includes code that never ran at runtime (untaken branches, junk paths), so it can be *longer* than the trace -- or *shorter*, when the trace's unrolled repeats fold back into one loop the lifter sees as a single loop body. |
| `<name>.semantic.luau` | compact trace-assisted payload reconstruction (used when the static lift resolves only bootstrap/runtime scaffolding) |
| `<name>.loadstring_recovered.lua` | the deepest runtime-intercepted loadstring payload (fallback when the VM tier cannot be lifted) |
| `<name>.protos.json` | captured VM prototypes (input to the lifter) |

In non-debug mode one result file is copied to `<input folder>/output/<input
name>`; which artifact wins is decided per family (lift > semantic >
recovered payload > trace).

## Fixes applied vs upstream (2026-11-26)

1. `obfuscators/__init__.py`: the three v14.x plugins were never registered
   -- `deob.py --detect` answered "unknown obfuscator" for every v14.7/14.8/14.9
   sample. Registered (exact-match detection still wins over the 0.15
   fallbacks).
2. `deob.py`: plugin argparse groups now deduplicate options (the three v14
   engines share `--no-hooks/--max-runs/--devirt-rounds`; registration used to
   crash with "conflicting option string"), and `--trace-fallback` exists as a
   real flag (both drivers recommend it in their error message; it previously
   did not exist outside the stale `bin/` copy).
3. Header/comment removal (deliverables are payload-only now):
   `Job.credit_header()` (ad banner), `traceout.header()` ("-- yeah this ran
   at runtime..." banner), the `-- Recovered from runtime-intercepted
   loadstring()` banner in all three drivers, tidy's preamble note and the
   `-- yeah this is gonna be shit ig` line that used to REPLACE the whole
   folded body (a bug, not just a joke).
4. `envlog.luau` fidelity: string and bool properties are served as REAL Lua
   values instead of proxy children. `game.Players.LocalPlayer.Name` answered
   `type()=="string"` through the wrapper but failed native `==`, `#` and
   `string.byte` (it was a table), which is exactly what Luraph's
   `name dtc [ripped from apt]` tamper detects -- the inline sUNC environment
   test aborted there. With the fix the sUNC samples run to completion.
   Instance `.Name` defaults to the class name (Roblox behaviour);
   `LocalPlayer.Name` = "Runner", `DisplayName` = "runner" (fixed plausible
   account strings for the name-dtc hash). Bool props default false except
   {Enabled, Visible, Active, CanCollide} = true. (ONE new top-level local:
   envlog sits at Luau's 200-register compile limit.)
5. `envlog.luau` trace note: the "-- non-standard globals touched" line
   escaped raw control bytes as %XX (traces used to contain 0x10/0x1a/...),
   and `table.insert(list, gsub(...))` no longer mistakes gsub's count return
   for a table position.
6. Auto-rename broadened (trace pass, `tidy.name_instances`): generic locals
   (`resultN`, `argN`, `valueN`, `fnN`, `v`, `connN`, `threadN`, `helperN`,
   `tblN`) are renamed from the call that made them --
   `GetService("Players")` -> Players, `WaitForChild/FindFirstChild/...` ->
   camel(arg), `FindFirstChildOfClass("Humanoid")` -> Humanoid,
   `HttpGet(url)` -> repo name, `task.spawn/defer`, `coroutine.*` -> thread,
   `Connect/Once` -> connection, `FireServer/InvokeServer` -> response; and
   `Instance.new("Cls")` without a later `.Name =` assignment takes the class
   name. Meaningful script names are never touched (only the generic
   fallbacks are renamed).
7. Auto-rename broadened (devirtualized pass, `names.py`): a local that holds
   a function and is passed to `x.<Signal>:Connect(...)` is named
   `on<Signal>` (was: `fn`); inline Connect callbacks keep their
   SIGNAL_PARAMS parameter names as before.

## Known limitations (family-inherent, not bugs)

- v14.7/14.8/14.9 VM-tier "junk storm" payloads never expose liftable
  functions inside the run budget; the engine then falls back to the
  intercepted loadstring payload or the behaviour trace (same conclusion our
  own v14.x pipeline reached: work/v147..v149/STATUS.md).
- The behaviour trace lacks untaken branches (by definition); the devirt
  output includes them but can carry unresolved-state error stubs when the
  lift is partial.
