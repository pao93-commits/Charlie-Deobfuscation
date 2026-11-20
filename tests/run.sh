#!/bin/sh
# Round-trip test: obfuscated sample -> deob.lua -> run must match clean output
LJ=${LJ:-luajit}
cd "$(dirname "$0")"
EXPECTED=$($LJ clean.lua)
PASS=0; FAIL=0
for f in out_*.lua; do
    $LJ ../deob.lua "$f" "/tmp/rt_$f" >/dev/null 2>&1
    GOT=$($LJ "/tmp/rt_$f" 2>/dev/null)
    if [ "$GOT" = "$EXPECTED" ]; then echo "PASS $f"; PASS=$((PASS+1));
    else echo "FAIL $f"; FAIL=$((FAIL+1)); fi
done
echo "$PASS passed, $FAIL failed"
