---
layout: section
---

# Segment 5: Walkie Treasure Hunt

15:50–16:20 (30 min) · Khemin · Walkie's Missing Startup Code

<!--
[Timing: 15:50–15:51 (1m)]
ถึงเวลาใช้คำสั่ง Linux ที่เรียนมาทั้งหมดลงสนามจริงแล้วครับ!
ช่วงนี้ 30 นาที พี่เขมินทร์จะพาทำกิจกรรม Walkie Treasure Hunt: "Walkie's Missing Startup Code"
ภารกิจคือช่วยกันตามหาชิ้นส่วน startup code ของ Walkie ที่กระจัดกระจายอยู่ตามโฟลเดอร์ต่างๆ ในสถานีครับ
-->

---
layout: default
---

# Mission: Walkie's Missing Startup Code

<div class="grid grid-cols-12 gap-8 items-start mt-4">
<div class="col-span-6 space-y-3">

- **Mission ID:** `WLK-42` — **6 code pieces** scattered across the station
- **Records:** Each piece (`1`–`6`) has a `CODE` value — watch for other robots' logs!
- **Time:** **20 minutes** to hunt after Step 1 *(whole activity ends within 30 min)*
- **Hints:** Ask the instructor anytime — **no penalty**

</div>
<div class="col-span-6 p-5 rounded-lg bg-amber-500/10 border border-amber-500/30 space-y-3">

### Claiming the Prize
1. Join `CODE` values **1 → 6** in numerical order *(no spaces, quotes, or line breaks)*
2. Append to this prefix (keep the `=`):

```text
https://gift.truemoney.com/campaign/?v=
```

3. Open in your browser — **first valid claim wins!** *(Everyone can keep solving after.)*

</div>
</div>

<!--
[Timing: 15:51–15:53 (2m)]
กติกาง่ายๆ ครับ:
- ภารกิจของเราคือรหัส WLK-42 (ระวัง! ใน log จะมีข้อมูลของหุ่นยนต์และภารกิจอื่นปนอยู่ด้วย ให้อ่านดีๆ)
- ตามหาชิ้นส่วน CODE ให้ครบทั้ง 6 ชิ้น (Piece 1 ถึง Piece 6)
- เอาค่า CODE ทั้ง 6 มาต่อกันเรียงตามลำดับ 1–6 แบบไม่มีเว้นวรรค แล้วนำไปต่อท้ายลิงก์ TrueMoney gift voucher
- ใครเปิดลิงก์และกดรับสำเร็จเป็นคนแรกชนะและได้รางวัลไปเลยครับ ส่วนคนอื่นสามารถเล่นต่อให้ครบ 6 ชิ้นได้เลย
- ถ้านึกคำสั่งไม่ออกหรือติดตรงไหน ยกมือถามพี่ได้เลย ไม่มีการหักคะแนนครับ
-->

---
layout: default
---

# Let's Start Together: Step 1

Enter the treasure hunt folder and read the mission brief:

```bash {1,2,3}
cd ~/eic-software-workshop
cd workshops/01-linux-basics/sandbox/walkie-treasure-hunt
cat START_HERE.txt
```

<div class="grid grid-cols-12 gap-8 items-start mt-4">
<div class="col-span-6 space-y-2">

**Guided first step (do this together):**

```bash {1,2,3,4,5}
pwd
ls
cd lab
ls
cat part1.txt
```

</div>
<div class="col-span-6 p-4 rounded-lg bg-teal-500/10 border border-teal-500/30 space-y-1.5 text-sm">

### Your Terminal Toolkit
- `ls -la` — Spot hidden `.dotfiles`
- `cd ..` / `pwd` — Move & check location
- `cat` / `less` — Read notes & long logs
- `grep "TEXT" file` — Search inside logs
- `find . -name ...` — Search by filename

</div>
</div>

<!--
[Timing: 15:53–15:56 (3m guided step 1) + 15:56–16:16 (20m hunt) + 16:16–16:20 (4m wrap-up)]
[HANDS-ON — KEEP THIS SLIDE ON SCREEN DURING THE HUNT]
ให้ทุกคนเข้าโฟลเดอร์ walkie-treasure-hunt พร้อมกันครับ (ใคร clone repo ไว้นานแล้วให้รัน git pull ใน ~/eic-software-workshop ก่อน)
จากนั้นทำ Step 1 ไปพร้อมกันทีละบรรทัด: pwd -> ls -> cd lab -> ls -> cat part1.txt
พอทุกคนเจอ Piece 1 แล้ว เริ่มจับเวลา 20 นาที ลุยหา Piece 2–6 ได้เลยครับ!
ขึ้นสไลด์นี้ค้างไว้บนจอระหว่างเล่นเพื่อให้ดูคำสั่งช่วยเตือนด้านขวาได้ตลอดเวลา
-->
