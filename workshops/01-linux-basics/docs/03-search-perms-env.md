# Segment 3: Search, Permissions, Packages & Environment (14:55 – 15:25)

**Slides:** [../slides/03-search-perms-env.md](../slides/03-search-perms-env.md) (7 slides · ~4.2 min/slide including Mini-Drill #2)  
**Time Budget:** 8m talk · 10m live demo · 12m attendee hands-on

## Learning Goals

After this segment, attendees can:
1. Read files cleanly (`cat`, `head`, `tail`, `less`) and search files/logs using `find`, `grep`, and pipes (`|`).
2. Diagnose `Permission denied` errors with `ls -l`, fix scripts with `chmod +x`, and use `sudo apt` safely to install packages.
3. Stop runaway processes (`Ctrl+C`, `ps aux | grep`, `kill`).
4. Explain `$PATH`, `~/.bashrc`, and `source` — and why `pixi shell` / ROS 2 workspaces require per-terminal activation.

---

## Live-Demo Script

### Step 1: Reading files & searching logs

```bash
cd ~/walkie_ws
cat config/robot.yaml
tail -n 3 logs/nav.log
grep "ERROR" logs/nav.log
cat logs/nav.log | grep "WARN"
find ~/walkie_ws -name "*.yaml"
```

Expected output (`grep "ERROR"`):

```text
[2026-12-13 14:00:11] [ERROR] [camera_node]: Failed to open /dev/video2: Permission denied
[2026-12-13 14:00:19] [ERROR] [nav2_controller]: TF lookup timeout for frame base_link -> map
```

*(Also open `less logs/nav.log` briefly, press `/` + type `lidar` + `Enter`, then press `q` to quit.)*

### Step 2: Fixing `Permission denied`

```bash
cd ~/walkie_ws/scripts
./check_walkie.sh
ls -l check_walkie.sh
chmod +x check_walkie.sh
./check_walkie.sh
```

Expected output:

```text
bash: ./check_walkie.sh: Permission denied
-rw-r--r-- 1 <you> <you> 160 ... check_walkie.sh
[Walkie Check] Hostname: ...
[Walkie Check] Workspace: /home/<you>/walkie_ws
[Walkie Check] Status: READY FOR DAY 1!
```

### Step 3: Installing a package with `apt`

```bash
sudo apt update
sudo apt install -y tree
tree ~/walkie_ws
```

### Step 4: Stopping a runaway process (`Ctrl+C` and `kill`)

Run in foreground and press `Ctrl+C`, then demo background kill:

```bash
cd ~/walkie_ws
./scripts/stuck_sensor.sh &
ps aux | grep stuck_sensor
```

Take the PID from the second column and kill it:

```bash
kill <PID>
```

### Step 5: Environment variables & `source`

```bash
echo $PATH
tail -n 5 ~/.bashrc
```

Demonstrate exporting a temporary variable (`export WALKIE_ID=42; echo $WALKIE_ID`) and explain that `source ~/.bashrc` reloads `~/.bashrc` into the current shell (same mechanism behind `source install/setup.bash` and `pixi shell`).

---

## Attendee Hands-On: Mini-Drill #2 (8 min)

1. Search `~/walkie_ws/logs/nav.log` for `ERROR` using `grep`.
2. Find every `.yaml` file inside `~/walkie_ws` using `find ~/walkie_ws -name "*.yaml"` (verify `.secret_calibration.yaml` shows up).
3. Fix `~/walkie_ws/scripts/check_walkie.sh` with `chmod +x` and run `./check_walkie.sh`.
4. Run `~/walkie_ws/scripts/stuck_sensor.sh`, wait for two heartbeat lines, and stop it cleanly with `Ctrl+C`.

---

## Common Failure Modes & Fixes

| Symptom | Cause | Fix |
| :--- | :--- | :--- |
| `./check_walkie.sh: No such file or directory` | Forgot `./` or wrong folder (`pwd` is not `scripts/`) | `cd ~/walkie_ws/scripts` then `./check_walkie.sh`. |
| `E: Unable to locate package tree` | Skipped `sudo apt update` on a fresh WSL image | Run `sudo apt update` first, then `sudo apt install -y tree`. |
| `grep` hangs waiting for input | Forgot the filename (`grep "ERROR"` with no file reads stdin!) | Press `Ctrl+C` and pass the file: `grep "ERROR" logs/nav.log`. |
| `find` prints `Permission denied` noise | Searched `/` instead of `~/walkie_ws` | Scope `find` to `~/walkie_ws` or `.`. |
| Stuck inside `less` | Pressed `Ctrl+C` instead of `q` | Press `q` to exit `less`. |
| Created root-owned files with `sudo nano` or `sudo mkdir` | Ran `sudo` unnecessarily inside `~` | Fix ownership with `sudo chown -R $USER:$USER ~/walkie_ws`. |
