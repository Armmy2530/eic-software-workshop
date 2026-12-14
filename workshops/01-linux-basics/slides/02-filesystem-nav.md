---
layout: section
---

# Segment 2: Linux, Filesystem & Navigation

14:25–14:55 (30 min) · `~/walkie_ws`

<!--
[Timing: 14:25–14:25:30]
เข้าสู่ช่วงที่ 2 ครับ รอบนี้เราจะมารู้จักก่อนว่า Linux จริงๆ คืออะไร ทำไมถึงมีคำว่า Ubuntu แล้วค่อยลงไปเดินสำรวจโฟลเดอร์ ~/walkie_ws ด้วยกัน
-->

---
layout: default
---

# What Is "Linux"?

Linux is the **kernel** — the engine, not the whole car.

<div class="grid grid-cols-12 gap-10 items-center mt-4">
<div class="col-span-6 space-y-2">

- **Kernel:** Talks to CPU, RAM, USB, GPU
- **Shell (`bash`):** Translates your typed commands
- **Apps / ROS 2:** Programs running on top

</div>
<div class="col-span-6 flex flex-col gap-2 text-center text-sm font-medium">
  <div class="p-2.5 rounded-lg bg-indigo-500/15 border border-indigo-500/40">Apps &amp; ROS 2 Nodes</div>
  <div class="text-xs opacity-60 leading-none">↕</div>
  <div class="p-2.5 rounded-lg bg-sky-500/15 border border-sky-500/40">Shell (<code>bash</code>) &amp; System Tools</div>
  <div class="text-xs opacity-60 leading-none">↕</div>
  <div class="p-2.5 rounded-lg bg-amber-500/15 border border-amber-500/40 font-bold">Linux Kernel (Engine)</div>
  <div class="text-xs opacity-60 leading-none">↕</div>
  <div class="p-2.5 rounded-lg bg-slate-500/15 border border-slate-500/40">Hardware: CPU · RAM · USB · GPU</div>
</div>
</div>

<!--
[Timing: 14:25:30–14:27 (1.5m)]
เวลาคนพูดว่า "Linux" จริงๆ มันคือส่วน Kernel ที่อยู่ตรงกลางครับ
Kernel ทำหน้าที่เป็นเครื่องยนต์ คุยกับฮาร์ดแวร์อย่าง CPU, RAM, USB, การ์ดจอ
ส่วนหน้าต่าง terminal ที่เราพิมพ์คำสั่งลงไปคือ Shell (เช่น bash) ซึ่งส่งคำสั่งต่อไปให้ Kernel ทำงานอีกที
-->

---
layout: default
---

# What Is a Distro?

**Distro** = Linux Kernel + Package Manager (`apt`) + Default Tools

<div class="mt-6 flex justify-center">

```mermaid
flowchart LR
  K["Linux Kernel"] --> U["Ubuntu (apt · friendly · ROS target)"]
  K --> F["Fedora (dnf · newer packages)"]
  K --> A["Arch (pacman · DIY)"]
```

</div>

<div class="mt-6">
Same engine underneath — different tools and defaults on top.
</div>

<!--
[Timing: 14:27–14:28:30 (1.5m)]
แล้วทำไมถึงมี Ubuntu, Fedora, Arch เต็มไปหมด? พวกนั้นเรียกว่า Distro (Distribution) ครับ
เปรียบเหมือนรถยนต์: ใช้เครื่องยนต์ Linux Kernel เหมือนกัน แต่ค่ายรถต่างกัน ระบบจัดการโปรแกรม (package manager) และเครื่องมือที่ติดมาให้เลยต่างกัน
ของ Ubuntu จะใช้ apt ซึ่งเป็นตัวที่คู่มือหุ่นยนต์และ ROS 2 ใช้เป็นหลัก
-->

---
layout: default
---

# Same OS, Different UI: Desktop Environments (DE)

On Linux, the **Desktop Environment (DE)** is swappable — different look, **identical OS & commands**.

<div class="mt-4">
  <img src="/images/linux-de-compare.svg" class="w-full max-h-86 object-contain mx-auto" alt="Same Ubuntu 24.04 OS with different Desktop Environments: GNOME, KDE Plasma, XFCE, and Hyprland/i3" />
</div>

<!--
[Timing: 14:28:30–14:29:30 (1m)]
อีกเรื่องที่มือใหม่มักงงเวลาเห็นจอ Linux ของเพื่อนแต่ละคนหน้าตาไม่เหมือนกันเลย:
บน Windows หรือ macOS หน้าตา UI จะถูกผูกติดกับตัวระบบ แต่บน Linux ส่วนหน้าตา UI เรียกว่า Desktop Environment (DE) ซึ่งถอดเปลี่ยนได้!
เช่น Ubuntu 24.04 ตัวเดียวกันเลย แต่ใส่ GNOME จะได้ Ubuntu ปกติ (คล้าย macOS), ใส่ KDE Plasma จะได้ Kubuntu (คล้าย Windows แต่งได้ละเอียดมาก), ใส่ XFCE จะได้ Xubuntu (เบาและเร็ว), หรือสายคีย์บอร์ดจะใช้ Tiling WM อย่าง Hyprland/i3
ที่สำคัญคือ: ไม่ว่าจะใช้หน้าตาแบบไหน ข้างล่างเป็น OS เดียวกัน คำสั่ง terminal, apt และ ROS 2 เหมือนกัน 100% ครับ!
-->

