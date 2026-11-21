"""
Luraph v14.7 pipeline (see LURAPH.md).

The protected script runs in the fake environment with every VM closure
instrumented (patch_entries). Checks that cannot be emulated exactly end in
a trap that corrupts the bytecode; the runtime reports which function made
that call and the script runs again with that function turned into a no-op.
Loadstring'd VM chunks are instrumented the same way and passed back.
Then the captured protos are lifted (devirt.py), with constant rounds for
code that never ran.
"""
import json
import os
import re
import subprocess
import sys
import time
from pathlib import Path

import harness
import traceout as trace

HERE = os.path.dirname(os.path.abspath(__file__))
MAX_RERUNS = 12
SPIN_CHECKS = 128   # watchdog checks (2^20 VM steps each) without environment access = endless loop


def _mask_luau_literals(src):
    """Mask Lua short/long strings and comments with same-length placeholders
    so loop-head regexes cannot match inside them. Returns (masked, table of
    (start, original) spans). Masking is in-memory only; _unmask restores."""
    spans = []
    out = list(src)
    i, n = 0, len(src)
    LONG_OPEN = re.compile(r"\[(=*)\[")
    while i < n:
        c = src[i]
        two = src[i:i + 2]
        if two == "--":
            m = LONG_OPEN.match(src, i + 2)
            if m:  # long comment --[[ ... ]] / --[==[ ... ]==]
                close = "]" + m.group(1) + "]"
                j = src.find(close, m.end())
                j = n if j < 0 else j + len(close)
            else:  # line comment
                j = src.find("\n", i)
                j = n if j < 0 else j  # keep the newline itself unmasked
            spans.append((i, src[i:j]))
            for k in range(i, j):
                out[k] = "\x01"
            i = j
            continue
        if c in "\"'":
            j = i + 1
            while j < n:
                if src[j] == "\\":
                    j += 2
                    continue
                if src[j] == c or src[j] == "\n":
                    j += 1
                    break
                j += 1
            spans.append((i, src[i:j]))
            for k in range(i, j):
                out[k] = "\x01"
            i = j
            continue
        if c == "[":
            m = LONG_OPEN.match(src, i)
            if m:  # long string [[ ... ]] / [=[ ... ]=]
                close = "]" + m.group(1) + "]"
                j = src.find(close, m.end())
                j = n if j < 0 else j + len(close)
                spans.append((i, src[i:j]))
                for k in range(i, j):
                    out[k] = "\x01"
                i = j
                continue
        i += 1
    return "".join(out), spans


def _unmask_luau_literals(masked, spans):
    """Restore masked regions. Regex insertions between masking and here shift
    absolute offsets, so spans cannot be restored by position; instead the
    placeholders form same-length runs of the mask byte in source order —
    substitute run k with spans[k] (all substitutions are length-preserving,
    so later runs stay aligned)."""
    if not spans:
        return masked
    out = []
    i, n, k = 0, len(masked), 0
    while i < n:
        if masked[i] == "\x01":
            j = i
            while j < n and masked[j] == "\x01":
                j += 1
            if k >= len(spans) or (j - i) != len(spans[k][1]):
                raise ValueError("spin mask restore mismatch: run %d (%d bytes) vs span %d (%d bytes)"
                                 % (k, j - i, k, len(spans[k][1]) if k < len(spans) else -1))
            out.append(spans[k][1])
            k += 1
            i = j
        else:
            out.append(masked[i])
            i += 1
    if k != len(spans):
        raise ValueError("spin mask restore mismatch: %d spans, %d runs restored" % (len(spans), k))
    return "".join(out)


def _find_head_do(s, i):
    """Index just past the loop head's depth-0 `do` keyword at/after i, or -1.

    Tracks (), [], {} depth: the head's `do` is the first one at depth 0
    (e.g. `while f(a, b) do`, `for N, i in b do`, `while (x or (y)) do`).
    `do` as a prefix/suffix of an identifier (`do_x`, `countdown`) is skipped
    by the word-boundary checks. A depth-0 `;` before any `do` means the
    head is malformed (or the keyword was not a loop head): bail, no patch.
    Strings/comments are masked by the caller, so no literal can confuse
    the scan."""
    n = len(s)
    depth = 0
    j = i
    while j < n:
        c = s[j]
        if c in "([{":
            depth += 1
        elif c in ")]}":
            depth -= 1
            if depth < 0:
                return -1
        elif depth == 0:
            if c == ";":
                return -1
            if (c == "d" and s.startswith("do", j)
                    and (j == 0 or s[j - 1] not in _IDCHAR)
                    and (j + 2 >= n or s[j + 2] not in _IDCHAR)):
                return j + 2
        j += 1
    return -1


_IDCHAR = frozenset("abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_")


def _patch_while_for_heads(masked, spin):
    """Insert the spin counter after EVERY while/for loop head's `do`.

    Shape-independent (inc.15, 2026-09-28 — completes Sable's Fix A: the
    regex shapes missed table-index conditions (`while D[13]do`),
    arithmetic/constant conditions (`while -226+115/22 do` — the
    constant-truthy spin family) and generic-for heads (`for N, i in b
    do`); 06b17c89's chunk spun invisibly through 73 such heads). The
    keywords are reserved words and literals are masked, so every keyword
    match is a genuine loop head."""
    out = []
    n = len(masked)
    i = 0
    while i < n:
        c = masked[i]
        if c == "w" and masked.startswith("while", i) \
                and (i == 0 or masked[i - 1] not in _IDCHAR) \
                and (i + 5 >= n or masked[i + 5] not in _IDCHAR):
            kw_end = i + 5
        elif c == "f" and masked.startswith("for", i) \
                and (i == 0 or masked[i - 1] not in _IDCHAR) \
                and (i + 3 >= n or masked[i + 3] not in _IDCHAR):
            kw_end = i + 3
        else:
            out.append(c)
            i += 1
            continue
        j = _find_head_do(masked, kw_end)
        if j >= 0:
            out.append(masked[i:j])
            out.append(" " + spin)
            i = j
        else:  # malformed head (or `for` used as an upvalue name etc.): keep verbatim
            out.append(masked[i:kw_end])
            i = kw_end
    return "".join(out)


def patch_spin(src):
    """Spin watchdog (envlog's --cfg spin): every VM dispatch loop head counts
    steps in __SPIN.n and calls __SPIN.f() every __SPIN.step of them. Table
    operations only, plus that rare call (no locals: see patch_entries).

    General head coverage (2026-09-28, Sable — root-caused on the v14.7
    corpus: the old dispatch-shape regexes missed 33/126 loop heads in a
    recovered run-2 chunk; register-vs-register dispatch
    (`if M[37]==M[34]then`) and negated/parenthesized conditions
    (`if not(Q<=17.0)then`) evaded them, so those spins stayed invisible to
    the watchdog and the run burned to the stall/timeout detector instead).
    Strings and comments are masked during matching, so a `while true do`
    inside a string literal can never be patched. The counter stays
    semantically inert (table ops + the one watchdog call).

    Completion (2026-09-28, Super Z inc.15 — 06b17c89 root cause): Fix A's
    four regex shapes still missed table-index conditions, arithmetic /
    constant conditions and generic-for heads (73/191 heads of the
    06b17c89 run-3 chunk; the spinning region had zero instrumented
    points, so the heartbeat stopped and the harness stall detector
    killed the run before the envlog watchdog could attribute anything).
    `while`/`for` heads are now matched by a depth-aware scanner
    (`_patch_while_for_heads`): every keyword, any condition form, the
    insertion after the head's first depth-0 `do` — no shape can evade.
    `repeat` keeps the keyword-level rule (the insertion sits at the body
    start, so it runs once per iteration)."""
    spin = "__SPIN.n=__SPIN.n+1;if __SPIN.n>=__SPIN.step then __SPIN.f()end;"
    masked, spans = _mask_luau_literals(src)
    # EVERY `repeat` head (v14 flattens dispatchers into `repeat ... until`).
    masked = re.sub(r"\brepeat\b", lambda m: m.group(0) + " " + spin, masked)
    # EVERY `while` / `for` head, ANY condition shape (depth-aware scanner).
    masked = _patch_while_for_heads(masked, spin)
    return _unmask_luau_literals(masked, spans)


def patch_chunk(src, tmpdir):
    """Instrument a loadstring'd VM chunk like the main script."""
    path = os.path.join(tmpdir, "_chunk_%s.luau" % harness.chunk_key(src))
    with open(path, "w", encoding="latin-1", newline="") as f:
        f.write(src)
    try:
        return patch_entries(src, path)
    except Exception as e:  # not parseable by luau-ast: run it as is
        print("[!] could not instrument chunk (%s)" % e, file=sys.stderr)
        return src
    finally:
        os.remove(path)


def _fn_body_starts(root):
    """(line, col) of every AstExprFunction body's first statement.

    Bodies with no statements are skipped (an empty function cannot spin).
    Used by patch_entries to give every closure the spin counter even when
    the dispatcher mapper did not select it (the ~XX family dispatches by
    tail-call chains — no loop heads, no dispatchers: 06b17c89's decode
    spun invisibly through 139 unhooked closures at 100% CPU)."""
    from obfuscators.luraph_v14_7 import vmmap
    out = []

    def walk(n):
        if isinstance(n, dict):
            if n.get("type") == "AstExprFunction":
                body = n.get("body", {}).get("body", [])
                if body:
                    l1, c1, _, _ = vmmap.loc(body[0])
                    out.append((l1, c1))
            for v in n.values():
                walk(v)
        elif isinstance(n, list):
            for v in n:
                walk(v)

    walk(root)
    return out


