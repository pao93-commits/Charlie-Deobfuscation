#!/usr/bin/env python3
"""d033_make_runner.py -- build the instrumented d033 chunk-VM runner.

- pretty-prints chunk_source.luau (inserts newlines after ';' OUTSIDE string
  literals, so Luau error messages get usable line numbers)
- emits require()-able string modules for the chunk source and bytecode
- applies trace/dump patches to the [94] interpreter
- writes gen/runner.luau with Roblox stub env + trace sinks

Usage: d033_make_runner.py [--trace] [--dump]
"""
import os
import sys

ROOT = "/home/z/my-project"
WORK = os.path.join(ROOT, "work", "d033")
GEN = os.path.join(WORK, "gen")
BIN = os.path.join(ROOT, "Charlie-Deobfuscation", "luraph-deob", "bin")

TRACE = "--trace" in sys.argv
DUMP = "--dump" in sys.argv


def esc(s: bytes) -> str:
    out = []
    for b in s:
        c = chr(b)
        if c == '"':
            out.append('\\"')
        elif c == "\\":
            out.append("\\\\")
        elif c == "\n":
            out.append("\\n")
        elif 32 <= b < 127:
            out.append(c)
        else:
            out.append("\\x%02x" % b)
    return '"' + "".join(out) + '"'


def pretty(src: str) -> str:
    out = []
    i, n = 0, len(src)
    in_str = None
    while i < n:
        c = src[i]
        if in_str:
            out.append(c)
            if c == "\\":
                out.append(src[i + 1])
                i += 2
                continue
            if c == in_str:
                in_str = None
            i += 1
            continue
        if c in ('"', "'"):
            in_str = c
            out.append(c)
            i += 1
            continue
        if c == ";":
            out.append(";\n")
            i += 1
            continue
        out.append(c)
        i += 1
    return "".join(out)


