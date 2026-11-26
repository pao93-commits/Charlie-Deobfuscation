#!/usr/bin/env python3
"""Remove the credit headers ("Deobfuscated by ...") from the v15.0
deliverables.  Provenance stays carried by the '-- source: <sample>.lua'
binding (traces), the round header (the assembled 9ecc devirt) and the
'-- run status:' records -- the validator's rules enforce those.
"""
import glob
import re

REMOVED = 0
for p in sorted(glob.glob("/home/z/my-project/Charlie-Deobfuscation/samples/v15_0/output/*.luau")):
    text = open(p, encoding="utf-8").read()
    new = re.sub(r"^-- Deobfuscated by (?:deobf \(dynamic trace\)|ccjvwsod on Discord)\n", "", text,
                 count=1, flags=re.M)
    if new != text:
        open(p, "w", encoding="utf-8", newline="\n").write(new)
        REMOVED += 1
        print("stripped:", p.rsplit("/", 1)[-1])
print("files changed:", REMOVED)
