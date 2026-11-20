#!/bin/sh
# Round-trip test set 2: complex sample, all presets
LJ=${LJ:-luajit}
cd "$(dirname "$0")"
EXPECTED=$($LJ clean2.lua)
PASS=0; FAIL=0
for f in out2_*.lua; do
    START=$(date +%s)
    $LJ ../deob.lua "$f" "/tmp/rt2_$f" >/dev/null 2>&1
    GOT=$(timeout 120 $LJ "/tmp/rt2_$f" 2>/dev/null)
    END=$(date +%s)
    if [ "$GOT" = "$EXPECTED" ]; then echo "PASS $f ($((END-START))s)"; PASS=$((PASS+1));
    else echo "FAIL $f ($((END-START))s)"; FAIL=$((FAIL+1)); fi
done
echo "$PASS passed, $FAIL failed"
