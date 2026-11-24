#!/usr/bin/env python3
"""v15_walk.py -- static execution-order walker for the v15.0 payload VM.

Interprets the decrypted stream exactly like the VM dispatch does, minus
register-dependent behavior:
  - fetches the opcode (j[e] for modes 43/15, V[e] for 40/86)
  - applies self-decrypt arms when the fetched value is a mode marker
    (re-fetches, like the VM's e-=1 + loop tail)
  - applies block-decrypt sweeps when it reaches a sweep instruction
    (recording the execution order)
  - follows deterministic control (field jumps, mode switches), walks BOTH
    branches of register-dependent conditionals, stops at register jumps
    and returns
  - sequential pc+1 otherwise

Output: the walked state (fully decrypted reachable stream) + the ordered
instruction trace (the lifter's input).

Usage: v15_walk.py <state.json> <arms.json> <control.json> <out.json>
"""
import json
import sys
import os
from collections import deque

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from v15_arms import ArmEval

M32 = 0xFFFFFFFF
NARR = 4239

SWEEPS = {
    43: {"op": 4, "start": "V", "count": "M", "key": "C", "marker": ("j", 10)},
    15: {"op": 23, "start": "V", "count": "M", "key": "C", "marker": ("j", 65)},
    40: {"op": 47, "start": "M", "count": "C", "key": "j", "marker": ("V", 84)},
    86: {"op": 5, "start": "j", "count": "C", "key": "M", "marker": ("V", 66)},
}

MARKERS = {
    43: {"j": [0, 15, 27]},
    15: {"j": [9, 10, 14, 32, 56, 66]},
    40: {"V": [26, 56, 59, 80, 83, 84, 85]},
    86: {"V": [6, 13, 23, 31, 73, 86]},
}

# deterministic control semantics per (mode, op) -- from v15_control.json
# kinds: switch (h from hf, pc from ef+1), jumpf (pc = FIELD[e]),
#        addn (pc += n tail-inclusive), ifelse (both branches), regjump, ret


def load_sem(path):
    raw = json.load(open(path))
    sem = {}
    for m, ops in raw.items():
        mi = int(m)
        sem[mi] = {}
        for op, s in ops.items():
            oi = int(op)
            e = s.get("e")
            h = s.get("h")
            d = {"kind": "seq"}
            if h is not None and e is not None:
                hf = None
                if h and isinstance(h, list) and h and h[0].get("kind") == "field":
                    hf = h[0].get("field")
                ef = None
                if e and isinstance(e, list) and e and e[0].get("kind") in ("field", "field+1"):
                    ef = e[0].get("field")
                if hf and ef:
                    d = {"kind": "switch", "hf": hf, "ef": ef}
            elif e is not None and isinstance(e, list) and len(e) == 1:
                e0 = e[0]
                if e0.get("kind") == "field":
                    d = {"kind": "jumpf", "field": e0.get("field")}
                elif e0.get("kind") == "compound" and e0.get("op") == "Add":
                    d = {"kind": "addn", "n": e0.get("value", 1)}
                elif e0.get("kind") == "compound" and e0.get("op") == "Sub":
                    d = {"kind": "reget"}   # self-decrypt re-fetch; handled via markers
                elif e0.get("kind") == "ifelse" or e0.get("kind") == "expr":
                    d = {"kind": "branch"}
                elif e0.get("kind") == "call":
                    d = {"kind": "ret"}
            sem[mi][oi] = d
    return sem


