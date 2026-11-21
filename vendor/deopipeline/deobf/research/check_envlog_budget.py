#!/usr/bin/env python3
"""check_envlog_budget.py — REGRESSION GUARD for envlog's chunk-register
budget.

WHY: the trace harness = envlog + the run section, compiled as ONE Luau
chunk. The chunk sits AT Luau's 200-register limit by design ("the
top-level chunk is at the 200-local limit (Studio enforces it)" —
harness.luau's own comment). Every top-level `local` in envlog.luau
consumes a register for the WHOLE chunk. On 2026-09-27 three new
top-level locals (DT_TYPEOF, RUNSERVICE_CONTEXTS, RUNSERVICE_BOOL —
semantics correct, placement wrong) pushed every v15 devirt run into
`Out of local registers when trying to allocate t: exceeded limit 200`
at the harness's TRAMPS loop. The fix moved them into CFG fields.

THE CONTRACT: envlog's top-level local-name count must stay <= BUDGET.
New top-level state goes into FIELDS of existing top-level tables
(CFG is the usual host). Raising BUDGET requires evidence that the
harness still compiles with headroom (append locals to a harness copy
until the compiler fails; document the measured headroom in the bump
commit).
"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, ".."))

BUDGET = 114  # 2026-09-27 measured: harness compiles with this count;
#              the +3 rev (117) failed on every v15 sample.


def main():
    import luauast
    src = open(os.path.join(HERE, "..", "envlog.luau"),
               encoding="latin-1").read()
    ast = luauast.parse(src)
    names = [v["name"] for st in ast["body"]
             if st["type"] == "AstStatLocal" for v in st["vars"]]
    n = len(names)
    print("envlog top-level local names: %d (budget %d)" % (n, BUDGET))
    if n > BUDGET:
        print("REGISTER BUDGET EXCEEDED by %d. New top-level state must "
              "live as fields on existing tables (e.g. CFG.MY_STATE), "
              "not as new locals — see this file's docstring."
              % (n - BUDGET))
        sys.exit(1)
    print("OK")


if __name__ == "__main__":
    main()
