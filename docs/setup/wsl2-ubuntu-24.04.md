# WSL2 + Ubuntu 24.04 Setup Guide (Windows Pre-Work)

> **When to use WSL2 vs. Dual-Boot:**  
> Use **WSL2 (Ubuntu 24.04)** for today's workshop so you don't risk partitioning your Windows drive in the room. Once you start working with Walkie's real USB sensors (cameras, LiDAR, serial ports), Gazebo simulation, or ROS 2 multicast networking on the robot LAN, we recommend **dual-booting Ubuntu 24.04 LTS**.

## 1. Install WSL2 + Ubuntu 24.04

*(Commands verified against Microsoft Learn WSL documentation.)*

1. Press the **Windows** key, type `PowerShell`, right-click **Windows PowerShell**, and choose **Run as administrator**.
2. Run:

```powershell
wsl --install -d Ubuntu-24.04
```

3. **If the download stalls at `0.0%`**, press `Ctrl+C` and run:

```powershell
wsl --install --web-download -d Ubuntu-24.04
```

4. **Reboot your laptop** if Windows asks you to restart.
5. After reboot, Ubuntu 24.04 will finish unpacking and ask you to enter:
   - a UNIX **username** (lowercase, no spaces — e.g. `armmy`)
   - a **password** (**note:** nothing appears on screen while typing a Linux password — this is normal!)

> **Recommended:** Install **Windows Terminal** from the Microsoft Store if you are on Windows 10 (Windows 11 includes it by default). It gives you clean tabs and reliable `Ctrl+Shift+V` paste.

## 2. Verify Your Environment

Open **Windows Terminal** → click the `v` dropdown → select **Ubuntu 24.04** (or type `wsl -d Ubuntu-24.04` in PowerShell), then run:

```bash
lsb_release -a
```

Expected output includes:

```text
Distributor ID: Ubuntu
Description:    Ubuntu 24.04.x LTS
Release:        24.04
Codename:       noble
```

## 3. Terminal Copy/Paste Quick Tip

In a Linux/WSL terminal:
- **`Ctrl+Shift+V`** (or right-click) = **Paste**
- **`Ctrl+C`** = **Cancel / Kill running command** (do NOT press `Ctrl+C` expecting Copy when nothing is highlighted, and `Ctrl+V` usually prints `^V` instead of pasting).

## 4. Common Failure Modes & Fixes

| Symptom | Cause | Fix |
| :--- | :--- | :--- |
| `Virtual Machine Platform` / `HCS_E_HYPERV_NOT_INSTALLED` / BIOS error | CPU virtualization (Intel VT-x / AMD-V) disabled in BIOS | Reboot into BIOS/UEFI → enable **Virtualization Technology (VT-x / SVM)** → save & reboot. |
| `wsl --install` says WSL is already installed, doesn't install Ubuntu 24.04 | WSL core enabled earlier without the 24.04 distro | Run `wsl --list --online` to verify distro name, then `wsl --install -d Ubuntu-24.04`. |
| Stuck at `0.0%` downloading | Campus/home DNS or Store CDN stall | Cancel and run `wsl --install --web-download -d Ubuntu-24.04`. |
| Forgot the Linux password you just set | Typed blindly during setup | In Windows PowerShell: `wsl -d Ubuntu-24.04 -u root`, then run `passwd <your-username>`. |
| `Ubuntu-24.04` not listed when typing `wsl` | Still using default distro or old Ubuntu 22.04 | Check `wsl -l -v`; launch specifically with `wsl -d Ubuntu-24.04` or set default via `wsl --set-default Ubuntu-24.04`. |
| Windows Defender / campus firewall blocks `apt` or `curl` | Proxy / IPv6 stall inside WSL2 | Test `ping -c 2 1.1.1.1`; if needed, ask a TA for the local mirror / hotspot fallback or pair up for the session. |
