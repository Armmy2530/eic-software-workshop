---
layout: section
---

# Segment 6: Linux Tools Tour

16:20–16:35 (15 min) · "This exists, here's why you'll want it"

<!--
[Timing: 16:20–16:21 (1m)]
ยินดีกับผู้ชนะ Treasure Hunt ด้วยครับ!
ช่วงสุดท้าย 15 นาทีนี้จะเป็น Tools Tour — ไม่ต้องจำวิธีใช้ทั้งหมดวันนี้นะครับ แค่ดูหน้าตาและรู้ว่า "มีเครื่องมือพวกนี้อยู่บนโลก" เวลาเจอปัญหาบน Walkie จะได้หยิบมาใช้ถูกตัว
-->

---
layout: default
---

# GPU Snapshot: `nvidia-smi`

<div class="grid grid-cols-12 gap-8 items-center mt-4">
<div class="col-span-5 space-y-3">

Walkie runs vision & AI models on an **NVIDIA RTX 5090**:

```bash
nvidia-smi
```

- Quick snapshot of VRAM used, temperature, and GPU %
- First check when a vision node crashes with **CUDA OOM**

</div>
<div class="col-span-7">
  <img src="/images/nvidia-smi.png" class="w-full rounded-lg shadow-md" alt="nvidia-smi terminal output" />
</div>
</div>

<!--
[Timing: 16:21–16:22:30 (1.5m demo)]
[LIVE DEMO]
บนเครื่องจริงของ Walkie มีการ์ดจอ RTX 5090 เวลารันโมเดล vision/AI แล้วโปรแกรมค้างหรือขึ้น CUDA out of memory:
พิมพ์ nvidia-smi เพื่อดู snapshot ได้เลยว่า VRAM เต็มหรือยัง และ process ไหนกินอยู่ครับ
-->

---
layout: default
---

# Live GPU Graph: `nvtop`

<div class="grid grid-cols-12 gap-8 items-center mt-4">
<div class="col-span-5 space-y-3">

Live terminal graph of GPU load & processes:

```bash
sudo apt install -y nvtop
nvtop
```

- Watch VRAM & compute spike in real time
- Press `F9` to kill a stuck GPU job, `q` to quit

</div>
<div class="col-span-7">
  <img src="/images/nvtop.png" class="w-full rounded-lg shadow-md border border-slate-500/30" alt="nvtop live GPU monitor" />
</div>
</div>

<!--
[Timing: 16:22:30–16:24 (1.5m demo)]
[LIVE DEMO]
ถ้าอยากเห็นกราฟแบบ real-time เวลาเปิดโหนด AI หลายตัวพร้อมกัน ใช้ nvtop ครับ (ลงผ่าน sudo apt install nvtop)
ดูง่ายมาก กด q เพื่อออก หรือ F9 เพื่อสั่งหยุดโปรเซสที่ค้างบน GPU ครับ
-->

---
layout: default
---

# System Monitoring: `btop`

<div class="grid grid-cols-12 gap-8 items-center mt-4">
<div class="col-span-5 space-y-3">

Visual `top`/`htop` replacement:

```bash
sudo apt install -y btop
btop
```

- CPU cores, RAM, disk, and network in one view
- Press `/` to filter a runaway ROS node and `k` to kill it

</div>
<div class="col-span-7">
  <img src="/images/btop.png" class="w-full rounded-lg shadow-md border border-slate-500/30" alt="btop system resource monitor" />
</div>
</div>

<!--
[Timing: 16:24–16:26 (2m demo)]
[LIVE DEMO]
[CUT-FIRST IF RUNNING OVER]
ถ้าอยากดู CPU, RAM, Network แบบครบจบในหน้าเดียว btop คือตัวที่อ่านง่ายที่สุดครับ (ลงด้วย sudo apt install btop)
กด / เพื่อกรองหาชื่อ node ที่กิน CPU 100% แล้วกด k เพื่อสั่ง kill จากหน้านี้ได้เลย
-->

---
layout: default
---

# Terminal Git UI: `lazygit`

<div class="grid grid-cols-12 gap-8 items-center mt-4">
<div class="col-span-5 space-y-3">

Visual Git over SSH (no VS Code GUI needed!):

```bash
cd ~/eic-software-workshop
lazygit
```

- Stage files or lines with `Space`
- Commit (`c`), inspect diffs, switch branches (`b`), push (`P`)

</div>
<div class="col-span-7">
  <img src="/images/lazygit.png" class="w-full rounded-lg shadow-md" alt="lazygit terminal Git UI" />
</div>
</div>

<!--
[Timing: 16:26–16:29 (3m demo)]
[LIVE DEMO]
เชื่อมกลับไปหา Session 1 เรื่อง Git ครับ — เวลาเรา SSH เข้าไปแก้โค้ดบนตัวหุ่นแล้วไม่มี VS Code ให้กดปุ่ม lazygit คือพระเอกเลย
ดู diff ทีละไฟล์ กด Space เพื่อ stage กด c เพื่อ commit และดูกราฟ branch ใน terminal ได้ทันทีครับ
-->

---
layout: default
---

# Remote Robot Access: `tailscale`

<div class="grid grid-cols-12 gap-8 items-center mt-4">
<div class="col-span-5 space-y-3">

Reach Walkie securely over any Wi-Fi or hotspot:

```bash {1,2}
tailscale status
ssh walkie@walkie-robot
```

- Mesh VPN (WireGuard) — **no router port-forwarding**
- Free plan caps at **6 users** → use **Node Sharing**

