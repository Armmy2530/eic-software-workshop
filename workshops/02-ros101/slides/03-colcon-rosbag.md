---
layout: default
---

# ROS 2 Project &amp; Package Structure

Every ROS 2 project organizes code into modular **packages** inside **`src/`** — written in **C++** or **Python**.

<div class="grid grid-cols-12 gap-5 items-start mt-4">
<div class="col-span-6 space-y-3">

<div class="p-3 rounded-xl border border-indigo-500/30 bg-indigo-50/60 font-mono text-xs space-y-0.5 leading-snug">
  <div class="font-bold text-indigo-800 font-sans text-xs mb-1">C++ Package (<code>ament_cmake</code>)</div>
  <div class="text-slate-900 font-semibold">walkie_cpp/</div>
  <div class="pl-3 text-amber-700 font-semibold">├── package.xml <span class="text-slate-500 font-sans font-normal">← Metadata, deps &amp; build type</span></div>
  <div class="pl-3 text-indigo-700 font-semibold">├── CMakeLists.txt <span class="text-slate-500 font-sans font-normal">← C++ compile &amp; install rules</span></div>
  <div class="pl-3 text-slate-700">├── include/walkie_cpp/ <span class="text-slate-400 font-sans">← Headers (<code>.hpp</code>)</span></div>
  <div class="pl-3 text-slate-700">└── src/ <span class="text-slate-400 font-sans">← C++ node files (<code>.cpp</code>)</span></div>
</div>

<div class="p-3 rounded-xl border border-emerald-500/30 bg-emerald-50/60 font-mono text-xs space-y-0.5 leading-snug">
  <div class="font-bold text-emerald-800 font-sans text-xs mb-1">Python Package (<code>ament_python</code>)</div>
  <div class="text-slate-900 font-semibold">walkie_py/</div>
  <div class="pl-3 text-amber-700 font-semibold">├── package.xml <span class="text-slate-500 font-sans font-normal">← Metadata, deps &amp; build type</span></div>
  <div class="pl-3 text-emerald-700 font-semibold">├── setup.py &amp; setup.cfg <span class="text-slate-500 font-sans font-normal">← Node entry points &amp; paths</span></div>
  <div class="pl-3 text-slate-600">├── resource/walkie_py <span class="text-slate-400 font-sans">← Ament package marker</span></div>
  <div class="pl-3 text-slate-700">└── walkie_py/ <span class="text-slate-400 font-sans">← <code>__init__.py</code> + nodes (<code>.py</code>)</span></div>
</div>

</div>
<div class="col-span-6 space-y-2.5 text-xs">

<div class="p-2.5 rounded-lg bg-amber-500/10 border border-amber-500/30">
  <b><code>package.xml</code> — The Package Manifest</b><br />
  Defines package name, dependencies (<code>&lt;depend&gt;rclcpp&lt;/depend&gt;</code>), and <code>&lt;build_type&gt;</code>. Required in every package.
</div>

<div class="p-2.5 rounded-lg bg-indigo-500/10 border border-indigo-500/30">
  <b><code>CMakeLists.txt</code> — C++ Build Recipe</b><br />
  Declares libraries/executables to compile and tells ROS 2 where to install binaries &amp; folders.
</div>

<div class="p-2.5 rounded-lg bg-emerald-500/10 border border-emerald-500/30">
  <b><code>setup.py</code> &amp; <code>setup.cfg</code> — Python Packaging</b><br />
  Registers runnable Python node commands (<code>console_scripts</code>) and data files like launch scripts.
</div>

<div class="p-2.5 rounded-lg bg-slate-100 border border-slate-300">
  <b>Shared Robot Folders:</b> Packages also commonly hold <code>launch/</code>, <code>config/</code> (YAML), and <code>urdf/</code> at their root.
</div>

<div class="text-slate-500">
Ref: <a href="https://docs.ros.org/en/jazzy/Tutorials/Beginner-Client-Libraries/Creating-Your-First-ROS2-Package.html" target="_blank" style="border-bottom: none;" class="text-sky-600">docs.ros.org — Creating a package (Jazzy)</a>
</div>

