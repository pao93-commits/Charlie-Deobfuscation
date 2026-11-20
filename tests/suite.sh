#!/bin/sh
# Full round-trip: deob + pretty, both sample sets, all presets.
# Also verifies the tamper string is gone from deob outputs.
LJ=${LJ:-luajit}
cd "$(dirname "$0")"
EXP1=$($LJ clean.lua)
EXP2=$($LJ clean2.lua)
FAIL=0
for f in out_*.lua out2_*.lua; do
    case "$f" in out2_*) EXP=$EXP2; CLEAN=clean2.lua ;; *) EXP=$EXP1; CLEAN=clean.lua ;; esac
    T0=$(date +%s)
    $LJ ../deob.lua "$f" "/tmp/suite_$f" >/dev/null 2>&1
    GOT=$(timeout 120 $LJ "/tmp/suite_$f" 2>/dev/null)
    T1=$(date +%s)
    if [ "$GOT" = "$EXP" ]; then D=PASS; else D=FAIL; FAIL=$((FAIL+1)); fi
    TAMPER=$(grep -c "Tamper Detected" "/tmp/suite_$f" 2>/dev/null || echo 0)
    $LJ ../pretty.lua "/tmp/suite_$f" "/tmp/suite_p_$f" >/dev/null 2>&1
    GOTP=$(timeout 120 $LJ "/tmp/suite_p_$f" 2>/dev/null)
    if [ "$GOTP" = "$EXP" ]; then P=PASS; else P=FAIL; FAIL=$((FAIL+1)); fi
    echo "$f  deob=$D(${T1}-${T0}s,tamper=$TAMPER)  pretty=$P"
done
echo "total failures: $FAIL"
