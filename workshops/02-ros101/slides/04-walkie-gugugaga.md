---
layout: default
---

# Hands-On Activity: `walkie-gugugaga`

Build your own **ROS 2 node (Python or C++)** to control **Walkie4** inside a live **ROS 2 Jazzy + MuJoCo** simulation!

<div class="grid grid-cols-12 gap-6 items-start mt-4">
<div class="col-span-6 space-y-2.5 text-xs">

<div class="p-3 rounded-lg bg-emerald-500/10 border border-emerald-500/30">
  <b>1. Drive a 1.0 m × 1.0 m Square</b><br />
  Command Walkie4's holonomic base (strafe or drive-and-turn) and stop back at the starting pose.
</div>

<div class="p-3 rounded-lg bg-sky-500/10 border border-sky-500/30">
  <b>2. Raise Arm Joint J1 Upward</b><br />
  After stopping, lift Walkie4's right arm, left arm, or both arms upward without tipping over.
</div>

<div class="p-3 rounded-lg bg-amber-500/10 border border-amber-500/30">
  <b>3. Beat the Live Grader &amp; Record Video</b><br />
  Run <code>pixi run check-assignment</code> to get <b>PASS</b> + your <b>FINAL TIME</b>, then record a video showing MuJoCo / RViz2 / Foxglove.
</div>

</div>
<div class="col-span-6 space-y-2.5">

<div class="p-3 rounded-xl border border-slate-300 bg-slate-50 font-mono text-xs space-y-0.5 leading-snug">
  <div class="font-bold text-slate-900">walkie-gugugaga/</div>
  <div class="pl-3 text-sky-700 font-semibold">├── pixi.toml <span class="text-slate-500 font-sans font-normal">← Locked ROS 2 Jazzy + MuJoCo + tasks</span></div>
  <div class="pl-3 text-slate-600">├── config/foxglove/ <span class="text-slate-400 font-sans">← Ready-to-use Foxglove layout</span></div>
  <div class="pl-3 text-slate-600">├── docs/ <span class="text-slate-400 font-sans">← Concepts, assignment &amp; WSL2 guide</span></div>
  <div class="pl-3 text-slate-700">└── src/</div>
  <div class="pl-7 text-slate-600">├── walkie_description/ <span class="text-slate-400 font-sans">← URDF, meshes, MuJoCo XML</span></div>
  <div class="pl-7 text-slate-600">├── walkie_bringup/ <span class="text-slate-400 font-sans">← Sim launch, RViz2, Foxglove</span></div>
  <div class="pl-7 text-emerald-700 font-semibold">├── walkie_workshop/ <span class="text-slate-500 font-sans font-normal">← Python starter + grader</span></div>
  <div class="pl-7 text-indigo-700 font-semibold">└── walkie_workshop_cpp/ <span class="text-slate-500 font-sans font-normal">← C++ starter node</span></div>
</div>

<div class="text-xs text-slate-500">
Repo: <code>https://github.com/EIC-Robocup/walkie-gugugaga.git</code>
</div>

</div>
</div>

<!--
[Timing: ~2m]
เข้าสู่ช่วง Hands-On ของ Workshop 02 ครับ เราจะใช้โปรเจกต์ walkie-gugugaga ที่รัน ROS 2 Jazzy คู่กับ MuJoCo simulation ผ่าน pixi
ภารกิจของน้องๆ มี 3 ขั้นตอนหลัก:
1. เขียน Node (เลือกได้ทั้ง Python หรือ C++) สั่งให้ Walkie4 วิ่งเป็นสี่เหลี่ยมจัตุรัสขนาด 1x1 เมตร แล้วกลับมาหยุดที่จุดเดิม
2. พอหยุดสนิทแล้ว สั่งยกแขนข้อต่อ J1 ขึ้นด้านบน (ข้างซ้าย ข้างขวา หรือสองข้างพร้อมกันก็ได้)
3. รัน pixi run check-assignment เพื่อจับเวลาและตรวจเกณฑ์อัตโนมัติ (PASS/FAIL) แล้วอัดวิดีโอส่งผลงานพร้อม Final Time ครับ
-->

---
layout: default
---

# Quick Start &amp; 3-Terminal Lab Workflow

Everything runs inside **`pixi`** — no system ROS installation needed!

<div class="grid grid-cols-12 gap-6 items-start mt-4">
<div class="col-span-6 space-y-2.5">

<div class="text-xs font-bold text-slate-700">Step 1 — Clone, Install &amp; Build (One-Time)</div>

```bash
git clone --recurse-submodules \
  https://github.com/EIC-Robocup/walkie-gugugaga.git
cd walkie-gugugaga
pixi install --locked
pixi run build
pixi run check-env
```

<div class="text-xs font-bold text-slate-700 pt-1">Step 2 — Run in 3 Terminals</div>

