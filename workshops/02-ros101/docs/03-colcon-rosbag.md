# `colcon` & `ros2 bag` (Slides 7–10)

**Slides:** [../slides/03-colcon-rosbag.md](../slides/03-colcon-rosbag.md) (4 slides · ~8.5 min)

## Learning Goals

After this segment, attendees can:
1. Build a ROS 2 workspace cleanly from its root (`~/walkie_ws`) using `colcon build --symlink-install` and `--packages-select`, and overlay it with `source install/setup.bash`.
2. Record targeted topics with `ros2 bag record -o <name> ...`, inspect with `ros2 bag info`, and replay with `ros2 bag play` (`--loop`, `--rate`) or open `.mcap` files directly in Foxglove.

## Verified Commands & References

- **Colcon Tutorial (Jazzy):** [docs.ros.org/en/jazzy/Tutorials/Beginner-Client-Libraries/Colcon-Tutorial.html](https://docs.ros.org/en/jazzy/Tutorials/Beginner-Client-Libraries/Colcon-Tutorial.html)
  ```bash
  cd ~/walkie_ws
  colcon build --symlink-install
  colcon build --symlink-install --packages-select walkie_nav
  source install/setup.bash
  ```
- **ROS 2 Bag Tutorial (Jazzy):** [Recording-And-Playing-Back-Data.html](https://docs.ros.org/en/jazzy/Tutorials/Beginner-CLI-Tools/Recording-And-Playing-Back-Data/Recording-And-Playing-Back-Data.html)
  ```bash
  ros2 bag record -o walkie_run1 /scan /tf /odom
  ros2 bag info walkie_run1
  ros2 bag play walkie_run1 --loop --rate 0.5
  ```
