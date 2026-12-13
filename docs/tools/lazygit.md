# `lazygit` — Terminal UI for Git

`lazygit` gives you an interactive Git dashboard directly inside your terminal—especially useful when working over SSH on Walkie where there is no VS Code GUI.

*(Ubuntu 24.04 binary installation verified against `jesseduffield/lazygit` release instructions.)*

## Install on Ubuntu 24.04 LTS

Ubuntu 24.04's default `apt` repos do not include an up-to-date `lazygit` package. Install the latest Linux release binary:

```bash
LAZYGIT_VERSION=$(curl -s "https://api.github.com/repos/jesseduffield/lazygit/releases/latest" | grep -Po '"tag_name": *"v\K[^"]*')
curl -Lo lazygit.tar.gz "https://github.com/jesseduffield/lazygit/releases/download/v${LAZYGIT_VERSION}/lazygit_${LAZYGIT_VERSION}_Linux_x86_64.tar.gz"
tar xf lazygit.tar.gz lazygit
sudo install lazygit -D -t /usr/local/bin/
rm lazygit.tar.gz
lazygit --version
```

## Essential Keybindings

Run `lazygit` inside any Git repository (`cd ~/eic-software-workshop && lazygit`):
- `Space` — Stage/unstage selected file (or press `Enter` on a file to stage individual lines/hunks)
- `c` — Commit staged changes
- `b` — Switch / create branch
- `P` / `p` — Push / Pull
- `?` — Show full keybinding help
- `q` — Quit