def patch_entries(source, path):
    """Give every VM closure an entry hook. It only uses table operations (no
    calls, no locals), so the stack looks exactly as it would without it: it numbers
    protos in first-entry order, logs recent entries and returns early for the
    protos listed in __SKIPP."""
    from obfuscators.luraph_v14_7 import vmmap
    root = vmmap.load_ast(path)
    lines = source.split("\n")
    edits = []
    entries = vmmap.closure_entries(root)
    for l1, c1, pv in entries:
        # no locals: they would enlarge every VM frame, and Luraph mixes the
        # depth its stack-overflow probe reaches into its decryption keys.
        # __PLAST[pid] = entry number of the latest entry of that proto (it
        # tells invocations apart when statements are attributed to protos)
        # Spin counter (inc.15 2026-09-28): the ~XX family dispatches by
        # RECURSIVE/THREADED handler calls (no loop head anywhere), so a hot
        # call chain could burn 100% CPU with the heartbeat silent and the
        # run died at the harness stall kill (everything lost) instead of
        # the envlog watchdog abort (trace kept + SPINTRIG attribution via
        # the __ENT ring these hooks already maintain). Same inert form as
        # the loop-head checks: table ops + the one rare call, no locals;
        # guarded so spin-off runs (DEOB_SPIN_LATE) are unaffected.
        k = "(%s or __PID)" % pv
        # Goshawk 2026-09-28 (R24-announced): __PID is BOUNDED. A closure-factory
        # payload (fresh proto table per call) used to add one __PID/__PLAST
        # entry PER CALL - linear, ungated by every statement cap (these inserts
        # are raw code, not emits) - and OOM-killed the harness (0479cd0b run 2:
        # linear +20 MB/s to 2.3 GB). Beyond the cap, new pids run uncaptured
        # but UNSKIPPED: behavior unchanged, only the record stops.
        edits.append((l1, c1, ("if not __PID[{k}] then if __PID.n<(__PID.max or 20000) then __PID.n=__PID.n+1;__PID[{k}]=__PID.n;else __PID[{k}]=0;end;end;"
                               "__ENT.n=__ENT.n+1;__ENT[__ENT.n%64]=__PID[{k}];__PLAST[__PID[{k}]]=__ENT.n;"
                               "if __SKIPP[__PID[{k}]] then return end;"
                               "if __SPIN then __SPIN.n=__SPIN.n+1;if __SPIN.n>=__SPIN.step then __SPIN.f()end;end;").format(k=k)))
    # Function-body spin counters for every closure the dispatcher mapper did
    # NOT hook (inc.15 2026-09-28): the ~XX family's threaded dispatch is a
    # tail-call chain — no loop heads (patch_spin cannot see it) and no
    # recognized dispatchers (closure_entries skipped 139/151 closures of
    # 06b17c89's chunk). The counter is inert (guarded: table ops + the one
    # rare call, no locals) and changes no pid/maker capture semantics — it
    # only keeps the heartbeat alive and lets the envlog watchdog ABORT
    # cleanly (trace + dump kept) instead of the harness stall kill losing
    # everything. Hooked body starts already carry the counter above.
    fn_spin = "if __SPIN then __SPIN.n=__SPIN.n+1;if __SPIN.n>=__SPIN.step then __SPIN.f()end;end;"
    taken = {(l, c) for (l, c, _code) in edits}
    fn_starts = _fn_body_starts(root)
    for l1, c1 in fn_starts:
        if (l1, c1) not in taken:
            edits.append((l1, c1, fn_spin))
    # closure -> proto, recorded where the closure is made (not per call), so
    # the runtime can map the functions on the Lua stack back to protos
    tag = harness.chunk_key(source)
    makers = vmmap.maker_info(root)
    if os.environ.get("DEVIRT_DEBUG"):
        print("[*] v14.x mapper: %d dispatcher(s), %d entry hook(s), %d maker(s), %d fn-body spin(s)" %
              (len(vmmap.find_dispatchers(root)), len(entries), len(makers), len(edits) - len(entries)), file=sys.stderr)
    if not makers:
        print("[!] v14.x mapper found dispatch code but no closure makers; devirtualization capture may be incomplete",
              file=sys.stderr)
    repls = []
    for info in makers:
        pv = info["proto"]
        cap = "".join("__PA[%s].%s=%s;" % (pv, nm, nm) for nm in info["captures"])
        # v14.x factories may close over locals from the surrounding initializer.
        # Capture those too so devirt can reconstruct the maker's parent Scope.
        cap += "".join("__PA[%s].%s=%s;" % (pv, env["field"], env["name"])
                       for env in info.get("outer_env", ()))
        if info.get("binding") == "return":
            # `return function(...)...end` factory: rewrite the return site to
            # `local __MKR=function...end;<hook>;return __MKR` so the hook can
            # reference the closure value (no local binding exists).
            (l1, c1), (l2, c2) = info["at"], info["end_at"]
            repls.append((l1, c1, "return", "local __MKR="))
            code = (" __PF[__MKR]=%s;if __PA and not __PA[%s] then __PA[%s]={};__PA.n=__PA.n+1;"
                    "__PA[%s].__seq=__PA.n;__PA[%s].__maker=\"%s@%d,%d\";__PK[%s]=__MKR;%s end;return __MKR "
                    % (info.get("pf_key", pv), pv, pv, pv, pv, tag, l1, c1,
                       info.get("pf_key", pv), cap))
            edits.append((l2, c2, code))
        else:
            (l2, c2), var = info["at"], info["var"]
            code = " __PF[%s]=%s " % (var, info.get("pf_key", pv))
            # devirtualizer capture: once per proto, the maker-level values the VM
            # closure uses (operand arrays, constants, helpers). Table operations
            # only, like the entry hook; runs where the closure is made, not per call.
            # __PK: one closure per proto, for calls the devirtualizer asks the
            # runtime to evaluate (LPH_ENCSTR-style string decryptors)
            code += ("if __PA and not __PA[%s] and __PA.n<(__PA.max or 20000) then __PA[%s]={};__PA.n=__PA.n+1;__PA[%s].__seq=__PA.n;"
                     "__PA[%s].__maker=\"%s@%d,%d\";__PK[%s]=%s;%s end "
                     % (pv, pv, pv, pv, tag, l2, c2, info.get("pf_key", pv), var, cap))
            edits.append((l2, c2, code))
    ops = [(l, c, 0, code) for (l, c, code) in edits]
    ops += [(l, c, 1, (old, new)) for (l, c, old, new) in repls]
    for l, c, kind, payload in sorted(ops, key=lambda t: (t[0], t[1]), reverse=True):
        if kind == 0:
            lines[l] = lines[l][:c] + payload + lines[l][c:]
        else:
            old, new = payload
            if lines[l][c:c + len(old)] != old:
                raise RuntimeError("patch anchor drifted at %d,%d: %r" % (l, c, lines[l][c:c + 12]))
            lines[l] = lines[l][:c] + new + lines[l][c + len(old):]
    return "\n".join(lines)


def _trace_root_candidates(body):
    """Rank likely payload-root pids from envlog call-chain markers.

    Large v14 scripts enter many helper/probe closures before and after the
    actual chunk. Using the *last* second pid in the stack therefore picks a
    runtime helper surprisingly often. Rank the immediate child of the
    outermost instrumented frame instead: favour a child that accounts for
    many statements in one/few invocations, and strongly penalize children
    that return to an emitting parent (the fingerprint/probe shape).
    """
    scores = {}
    hits = {}
    invs = {}
    last_seen = {}
    last_child = {}
    pos = 0
    for line in body.splitlines():
        m = re.match(r"^\s*--@\d+\s*(.*)$", line)
        if not m:
            continue
        pos += 1
        chain = []
        for part in m.group(1).split(","):
            q = re.match(r"^(\d+):([^,\s]*)", part.strip())
            if q:
                chain.append((int(q.group(1)), q.group(2)))
        if len(chain) >= 2:
            parent, child = chain[0][0], chain[1][0]
            w = 5 + min(3, len(chain) - 2)
            if len(chain) == 2:
                w += 1
            scores[child] = scores.get(child, 0) + w
            hits[child] = hits.get(child, 0) + 1
            invs.setdefault(child, set()).add(chain[1][1])
            last_seen[child] = pos
            last_child[parent] = child
        elif len(chain) == 1:
            parent = chain[0][0]
            child = last_child.get(parent)
            if child is not None:
                scores[child] = scores.get(child, 0) - 18
                last_child.pop(parent, None)

    for pid, xs in invs.items():
        scores[pid] = scores.get(pid, 0) - max(0, len(xs) - 2) * 5

    ranked = sorted(
        scores,
        key=lambda p: (scores[p], hits.get(p, 0), last_seen.get(p, 0)),
        reverse=True,
    )
    return ranked


def _trace_root_hint(body):
    ranked = _trace_root_candidates(body)
    return ranked[0] if ranked else None


def _json_loads_loose(raw):
    """Parse harness JSON even if an interrupted run left trailing commas."""
    try:
        return json.loads(raw)
    except json.JSONDecodeError:
        out = []
        i = 0
        quoted = False
        escaped = False
        while i < len(raw):
            ch = raw[i]
            if quoted:
                out.append(ch)
                if escaped:
                    escaped = False
                elif ch == "\\":
                    escaped = True
                elif ch == '"':
                    quoted = False
                i += 1
                continue
            if ch == '"':
                quoted = True
                out.append(ch)
                i += 1
                continue
            if ch == ",":
                j = i + 1
                while j < len(raw) and raw[j] in " \t\r\n":
                    j += 1
                if j < len(raw) and raw[j] in "}]":
                    i += 1
                    continue
            out.append(ch)
            i += 1
        return json.loads("".join(out))


def _apply_root_hint(protos_json, body):
    """Apply the strongest runtime payload-root hint to the captured dump.

    v14's in-harness root_callee can be stale on large scripts. The weighted
    marker vote is based on the complete rendered run, so let it override that
    stale value and keep a short ranked list for diagnostics/fallbacks.
    -> (protos_json, hint, ranked): ranked is the unfiltered candidate list
    the constant rounds must re-apply to the dump file (devirtualize).
    """
    ranked = _trace_root_candidates(body)
    hint = ranked[0] if ranked else None
    if hint is None or not protos_json or protos_json.startswith("error:"):
        return protos_json, hint, ranked
    try:
        data = _json_loads_loose(protos_json)
    except Exception:
        return protos_json, hint
    protos = data.get("protos", {})
    ranked = [pid for pid in ranked if str(pid) in protos][:8]
    if not ranked:
        return protos_json, hint, ranked
    hint = ranked[0]
    old = data.get("root_callee")
    data["root_candidates"] = ranked
    data["root_callee"] = hint
    protos_json = json.dumps(data, separators=(",", ":"))
    if old != hint:
        if old is None:
            print("[*] inferred payload root proto #%d from weighted runtime call chain" % hint, file=sys.stderr)
        else:
            print("[*] corrected payload root proto #%s -> #%d from weighted runtime call chain" % (old, hint), file=sys.stderr)
    elif os.environ.get("DEVIRT_DEBUG"):
        print("[*] payload root proto #%d confirmed by weighted runtime call chain" % hint, file=sys.stderr)
    return protos_json, hint, ranked


def _v14_probe_signature_score(code):
    """Score the narrow Roblox anti-analysis fingerprint used by Luraph v14.x.

    This intentionally requires several independent markers so ordinary user
    code that happens to use Path2D or one Roblox signal is not stripped.
    """
    if not code:
        return 0
    score = 0
    if 'Instance.new("ScreenGui")' in code:
        score += 1
    if 'Instance.new("Frame")' in code:
        score += 1
    if 'Instance.new("Path2D")' in code and 'Path2DControlPoint.new' in code:
        score += 3
    curve_calls = len(re.findall(r':Get(?:Position|Tangent)OnCurve(?:ArcLength)?\(', code))
    if curve_calls >= 5:
        score += 3
    if len(re.findall(r'^\s*task\.(?:spawn|delay)\(', code, re.M)) >= 2:
        score += 2
    event_calls = len(re.findall(r'\.(?:DescendantRemoving|ChildRemoved|AncestryChanged):Connect\(function', code))
    if event_calls >= 2:
        score += 3
    ancestry_calls = len(re.findall(r'\.AncestryChanged:Connect\(function', code))
    if ancestry_calls >= 4:
        score += 4
    if 'Instance.new("Folder")' in code and re.search(r':WaitForChild\("\d+"\)', code):
        score += 2
    if 'game:GetService("HttpService")' in code and 'game:GetService("RunService")' in code:
        score += 2
    # The attribute-probe helper (local function wrapping one connect +
    # immediate disconnect) is itself a fingerprint marker, as is the
    # numeric-name Folder probe (Name set to digits, then WaitForChild with
    # the same digits).  Both appear in corpus fingerprints that skip the
    # ScreenGui/Path2D visual suite entirely (e.g. 0b659cb21a8f66a8).
    if re.search(
            r'local function \w+\(\w+\)\s*\n\s*local \w+ = \w+\.(?:AttributeChanged|Changed):Connect'
            r'\(function\(\w+\)\s*\n\s*end\)\s*\n\s*\w+:Disconnect\(\)\s*\n\s*end', code):
        score += 3
    for m in re.finditer(r'\.Name = "(\d+)"', code):
        probe = m.group(1)
        tail = code[m.end():m.end() + 400]
        if 'WaitForChild("%s")' % probe in tail:
            score += 3
            break
    return score


