# Walkie Day-1 Linux Cheat Sheet & Tools Handout

Keep this reference handy as you move into **ROS 2 Jazzy (`pixi` + RoboStack)** development for Walkie.

---

## 1. Terminal Survival Shortcuts

| Shortcut | Action |
| :--- | :--- |
| `Tab` | Autocomplete commands & paths (press twice to list matches) |
| `↑` / `↓` | Scroll through command history |
| `Ctrl+C` | Stop/cancel current command |
| `Ctrl+Shift+V` | Paste into terminal (Windows Terminal / Linux) |
| `Ctrl+L` | Clear terminal screen |

---

## 2. Core Commands Covered Today

### Navigation & Files
| Command | Purpose | Example |
| :--- | :--- | :--- |
| `pwd` | Print current directory | `pwd` |
| `ls -la` | List all files (including `.hidden`) with permissions | `ls -la ~/walkie_ws` |
| `cd <dir>` | Change directory (`~` home, `..` up, `-` previous) | `cd ~/walkie_ws/config` |
| `mkdir -p <dir>` | Create directory (and missing parents) | `mkdir -p ~/walkie_ws/notes` |
| `touch <file>` | Create empty file | `touch notes/day1.txt` |
| `cp <src> <dst>` | Copy file (`cp -r` for folders) | `cp robot.yaml robot.bak.yaml` |
| `mv <src> <dst>` | Move or rename file/folder | `mv a.txt b.txt` |
| `rm <file>` | Delete file (**no Recycle Bin!**) | `rm old.txt` |
| `nano <file>` | Beginner terminal editor (`Ctrl+O` save, `Ctrl+X` exit) | `nano config/robot.yaml` |

### Reading, Searching & Pipes
| Command | Purpose | Example |
| :--- | :--- | :--- |
| `cat <file>` | Print file contents | `cat config/robot.yaml` |
| `head` / `tail` | First / last lines (`tail -f` follows live logs) | `tail -n 20 logs/nav.log` |
| `less <file>` | Scroll large file (`/` search, `q` quit) | `less logs/nav.log` |
| `find <dir> -name "..."` | Search by filename (includes `.dotfiles`) | `find ~/walkie_ws -name "*.yaml"` |
| `grep "<text>" <file>` | Search text inside files (`-r` recursive) | `grep "ERROR" logs/nav.log` |
| `\|` (pipe) | Send left output into right command | `cat logs/nav.log \| grep WARN` |

### Permissions, Packages, Processes & Environment
| Command | Purpose | Example |
| :--- | :--- | :--- |
| `chmod +x <script>` | Fix `Permission denied` on scripts | `chmod +x scripts/check_walkie.sh` |
| `sudo apt update` | Refresh Ubuntu package list | `sudo apt update` |
| `sudo apt install <pkg>` | Install package | `sudo apt install -y tree` |
| `ps aux \| grep <name>` | Find running process PID | `ps aux \| grep stuck_sensor` |
| `kill <PID>` | Stop process (`kill -9 <PID>` force) | `kill 4812` |
| `echo $PATH` | Print executable search path | `echo $PATH` |
| `source <file>` | Apply shell config/workspace to current terminal | `source ~/.bashrc` |

### Multi-Terminal & Networking
| Command | Purpose | Example |
| :--- | :--- | :--- |
| `herdr --session <name>` | Open persistent multi-pane terminal (`Ctrl+b q` detach) | `herdr --session walkie` |
| `terminator` | Easy GUI terminal splitter on Ubuntu (`Ctrl+Shift+E` / `O`) | `sudo apt install -y terminator` |
| `ip a` | Show network interfaces & IP addresses | `ip a` |
| `ssh <user>@<host>` | Connect to Walkie over network | `ssh walkie@walkie-robot` |

---

## 3. Level-Up Tools (Not Demoed Live or Brief Mentions)

### `tmux` (Pre-Installed Multiplexer on Most Robots)
If you SSH into a robot/server that doesn't have `herdr` installed, `tmux` gives you the same persistent panes using the same `Ctrl+b` prefix:
- Start named session: `tmux new -s walkie`
- Split left/right: `Ctrl+b %` · Split top/bottom: `Ctrl+b "`
- Switch pane: `Ctrl+b` + arrow key
- Detach (keep running): `Ctrl+b d`
- Reattach later: `tmux attach -t walkie`

### `vim` & `helix` (`hx`) — Modal Editors (For Later)
Modal editors separate **Normal mode** (moving/editing) from **Insert mode** (typing text). Don't worry about these on Day 1—practice with `vimtutor` or `hx --tutor` once you're comfortable in bash.
- **`vim` emergency escape:** press `Esc`, then type `:q!` + `Enter` (quit without saving) or `:wq` + `Enter` (save and quit).
- **`helix` (`hx`)** (installed via binary/repo on Ubuntu 24.04): `i` to insert, `Esc` for normal mode, `:wq` to save & quit.

### `nala` & `zsh`
- **`nala`:** Cleaner, parallel wrapper around `apt` (`sudo apt install -y nala`, then `sudo nala install <pkg>`).
- **`zsh`:** Friendly interactive shell with rich autocomplete. **ROS 2 caveat:** if you switch your default shell to `zsh`, remember that bash setup files (`~/.bashrc`, `setup.bash`) are NOT automatically compatible — ROS uses `setup.zsh`, and `pixi shell` handles your active shell automatically.

---

## 4. Detailed Tool & Setup Docs in This Repo

- [WSL2 Ubuntu 24.04 Setup](../../../docs/setup/wsl2-ubuntu-24.04.md)
- [Dual-Boot Ubuntu 24.04 Guide](../../../docs/setup/dual-boot-ubuntu.md)
- [`herdr`](../../../docs/tools/herdr.md) · [`tailscale`](../../../docs/tools/tailscale.md) · [`lazygit`](../../../docs/tools/lazygit.md) · [Monitoring (`nvidia-smi` / `nvtop` / `btop`)](../../../docs/tools/monitoring.md) · [Extras (`terminator` / `nala` / `zsh` / `vim` / `helix` / `tmux`)](../../../docs/tools/extras.md)

## 5. Recommended Video for More Useful Commands

- [60 Linux Commands you NEED to know (in 10 minutes) — NetworkChuck](https://www.youtube.com/watch?v=gd7BXuUQ91w)
