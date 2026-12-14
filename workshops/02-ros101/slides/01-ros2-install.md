---
layout: default
---

# 3 Ways to Install ROS 2 Jazzy

<div class="grid grid-cols-3 gap-5 mt-6 text-sm">

<div class="p-4 rounded-xl border border-slate-300 bg-slate-50 flex flex-col gap-2.5">
  <div class="text-base font-bold text-slate-800">1. Native (<code>apt</code>)</div>
  <div class="text-xs text-slate-500">Global system install</div>
  <hr class="border-slate-200" />
  <ul class="space-y-1.5 text-xs pl-4 list-disc text-slate-700">
    <li>Installs into <code>/opt/ros/jazzy</code></li>
    <li>Strict OS lock (Ubuntu 24.04)</li>
    <li>Shared across all projects</li>
    <li>Fastest direct USB &amp; GPU</li>
  </ul>
</div>

<div class="p-4 rounded-xl border border-slate-300 bg-slate-50 flex flex-col gap-2.5">
  <div class="text-base font-bold text-slate-800">2. Docker</div>
  <div class="text-xs text-slate-500">Isolated Linux container</div>
  <hr class="border-slate-200" />
  <ul class="space-y-1.5 text-xs pl-4 list-disc text-slate-700">
    <li>Runs inside container image</li>
    <li>Works on any host OS</li>
    <li>Isolated per container</li>
    <li>Extra setup for GUI, USB &amp; GPU</li>
  </ul>
</div>

<div class="p-4 rounded-xl border-2 border-teal-500 bg-teal-500/10 flex flex-col gap-2.5 shadow-sm">
  <div class="flex items-center justify-between gap-2">
    <span class="text-base font-bold text-teal-900">3. Pixi + RoboStack</span>
    <span class="px-2 py-0.5 text-[10px] font-bold uppercase rounded-full bg-teal-600 text-white">Walkie ★</span>
  </div>
  <div class="text-xs text-teal-800">Isolated per-folder env</div>
  <hr class="border-teal-500/30" />
  <ul class="space-y-1.5 text-xs pl-4 list-disc text-slate-800">
    <li>Lives inside your workspace</li>
    <li>Linux, WSL2, macOS, Windows</li>
    <li>Locked via <code>pixi.lock</code></li>
    <li>Direct host USB &amp; RTX 5090</li>
  </ul>
</div>

</div>

<!--
[Timing: ~1.5m]
ก่อนลงมือใช้ ROS 2 เรามาดู 3 วิธีหลักในการติดตั้งกันครับ: Native (apt), Docker, และ Pixi + RoboStack
แต่ละแบบมีข้อดีข้อเสียต่างกัน เดี๋ยวไล่ดูทีละแบบว่าทำไมทีม Walkie ถึงเลือก Pixi + RoboStack เป็นมาตรฐานครับ
-->

---
layout: default
---

# Method 1: Native (`apt` on Ubuntu 24.04)

Official Debian packages installed globally into `/opt/ros/jazzy/`.

<div class="grid grid-cols-12 gap-8 items-start mt-5">
<div class="col-span-7 space-y-3">

```bash {2,3,6}
# After adding the official ros2-apt-source repo:
sudo apt update
sudo apt install -y ros-jazzy-desktop

# Must activate in every new terminal:
source /opt/ros/jazzy/setup.bash
```

<div class="text-xs text-slate-500 space-y-1">
  <div>(Or add <code>source /opt/ros/jazzy/setup.bash</code> to <code>~/.bashrc</code>)</div>
  <div>Ref: <a href="https://docs.ros.org/en/jazzy/Installation/Ubuntu-Install-Debs.html" target="_blank" style="border-bottom: none;" class="text-sky-600">docs.ros.org/en/jazzy/Installation/Ubuntu-Install-Debs.html</a></div>
</div>

</div>
<div class="col-span-5 space-y-3 text-sm">

<div class="p-3.5 rounded-lg bg-emerald-500/10 border border-emerald-500/30">
  <div class="font-bold text-emerald-900 mb-1">✅ Pros</div>
  <ul class="text-xs space-y-1 pl-4 list-disc">
    <li>Fastest runtime performance</li>
    <li>Direct access to cameras, LiDAR &amp; GPU</li>
  </ul>
</div>

<div class="p-3.5 rounded-lg bg-rose-500/10 border border-rose-500/30">
  <div class="font-bold text-rose-900 mb-1">❌ Cons</div>
  <ul class="text-xs space-y-1 pl-4 list-disc">
    <li>Locked to <b>Ubuntu 24.04</b> for Jazzy</li>
    <li>Global installs conflict across projects</li>
  </ul>
</div>

</div>
</div>

<!--
[Timing: ~1.5m]
วิธีแรกคือ Native ผ่าน apt ครับ เป็นวิธีมาตรฐานในคู่มือ ROS 2
ข้อดีคือเร็วและต่อฮาร์ดแวร์ตรงๆ ได้เลย แต่ข้อเสียคือทุกโปรเจกต์ใช้ environment เดียวกันหมดใน /opt/ros และถ้าเครื่องไม่ใช่ Ubuntu 24.04 ก็ลง Jazzy แบบนี้ไม่ได้ครับ
-->

---
layout: default
---

# Method 2: Docker (`osrf/ros:jazzy-desktop`)

Packages Ubuntu 24.04 + ROS 2 Jazzy inside an isolated container image.

<div class="grid grid-cols-12 gap-8 items-start mt-5">
<div class="col-span-7 space-y-3">

