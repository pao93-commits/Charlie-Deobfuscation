#!/bin/bash
# v15.1 decode queue babysitter: keeps up to 2 native+EXIT capture runs going
# through the remaining v15.1 samples. When a run exits cleanly (payload
# captured via clean-exit) or dies, the next sample starts.
cd /home/z/my-project/Charlie-Deobfuscation
QUEUE=(cf96f658de290478 99ba879f8b2ec51c e20f3887d419069f 6a35e90516a17661)
LOG=work/v151/runs/babysitter.log
echo "babysitter start $(date)" >> $LOG
for s in "${QUEUE[@]}"; do
  # wait for a free slot (< 2 luau probe_natcap/probe_*decode* processes)
  while true; do
    N=$(ps aux | grep -E "luau --codegen work/v151/runs/probe_(natcap|decode)_" | grep -v grep | wc -l)
    if [ "$N" -lt 2 ]; then break; fi
    sleep 20
  done
  # skip if already completed (output contains clean-exit)
  OUTF=work/v151/runs/${s}_decode_bg.txt
  if [ -f "$OUTF" ] && grep -q "clean-exit" "$OUTF" 2>/dev/null; then
    echo "skip $s (already captured)" >> $LOG
    continue
  fi
  echo "start $s $(date)" >> $LOG
  setsid ./bin/luau --codegen work/v151/runs/probe_decode_${s}.luau > "$OUTF" 2>&1 &
  echo $! >> work/v151/runs/babysitter_pids.txt
  sleep 5
done
echo "babysitter queue exhausted $(date)" >> $LOG
