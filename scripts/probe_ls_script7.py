#!/usr/bin/env python3
"""Timing probe: loadstring() of the script7 deob chunk from Luau."""
import os

REPO = "/home/z/my-project/Charlie-Deobfuscation"
chunk = open(REPO + "/work/zain20m/deob_out/"
             "script7_v152_20261201_deob_chunk.lua",
             encoding="latin-1").read().strip("\n")
open("/tmp/ls_test.luau", "w", encoding="latin-1").write(
    "local t0=os.clock()\n"
    "local f=loadstring([======[\n" + chunk + "\n]======])\n"
    "print(f and 'LS-OK' or 'LS-FAIL', os.clock()-t0)\n")
print("written")