class Walker:
    def __init__(self, state, arms, sem, init_pc, init_mode):
        self.j = dict(state["j"])
        self.M = dict(state["M"])
        self.V = dict(state["V"])
        self.C = dict(state["C"])
        self.arrs = {"j": self.j, "M": self.M, "V": self.V, "C": self.C}
        self.arms = arms
        self.arm_by = {}
        for a in arms:
            if a["marker"] is not None:
                self.arm_by.setdefault((a["mode"], a["marker"]), a)
        for a in arms:
            if a["id"] == 14:
                self.arm_by[(40, 85)] = a
        self.sem = sem
        self.order = []          # (pc, mode, op) in execution order
        self.sweeps = []         # applied sweeps in order
        self.arm_hits = 0
        self.visited = set()
        self.steps = 0
        self.unresolved = []     # (pc, mode, reason)
        self.work = deque([(init_pc, init_mode)])

    def get(self, name, pc):
        return self.arrs[name].get(pc, 0)

    def fetch_op(self, pc, mode):
        return self.get("j", pc) if mode in (43, 15) else self.get("V", pc)

    def apply_arm(self, pc, mode, marker):
        arm = self.arm_by.get((mode, marker))
        if arm is None:
            return False
        arrs = {nm: {pc: self.get(nm, pc)} for nm in ("M", "V", "C", "j")}
        try:
            ev = ArmEval(arrs, pc)
            for s in arm["stmts"]:
                ev.exec_stmt(s)
        except Exception:
            return False
        wset = {(a, k) for a, k, v in ev.writes}
        if not {"M", "V", "C", "j"} <= {a for a, k in wset}:
            return False
        if any(k != pc for a, k in wset):
            return False
        for a, k, v in ev.writes:
            self.arrs[a][k] = int(v) & M32
        self.arm_hits += 1
        return True

    def apply_sweep(self, pc, mode):
        sd = SWEEPS[mode]
        start = self.get(sd["start"], pc) + 1
        count = self.get(sd["count"], pc)
        key = self.get(sd["key"], pc)
        if count <= 0 or count > NARR * 4 or start < 1:
            return False
        for q in range(1, count + 1):
            E2 = (key ^ q) & 127
            u = start + q - 1
            for an in ("M", "V", "C", "j"):
                self.arrs[an][u] = self.get(an, u) ^ E2
        mf, mv = sd["marker"]
        self.arrs[mf][pc] = mv
        self.sweeps.append({"pc": pc, "mode": mode, "start": start,
                            "count": count, "key": key})
        return True

    def step(self, pc, mode):
        """execute one dispatch at (pc, mode); returns
        ('cont', newpc) | ('push', [(pc,mode)...]) | ('stop', reason)"""
        self.steps += 1
        if self.steps > 20_000_000:
            return ("stop", "step-budget")
        op = self.fetch_op(pc, mode)
        # self-decrypt markers
        fld, marks = MARKERS[mode] and next(iter(MARKERS[mode].items()))
        if op in marks:
            if self.apply_arm(pc, mode, op):
                op = self.fetch_op(pc, mode)
        sd = SWEEPS[mode]
        if op == sd["op"]:
            mf, mv = sd["marker"]
            if self.get(mf, pc) != mv:
                if self.apply_sweep(pc, mode):
                    self.order.append((pc, mode, op))
                    return ("cont", pc + 1)
                self.unresolved.append((pc, mode, "sweep-bad-operands"))
                return ("stop", "sweep-operands")
        self.order.append((pc, mode, op))
        d = self.sem.get(mode, {}).get(op)
        if d is None:
            return ("cont", pc + 1)
        k = d.get("kind")
        if k == "switch":
            nm = self.get(d["hf"], pc)
            npc = self.get(d["ef"], pc) + 1
            return ("push", [(npc, nm)])
        if k == "jumpf":
            return ("cont", self.get(d["field"], pc))
        if k == "addn":
            return ("cont", pc + 1 + d["n"])
        if k == "reget":
            return ("cont", pc)
        if k == "branch":
            # walk both branches: extract the two field targets from the arm
            tg = self.branch_targets(pc, mode, op)
            if tg:
                return ("push", tg)
            return ("stop", "branch-unresolved")
        if k == "ret":
            return ("stop", "return")
        if k == "seq":
            return ("cont", pc + 1)
        return ("cont", pc + 1)

    def branch_targets(self, pc, mode, op):
        """the two targets of a register-dependent conditional jump"""
        # reconstructed from the control JSON during load: find the ifelse
        # desc for this op
        # handled in load_sem: branch ops store their two field targets
        d = self.sem.get(mode, {}).get(op, {})
        t1, t2 = d.get("t1"), d.get("t2")
        if t1 and t2:
            a = (pc + 1, mode) if t1 == "SELF" else (self.get(t1, pc), mode)
            b = (pc + 1, mode) if t2 == "SELF" else (self.get(t2, pc), mode)
            return [a, b]
        return None

    def run(self):
        while self.work:
            pc, mode = self.work.popleft()
            key = (pc, mode)
            if key in self.visited:
                continue
            self.visited.add(key)
            cur_pc, cur_mode = pc, mode
            guard = 0
            while True:
                guard += 1
                if guard > 2_000_000:
                    self.unresolved.append((cur_pc, cur_mode, "inner-guard"))
                    break
                if not (1 <= cur_pc <= NARR + 4096):
                    self.unresolved.append((cur_pc, cur_mode, "pc-out-of-range"))
                    break
                what, val = self.step(cur_pc, cur_mode)
                if what == "cont":
                    cur_pc = val
                    continue
                if what == "push":
                    for item in val:
                        if item not in self.visited:
                            self.work.append(item)
                    break
                if what == "stop":
                    self.unresolved.append((cur_pc, cur_mode, val))
                    break
        return self