def _strip_v14_probe_suite(code):
    """Remove the compact anti-analysis probe suite from trace recovery.

    This is intentionally narrow and is only used after the static lifter has
    failed.  v14.8/v14.9 run a recognizable temporary Roblox fingerprint:
    empty task callbacks, a throwaway ScreenGui/Path2D tree, immediate
    DescendantRemoving/ChildRemoved/AncestryChanged connect/disconnect pairs and throwaway
    Folders (multiline or compact one-line form).  Those
    statements are Luraph runtime scaffolding, not payload source.
    """
    if _v14_probe_signature_score(code) < 8:
        return code

    lines = code.splitlines()
    out = []
    probe_vars = set()
    connection_vars = set()
    helper_names = set()
    # Scaffold-vs-payload discriminator: fingerprint probes TEAR DOWN what
    # they build (ScreenGui:Destroy() teardown pattern), payload GUI
    # subtrees persist.  A Scaffold-class creation is machine layer only
    # when the root of its .Parent chain is destroyed somewhere in the
    # body (10b74ce5: pass-1 ScreenGui destroyed = probe, pass-2
    # ScreenGui2/Frame2 never destroyed = real payload GUI that the old
    # over-broad rule crashed by dropping its creations while keeping the
    # uses — falsifier gained={Frame2..5}).  inc.19 2026-09-28, general.
    parent_of = {}
    destroyed = set()
    for ln in lines:
        st = ln.strip()
        pm = re.match(r'^(\w+)\.Parent\s*=\s*(\w+)\s*$', st)
        if pm:
            parent_of[pm.group(1)] = pm.group(2)
            continue
        dm = re.match(r'^(\w+):Destroy\(\)', st)
        if dm:
            destroyed.add(dm.group(1))

    def _root_destroyed(name):
        seen = set()
        cur = name
        while cur and cur not in seen:
            seen.add(cur)
            if cur in destroyed:
                return True
            cur = parent_of.get(cur)
        return False

    def _task_cb_end(seq, p):
        """Index of the callback's 'end)' line, skipping blank/comment-only
        body lines; None when the body holds executable code (not the inert
        probe)."""
        q = p
        while q < len(seq):
            s = seq[q].strip()
            if not s or s.startswith("--"):
                q += 1
                continue
            break
        return q if q < len(seq) and seq[q].strip() == "end)" else None

    i = 0
    while i < len(lines):
        line = lines[i]
        stripped = line.strip()

        # Empty task callbacks used by the timing/scheduler fingerprint.
        # Comment-only lines inside the body are tolerated (envlog renders
        # markers like "-- cancelled before it ran" between the function
        # line and its end): a callback with no executable code is still
        # the inert probe (Tern 2026-09-28 — 0484d91e's task.delay(856,
        # function() carried exactly that marker and survived the old
        # immediate-next-line rule).
        if re.match(r'^task\.spawn\(function\([^)]*\)\s*$', stripped):
            q = _task_cb_end(lines, i + 1)
            if q is not None:
                i = q + 1
                continue
        if re.match(r'^task\.delay\([^,]+,\s*function\([^)]*\)\s*$', stripped):
            q = _task_cb_end(lines, i + 1)
            if q is not None:
                i = q + 1
                continue

        # The attribute-probe helper: a local function whose whole body is
        # one connect + immediate disconnect (terrorlua-corpus fingerprint,
        # e.g. 02779a141d5f7738's onAttributeChanged).  Its later invocations
        # are dropped with it.  Blank lines inside the block are tolerated.
        m = re.match(r'^local function (\w+)\(([^)]*)\)\s*$', stripped)
        if m:
            def _skip_blanks(seq, p):
                while p < len(seq) and not seq[p].strip():
                    p += 1
                return p
            p1 = _skip_blanks(lines, i + 1)
            p2 = _skip_blanks(lines, p1 + 1)
            p3 = _skip_blanks(lines, p2 + 1)
            p4 = _skip_blanks(lines, p3 + 1)
            if p4 < len(lines) \
                    and re.match(r'^local \w+ = \w+\.(?:AttributeChanged|Changed|ChildAdded|ChildRemoved|DescendantAdded|DescendantRemoving|AncestryChanged):Connect\(function\(', lines[p1].strip()) \
                    and lines[p2].strip() == "end)" \
                    and re.match(r'^\w+:Disconnect\(\)\s*$', lines[p3].strip()) \
                    and lines[p4].strip() == "end":
                helper_names.add(m.group(1))
                i = p4 + 1
                continue
        m = re.match(r'^(\w+)\((.*)\)\s*$', stripped)
        if m and m.group(1) in helper_names and "function" not in m.group(2):
            i += 1
            continue

        # Temporary objects in the known v14 fingerprint suite.
        m = re.match(r'^local\s+(\w+)\s*=\s*Instance\.new\("(ScreenGui|Frame|Path2D|Folder)"(?:,.*)?\)\s*$', stripped)
        if m:
            if _root_destroyed(m.group(1)):
                probe_vars.add(m.group(1))
                i += 1
                continue
            out.append(line)
            i += 1
            continue

        # Compact one-line empty connect + disconnect form.
        m = re.match(
            r'^local\s+(\w+)\s*=\s*(.+?)\.(?:DescendantRemoving|ChildRemoved|AncestryChanged|AttributeChanged|Changed):Connect\(function\([^)]*\)\s*end\)\s*;?\s*\1:Disconnect\(\)\s*$',
            stripped)
        if m:
            connection_vars.add(m.group(1))
            i += 1
            continue

        # Immediate empty DescendantRemoving-family connection + disconnect.
        m = re.match(r'^local\s+(\w+)\s*=\s*(.+)\.(?:DescendantRemoving|ChildRemoved|AncestryChanged|AttributeChanged|Changed):Connect\(function\([^)]*\)\s*$', stripped)
        if m and i + 2 < len(lines) and lines[i + 1].strip() == "end)"                 and lines[i + 2].strip() == m.group(1) + ":Disconnect()":
            connection_vars.add(m.group(1))
            i += 3
            continue

        # Any operation whose receiver is one of the throwaway objects.
        recv = re.match(r'^(\w+)(?:\.|:)', stripped)
        if recv and recv.group(1) in probe_vars:
            i += 1
            continue

        # The loader's EncodingService decompression handshake: machine layer
        # (this engine answers it itself via the ZENC/Zstd path), not payload.
        m = re.match(r'^local\s+(\w+)\s*=\s*game:GetService\("EncodingService"\)\s*$', stripped)
        if m:
            nxt = lines[i + 1].strip() if i + 1 < len(lines) else ""
            if re.match(r'^' + re.escape(m.group(1)) + r':DecompressBuffer\(', nxt):
                i += 2
                continue

        # Bare-global form of the same handshake: some wrappers call the
        # runtime-provided EncodingService global directly (no GetService
        # alias local). Rendering the call verbatim emits an undefined
        # global that crashes in any real env (falsifier gained={
        # EncodingService} on 10b74ce5 — the structural gate cannot see
        # this class). The handshake is machine layer either way: the
        # harness answers it at trace time and the decompressed chunk is
        # captured and reconstructed on its own lane. inc.19 2026-09-28.
        if re.match(r'^EncodingService:DecompressBuffer\(', stripped):
            i += 1
            continue

        out.append(line)
        i += 1

    # Service locals that were only used by removed connection probes are now
    # dead.  Prune them without touching arbitrary user GetService calls.
    code = "\n".join(out)
    for name in re.findall(r'^\s*local\s+(\w+)\s*=\s*game:GetService\("(?:HttpService|RunService)"\)\s*$',
                           code, re.M):
        decl_re = re.compile(r'^\s*local\s+' + re.escape(name)
                             + r'\s*=\s*game:GetService\("(?:HttpService|RunService)"\)\s*$',
                             re.M)
        without_decl = decl_re.sub('', code)
        if not re.search(r'\b' + re.escape(name) + r'\b', without_decl):
            code = decl_re.sub('', code)

    # Remove excess blank runs left by probe deletion.
    code = re.sub(r'\n{3,}', '\n\n', code).strip()
    return code


def _payload_trace_source(body, root_pid):
    """Source-like statements attributed to the final payload invocation.

    v14.x often executes environment probes in an earlier invocation of the
    same proto that later executes the user chunk.  Group by the marker's
    invocation id and keep the latest invocation, then strip the narrowly
    recognized Luraph probe suite.
    """
    if root_pid is None:
        return None
    try:
        import fold
        lines = body.splitlines()
        items = fold.parse(lines, 0, len(lines))
        groups = {}
        order = []

        def visit(xs):
            for it in xs:
                if isinstance(it, fold.Stmt):
                    chain = it.chain
                    if len(chain) >= 2 and chain[1][0] == str(root_pid):
                        inv = chain[1][1] or ""
                        if inv not in groups:
                            groups[inv] = []
                            order.append(inv)
                        groups[inv].extend(fold.render([it]))
                    else:
                        visit(it.items)

        visit(items)
        if not groups:
            return None

        def inv_key(v):
            try:
                return (1, int(v))
            except Exception:
                return (0, order.index(v))

        # Data-flow closure over invocation groups: the harness re-enters
        # the proto mid-stream, so ONE coherent execution can be split
        # across invocation ids — creations land in an earlier group while
        # their uses survive in the latest one (10b74ce5: ScreenGui2/Frame2
        # creations vs `TextLabel.Parent = Frame2` -> falsifier gained={
        # Frame2..5}, undefined locals crash in any real env). Concatenate
        # ALL groups in invocation order and let _strip_v14_probe_suite
        # clean the probe groups; earlier groups that carry real payload
        # statements (GUI rebuild passes) are then preserved, not dropped.
        # inc.19 2026-09-28 (general; battery = delivered set byte-identical).
        ordered_groups = sorted(groups, key=inv_key)
        code = "\n".join("\n".join(groups[g]) for g in ordered_groups).strip()
        if not code:
            return None
        code = "\n".join(x for x in code.splitlines() if not x.startswith("\0"))
        code = _strip_v14_probe_suite(code)
        return code.strip() or None
    except Exception:
        return None



def _observable_trace_source(body):
    """Recover compact, directly-observed payload side effects from a v14 trace.

    This is a last-resort semantic recovery path, not a replacement for the VM
    lifter.  It deliberately accepts only calls whose complete arguments were
    observed by envlog (print/warn are the important regression fixtures).  It
    ignores the Luraph/Roblox fingerprint suite and never guesses values.
    """
    try:
        import fold
        items = fold.parse(body.splitlines(), 0, len(body.splitlines()))
        found = []

        def visit(xs):
            for it in xs:
                if isinstance(it, fold.Stmt):
                    block = "\n".join(fold.render([it])).strip()
                    if block:
                        cleaned = _strip_v14_probe_suite(block).strip()
                        # These wrappers record concrete arguments, so returning
                        # them is semantically stronger than a wrong bootstrap lift.
                        if re.match(r'^(?:print|warn)\s*\(', cleaned):
                            found.append(cleaned)
                    visit(it.items)
                elif hasattr(it, "items"):
                    visit(it.items)

        visit(items)
        # Preserve order but suppress duplicate observations caused by helper
        # folding / repeated marker nesting.
        out = []
        for x in found:
            if not out or out[-1] != x:
                out.append(x)
        if not out or len(out) > 32:
            return None
        code = "\n".join(out).strip()
        return code if len(code.encode("utf-8", "replace")) <= 8192 else None
    except Exception:
        return None


_FOREVER_MARKER = "-- [envlog] the statements above repeat forever (loop)"


_F8_AST = os.path.join(os.path.dirname(os.path.abspath(__file__)),
                       "..", "..", "bin", "luau-ast")


def _indent_of(line):
    return len(line) - len(line.lstrip("\t"))


def _f8_loc(s):
    """luau-ast location -> (0-based line, 0-based col)."""
    a = s.split(" - ")[0]
    l1, c1 = a.split(",")
    return int(l1), int(c1)


