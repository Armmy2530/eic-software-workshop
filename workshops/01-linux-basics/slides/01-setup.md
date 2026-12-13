---
layout: default
---

# Where Does Linux Live Today?

| Option | Today's Workshop | Real Walkie Sensors / Sim |
| :--- | :--- | :--- |
| **WSL2 (Ubuntu 24.04)** | ✅ Safe, fast on Windows | ⚠️ USB/camera & LAN DDS friction |
| **Dual-Boot Ubuntu 24.04** | ⚠️ Risky to partition in-room | ✅ Recommended daily driver |
| **Docker** | ❌ Hides Linux basics | ✅ CI / deployment |

<div class="mt-6 p-4 rounded-lg bg-teal-500/10 border border-teal-500/30">
Rule of thumb: <b>WSL2 today</b> to learn safely · <b>Dual-boot Ubuntu 24.04</b> when running sensors & Gazebo.
</div>

<!--
[Timing: 14:11–14:13 (2m)]
สำหรับคนใช้ Windows วันนี้เราใช้ WSL2 (Ubuntu 24.04) เพราะปลอดภัย ไม่ต้องแบ่ง partition กลางห้องให้เสี่ยงข้อมูลหาย
แต่พอเริ่มต่อกล้อง ต่อ LiDAR หรือรัน Gazebo กับ Walkie จริงๆ แนะนำให้ Dual-boot Ubuntu 24.04 นะครับ เพราะ WSL2 ต่อ USB กับ ROS 2 multicast ข้ามเครื่องจะวุ่นวายกว่า
ส่วน Docker เก็บไว้ใช้ตอน deploy/CI ยังไม่เหมาะกับ Day 1 ครับ
-->

---
layout: default
---

# Terminal Survival Shortcuts

Do **not** use Windows `Ctrl+V` / `Ctrl+C` habits in a Linux terminal!

<div class="grid grid-cols-12 gap-10 items-start mt-6">
<div class="col-span-7 space-y-2">

- `Tab` — Autocomplete paths & commands
- `↑` / `↓` — Previous command history
- `Ctrl+C` — **Stop / Cancel** running command
- `Ctrl+Shift+V` — **Paste** into terminal

</div>
<div class="col-span-5 p-4 rounded-lg bg-amber-500/10 border border-amber-500/30">

### Common Beginner Trap
Pressing `Ctrl+V` prints `^V` instead of pasting.

Pressing `Ctrl+C` kills your current process!

</div>
</div>

<!--
[Timing: 14:13–14:15 (2m)]
ก่อนเริ่มพิมพ์คำสั่ง จำ 4 ปุ่มนี้ให้แม่นครับ โดยเฉพาะคนใช้ Windows:
1. Tab ช่วยเติมชื่อไฟล์/โฟลเดอร์ให้ ไม่ต้องพิมพ์เองทั้งหมด
2. ลูกศรขึ้น-ลง เรียกคำสั่งเก่ากลับมาแก้ได้
3. Ctrl+C ใน terminal คือ "ยกเลิก/หยุดโปรแกรม" ไม่ใช่ Copy!
4. เวลา Paste ให้ใช้ Ctrl+Shift+V (หรือคลิกขวาใน Windows Terminal) ครับ
-->

---
layout: default
---

# Verify & Unpack `~/walkie_ws`

Run in **Ubuntu 24.04** terminal:

```bash {1,4,6}
lsb_release -a

cd ~
git clone https://github.com/Armmy2530/eic-software-workshop.git
cd ~/eic-software-workshop
bash workshops/01-linux-basics/sandbox/setup_walkie_ws.sh
```

Expected output:

```text
Release: 24.04 (noble)
[ok] Created /home/<you>/walkie_ws
```

<!--
[Timing: 14:15–14:20 (5m clinic)]
[LIVE DEMO + HANDS-ON]
เปิด Ubuntu 24.04 ใน Windows Terminal แล้วพิมพ์ lsb_release -a เช็กก่อนว่าเป็น 24.04 noble
จากนั้น clone repo จาก Session 1 ที่เพิ่งเรียนมา แล้วรัน setup_walkie_ws.sh เพื่อสร้าง ~/walkie_ws
หมายเหตุ: ถ้าน้องคนไหนยังไม่มี git ให้รัน sudo apt update && sudo apt install -y git ก่อน หรือใช้สาย USB/ไฟล์จาก TA ได้เลย
ใครติดตรงไหนยกมือเรียก TA ได้เลยครับ เรามีเวลา 10 นาทีสำหรับ clinic นี้
-->

---
layout: default
---

# Stuck? Clinic Quick Fixes

| Problem | Fix |
| :--- | :--- |
| `wsl --install` stuck at `0.0%` | `wsl --install --web-download -d Ubuntu-24.04` |
| Virtualization / BIOS error | Enable **VT-x / AMD-V** in BIOS, then reboot |
| Typing password shows nothing | Normal in Linux — type password and press `Enter` |
| Still stuck after 3 minutes? | **Pair up with a neighbor** while a TA helps! |

<!--
[Timing: 14:20–14:25 (5m clinic buffer)]
ขึ้นสไลด์นี้ค้างไว้ระหว่างเดินดูน้องๆ ในห้องครับ
- ถ้า WSL ค้าง 0.0% ใช้ flag --web-download
- ถ้าขึ้น virtualization error ให้เข้า BIOS เปิด VT-x / SVM (TA ช่วยดูให้)
- ถ้าพิมพ์ password แล้วไม่ขึ้นตัวอักษรหรือดอกจัน ไม่ต้องตกใจ Linux ซ่อนไว้เป็นปกติครับ
- ใครยังแก้ไม่จบใน 3 นาที ให้นั่งดูจอข้างๆ ก่อน เพื่อไม่ให้หลุดช่วงถัดไปครับ
-->
