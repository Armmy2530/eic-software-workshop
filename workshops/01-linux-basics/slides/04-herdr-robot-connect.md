---
layout: section
---

# Segment 4: Multi-Terminal (`herdr`) & Connecting to Walkie

15:35–15:50 (15 min) · After Break #2

<!--
[Timing: 15:35–15:35:30]
ยินดีต้อนรับกลับจากเบรกครับ ช่วงนี้ 15 นาทีก่อนเล่น Treasure Hunt เราจะดู 2 เรื่องสำคัญสำหรับวันทำงานจริงกับ Walkie:
1. วิธีเปิดหลายหน้าต่างในจอเดียวด้วย herdr (และ terminator)
2. วิธีเช็ก IP และต่อ SSH เข้าเครื่องหุ่นยนต์ Walkie
-->

---
layout: default
---

# Why One Terminal Isn't Enough

Running Walkie means running **several nodes at once**:

<div class="grid grid-cols-12 gap-10 items-center mt-4">
<div class="col-span-6 space-y-3">

- Pane 1: Robot bringup (`pixi run ...`)
- Pane 2: Navigation / teleop
- Pane 3: `logs` / `ros2 topic echo`

Plus: if SSH Wi-Fi drops, a normal terminal kills your robot nodes!

</div>
<div class="col-span-6 flex justify-center">

```mermaid
flowchart LR
  H["herdr Session (persists!)"] --> P1["Pane 1: Bringup"]
  H --> P2["Pane 2: Teleop / Nav"]
  H --> P3["Pane 3: Logs / Topic"]
```

</div>
</div>

<!--
[Timing: 15:35:30–15:37:30 (2m)]
เวลาพัฒนาหุ่น ROS 2 เราต้องรันหลายโปรแกรมพร้อมกันตลอด: หน้าต่างนึงเปิดกล้อง/หุ่น หน้าต่างนึงสั่งเดิน อีกหน้าต่างดู log
และถ้าเราต่อ SSH เข้าไปใน Walkie แล้ว Wi-Fi หลุด โปรแกรมที่รันใน terminal ปกติจะดับทันที!
ตัวจัดการ session อย่าง herdr จะช่วยให้เราแบ่งหน้าต่างในจอเดียว และยังรันค้างไว้ต่อให้หลุด SSH ครับ
-->

---
layout: default
---

# Multi-Terminal with `herdr`

<div class="grid grid-cols-12 gap-8 items-center mt-4">
<div class="col-span-5 space-y-3">

```bash {1,2}
curl -fsSL https://herdr.dev/install.sh | sh
herdr --session walkie
```

- **Mouse friendly:** Click panes & drag split borders
- **`Ctrl+b ?`** help · **`Ctrl+b c`** new tab
- **`Ctrl+b q`** detach (stays running!)
- Reattach: `herdr --session walkie`

<div class="p-2.5 rounded bg-slate-500/10 border border-slate-500/30 text-xs">
<b>Server cousin:</b> <code>tmux</code> is pre-installed on most robots (same <code>Ctrl+b</code> prefix).
</div>

</div>
<div class="col-span-7">
  <img src="/images/herdr.png" class="w-full rounded-lg shadow-md border border-slate-500/30" alt="herdr multi-pane terminal session" />
</div>
</div>

<!--
[Timing: 15:37:30–15:41 (3.5m demo)]
[LIVE DEMO]
วิธีลง herdr ใช้คำสั่งบรรทัดเดียว curl แล้วรัน herdr --session walkie ได้เลย
หน้าตาจริงจะเป็นแบบนี้ครับ: มีหลาย pane และแท็บซ้ายมือ คลิกเมาส์สลับหรือลากขอบจอได้เลย
ถ้าอยากใช้คีย์ลัด ใช้ prefix Ctrl+b เหมือน tmux เลย เช่น Ctrl+b ? ดูปุ่มทั้งหมด, Ctrl+b q คือถอดตัวออกมา (detach) โดยที่โปรแกรมข้างในยังรันอยู่ แล้วพิมพ์ herdr --session walkie กลับเข้าไปใหม่ได้!
-->

---
layout: default
---

# Easier GUI Splitters: `terminator`

<div class="grid grid-cols-12 gap-8 items-center mt-4">
<div class="col-span-5 space-y-3">

Don't need SSH persistence yet? Use a **GUI terminal splitter**:

