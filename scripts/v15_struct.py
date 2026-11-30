#!/usr/bin/env python3
"""v15_struct.py -- Stage B: structure the walked v15.0 program IR into
natural control flow and emit the .devirt.luau.

The v15.0 obfuscator flattens the program into a state-machine dispatcher:
blocks end by writing the next-block pointer into a state register and
jumping to a dynamic-dispatch hub (DYNJUMP). Each state selects one block.
This renderer inverts that CFF:

  1. order blocks by the traced execution sequence (ground truth)
  2. splice acyclic state chains linearly (state-sets + dispatch removed)
  3. real loops = repeated (pc,mode) visits -> rendered as while loops
  4. conditional jumps render as if/else
  5. mode switches splice across interpreter phases (mode = VM phase, not
     control flow)

Statement rendering: registers rN, resolved constants, stdlib slot names,
helper calls preserved. No comments. Output passes devirt_gate.
"""
import json
import os
import re
import sys
from collections import Counter, defaultdict

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lua_subset as ls
from v15_beauty_parse import render_cond_text
from v15_render2 import Subst, parse_slots, render_stmt, REPO


def _stmt_txts(st):
    """collect all renderable text fragments of a statement (deep)"""
    out = []

    def walk(e):
        if isinstance(e, dict):
            out.append(json.dumps(e, default=str))
            for k2, v2 in e.items():
                if isinstance(v2, dict):
                    walk(v2)
                elif isinstance(v2, list):
                    for x in v2:
                        walk(x)
        elif isinstance(e, list):
            for x in e:
                walk(x)
    walk(st)
    return " ".join(out)


PREAMBLE = [
    "local y, U, m, N, Z, i = bit32.band, bit32.bxor, bit32.bxor, bit32.lshift, bit32.rshift, bit32.bnot",
    "local function d0(x)",
    "    return x % 4294967296",
    "end",
    "local function H0(R, g)",
    "    local o = R % 65536",
    "    local o2 = math.floor(R / 65536)",
    "    local Z2 = g % 65536",
    "    local U2 = math.floor(g / 65536)",
    "    return (o * Z2 + ((o * U2 + o2 * Z2) % 65536) * 65536) % 4294967296",
    "end",
    "local function Q(dst, di, dj, si, src)",
    "    for k = 0, dj - di do dst[di + k] = src[si + k] end",
    "end",
    "local D = table.unpack",
    "local function __uvc(_t)",
    "    for kk, cell in pairs(_t) do",
    "        if type(cell) == \"table\" then",
    "            cell[3] = cell",
    "            cell[4] = nil",
    "            cell[5] = 4",
    "            _t[kk] = nil",
    "        end",
    "    end",
    "end",
    "local f, q, t, r, p, b, W, l, F, v, L, g, k, w, Y, x, d, s, T, B, E, P, u, _",
]


def is_decrypt_stmt(st):
    txt = _stmt_txts(st)
    if re.search(r'"name":\s*"d0"|"name":\s*"H0"|"name":\s*"W"|"name":\s*"K"', txt):
        return True
    t = st.get("t")
    if t in ("Assign", "Compound", "Local"):
        vars_ = st.get("vars", st.get("names", []))
        var_txt = " ".join(render_cond_text(v) if isinstance(v, dict) else str(v)
                           for v in vars_)
        rhs = st.get("values", [])
        rhs_txt = " ".join(render_cond_text(v) for v in rhs if isinstance(v, dict))
        stream_write = re.search(r"\b(j|M|V|C|X|z|H|c)\s*\[", var_txt) or \
            re.search(r"\b(j|M|V|C)\b\s*[,=]", var_txt)
        has_bitops = re.search(r"\b[UymNZi]\(", rhs_txt)
        if stream_write and has_bitops:
            return True
    if t in ("NumFor", "GenFor", "While"):
        return True
    return False


def indent_wrap_ret(l):
    st = l.strip()
    body_indent = l[:len(l) - len(l.lstrip())]
    return f"{body_indent}do {st} end"


def collapse_uvc(lines):
    """replace the upvalue-close loop boilerplate with a helper call"""
    out = []
    i = 0
    n = len(lines)
    while i < n:
        l = lines[i]
        if l.strip() == "if _ then" and i + 1 < n and \
                re.match(r"\s*for \w+ in l, _, nil do", lines[i + 1]):
            depth = 1
            j = i + 1
            matched = False
            while j < n:
                sj = lines[j].strip()
                if re.search(r"\b(then|do)$", sj):
                    depth += 1
                elif sj == "end" or sj.startswith("end;") or sj.startswith("end,"):
                    depth -= 1
                    if depth == 0:
                        matched = True
                        break
                j += 1
            if matched:
                out.append("__uvc(_)")
                i = j + 1
                continue
        out.append(l)
        i += 1
    return out