def _hoist_escaping_locals(code):
    """F8 scope repair (general): the dynamic trace render emits `local X = ...`
    at a variable's first recorded assignment, which can place X at a NARROWER
    scope than the original had it.  Statically lifted sub-protos (UI callbacks
    etc.) reference the original's enclosing-scope locals as bare upvalue
    names; when the render narrowed the declaration, those references are
    GLOBAL reads/writes in the delivered source -- nil at real runtime (the
    behavioral falsifier's gained-delta signature; filed from 136f966e,
    TextButton/character class on 185dd9d1).

    Repair (luau-ast driven -- real scope rules, immune to render indentation):
    a GLOBAL reference to a name that has a preceding same-name `local`
    declaration in an unrelated block means the original resolved it to that
    local's enclosing-scope binding.  For the nearest such declaration: hoist
    one `local X` to the least common ancestor block of the declaration and
    the reference (inserted before the earlier of the two subtree entry
    statements), and turn that declaration into a plain assignment (the
    original's one local, assigned per iteration).  Pure globals (never
    locally assigned before the reference) are untouched.  No-op on
    defect-free bodies -- the regression bar stays byte-identical
    (rules.md 6/7/8).
    """
    import json
    import subprocess
    import tempfile
    try:
        with tempfile.NamedTemporaryFile("w", suffix=".luau", delete=False,
                                         encoding="utf-8", newline="\n") as f:
            f.write(code)
            path = f.name
        try:
            out = subprocess.run([_F8_AST, path], capture_output=True, timeout=60)
        finally:
            os.unlink(path)
        if out.returncode != 0:
            return code
        root = json.loads(out.stdout.decode("latin-1"))["root"]
    except Exception:
        return code

    blocks = []       # index -> parent index (-1 root)
    block_owner = []  # index -> owning statement line (0-based)
    local_decls = {}  # name -> [{line, col, block, is_function}]
    global_refs = {}  # name -> [{line, block}]
    cur_owner = [0]

    def visit_block(blk, parent):
        bid = len(blocks)
        blocks.append(parent)
        block_owner.append(cur_owner[0])
        for st in blk.get("body", []):
            visit_stat(st, bid)

    def visit_stat(st, bid):
        t = st.get("type", "")
        if t == "AstStatLocal":
            line, col = _f8_loc(st["location"])
            for v in st.get("vars", []):
                local_decls.setdefault(v["name"], []).append(
                    {"line": line, "col": col, "block": bid,
                     "is_function": False,
                     "has_values": bool(st.get("values"))})
            for v in st.get("values", []):
                visit_expr(v, bid)
        elif t == "AstStatLocalFunction":
            line, col = _f8_loc(st["location"])
            local_decls.setdefault(st["name"]["name"], []).append(
                {"line": line, "col": col, "block": bid, "is_function": True})
            visit_expr(st["func"], bid)
        elif t == "AstStatAssign":
            for v in st.get("vars", []):
                if v.get("type") == "AstExprGlobal":
                    line, _c = _f8_loc(v["location"])
                    global_refs.setdefault(v["global"], []).append(
                        {"line": line, "block": bid})
            for v in st.get("values", []):
                visit_expr(v, bid)
        else:
            prev = cur_owner[0]
            cur_owner[0] = _f8_loc(st["location"])[0]
            try:
                for k, v in st.items():
                    if k in ("location", "type", "luauType"):
                        continue
                    walk_value(v, bid)
            finally:
                cur_owner[0] = prev

    def visit_expr(e, bid):
        if not isinstance(e, dict):
            return
        t = e.get("type", "")
        if t == "AstExprGlobal":
            line, _c = _f8_loc(e["location"])
            global_refs.setdefault(e["global"], []).append(
                {"line": line, "block": bid})
        elif t == "AstStatBlock":
            visit_block(e, bid)
        elif t == "AstExprFunction":
            b = e.get("body")
            if isinstance(b, dict):
                visit_block(b, bid)
            for k, v in e.items():
                if k not in ("location", "type", "luauType", "body"):
                    walk_value(v, bid)
        else:
            for k, v in e.items():
                if k in ("location", "type", "luauType"):
                    continue
                walk_value(v, bid)

    def walk_value(v, bid):
        if isinstance(v, dict):
            visit_expr(v, bid)
        elif isinstance(v, list):
            for x in v:
                if isinstance(x, dict):
                    visit_expr(x, bid)

    if isinstance(root, dict) and root.get("type") == "AstStatBlock":
        visit_block(root, -1)

    def chain_of(bid):
        ch = []
        b = bid
        while b != -1:
            ch.append(b)
            b = blocks[b]
        return ch

    def lca(b1, b2):
        c2 = set(chain_of(b2))
        for b in chain_of(b1):
            if b in c2:
                return b
        return 0

    lines = code.split("\n")
    ops = []  # (line_idx_0based, order, kind, payload)
    hoisted = 0

    for name, refs in global_refs.items():
        decls = local_decls.get(name)
        if not decls:
            continue
        sites = [r for r in refs if r["line"] < len(lines)]
        if not sites:
            continue
        # every INVISIBLE reference of the name (an early in-loop capture that
        # resolves locally must not mask later escaping uses)
        pairs = []  # (ref, decl) -- decl = the nearest-prior narrowed binding
        for r in sorted(sites, key=lambda r: r["line"]):
            cands = [d for d in decls if d["line"] < r["line"]]
            best = max(cands, key=lambda d: (d["line"], d["col"])) if cands else None
            if best is not None and best["block"] in chain_of(r["block"]) \
                    and best["line"] < r["line"]:
                continue  # genuinely visible: luau resolves it local
            if best is None:
                later = [d for d in decls if d["line"] > r["line"]]
                if not later:
                    continue  # pure global: never locally assigned anywhere
                best = min(later, key=lambda d: (d["line"], d["col"]))
            pairs.append((r, best))
        if not pairs:
            continue
        # one hoist per name, at the OUTERMOST LCA among the escaping uses
        # (the original had a single enclosing-scope local; the render split
        # it into narrowed per-scope declarations)
        best_lca, best_depth = None, None
        involved = []
        for r, d in pairs:
            c = lca(d["block"], r["block"])
            depth = len(chain_of(c))
            if best_depth is None or depth < best_depth:
                best_lca, best_depth = c, depth
            involved.append(d)
        # de-local every narrowed binding involved (dedupe by line)
        victims = {d["line"]: d for d in involved}
        decl = max(victims.values(), key=lambda d: (d["line"], d["col"]))
        # insert before the earliest subtree entry (below the chosen LCA) of
        # any involved decl or escaping reference; a reference directly in
        # the LCA bounds it by its own line
        entry_lines = []
        for r, d in pairs:
            for blk in (d["block"], r["block"]):
                ch = chain_of(blk)
                if best_lca in ch:
                    idx = ch.index(best_lca)
                    if idx >= 1:
                        entry_lines.append(block_owner[ch[idx - 1]])
            if r["block"] == best_lca:
                entry_lines.append(r["line"])
        ins = min(entry_lines + list(victims))
        pad = "\t" * (_indent_of(lines[ins]) if ins < len(lines) else 0)
        ops.append((ins, 0, "insert", (name, pad)))
        for li, d in victims.items():
            ops.append((li, 1, "delocal", d))
        hoisted += 1

    if not ops:
        return code

    for op in sorted(ops, key=lambda o: (o[0], o[1]), reverse=True):
        li, _order, kind, payload = op
        if li < 0 or li >= len(lines):
            continue
        if kind == "insert":
            name, pad = payload
            lines.insert(li, pad + "local " + name)
        else:
            d = payload
            line = lines[li]
            col = d["col"]
            if d["is_function"]:
                rest = line[col:]
                m = re.match(r"local\s+function\s+([A-Za-z_]\w*)", rest)
                if m:
                    lines[li] = line[:col] + m.group(1) + " = function" + rest[m.end():]
            elif line[col:col + 6] == "local ":
                if d.get("has_values", True):
                    lines[li] = line[:col] + line[col + 6:]
                else:
                    lines[li] = ""  # bare narrowed decl: superseded by the hoist
    if hoisted:
        print("[*] semantic emitter: hoisted %d escaping local declaration(s) "
              "to their capturing scope (F8 scope repair)" % hoisted,
              file=sys.stderr)
    return "\n".join(lines)


def _restore_forever_loops(code):
    """Turn envlog's repeat-forever markers into `while true do ... end`.

    envlog stops an endless loop after proving a full period repeats
    (normalized segments between waits are identical) and records the marker
    at the position where the repetition was detected.  The honest
    reconstruction must not halt: restore the loop structure.

      * marker inside a construct block (its parent opens with
        `for/while/if ... do`): wrap that whole construct in
        `while true do ... end` - the construct itself re-executes each
        period (02779a141d5f7738's monitor scan shape).
      * marker at the top level: wrap the trailing run of wait statements
        (078856d5da8edbbf's caught-stop shape).
    """
    lines = code.splitlines()
    out = []
    i = 0
    restored = 0
    dropped = 0
    while i < len(lines):
        line = lines[i]
        if line.strip() != _FOREVER_MARKER:
            out.append(line)
            i += 1
            continue
        ind = _indent_of(line)
        # Find the nearest shallower non-blank line above that opens a construct.
        j = len(out) - 1
        opener = None
        while j >= 0:
            cand = out[j]
            if not cand.strip():
                j -= 1
                continue
            ci = _indent_of(cand)
            if ci < ind:
                if re.search(r"\b(?:do|then|repeat)\s*$", cand.rstrip()):
                    opener = j
                break
            j -= 1
        if opener is not None:
            # Wrap [opener .. here] and close after the construct's own
            # `end`/`until` line (the first one at the opener's indent that
            # follows the marker).  Everything wrapped gains one indent level.
            oi = _indent_of(out[opener])
            seg = out[opener:]
            out = out[:opener]
            out.append("\t" * oi + "while true do")
            out.extend(("\t" * (oi + 1) + s.lstrip("\t")) if s.strip() else "" for s in seg)
            pending = True
            while i + 1 < len(lines) and pending:
                i += 1
                nxt = lines[i]
                if not nxt.strip():
                    continue
                if _indent_of(nxt) == oi and re.match(r"^(?:end|until)\b", nxt.strip()):
                    out.append("\t" * (oi + 1) + nxt.lstrip("\t"))
                    out.append("\t" * oi + "end")
                    pending = False
                else:
                    out.append("\t" * (oi + 1) + nxt.lstrip("\t"))
            if pending:
                out.append("\t" * oi + "end")
            restored += 1
        else:
            # Top-level marker: wrap the trailing wait run at this indent.
            k = len(out) - 1
            while k >= 0 and _indent_of(out[k]) == ind \
                    and re.match(r"^(?:task\.)?wait\s*\(", out[k].strip()):
                k -= 1
            seg = out[k + 1:]
            if seg:
                out = out[:k + 1]
                out.append("\t" * ind + "while true do")
                out.extend("\t" * (ind + 1) + s.lstrip("\t") if s.strip() else "" for s in seg)
                out.append("\t" * ind + "end")
                restored += 1
            else:
                dropped += 1
        i += 1
    if restored or dropped:
        print("[*] semantic emitter: restored %d forever-loop(s), %d degenerate marker(s)"
              % (restored, dropped), file=sys.stderr)
    return "\n".join(out)


def _strip_trace_comments(code):
    """Lexer-aware removal of every comment (trace annotations included).

    Delivered code must carry zero comments (rules.md red line 2).  String
    and long-string contents are preserved verbatim; newlines are kept so
    line-based diagnostics stay aligned.
    """
    out = []
    i = 0
    n = len(code)
    while i < n:
        c = code[i]
        if c == "-" and code[i + 1:i + 2] == "-":
            m = re.match(r"\[(=*)\[", code[i + 2:])
            if m:
                close = "]" + m.group(1) + "]"
                k = code.find(close, i + 2 + m.end())
                seg_end = (k + len(close)) if k != -1 else n
                out.append("".join("\n" for _ in range(code[i:seg_end].count("\n"))))
                i = seg_end
                continue
            j = code.find("\n", i)
            i = n if j == -1 else j
        elif c in "\"'":
            j = i + 1
            while j < n:
                if code[j] == "\\":
                    j += 2
                    continue
                if code[j] == c or code[j] == "\n":
                    break
                j += 1
            out.append(code[i:min(j + 1, n)])
            i = j + 1
        elif c == "[" and re.match(r"\[(=*)\[", code[i:]):
            m = re.match(r"\[(=*)\[", code[i:])
            close = "]" + m.group(1) + "]"
            k = code.find(close, i + m.end())
            seg_end = (k + len(close)) if k != -1 else n
            out.append(code[i:seg_end])
            i = seg_end
        else:
            out.append(c)
            i += 1
    text = "".join(out)
    # drop lines that became empty/whitespace-only, keep structure
    lines = [l for l in text.splitlines() if l.strip()]
    return "\n".join(lines)


