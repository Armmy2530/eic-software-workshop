# Hands-On Activity: `walkie-gugugaga` (Slides 15–18)

**Slides:** [../slides/04-walkie-gugugaga.md](../slides/04-walkie-gugugaga.md) (4 slides · ~10 min intro)  
**Lab Repo:** `https://github.com/EIC-Robocup/walkie-gugugaga.git`

## Learning Goals

After this segment and the 50-minute guided lab, attendees can:
1. Clone, initialize (`git submodule` + Git LFS), install via `pixi install --locked`, and build the `walkie-gugugaga` ROS 2 Jazzy + MuJoCo workspace.
2. Run the 3-terminal simulation, live benchmark grader (`pixi run check-assignment`), and starter node workflow (`run-starter-py` or `build-cpp` + `run-starter-cpp`).
3. Publish `geometry_msgs/msg/TwistStamped` commands (`>= 10 Hz`, `frame_id: "base_footprint"`) on `/cmd_vel` to drive Walkie4 in a `1.0 m × 1.0 m` square and stop at start.
4. Command `trajectory_msgs/msg/JointTrajectory` across all 7 arm joints to raise `openarm_right_joint1` (`+`) and/or `openarm_left_joint1` (`-`) upward without tipping Walkie4.
5. Inspect topics/nodes (`rqt-graph`, `rqt-topic`, `rqt-plot`, `teleop`, Foxglove) and record a passing benchmark run with **FINAL TIME**.

## Quick Reference Commands

```bash
# One-time setup
git clone --recurse-submodules https://github.com/EIC-Robocup/walkie-gugugaga.git
cd walkie-gugugaga
pixi install --locked
pixi run build
pixi run check-env

# 3-Terminal workflow
pixi run sim               # Terminal 1: MuJoCo + RViz2 + Foxglove (or pixi run sim-headless)
pixi run check-assignment  # Terminal 2: Live grader & Final Time stopwatch
pixi run run-starter-py    # Terminal 3: Python node (edit src/walkie_workshop/walkie_workshop/starter_node.py)
```

- **C++ alternative:** Edit `src/walkie_workshop_cpp/src/starter_node.cpp`, then run `pixi run build-cpp && pixi run run-starter-cpp`.
- **Other handy tasks:** `pixi run teleop`, `pixi run rqt-graph`, `pixi run rqt-topic`, `pixi run rqt-plot`, `pixi run rviz`, `pixi run foxglove`.

## Key Topics & Grading Rules

| Purpose | Topic | Message Type | Key Rule |
|---|---|---|---|
| Drive base | `/cmd_vel` | `geometry_msgs/msg/TwistStamped` | `>= 10 Hz`, `frame_id: "base_footprint"` |
| Base odometry | `/omni_wheel_drive_controller/odom` | `nav_msgs/msg/Odometry` | `(x, y)` + quaternion in `odom` |
| Right arm | `/right_joint_trajectory_controller/joint_trajectory` | `trajectory_msgs/msg/JointTrajectory` | List all 7 joints; J1 raises `+` (`>= +1.0 rad`) |
| Left arm | `/left_joint_trajectory_controller/joint_trajectory` | `trajectory_msgs/msg/JointTrajectory` | List all 7 joints; J1 raises `-` (`<= -1.0 rad`) |
| Grader output | `/workshop/benchmark_status` | `std_msgs/msg/String` | Live stopwatch + `PASS/FAIL` scorecard |

- Square tolerance: `1.0 m ± 0.22 m` per side, passes near all 4 corners, closes within `0.38 m` of start, stops before arm raise, and keeps robot tilt `<= 20°`.