```bash
pixi run sim               # T1: MuJoCo + RViz2 + Foxglove
pixi run check-assignment  # T2: Live benchmark & timer
pixi run run-starter-py    # T3: Your Python node!
```

</div>
<div class="col-span-6 space-y-2.5 text-xs">

<div class="p-3 rounded-lg bg-emerald-500/10 border border-emerald-500/30">
  <b>Option A — Python (Recommended):</b><br />
  Edit <code>src/walkie_workshop/walkie_workshop/starter_node.py</code>.<br />
  Uses <code>--symlink-install</code> → <b>no rebuild needed!</b>
</div>

<div class="p-3 rounded-lg bg-indigo-500/10 border border-indigo-500/30">
  <b>Option B — C++:</b><br />
  Edit <code>src/walkie_workshop_cpp/src/starter_node.cpp</code>.<br />
  Run <code>pixi run build-cpp &amp;&amp; pixi run run-starter-cpp</code>.
</div>

<div class="p-3 rounded-lg bg-sky-500/10 border border-sky-500/30">
  <b>Test &amp; Debug Helpers:</b><br />
  <code>pixi run sim-headless</code> (low-GPU WSL2) · <code>pixi run teleop</code> · <code>pixi run rqt-graph</code> · <code>pixi run rqt-topic</code> · <code>pixi run rqt-plot</code>
</div>

</div>
</div>

<!--
[Timing: ~2.5m]
วิธีเริ่มต้นใช้งาน walkie-gugugaga:
1. Clone แบบ --recurse-submodules เพื่อดึง submodule walkie_description และไฟล์ 3D mesh มาด้วย จากนั้นรัน pixi install --locked, pixi run build และ pixi run check-env
2. ตอนทดสอบให้เปิด 3 terminal:
   - Terminal 1: pixi run sim เปิด MuJoCo, RViz2 และ Foxglove bridge (ถ้าเครื่องสเปกเบาหรือ WSL2 มีปัญหา OpenGL ให้ใช้ pixi run sim-headless)
   - Terminal 2: pixi run check-assignment เปิดตัวจับเวลาและตรวจข้อสอบรอไว้
   - Terminal 3: รันโค้ดของเราด้วย pixi run run-starter-py (Python ไม่ต้อง build ใหม่!) หรือ pixi run build-cpp && pixi run run-starter-cpp (C++)
-->

---
layout: default
---

# Cheat Sheet: Moving Walkie4 &amp; Raising Arm J1

Watch the **3 beginner traps** below when writing your node!

<div class="grid grid-cols-12 gap-5 items-start mt-4 text-xs">
<div class="col-span-6 space-y-2.5">

<div class="p-3 rounded-xl border border-sky-500/30 bg-sky-500/5 space-y-1.5">
  <div class="text-sm font-bold text-sky-800">Base Control &amp; Odometry</div>
  <div><b>Drive:</b> <code>/cmd_vel</code> → <code>geometry_msgs/msg/TwistStamped</code></div>
  <div><b>Pose:</b> <code>/omni_wheel_drive_controller/odom</code> → <code>Odometry</code></div>
  <div class="p-2 rounded bg-amber-500/15 border border-amber-500/30">
    <b>Trap 1:</b> Must use <b><code>TwistStamped</code></b> (with <code>frame_id: "base_footprint"</code>), NOT plain <code>Twist</code>!
  </div>
  <div class="p-2 rounded bg-amber-500/15 border border-amber-500/30">
    <b>Trap 2:</b> Publish at <b>≥ 10 Hz</b> continuously — <code>twist_mux</code> auto-brakes after <code>0.5 s</code> silence!
  </div>
</div>

</div>
<div class="col-span-6 space-y-2.5">

<div class="p-3 rounded-xl border border-indigo-500/30 bg-indigo-500/5 space-y-1.5">
  <div class="text-sm font-bold text-indigo-800">Arm Trajectory &amp; Joint Limits</div>
  <div><b>Right arm:</b> <code>/right_joint_trajectory_controller/joint_trajectory</code></div>
  <div><b>Left arm:</b> <code>/left_joint_trajectory_controller/joint_trajectory</code></div>
  <div class="p-2 rounded bg-amber-500/15 border border-amber-500/30">
    <b>Trap 3:</b> Must list <b>all 7 joints</b> (<code>openarm_&lt;side&gt;_joint1..7</code>) — partial lists are rejected! Keep joints 2–7 at home.
  </div>
</div>

<div class="p-3 rounded-lg border border-slate-300 bg-slate-50 space-y-1">
  <b>Mirrored J1 Upward Signs:</b><br />
  • <code>openarm_right_joint1</code>: home <code>-0.2618</code> → raise <b>Positive (<code>+1.57</code>..<code>+2.0</code>)</b><br />
  • <code>openarm_left_joint1</code>: home <code>+0.2618</code> → raise <b>Negative (<code>-1.57</code>..<code>-2.0</code>)</b>
