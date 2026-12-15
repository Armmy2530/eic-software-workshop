# ROS 2 Package Structure, `colcon` & `ros2 bag` (Slides 7–14)

**Slides:** [../slides/03-colcon-rosbag.md](../slides/03-colcon-rosbag.md) (8 slides · ~19 min)

## Learning Goals

After this segment, attendees can:
1. Identify the standard layout of a ROS 2 C++ (`ament_cmake`) vs Python (`ament_python`) package (`package.xml`, `CMakeLists.txt`, `setup.py`, `setup.cfg`, `src/`, `<pkg>/`, `launch/`, `config/`).
2. Build a ROS 2 workspace cleanly from its root (`~/walkie_ws`) using `colcon build --symlink-install` and `--packages-select`, and overlay it with `source install/setup.bash`.
3. Explain how `colcon build` scans `src/` for `package.xml`, resolves `<depend>` order, and invokes `cmake` (`ament_cmake`) or Python `setuptools` (`ament_python`).
4. Register new C++ executables (`CMakeLists.txt`), Python nodes (`setup.py`), and hybrid C++ + Python packages (`ament_cmake_python`) so `colcon` builds them and `ros2 run` locates them.
5. Record targeted topics with `ros2 bag record -o <name> ...`, inspect with `ros2 bag info`, and replay with `ros2 bag play` (`--loop`, `--rate`) or open `.mcap` files directly in Foxglove.

## ROS 2 Package Structure

```text
walkie_cpp/ (ament_cmake)             walkie_py/ (ament_python)
├── package.xml                       ├── package.xml
├── CMakeLists.txt                    ├── setup.py & setup.cfg
├── include/walkie_cpp/               ├── resource/walkie_py
└── src/                              └── walkie_py/
                                          └── __init__.py
```

Common shared folders added inside packages: `launch/`, `config/`, `urdf/`.

- **`package.xml`**: Declares package metadata, dependencies (`<depend>`), and `<export><build_type>`.
- **`CMakeLists.txt`** (`ament_cmake`): Build & install instructions for C++ targets and assets.
- **`setup.py` & `setup.cfg`** (`ament_python`): Declares Python `console_scripts` entry points, `data_files`, and script install paths.
- **Ref:** [Creating a package (Jazzy)](https://docs.ros.org/en/jazzy/Tutorials/Beginner-Client-Libraries/Creating-Your-First-ROS2-Package.html)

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

- **Hybrid CMake + Python (`ament_cmake_python` in `package.xml` + `CMakeLists.txt`):**
  ```xml
  <!-- package.xml (build_type stays ament_cmake) -->
  <buildtool_depend>ament_cmake_python</buildtool_depend>
  ```
  ```cmake
  find_package(ament_cmake_python REQUIRED)
  ament_python_install_package(${PROJECT_NAME})

  install(PROGRAMS
    scripts/talker_node.py
    DESTINATION lib/${PROJECT_NAME})
  ```
  > Python scripts installed via `install(PROGRAMS ...)` must begin with `#!/usr/bin/env python3` and have executable permission (`chmod +x`). Keep custom `.msg`/`.srv` interfaces in a separate package.
  > **Ref:** [Using `ament_cmake_python` (Jazzy)](https://docs.ros.org/en/jazzy/How-To-Guides/Ament-CMake-Python-Documentation.html)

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