def main():
    state_path, arms_path, control_path, out_path = sys.argv[1:5]
    st = json.load(open(state_path))
    state = {k: {int(a): v for a, v in st[k].items()} for k in ("j", "M", "V", "C")}
    arms = json.load(open(arms_path))["arms"]
    sem = load_sem(control_path)
    init_pc = 4225
    init_mode = 43
    w = Walker(state, arms, sem, init_pc, init_mode).run()
    stuck = [e for e in range(1, NARR + 1) if w.j.get(e, 0) > 200]
    reached = set(pc for pc, m, op in w.order)
    print(f"walk steps: {w.steps}, order entries: {len(w.order)}, reached pcs: {len(reached)}")
    print(f"arm applications: {w.arm_hits}, sweeps applied: {len(w.sweeps)}")
    print(f"unresolved stops: {len(w.unresolved)}")
    from collections import Counter
    print("stop reasons:", Counter(r for _, _, r in w.unresolved).most_common(8))
    print(f"still encrypted (j>200): {len(stuck)} / {NARR}")
    json.dump({"j": {str(k): v for k, v in w.j.items()},
               "M": {str(k): v for k, v in w.M.items()},
               "V": {str(k): v for k, v in w.V.items()},
               "C": {str(k): v for k, v in w.C.items()},
               "order": [[pc, m, op] for pc, m, op in w.order],
               "sweeps": w.sweeps,
               "visited": [[a, b] for a, b in w.visited],
               "unresolved": [[a, b, r] for a, b, r in w.unresolved]},
              open(out_path, "w"))
    print(f"wrote {out_path}")


def find_ifelse(node):
    """locate ifelse(A[e], B[e]) -> ('A','B') field names"""
    if not isinstance(node, dict):
        return None
    if node.get("kind") == "ifelse":
        t1 = node.get("then")
        t2 = node.get("else")
        f1 = t1.get("field") if isinstance(t1, dict) and t1.get("kind") == "field" else None
        f2 = t2.get("field") if isinstance(t2, dict) and t2.get("kind") == "field" else None
        if f1 and f2:
            return (f1, f2)
    for k, v in node.items():
        if k in ("location",):
            continue
        r = find_ifelse(v) if isinstance(v, (dict, list)) else None
        if isinstance(v, list):
            for vv in v:
                r = find_ifelse(vv)
                if r:
                    return r
        elif r:
            return r
    return None


if __name__ == "__main__":
    main()
