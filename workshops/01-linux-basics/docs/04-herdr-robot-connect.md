# Segment 4: Multi-Terminal (`herdr`), SSH & ROS 2 Preview (15:35 – 15:50)

**Slides:** [../slides/04-herdr-robot-connect.md](../slides/04-herdr-robot-connect.md) (6 slides · ~2.5 min/slide)  
**Time Budget:** 5m talk · 5m demo · 5m quick check + preview

## Learning Goals

After this segment, attendees can:
1. Explain why ROS development needs multiple terminals and persistent sessions.
2. Launch a named `herdr` session, create/navigate panes, and detach/reattach (`Ctrl+b q`) — plus know `terminator` (Ubuntu GUI) / Windows Terminal (`Alt+Shift+D`) for easy local GUI splits.
3. Check their IP with `ip a` and understand the `ssh user@host` mental model for connecting to Walkie.

---

## Live-Demo Script

### Step 1: Install & start `herdr`

*(Commands verified against `herdrdev/herdr` / `herdr.dev` documentation.)*

```bash
curl -fsSL https://herdr.dev/install.sh | sh
herdr --session walkie
```

Inside `herdr`:
1. Show `Ctrl+b ?` to display keybindings.
2. Run `./scripts/stuck_sensor.sh` inside `~/walkie_ws` in one pane, split/create a second pane (`Ctrl+b c` for new tab or split), and show it keeps running.
3. Detach with **`Ctrl+b q`**.
4. Reattach with:

```bash
herdr --session walkie
```

*(Note to mention: if a server/robot only has `tmux`, the same `Ctrl+b` prefix pattern applies—`tmux` uses `Ctrl+b d` to detach and `tmux attach` to reattach.)*

### Step 2: Check `ip a` and `ssh -V`

```bash
ip a
ssh -V
```

Expected `ssh -V` output (Ubuntu 24.04):

```text
OpenSSH_9.6p1 Ubuntu-3ubuntu13..., OpenSSL ...
```

### Step 3: Finish-Line ROS 2 Jazzy + `pixi` Preview (Instructor Only — 2 min)

Do **not** ask attendees to install `pixi` during this workshop. On the instructor machine (where `pixi` + RoboStack Jazzy are already set up), open two `herdr` panes:

- Pane 1:
  ```bash
  pixi run ros2 run demo_nodes_cpp talker
  ```
- Pane 2:
  ```bash
  pixi run ros2 run demo_nodes_cpp listener
  ```

Explain: *"Everything you learned today — paths, `nano`, `grep`, permissions, `$PATH`, `herdr`, and `ssh` — is the exact foundation for running Walkie's ROS 2 nodes in the next workshop."*

---

## Attendee Quick Check (3 min)

1. Run `ip a` and locate your `eth0` / `wlan0` IPv4 address (`inet ...`).
2. Run `ssh -V` to verify OpenSSH is ready.
3. Optional if Wi-Fi is fast: install `herdr` (`curl -fsSL https://herdr.dev/install.sh | sh`) and try `herdr --session walkie` (otherwise wait until after the Treasure Hunt).

---

## Common Failure Modes & Fixes

| Symptom | Cause | Fix |
| :--- | :--- | :--- |
| `herdr: command not found` right after install | Install dir (e.g. `~/.local/bin`) not in current shell `PATH` | Run `source ~/.bashrc` or open a new terminal tab. |
| `curl: command not found` | Minimal Ubuntu container/image | Run `sudo apt update && sudo apt install -y curl`. |
| `ssh: connect to host ... Connection refused` (later on robot) | Wrong IP, different Wi-Fi/Tailnet, or SSH daemon stopped on target | Check `ip a` / `tailscale status` and confirm `openssh-server` is running on target. |
| Forgot how to leave `herdr` | Unfamiliar with prefix key | Press `Ctrl+b` then `q` to detach (or `exit` inside panes to close). |
