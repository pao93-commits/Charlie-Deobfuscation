#!/bin/sh
# Regenerate the six per-preset deliverables (two-phase compact pipeline):
#   1. raw devirtualization (emitter choreography intact, no compaction)
#   2. aggressive compaction via compactfile (soundness-checked passes)
# Each preset is retried until the stdout round-trip matches the expectation.
set -u
BASE=/home/z/my-project/download/prometheus_deobf
OUT=/home/z/my-project/download
LJ=/home/z/my-project/work/luajit-src/src/luajit
EXP=$BASE/expected_output_big.txt
export TOLERANT_BIND=1
cd "$(dirname "$0")" || exit 1

verify() {  # $1=file - stdout round-trip check
    if timeout 60 $LJ "$1" > /tmp/final_chk.txt 2>/dev/null; then
        diff -q /tmp/final_chk.txt "$EXP" >/dev/null 2>&1
    else
        false
    fi
}

echo "=== Minify ==="
$LJ deob.lua "$BASE/obfuscated/big_Minify.lua" /tmp/min_raw.lua >/dev/null 2>&1 && \
    $LJ compactfile.lua /tmp/min_raw.lua "$OUT/deobfuscated_Minify.lua" pp >/dev/null 2>&1 && echo "written" || echo "FAILED"

for pair in "Weak:cffmain.lua" "Cff:cffmain.lua" "Vmify:vmdecomp.lua" "Medium:vmdecomp.lua"; do
    p=${pair%%:*}; tool=${pair##*:}
    echo "=== $p ==="
    ok=0
    for try in 1 2 3 4 5 6 7 8; do
        rm -f /tmp/regen_raw.lua
        DEOB_NO_COMPACT=1 $LJ "$tool" "$BASE/obfuscated/big_$p.lua" /tmp/regen_raw.lua >/dev/null 2>&1
        [ -f /tmp/regen_raw.lua ] || continue
        $LJ compactfile.lua /tmp/regen_raw.lua "$OUT/deobfuscated_$p.lua" >/dev/null 2>&1 || continue
        if verify "$OUT/deobfuscated_$p.lua"; then ok=1; break; fi
    done
    if [ $ok = 1 ]; then
        echo "written + verified ($(wc -l < "$OUT/deobfuscated_$p.lua") lines, attempt $try)"
    else
        echo "FAILED after 8 attempts"
    fi
done

echo "=== Strong ==="
BASES="/home/z/my-project/work/charlie-prometheus/deliverables/deobfuscated/final_Strong.lua $OUT/deobfuscated_Strong.lua"
ok=0
for BASE in $BASES; do
    [ -f "$BASE" ] || continue
    for try in 1 2 3; do
        $LJ compactfile.lua "$BASE" /tmp/strong_compact.lua >/dev/null 2>&1 || continue
        if verify /tmp/strong_compact.lua; then
            cp /tmp/strong_compact.lua "$OUT/deobfuscated_Strong.lua"; ok=1; break
        fi
    done
    [ $ok = 1 ] && break
done
if [ $ok = 1 ]; then
    echo "written + verified ($(wc -l < "$OUT/deobfuscated_Strong.lua") lines)"
else
    echo "FAILED (keeping previous)"
fi

echo "=== final stdout verification ==="
for p in Minify Weak Cff Vmify Medium Strong; do
    if timeout 60 $LJ "$OUT/deobfuscated_$p.lua" > /tmp/final_$p.txt 2>/tmp/final_$p.err; then
        if diff -q /tmp/final_$p.txt "$EXP" > /dev/null 2>&1; then
            echo "$p: STDOUT_MATCH ($(wc -l < "$OUT/deobfuscated_$p.lua") lines)"
        else
            echo "$p: STDOUT_DIFF"
        fi
    else
        echo "$p: RUN_ERROR: $(head -1 /tmp/final_$p.err)"
    fi
done
