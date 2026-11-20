#!/bin/sh
# Regenerate deliverables: deobf/, deobf_pretty/, logs/, results table data.
# Verifies stdout round-trips for both the deob and pretty variants.
LJ=${LJ:-luajit}
cd "$(dirname "$0")"
EXP1=$($LJ clean.lua)
EXP2=$($LJ clean2.lua)

: > results_rows.tmp
for f in out_*.lua out2_*.lua; do
    case "$f" in out2_*) EXP=$EXP2; SET=2 ;; *) EXP=$EXP1; SET=1 ;; esac
    T0=$(date +%s 2>/dev/null || python3 -c 'import time;print(time.time())')
    $LJ ../deob.lua "$f" "deobf/$f" > "logs/$f.deob.log" 2>&1
    T1=$(date +%s 2>/dev/null || python3 -c 'import time;print(time.time())')
    GOT=$($LJ "deobf/$f" 2>/dev/null)
    if [ "$GOT" = "$EXP" ]; then D=PASS; else D=FAIL; fi
    TAMPER=$(grep -c "Tamper Detected" "deobf/$f" 2>/dev/null)
    $LJ ../pretty.lua "deobf/$f" "deobf_pretty/$f" > "logs/$f.pretty.log" 2>&1
    GOTP=$($LJ "deobf_pretty/$f" 2>/dev/null)
    if [ "$GOTP" = "$EXP" ]; then P=PASS; else P=FAIL; fi
    DT=$((T1 - T0))
    echo "| $f | $D | $P | ${DT}s | tamper=$TAMPER |" >> results_rows.tmp
    echo "$f deob=$D pretty=$P"
done
