# `colcon` & `ros2 bag` (Slides 7–12)

**Slides:** [../slides/03-colcon-rosbag.md](../slides/03-colcon-rosbag.md) (6 slides · ~14 min)

## Learning Goals

After this segment, attendees can:
1. Build a ROS 2 workspace cleanly from its root (`~/walkie_ws`) using `colcon build --symlink-install` and `--packages-select`, and overlay it with `source install/setup.bash`.
2. Explain how `colcon build` scans `src/` for `package.xml`, resolves `<depend>` order, and invokes `cmake` (`ament_cmake`) or Python `setuptools` (`ament_python`).
3. Register new C++ executables (`CMakeLists.txt` `add_executable` + `install(TARGETS ...)`) and Python nodes (`setup.py` `entry_points['console_scripts']`) so `colcon` builds them and `ros2 run` locates them.
4. Record targeted topics with `ros2 bag record -o <name> ...`, inspect with `ros2 bag info`, and replay with `ros2 bag play` (`--loop`, `--rate`) or open `.mcap` files directly in Foxglove.

## How `colcon build` Works Per Package

1. **Discover packages:** `colcon` walks `src/` looking for every `package.xml` file and reads `<depend>` / `<build_depend>` / `<exec_depend>` to determine build order.
2. **Pick build backend (`<export><build_type>` in `package.xml`):**
   - `ament_cmake` (C++): invokes CMake (`CMakeLists.txt`) + compiler into `build/<pkg>/`.
   - `ament_python` (Python): invokes Python `setuptools` (`setup.py` + `setup.cfg`) into `build/<pkg>/`.
3. **Install into overlay:** places executables into `install/<pkg>/lib/<pkg>/` so `ros2 run <pkg> <exe>` and `ros2 launch` find them after `source install/setup.bash`.

### Registering New Nodes & Executables

- **C++ (`CMakeLists.txt`):**
  ```cmake
  add_executable(talker src/talker.cpp)
  ament_target_dependencies(talker rclcpp std_msgs)

  install(TARGETS
    talker
    DESTINATION lib/${PROJECT_NAME})
  ```
  > Without `install(TARGETS ... DESTINATION lib/${PROJECT_NAME})`, `colcon` compiles the binary into `build/` only and `ros2 run` will report `No executable found`.

- **Python (`setup.py` + `setup.cfg`):**
  ```python
  entry_points={
      'console_scripts': [
          'talker = walkie_pkg.talker_node:main',
      ],
  },
  ```
  > Format: `'<executable_name> = <python_package>.<module_file>:<function>'`. Keep `setup.cfg` with `install_scripts=$base/lib/<pkg>` so `ros2 run` finds it under `install/<pkg>/lib/<pkg>/`.

## Verified Commands & References

- **Colcon Tutorial (Jazzy):** [docs.ros.org/en/jazzy/Tutorials/Beginner-Client-Libraries/Colcon-Tutorial.html](https://docs.ros.org/en/jazzy/Tutorials/Beginner-Client-Libraries/Colcon-Tutorial.html)
- **Writing a Simple Publisher & Subscriber (C++):** [Writing-A-Simple-Cpp-Publisher-And-Subscriber.html](https://docs.ros.org/en/jazzy/Tutorials/Beginner-Client-Libraries/Writing-A-Simple-Cpp-Publisher-And-Subscriber.html)
- **Writing a Simple Publisher & Subscriber (Python):** [Writing-A-Simple-Py-Publisher-And-Subscriber.html](https://docs.ros.org/en/jazzy/Tutorials/Beginner-Client-Libraries/Writing-A-Simple-Py-Publisher-And-Subscriber.html)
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
