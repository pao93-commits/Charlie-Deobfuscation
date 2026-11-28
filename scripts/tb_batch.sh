#!/bin/bash
# Track B batch driver: probe -> consts for one sample
# usage: tb_batch.sh <workdir> <outdir> <stem>
set -e
WD="$1"; OD="$2"; ST="$3"
export V15XWORK="$WD" V15XOUT="$OD"
mkdir -p "$OD"
cd /home/z/my-project/Charlie-Deobfuscation
echo "=== probe $ST ==="
timeout 240 python3 scripts/v152_probe2.py "$ST" 90 2>&1 | tail -2
echo "=== consts $ST ==="
timeout 240 python3 scripts/v152_consts.py "$ST" 2>&1 | grep -E "decryptor slots|VERIFICATION|regions|slot " | head -20
