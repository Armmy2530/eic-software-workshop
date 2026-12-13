---
layout: section
---

# Segment 6: Linux Tools Tour

16:20–16:35 (15 min) · "This exists, here's why you'll want it"

<!--
[Timing: 16:20–16:21 (1m)]
ยินดีกับผู้ชนะ Treasure Hunt ด้วยครับ!
ช่วงสุดท้าย 15 นาทีนี้จะเป็น Tools Tour — ไม่ต้องจำวิธีใช้ทั้งหมดวันนี้นะครับ แค่ดูให้รู้ว่า "มีเครื่องมือพวกนี้อยู่บนโลก" เวลาเจอปัญหาบน Walkie จะได้หยิบมาใช้ถูกตัว
-->

---
layout: two-cols
---

# GPU Monitoring: `nvidia-smi` & `nvtop`

Walkie runs vision & AI models on an **NVIDIA RTX 5090**:

```bash {1,2}
nvidia-smi
nvtop
```

- `nvidia-smi` — Quick snapshot: VRAM used, temp, GPU %
- `nvtop` — Live terminal graph of GPU + processes

::right::

<div class="ml-4 mt-8 p-4 rounded bg-emerald-500/10 border border-emerald-500/30">

### When to reach for it
"Why is my perception node crashing with **CUDA out of memory**?"

Run `nvtop` or `nvidia-smi` to see which leftover node is hogging VRAM!

</div>

<!--
[Timing: 16:21–16:24 (3m demo)]
[LIVE DEMO]
บนเครื่องจริงของ Walkie มีการ์ดจอ RTX 5090 เวลารันโมเดล vision/AI แล้วโปรแกรมค้างหรือขึ้น CUDA out of memory:
- พิมพ์ nvidia-smi เพื่อดู snapshot ว่า VRAM เต็มหรือยัง และ process ไหนกินอยู่
- หรือเปิด nvtop (ลงผ่าน sudo apt install nvtop) เพื่อดูกราฟแบบ real-time สวยๆ ได้เลยครับ
-->

---
layout: two-cols
---

# System Monitoring: `btop`

Visual `top`/`htop` replacement (`sudo apt install btop`):

```bash
btop
```

- CPU cores, RAM, disk, and network in one terminal view
- Press `/` to filter a runaway ROS node and `k` to kill it

::right::

<div class="ml-4 mt-8 p-4 rounded bg-sky-500/10 border border-sky-500/30">

### When to reach for it
When Walkie's laptop or onboard PC suddenly freezes or lags — spot CPU/RAM spikes in 2 seconds.

</div>

<!--
[Timing: 16:24–16:26 (2m demo)]
[LIVE DEMO]
[CUT-FIRST IF RUNNING OVER]
ถ้าอยากดู CPU, RAM, Network แบบครบจบในหน้าเดียว btop คือตัวที่อ่านง่ายที่สุดครับ (ลงด้วย sudo apt install btop)
กด / เพื่อกรองหาชื่อ node ที่กิน CPU 100% แล้วกด k เพื่อสั่ง kill จากหน้านี้ได้เลย
-->

---
layout: two-cols
---

# Terminal Git UI: `lazygit`

Remember Session 1's Git commands? `lazygit` makes them visual:

```bash
cd ~/eic-software-workshop
lazygit
```

- Stage single lines/files with `Space`
- Commit (`c`), inspect diffs, switch branches (`b`), push (`P`)

::right::

<div class="ml-4 mt-8 p-4 rounded bg-violet-500/10 border border-violet-500/30">

### When to reach for it
Over SSH on Walkie (no VS Code GUI!), `lazygit` lets you review diffs cleanly before committing fixes.

</div>

<!--
[Timing: 16:26–16:29 (3m demo)]
[LIVE DEMO]
เชื่อมกลับไปหา Session 1 เรื่อง Git ครับ — เวลาเรา SSH เข้าไปแก้โค้ดบนตัวหุ่นแล้วไม่มี VS Code ให้กดปุ่ม lazygit คือพระเอกเลย
ดู diff ทีละไฟล์ กด Space เพื่อ stage กด c เพื่อ commit และดูกราฟ branch ใน terminal ได้ทันทีครับ
-->

---
layout: two-cols
---

# Remote Robot Access: `tailscale`

