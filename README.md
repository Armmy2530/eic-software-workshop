# EIC Software Workshops (Walkie Robotics Team)

Hands-on software workshops for junior members developing **Walkie** (RoboCup@Home) on **Ubuntu 24.04 LTS + ROS 2 Jazzy (`pixi` + RoboStack)**.

## Repository Layout

```text
.
├── docs/                  # Shared setup & tool guides across workshops
├── workshops/
│   ├── _template/         # Starter template for new workshops
│   └── 01-linux-basics/   # Session 2: Linux & GitHub Basics (Walkie Day 1)
├── package.json           # Shared Slidev + Playwright tooling
├── CONTRIBUTING.md        # Authoring, Git, and Slidev conventions
└── README.md
```

## Workshops

| ID | Title | Target Stack | Materials |
| :--- | :--- | :--- | :--- |
| `01` | Linux & GitHub Basics (Walkie Day 1) | Ubuntu 24.04 (WSL2 / Native), bash, `herdr` | [Workshop 01 README](workshops/01-linux-basics/README.md) · [Live Slides](https://armmy2530.github.io/eic-software-workshop/01-linux-basics/) · [Slide Source](workshops/01-linux-basics/slides.md) · [Cheat Sheet](workshops/01-linux-basics/handout/cheatsheet.md) |
| `02` | ROS 101: Installing ROS 2 Jazzy *(WIP)* | Ubuntu 24.04, `pixi` + RoboStack, Docker | [Workshop 02 README](workshops/02-ros101/README.md) · [Live Slides](https://armmy2530.github.io/eic-software-workshop/02-ros101/) · [Slide Source](workshops/02-ros101/slides.md) |

## Running & Exporting Slides (Slidev)

Install dependencies once from the repo root:

```bash
npm install
```

Run, build, or export Workshop 01:

```bash
npm run dev:01      # Live preview in browser
npm run build:01    # Static build check (catches syntax/Mermaid issues)
npm run export:01   # Export PDF to exports/01-linux-basics.pdf
```

## Shared Docs

- **Setup:**
  - [WSL2 + Ubuntu 24.04 Setup Guide](docs/setup/wsl2-ubuntu-24.04.md)
  - [Dual-Boot Ubuntu 24.04 Guide](docs/setup/dual-boot-ubuntu.md)
- **Tools & Features:**
  - [`herdr`](docs/tools/herdr.md) — Persistent terminal sessions & splits
  - [`tailscale`](docs/tools/tailscale.md) — Remote SSH access to Walkie
  - [`lazygit`](docs/tools/lazygit.md) — Terminal Git UI
  - [Monitoring (`nvidia-smi` / `nvtop` / `btop`)](docs/tools/monitoring.md) — GPU & system resource monitors
  - [Extras (`terminator` / `nala` / `zsh` / `vim` / `helix` / `tmux`)](docs/tools/extras.md) — GUI splitters, quality-of-life & modal editors
