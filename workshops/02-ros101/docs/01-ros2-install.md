# Block 2: ROS 2 Installation Comparison (`Native` vs `Docker` vs `Pixi + RoboStack`)

**Slides:** [../slides/01-ros2-install.md](../slides/01-ros2-install.md) (4 slides · ~6 min)

## Learning Goals

After this short segment, attendees can:
1. Contrast the three ways to install ROS 2 Jazzy (`Native apt`, `Docker`, `Pixi + RoboStack`).
2. Explain why the Walkie team standardizes on **`pixi` + RoboStack** (`pixi.toml` + `pixi.lock`) for day-to-day development.

## Verified Commands

- **Native (Ubuntu 24.04 Noble):** Uses `ros2-apt-source` + `sudo apt install ros-jazzy-desktop` + `source /opt/ros/jazzy/setup.bash`.
- **Docker (OSRF official):** `docker run -it --rm --net=host --env="DISPLAY" osrf/ros:jazzy-desktop`.
- **Pixi + RoboStack:**
  ```bash
  pixi init my_ws -c https://prefix.dev/robostack-jazzy -c https://prefix.dev/conda-forge
  pixi add ros-jazzy-desktop
  pixi shell
  ```

## Official References

- **Native ROS 2 Jazzy (Ubuntu 24.04 Debian packages):** [docs.ros.org/en/jazzy/Installation/Ubuntu-Install-Debs.html](https://docs.ros.org/en/jazzy/Installation/Ubuntu-Install-Debs.html)
- **Docker (`osrf/ros:jazzy-desktop`):** [hub.docker.com/r/osrf/ros](https://hub.docker.com/r/osrf/ros) · [ROS 2 Docker Container Guide](https://docs.ros.org/en/jazzy/How-To-Guides/Run-2-nodes-in-single-or-separate-docker-containers.html)
- **Pixi + RoboStack:** [robostack.github.io/GettingStarted.html](https://robostack.github.io/GettingStarted.html) · [pixi.prefix.dev/latest](https://pixi.prefix.dev/latest/)
