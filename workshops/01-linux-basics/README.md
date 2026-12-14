# Workshop 01: Linux & GitHub Basics (Session 2 — Walkie Day 1)

Hands-on onboarding for juniors joining the **Walkie** robotics team (RoboCup@Home).  
Target OS & stack: **Ubuntu 24.04 LTS** (WSL2 on Windows or native Linux) preparing for **ROS 2 Jazzy (`pixi` + RoboStack)**.

## Goal

After this session, every junior can:
1. Open an Ubuntu 24.04 terminal and use basic terminal shortcuts safely.
2. Navigate the Linux filesystem, manage files, and edit configs with `nano`.
3. Search logs/files (`less`, `grep`, `find`, `|`), fix permissions (`chmod +x`), manage packages (`apt`), control processes (`Ctrl+C`, `ps`, `kill`), and understand environment variables (`$PATH`, `~/.bashrc`, `source`).
4. Run multiple terminals in one window with `herdr` and understand how `ssh` connects their laptop to Walkie.

## Schedule (14:10 – 16:35)

| Time | Segment | Budget (Talk / Demo / Hands-On) | Slides | Doc |
| :--- | :--- | :--- | :--- | :--- |
| Pre-work | WSL2 Ubuntu 24.04 Setup | — | — | [WSL2 Guide](../../docs/setup/wsl2-ubuntu-24.04.md) |
| 14:10–14:25 | 1. Setup Verify & Triage Clinic | 3m / 2m / 10m | [01-setup.md](slides/01-setup.md) | [01-setup-clinic.md](docs/01-setup-clinic.md) |
| 14:25–14:55 | 2. Intro to Linux, Filesystem & Navigation | 10m / 10m / 10m | [02-filesystem-nav.md](slides/02-filesystem-nav.md) | [02-filesystem-nav.md](docs/02-filesystem-nav.md) |
| 14:55–15:25 | 3. Search, Perms, Packages & Env | 8m / 10m / 12m | [03-search-perms-env.md](slides/03-search-perms-env.md) | [03-search-perms-env.md](docs/03-search-perms-env.md) |
| 15:25–15:35 | Break #2 | — | — | — |
| 15:35–15:50 | 4. Multi-Terminal (`herdr`), SSH & ROS Preview | 5m / 5m / 5m | [04-herdr-robot-connect.md](slides/04-herdr-robot-connect.md) | [04-herdr-robot-connect.md](docs/04-herdr-robot-connect.md) |
| 15:50–16:20 | 5. Treasure Hunt (Khemin) | 0m / 0m / 30m | [05-treasure-hunt.md](slides/05-treasure-hunt.md) | [05-treasure-hunt-brief.md](docs/05-treasure-hunt-brief.md) |
| 16:20–16:35 | 6. Armmy's Linux Tools Tour | 3m / 12m / 0m | [06-tools-tour.md](slides/06-tools-tour.md) | [06-tools-tour.md](docs/06-tools-tour.md) |

- Instructor Runbook: [00-instructor-runbook.md](docs/00-instructor-runbook.md)
- Attendee Takeaway Handout: [cheatsheet.md](handout/cheatsheet.md)
