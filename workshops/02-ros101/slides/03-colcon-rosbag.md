---
layout: default
---

# `colcon`: Building Your ROS 2 Workspace

**`colcon`** compiles all ROS 2 packages in `src/` and creates an `install/` overlay you can `source`.

<div class="grid grid-cols-12 gap-8 items-center mt-5">
<div class="col-span-6 space-y-3 text-sm">

- **Always run from workspace root** (e.g. `~/walkie_ws`, never inside `src/`)
- Generates 3 folders next to `src/`:
  - `build/` — CMake / Python intermediates
  - `install/` — Built binaries & **`setup.bash`**
  - `log/` — Build error logs

<div class="p-3 rounded-lg bg-amber-500/10 border border-amber-500/30 text-xs">
  <b>Trap:</b> Running <code>colcon build</code> inside <code>src/</code> creates messy <code>build/</code> folders inside your source code!
</div>

</div>
<div class="col-span-6">

<div class="p-4 rounded-xl border border-slate-300 bg-slate-50 font-mono text-xs space-y-1.5 leading-relaxed">
  <div class="font-bold text-slate-900">~/walkie_ws/</div>
  <div class="pl-4 text-emerald-700">├── src/ <span class="text-slate-500 font-sans">← Your packages (Git tracked)</span></div>
  <div class="pl-4 text-slate-600">├── build/ <span class="text-slate-400 font-sans">← Temp compile files</span></div>
  <div class="pl-4 text-sky-700 font-semibold">├── install/ <span class="text-slate-500 font-sans font-normal">← Contains <code>setup.bash</code>!</span></div>
  <div class="pl-4 text-slate-600">└── log/ <span class="text-slate-400 font-sans">← Build logs</span></div>
</div>

</div>
</div>

<!--
[Timing: ~2m]
เวลาเรามีโค้ดหรือแพ็กเกจหุ่นยนต์ของตัวเองในโฟลเดอร์ src/ ตัวที่ทำหน้าที่ compile และประกอบแพ็กเกจทั้งหมดคือ colcon ครับ
กฎเหล็กข้อแรก: ต้องรัน colcon build จากโฟลเดอร์นอกสุดของ workspace (เช่น ~/walkie_ws) เสมอ ห้ามเข้าไปรันใน src/ ไม่งั้นโฟลเดอร์ build/install/log จะไปโผล่รกในโค้ด Git ของเราครับ
พอ build เสร็จ จะได้โฟลเดอร์ install/ ที่มีไฟล์ setup.bash สำหรับให้ terminal เรารู้จักแพ็กเกจใหม่ครับ
-->

---
layout: default
---

# Everyday `colcon` Commands & Flags

<div class="grid grid-cols-12 gap-8 items-start mt-5">
<div class="col-span-7 space-y-3">

```bash {1,2,5,8}
cd ~/walkie_ws
colcon build --symlink-install

# Build only the package you edited (much faster!):
colcon build --symlink-install --packages-select walkie_nav

# Activate your newly built packages in this terminal:
source install/setup.bash
```

<div class="text-xs text-slate-500">
Ref: <a href="https://docs.ros.org/en/jazzy/Tutorials/Beginner-Client-Libraries/Colcon-Tutorial.html" target="_blank" style="border-bottom: none;" class="text-sky-600">docs.ros.org — Using colcon to build packages (Jazzy)</a>
</div>

</div>
<div class="col-span-5 space-y-3">

<div class="p-3 rounded-lg bg-teal-500/10 border border-teal-500/30 text-xs">
  <b><code>--symlink-install</code></b><br />
  Links Python, launch &amp; YAML files directly — edit without rebuilding every time!
</div>

<div class="p-3 rounded-lg bg-sky-500/10 border border-sky-500/30 text-xs">
  <b><code>--packages-select &lt;pkg&gt;</code></b><br />
  Builds only one package instead of waiting for the entire workspace.
</div>