Reach Walkie securely over campus Wi-Fi, hotspot, or home internet:

```bash {1,2}
tailscale status
ssh walkie@walkie-robot
```

- Mesh VPN (WireGuard) — **no router port-forwarding**
- Gives Walkie a stable `100.x` IP & MagicDNS name

::right::

<div class="ml-4 mt-8 p-4 rounded bg-amber-500/10 border border-amber-500/30">

### Team Tip
Free Personal Tailnets cap at **6 users** — use **Tailscale Node Sharing** or team ACLs when sharing robot access.

</div>

<!--
[Timing: 16:29–16:31 (2m demo/walkthrough)]
[LIVE DEMO]
เวลาอยู่คนละวง Wi-Fi หรือต่อ hotspot ทดสอบหุ่นแล้ว SSH เข้า Walkie ไม่เจอ IP — เราใช้ Tailscale ครับ
มันสร้างเครือข่ายส่วนตัวให้โน้ตบุ๊กเราคุยกับ Walkie ได้ตรงๆ ด้วยชื่อเครื่องหรือ IP 100.x โดยไม่ต้องตั้งค่า router
หมายเหตุสำหรับรุ่นพี่ที่ดูแล: Tailscale แผน Free จำกัด 6 user ต่อ 1 Tailnet ให้ใช้ฟีเจอร์ Node Sharing เวลาแชร์เครื่องให้น้องครับ
-->

---
layout: two-cols
---

# Honorable Mentions & Level-Up Handout

**Worth knowing:**
- `nala` — Cleaner, parallel UI for `apt` (`sudo nala install ...`)
- `zsh` — Great prompt/autocomplete *(careful: ROS `setup.bash` needs `setup.zsh`!)*

::right::

<div class="ml-4">

**In your Cheat Sheet handout (for later):**
- `vim` / `helix` (`hx`) — Modal editors when you outgrow `nano`
- `tmux` — Pre-installed multiplexer on servers without `herdr`

</div>

<!--
[Timing: 16:31–16:33 (2m)]
อีก 2 ตัวที่อยากฝากชื่อไว้:
- nala เป็นหน้ากากสวยๆ ของ apt (ลงด้วย sudo apt install nala)
- zsh เป็น shell ที่แต่ง prompt สวยและ autocomplete เก่ง แต่ระวัง: ถ้าเปลี่ยนจาก bash เป็น zsh ต้อง source ไฟล์ .zsh แทน .bash นะครับ
ส่วน vim, helix และ tmux พี่ใส่คู่มือเริ่มต้นไว้ให้ใน handout ชีทสรุป เอาไปลองเล่นต่อเองทีหลังได้ครับ
-->

---
layout: two-cols
---

# Day-1 Command Cheat Sheet & Next Steps

<div class="text-xs leading-tight">

| Task | Commands |
| :--- | :--- |
| Where / List | `pwd` · `ls -la` · `cd` |
| Files & Edit | `mkdir -p` · `cp` · `mv` · `nano` |
| Search & Pipe | `find` · `grep` · `less` · `\|` |
| Perms & Apt | `chmod +x` · `sudo apt update/install` |
| Jobs & Env | `Ctrl+C` · `ps` · `kill` · `source` |
| Panes & SSH | `herdr` · `ip a` · `ssh` |

</div>

::right::

<div class="ml-4 mt-6 p-4 rounded bg-teal-500/10 border border-teal-500/30">

### Next Steps After Today
1. Read `handout/cheatsheet.md`
2. Consider **Dual-Boot Ubuntu 24.04** before sensor/Gazebo labs
3. Next workshop: **`pixi` + RoboStack (ROS 2 Jazzy)**!

</div>

<!--
[Timing: 16:33–16:35 (2m wrap-up)]
สรุปคำสั่งทั้งหมดของวันนี้ในตารางนี้ครับ มีฉบับเต็มพร้อมคำอธิบายและคู่มือเครื่องมือทั้งหมดอยู่ใน handout/cheatsheet.md
หลังจบวันนี้ใครอยากเตรียมเครื่องสำหรับ sensor และ Gazebo แนะนำดูคู่มือ Dual-boot Ubuntu 24.04 ได้เลย แล้วเจอกันใน Workshop ถัดไปเรื่อง pixi + ROS 2 Jazzy ครับ!
-->
