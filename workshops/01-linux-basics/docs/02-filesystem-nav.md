# Segment 2: Intro to Linux, Filesystem & Navigation (14:25 – 14:55)

**Slides:** [../slides/02-filesystem-nav.md](../slides/02-filesystem-nav.md) (11 slides · ~2.7 min/slide including Mini-Drill #1)  
**Time Budget:** 10m talk · 10m live demo · 10m attendee hands-on

## Learning Goals

After this segment, attendees can:
1. Explain the difference between the **Linux kernel**, a **distribution (distro)**, a **Desktop Environment (DE)** (same OS, different UI), and why the team uses **Ubuntu 24.04 LTS** for Walkie.
2. Read and construct **absolute** (`/home/...`) and **relative** (`./`, `..`, `~`) file paths.
3. Navigate directories (`pwd`, `ls -la`, `cd`), manage files safely (`mkdir -p`, `touch`, `cp`, `mv`, `rm`), and edit YAML configs with `nano`.

---

## Live-Demo Script

Run all commands inside your terminal at large font size so attendees can follow along.

### Step 1: Where am I and what's hidden?

```bash
pwd
ls -la ~/walkie_ws
cd ~/walkie_ws/config
ls -la
```

Expected output:

```text
/home/<you>
...
-rw-rw-r-- .secret_calibration.yaml
-rw-rw-r-- robot.yaml
```

Point out `.secret_calibration.yaml` — dotfiles are hidden without `-a` (just like `.bashrc` and `.gitignore`).

### Step 2: Relative jumps (`..` and `~`)

```bash
cd ..
pwd
cd ~/walkie_ws/src/walkie_bringup
pwd
cd ~/walkie_ws
```

Expected output:

```text
/home/<you>/walkie_ws
/home/<you>/walkie_ws/src/walkie_bringup
```

### Step 3: Create, copy, rename (and safe `rm` reminder)

```bash
mkdir -p ~/walkie_ws/notes
touch ~/walkie_ws/notes/day1.txt
cp ~/walkie_ws/config/robot.yaml ~/walkie_ws/config/robot.bak.yaml
mv ~/walkie_ws/notes/day1.txt ~/walkie_ws/notes/walkie_notes.txt
ls -la ~/walkie_ws/notes
```

Expected output:

```text
total 8
drwxrwxr-x 2 <you> <you> 4096 ... .
drwxrwxr-x 7 <you> <you> 4096 ... ..
-rw-rw-r-- 1 <you> <you>    0 ... walkie_notes.txt
```

### Step 4: Edit with `nano`

```bash
nano ~/walkie_ws/config/robot.yaml
```

Demo changing `robot_name: walkie_sim` → `robot_name: walkie`, then pressing `Ctrl+O`, `Enter`, `Ctrl+X`.

---

## Attendee Hands-On: Mini-Drill #1 (8 min)

Ask attendees to complete all 4 tasks inside `~/walkie_ws`:

1. Change directory into `~/walkie_ws` and create a `notes` folder.
2. Back up `config/robot.yaml` to `config/robot.bak.yaml`.
3. Edit `config/robot.yaml` in `nano` so `robot_name` is `walkie`, save (`Ctrl+O` → `Enter`), and exit (`Ctrl+X`).
4. Create `notes/day1.txt` with `touch` and verify it appears in `ls -la notes`.

**Quick verification check (for attendees / TAs):**

```bash
head -n 2 ~/walkie_ws/config/robot.yaml && ls ~/walkie_ws/notes
```

Expected output:

```text
robot_name: walkie
ros_distro: jazzy
day1.txt
```

---

## Common Failure Modes & Fixes

| Symptom | Cause | Fix |
| :--- | :--- | :--- |
| `cd: walkie_ws: No such file or directory` | Not in `~`, or ran `cd /walkie_ws` instead of `cd ~/walkie_ws` | Run `cd ~/walkie_ws` (remember `~` for home, not `/`). |
| `cp: cannot stat 'config/robot.yaml'` | Running command from inside `config/` instead of `~/walkie_ws` | Run `pwd` to see where you are; run `cd ~/walkie_ws` first. |
| Mouse clicks don't move cursor in `nano` | `nano` uses arrow keys by default | Use arrow keys (`↑ ↓ ← →`) to move the cursor. |
| Stuck inside `nano` | Forgot exit shortcut | Press `Ctrl+X`; if prompted `Save modified buffer?`, press `Y` (or `N`) then `Enter`. |
| Accidentally put spaces around folder name in `mkdir my folder` | Shell splits arguments on spaces | Creates two folders (`my` and `folder`). Use underscores (`my_folder`) for ROS packages/dirs. |