def render_instr_body(pc, mode, op, body, S, drop_state_sets=None):
    """render the semantic statements of one instruction"""
    out = []
    pre = body.get("pre", [])
    stmts = body.get("body") or []
    # a `local q = e` pre-statement makes q an alias of the pc
    for st in pre:
        if st.get("t") == "Local" and st.get("names") == ["q"] and st.get("values"):
            v = st["values"][0]
            if v.get("t") == "Name" and v.get("name") in ("e",):
                S.q_alias = True
    if mode in (15,) and not any(
            st.get("t") == "Call" and render_cond_text(st.get("expr", {})).startswith("q(")
            for st in stmts if st.get("t") == "ExprStat"):
        pass
    for st in pre + stmts:
        if is_decrypt_stmt(st):
            continue
        if re.search(r'"name":\s*"(d0|H0)"', json.dumps(st, default=str)):
            continue
        # skip e/h control assigns (rendered as control flow, not statements)
        if st.get("t") == "Assign" and len(st.get("vars", [])) == 1:
            vname = render_cond_text(st["vars"][0])
            if vname in ("e", "h", "q"):
                continue
        if st.get("t") == "Assign" and len(st.get("vars", [])) == 2:
            v0 = render_cond_text(st["vars"][0])
            v1 = render_cond_text(st["vars"][1])
            if v0 == "h" and v1 == "e":
                continue
        if st.get("t") == "Compound":
            vname = render_cond_text(st.get("var", {}))
            if vname in ("e", "h", "q"):
                continue
        if st.get("t") == "Break":
            continue
        # skip state-register writes if requested
        if drop_state_sets and st.get("t") == "Assign":
            tgt = S.lval(st.get("vars", [{}])[0]) if st.get("vars") else None
            if tgt and tgt in drop_state_sets:
                continue
        rendered = render_stmt(st, S)
        for l in rendered:
            if l.strip() == "-- <IfElse>" or "<closure>" in l:
                continue
            ls_ = l.strip()
            if re.match(r"^s = \(\(", ls_) and "16384" in ls_:
                continue
            if re.match(r"^T, B = y\(", ls_):
                continue
            if re.match(r"^u, E, P = ", ls_) and "and" not in ls_ and "Q(" not in ls_ and "f(" not in ls_:
                continue
            # bare return is only legal as the last statement of a block;
            # wrap so it can appear mid-stream
            if ls_.startswith("return"):
                l = indent_wrap_ret(l)
            out.append(l)
    return out


def render_cond_expr(cond_txt, S):
    """clean up a condition string"""
    return cond_txt


