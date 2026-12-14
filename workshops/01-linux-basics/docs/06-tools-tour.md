# Segment 6: Linux Tools Tour (16:20 – 16:35)

**Slides:** [../slides/06-tools-tour.md](../slides/06-tools-tour.md) (8 slides · ~1.9 min/slide)  
**Time Budget:** 3m talk · 12m fast demo (no attendee installs during the talk)

## Learning Goals

After this segment, attendees can:
1. Recognize which specialized CLI tool solves common Walkie bottlenecks (GPU VRAM, CPU/RAM spikes, terminal Git diffs, remote SSH).
2. Take home a structured cheat sheet and next-step guide (`dual-boot`, `pixi`, and modal editors).

---

## Live-Demo Script (Keep Fast & Visual)

*(Run these on the instructor machine—do NOT have attendees install them during the final 15 minutes.)*

### 1. `nvidia-smi` & `nvtop` (3 min)
- Show `nvidia-smi` for quick VRAM/temperature snapshot, then open `nvtop` (press `q` to exit).
- Tie to Walkie's **RTX 5090**: *"When a vision or LLM node crashes with CUDA OOM, run this first."*

### 2. `btop` (2 min)
- Run `btop`, press `/` to filter a process name, show CPU/RAM/network panels, press `q` to quit.

### 3. `lazygit` (3 min)
- `cd ~/eic-software-workshop && lazygit`
- Navigate files (`↑`/`↓`), inspect a diff, show how `Space` stages and `c` commits — connect back to Session 1's Git workflow over SSH.

### 4. `tailscale` (2 min)
- Run `tailscale status` on the instructor machine to show how devices get stable `100.x` IPs and MagicDNS names (`ssh walkie@walkie-robot`).

### 5. Mentions + Cheat Sheet Wrap-Up (4 min)
- Briefly mention `nala` (`sudo nala install ...`) and `zsh` (warn about `setup.bash` vs `setup.zsh`), point to [../handout/cheatsheet.md](../handout/cheatsheet.md) for `vim`, `helix`, and `tmux`, and preview the upcoming **`pixi` + ROS 2 Jazzy** workshop.

---

## Run-Over Cut List

If Segment 5 (Treasure Hunt) ends late:
1. **Cut first (saves ~2 min):** Skip `btop` live demo; mention it in 15 seconds on the `nvtop` slide.
2. **Cut second (saves ~2 min):** Skip Slide 6 (`nala`/`zsh` honorable mentions) and let attendees read it in the handout.
3. **Cut third (saves ~2 min):** Talk through `lazygit` instead of live-demoing it.

---

## Common Failure Modes (For Instructor Demo Prep)

| Symptom | Cause | Fix |
| :--- | :--- | :--- |
| `nvidia-smi: command not found` on laptop without NVIDIA GPU | Demoing on onboard Intel/AMD laptop | Have a screenshot of Walkie's RTX 5090 `nvidia-smi`/`nvtop` output ready in `public/`, or SSH into the lab workstation if available. |
| `lazygit` not found on Ubuntu 24.04 | Not in default 24.04 `apt` repos | Pre-install from GitHub releases before the workshop (see [lazygit.md](../../../docs/tools/lazygit.md)). |
| `tailscale status` shows logged out | Daemon not started or unauthenticated | Run `sudo tailscale up` before going on stage. |