<div class="p-3 rounded-lg bg-amber-500/10 border border-amber-500/30 text-xs">
  <b><code>source install/setup.bash</code></b><br />
  Run after building (or add new packages won't show up!).
</div>

</div>
</div>

<!--
[Timing: ~2.5m]
3 คำสั่ง colcon ที่ใช้ทุกวัน:
1. --symlink-install: ปกติ colcon จะก๊อปไฟล์ Python/launch/YAML ไปไว้ใน install/ ทำให้แก้โค้ดแล้วไม่เปลี่ยนถ้าไม่ build ใหม่ แต่ถ้าใส่ --symlink-install มันจะทำ shortcut เชื่อมไปที่ src/ แก้แล้วรันได้เลย!
2. --packages-select: ถ้าน้องแก้แค่แพ็กเกจเดียว ไม่ต้องรอ build ทั้งโปรเจกต์ เลือก build เฉพาะตัวนั้นได้
3. source install/setup.bash: หลัง build แพ็กเกจใหม่เสร็จ ต้อง source ใน terminal ด้วย (หรือใช้ pixi run task ที่ผูกไว้ให้แล้วครับ)
-->

---
layout: default
---

# `ros2 bag`: Record & Replay Robot Data

Only 1 real Walkie? **Record sensor topics once** (`.mcap`) and replay offline on your laptop.

<div class="grid grid-cols-12 gap-8 items-start mt-5">
<div class="col-span-7 space-y-3">

```bash {2,5,6}
# Record specific topics into a named folder:
ros2 bag record -o walkie_run1 /scan /tf /odom

# Inspect contents & replay into RViz2 or Foxglove:
ros2 bag info walkie_run1
ros2 bag play walkie_run1
```

<div class="text-xs text-slate-500">
Ref: <a href="https://docs.ros.org/en/jazzy/Tutorials/Beginner-CLI-Tools/Recording-And-Playing-Back-Data/Recording-And-Playing-Back-Data.html" target="_blank" style="border-bottom: none;" class="text-sky-600">docs.ros.org — Recording and Playing Back Data (Jazzy)</a>
</div>

</div>
<div class="col-span-5 space-y-3">

<div class="p-3.5 rounded-lg bg-emerald-500/10 border border-emerald-500/30 text-xs">
  <b>1. On Walkie:</b> <code>ros2 bag record</code> saves live <code>/scan</code>, <code>/tf</code>, and topics to disk as <code>.mcap</code>.
</div>

<div class="p-3.5 rounded-lg bg-sky-500/10 border border-sky-500/30 text-xs">
  <b>2. At Your Desk:</b> <code>ros2 bag play</code> republishes those exact messages without needing the robot!
</div>

</div>
</div>

<!--
[Timing: ~2m]
ตัวช่วยชีวิตอีกตัวคือ ros2 bag ครับ (ใน ROS 2 Jazzy เซฟเป็นไฟล์ .mcap อัตโนมัติ)
เวลาหุ่นจริงมีตัวเดียวแต่คนแก้บั๊กมีหลายคน ให้เราอัด topic สำคัญอย่าง /scan, /tf, /odom ตอนรันจริงด้วย ros2 bag record -o ชื่อโฟลเดอร์
เสร็จแล้วเช็กข้อมูลด้วย ros2 bag info แล้วก๊อปกลับมาเปิดด้วย ros2 bag play บนโน้ตบุ๊กตัวเองได้ทันทีครับ
-->

---
layout: default
---

# `ros2 bag` Playback Controls & Tips

<div class="grid grid-cols-12 gap-8 items-start mt-5">
<div class="col-span-7 space-y-3">

```bash {2,3}
# Loop forever or slow down 2x while debugging:
ros2 bag play walkie_run1 --loop
ros2 bag play walkie_run1 --rate 0.5
```

<div class="p-3.5 rounded-lg bg-teal-500/10 border border-teal-500/30 text-xs">
  <b>Foxglove bonus:</b> You can also open <code>.mcap</code> files directly inside <b>Foxglove</b> — scrub timelines forward/backward without even running <code>ros2 bag play</code>!
</div>

</div>
<div class="col-span-5 space-y-3">

<div class="p-3.5 rounded-lg bg-amber-500/10 border border-amber-500/30 text-xs">
  <b>⚠️ Avoid blind <code>-a</code> (all topics):</b><br />
  Raw RGB-D camera topics eat gigabytes per minute — record only the topics you need.
</div>

<div class="p-3.5 rounded-lg bg-rose-500/10 border border-rose-500/30 text-xs">
  <b>⚠️ Stop live publishers first:</b><br />
  Don't replay a bag while simulation or teleop is publishing to the same topic!
</div>

</div>
</div>

<!--
[Timing: ~2m]
ทริคตอนเอา bag มาเปิดไล่บั๊กครับ:
- ใส่ --loop เพื่อเล่นวนซ้ำเรื่อยๆ หรือ --rate 0.5 เพื่อเล่นช้าลงครึ่งนึงจะได้สังเกตจังหวะหุ่นชนหรือหลุด TF ทัน
- พิเศษสำหรับคนใช้ Foxglove: สามารถลากไฟล์ .mcap ไปเปิดใน Foxglove เพื่อเลื่อน timeline ดูย้อนหลังได้เลย
- ข้อควรระวัง 2 อย่าง: อย่าใช้ -a อัดทุก topic ถ้ามีกล้องภาพใหญ่ๆ เดี๋ยวไฟล์เต็มเครื่อง และอย่าเปิด bag ชนกับโหนด sim/teleop ที่กำลังส่ง topic เดียวกันอยู่ครับ
-->
