# Block 2 (Cont.): Why `pixi`, Walkie Experiment Workflow & `ros2 bag`

**Slides:** [../slides/02-walkie-workflow.md](../slides/02-walkie-workflow.md) (3 slides · ~7.5 min)

## Learning Goals

After this segment, attendees can:
1. Explain the three reasons Walkie uses `pixi` (no `apt`/env conflicts, `[tasks]` command runner, no strict OS lock-in).
2. Walk through the end-to-end **Sim** vs. **Real Hardware** experiment workflow.
3. Capture and replay topic data with `ros2 bag record` / `info` / `play` so they can debug without monopolizing the physical robot.

## Key Commands & References

- **Pixi tasks:** [pixi.prefix.dev — Advanced Tasks](https://pixi.prefix.dev/latest/) (`pixi run build`, `pixi run sim`, `depends-on`)
- **ROS 2 Bag (Jazzy MCAP):** [Recording and Playing Back Data](https://docs.ros.org/en/jazzy/Tutorials/Beginner-CLI-Tools/Recording-And-Playing-Back-Data/Recording-And-Playing-Back-Data.html)
  ```bash
  ros2 bag record -o walkie_run1 /scan /tf /odom
  ros2 bag info walkie_run1
  ros2 bag play walkie_run1
  ```
