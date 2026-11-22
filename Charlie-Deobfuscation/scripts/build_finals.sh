#!/usr/bin/env bash
# build_finals.sh -- fully automatic final-output production for every sample
# with a devirt workDir (ir.json). For each: render offline from the saved IR,
# compile-check with luau-compile, and publish to results/final/ + download/.
# Usage: scripts/build_finals.sh [workDir ...]   (default: all results/work_*)
set -u
ROOT=/home/z/my-project/Charlie-Deobfuscation
LP=$ROOT/luraph-deob
FIN=$ROOT/results/final
DL=/home/z/my-project/download
mkdir -p "$FIN" "$DL"

render_one() {
  local wd=$1
  local name
  name=$(basename "$wd" | sed 's/^work_//; s/_lua$//')
  local out="$FIN/decomp_${name}.luau"
  echo "== $name"
  node "$LP/tools/render_offline.js" "$wd" --save "$out" --check || { echo "   render FAIL"; return 1; }
  grep -n "<symbolic\|_ua\|\[object Object\]" "$out" >/dev/null && echo "   WARN: residual markers"
  cp "$out" "$DL/decomp_${name}.luau"
  echo "   published decomp_${name}.luau"
}

if [ $# -gt 0 ]; then
  for wd in "$@"; do render_one "$wd"; done
else
  for wd in "$ROOT"/results/work_*; do
    [ -f "$wd/ir.json" ] || continue
    render_one "$wd"
  done
fi
echo "== verify"
python3 "$ROOT/scripts/verify_final.py"