</div>

</div>
</div>

<!--
[Timing: ~3m]
สรุปสเปก topic และจุดที่มือใหม่พลาดบ่อยที่สุด 3 จุดในกิจกรรมนี้:
1. สั่งล้อด้วย topic /cmd_vel ต้องใช้ชนิด TwistStamped (ใส่ frame_id = "base_footprint") ห้ามใช้ Twist ธรรมดา!
2. ต้องส่งคำสั่งที่ความถี่อย่างน้อย 10 Hz ต่อเนื่อง เพราะ twist_mux มี safety timeout 0.5 วินาที ถ้าหยุดส่งหุ่นจะเบรกทันที
3. สั่งแขนด้วย JointTrajectory ต้องส่งชื่อครบทั้ง 7 ข้อต่อ (joint1..7) เสมอ และระวังเครื่องหมายของ J1 ที่กลับด้านกัน: แขนขวาบวก (+) คือยกขึ้น ส่วนแขนซ้ายลบ (-) คือยกขึ้นครับ!
-->

---
layout: default
---

# Grading Criteria &amp; Winning Tips

Start **`pixi run check-assignment`** *before* launching your node — timer starts the instant Walkie4 moves!

<div class="grid grid-cols-12 gap-6 items-start mt-4 text-xs">
<div class="col-span-6 space-y-2.5">

<div class="p-3 rounded-lg bg-emerald-500/10 border border-emerald-500/30 space-y-1">
  <b>Square Check (Open Strategy!)</b><br />
  • Side length: <code>1.0 m ± 0.22 m</code>, passes near all 4 corners<br />
  • Closes within <code>0.38 m</code> of start &amp; comes to a full stop<br />
  • Holonomic strafe (<code>+x → +y → -x → -y</code>) or drive-and-turn, odom or timed — your choice!
</div>

<div class="p-3 rounded-lg bg-sky-500/10 border border-sky-500/30 space-y-1">
  <b>Arm Raise Check (After Stopping)</b><br />
  • <code>openarm_right_joint1 &gt;= +1.0 rad</code> and/or <code>openarm_left_joint1 &lt;= -1.0 rad</code><br />
  • Held steady without tipping over (<code>tilt &lt;= 20°</code>)
</div>

</div>
<div class="col-span-6 space-y-2.5">

<div class="p-3 rounded-lg bg-rose-500/10 border border-rose-500/30">
  <b>⚠️ Don't Tip Walkie4 Over!</b><br />
  Raising <b>both</b> arms fast can tip the robot forward — if using both arms, target <code>1.1–1.3 rad</code> with duration <code>&gt;= 2.5 s</code> (or raise a single arm!).
</div>

<div class="p-3 rounded-lg bg-slate-100 border border-slate-300 space-y-1">
  <b>Reset &amp; Video Submission Tips</b><br />
  • <b>Reset robot:</b> Close MuJoCo (<code>Ctrl+C</code> in T1) and run <code>pixi run sim</code> again.<br />
  • <b>Foxglove layout:</b> Import <code>config/foxglove/walkie_workshop.json</code> to view 3D + <code>/workshop/benchmark_status</code>.<br />
  • <b>Record:</b> Screen-record until <code>BENCHMARK RESULT : PASS</code> &amp; <b>FINAL TIME</b> appear!
</div>

</div>
</div>

<!--
[Timing: ~2.5m]
เกณฑ์การตรวจจาก pixi run check-assignment:
- วิ่งสี่เหลี่ยม 1.0 เมตร (±0.22m ต่อด้าน) ผ่านครบ 4 มุม กลับมาหยุดใกล้จุดเริ่มต้นภายใน 0.38m น้องจะใช้วิธี strafe ด้านข้างหรือวิ่งตรงแล้วหมุน 90 องศาก็ได้ ใช้ odom หรือจับเวลาก็ได้เต็มที่เลย
- หลังหยุดแล้ว ยก J1 (ขวา >= +1.0 rad หรือ ซ้าย <= -1.0 rad) โดยหุ่นต้องไม่ล้ม (tilt <= 20 องศา) ข้อควรระวังคือถ้ายกสองแขนพร้อมกันเร็วๆ หุ่นอาจหน้าคว่ำได้ แนะนำยกแขนเดียว หรือถ้ายกสองแขนให้ตั้งเวลา >= 2.5 วินาทีครับ
- ถ้าอยากรีเซ็ตหุ่นให้ปิด MuJoCo แล้วเปิด pixi run sim ใหม่ เสร็จแล้วอัดวิดีโอตอนได้ PASS และ FINAL TIME ส่งครับ!
-->
