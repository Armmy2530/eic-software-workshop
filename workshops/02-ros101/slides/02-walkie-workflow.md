---
layout: default
---

# Why Walkie Uses `pixi` + `pixi.toml` Tasks

<div class="grid grid-cols-12 gap-8 items-start mt-5">
<div class="col-span-5 space-y-3">

<div class="p-3.5 rounded-lg bg-teal-500/10 border border-teal-500/30 text-xs">
  <b>1. No env or <code>apt</code> conflicts</b><br />
  Dependencies stay inside the repo folder — zero global <code>/opt/ros</code> clashes.
</div>

<div class="p-3.5 rounded-lg bg-teal-500/10 border border-teal-500/30 text-xs">
  <b>2. Easy command runner</b><br />
  Replace long <code>colcon</code> / <code>ros2 launch</code> flags with short <code>pixi run ...</code> tasks.
</div>

<div class="p-3.5 rounded-lg bg-teal-500/10 border border-teal-500/30 text-xs">
  <b>3. No strict OS restriction</b><br />
  Same locked ROS 2 Jazzy setup across Ubuntu, WSL2, and Walkie.
</div>

</div>
<div class="col-span-7 space-y-3">

```toml {1-7}
# Example pixi.toml (task runner shortcuts)
[tasks]
build   = "colcon build --symlink-install"
bringup = "ros2 launch walkie_bringup robot.launch.py"

[tasks.sim]
cmd        = "ros2 launch walkie_sim sim.launch.py"
depends-on = ["build"]
```

```bash {1,2}
pixi run build
pixi run sim
```

<div class="text-xs text-slate-500">
Ref: <a href="https://pixi.prefix.dev/latest/workspace/advanced_tasks/" target="_blank" style="border-bottom: none;" class="text-sky-600">pixi.prefix.dev — Tasks</a>
</div>

</div>
</div>

<!--
[Timing: ~2.5m]
ทำไมทีม Walkie ถึงเลือกใช้ pixi จริงๆ มี 3 เหตุผลหลักครับ:
1. จบปัญหา apt และ library ตีกัน เพราะทุกอย่างแยกอยู่แค่ในโฟลเดอร์โปรเจกต์
2. ใช้งานง่ายด้วย [tasks] ในไฟล์ pixi.toml — ไม่ต้องจำคำสั่ง colcon หรือ ros2 launch ยาวๆ แค่พิมพ์ pixi run build หรือ pixi run sim
3. ไม่ติดข้อจำกัด OS เหมือน apt ทำให้ทุกคนได้ ROS 2 Jazzy เวอร์ชันเดียวกันหมดครับ
-->

---
layout: default
---

# Walkie Experiment Workflow: Sim vs. Real

<div class="grid grid-cols-2 gap-8 mt-5 text-sm">

<div class="p-4 rounded-xl border border-sky-500/40 bg-sky-500/5">
  <div class="text-base font-bold text-sky-900 mb-2">🖥️ On Sim (Your Laptop)</div>
  <ol class="text-xs space-y-1.5 pl-4 list-decimal text-slate-800">
    <li>Switch to your branch: <code>git switch -c exp/...</code></li>
    <li>Build: <code>pixi run build</code> <i>(or <code>pixi shell</code> + <code>colcon build</code>)</i></li>
    <li>Launch sim: <code>pixi run sim</code></li>
    <li>Start base stack (LiDAR, Nav2, etc.)</li>
    <li>Run your custom node / agent mission</li>
    <li>Debug visually in <b>RViz2 / Foxglove</b></li>
  </ol>
</div>

<div class="p-4 rounded-xl border border-emerald-500/40 bg-emerald-500/5">
  <div class="text-base font-bold text-emerald-900 mb-2">🤖 On Real Hardware (Walkie)</div>
  <ol class="text-xs space-y-1.5 pl-4 list-decimal text-slate-800">
    <li><code>ssh</code> into Walkie + open <code>herdr</code></li>
    <li>Pull your branch &amp; run <code>pixi run build</code></li>
    <li>Check <code>ROS_DOMAIN_ID</code>, battery &amp; E-stop</li>
    <li>Launch real <b><code>bringup</code></b> <i>(instead of <code>sim</code>)</i></li>
    <li>Run base stack + your node · record <b><code>ros2 bag</code></b></li>
  </ol>
</div>

</div>

<div class="mt-4 text-xs text-slate-500">
Tip: Open multiple panes with <code>herdr</code> / <code>terminator</code> (or Windows Terminal <code>Alt+Shift+D</code>) — sim, stack, custom node, and viewer each get a pane!
</div>

<!--
[Timing: ~3m]
เวลาเราทดลองฟีเจอร์ใหม่กับ Walkie มี 2 สเตจครับ:
ฝั่งซ้าย (On Sim): แตก branch ใหม่ของตัวเอง -> pixi run build -> pixi run sim -> เปิด stack พื้นฐานอย่าง LiDAR/Nav2 -> รันโค้ดใหม่หรือ agent ของเรา -> เปิด RViz2 หรือ Foxglove ดู
ฝั่งขวา (On Real Hardware): ต่อ SSH เข้าหุ่น + เปิด herdr กันหลุด -> pull branch & build -> เช็ก ROS_DOMAIN_ID กับปุ่ม E-stop -> เปลี่ยนจาก sim เป็น bringup หุ่นจริง -> แล้วอัด ros2 bag เก็บไว้ด้วยเผื่อกลับมาไล่บั๊กต่อที่โต๊ะครับ
-->
