---
layout: section
---

# Segment 3: Search, Permissions, Packages & Env

14:55–15:25 (30 min) · `~/walkie_ws`

<!--
[Timing: 14:55–14:55:30]
ช่วงที่ 3 นี้เป็นสกิลที่จะใช้จริงทั้งตอนแก้บั๊กหุ่นยนต์และตอนเล่น Treasure Hunt กับพี่เขมินทร์ครับ: การอ่านและค้นหาไฟล์/log, การแก้ permission, การลงโปรแกรม, การหยุดโปรแกรมที่ค้าง, และทำความเข้าใจ Environment Variables
-->

---
layout: default
---

# Reading Logs Without Flooding Your Screen

<div class="grid grid-cols-12 gap-10 items-start mt-4">
<div class="col-span-6 space-y-3">

```bash {1,2,3}
cat ~/walkie_ws/config/robot.yaml
tail -n 3 ~/walkie_ws/logs/nav.log
less ~/walkie_ws/logs/nav.log
```

- `cat` — Dump small files to terminal
- `head` / `tail` — First / last `N` lines
- `less` — Scroll large logs (`q` quit, `/` search)

</div>
<div class="col-span-6 space-y-2">

Expected `tail -n 3` output:

```text
[14:00:15] [WARN] [lidar_node]: Dropped 2 scan packets
[14:00:19] [ERROR] [nav2_controller]: TF lookup timeout
[14:00:22] [INFO] [walkie_bringup]: Recovery succeeded
```

</div>
</div>

<!--
[Timing: 14:55:30–14:58 (2.5m demo)]
[LIVE DEMO]
เวลาดูไฟล์สั้นๆ อย่าง robot.yaml ใช้ cat ได้เลยครับ แต่ถ้า log ยาวเป็นหมื่นบรรทัดอย่าใช้ cat เพราะจอจะเลื่อนหนีหมด
ให้ใช้ tail -n เพื่อดูท้ายไฟล์ หรือใช้ less เพื่อเปิดอ่านแบบเลื่อนขึ้นลงได้ (กด q เพื่อออก, กด / แล้วพิมพ์คำเพื่อค้นหา)
-->

---
layout: default
---

# Finding Needles: `find`, `grep`, & Pipes `|`

Search by **filename** or by **text inside files** (`|` sends left output to right command):

```bash {1,2}
find ~/walkie_ws -name "*.yaml"
grep "ERROR" ~/walkie_ws/logs/nav.log
cat ~/walkie_ws/logs/nav.log | grep "WARN"
```

Expected output (`find` and `grep "ERROR"`):

```text
/home/<you>/walkie_ws/config/.secret_calibration.yaml
/home/<you>/walkie_ws/config/robot.yaml
[2026-12-13 14:00:11] [ERROR] [camera_node]: Failed to open /dev/video2: Permission denied
[2026-12-13 14:00:19] [ERROR] [nav2_controller]: TF lookup timeout for frame base_link -> map
```

<!--
[Timing: 14:58–15:03 (5m demo)]
[LIVE DEMO]
2 คำสั่งนี้คืออาวุธลับสำหรับทั้ง ROS และ Treasure Hunt:
- find หา "ชื่อไฟล์" (เจอแม้กระทั่งไฟล์ซ่อนที่ขึ้นต้นด้วยจุด!)
- grep หา "ข้อความข้างในไฟล์" เช่น หาคำว่า ERROR ใน nav.log
- ส่วนเครื่องหมาย | (pipe) คือเอาผลลัพธ์จากคำสั่งซ้ายส่งต่อให้คำสั่งขวาช่วยกรองครับ
-->

---
layout: default
---

# Permissions & `sudo`

Why does `./check_walkie.sh` fail?

<div class="grid grid-cols-12 gap-10 items-start mt-4">
<div class="col-span-6 space-y-3">

```bash {2,4}
cd ~/walkie_ws/scripts
./check_walkie.sh
ls -l check_walkie.sh
chmod +x check_walkie.sh
./check_walkie.sh
```

- `r` read · `w` write · `x` **execute**
- `chmod +x` makes a script runnable

</div>
<div class="col-span-6 space-y-2">

Expected output:

```text
bash: ./check_walkie.sh: Permission denied
-rw-r--r-- 1 you you 160 check_walkie.sh
```

After `chmod +x`:

```text
-rwxr-xr-x 1 you you 160 check_walkie.sh
[Walkie Check] Status: READY FOR DAY 1!
```

</div>
</div>

<!--
[Timing: 15:03–15:07 (4m demo)]
[LIVE DEMO]
เวลาเขียนสคริปต์ Python หรือ bash ใน ROS แล้วรันไม่ขึ้น มักจะเจอคำว่า Permission denied ครับ
ดูด้วย ls -l จะเห็นว่าช่อง x (execute) หายไป (เป็น -rw-r--r--)
แก้ด้วย chmod +x ชื่อไฟล์ แล้วค่อยรัน ./check_walkie.sh อีกรอบก็จะผ่านทันที
ส่วน sudo คือการยืมสิทธิ์ admin ชั่วคราว ใช้เฉพาะตอนลงโปรแกรมหรือแก้ไฟล์ระบบ ห้ามเอา sudo ไปรันมั่วๆ ใน ~/walkie_ws นะครับ เดี๋ยวไฟล์เป็นของ root แล้วแก้เองไม่ได้
-->

---
layout: default
---

# Installing Packages with `apt`