</div>
<div class="col-span-7">
  <img src="/images/tailscale.png" class="w-full rounded-lg shadow-md" alt="tailscale status output" />
</div>
</div>

<!--
[Timing: 16:29–16:31 (2m demo/walkthrough)]
[LIVE DEMO]
เวลาอยู่คนละวง Wi-Fi หรือต่อ hotspot ทดสอบหุ่นแล้ว SSH เข้า Walkie ไม่เจอ IP — เราใช้ Tailscale ครับ
มันสร้างเครือข่ายส่วนตัวให้โน้ตบุ๊กเราคุยกับ Walkie ได้ตรงๆ ด้วยชื่อเครื่องหรือ IP 100.x โดยไม่ต้องตั้งค่า router
หมายเหตุสำหรับรุ่นพี่ที่ดูแล: Tailscale แผน Free จำกัด 6 user ต่อ 1 Tailnet ให้ใช้ฟีเจอร์ Node Sharing เวลาแชร์เครื่องให้น้องครับ
-->

---
layout: default
---

# Honorable Mentions & Level-Up Handout

<div class="grid grid-cols-12 gap-8 items-center mt-4">
<div class="col-span-5 space-y-4">

**Worth knowing:**
- `nala` — Cleaner, parallel UI for `apt` (`sudo nala install ...`)
- `zsh` — Great autocomplete *(ROS needs `setup.zsh`, not `.bash`!)*

**In your handout (for later):**
- `vim` / `helix` (`hx`), `tmux`, `terminator`

</div>
<div class="col-span-7">
  <img src="/images/nala.png" class="w-full rounded-lg shadow-md" alt="nala show btop output" />
</div>
</div>

<!--
[Timing: 16:31–16:33 (2m)]
อีก 2 ตัวที่อยากฝากชื่อไว้:
- nala เป็นหน้ากากสวยๆ ของ apt ดูตารางและสีอ่านง่ายกว่า apt เดิม (ลงด้วย sudo apt install nala)
- zsh เป็น shell ที่แต่ง prompt สวยและ autocomplete เก่ง แต่ระวัง: ถ้าเปลี่ยนจาก bash เป็น zsh ต้อง source ไฟล์ .zsh แทน .bash นะครับ
ส่วน vim, helix, tmux และ terminator พี่ใส่คู่มือเริ่มต้นไว้ให้ใน handout ชีทสรุป เอาไปลองเล่นต่อเองทีหลังได้ครับ
-->

---
layout: default
---

# Day-1 Command Cheat Sheet & Next Steps

<div class="grid grid-cols-12 gap-8 items-start mt-4">
<div class="col-span-7 text-xs leading-tight">

| Task | Commands |
| :--- | :--- |
| Where / List | `pwd` · `ls -la` · `cd` |
| Files & Edit | `mkdir -p` · `cp` · `mv` · `nano` |
| Search & Pipe | `find` · `grep` · `less` · `\|` |
| Perms & Apt | `chmod +x` · `sudo apt update/install` |
| Jobs & Env | `Ctrl+C` · `ps` · `kill` · `source` |
| Panes & SSH | `herdr` · `terminator` · `ip a` · `ssh` |

</div>
<div class="col-span-5 p-4 rounded-lg bg-teal-500/10 border border-teal-500/30">

### Next Steps After Today
1. Read `handout/cheatsheet.md`
2. Consider **Dual-Boot Ubuntu 24.04** before sensor/Gazebo labs
3. Next workshop: **`pixi` + RoboStack (ROS 2 Jazzy)**!

</div>
</div>

<!--
[Timing: 16:33–16:35 (2m wrap-up)]
สรุปคำสั่งทั้งหมดของวันนี้ในตารางนี้ครับ มีฉบับเต็มพร้อมคำอธิบายและคู่มือเครื่องมือทั้งหมดอยู่ใน handout/cheatsheet.md
หลังจบวันนี้ใครอยากเตรียมเครื่องสำหรับ sensor และ Gazebo แนะนำดูคู่มือ Dual-boot Ubuntu 24.04 ได้เลย แล้วเจอกันใน Workshop ถัดไปเรื่อง pixi + ROS 2 Jazzy ครับ!
-->

---
layout: default
---

# Want More Useful Commands?

<div class="grid grid-cols-12 gap-8 items-center mt-6">
<div class="col-span-5 space-y-4">

### 60 Linux Commands You NEED to Know
By **NetworkChuck** (~10 min)

- Fast refresher on networking, processes, files, and handy CLI utilities beyond Day 1
- <a href="https://www.youtube.com/watch?v=gd7BXuUQ91w" target="_blank" style="border-bottom: none; text-decoration: none;" class="text-sky-600">youtube.com/watch?v=gd7BXuUQ91w</a>

</div>
<div class="col-span-7">
  <a href="https://www.youtube.com/watch?v=gd7BXuUQ91w" target="_blank" style="border-bottom: none; text-decoration: none;" class="block">
    <img src="/images/yt-more-commands.jpg" class="w-full rounded-xl shadow-lg border border-slate-500/30" alt="60 Linux Commands you NEED to know (in 10 minutes) - NetworkChuck" />
  </a>
</div>
</div>

<!--
[Extra Resource]
ถ้าอยากเก็บคำสั่ง Linux ที่มีประโยชน์เพิ่มเติมหลังจากจบ workshop วันนี้ แนะนำคลิป "60 Linux Commands you NEED to know (in 10 minutes)" ของ NetworkChuck ครับ กดเปิดจากลิงก์ในสไลด์หรือใน handout/cheatsheet.md ได้เลย!
-->