def _full_body_trace_source(body):
    """The complete script-level behavioral body as a semantic candidate.

    The behavior trace records exactly the script-level statements the run
    executed (VM dispatch never appears in it), so after removing the
    recognized machine layer - the v14 probe suite, the loader's
    EncodingService handshake, tidy's preamble strip - what remains IS the
    payload's observable program.  Statements are never invented; loops the
    harness proved infinite are restored via their recorded periods.
    """
    # The trace header (run status, statement count, globals-touched list and
    # its wrapped continuation lines, URL/remote lists) precedes the first
    # fold marker; every recorded statement carries one, so the split is exact.
    lines = body.splitlines()
    first_mark = next((i for i, l in enumerate(lines) if re.match(r"^\t*--@\d+", l)), None)
    if first_mark is None:
        return None
    body = "\n".join(lines[first_mark:])
    try:
        import tidy
        import spacing
        rendered = spacing.space(tidy.tidy(body, preamble=True, fold_code=True))
    except Exception as ex:  # noqa: BLE001
        print("[!] semantic emitter: trace render failed: %s: %s" % (type(ex).__name__, ex),
              file=sys.stderr)
        return None
    rendered = _strip_v14_probe_suite(rendered)
    rendered = _restore_forever_loops(rendered)
    rendered = _strip_trace_comments(rendered)
    rendered = rendered.strip()
    if not rendered:
        return None
    code_lines = [l for l in rendered.splitlines() if l.strip()]
    if len(code_lines) > 2000 or len(rendered.encode("utf-8", "replace")) > 200000:
        # not a payload body; a machine dump that survived stripping
        return None
    bad = ("script error:", "removed at so its gonna be shit")
    low = rendered.lower()
    if any(x in low for x in bad):
        return None
    if not _candidate_compiles(rendered):
        # trace renders can carry bare argument-fragment lines (Gen-A
        # anti-tamper error-call args render as comma-led fragments) that
        # are rendering artifacts, not payload code (Nightjar's 0440267
        # gate, absorbed): fall through to the fallback surfaces.
        print("[!] semantic emitter: full body failed the luau-ast gate", file=sys.stderr)
        return None
    return rendered + "\n"


def _candidate_compiles(src):
    """luau-ast parse gate for semantic candidates (Nightjar's 0440267)."""
    try:
        import tempfile
        from obfuscators.luraph_v14_7 import vmmap as _vmmap
        fd, tp = tempfile.mkstemp(suffix=".luau")
        try:
            with os.fdopen(fd, "w") as f:
                f.write(src)
            _vmmap.load_ast(tp)
            return True
        finally:
            os.unlink(tp)
    except SyntaxError:
        return False
    except Exception:
        return True  # checker unavailable: do not block recovery


def _looks_like_vm_source(src):
    """True when an intercepted loadstring chunk is obfuscated VM source.

    Plain-source payloads (the ASCII-art `game:IsLoaded()` family) are
    legitimate recovery output; a `return({k=function(...)end,...})`
    dispatch table rendered as a handful of giant lines is Luraph VM
    machine code and must never be delivered as "recovered" source.
    """
    if not src:
        return False
    lines = [l for l in src.splitlines() if l.strip()]
    fn_density = sum(l.count("function(") for l in lines[:10])
    return len(lines) <= 6 and fn_density >= 5