</div>
</div>

<!--
[Timing: ~2.5m]
ก่อนจะไปสั่ง build เรามาดูโครงสร้างไฟล์ของโปรเจกต์ ROS 2 ก่อนครับ
ในโฟลเดอร์ src/ ของ workspace โค้ดหุ่นยนต์จะถูกแบ่งเป็น package ย่อยๆ ซึ่งมี 2 แบบหลักคือ C++ (ament_cmake) และ Python (ament_python)
ไฟล์หัวใจที่ต้องมีเหมือนกันทุกแพ็กเกจคือ:
1. package.xml: บอกชื่อแพ็กเกจ, dependencies (เช่น rclcpp/rclpy) และบอกว่าแพ็กเกจนี้ build แบบ CMake หรือ Python
2. CMakeLists.txt (สำหรับ C++) หรือ setup.py + setup.cfg (สำหรับ Python): ใช้บอกวิธี build และลงทะเบียนไฟล์ node/launch/config ของเราครับ
นอกจากนี้ในแพ็กเกจหุ่นยนต์เรามักจะมีโฟลเดอร์ launch/, config/, urdf/ เพิ่มเข้ามาด้วยครับ
-->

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

# How `colcon build` Builds Each Package

`colcon` scans **`src/`** for `package.xml` files, resolves dependencies, and picks the build tool per package.

<div class="grid grid-cols-3 gap-3 mt-3 text-xs">
<div class="p-2.5 rounded-lg bg-slate-100 border border-slate-300">
  <b>1. Discover &amp; Sort</b><br />
  Finds every <code>package.xml</code> in <code>src/</code> and reads <code>&lt;depend&gt;</code> tags for build order.
</div>
<div class="p-2.5 rounded-lg bg-slate-100 border border-slate-300">
  <b>2. Check <code>&lt;build_type&gt;</code></b><br />
  Reads <code>&lt;export&gt;&lt;build_type&gt;</code> to run CMake or Python setuptools.
</div>
<div class="p-2.5 rounded-lg bg-sky-500/10 border border-sky-500/30">
  <b>3. Install Overlay</b><br />
  Outputs to <code>install/&lt;pkg&gt;/</code> so <code>ros2 run</code> works after <code>source</code>.
</div>
</div>

<div class="grid grid-cols-2 gap-5 mt-3.5">

<div class="p-3.5 rounded-xl border border-indigo-500/30 bg-indigo-500/5 space-y-2">
  <div class="text-sm font-bold text-indigo-700">C++ Package (<code>ament_cmake</code>) · <b>CMake</b></div>

```xml
<!-- package.xml -->
<export>
  <build_type>ament_cmake</build_type>
</export>
```

  <div class="text-xs text-slate-700 leading-snug">
    Reads <b><code>CMakeLists.txt</code></b> → compiles C++ in <code>build/&lt;pkg&gt;/</code> → installs binary to <code>install/&lt;pkg&gt;/lib/&lt;pkg&gt;/</code>.
  </div>
</div>

<div class="p-3.5 rounded-xl border border-emerald-500/30 bg-emerald-500/5 space-y-2">
  <div class="text-sm font-bold text-emerald-700">Python Package (<code>ament_python</code>) · <b>setuptools</b></div>

```xml
<!-- package.xml -->
<export>
  <build_type>ament_python</build_type>
</export>
```

  <div class="text-xs text-slate-700 leading-snug">
    Reads <b><code>setup.py</code></b> &amp; <code>setup.cfg</code> → creates entry scripts in <code>install/&lt;pkg&gt;/lib/&lt;pkg&gt;/</code>.
  </div>
</div>

</div>

