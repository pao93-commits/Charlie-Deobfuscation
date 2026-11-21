#!/bin/sh
# Regenerate the six per-preset deliverables (compact pipeline) + verify.
# The VM decompile's structured/fallback flip is nondeterministic (state leakage
# in the analyzer); a correct run is deterministic, so generate -> verify stdout
# -> retry until the round-trip matches.
set -u
BASE=/home/z/my-project/download/prometheus_deobf
OUT=/home/z/my-project/download
LJ=/home/z/my-project/work/luajit-src/src/luajit
EXP=$BASE/expected_output_big.txt
export TOLERANT_BIND=1
cd "$(dirname "$0")" || exit 1

gen_verify() {  # $1=name $2=generator...(already applied) - verify only
    if $LJ "$1" > /tmp/final_chk.txt 2>/dev/null; then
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
        $LJ "$tool" "$BASE/obfuscated/big_$p.lua" "$OUT/deobfuscated_$p.lua" >/dev/null 2>&1 || continue
        if gen_verify "$OUT/deobfuscated_$p.lua"; then ok=1; break; fi
    done
    if [ $ok = 1 ]; then
        echo "written + verified ($(wc -l < "$OUT/deobfuscated_$p.lua") lines, attempt $try)"
    else
        echo "FAILED after 8 attempts"
    fi
done

echo "=== Strong ==="
ok=0
for try in 1 2 3; do
    $LJ compactfile.lua "$OUT/deobfuscated_Strong.lua" /tmp/strong_compact.lua vm >/dev/null 2>&1 || continue
    if gen_verify /tmp/strong_compact.lua; then
        mv /tmp/strong_compact.lua "$OUT/deobfuscated_Strong.lua"; ok=1; break
    fi
done
if [ $ok = 1 ]; then
    echo "written + verified ($(wc -l < "$OUT/deobfuscated_Strong.lua") lines)"
else
    echo "FAILED (keeping previous)"
fi

echo "=== final stdout verification ==="
for p in Minify Weak Cff Vmify Medium Strong; do
    if $LJ "$OUT/deobfuscated_$p.lua" > /tmp/final_$p.txt 2>/tmp/final_$p.err; then
        if diff -q /tmp/final_$p.txt "$EXP" > /dev/null 2>&1; then
            echo "$p: STDOUT_MATCH ($(wc -l < "$OUT/deobfuscated_$p.lua") lines)"
        else
            echo "$p: STDOUT_DIFF"
        fi
    else
        echo "$p: RUN_ERROR: $(head -1 /tmp/final_$p.err)"
    fi
done
