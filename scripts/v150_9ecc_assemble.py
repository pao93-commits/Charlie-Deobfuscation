#!/usr/bin/env python3
"""Assemble the upgraded 9eccab05cff67267.devirt.luau.

Replaces the root-bootstrap error stub with the bounded partial lift
(DEVIRT_LIFT_LIMIT=9000 + DEVIRT_ALLOW_PARTIAL=1, produced by
deobf-engine/obfuscators/luraph_v15/devirt.py --lift 1) and updates the
header comment.  The 20 per-pid sections are kept byte-for-byte.
"""
import re
import subprocess
import sys

REPO = "/home/z/my-project/Charlie-Deobfuscation"
CUR = REPO + "/samples/v15_0/output/9eccab05cff67267.devirt.luau"
BOUNDED = "/tmp/pid1_b9000.luau"
OUT = REPO + "/samples/v15_0/output/9eccab05cff67267.devirt.luau"
AST = REPO + "/bin/luau-ast"

cur = open(CUR, encoding="utf-8").read()
bounded = open(BOUNDED, encoding="utf-8").read().rstrip("\n")

# --- split off the current header and the pid-1 stub section ----------------
m_hdr_end = cur.find("-- ==================== inner VM proto pid 1 ====================")
assert m_hdr_end != -1, "pid 1 marker not found"
header = cur[:m_hdr_end]

m_pid2 = cur.find("-- ==================== inner VM proto pid 2 ====================")
assert m_pid2 != -1
pid2_on = cur[m_pid2:]

# sanity: the old stub must be exactly the known block
stub = cur[m_hdr_end:m_pid2]
assert 'error("devirt: storing a non-empty VM table into a register (at 206:34)")' in stub, \
    "unexpected pid 1 section content"

# --- new header -------------------------------------------------------------
new_header = header.replace(
    """-- 20 of 21 pids lift cleanly (below, in pid order). The root bootstrap
-- (pid 1) stores the machine table itself into a register at table 206:34
-- and its full unstructure walk does not terminate in the reference
-- lifter, so its recovered form is documented by the per-instruction dump
-- in work/v150/runs and by the dynamic trace instead.""",
    """-- 20 of 21 pids lift cleanly (below, in pid order). The root bootstrap
-- (pid 1, the protection's own VM-init plumbing) is lifted as a BOUNDED
-- PARTIAL: its unrolled init loop carries loop-varying tables, so the SCCP
-- walk never converges (facts do not repeat between iterations); the walk
-- was stopped at 9,000 states and the reachable graph lowered with explicit
-- "devirt: unexplored successor" markers at the boundary (walk budget:
-- DEVIRT_LIFT_LIMIT, devirt.py). Within that bound the lift recovers the
-- bootstrap entry, the register/state initialization and 12 distinct
-- closures the bootstrap creates -- including the precheck closure, whose
-- body matches the independent per-pid lift of pid 16 statement for
-- statement (two recovery paths, same code). The machine-table store site
-- (table 206:34) lies beyond the bound; the full per-instruction evidence
-- stays in work/v150/9ecc_pids/ (pid1_root_instructions.txt,
-- pid1_bounded.luau).""")
assert "BOUNDED" in new_header and "PARTIAL" in new_header and "pid1_bounded.luau" in new_header, \
    "header patch did not apply"

# --- assemble ----------------------------------------------------------------
indented = "\n".join(
    ("\t" + ln if ln.strip() else ln) for ln in bounded.split("\n")
)
body = (
    m_pid2_hdr := "-- ==================== inner VM proto pid 1 ====================\n"
    "-- bounded partial lift (walk stopped at 9,000 states; see file header)\n"
    "do\n"
    + indented
    + "\nend\n\n"
    + pid2_on
)
out = new_header + body

# --- validate ----------------------------------------------------------------
with open("/tmp/9ecc_assembled.luau", "w", encoding="utf-8", newline="\n") as f:
    f.write(out)
r = subprocess.run([AST, "/tmp/9ecc_assembled.luau"], capture_output=True)
if r.returncode != 0:
    print("SYNTAX FAIL:", r.stderr.decode("latin-1")[:400])
    sys.exit(1)
n_pid1 = out.count("inner VM proto pid 1 =")
print("syntax OK; pid1 sections:", n_pid1, "| size:", len(out))
assert n_pid1 == 1

with open(OUT, "w", encoding="utf-8", newline="\n") as f:
    f.write(out)
print("wrote", OUT)