def main():
    os.makedirs(GEN, exist_ok=True)
    src = open(os.path.join(WORK, "chunk_source.luau"), encoding="utf-8").read()
    pretty_src = pretty(src)

    # Patch A: [94] instruction trace at loop head
    anchor_a = "while true do local nm,Qm=Q[_];"
    cnt_a = pretty_src.count(anchor_a)
    assert cnt_a == 1, f"[94] loop anchor count={cnt_a}"
    if TRACE:
        # fault-protected operand reads: the operand tables are lazy-decode
        # views; forcing a read the dispatch would not make must not crash
        pr = "(function()local o,v=pcall(function() return %s end) if o then return v end return 'E' end)()"
        probe = "\n__T94(__PID,_,nm," + ",".join(pr % x for x in ["b[_]", "Z[_]", "L[_]", "K[_]", "z[_]"]) + ");\n"
        pretty_src = pretty_src.replace(
            anchor_a,
            anchor_a + probe,
            1,
        )
        print("[+] [94] loop trace patched")

    # Patch B: [94] entry bundle dump
    anchor_b = "[94]=function(n,Q,G,G,x,K,K,K,Z,_,S,L,I,O,k,b,z,r,r)"
    cnt_b = pretty_src.count(anchor_b)
    assert cnt_b == 1, f"[94] entry anchor count={cnt_b}"
    if TRACE:
        pretty_src = pretty_src.replace(anchor_b, anchor_b + "__PID=(__PID or 0)+1;__TRACE2('94',__PID);", 1)
        print("[+] [94] entry probe patched")
    if DUMP:
        pretty_src = pretty_src.replace(
            anchor_b,
            anchor_b + "__DUMP('94',n,Q,G,x,K,Z,_,S,L,I,O,k,b,z,r);",
            1,
        )
        print("[+] [94] entry dump patched")

    # Patch C: driver phase entry probes (sampled in the sink)
    phases = {
        "xB": ",xB=function(n,Q,G,x,K,Z,_,S,L)",
        "kB": ",kB=function(n,n,Q,G,x,K,Z)",
        "nB": ",nB=function(n,Q,G,x,K,Z,_,S,L,I)",
        "AB": ",AB=function(n,Q,G,x,K,Z,_)",
        "hB": ",hB=function(n,Q,G,x,K,Z,_)",
        "BB": ",BB=function(n,Q,G,x,K,Z,_,S)",
        "eB": ",eB=function(n,n,Q,G,x,K,Z,_)",
        "UB": ",UB=function(n,Q,G,x,K,Z,_,S,L)",
        "sB": ",sB=function(n,Q,G,x,K,Z,_,S)",
        "jB": ",jB=function(n,Q,G,x,K,Z,_,S,L)",
        "mB": ",mB=function(n,Q,G,x,K,Z,_,S,L,I,...)",
        "JB": ",JB=function(n)",
        "MB": ",MB=function(n,Q,G,x)",
        "RB": ",RB=function(n,Q,G,x)",
    }
    for nm, anchor in phases.items():
        cnt = pretty_src.count(anchor)
        assert cnt == 1, f"{nm} anchor count={cnt}"
        pretty_src = pretty_src.replace(anchor, anchor + f"__TRACE2('{nm}');", 1)
    print("[+] driver phase probes patched")

    # Patch D2: cB machine loop trace
    anchor_m = "while Q do if z<=17 then"
    cnt_m = pretty_src.count(anchor_m)
    print(f"[*] cB machine loop anchor count={cnt_m}")
    if TRACE and cnt_m == 1:
        pretty_src = pretty_src.replace(
            anchor_m,
            anchor_m.replace("if z<=17", "__MCB(z,r,y,B,D,d,f,g,p,U,h); if z<=17", 1),
            1,
        )
        print("[+] cB machine loop trace patched")

    # Patch D: cB entry probe
    anchor_cb = "cB=function(n,...)"
    assert pretty_src.count(anchor_cb) == 1, "cB anchor"
    if TRACE:
        pretty_src = pretty_src.replace(anchor_cb, anchor_cb + "__TRACE2('cB',#{...});", 1)
        print("[+] cB entry probe patched")

    # Patch E: [76] specialized executor loop head + entries of other factories
    anchor_f = "while true do local F=I[d];"
    cnt_f = pretty_src.count(anchor_f)
    print(f"[*] [76] loop anchor count={cnt_f}")
    if TRACE and cnt_f >= 1:
        pretty_src = pretty_src.replace(
            anchor_f, anchor_f + "__TRACE2('F',d,F);", 1
        )
        print("[+] [76] loop trace patched")

    factories = {
        "76": "[76]=function(n,Q,G,G,x,K,Z,Z,_,S,L,I,O,k,b,z,r,E,E)",
        "59": "[59]=function(n,Q,G,G,x,x,x,x,K,Z,_,S,L,I,O,k,b,z)",
    }
    for nm, anchor in factories.items():
        cnt = pretty_src.count(anchor)
        print(f"[*] factory [{nm}] anchor count={cnt}")
        if cnt == 1 and DUMP:
            args = "n,Q,G,x,K,Z,_,S,L,I,O,k,b,z,r,E"
            pretty_src = pretty_src.replace(
                anchor, anchor + f"__DUMP('f{nm}',{args});", 1
            )
            print(f"[+] [{nm}] entry dump patched")
    # Patch F: payload closure inner-entry markers
    clo = {
        "C14": "return function()local Q=G._0x7676.enabled;",
        "C15": "return function()if not(Q._0x7522.enabled)then",
        "C21": "return function()if G._0x7676.enabled then",
        "C43": "return function()if not(G._0x767",
        "C112": "return function()if not(Q._0x22ce.enabled)then",
    }
    for nm, anchor in clo.items():
        cnt = pretty_src.count(anchor)
        if cnt == 1:
            pretty_src = pretty_src.replace(
                anchor,
                anchor.replace("return function()", "return function()__TRACE2('" + nm + "');", 1),
                1,
            )
            print(f"[+] closure {nm} probe patched")
        else:
            print(f"[!] closure {nm} anchor count={cnt}")
    print("[*] closure probes done")

    # Patch F: diagnostic on the lazy-decode __index failure (state 59):
    # `local Z,r,E,y=u[x],K,J[-2],0;` -> dump u/J/C/x when Z is nil
    anchor_s59 = "local Z,r,E,y=u[x],K,J[-2],0;"
    cnt_s59 = pretty_src.count(anchor_s59)
    print(f"[*] state59 anchor count={cnt_s59}")
    if cnt_s59 >= 1 and DUMP:
        pretty_src = pretty_src.replace(
            anchor_s59,
            anchor_s59 + "if Z==nil then __S59(u,J,C,x); end;",
            1,
        )
        print("[+] state59 diagnostic patched")

    open(os.path.join(GEN, "chunk_pretty.luau"), "w", encoding="utf-8").write(pretty_src)
    open(os.path.join(GEN, "chunk_text.luau"), "w", encoding="utf-8").write(
        "return " + esc(pretty_src.encode("utf-8")) + "\n"
    )
    bts = open(os.path.join(WORK, "bytecode.bin"), "rb").read()
    open(os.path.join(GEN, "bytecode_text.luau"), "w", encoding="utf-8").write(
        "return " + esc(bts) + "\n"
    )
    print(f"[*] chunk_text {len(pretty_src)}B, bytecode_text {len(bts)}B")

    # runner
    runner = open(os.path.join(ROOT, "scripts", "d033_runner_template.luau"), encoding="utf-8").read()
    open(os.path.join(GEN, "runner.luau"), "w", encoding="utf-8").write(runner)
    env_src = open(os.path.join(ROOT, "scripts", "roblox_env.luau"), encoding="utf-8").read()
    # the env module runs in an ISOLATED environment under require(); convert
    # its getfenv() export block into a return table, which the runner copies
    # into its own (shared-with-chunk) globals.
    import re as _re
    m = _re.search(
        r"-- export the datatype surface.*?G\.workspace = workspace\nend",
        env_src,
        _re.S,
    )
    ret_block = (
        "-- export as a table (require() modules have isolated envs; the\n"
        "-- runner copies these into its globals)\nreturn {\n"
        "    Enum = Enum, Random = Random, Vector3 = Vector3, Vector2 = Vector2,\n"
        "    CFrame = CFrame, UDim = UDim, UDim2 = UDim2, Instance = Instance,\n"
        "    Path2DControlPoint = Path2DControlPoint, game = game, workspace = workspace,\n"
        "}\n"
    )
    if m:
        # remove the getfenv() export block from its original position and
        # append the return table at the END of the file: `return` must be the
        # last statement of the module or the require() fails to compile
        # ("Expected <eof>, got ..."). The original in-place replacement left
        # trailing code after the return and broke the module.
        body = env_src[: m.start()] + env_src[m.end():]
        env_src = body.rstrip() + "\n\n" + ret_block
    else:
        env_src += "\n" + ret_block
    open(os.path.join(GEN, "roblox_env.luau"), "w", encoding="utf-8").write(env_src)
    print(f"[*] gen/ ready: chunk_text, bytecode_text, runner, roblox_env")
    print(f"[*] run: {BIN}/luau {GEN}/runner.luau -- --trace")


if __name__ == "__main__":
    main()
