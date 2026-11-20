#!/bin/sh
# Full validation: both sample sets x all presets
LJ=${LJ:-luajit}
cd "$(dirname "$0")"
echo "== set 1 (simple sample) =="
sh run.sh
echo "== set 2 (complex sample) =="
sh run2.sh
