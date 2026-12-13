# `herdr` — Persistent Terminal Sessions & Splits

`herdr` (`herdrdev/herdr`) is an agent-native terminal multiplexer and session manager with tmux-compatible prefix keys (`Ctrl+b`) and native mouse support.

*(Commands verified against `herdrdev/herdr` / `herdr.dev` documentation.)*

## Why Use It on Walkie

- Keep multiple ROS 2 panes (`bringup`, `nav2`, `topic echo`) in one window.
- Sessions run on a background server (`herdr-core`) so dropping Wi-Fi/SSH does **not** kill running robot nodes.
- Mouse-friendly: click panes and drag split borders without editing config files.

## Install (Linux / WSL2)

```bash
curl -fsSL https://herdr.dev/install.sh | sh
```

*(If `herdr` isn't found immediately after install, run `source ~/.bashrc` or open a new terminal.)*

## Everyday Commands & Keybindings

```bash
herdr                       # Launch or attach to default session
herdr --session walkie      # Launch or attach to named session "walkie"
herdr status                # Check client/server status
herdr server stop           # Stop background server (terminates active panes)
```

Default prefix key is **`Ctrl+b`**:
- `Ctrl+b` then `?` — Show all active keybindings
- `Ctrl+b` then `c` — Create a new tab
- `Ctrl+b` then `q` — Detach (leave background panes running!)

## Config Location

Works zero-config out of the box. Optional config lives at `~/.config/herdr/config.toml`:

```bash
herdr --default-config > ~/.config/herdr/config.toml
herdr server reload-config
```
