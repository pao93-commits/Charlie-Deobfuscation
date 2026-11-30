#!/usr/bin/env python3
"""v15_devirt.py -- static full-program devirtualizer for the v15.0
machine-table VM (Stage A: full instruction decode to IR).

Key insight: the VM scrambles stream slots AFTER they are used (multi-phase
self-modifying design), so the post-run fullstate is wrong for re-fetched
pcs. Two sources are merged:
  * trace oracle: the executed (pc, mode) sequence gives exact edges, and the
    ARR reads give the fetch-time operand values for executed pcs
  * fullstate: the post-run j/M/V/C for never-executed pcs (best effort,
    flagged low-confidence; late scrambles may have hit them)

Successor rules (from the dispatch loop `e += 1` after every handler):
  * SWITCH   h,e = M[q],V[q]+1; break   -> (V[pc]+1, M[pc])     exact +1 baked in
  * GOTO     e = ARR[e]                 -> (ARR[pc] + 1, mode)
  * COND     e = if c then T else F     -> (T+1, mode) and (F+1 or pc+1, mode)
  * DYNJUMP  e = L[...]                 -> trace successor, else dead-end
  * default                             -> (pc + delta, mode), delta from
                                            compound `e += k` handlers
"""
import json
import os
import re
import sys
from collections import Counter, defaultdict

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lua_subset as ls
from v15_beauty_parse import render_cond_text

DECRYPT_CALL = re.compile(r"v:d0|v:H0")
ARR_NAME = {10: "V", 11: "C", 12: "j", 14: "M"}


def expr_reads_stream(e):
    t = e.get("t")
    if t == "Call":
        fn = e.get("fn", {})
        if fn.get("t") == "Method" and fn.get("name") in ("d0", "H0"):
            return True
        if fn.get("t") == "Name" and fn.get("name") in ("W", "K"):
            return True
        return any(expr_reads_stream(a) for a in e.get("args", []))
    if t == "Method":
        return any(expr_reads_stream(a) for a in e.get("args", []))
    if t == "Index":
        return expr_reads_stream(e.get("obj", {})) or expr_reads_stream(e.get("key", {}))
    if t == "Binop":
        return expr_reads_stream(e.get("l", {})) or expr_reads_stream(e.get("r", {}))
    if t == "Unop":
        return expr_reads_stream(e.get("e", {}))
    if t == "IfElse":
        return (expr_reads_stream(e.get("cond", {})) or expr_reads_stream(e.get("a", {}))
                or expr_reads_stream(e.get("b", {})))
    return False


def stmt_is_decrypt(st):
    t = st.get("t")
    if t in ("Assign", "Compound"):
        rhs = st.get("values", [st.get("value")])
        vars_ = st.get("vars", [st.get("var")])
        var_txt = " ".join(render_cond_text(v) for v in vars_)
        stream_write = re.search(r"\b(j|M|V|C|X|z|H|c)\s*\[", var_txt)
        rhs_txt = " ".join(render_cond_text(v) for v in rhs if v)
        if stream_write and (DECRYPT_CALL.search(rhs_txt) or re.search(r"\b[UymNZi]\(", rhs_txt) or "W(" in rhs_txt):
            return True
        if t == "Compound" and stream_write:
            return True
        return False
    if t == "Local":
        return any(expr_reads_stream(v) for v in st.get("values", []))
    if t in ("NumFor", "GenFor", "While"):
        return True
    if t == "If":
        for c, b in st.get("branches", []):
            if c is not None and expr_reads_stream(c):
                return True
            if any(stmt_is_decrypt(s) for s in b):
                return True
        return False
    if t == "ExprStat":
        return expr_reads_stream(st.get("expr", {}))
    return False


def find_switch(stmts):
    h = e = None
    for st in stmts:
        if st.get("t") == "Assign" and len(st.get("vars", [])) == 2:
            v0 = render_cond_text(st["vars"][0])
            v1 = render_cond_text(st["vars"][1])
            if v0 == "h" and v1 == "e":
                h, e = st["values"][0], st["values"][1]
    return h, e


ARR_ID = {10: "V", 11: "C", 12: "j", 14: "M"}
SWITCH_OPS = {43: lambda op: isinstance(op, int) and op >= 34 and op != 35,
              15: lambda op: op == 3,
              40: lambda op: op == 79,
              86: lambda op: False}
RET_OPS = {43: {35}, 15: set(), 40: set(), 86: set()}