```bash
sudo apt install -y terminator
```

- `Ctrl+Shift+E` — Split right
- `Ctrl+Shift+O` — Split down
- **Windows Terminal (WSL2):** Split anytime with `Alt+Shift+D`!

</div>
<div class="col-span-7">
  <img src="/images/terminator.png" class="w-full rounded-lg shadow-md border border-slate-500/30" alt="Terminator GUI terminal splitter" />
</div>
</div>

<!--
[Timing: 15:41–15:43 (2m)]
สำหรับคนใช้ Ubuntu จริง (หรือ Dual-boot ทีหลัง) แล้วแค่อยากแบ่งหลายจอในเครื่องตัวเองแบบไม่ต้องจำ prefix Ctrl+b พี่แนะนำ terminator ครับ ลงง่ายๆ ด้วย sudo apt install terminator
กด Ctrl+Shift+E แบ่งขวา, Ctrl+Shift+O แบ่งล่าง ส่วนใครอยู่บน Windows Terminal อยู่แล้ว กด Alt+Shift+D แบ่งจอได้เลย
ต่างกันตรงที่ terminator ใช้สบายบนหน้าจอตัวเอง แต่ถ้าต่อ SSH เข้าหุ่น herdr/tmux จะไม่หลุดเวลา Wi-Fi ดับครับ
-->

---
layout: default
---

# Networking & SSH Mental Model

How your laptop talks to Walkie (`Ubuntu 24.04 + RTX 5090`):

<div class="grid grid-cols-12 gap-8 items-center mt-4">
<div class="col-span-6">

```bash {1,2}
ip a
ssh walkie@<robot-ip>
```

</div>
<div class="col-span-6 space-y-1">

- `ip a` — Inspect your IP address
- `ssh user@host` — Remote terminal on Walkie

</div>
</div>

<div class="mt-6 flex justify-center">

```mermaid
flowchart LR
  L["Your Laptop (WSL2 / Ubuntu)"] -->|"ssh walkie@100.x.y.z"| N["Wi-Fi LAN / Tailscale"]
  N --> W["Walkie PC (Ubuntu 24.04 · RTX 5090)"]
```

</div>

<!--
[Timing: 15:43–15:45:30 (2.5m)]
เวลาจะสั่งงานหุ่น Walkie จริง เราไม่ได้ต่อจอต่อคีย์บอร์ดเข้ากับตัวหุ่นครับ เราใช้ SSH (Secure Shell) เปิด terminal จากโน้ตบุ๊กเข้าไปควบคุมเครื่องบนตัวหุ่นแทน
คำสั่งดู IP เครื่องเราคือ ip a ส่วนคำสั่งต่อเข้าหุ่นคือ ssh ชื่อผู้ใช้@ไอพีหุ่น ครับ
-->

---
layout: default
---

# Quick Check & Finish-Line Preview

<div class="grid grid-cols-12 gap-10 items-start mt-4">
<div class="col-span-6 space-y-3">

Run in your terminal (2 min):

```bash {1,2}
ip a
ssh -V
```

- Spot `lo` (`127.0.0.1`) vs your LAN/WSL IP (`eth0`)
- Confirm OpenSSH client is installed

</div>
<div class="col-span-6 p-5 rounded-lg bg-emerald-500/10 border border-emerald-500/30">

### Instructor Sneak Peek (2 min)
Two `herdr` panes running **ROS 2 Jazzy (`pixi`)**:
- Pane 1: `demo_nodes_cpp talker`
- Pane 2: `demo_nodes_cpp listener`

*(You'll install `pixi` in the next workshop!)*

</div>
</div>

<!--
[Timing: 15:45:30–15:50 (4.5m: 2.5m check + 2m preview)]
[HANDS-ON + INSTRUCTOR DEMO]
ลองพิมพ์ ip a และ ssh -V บนเครื่องตัวเองเช็กว่าพร้อมใช้ SSH ไหม
ระหว่างนี้เดี๋ยวพี่เปิดให้ดูตัวอย่าง "เส้นชัย" ของ session ถัดไปครับ: เปิด herdr 2 หน้าต่าง แล้วเข้า pixi shell รัน ROS 2 talker กับ listener คุยกันให้ดูสั้นๆ ว่าทำไมทุกอย่างที่เราเรียนมาวันนี้ถึงสำคัญ!
-->
