# Dual-Booting Ubuntu 24.04 LTS (Recommended for Walkie Dev)

WSL2 is ideal for Day 1, **but native Ubuntu 24.04 LTS is strongly recommended** once you start working with:
- Real USB sensors (RealSense / depth cameras, 2D/3D LiDAR, Dynamixel/serial adapters) without `usbipd-win` friction
- ROS 2 DDS multicast discovery over Wi-Fi/Ethernet to Walkie
- Smooth GPU-accelerated Gazebo / RViz2 simulation

## Checklist Before Partitioning

1. **Back up important Windows data** (OneDrive / external drive) before shrinking partitions.
2. **Download Ubuntu 24.04 LTS Desktop ISO** from [ubuntu.com/download/desktop](https://ubuntu.com/download/desktop).
3. **Create a bootable USB** (8 GB+) using Rufus or balenaEtcher.
4. **Shrink Windows partition** inside Windows **Disk Management** (`diskmgmt.msc`) — leave at least **60–100 GB** of unallocated space for Ubuntu + ROS 2 / `pixi` environments + build caches.
5. **Disable BitLocker or save your BitLocker recovery key** before changing BIOS boot settings (if Windows asks for it on reboot).
6. **Boot from USB**, choose **Install Ubuntu alongside Windows Boot Manager**, and let the installer use the free space.

## First Commands After Booting Into Ubuntu 24.04

```bash
lsb_release -a
sudo apt update && sudo apt upgrade -y
sudo apt install -y git curl build-essential
```

Ask a senior teammate before modifying Secure Boot / NVIDIA proprietary drivers if your laptop has a discrete GPU.
