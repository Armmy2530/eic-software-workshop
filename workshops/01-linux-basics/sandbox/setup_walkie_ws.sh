#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC_DIR="$SCRIPT_DIR/walkie_ws"
DEST_DIR="$HOME/walkie_ws"

if [[ -e "$DEST_DIR" && "${1:-}" != "--force" ]]; then
  echo "[info] $DEST_DIR already exists. Skipping copy (pass --force to reset)."
  exit 0
fi

rm -rf "$DEST_DIR"

if [[ -d "$SRC_DIR" ]]; then
  cp -a "$SRC_DIR" "$DEST_DIR"
else
  # Standalone fallback when setup_walkie_ws.sh is shared without the full repo.
  mkdir -p "$DEST_DIR/config" "$DEST_DIR/logs" "$DEST_DIR/scripts" "$DEST_DIR/src/walkie_bringup"

  cat << 'EOF' > "$DEST_DIR/README.md"
# Walkie Day-1 Sandbox (`~/walkie_ws`)

Welcome to the Walkie robotics workshop sandbox!  
Use this folder to practice Linux navigation, file editing, log searching, permissions, and process control safely.

Folders:
- `src/` — Example ROS 2 package layout
- `config/` — Robot configuration files
- `logs/` — Sample navigation logs for `grep` / `less` practice
- `scripts/` — Practice scripts (some need `chmod +x`!)
EOF

  cat << 'EOF' > "$DEST_DIR/src/walkie_bringup/README.md"
# walkie_bringup

Placeholder ROS 2 package directory for Day-1 filesystem navigation drills.
EOF

  cat << 'EOF' > "$DEST_DIR/config/robot.yaml"
robot_name: walkie_sim
ros_distro: jazzy
ros_domain_id: 42
lidar_port: /dev/ttyUSB0
camera_topic: /camera/image_raw
max_linear_speed: 0.45
EOF

  cat << 'EOF' > "$DEST_DIR/config/.secret_calibration.yaml"
# Hidden calibration offset found during ls -la / find drills
imu_yaw_offset_rad: 0.014
camera_extrinsic_verified: true
EOF

  cat << 'EOF' > "$DEST_DIR/logs/nav.log"
[2026-12-13 14:00:01] [INFO] [walkie_bringup]: Starting Walkie base controller (ROS 2 Jazzy)
[2026-12-13 14:00:02] [INFO] [lidar_node]: Connected on /dev/ttyUSB0 at 10 Hz
[2026-12-13 14:00:04] [WARN] [battery_monitor]: Cell voltage slightly low: 22.8V
[2026-12-13 14:00:07] [INFO] [nav2_planner]: Global costmap initialized (0.05 m/px)
[2026-12-13 14:00:11] [ERROR] [camera_node]: Failed to open /dev/video2: Permission denied
[2026-12-13 14:00:12] [INFO] [nav2_controller]: Goal received: (x=2.40, y=-1.10)
[2026-12-13 14:00:15] [WARN] [lidar_node]: Dropped 2 scan packets on /scan
[2026-12-13 14:00:19] [ERROR] [nav2_controller]: TF lookup timeout for frame base_link -> map
[2026-12-13 14:00:22] [INFO] [walkie_bringup]: Recovery behavior succeeded, resuming navigation
EOF

  cat << 'EOF' > "$DEST_DIR/scripts/check_walkie.sh"
#!/usr/bin/env bash
echo "[Walkie Check] Hostname: $(hostname)"
echo "[Walkie Check] Workspace: $HOME/walkie_ws"
echo "[Walkie Check] Status: READY FOR DAY 1!"
EOF

  cat << 'EOF' > "$DEST_DIR/scripts/stuck_sensor.sh"
#!/usr/bin/env bash
echo "[stuck_sensor] Publishing fake sensor heartbeat (PID: $$). Press Ctrl+C or kill $$ to stop."
while true; do
  echo "[stuck_sensor] /scan heartbeat @ $(date +%H:%M:%S)"
  sleep 2
done
EOF
fi

# Intentionally remove +x on check_walkie.sh so attendees hit Permission denied in Segment 3.
chmod 0644 "$DEST_DIR/scripts/check_walkie.sh"
chmod 0755 "$DEST_DIR/scripts/stuck_sensor.sh"

echo "[ok] Created $DEST_DIR"
ls -la "$DEST_DIR"
