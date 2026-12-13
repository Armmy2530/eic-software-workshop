# Instructor Runbook — Workshop 01 (Linux & GitHub Basics)

**Session 2 Window:** `14:10 – 16:35` (145 min total, including 10-min break)  
**Target Stack:** Ubuntu 24.04 LTS (WSL2 on Windows / native on Linux) · `herdr` · `~/walkie_ws` sandbox

---

## Pre-Work (Send 2–3 Days Before)

Share [the WSL2 Ubuntu 24.04 Setup Guide](../../../docs/setup/wsl2-ubuntu-24.04.md) in the team chat with this short message:
- Windows attendees: run `wsl --install -d Ubuntu-24.04` in Admin PowerShell, reboot, create your Linux username/password, and install **Windows Terminal**.
- Bring your charger; if WSL throws a BIOS virtualization error, arrive 10 minutes early so TAs can help.

---

## Time Budget Overview

| Time | Segment | Talk | Demo | Hands-On | Doc |
| :--- | :--- | :---: | :---: | :---: | :--- |
| 14:10–14:25 (15m) | 1. Setup Verify & Triage Clinic | 3m | 2m | 10m | [01-setup-clinic.md](01-setup-clinic.md) |
| 14:25–14:55 (30m) | 2. Intro to Linux, Filesystem & Navigation | 10m | 10m | 10m | [02-filesystem-nav.md](02-filesystem-nav.md) |
| 14:55–15:25 (30m) | 3. Search, Perms, Packages & Env | 8m | 10m | 12m | [03-search-perms-env.md](03-search-perms-env.md) |
| 15:25–15:35 (10m) | ☕ Break #2 | — | — | — | — |
| 15:35–15:50 (15m) | 4. Multi-Terminal (`herdr`), SSH & ROS Preview | 5m | 5m | 5m | [04-herdr-robot-connect.md](04-herdr-robot-connect.md) |
| 15:50–16:20 (30m) | 5. Treasure Hunt (Khemin) | — | — | 30m | [05-treasure-hunt-brief.md](05-treasure-hunt-brief.md) |
| 16:20–16:35 (15m) | 6. Armmy's Linux Tools Tour | 3m | 12m | — | [06-tools-tour.md](06-tools-tour.md) |

---

## Before Starting (14:00–14:10 Break Prep)

1. Open Windows Terminal / Linux terminal at 150%+ font size so the back row can read it cleanly.
2. Replace `<REPO_URL>` in [slides/01-setup.md](../slides/01-setup.md) and [01-setup-clinic.md](01-setup-clinic.md) with your actual GitHub clone URL before presenting.
3. Have a hotspot or USB stick ready with [setup_walkie_ws.sh](../sandbox/setup_walkie_ws.sh) in case campus Wi-Fi blocks `git clone`.

## Run-Over Cut List (If Behind Schedule)

- **Running 5 min behind before 15:50:** Trim Mini-Drill #2 check-in by 2 min and shorten Segment 4 SSH check to demo-only.
- **Running 5–10 min behind after Treasure Hunt (16:20):**
  1. Drop `btop` live demo (mention in 15s alongside `nvtop`).
  2. Collapse `nala`/`zsh` slide into the Cheat Sheet handout.
  3. Show `lazygit` as a quick screenshot rather than live demo.