Always run `update` before `install` so Ubuntu knows the latest package index:

```bash {1,2}
sudo apt update
sudo apt install -y tree
```

```text
walkie_ws
├── config
├── logs
├── scripts
└── src
```

<div class="mt-4 text-sm opacity-80">
(Tip: <code>sudo</code> only when installing system tools — never inside <code>~/walkie_ws</code>.)
</div>

<!--
[Timing: 15:07–15:10 (3m demo)]
[LIVE DEMO]
บน Ubuntu เราลงโปรแกรมด้วย apt ครับ ขั้นตอนมาตรฐานคือ sudo apt update (อัปเดตรายชื่อแพ็กเกจ) แล้วตามด้วย sudo apt install <ชื่อโปรแกรม>
ลองลง tree ดูครับ มันจะวาดโครงสร้างโฟลเดอร์สวยๆ ออกมาให้ดูได้เลย
-->

---
layout: default
---

# Process Control: `Ctrl+C`, `ps`, `kill`

<div class="grid grid-cols-12 gap-10 items-start mt-4">
<div class="col-span-6 space-y-3">

```bash {1,3,4}
./scripts/stuck_sensor.sh
# (or run in background with &)
ps aux | grep stuck_sensor
kill <PID>
```

- `Ctrl+C` — Stop foreground program
- `ps aux | grep <name>` — Find PID
- `kill <PID>` — Stop process (`kill -9` last resort)

</div>
<div class="col-span-6 space-y-3">

Expected `ps aux | grep` output:

```text
you   4812  0.0  0.0 ... bash ./scripts/stuck_sensor.sh
```

Then `kill 4812` stops PID `4812`.

</div>
</div>

<!--
[Timing: 15:10–15:13 (3m demo)]
[LIVE DEMO]
เวลา node ใน ROS ค้างหรือสคริปต์รันไม่หยุด:
- ถ้ามันรันอยู่หน้าจอเรา กด Ctrl+C เพื่อหยุดได้เลย
- ถ้ามันค้างอยู่เบื้องหลังหรืออีกหน้าต่าง ให้ใช้ ps aux | grep ชื่อโปรแกรม เพื่อหาเลข PID (Process ID) แล้วสั่ง kill <PID> ครับ
-->

---
layout: default
---

# Environment, `$PATH`, `~/.bashrc`, `source`

Why does `ros2` say `command not found` until activated?

<div class="grid grid-cols-12 gap-10 items-start mt-4">
<div class="col-span-7 space-y-3">

```bash {1,2,3}
echo $PATH
tail -n 5 ~/.bashrc
source ~/.bashrc
```

- **Environment variables** tell your shell where tools live
- `~/.bashrc` runs whenever a new `bash` terminal opens
- `source` loads settings into your **current** terminal

</div>
<div class="col-span-5 p-4 rounded-lg bg-sky-500/10 border border-sky-500/30">

### Why this matters for Walkie
Later, `pixi shell` and `source install/setup.bash` update your terminal's `PATH` so `ros2` commands work.

Forgot to activate? Every new terminal needs it!

</div>
</div>

<!--
[Timing: 15:13–15:17 (4m talk + quick demo)]
สไลด์นี้สำคัญมากสำหรับ session หน้าครับ!
เวลาเปิด terminal ขึ้นมา Linux จะเช็กตัวแปร $PATH ว่าโปรแกรมอยู่ที่ไหนบ้าง และจะอ่านไฟล์ ~/.bashrc อัตโนมัติทุกครั้งที่เปิด bash ใหม่
ถ้าเราแก้ ~/.bashrc หรือสร้าง ROS workspace ใหม่แล้วไม่สั่ง source มันจะยังไม่รู้จักคำสั่งในหน้าต่างปัจจุบัน
นั่นคือเหตุผลว่าทำไมเวลาใช้ ROS 2 หรือ pixi เราต้องรัน pixi shell หรือ source install/setup.bash ในแต่ละ terminal ครับ
-->

---
layout: default
---

# Mini-Drill #2: Debug Walkie (`~/walkie_ws`) (8 min)

Complete these 4 tasks in `~/walkie_ws`:

```bash
cd ~/walkie_ws
```

1. **Search:** Find all lines with `ERROR` in `logs/nav.log` using `grep`
2. **Hidden hunt:** Find all `.yaml` files inside `~/walkie_ws` using `find`
3. **Fix & Run:** Make `scripts/check_walkie.sh` executable with `chmod +x` and run it
4. **Stop process:** Run `./scripts/stuck_sensor.sh`, let it print twice, then stop it with `Ctrl+C`

<!--
[Timing: 15:17–15:25 (8m hands-on)]
[HANDS-ON]
มาลองทำ Mini-Drill #2 กัน 8 นาที ก่อนพักเบรกครับ!
1. ใช้ grep หาบรรทัดที่มี ERROR ใน logs/nav.log
2. ใช้ find หาไฟล์ .yaml ทั้งหมดใน ~/walkie_ws (ต้องเจอไฟล์ที่ซ่อนอยู่ด้วยนะ!)
3. แก้ permission ให้ scripts/check_walkie.sh ด้วย chmod +x แล้วรันให้ขึ้น READY FOR DAY 1
4. ลองรัน ./scripts/stuck_sensor.sh ให้มันพิมพ์ 2 รอบแล้วหยุดด้วย Ctrl+C
ทำเสร็จแล้วได้พักเบรก 10 นาทีเลยครับ!
-->
