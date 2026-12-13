#!/usr/bin/env bash
echo "[stuck_sensor] Publishing fake sensor heartbeat (PID: $$). Press Ctrl+C or kill $$ to stop."
while true; do
  echo "[stuck_sensor] /scan heartbeat @ $(date +%H:%M:%S)"
  sleep 2
done
