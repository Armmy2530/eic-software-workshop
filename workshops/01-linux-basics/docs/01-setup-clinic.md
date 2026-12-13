# Segment 1: Setup Verify & Triage Clinic (14:10 – 14:25)

**Slides:** [../slides/01-setup.md](../slides/01-setup.md) (5 slides total including cover · ~3.0 min/slide including 10m hands-on clinic)  
**Time Budget:** 3m talk · 2m demo · 10m attendee hands-on clinic

## Learning Goals

After this segment, attendees can:
1. Open an **Ubuntu 24.04** terminal (via WSL2 on Windows or native terminal on Linux).
2. Use essential terminal shortcuts (`Tab`, `↑`/`↓`, `Ctrl+C`, `Ctrl+Shift+V`) without accidentally killing commands or typing `^V`.
3. Clone the workshop repository and initialize the `~/walkie_ws` practice workspace.

---

## Live-Demo Script

Show your terminal at large font size and run these exact steps on projector:

### Step 1: Verify Ubuntu 24.04

```bash
lsb_release -a
```

Expected output:

```text
Distributor ID: Ubuntu
Description:    Ubuntu 24.04.x LTS
Release:        24.04
Codename:       noble
```

### Step 2: Check `git` and clone the workshop repo

```bash
git --version
git clone https://github.com/Armmy2530/eic-software-workshop.git ~/eic-software-workshop
```

Expected output:

```text
git version 2.43.0
Cloning into '/home/<you>/eic-software-workshop'...
```

### Step 3: Initialize `~/walkie_ws`

```bash
bash ~/eic-software-workshop/workshops/01-linux-basics/sandbox/setup_walkie_ws.sh
```

Expected output:

```text
[ok] Created /home/<you>/walkie_ws
total 24
drwxrwxr-x  6 <you> <you> 4096 ... .
...
drwxrwxr-x  2 <you> <you> 4096 ... config
drwxrwxr-x  2 <you> <you> 4096 ... logs
-rw-rw-r--  1 <you> <you>  365 ... README.md
drwxrwxr-x  2 <you> <you> 4096 ... scripts
drwxrwxr-x  3 <you> <you> 4096 ... src
```

*(Note: `setup_walkie_ws.sh` will NOT overwrite an existing `~/walkie_ws` unless `--force` is passed.)*

---

## Attendee Hands-On Clinic (10 min)

1. Open **Windows Terminal → Ubuntu 24.04** (or native Linux terminal).
2. Run `lsb_release -a` and confirm `24.04`.
3. Paste the `git clone` command using **`Ctrl+Shift+V`** (or right-click), then run `setup_walkie_ws.sh`.
4. **If your laptop is still downloading/rebooting after 3 minutes:** pair with the person next to you so you don't miss Segment 2 while a TA helps finish your WSL install.

---

## Common Failure Modes & Fixes

| Symptom | Cause | Fix |
| :--- | :--- | :--- |
| `Ctrl+V` prints `^V` in terminal | Standard terminal uses `Ctrl+Shift+V` | Use `Ctrl+Shift+V` or right-click to paste. |
| `git: command not found` | Minimal distro without `git` | Run `sudo apt update && sudo apt install -y git`. |
| `wsl --install -d Ubuntu-24.04` stuck at `0.0%` | Store/CDN stall | Cancel and run `wsl --install --web-download -d Ubuntu-24.04` in Admin PowerShell. |
| BIOS / Virtualization error (`VT-x` / `SVM` disabled) | Hardware virtualization disabled in firmware | Reboot to BIOS, enable Intel VT-x / AMD SVM, or pair up for the session. |
| Typed password doesn't show stars (`***`) | Standard Linux security behavior | Type password blindly and press `Enter`. |
| Opens Ubuntu 22.04 instead of 24.04 | Older WSL distro set as default | Check `wsl -l -v`; open `wsl -d Ubuntu-24.04` specifically (note: 22.04 still works for Segments 1–4 bash drills if needed). |