<!--
[Timing: ~2.5m]
เวลาเรารัน colcon build มันไม่ได้ compile มั่วๆ นะครับ แต่มันจะเข้าไปสแกนหาไฟล์ package.xml ในทุกโฟลเดอร์ย่อยของ src/
จากนั้นจะอ่าน tag <depend> เพื่อเรียงลำดับว่าแพ็กเกจไหนต้อง build ก่อนหลัง แล้วดู <build_type> ใน package.xml ว่าเป็น ament_cmake (ภาษา C++ ที่ใช้ CMakeLists.txt) หรือ ament_python (ภาษา Python ที่ใช้ setup.py)
สุดท้ายถึงจะนำไฟล์ที่สร้างเสร็จไปวางใน install/<pkg>/lib/<pkg>/ เพื่อให้คำสั่ง ros2 run เรียกใช้งานได้ครับ
-->

---
layout: default
---

# Registering Nodes: `CMakeLists.txt` vs `setup.py`

A `.cpp` or `.py` file alone isn't enough — declare &amp; install it so **`colcon`** builds it and **`ros2 run`** finds it!

<div class="grid grid-cols-12 gap-6 items-start mt-4">
<div class="col-span-6 space-y-2.5">

<div class="text-xs font-bold text-indigo-700">C++ — <code>CMakeLists.txt</code> (<code>ament_cmake</code>)</div>

```cmake
add_executable(talker src/talker.cpp)
ament_target_dependencies(talker rclcpp std_msgs)

# Required so `ros2 run <pkg> talker` finds it:
install(TARGETS
  talker
  DESTINATION lib/${PROJECT_NAME})
```

<div class="p-2.5 rounded-lg bg-amber-500/10 border border-amber-500/30 text-xs leading-snug">
  <b>Common trap:</b> Forgetting <code>install(TARGETS ...)</code> compiles fine into <code>build/</code>, but <code>ros2 run</code> says <i>No executable found</i>!
</div>

</div>
<div class="col-span-6 space-y-2.5">

<div class="text-xs font-bold text-emerald-700">Python — <code>setup.py</code> (<code>ament_python</code>)</div>

```python
entry_points={
    'console_scripts': [
        'talker = walkie_pkg.talker_node:main',
    ],
},
```

<div class="p-2.5 rounded-lg bg-sky-500/10 border border-sky-500/30 text-xs leading-snug">
  <b>Syntax:</b> <code>'&lt;node_exe&gt; = &lt;pkg_dir&gt;.&lt;file&gt;:main'</code><br />
  Keep <code>setup.cfg</code> pointing <code>install_scripts=$base/lib/&lt;pkg&gt;</code> so <code>ros2 run &lt;pkg&gt; talker</code> locates it.
</div>

<div class="text-xs text-slate-500">
Refs: <a href="https://docs.ros.org/en/jazzy/Tutorials/Beginner-Client-Libraries/Writing-A-Simple-Cpp-Publisher-And-Subscriber.html" target="_blank" style="border-bottom: none;" class="text-sky-600">C++ Node Docs</a> · <a href="https://docs.ros.org/en/jazzy/Tutorials/Beginner-Client-Libraries/Writing-A-Simple-Py-Publisher-And-Subscriber.html" target="_blank" style="border-bottom: none;" class="text-sky-600">Python Node Docs</a> (Jazzy)
</div>

</div>
</div>

<!--
[Timing: ~3m]
จุดที่มือใหม่ติดบ่อยที่สุดคือ: เขียนไฟล์ .cpp หรือ .py เสร็จแล้วรัน colcon build ผ่าน แต่พอสั่ง ros2 run แล้วขึ้น No executable found!
เหตุผลคือเรายังไม่ได้ "ลงทะเบียน" ไฟล์นั้นให้ colcon รู้จักครับ:
- ฝั่ง C++ (CMakeLists.txt): ต้องมี add_executable() เพื่อบอกให้ compile และต้องมี install(TARGETS ... DESTINATION lib/${PROJECT_NAME}) เพื่อก๊อปไฟล์รันไปใส่โฟลเดอร์ install/ ให้ ros2 run หาเจอ
- ฝั่ง Python (setup.py): ต้องเพิ่มชื่อคำสั่งใน entry_points -> console_scripts รูปแบบ 'ชื่อคำสั่ง = ชื่อโฟลเดอร์แพ็กเกจ.ชื่อไฟล์:main' ครับ
-->

---
layout: default
---

# Hybrid Method: Python Inside a CMake Package