def _v14_scaffold_score(text):
    """How strongly a static result still resembles the Luraph VM/runtime.

    These markers should never dominate real deobfuscated source.  Keep this
    deliberately structural; user scripts may have a variable called state or
    handlers, but they will not also contain our caller-register placeholders
    and dozens of unresolved Luraph helper calls.
    """
    if not text:
        return 10 ** 6
    score = 0
    caller_regs = text.count("the caller's registers")
    runtime = text.count("luraph_runtime")
    handlers = text.count("handlers[")
    state_branches = len(re.findall(r"\\b(?:if|elseif)\\s+state\\s*==", text))
    dense_table = len(re.findall(r"^\\s*\\[\\d+\\]\\s*=", text, re.M))
    score += min(80, caller_regs * 5)
    score += min(60, runtime * 2)
    score += min(40, handlers * 2)
    score += min(30, state_branches // 3)
    if dense_table >= 200:
        score += 30
    if "local ... = ..." in text:
        score += 40
    if "unresolved Luraph runtime helper" in text and runtime >= 6:
        score += 20
    return score


def _looks_like_v14_scaffolding(text):
    return _v14_scaffold_score(text) >= 24


def _apply_dump_root_file(ppath, hint, ranked=()):
    """Re-apply the runtime payload-root evidence to the dump FILE.

    The constant-request rounds re-write ppath from each run's raw PROTOS
    line, which carries neither the trace-time corrected root_callee nor the
    ranked root_candidates — without this re-apply the full lift hoists the
    STALE (bootstrap) root and the scaffold refusal fires on the wrong root
    (071ece4a: the registry-decode prelude rendered as 87 lines of
    "scaffolding" while the real payload root sat unlifted)."""
    try:
        data = _json_loads_loose(Path(ppath).read_text(encoding="utf-8", errors="replace"))
    except Exception:
        return False
    protos = data.get("protos", {})
    changed = False
    if hint is not None:
        try:
            h = int(hint)
        except (TypeError, ValueError):
            h = None
        if h is not None and str(h) in protos and data.get("root_callee") != h:
            data["root_callee"] = h
            changed = True
    cand = []
    for pid in ranked or []:
        try:
            n = int(pid)
        except (TypeError, ValueError):
            continue
        if str(n) in protos and n not in cand:
            cand.append(n)
    if cand and data.get("root_candidates") != cand:
        data["root_candidates"] = cand[:8]
        changed = True
    if not changed:
        return True
    try:
        Path(ppath).write_text(json.dumps(data, separators=(",", ":")), encoding="utf-8", newline="\n")
        return True
    except Exception:
        return False


def _dump_root_candidates(ppath):
    try:
        data = _json_loads_loose(Path(ppath).read_text(encoding="utf-8", errors="replace"))
    except Exception:
        return [], None
    protos = data.get("protos", {})
    out = []
    for pid in data.get("root_candidates") or []:
        try:
            n = int(pid)
        except Exception:
            continue
        if str(n) in protos and n not in out:
            out.append(n)
    cur = data.get("root_callee")
    try:
        cur = int(cur) if cur is not None else None
    except Exception:
        cur = None
    if cur is not None and str(cur) in protos and cur not in out:
        out.insert(0, cur)
    return out, cur


def _set_dump_root(ppath, pid):
    try:
        data = _json_loads_loose(Path(ppath).read_text(encoding="utf-8", errors="replace"))
        if str(pid) not in data.get("protos", {}):
            return False
        data["root_callee"] = int(pid)
        Path(ppath).write_text(json.dumps(data, separators=(",", ":")), encoding="utf-8", newline="\n")
        return True
    except Exception:
        return False

def devirtualize(job, ppath, dpath, cfg, rerun, chunk_paths=(), live=None, root_evidence=(None, ())):
    """Lift the captured protos, then — if the single-root static lift came
    back as pure Luraph scaffolding (or nothing liftable) while the dump
    holds a rich captured proto set — retry ONCE under the captured
    t-proto union (DEVIRT_TPROTOS=2 semantics) before giving up on a
    static deliverable. See _devirtualize_once for the lift itself."""
    status = _devirtualize_once(job, ppath, dpath, cfg, rerun, chunk_paths, live, root_evidence, None)
    if status != "ok" and tp_mode_active(None):
        return status == "ok"
    if status != "ok" and _dump_proto_count(ppath) > 1:
        # Root attribution for the v14 chunk-VM family is unreliable: the
        # dump's root_candidates can be just the bootstrap invocation, the
        # alternate-root scan then has nothing to scan, and the single-root
        # lift returns pure scaffolding which the scaffold gate correctly
        # refuses.  The t-proto union lifts EVERY captured proto regardless
        # of the root choice (proven on 047c2508: 262/372).  The retry only
        # fires where the old code returned False and produced nothing
        # static — previously-working paths are untouched.
        print("[!] static lift %s; retrying with the captured t-proto union "
              "(DEVIRT_TPROTOS=2 semantics)" %
              ("resolved to scaffolding" if status == "scaffold-refused" else "captured no liftable VM functions"),
              file=sys.stderr)
        # The union batch runs in a FRESH SUBPROCESS: the first pass retains
        # its whole working set (dump + VM models + walk cache, ~1.9 GB on a
        # rich dump), and stacking the batch's per-proto lifts on top OOM-
        # kills the 3 GB sandbox (10fcd9fe: 366 protos, RC=137 twice). The
        # worker reuses lift_tprotos directly; its resume manifest makes
        # relaunching after an OOM/timeouts continue where it stopped.
        os.environ["DEVIRT_TPROTOS"] = "2"
        try:
            tdir = os.environ.get("DEVIRT_TPROTOS_DIR") or os.path.join(job.outdir, "tprotos")
            # <repo>/scripts/sz21_tp_batch_worker.py, resolved by walking up
            # from this file (deobf/obfuscators/luraph_v14_7/) to the repo
            # root — sandbox-portable, no hardcoded checkout path.
            _d = os.path.dirname(os.path.abspath(__file__))
            worker = None
            for _ in range(8):
                _cand = os.path.join(_d, "scripts", "sz21_tp_batch_worker.py")
                if os.path.exists(_cand):
                    worker = _cand
                    break
                _d = os.path.dirname(_d)
            if worker is None:
                print("[!] t-proto batch worker script not found under a scripts/ dir; "
                      "skipping the union batch (union remains available via DEVIRT_TPROTOS=1/2)",
                      file=sys.stderr)
                worker = ""
            per_to = os.environ.get("DEVIRT_TP_TIMEOUT")
            total = ok = failed = 0
            if worker:
                cmd = [sys.executable, worker, job.source_path, ppath, tdir]
                if per_to:
                    cmd.append(str(per_to))
                for attempt in range(1, 4):
                    try:
                        proc = subprocess.run(cmd, capture_output=True, text=True,
                                              timeout=int(os.environ.get("DEVIRT_TP_BATCH_TIMEOUT") or 3600))
                    except subprocess.TimeoutExpired:
                        print("[!] t-proto batch worker timed out (attempt %d)" % attempt, file=sys.stderr)
                        continue
                    out = (proc.stdout or "").strip().splitlines()
                    if proc.returncode == 0 and out and out[-1].startswith("{"):
                        stats = json.loads(out[-1])
                        total, ok, failed = stats.get("total", 0), stats.get("ok", 0), stats.get("failed", 0)
                        print("[*]   t-proto batch: %d/%d lifted, %d failed (manifest %s/manifest.json)"
                              % (ok, total, failed, tdir), file=sys.stderr)
                        break
                    print("[!] t-proto batch worker RC=%s (attempt %d)%s; stderr tail: %s"
                          % (proc.returncode, attempt,
                             " - resuming (per-proto manifest survives)" if proc.returncode else "",
                             (proc.stderr or "").strip().splitlines()[-1:] or "(none)"), file=sys.stderr)
                if total and failed == 0:
                    status = "ok"   # per-proto deliverables cover the capture
                elif ok:
                    status = "scaffold-refused"  # partial batch; still count it
        finally:
            del os.environ["DEVIRT_TPROTOS"]
    return status == "ok"


def tp_mode_active(tp_forced):
    """True when the t-proto union is already engaged (env or forced)."""
    if tp_forced is not None:
        return bool(tp_forced)
    return bool(os.environ.get("DEVIRT_TPROTOS"))


def _dump_proto_count(ppath):
    """Number of captured protos in the dump file (0 on any read error)."""
    try:
        data = _json_loads_loose(Path(ppath).read_text(encoding="utf-8", errors="replace"))
        return len(data.get("protos", {}))
    except Exception:  # noqa: BLE001 - a missing/broken dump means no retry
        return 0


def _devirtualize_once(job, ppath, dpath, cfg, rerun, chunk_paths=(), live=None, root_evidence=(None, ()), tp_forced=None, tp_batch_only=False):
    """One static-lift pass; returns "ok", "scaffold-refused", or
    "no-functions". tp_forced (True) engages the captured t-proto union
    for this pass regardless of the environment (the wrapper's retry);
    tp_batch_only keeps the union OUT of the whole-graph rounds and only
    runs the per-proto batch under it (memory-bounded)."""
    from obfuscators.luraph_v14_7 import devirt
    args = job.args
    requested = set()
    last_bufs = ""
    text = None
    rounds = args.devirt_rounds
    # Intermediate rounds only need the constant requests and decrypted
    # strings, which come from walking each function: they skip the
    # structuring/codegen/naming and reuse the walks of functions that asked
    # for nothing (devirt.collect_requests). The text comes from one full lift
    # at the fixed point; if that lift still asks for something new, the
    # remaining rounds are full lifts (the old way).
    quick = not os.environ.get("DEVIRT_FULL_ROUNDS")
    # DEVIRT_TPROTOS: the captured t-protos (SuperFlow programs) join the
    # constant rounds (their requests are decoded too) and a per-proto batch
    # lift runs after the loop. Their walks keep genuinely symbolic VM state
    # unresolved at the fixed point, so the early "unresolved states" exit
    # below must not fire on them.
    tp = tp_mode_active(tp_forced)
    # tp_batch_only: rounds walk the selected root only (the union's
    # whole-graph walk OOMs on rich dumps); the per-proto batch below still
    # runs under the union (devirt reads the env directly).
    tp_rounds = tp and not tp_batch_only
    cache = devirt.WalkCache()
    t0 = time.time()
    for rnd in range(1, rounds + 1):
        t1 = time.time()
        full = not quick
        if quick:
            stats, reqs, bufs = devirt.run_big_stack(devirt.collect_requests, job.source_path, ppath, chunk_paths, cache,
                                                     live and live(), tp_rounds)
            new = reqs - requested
            print("[*] devirt round %d: %d functions (%d walked), %d unlifted blocks, %d new constant requests%s "
                  "(%.1fs)" % (rnd, stats["functions"], stats["walked"], stats["errors"], len(new),
                               " (%d decoded live)" % stats["fetched"] if stats.get("fetched") else "",
                               time.time() - t1), file=sys.stderr)
            if os.environ.get("DEVIRT_REQS"):
                for rq in sorted(new):
                    print("[*]     request %s" % rq, file=sys.stderr)
            if (not new and stats.get("errors", 0) and not os.environ.get("DEVIRT_V14_PARTIAL") and not tp_rounds):
                print("[!] v14.x quick walk has %d unresolved VM state(s); skipping expensive partial structuring"
                      % stats["errors"], file=sys.stderr)
                # Still run the per-proto batch (tp block below): the captured
                # protos are script code even when the whole-program walk is
                # unresolved. text=None -> the post-loop fallback refuses the
                # static output exactly as this early return did.
                break
            if (not new and devirt.same_patches(last_bufs, bufs)) or rnd == rounds:
                full = True
        if full:
            print("[*] devirtualizing (round %d)..." % rnd, file=sys.stderr)
            t1 = time.time()
            text, stats, reqs, bufs = devirt.run_big_stack(devirt.lift_program, job.source_path, ppath, chunk_paths,
                                                           live and live())

            # Large v14 scripts may create runtime/helper closures before the
            # actual chunk root.  If the selected root clearly decompiles back
            # into Luraph's own VM, try the next runtime-ranked roots from the
            # *same* proto dump.  No script rerun is needed for this scan.
            raw_text = text or ""
            cleaned_text = _strip_v14_probe_suite(raw_text)
            probe_only = bool(raw_text.strip()) and not cleaned_text.strip() and _v14_probe_signature_score(raw_text) >= 8
            if cleaned_text.strip() and cleaned_text != raw_text:
                text = cleaned_text
            base_score = (10 ** 6) if probe_only else _v14_scaffold_score(text or "")
            candidates, current_root = _dump_root_candidates(ppath)
            if (base_score >= 24 or probe_only) and len(candidates) > 1:
                best = (base_score, text, stats, reqs, bufs, current_root)
                reason = "anti-tamper probe-only root" if probe_only else "VM/bootstrap scaffolding"
                print("[!] selected v14 root is %s (score %d); scanning alternate roots"
                      % (reason, base_score), file=sys.stderr)
                tried = 0
                scan_limit = 8 if probe_only else 4
                for pid in candidates:
                    if pid == current_root or tried >= scan_limit:
                        continue
                    tried += 1
                    if not _set_dump_root(ppath, pid):
                        continue
                    at0 = time.time()
                    try:
                        atext, astats, areqs, abufs = devirt.run_big_stack(
                            devirt.lift_program, job.source_path, ppath, chunk_paths, live and live())
                    except Exception as ex:
                        if os.environ.get("DEVIRT_DEBUG"):
                            print("[*]   root #%d rejected: %s" % (pid, ex), file=sys.stderr)
                        continue
                    araw = atext or ""
                    aclean = _strip_v14_probe_suite(araw)
                    aprobe_only = bool(araw.strip()) and not aclean.strip() and _v14_probe_signature_score(araw) >= 8
                    if aclean.strip() and aclean != araw:
                        atext = aclean
                    ascore = (10 ** 6) if aprobe_only else _v14_scaffold_score(atext or "")
                    label = "probe-only" if aprobe_only else "candidate"
                    print("[*]   root #%d: %s score %d, %d unlifted block(s) (%.1fs)"
                          % (pid, label, ascore, astats.get("errors", 0), time.time() - at0), file=sys.stderr)
                    # Scaffolding/probe score is the primary signal.  On a tie
                    # prefer the candidate with fewer unresolved VM states.
                    if (ascore, astats.get("errors", 0)) < (best[0], best[2].get("errors", 0)):
                        best = (ascore, atext, astats, areqs, abufs, pid)
                    if ascore < 24 and astats.get("errors", 0) == 0:
                        break
                _, text, stats, reqs, bufs, chosen_root = best
                if chosen_root is not None:
                    _set_dump_root(ppath, chosen_root)
                if best[0] < base_score:
                    print("[*] selected alternate payload root #%s (score %d -> %d)"
                          % (chosen_root, base_score, best[0]), file=sys.stderr)

            new = reqs - requested
            print("[*]   %d functions, %d unlifted blocks, %d unstructured jumps, %d new constant requests (%.1fs)"
                  % (stats["functions"], stats["errors"], stats["fallbacks"], len(new), time.time() - t1),
                  file=sys.stderr)
            if (not new and devirt.same_patches(last_bufs, bufs)) or rnd == rounds:
                break
            if quick:
                print("[*]   the full lift needs more constants: continuing with full lifts", file=sys.stderr)
                quick = False
        requested |= reqs
        last_bufs = bufs
        c = dict(cfg)
        c["force_req"] = ";".join(sorted(requested))
        # strings decrypted in place by lifted code the runtime never ran
        c["force_buf"] = bufs
        t1 = time.time()
        body, err = rerun(c)
        if os.environ.get("DEVIRT_TIMING"):
            print("[*]   constant run %.1fs (total %.0fs)" % (time.time() - t1, time.time() - t0), file=sys.stderr)
        if body is None:
            print("[!] constant request run failed: " + err[-500:], file=sys.stderr)
            break
        m = re.search(r"\x00PROTOS ([^\n]*)\n", body)
        if not m or m.group(1).startswith("error:"):
            print("[!] constant request run gave no protos", file=sys.stderr)
            break
        with open(ppath, "w", encoding="utf-8", newline="\n") as f:
            f.write(m.group(1))
        # the raw PROTOS line carries no root evidence: re-apply the
        # trace-time correction so the next round's lift sees the payload
        # root, not the stale bootstrap root (see _apply_dump_root_file)
        _apply_dump_root_file(ppath, root_evidence[0], root_evidence[1])
    if tp:
        tdir = os.environ.get("DEVIRT_TPROTOS_DIR") or os.path.join(job.outdir, "tprotos")
        os.makedirs(tdir, exist_ok=True)
        print("[*] lifting the captured t-protos (SuperFlow programs) with %s fetch..."
              % ("live" if live else "round-driven"), file=sys.stderr)
        try:
            tman, tstats = devirt.lift_tprotos(job.source_path, ppath, chunk_paths, live and live(), tdir)
            print("[*]   t-protos: %d/%d lifted, %d failed (manifest %s/manifest.json)"
                  % (tstats["ok"], tstats["total"], tstats["failed"], tdir), file=sys.stderr)
        except Exception as ex:  # noqa: BLE001
            print("[!] t-proto batch failed: %s: %s" % (type(ex).__name__, ex), file=sys.stderr)
    finished = devirt.finish_text(text or "").strip()
    # The selected proto may be the v14 Roblox anti-analysis fingerprint.
    # Strip only the strongly-recognized probe suite; if nothing remains, this
    # was not the payload root and must not be accepted as deobfuscated source.
    finished = _strip_v14_probe_suite(finished).strip()
    # Avoid duplicate/stale credit headers when the same output path is reused.
    finished = re.sub(r"^(?:-- Devirtualized with Luraph v14\.[789] engine\s*)+", "", finished).lstrip()
    if not finished:
        print("[!] v14.x lifter captured no liftable VM functions; falling back to the behavior trace",
              file=sys.stderr)
        return "no-functions"
    if _looks_like_v14_scaffolding(finished):
        if os.environ.get("DEVIRT_DEBUG"):
            print("[!] refused lift text (%d lines, scaffold score %d):" %
                  (len(finished.splitlines()), _v14_scaffold_score(finished)), file=sys.stderr)
            for ln in finished.splitlines()[:60]:
                print("    | %s" % ln, file=sys.stderr)
        print("[!] refusing v14 static output: selected root is still Luraph VM/bootstrap scaffolding",
              file=sys.stderr)
        return "scaffold-refused"
    header = job.credit_header()
    job.write(dpath, header + finished + "\n")
    return "ok"


def run(job):
    """The whole Luraph pipeline; returns the result file's path."""
    args = job.args
    devirt_on = not args.no_devirt
    source = job.source
    try:
        patched = source if args.no_hooks else patch_entries(source, job.source_path)
    except SyntaxError as e:
        sys.exit("[!] the input is %s: the file is damaged (truncated, or mangled by a paste/upload); "
                 "nothing to run" % e)
    cache_path = harness.load_p2d_cache(job.input, args.studio)
    runner = harness.Runner(job)
    bridge = runner.bridge

    skip = []
    # spin watchdog from the first run: a script ending in a pure-VM endless
    # loop (tamper response, wait for remote code) then stops after a few
    # seconds instead of running into the timeout. DEOB_SPIN_LATE=1: only
    # after a timeout (the old way)
    spin = not os.environ.get("DEOB_SPIN_LATE")
    if spin:
        patched = patch_spin(patched)
    chunks = {}
    raw_chunks = {}     # key -> original source of a loadstring'd VM chunk (for devirt)
    body = None
    trapped = None      # (body, raw output) of the run that hit the last trap
    trapped_kind = None # "anti" or "alloc"
    cfg = None
    lenient_alloc = False
    # EncodingService:DecompressBuffer answers (envlog models the call and
    # requests missing blobs as \0ZSTD lines; decompression happens here)
    zstd_answers = {}
    zstd_reruns = 0
    for attempt in range(1, args.max_runs + 1):
        # (same keys as harness.base_cfg, in the order the harness always had)
        cfg = {"time_budget": args.budget, "dump_strings": args.strings, "executor": args.executor,
               "skip_protos": skip}
        if args.input_text is not None:
            cfg["input_text"] = args.input_text
        if args.no_fold:
            cfg["fold"] = False
        if devirt_on:
            cfg["devirt"] = True
        # Wrong-key allocation deaths are attributed POST-MORTEM by envlog
        # (the statement chain still names the proto that executed the fatal
        # statement) -- no create wrappers are installed: v14 fingerprints mix
        # Lua stack depth into their keys, so a Lua-level wrapper around a
        # native builtin perturbs the key and moves the death point.
        # cfg v14_alloc_trap=true (or "table"/"buffer") still installs the
        # wrapper-based attribution for engines/inputs that tolerate it.
        if lenient_alloc:
            cfg["v14_lenient_create"] = True
        harness.user_cfg(args, cfg)
        if zstd_answers:
            cfg["zstd_patch"] = harness.zstd_seed(zstd_answers)
        if spin:
            cfg["spin"] = SPIN_CHECKS
            cfg["spin_trig"] = True  # Fix B (Sable): emit \0SPINTRIG for the rerun loop below
        print("[*] tracing %s (run %d)..." % (job.input, attempt), file=sys.stderr)
        body, err = runner.run(patched, cfg, chunks)
        if body is None and not spin and err.startswith("timed out") and not bridge:
            # stuck in the script's own code (no environment access, so the
            # runtime never regains control): rerun with a spin watchdog
            print("[*] the script never finished; re-running with a spin watchdog", file=sys.stderr)
            spin = True
            patched = patch_spin(patched)
            chunks = {k: patch_spin(v) for k, v in chunks.items()}
            cfg["spin"] = SPIN_CHECKS
            cfg["spin_trig"] = True  # Fix B (Sable): opt in to spin attribution
            body, err = runner.run(patched, cfg, chunks)
        if body is None:
            harness.save_raw(args.raw)
            runner.finish()
            # inc.15 salvage (general, 2026-09-28): a harness-level kill
            # (stall/timeout) used to lose EVERYTHING, but earlier runs have
            # already captured the loadstring'd VM chunk sources and the
            # mini-chunk bank. A single never-returning C-level call inside
            # VM code (string.unpack-class over a megabyte blob) can neither
            # emit a statement nor abort, so the envlog dump never runs and
            # no Lua-level instrumentation can see it — the run dies here
            # under ANY budget. Bank the captured chunks as LIFT-LANE
            # MATERIAL, never as "recovery" (the honesty rule: an obfuscated
            # VM chunk is not a deliverable), so the row keeps its evidence
            # and the mapper/lifter lanes can work from the files.
            salvaged = 0
            for key, src in raw_chunks.items():
                if isinstance(src, str) and src.strip():
                    job.write(job.path(".chunk_%s.luau" % key), src, encoding="latin-1")
                    salvaged += 1
            if salvaged:
                print("[!] run stalled after capture (%s): banked %d captured chunk(s) as "
                      "lift-lane material — NOT a deliverable (obfuscated VM source)"
                      % (err.strip()[:80], salvaged), file=sys.stderr)
            sys.exit("[!] " + err)
        body = harness.take_p2d(body, cache_path, bridge is not None)
        minis, body = harness.take_minichunks(body)
        for key, src in minis:
            # capture-only: below the re-instrumentation threshold. Saving
            # every intercepted loadstring body is general evidence; the
            # shape/size filter gates re-instrumentation, never capture.
            # They never enter `chunks` -> no rerun, no instrumentation.
            if key not in raw_chunks and src.strip():
                raw_chunks[key] = src
        if minis:
            print("[*] saved %d capture-only loadstring payload(s) (< 4096 B)"
                  % len(minis), file=sys.stderr)
        found, body = harness.take_chunks(body)
        added = 0
        for key, src in found:
            if key not in chunks and args.no_hooks:
                chunks[key] = src
            elif key not in chunks:
                raw_chunks[key] = src
                chunks[key] = patch_chunk(src, job.outdir)
                if spin:
                    chunks[key] = patch_spin(chunks[key])
                added += 1
        if added:
            print("[*] script loadstring'd %d new VM chunk(s); instrumenting and re-running" % added, file=sys.stderr)
            continue
        # EncodingService payload decompression: answer misses, then re-run
        # (the VM boots on the decompressed bytes, so the next run traces it)
        zreq, body = harness.take_zstd(body)
        if zreq and zstd_reruns < 6 and attempt < args.max_runs:
            fresh = [(k, alg, b64) for k, alg, b64 in zreq if k not in zstd_answers]
            if fresh:
                import base64 as _b64
                for key, alg, b64 in fresh:
                    data = _b64.b64decode(b64)
                    out = harness.decompress_blob(alg, data)
                    zstd_answers[key] = out
                    print("[*] EncodingService:%s decompressed %d -> %d bytes (key %s)" %
                          (alg, len(data), len(out), key), file=sys.stderr)
                zstd_reruns += 1
                print("[*] re-running with %d decompression answer(s)" % len(zstd_answers), file=sys.stderr)
                continue
        alloc_trig = re.search(r"\x00ALLOCTRIGGER (\d+)(?: ([^ \n]+))?(?: ([^\n]+))?", body)
        trig = re.search(r"\x00TRIGGER (\d+)", body)
        # Fix B (Sable 2026-09-28): the spin watchdog's endless-loop verdict now
        # carries an attribution (\0SPINTRIG <pid>, the most recent closure
        # entry before idle accumulated). Treat it exactly like a tamper
        # trigger: disable that function and re-run, so the script can progress
        # PAST its own wait/punishment spin instead of dying with a partial
        # trace. The keep-if-shorter rollbacks below protect against bad
        # attributions (a skip that shortens the run is rolled back).
        spin_trig = re.search(r"\x00SPINTRIG (\d+)", body)
        active_trig = alloc_trig or trig or spin_trig

        if (trapped is not None and trapped_kind != "alloc"
                and trace.stmt_count(body) < trace.stmt_count(trapped[0])):
            # disabling that function made the script stop earlier: the trap
            # is the script's own check (e.g. LPH_CRASH() after a failed
            # license check), not an environment divergence. Keep that run.
            # Allocation-probe helpers are different: shortening the rerun is
            # expected, so never roll those back merely because fewer probe
            # statements executed.
            print("[*] disabling function #%d made the script stop earlier: it is the script's own "
                  "crash check; keeping run %d" % (skip[-1], attempt - 1), file=sys.stderr)
            body, harness.LAST_RAW[0] = trapped
            skip.pop()
            break

        if not active_trig:
            # Some v14.8/v14.9 fingerprints derive an invalid allocation size
            # when one Roblox-only probe differs from the standalone runtime.
            # Retry once with recovery-only create wrappers.  Native behavior
            # remains the first run and every normal-size allocation remains
            # native even in the recovery run.
            if (os.environ.get("DEOB_V14_LENIENT_ALLOC")
                    and not lenient_alloc and attempt < args.max_runs
                    and "size out of range" in body
                    and "script error:" in body):
                print("[*] v14.x allocation fingerprint diverged; re-running once with lenient probe allocations",
                      file=sys.stderr)
                lenient_alloc = True
                continue
            if (not lenient_alloc and "size out of range" in body and "script error:" in body):
                print("[*] v14.x allocation fingerprint diverged; keeping the first trace (lenient retry disabled for speed)",
                      file=sys.stderr)
            # A skip can make the next run stop EARLIER with no trigger at all
            # (e.g. the attributed "helper" was the VM interpreter itself, so
            # skipping it collapses the script into an immediate nil-call).
            # The trapped run is then strictly more informative: keep it.
            if (trapped is not None
                    and trace.stmt_count(body) < trace.stmt_count(trapped[0])):
                body, harness.LAST_RAW[0] = trapped
                skip.pop()
            break
        trapped = (body, harness.LAST_RAW[0])
        trapped_kind = "alloc" if alloc_trig else ("spin" if spin_trig else "anti")
        pid = int(active_trig.group(1))
        if pid in skip:
            what = ("allocation fingerprint" if alloc_trig
                    else "spin region" if spin_trig else "anti-tamper trigger")
            print("[!] %s helper #%d fired again; giving up on reruns" % (what, pid), file=sys.stderr)
            break
        if alloc_trig:
            kind = alloc_trig.group(2) or "create"
            size = (alloc_trig.group(3) or "?").strip()
            if kind == "death":
                print("[*] v14.x wrong-key allocation death attributed to helper #%d (%s); "
                      "disabling only that helper and re-running" % (pid, size), file=sys.stderr)
            else:
                print("[*] v14.x allocation fingerprint helper #%d hit invalid %s.create(%s); "
                      "disabling only that helper and re-running" % (pid, kind, size), file=sys.stderr)
        elif spin_trig:
            print("[*] endless-loop region attributed to function #%d; disabling it and re-running" % pid,
                  file=sys.stderr)
        else:
            print("[*] anti-tamper trap reached through function #%d; disabling it and re-running" % pid,
                  file=sys.stderr)
        skip.append(pid)

    run_text = harness.trace_text(body)     # the run the constant rounds must repeat
    body = harness.p2d_miss(body, cache_path)
    if not devirt_on:
        runner.finish()
    harness.save_raw(args.raw)
    body = re.sub(r"\x00ALLOCTRIGGER \d+(?: [^ \n]+)?(?: [^\n]+)?\n?", "", body)
    body = re.sub(r"\x00TRIGGER \d+\n?", "", body)
    body = re.sub(r"\x00SPINTRIG \d+\n?", "", body)
    protos_json, body = trace.take_line(body, "PROTOS")
    protos_json, root_hint, root_ranked = _apply_root_hint(protos_json, body)
    force, body = trace.take_line(body, "FORCE")
    if force is not None and devirt_on:
        print("[*] constants decoded on request: " + force, file=sys.stderr)
    unscrambled, body = trace.take_line(body, "UNSCRAMBLED")
    if unscrambled is not None and devirt_on:
        print("[*] %s function(s) scrambled by the script's LPH_CRASH(): dumped as they were "
              "when first created" % unscrambled, file=sys.stderr)
    body, strings = trace.take_strings(body)

    notes = ["anti-tamper trap functions disabled: %s" % ", ".join("#%d" % p for p in skip)] if skip else []
    text = trace.header(job.input, notes) + body

    def write_trace():
        job.write(job.trace_path, trace.render(text, args))

    def semantic_trace_candidate():
        """Return compact payload source when the static v14 lift cannot finish.

        v2 (output-path repair): the trace's own rendered body - machine layer
        stripped, proved-infinite loops restored, compile-gated - is the
        primary candidate because it is the complete script-level behavior
        the run exhibited.  Root-pid attribution and the print/warn observable
        subset remain as fallbacks for bodies the full pass rejects.  The old
        size-ratio heuristic that replaced the full body with the observable
        subset (1-print packages for 155-statement payloads) is gone:
        attribution only yields to observables when it is still
        probe-dominated.  (Nightjar's 0440267 dual-surface repair is absorbed
        here: its luau-ast compile gate now guards the full-body branch, and
        the bad-marker check applies to CODE lines only.)
        """
        full = _full_body_trace_source(body)
        if full is not None:
            return full
        attributed = _payload_trace_source(body, root_hint)
        observable = _observable_trace_source(body)
        if attributed is not None:
            rendered = attributed
            # Root attribution in v14 can still point at the bootstrap invocation
            # (an invocation full of fingerprint probes).  If the attributed body
            # is still probe-dominated while envlog directly observed concrete
            # print/warn calls, prefer the observed calls; a real payload body is
            # NEVER traded away for a subset merely because it is longer.
            if observable is not None and _v14_probe_signature_score(rendered) >= 8:
                rendered = observable
        elif observable is not None:
            rendered = observable
        else:
            try:
                if trace.stmt_count(body) > 24:
                    return None
                rendered = trace.render(text, args)
            except Exception:
                return None
        bad = (
            "[envlog]", "loadstring() of", "repeat forever",
            "stopped in an endless loop", "script error:",
            "removed at so its gonna be shit",
        )
        # Diagnostic markers only disqualify when they appear in CODE: the
        # full trace render carries them in status-line comments for
        # perfectly good payload candidates.
        low = "\n".join(
            ln for ln in rendered.splitlines()
            if ln.strip() and not ln.lstrip().startswith("--")
        ).lower()
        if any(x.lower() in low for x in bad):
            return None
        lines = rendered.splitlines()
        # trace.header() is a leading comment block.  Strip only that prefix;
        # keep comments that belong to the recovered payload itself.
        while lines and (not lines[0].strip() or lines[0].lstrip().startswith("--")):
            lines.pop(0)
        candidate = "\n".join(lines).strip()
        if not candidate:
            return None
        code_lines = [ln for ln in lines if ln.strip() and not ln.lstrip().startswith("--")]
        if not code_lines:
            return None
        # Size caps: a full/attributed payload source is the recovery result
        # itself and may be a multi-statement script (the old 12000-B/80-line
        # caps dropped GUI-hub payloads whole -- D1(b)); the last-resort
        # tiny-trace path keeps the conservative limits.
        tiny = attributed is None and observable is None
        if tiny:
            if len(candidate.encode("utf-8", "replace")) > 12000:
                return None
            if len(code_lines) > 80:
                return None
        elif len(candidate.encode("utf-8", "replace")) > 400000:
            return None
        return _strip_trace_comments(candidate).strip() + "\n"

    def write_semantic_candidate(candidate):
        candidate = _hoist_escaping_locals(candidate)
        spath = job.path(".semantic.luau")
        job.write(spath, job.credit_header() + candidate)
        print("[*] static v14 lift resolved to bootstrap/runtime scaffolding; "
              "using compact trace-assisted payload reconstruction", file=sys.stderr)
        # Honesty marker for the packaging/verify lanes: a semantic body is
        # the OBSERVED script-level behavior; if VM-source chunks were
        # intercepted but never lifted, the payload's static program is still
        # behind a barrier and the row verdict must account for it.
        unlifted = [k for k, s in raw_chunks.items()
                    if isinstance(s, str) and s.strip() and _looks_like_vm_source(s)]
        if unlifted:
            print("[!] semantic body is the observed behavior; %d intercepted VM-source "
                  "chunk(s) (%s) remain UNLIFTED - payload barriers, not machine layer; "
                  "the row verdict must count them" % (len(unlifted), ", ".join(unlifted)),
                  file=sys.stderr)
        return spath

    def write_recovered_loadstring():
        """Return the deepest runtime-intercepted loadstring body as source.

        The runtime trace is diagnostic output, not deobfuscated source.  When
        Luraph hands execution to a loadstring payload and the VM lifter later
        fails, that intercepted payload is a strictly better recovery result
        than a statement-by-statement envlog trace (which may just follow a
        decoy/endless-loop path) - but ONLY when the chunk is plain source.
        A chunk that is itself obfuscated VM source (the 047c2508-class
        `return({k=function(...)end,...})` dispatch table) is machine code,
        never a deliverable; it stays on disk as a chunk artifact for the
        mapper/lifter lanes instead.
        """
        if not raw_chunks:
            return None

        # Dicts preserve insertion order.  The newest chunk is normally the
        # deepest stage reached by nested loadstring calls.  Walk backwards so
        # empty/whitespace-only chunks do not win.
        for key, src in reversed(list(raw_chunks.items())):
            if not isinstance(src, str) or not src.strip():
                continue
            if _looks_like_vm_source(src):
                print("[!] intercepted chunk %s looks like Luraph VM source, not plain "
                      "source; keeping it as a chunk artifact instead of delivering it",
                      file=sys.stderr)
                continue
            rpath = job.path(".loadstring_recovered.lua")
            banner = ""
            job.write(rpath, banner + src, encoding="latin-1")
            print(
                "[*] using intercepted loadstring payload as recovery output "
                "(%d bytes, chunk %s)" % (len(src.encode("latin-1", errors="replace")), key),
                file=sys.stderr,
            )
            return rpath
        return None

    # the trace is the result only without devirtualization or when lifting
    # fails: otherwise skip its readability pass (minutes on a 250k-statement trace)
    if not (devirt_on and not job.debug):
        write_trace()
    if strings is not None:
        job.write(job.path(".strings.txt"), strings)
    dpath = job.path(".devirt.luau")
    # Never let a rejected/partial result from an earlier invocation win this run.
    try:
        os.remove(dpath)
    except FileNotFoundError:
        pass
    if protos_json is not None:
        ppath = job.path(".protos.json")
        if protos_json.startswith("error:"):
            print("[!] proto capture failed: " + protos_json, file=sys.stderr)
        else:
            job.write(ppath, protos_json)
            if devirt_on:
                # the lifter needs the original source of every VM chunk it
                # will map: the INSTRUMENTED ones only. raw_chunks is a
                # superset since the MINICHUNK capture (dbab9d0): capture-only
                # loadstring bodies (<4096 B, e.g. non-Lua art decoys) are
                # evidence, never lift sources — the dump has no protos for
                # them, and analyze_source's luau-ast parse of non-Lua text
                # raised SyntaxError that killed the whole devirtualize (the
                # run degraded to semantic-only). RED: 071ece4a @ HEAD.
                chunk_paths = [job.write(job.path(".chunk_%s.luau" % key), src, encoding="latin-1")
                               for key, src in raw_chunks.items() if key in chunks]
                lift(job, runner, patched, cfg, chunks, run_text, ppath, dpath, chunk_paths,
                     root_evidence=(root_hint, root_ranked))
    runner.finish()
    trace.status_line(body)
    if os.environ.get("DEVIRT_SEMDUMP"):
        # Diagnostic only (no behavior change): persist the exact inputs the
        # semantic emitter sees, so the output path can be developed and
        # regression-tested offline without re-running samples.
        try:
            with open(os.environ["DEVIRT_SEMDUMP"], "w", encoding="utf-8", newline="\n") as f:
                f.write("root_hint=%r\n" % (root_hint,))
                f.write("raw_chunks=%r\n" % (list(raw_chunks),))
                f.write("----BODY----\n")
                f.write(body)
        except OSError as ex:  # noqa: BLE001
            print("[!] DEVIRT_SEMDUMP write failed: %s" % ex, file=sys.stderr)
    semantic = semantic_trace_candidate() if devirt_on else None
    if devirt_on and os.path.exists(dpath):
        # A lift full of calls to nil means the VM was misread.  Prefer a
        # directly intercepted loadstring body over the behavior trace.
        with open(dpath, encoding="utf-8", errors="replace") as f:
            lifted = f.read()

        if _looks_like_v14_scaffolding(lifted):
            print("[!] rejected devirtualized output because it still contains Luraph VM/bootstrap scaffolding",
                  file=sys.stderr)
            if not job.debug:
                os.remove(dpath)
            if semantic is not None:
                return write_semantic_candidate(semantic)
            recovered = write_recovered_loadstring()
            if recovered is not None:
                return recovered
            raise RuntimeError("v14 payload root could not be isolated from Luraph runtime scaffolding")

        # A one/few-statement payload must not turn into thousands of lines of
        # Luraph bootstrap code.  Known unresolved runtime helpers are another
        # strong sign that the static root followed the loader instead of the
        # payload.  In that narrow case, the fully observed compact trace is a
        # better semantic reconstruction.
        if semantic is not None:
            llines = max(1, lifted.count("\n"))
            slines = max(1, semantic.count("\n"))
            unresolved = ("luraph_runtime" in lifted or
                          "unresolved Luraph runtime helper" in lifted or
                          "devirt:" in lifted)
            direct_observable = all(
                (not ln.strip()) or ln.lstrip().startswith("--") or
                re.match(r"^(?:print|warn)\s*\(", ln.strip())
                for ln in semantic.splitlines()
            )
            static_missed_observable = (
                direct_observable and
                (("print(" in semantic and "print(" not in lifted) or
                 ("warn(" in semantic and "warn(" not in lifted))
            )
            if unresolved or static_missed_observable or (llines > 200 and llines > slines * 10):
                return write_semantic_candidate(semantic)

        nil_calls = lifted.count("(nil)(")
        if nil_calls < 50 or nil_calls * 100 < lifted.count("\n"):
            return dpath
        print("[!] the devirtualized output is broken (%d calls of nil)" % nil_calls, file=sys.stderr)
        if not job.debug:
            os.remove(dpath)
        recovered = write_recovered_loadstring()
        if recovered is not None:
            return recovered
        if getattr(args, "trace_fallback", False):
            if not os.path.exists(job.trace_path):
                write_trace()
            return job.trace_path
        raise RuntimeError("devirtualized output was invalid and no intercepted loadstring payload was available")

    if devirt_on:
        if semantic is not None:
            return write_semantic_candidate(semantic)
        recovered = write_recovered_loadstring()
        if recovered is not None:
            return recovered
        if getattr(args, "trace_fallback", False):
            print("[!] devirtualization produced no source; returning behaviour trace because --trace-fallback was requested",
                  file=sys.stderr)
            if not os.path.exists(job.trace_path):
                write_trace()
            return job.trace_path
        raise RuntimeError(
            "devirtualization produced no source and no intercepted loadstring payload; "
            "rerun with --debug for diagnostics or --trace-fallback if you explicitly want the behavior trace"
        )

    # --no-devirt intentionally asks for the behavior trace.
    if not os.path.exists(job.trace_path):
        write_trace()
    return job.trace_path


def lift(job, runner, patched, cfg, chunks, run_text, ppath, dpath, chunk_paths,
         root_evidence=(None, ())):
    """devirtualize() with its constant rounds answered by one long-lived
    harness (started now, so the script runs while round 1 walks); a fresh
    run per round if it fails or behaves differently."""
    args = job.args
    bridge = runner.bridge
    server = [None]
    synced = [False]    # the long-lived harness made the current dump
    if not bridge and not os.environ.get("DEOB_NO_SERVE"):
        server[0] = harness.HarnessServer(runner.luau, patched, cfg, chunks)
        server.append(False)    # its first run not checked yet

    def live():
        hs = server[0]
        if hs is None or not synced[0] or os.environ.get("DEOB_NO_FETCH"):
            return None
        return lambda paths, bufs: hs.fetch(paths, bufs, args.timeout)

    def validate_server():
        # Eager first-reply validation: the server's start run (in __init__)
        # must trace the same as the offline run it mirrors. Validated here
        # instead of lazily in rerun()'s first call -- a fixed-point round 1
        # never calls rerun(), which used to leave `synced` False and made
        # live() return None for the whole run (0047 run 3: the batch lifted
        # with fetcher=None while a healthy server sat idle).
        hs = server[0]
        if hs is None or server[1]:
            return
        server[1] = True
        first, err = hs.reply(args.timeout)
        if os.environ.get("DEOB_SERVE_DIFF") and first is not None:
            for nm, tx in (("run", run_text), ("served", harness.trace_text(first))):
                with open(job.path(".serve_%s.txt" % nm), "w", encoding="utf-8") as f:
                    f.write(tx)
        if first is None or not harness.same_trace(harness.trace_text(first), run_text):
            print("[!] the long-lived harness %s; running the script once per round instead"
                  % ("failed: " + err[-300:] if first is None else "traced differently"),
                  file=sys.stderr)
            hs.close()
            server[0] = None
        else:
            synced[0] = True

    def rerun(c):
        synced[0] = False
        if bridge:
            return runner.run(patched, c, chunks)
        hs = server[0]
        if hs is not None and not server[1]:
            validate_server()
            hs = server[0]
        if hs is not None:
            res = hs.request(c, args.timeout)
            if res[0] is not None:
                synced[0] = True
                return res
            print("[!] the long-lived harness failed: %s; running the script once per round "
                  "instead" % res[1][-300:], file=sys.stderr)
            hs.close()
            server[0] = None
        return runner.run(patched, c, chunks)
    validate_server()
    try:
        devirtualize(job, ppath, dpath, cfg, rerun, chunk_paths, live,
                     root_evidence=root_evidence)
    except Exception as e:
        # never lose the run over a lifter bug: the trace is still a result
        print("[!] devirtualization failed: %s: %s" % (type(e).__name__, e), file=sys.stderr)
        if os.environ.get("DEVIRT_TB"):
            import traceback
            traceback.print_exc()
    finally:
        if server[0] is not None:
            server[0].close()