def parse_pump_arr(log_path):
    """Re-parse the pump log ARR rows with exact mode tracking.

    Fetch boundary = read of the opcode field (a12 for modes 43/15, a10 for
    40/86). Switch ops change mode via the h-read (a14 for 43/15, a12 for
    40/86). Returns (exec_seq, fetches) where exec_seq = [(pc, mode, op)]
    and fetches = [{pc, mode, reads: {arr: {idx: val}}, writes: [...]}]."""
    data = open(log_path, "rb").read().decode("latin1")
    lines = data.split("\n")
    cidx = next(i for i, l in enumerate(lines) if "C done" in l)
    pidx = next(i for i, l in enumerate(lines) if "PAYLOAD" in l)
    rows = []
    for l in lines[cidx:pidx]:
        if not l.startswith("\0ARR\0"):
            continue
        m = re.match(r"a(\d+) (r|w) (.+?) (.+)$", l.split("\0")[2])
        if not m:
            continue
        a, rw, k, v = int(m.group(1)), m.group(2), m.group(3), m.group(4)
        try:
            idx = int(k[1:]) if k.startswith("n") else int(k)
        except ValueError:
            continue
        try:
            val = int(float(v[1:])) if v.startswith("n") else None
        except ValueError:
            val = None
        rows.append((a, rw, idx, val))

    # dispatch-op valid ranges per mode (values outside = operand reads,
    # not fetch boundaries)
    OP_MAX = {43: 511, 15: 255, 40: 255, 86: 255}
    seq = []
    fetches = []
    running_mode = 43
    mode = 43
    cur = None
    for a, rw, idx, val in rows:
        opfield = 12 if mode in (43, 15) else 10
        is_boundary = (a == opfield and rw == "r" and val is not None
                       and 0 <= val <= OP_MAX.get(mode, 127))
        if is_boundary:
            if cur is not None and cur["pc"] is not None:
                # classify the previous fetch's op and mode transitions
                fmode = cur["mode"]
                op = cur["opfetch"]
                seq.append((cur["pc"], fmode, op))
                fetches.append(cur)
            mode = running_mode
            cur = {"pc": idx, "mode": mode, "opfetch": val, "reads": defaultdict(dict),
                   "writes": []}
            cur["reads"][ARR_ID.get(a, str(a))][idx] = val
        elif cur is None:
            continue
        else:
            nm = ARR_ID.get(a, str(a))
            if rw == "r":
                cur["reads"][nm][idx] = val
            else:
                cur["writes"].append((nm, idx, val))
    if cur is not None and cur["pc"] is not None:
        seq.append((cur["pc"], cur["mode"], cur["opfetch"]))
        fetches.append(cur)

    # post-pass: propagate the running machine mode through switch ops
    out = []
    running = 43
    for i, (pc, fmode, op) in enumerate(seq):
        fmode_eff = running
        nxt_mode = fmode_eff
        if SWITCH_OPS.get(fmode_eff, lambda o: False)(op):
            f = fetches[i]
            hf = "M" if fmode_eff in (43, 15) else "j"
            nm_val = f["reads"].get(hf, {}).get(pc)
            if nm_val is not None:
                nxt_mode = nm_val
        out.append((pc, fmode_eff, op, nxt_mode))
        running = nxt_mode
    return out, fetches


