#!/bin/sh
# VM-decompile round-trip: vmdecompiled/*.lua must produce the clean stdout
LJ=${LJ:-lua51}
cd "$(dirname "$0")"
PASS=0; FAIL=0
for f in vmdecompiled/*.lua; do
    name=$(basename "$f" .lua)
    clean=clean.lua
    case "$name" in out2_*) clean=clean2.lua ;; esac
    GOT=$($LJ "$f" 2>/dev/null)
    EXP=$($LJ "$clean" 2>/dev/null)
    if [ "$GOT" = "$EXP" ]; then echo "PASS $name"; PASS=$((PASS+1));
    else echo "FAIL $name"; FAIL=$((FAIL+1)); fi
done
echo "$PASS passed, $FAIL failed"
