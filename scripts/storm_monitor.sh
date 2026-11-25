#!/bin/bash
# Storm RSS monitor: run the probe for N seconds, sample VmRSS every 3s.
# All inside one tool call. Usage: storm_monitor.sh <probe.luau> <seconds> <out.txt>
PROBE="$1"; SECS="$2"; OUT="$3"
cd /home/z/my-project/Charlie-Deobfuscation
bin/luau --codegen "$PROBE" > "$OUT.run" 2>&1 &
PID=$!
echo "pid=$PID" > "$OUT.rss"
i=0
while [ $i -lt $SECS ] && kill -0 $PID 2>/dev/null; do
  RSS=$(grep VmRSS /proc/$PID/status 2>/dev/null | awk '{print $2}')
  echo "t=${i} rss_kb=${RSS:-GONE}" >> "$OUT.rss"
  sleep 3
  i=$((i+3))
done
wait $PID; RC=$?
echo "rc=$RC" >> "$OUT.rss"
echo "MONITOR DONE rc=$RC"