class Walker:
    def __init__(self, state, ops, exec_seq, fetches):
        self.j = {int(k): v for k, v in state["j"].items()}
        self.M = {int(k): v for k, v in state["M"].items()}
        self.V = {int(k): v for k, v in state["V"].items()}
        self.C = {int(k): v for k, v in state["C"].items()}
        self.ops = ops
        # trace oracle: exec_seq rows = (pc, fetch_mode, op, next_mode)
        self.exec_seq = [(p, m, o) for (p, m, o, _nm) in exec_seq]
        self.override = defaultdict(dict)   # arr -> {pc: val}
        for f in fetches:
            pc = f["pc"]
            for arr_name, slots in f["reads"].items():
                for idx, val in slots.items():
                    if isinstance(val, int):
                        self.override[arr_name][idx] = val
        self.exec_pairs = set((p, m) for p, m, _o in self.exec_seq)
        # executed edges use the CORRECT next mode (from switch post-pass)
        self.exec_edges = defaultdict(list)
        for i, (p, m, o, nm_) in enumerate(exec_seq):
            if i + 1 < len(exec_seq):
                np_ = exec_seq[i + 1][0]
                if (np_, nm_) not in self.exec_edges[(p, m)]:
                    self.exec_edges[(p, m)].append((np_, nm_))
        self.instrs = {}
        self.worklist = []
        self.seen = set()
        if self.exec_seq:
            self.worklist.append((self.exec_seq[0][0], self.exec_seq[0][1]))

    def arr(self, name, pc):
        ov = self.override.get(name, {})
        if pc in ov:
            return ov[pc], True
        base = {"j": self.j, "M": self.M, "V": self.V, "C": self.C}[name]
        v = base.get(pc)
        return v, False

    def op_of(self, pc, mode):
        arr = "j" if mode in (43, 15) else "V"
        v, _ = self.arr(arr, pc)
        return v

    def eval_static(self, e, pc, mode):
        t = e.get("t")
        if t == "Number":
            return e["v"]
        if t == "Name":
            if e["name"] in ("e", "q"):
                return pc
            return None
        if t == "Index":
            obj, key = e.get("obj", {}), e.get("key", {})
            if obj.get("t") == "Name" and obj.get("name") in ("j", "M", "V", "C"):
                k = self.eval_static(key, pc, mode)
                if isinstance(k, int):
                    v, _ = self.arr(obj["name"], k)
                    return v
                return None
            return None
        if t == "Binop":
            l = self.eval_static(e.get("l", {}), pc, mode)
            r = self.eval_static(e.get("r", {}), pc, mode)
            if isinstance(l, int) and isinstance(r, int):
                op = e.get("op")
                if op == "Add":
                    return l + r
                if op == "Sub":
                    return l - r
                if op == "Mul":
                    return l * r
                if op == "Mod":
                    return l % r if r else None
            return None
        return None

    def walk(self, limit=400000):
        n = 0
        while self.worklist and n < limit:
            pc, mode = self.worklist.pop(0)
            n += 1
            if (pc, mode) in self.seen:
                continue
            self.seen.add((pc, mode))
            op = self.op_of(pc, mode)
            if op is None:
                self.instrs[(pc, mode)] = {"op": None, "class": "END", "succ": []}
                continue
            body = self.ops.get(str(mode), {}).get(str(op))
            if body is None:
                self.instrs[(pc, mode)] = {"op": op, "class": "UNDEFINED", "succ": []}
                continue
            self.process(pc, mode, op, body)
        return n

    def process(self, pc, mode, op, body):
        pre = body.get("pre", [])
        stmts = body.get("body") or []
        all_stmts = list(pre) + list(stmts)
        decrypt = any(stmt_is_decrypt(s) for s in all_stmts)
        semantic = [s for s in all_stmts if not stmt_is_decrypt(s)]
        has_break = any(s.get("t") == "Break" for s in semantic)
        has_ret = any(s.get("t") == "Return" for s in semantic)
        sem_txt = " ".join(render_cond_text(s) for s in semantic)
        is_closure = "v[u[" in sem_txt

        instr = {"pc": pc, "mode": mode, "op": op, "class": None,
                 "stmts": [], "succ": [], "executed": (pc, mode) in self.exec_pairs}

        if has_break:
            h, e = find_switch(semantic)
            if h is not None:
                instr["class"] = "SWITCH"
                nm = self.eval_static(h, pc, mode)
                npc = self.eval_static(e, pc, mode)
                instr["stmts"] = [{"kind": "switch", "new_mode": nm, "new_pc": npc}]
                ex = list(self.exec_edges.get((pc, mode), []))
                if ex:
                    instr["succ"] = ex
                elif isinstance(npc, int) and isinstance(nm, int):
                    instr["succ"] = [(npc, nm)]
                else:
                    instr["succ"] = []
                self.instrs[(pc, mode)] = instr
                self.push_succs(instr)
                return
        if has_ret:
            instr["class"] = "RETURN"
            rets = [{"kind": "return",
                     "values": [render_cond_text(v) for v in s.get("values", [])]}
                    for s in semantic if s.get("t") == "Return"]
            instr["stmts"] = rets
            instr["succ"] = []
            self.instrs[(pc, mode)] = instr
            return
        if is_closure:
            instr["class"] = "CLOSURE"
            instr["stmts"] = [{"kind": "closure"}]
            instr["succ"] = [(pc + 1, mode)]
            self.instrs[(pc, mode)] = instr
            self.push_succs(instr)
            return
        if decrypt and not self.semantic_content(semantic):
            instr["class"] = "DECRYPT"
            instr["succ"] = [(pc + 1, mode)]
            self.instrs[(pc, mode)] = instr
            self.push_succs(instr)
            return

        instr["class"] = "SEMANTIC"
        delta = 1
        for st in semantic:
            if st.get("t") == "Compound":
                v = render_cond_text(st.get("var", {}))
                if v == "e":
                    val = self.eval_static(st.get("value", {}), pc, mode)
                    if isinstance(val, int):
                        delta += val if st.get("op") == "Add" else -val
        rendered = [{"kind": s.get("t"), "text": render_cond_text(s)} for s in semantic]
        instr["stmts"] = rendered

        # unconditional jump?
        jt = self.jump_target(semantic, pc, mode)
        if jt == "dynamic":
            instr["class"] = "DYNJUMP"
            instr["succ"] = list(self.exec_edges.get((pc, mode), []))
        elif isinstance(jt, int):
            instr["class"] = "JUMP"
            instr["succ"] = [(jt + 1, mode)]
        else:
            ct = self.cond_targets(semantic, pc, mode)
            if ct is not None:
                instr["class"] = "COND"
                instr["cond"] = ct
                succs = []
                for t in (ct["then"], ct["else"]):
                    if isinstance(t, int):
                        succs.append((t + 1, mode))
                    else:
                        succs.append((pc + delta, mode))
                # dedupe keep order
                seen_s = set()
                instr["succ"] = [s for s in succs if not (s in seen_s or seen_s.add(s))]
            else:
                instr["succ"] = [(pc + delta, mode)]
        # executed edges are ground truth: union them in (multiple dynamic
        # targets from loop iterations) and drop static guesses that the
        # runtime never contradicted
        if instr["executed"] and (pc, mode) in self.exec_edges:
            ex = self.exec_edges[(pc, mode)]
            merged = list(ex)
            for s2 in instr["succ"]:
                if s2 not in merged:
                    merged.append(s2)
            instr["succ"] = merged
        self.instrs[(pc, mode)] = instr
        self.push_succs(instr)

    def push_succs(self, instr):
        for s_pc, s_mode in instr["succ"]:
            if (s_pc, s_mode) not in self.seen:
                self.worklist.append((s_pc, s_mode))

    def semantic_content(self, semantic):
        for s in semantic:
            if s.get("t") in ("Return", "Break"):
                return True
            txt = render_cond_text(s)
            if "L[" in txt or re.search(r"\b(f|Q|t|b|p)\(", txt):
                return True
        return False

    def jump_target(self, stmts, pc, mode):
        for st in stmts:
            if st.get("t") == "Assign" and len(st.get("vars", [])) == 1:
                if render_cond_text(st["vars"][0]) == "e":
                    val = st["values"][0]
                    if val.get("t") == "IfElse":
                        return None          # conditional -> cond_targets
                    if val.get("t") == "Index":
                        obj = val.get("obj", {})
                        if obj.get("t") == "Name" and obj.get("name") == "L":
                            return "dynamic"
                        k = self.eval_static(val.get("key", {}), pc, mode)
                        if isinstance(k, int):
                            v, _ = self.arr(obj.get("name"), k)
                            return v
                        return "dynamic"
                    sv = self.eval_static(val, pc, mode)
                    if isinstance(sv, int):
                        return sv
                    return "dynamic"
        return None

    def cond_targets(self, stmts, pc, mode):
        for st in stmts:
            if st.get("t") == "Assign" and len(st.get("vars", [])) == 1:
                if render_cond_text(st["vars"][0]) == "e":
                    val = st["values"][0]
                    if val.get("t") == "IfElse":
                        th = self.eval_static(val.get("a", {}), pc, mode)
                        el = self.eval_static(val.get("b", {}), pc, mode)
                        return {"cond": render_cond_text(val.get("cond", {})),
                                "then": th, "else": el}
        return None


def main():
    import argparse
    ap = argparse.ArgumentParser()
    ap.add_argument("--state", required=True)
    ap.add_argument("--ops", required=True)
    ap.add_argument("--trace", required=True, help="pump log (raw ARR rows)")
    ap.add_argument("--out", required=True)
    args = ap.parse_args()
    state = json.load(open(args.state))
    ops = json.load(open(args.ops))["ops"]
    exec_seq, fetches = parse_pump_arr(args.trace)
    print(f"executed fetches: {len(exec_seq)}")
    w = Walker(state, ops, exec_seq, fetches)
    steps = w.walk()
    classes = Counter(i["class"] for i in w.instrs.values())
    print(f"walk steps: {steps}")
    print(f"visited (pc,mode): {len(w.instrs)}")
    print(f"classes: {dict(classes)}")
    out = {"program": {f"{p}@{m}": v for (p, m), v in sorted(w.instrs.items())}}
    json.dump(out, open(args.out, "w"), indent=1)
    print(f"wrote {args.out}")


if __name__ == "__main__":
    main()