Want **C++ &amp; Python** in one package (no `setup.py`)? Use **`ament_cmake_python`** inside `CMakeLists.txt`!

<div class="grid grid-cols-12 gap-5 items-start mt-4">
<div class="col-span-6 space-y-2.5">

<div class="text-xs font-bold text-slate-700">1. Add to <code>package.xml</code> + <code>CMakeLists.txt</code></div>

```xml
<!-- package.xml (build_type stays ament_cmake) -->
<buildtool_depend>ament_cmake_python</buildtool_depend>
```

```cmake
# CMakeLists.txt
find_package(ament_cmake_python REQUIRED)

# Install importable module folder (<pkg>/):
ament_python_install_package(${PROJECT_NAME})

# Install runnable .py nodes for `ros2 run`:
install(PROGRAMS
  scripts/talker_node.py
  DESTINATION lib/${PROJECT_NAME})
```

</div>
<div class="col-span-6 space-y-2.5 text-xs">

<div class="p-3 rounded-xl border border-slate-300 bg-slate-50 font-mono space-y-0.5 leading-snug">
  <div class="font-bold text-slate-900">walkie_hybrid/</div>
  <div class="pl-3 text-amber-700">├── package.xml <span class="text-slate-500 font-sans">← + <code>ament_cmake_python</code></span></div>
  <div class="pl-3 text-indigo-700">├── CMakeLists.txt <span class="text-slate-500 font-sans">← C++ + Python rules</span></div>
  <div class="pl-3 text-slate-600">├── src/cpp_node.cpp <span class="text-slate-400 font-sans">← C++ node</span></div>
  <div class="pl-3 text-emerald-700">├── walkie_hybrid/ <span class="text-slate-400 font-sans">← Python module</span></div>
  <div class="pl-3 text-emerald-700 font-semibold">└── scripts/talker_node.py <span class="text-slate-500 font-sans font-normal">← Python node</span></div>
</div>

<div class="p-2.5 rounded-lg bg-amber-500/10 border border-amber-500/30 leading-snug">
  <b>Must-do for <code>.py</code> nodes:</b> Add <code>#!/usr/bin/env python3</code> at line 1 and run <code>chmod +x scripts/talker_node.py</code> so <code>ros2 run</code> can execute it.
</div>

<div class="p-2.5 rounded-lg bg-sky-500/10 border border-sky-500/30 leading-snug">
  <b>Tip:</b> Keep custom <code>.msg</code>/<code>.srv</code> interfaces in their own package rather than mixing with Python install.
</div>

<div class="text-slate-500">
Ref: <a href="https://docs.ros.org/en/jazzy/How-To-Guides/Ament-CMake-Python-Documentation.html" target="_blank" style="border-bottom: none;" class="text-sky-600">docs.ros.org — ament_cmake_python (Jazzy)</a>
</div>

</div>
</div>

<!--
[Timing: ~2.5m]
นอกจากแยกแพ็กเกจ C++ (ament_cmake) กับ Python (ament_python) แล้ว ยังมีอีกวิธีที่ทีมหุ่นยนต์ชอบใช้มากคือ "วิธีลูกผสม" ด้วย ament_cmake_python ครับ
ข้อดีคือเราไม่ต้องมี setup.py เลย ใช้ CMakeLists.txt จัดการทั้งโค้ด C++, โค้ด Python, ไฟล์ launch และ config ในแพ็กเกจเดียวกัน:
1. ใน package.xml เพิ่ม <buildtool_depend>ament_cmake_python</buildtool_depend>
2. ใน CMakeLists.txt ใช้ ament_python_install_package() สำหรับ library Python และใช้ install(PROGRAMS ... DESTINATION lib/${PROJECT_NAME}) สำหรับไฟล์ node .py
ข้อควรจำ: ไฟล์ .py ที่ลงทะเบียนผ่าน install(PROGRAMS) ต้องมี #!/usr/bin/env python3 ที่บรรทัดแรก และสั่ง chmod +x ด้วยนะครับไม่งั้น ros2 run จะรันไม่ได้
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