<div class="flex items-center gap-2 text-xs font-semibold">
  <span class="px-2.5 py-1 rounded bg-slate-100 border border-slate-300">Host OS (Windows / Ubuntu)</span>
  <span>→</span>
  <span class="px-2.5 py-1 rounded bg-sky-500/15 border border-sky-500/40 text-sky-900">Container: Ubuntu 24.04 + Jazzy</span>
</div>

```bash {1,4}
docker run -it --rm \
  --net=host \
  --env="DISPLAY" \
  osrf/ros:jazzy-desktop
```

<div class="text-xs text-slate-500 space-y-1">
  <div>Requires X11 forwarding / volume mounts / <code>--gpus</code> flags for GUI &amp; hardware.</div>
  <div>Ref: <a href="https://hub.docker.com/r/osrf/ros" target="_blank" style="border-bottom: none;" class="text-sky-600">hub.docker.com/r/osrf/ros</a> · <a href="https://docs.ros.org/en/jazzy/How-To-Guides/Run-2-nodes-in-single-or-separate-docker-containers.html" target="_blank" style="border-bottom: none;" class="text-sky-600">ROS 2 Docker Guide</a></div>
</div>

</div>
<div class="col-span-5 space-y-3 text-sm">

<div class="p-3.5 rounded-lg bg-emerald-500/10 border border-emerald-500/30">
  <div class="font-bold text-emerald-900 mb-1">✅ Pros</div>
  <ul class="text-xs space-y-1 pl-4 list-disc">
    <li>Identical environment on any machine</li>
    <li>Great for <b>CI &amp; robot deployment</b></li>
  </ul>
</div>

<div class="p-3.5 rounded-lg bg-rose-500/10 border border-rose-500/30">
  <div class="font-bold text-rose-900 mb-1">❌ Cons</div>
  <ul class="text-xs space-y-1 pl-4 list-disc">
    <li>GUI (RViz2), USB &amp; GPU flags add friction</li>
    <li>Extra layer for beginners to debug</li>
  </ul>
</div>

</div>
</div>

<!--
[Timing: ~1.5m]
วิธีที่สองคือ Docker ครับ เหมือนจำลองกล่อง Ubuntu 24.04 ที่มี ROS 2 Jazzy พร้อมใช้ แยกขาดจากเครื่องหลัก 100%
เหมาะมากเวลาเอาโค้ดไป deploy บนหุ่นหรือรัน CI แต่ตอนเขียนโค้ดใหม่ๆ จะปวดหัวกับการส่งภาพหน้าจอ RViz, ต่อกล้อง USB, หรือส่ง GPU เข้า container ครับ
-->

---
layout: default
---

# Method 3: `pixi` + RoboStack ★ (Walkie Workflow)

<div class="flex items-center gap-3 text-xs font-semibold mt-2 mb-4">
  <span class="px-3 py-1 rounded-full bg-slate-100 border border-slate-300">1. <code>git clone</code> repo</span>
  <span>→</span>
  <span class="px-3 py-1 rounded-full bg-teal-500/15 border border-teal-500/40 text-teal-900">2. <code>pixi install</code></span>
  <span>→</span>
  <span class="px-3 py-1 rounded-full bg-emerald-500/15 border border-emerald-500/40 text-emerald-900">3. <code>pixi shell</code> / <code>pixi run</code></span>
</div>

<div class="grid grid-cols-12 gap-8 items-start">
<div class="col-span-7 space-y-2.5">

```bash {1-4,7,8}
pixi init my_ws \
  -c https://prefix.dev/robostack-jazzy \
  -c https://prefix.dev/conda-forge
pixi add ros-jazzy-desktop

# No manual /opt/ros/jazzy/setup.bash needed:
pixi shell
pixi run ros2 run demo_nodes_cpp talker
```

<div class="text-xs text-slate-500">
Ref: <a href="https://robostack.github.io/GettingStarted.html" target="_blank" style="border-bottom: none;" class="text-sky-600">robostack.github.io/GettingStarted.html</a> · <a href="https://pixi.prefix.dev/latest/" target="_blank" style="border-bottom: none;" class="text-sky-600">pixi.prefix.dev/latest</a>
</div>

</div>
<div class="col-span-5 space-y-2.5">

<div class="p-3 rounded-lg bg-teal-500/10 border border-teal-500/30 text-xs">
  <b>Reproducible:</b> <code>pixi.toml</code> + <code>pixi.lock</code> guarantee exact package versions across every laptop &amp; Walkie.
</div>

<div class="p-3 rounded-lg bg-teal-500/10 border border-teal-500/30 text-xs">
  <b>Isolated per folder:</b> No <code>sudo apt</code> pollution — delete the folder to uninstall cleanly.
</div>

<div class="p-3 rounded-lg bg-teal-500/10 border border-teal-500/30 text-xs">
  <b>Host speed:</b> Direct USB, camera, and RTX 5090 GPU access without a container wall.
</div>

</div>
</div>

<!--
[Timing: ~2m]
และนี่คือวิธีที่ทีม Walkie ใช้ครับ: Pixi + RoboStack!
มันรวมข้อดีของสองแบบแรกไว้ด้วยกัน คือรันตรงๆ บนเครื่องเราเหมือน Native (ต่อกล้องหรือใช้ RTX 5090 ได้เลย) แต่แยก environment ต่อโฟลเดอร์เหมือน Docker ด้วยไฟล์ pixi.toml และ pixi.lock
เวลาเข้าทีมแค่ clone repo แล้วรัน pixi install ก็ได้ ROS 2 Jazzy เวอร์ชันเดียวกันเป๊ะทุกคนโดยไม่ต้องแก้ /opt/ros เลยครับ
-->