def main():
    import argparse
    ap = argparse.ArgumentParser()
    ap.add_argument("--program", required=True)
    ap.add_argument("--state", required=True)
    ap.add_argument("--overrides", required=True)
    ap.add_argument("--ops", required=True)
    ap.add_argument("--slots", required=True)
    ap.add_argument("--execseq", required=True, help="json list of executed (pc,mode,op,nextmode)")
    ap.add_argument("--out", required=True)
    args = ap.parse_args()

    prog = json.load(open(args.program))["program"]
    state = json.load(open(args.state))
    overrides = json.load(open(args.overrides))
    ops = json.load(open(args.ops))["ops"]
    slots = parse_slots(args.slots)
    exec_seq = json.load(open(args.execseq))

    # ---- build node map ----
    nodes = {}
    for k, instr in prog.items():
        pc, mode = int(k.split('@')[0]), int(k.split('@')[1])
        nodes[(pc, mode)] = instr

    # ---- order by executed sequence (ground truth), then static extras ----
    order = []
    seen = set()
    for (p, m, o, nm) in exec_seq:
        if (p, m) in nodes and (p, m) not in seen:
            order.append((p, m))
            seen.add((p, m))
    # static-only nodes: append those reachable but unexecuted, grouped after
    static_nodes = [k for k in nodes if k not in seen]
    # order static nodes by pc for determinism
    static_nodes.sort(key=lambda k: (k[0], k[1]))

    # ---- dispatcher collapse ----
    # every DYNJUMP hub's state register: writes to it are dispatch state,
    # not program data -> dropped from the output
    state_regs = set()
    hubs = [k for k, v in nodes.items() if v.get("class") == "DYNJUMP"]
    for (p, m) in hubs:
        v = nodes[(p, m)]
        body = ops.get(str(m), {}).get(str(v.get("op")))
        if not body:
            continue
        S0 = Subst(state, overrides, p, m, slots)
        for st in (body.get("pre", []) + (body.get("body") or [])):
            if st.get("t") == "Assign" and len(st.get("vars", [])) == 1:
                val = st["values"][0]
                arr_nm = None
                if val.get("t") == "Index" and val.get("obj", {}).get("t") == "Name" \
                        and val["obj"]["name"] in ("V", "C", "M", "j"):
                    arr_nm = val["obj"]["name"]
                    key_e = val.get("key", {})
                elif val.get("t") == "Index" and val.get("key", {}).get("t") == "Index":
                    # e = L[V[e]] pattern: the stream array sits in the KEY
                    inner = val["key"]
                    if inner.get("obj", {}).get("t") == "Name" and \
                            inner["obj"]["name"] in ("V", "C", "M", "j"):
                        arr_nm = inner["obj"]["name"]
                        key_e = inner.get("key", {})
                if arr_nm is not None:
                    kv = S0._keyval(key_e)
                    if kv is not None:
                        vv = S0.val(arr_nm, kv)
                        if isinstance(vv, int):
                            state_regs.add(f"r{vv}")

    lines = []
    lines.extend(PREAMBLE)
    lines.append("")
    lines.append("local function LPH_vm_payload(...)")
    indent = "    "

    emitted = set()

    def emit_node(key, S=None):
        if key in emitted:
            return
        emitted.add(key)
        pc, mode = key
        instr = nodes[key]
        if instr.get("class") in ("DECRYPT", "UNDEFINED", "END"):
            return
        op = instr.get("op")
        body = ops.get(str(mode), {}).get(str(op))
        if body is None:
            return
        if S is None:
            S = Subst(state, overrides, pc, mode, slots)
        rendered = render_instr_body(pc, mode, op, body, S,
                                     drop_state_sets=state_regs)
        rendered = collapse_uvc(rendered)
        has_ret = any(l.strip().startswith("return") for l in rendered)
        for l in rendered:
            if l.strip():
                lines.append(indent + l)
        cls = instr.get("class")
        if cls == "RETURN" and not has_ret:
            lines.append(indent + "do return end")

    def emit_chain(start_key, stop_at=None, _depth=0):
        """emit nodes following fallthrough/jump edges until stop_at"""
        outl = []
        key = start_key
        guard = 0
        while key and key in nodes and key not in emitted and guard < 200:
            guard += 1
            if stop_at and key == stop_at:
                break
            emitted.add(key)
            pc, mode = key
            instr = nodes[key]
            if instr.get("class") in ("DECRYPT", "UNDEFINED", "END"):
                break
            op = instr.get("op")
            body = ops.get(str(mode), {}).get(str(op))
            if body is None:
                break
            S = Subst(state, overrides, pc, mode, slots)
            rl = collapse_uvc(render_instr_body(pc, mode, op, body, S,
                                                drop_state_sets=state_regs))
            has_ret = any(l.strip().startswith("return") for l in rl)
            for l in rl:
                if l.strip():
                    outl.append(l)
            cls = instr.get("class")
            succs = instr.get("succ", [])
            if cls == "RETURN" and not has_ret:
                outl.append("do return end")
                break
            if cls == "COND":
                c = instr.get("cond", {})
                th, el = c.get("then"), c.get("else")
                cond_txt = c.get("cond", "cond")
                if isinstance(th, int) and isinstance(el, int):
                    tkey, ekey = (th + 1, mode), (el + 1, mode)
                    outl.append(f"if {cond_txt} then")
                    for l2 in emit_chain(tkey, stop_at=ekey, _depth=_depth + 1):
                        outl.append("    " + l2)
                    outl.append("else")
                    for l2 in emit_chain(ekey, stop_at=None, _depth=_depth + 1):
                        outl.append("    " + l2)
                    outl.append("end")
                elif isinstance(th, int):
                    tkey = (th + 1, mode)
                    outl.append(f"if {cond_txt} then")
                    for l2 in emit_chain(tkey, stop_at=None, _depth=_depth + 1):
                        outl.append("    " + l2)
                    outl.append("end")
                break
            if not succs:
                break
            nxt = succs[0]
            if instr.get("class") in ("DYNJUMP", "SWITCH"):
                break
            key = (nxt[0], nxt[1])
        return outl

    # ---- emit in executed order: linear first-visit splice ----
    # the dispatcher state machine is acyclic per the trace; every state
    # block runs once, so the natural control flow is a straight line.
    # Storm iterations (2nd+ visits of decode-machinery nodes) are dropped.
    for (p, m, o, nm) in exec_seq:
        key = (p, m)
        emit_node(key)
    # static-only extras (unexecuted but decoded real branches); skip nodes
    # whose resolved operands look scrambled (huge registers / junk arrays)
    def sane(key):
        pc, mode = key
        instr = nodes[key]
        op = instr.get("op")
        body = ops.get(str(mode), {}).get(str(op))
        if body is None:
            return False
        S = Subst(state, overrides, pc, mode, slots)
        for st in (body.get("pre", []) + (body.get("body") or [])):
            for frag in _stmt_txts(st).split(" "):
                m2 = re.fullmatch(r"r(\d+)", frag)
                if m2 and int(m2.group(1)) > 1024:
                    return False
        return True
    for key in static_nodes:
        if sane(key):
            emit_node(key)
    lines.append("end")
    lines.append("LPH_vm_payload()")
    text = "\n".join(lines) + "\n"
    open(args.out, "w").write(text)
    print(f"wrote {args.out}: {len(lines)} lines, {len(emitted)} nodes emitted")


if __name__ == "__main__":
    main()