---
layout: default
---

# Why Ubuntu 24.04 LTS for Walkie?

1. **Matches Walkie:** Same OS as the robot's onboard computer
2. **ROS 2 Jazzy target:** Official tier-1 support (+ `pixi` + RoboStack)
3. **LTS (2024–2029):** 5 years of stable updates, no surprises mid-competition

<!--
[Timing: 14:28:30–14:29:30 (1m)]
เหตุผลที่ทีมเราเลือก Ubuntu 24.04 LTS (Noble) มี 3 ข้อหลักครับ:
1. ตรงกับเครื่องบนตัวหุ่น Walkie จะได้ไม่เจอปัญหา "รันบนโน้ตบุ๊กได้ แต่ขึ้นหุ่นแล้วพัง"
2. ROS 2 Jazzy ออกแบบมาเพื่อ Ubuntu 24.04 เป็นหลัก (และเราใช้ผ่าน pixi + RoboStack)
3. LTS แปลว่า Long Term Support อัปเดตเสถียรยาวถึงปี 2029 ไม่พังกลางงานแข่งครับ
-->

---
layout: default
---

# The Linux Filesystem Tree

No `C:\` or `D:\` drives — **everything starts at `/`**.

<div class="grid grid-cols-12 gap-6 items-center mt-2">
<div class="col-span-4 space-y-3">

- `/` — Root of the system
- `~` — Your home (`/home/<you>`)
- `~/walkie_ws` — Today's robot workspace

</div>
<div class="col-span-8">
  <img src="/images/filesystem-tree.svg" class="w-full max-h-92 object-contain mx-auto" alt="Linux Filesystem Tree" />
</div>
</div>

<!--
[Timing: 14:29:30–14:32 (2.5m)]
ใน Windows เราคุ้นกับ Drive C:\, D:\ แต่ใน Linux ทุกอย่างเริ่มจากจุดเดียวคือ / (root) ครับ
โฟลเดอร์ส่วนตัวของเราจะอยู่ที่ /home/ชื่อเรา ซึ่งย่อสั้นๆ ด้วยเครื่องหมายตัวหนอน ~ (tilde)
และ ~/walkie_ws ก็คือโฟลเดอร์ซ้อมที่เราเพิ่งแตกไฟล์ออกมาครับ
-->

---
layout: default
---

# Absolute vs. Relative Paths

<div class="grid grid-cols-12 gap-10 items-start mt-6">
<div class="col-span-7">

| Path | Meaning |
| :--- | :--- |
| `/home/you/walkie_ws` | **Absolute** (starts at `/`) |
| `~/walkie_ws` | **Home shortcut** |
| `./config` or `config` | **Relative** (from here) |
| `.` / `..` | Current folder / **Parent** folder |

</div>
<div class="col-span-5 space-y-3">

Press `Tab` after 2–3 letters so you never mistype a path!

```bash
cd ~/walkie_ws
cd config
cd ..
```

</div>
</div>

<!--
[Timing: 14:32–14:34:30 (2.5m)]
การอ้างอิงที่อยู่ไฟล์มี 2 แบบครับ:
- Absolute path: บอกทางเต็มๆ ตั้งแต่ / เช่น /home/you/walkie_ws (อยู่ไหนก็เรียกถูก)
- Relative path: บอกเทียบจากโฟลเดอร์ที่เรายืนอยู่ เช่น cd config หรือ cd .. เพื่อถอยขึ้น 1 ชั้น
จำแค่ . = ที่นี่, .. = ถอยหลัง 1 ชั้น, ~ = โฟลเดอร์บ้านเรา, / = root ครับ แล้วอย่าลืมกด Tab ช่วยพิมพ์!
-->

---
layout: default
---

# Looking Around & Moving

<div class="grid grid-cols-12 gap-10 items-start mt-4">
<div class="col-span-6 space-y-3">

```bash {1,2,4}
pwd
ls -la ~/walkie_ws
cd ~/walkie_ws/config
ls -la
```

- `pwd` — Print working directory ("Where am I?")
- `ls -la` — List **all** files (including `.hidden` ones)
- `cd` — Change directory

</div>
<div class="col-span-6 space-y-3">

Expected output:

```text
/home/<you>
...
-rw-rw-r-- .secret_calibration.yaml
-rw-rw-r-- robot.yaml
```

Files starting with `.` are **hidden** unless you pass `-a`!

</div>
</div>

<!--
[Timing: 14:34:30–14:38 (3.5m demo)]
[LIVE DEMO]
มาลองเดินดูใน ~/walkie_ws กันครับ
1. pwd เช็กว่าเราอยู่ไหน
2. ls -la ดูไฟล์ทั้งหมด — สังเกตว่ามี .secret_calibration.yaml ที่ขึ้นต้นด้วยจุด ซึ่ง ls ธรรมดาจะมองไม่เห็น! ในงานหุ่นยนต์ไฟล์ config อย่าง .bashrc, .gitignore, .env ขึ้นต้นด้วยจุดหมดเลย ต้องจำ -a ไว้ครับ
-->

---
layout: default
---

# Creating & Organizing Files

<div class="grid grid-cols-12 gap-10 items-start mt-4">
<div class="col-span-7 space-y-3">

```bash {2,3,4,5}
cd ~/walkie_ws
mkdir -p notes
touch notes/day1.txt
cp config/robot.yaml config/robot.bak.yaml
mv notes/day1.txt notes/walkie_notes.txt
```

- `mkdir -p` — Create folder (and parents safely)
- `touch` — Create empty file
- `cp` / `mv` — Copy / Move (or rename)

</div>
<div class="col-span-5 p-4 rounded-lg bg-rose-500/10 border border-rose-500/30">

### ⚠️ Deleting Safely (`rm`)
`rm` has **no Recycle Bin**!

- Safe: `rm old_file.txt`
- Danger: `rm -rf <folder>` deletes permanently with **no prompt**.

Always double-check `pwd` before `rm -rf`.

</div>
</div>

<!--
[Timing: 14:38–14:43:30 (5.5m: demo + rm warning)]
[LIVE DEMO]
คำสั่งสร้าง/ย้ายไฟล์ 4 ตัวที่ใช้บ่อยมาก: mkdir -p, touch, cp, mv (mv ใช้ได้ทั้งย้ายและเปลี่ยนชื่อ)
และคำเตือนสำคัญที่สุดของวันนี้: rm ใน terminal ไม่มีถังขยะนะครับ ลบแล้วหายเลย! โดยเฉพาะ rm -rf ห้ามก๊อปวางมั่วๆ เด็ดขาด ให้เช็ก path และ pwd ก่อนทุกครั้ง
-->

---
layout: default
---

# Editing Configs with `nano`

Open a YAML file in the terminal:

```bash
nano ~/walkie_ws/config/robot.yaml
```

<div class="grid grid-cols-12 gap-10 items-start mt-4">
<div class="col-span-6 space-y-2">

Bottom shortcut bar (`^` = `Ctrl`):

- `Ctrl+O` then `Enter` — **Save**
- `Ctrl+X` — **Exit**
- Arrow keys move the cursor (not mouse)

</div>
<div class="col-span-6">

Inside `robot.yaml`:

```yaml {1,3}
robot_name: walkie_sim
ros_distro: jazzy
ros_domain_id: 42
lidar_port: /dev/ttyUSB0
```

</div>
</div>

<!--
[Timing: 14:43:30–14:47 (3.5m demo)]
[LIVE DEMO]
เวลาแก้ไฟล์ config บนหุ่นยนต์หรือผ่าน SSH เราใช้ nano ครับ (อย่าเพิ่งไป vim วันนี้ เดี๋ยวออกไม่ได้!)
เปิดไฟล์ด้วย nano <path> เลื่อนเคอร์เซอร์ด้วยลูกศร แก้เสร็จกด Ctrl+O ตามด้วย Enter เพื่อเซฟ แล้วกด Ctrl+X เพื่อออก
สังเกตแถบด้านล่างของ nano มันบอกปุ่มลัดไว้ตลอด เครื่องหมาย ^ หมายถึงปุ่ม Ctrl ครับ
-->

---
layout: default
---

# Mini-Drill #1: First Day in `~/walkie_ws` (8 min)

Complete these 4 steps on your own terminal:

```bash
cd ~/walkie_ws
mkdir -p notes
cp config/robot.yaml config/robot.bak.yaml
nano config/robot.yaml
```

1. Inside `nano`, change `robot_name: walkie_sim` → **`robot_name: walkie`**
2. Save (`Ctrl+O` → `Enter`) and exit (`Ctrl+X`)
3. Create `notes/day1.txt` with `touch` and confirm it exists with `ls -la notes`

<!--
[Timing: 14:47–14:55 (8m hands-on)]
[HANDS-ON]
ให้น้องๆ ลองทำ Mini-Drill #1 ด้วยตัวเอง 8 นาทีครับ:
1. เข้าไปใน ~/walkie_ws แล้วสร้างโฟลเดอร์ notes
2. สำรอง config/robot.yaml เป็น config/robot.bak.yaml
3. เปิด config/robot.yaml ด้วย nano แล้วแก้ robot_name เป็น walkie จากนั้นเซฟและออก
4. สร้าง notes/day1.txt แล้ว ls -la notes เช็กดูว่ามาจริงไหม
ติดตรงไหนยกมือเรียก TA ได้เลยครับ!
-->
