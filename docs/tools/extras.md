# Extra Tools (`nala`, `zsh`, `vim`, `helix`, `tmux`)

These tools are helpful quality-of-life upgrades once you are comfortable with core `bash` and `nano`.

---

## `nala` — Cleaner `apt` Frontend

Available in Ubuntu 24.04 `apt`:

```bash
sudo apt update && sudo apt install -y nala
sudo nala update
sudo nala install <package>
```

Shows cleaner tables, parallel downloads, and readable transaction summaries.

---

## `zsh` — Alternative Interactive Shell

```bash
sudo apt update && sudo apt install -y zsh
```

**ROS 2 Warning:** `zsh` does **not** read `~/.bashrc`. If you switch to `zsh`:
- Put your shell config in `~/.zshrc` instead of `~/.bashrc`.
- Source `setup.zsh` (never `setup.bash`) when manually activating a colcon workspace.
- `pixi shell` detects your active shell automatically.

---

## `tmux` — Universal Terminal Multiplexer

Pre-installed on most Ubuntu servers and robots (or `sudo apt install -y tmux`). Uses the same `Ctrl+b` prefix pattern as `herdr`:

```bash
tmux new -s walkie        # Start named session
tmux attach -t walkie     # Reattach after SSH disconnect
```

- `Ctrl+b %` — Split vertically · `Ctrl+b "` — Split horizontally
- `Ctrl+b` + arrow key — Switch pane · `Ctrl+b d` — Detach

---

## `vim` & `helix` (`hx`) — Modal Editors

- **`vim`:** Pre-installed almost everywhere. Run `vimtutor` in a terminal for a 20-minute interactive lesson.
  - Emergency exit: `Esc` → `:q!` → `Enter` (discard) or `:wq` → `Enter` (save & quit).
- **`helix` (`hx`):** Modern Rust modal editor with built-in LSP & selection-first editing. On Ubuntu 24.04, install the latest release binary from `helix-editor/helix` on GitHub and run `hx --tutor` to learn.
