---
layout: section
---

# Segment 4: Multi-Terminal (`herdr`) & Connecting to Walkie

15:35–15:50 (15 min) · After Break #2

<!--
[Timing: 15:35–15:35:30]
ยินดีต้อนรับกลับจากเบรกครับ ช่วงนี้ 15 นาทีก่อนเล่น Treasure Hunt เราจะดู 2 เรื่องสำคัญสำหรับวันทำงานจริงกับ Walkie:
1. วิธีเปิดหลายหน้าต่างในจอเดียวด้วย herdr
2. วิธีเช็ก IP และต่อ SSH เข้าเครื่องหุ่นยนต์ Walkie
-->

---
layout: two-cols
---

# Why One Terminal Isn't Enough

Running Walkie means running **several nodes at once**:

- Pane 1: Robot bringup (`pixi run ...`)
- Pane 2: Navigation / teleop
- Pane 3: `logs` / `ros2 topic echo`

Plus: if SSH Wi-Fi drops, a normal terminal kills your robot nodes!

::right::

```mermaid
flowchart LR
  H["herdr Session (persists!)"] --> P1["Pane 1: Bringup"]
  H --> P2["Pane 2: Teleop / Nav"]
  H --> P3["Pane 3: Logs / Topic"]
```

<!--
[Timing: 15:35:30–15:37:30 (2m)]
เวลาพัฒนาหุ่น ROS 2 เราต้องรันหลายโปรแกรมพร้อมกันตลอด: หน้าต่างนึงเปิดกล้อง/หุ่น หน้าต่างนึงสั่งเดิน อีกหน้าต่างดู log
และถ้าเราต่อ SSH เข้าไปใน Walkie แล้ว Wi-Fi หลุด โปรแกรมที่รันใน terminal ปกติจะดับทันที!
ตัวจัดการ session อย่าง herdr จะช่วยให้เราแบ่งหน้าต่างในจอเดียว และยังรันค้างไว้ต่อให้หลุด SSH ครับ
-->

---
layout: two-cols
---

# Multi-Terminal with `herdr`

Install & launch a named persistent session:

```bash {1,2}
curl -fsSL https://herdr.dev/install.sh | sh
herdr --session walkie
```

- **Mouse friendly:** Click panes & drag split borders
- **`Ctrl+b ?`** — Show all shortcuts
- **`Ctrl+b c`** — New tab · **`Ctrl+b q`** — Detach (stays running!)

::right::

<div class="ml-4 mt-8">

Reattach anytime with:

```bash
herdr --session walkie
```

<div class="mt-4 p-3 rounded bg-slate-500/10 border border-slate-500/30 text-sm">
<b>Server cousin:</b> <code>tmux</code> comes pre-installed on most robots/servers and uses the same <code>Ctrl+b</code> prefix idea!
</div>

</div>

<!--
[Timing: 15:37:30–15:42:30 (5m demo + install/try)]
[LIVE DEMO]
วิธีลง herdr ใช้คำสั่งบรรทัดเดียว curl แล้วรัน herdr --session walkie ได้เลย
ข้อดีสำหรับมือใหม่คือคลิกเมาส์สลับ pane หรือลากขอบจอได้เลย ไม่ต้องจำคีย์ยากๆ
ถ้าอยากใช้คีย์ลัด ใช้ prefix Ctrl+b เหมือน tmux เลยครับ เช่น Ctrl+b ? ดูปุ่มทั้งหมด, Ctrl+b q คือถอดตัวออกมา (detach) โดยที่โปรแกรมข้างในยังรันอยู่ แล้วพิมพ์ herdr --session walkie กลับเข้าไปใหม่ได้!
-->

---
layout: two-cols
---

# Networking & SSH Mental Model

How your laptop talks to Walkie (`Ubuntu 24.04 + RTX 5090`):

```bash {1,2}
ip a
ssh walkie@<robot-ip>
```

- `ip a` — Inspect your IP address
- `ssh user@host` — Open a remote terminal on Walkie

::right::

```mermaid
flowchart TB
  L["Your Laptop (WSL2 / Ubuntu)"] -->|"ssh walkie@100.x.y.z"| N["Wi-Fi LAN / Tailscale"]
  N --> W["Walkie Onboard PC (Ubuntu 24.04 · RTX 5090)"]
```

<!--
[Timing: 15:42:30–15:45:30 (3m)]
เวลาจะสั่งงานหุ่น Walkie จริง เราไม่ได้ต่อจอต่อคีย์บอร์ดเข้ากับตัวหุ่นครับ เราใช้ SSH (Secure Shell) เปิด terminal จากโน้ตบุ๊กเข้าไปควบคุมเครื่องบนตัวหุ่นแทน
คำสั่งดู IP เครื่องเราคือ ip a ส่วนคำสั่งต่อเข้าหุ่นคือ ssh ชื่อผู้ใช้@ไอพีหุ่น ครับ
-->

---
layout: two-cols
---

# Quick Check & Finish-Line Preview

Run in your terminal (2 min):

```bash {1,2}
ip a
ssh -V
```

- Spot `lo` (`127.0.0.1`) vs your LAN/WSL IP (`eth0`)
- Confirm OpenSSH client is installed

::right::

<div class="ml-4 mt-4 p-4 rounded bg-emerald-500/10 border border-emerald-500/30">

### Instructor Sneak Peek (2 min)
Two `herdr` panes running **ROS 2 Jazzy (`pixi`)**:
- Pane 1: `demo_nodes_cpp talker`
- Pane 2: `demo_nodes_cpp listener`

*(You'll install `pixi` in the next workshop!)*

</div>

<!--
[Timing: 15:45:30–15:50 (5m: 2.5m check + 2.5m preview)]
[HANDS-ON + INSTRUCTOR DEMO]
ลองพิมพ์ ip a และ ssh -V บนเครื่องตัวเองเช็กว่าพร้อมใช้ SSH ไหม
ระหว่างนี้เดี๋ยวพี่เปิดให้ดูตัวอย่าง "เส้นชัย" ของ session ถัดไปครับ: เปิด herdr 2 หน้าต่าง แล้วเข้า pixi shell รัน ROS 2 talker กับ listener คุยกันให้ดูสั้นๆ ว่าทำไมทุกอย่างที่เราเรียนมาวันนี้ถึงสำคัญ!
-->
