# codecraftth.github.io

เว็บ CODECRAFT — ห้องเรียนเขียนโค้ด: **https://codecraftth.github.io/**

repo นี้ใช้สำหรับเผยแพร่เว็บที่โดเมนหลักเท่านั้น ไฟล์เว็บจริงอยู่ที่
[`codecraftth/kuroya`](https://github.com/codecraftth/kuroya) ในโฟลเดอร์ `codecraft/`
(branch `arena/6187de3a-kuroya`)

## การ deploy

Workflow `.github/workflows/pages.yml` จะดึงโฟลเดอร์ `codecraft/` จาก kuroya
แล้ว deploy ขึ้น GitHub Pages เมื่อ:

- push เข้า repo นี้
- กดรันเองที่แท็บ **Actions → Deploy CODECRAFT → Run workflow**
- ครบรอบอัตโนมัติทุก 30 นาที (ทำงานเมื่อ workflow อยู่ใน branch `main`)

> หมายเหตุ: GitHub จะแสดงเว็บที่ `https://codecraftth.github.io/` ได้ก็ต่อเมื่อ
> repo ชื่อ `codecraftth.github.io` ตรงตัวเท่านั้น

## เปิดบน CodeSandbox

เปิดลิงก์นี้ (ต้องล็อกอิน CodeSandbox ด้วยบัญชี GitHub):

**https://codesandbox.io/p/github/codecraftth/codecraftth.github.io/main**

CodeSandbox จะทำงานตามไฟล์ `.codesandbox/tasks.json` ให้เอง:

1. `scripts/fetch-site.sh` ดึงโฟลเดอร์ `codecraft/` จาก kuroya มาไว้ที่ `.site/`
2. `scripts/serve.py` เปิดเว็บที่พอร์ต 8000 และแสดงหน้า preview ให้

ถ้าแก้เว็บใน kuroya แล้ว ให้รัน task **Update site from kuroya** แล้วรีเฟรช preview

รันในเครื่องตัวเองก็ใช้คำสั่งเดียวกัน:

```bash
bash scripts/fetch-site.sh
python3 scripts/serve.py   # เปิด http://localhost:8000/
```

### แบบ sandbox ของตัวเอง (ไม่เชื่อมกับ Git)

1. CodeSandbox → **Create** → **Devbox** → เลือก template เปล่า (เช่น *Static* / *HTML + CSS* / *Python*)
2. เปิด Terminal ใน devbox แล้ววางคำสั่งนี้:

```bash
curl -fsSL https://raw.githubusercontent.com/codecraftth/codecraftth.github.io/main/scripts/codesandbox-standalone.sh | bash
```

ไฟล์เว็บทั้งหมดจะถูกคัดลอกเข้า sandbox (ไม่ผูกกับ Git) และเปิดเว็บที่พอร์ต 8000
ครั้งต่อไปที่เปิด sandbox เว็บจะรันเองจาก `.codesandbox/tasks.json`

## ซ่อนไฟล์ต้นฉบับ (ตั้ง kuroya เป็น Private)

repo นี้ (public) มีแค่ workflow กับสคริปต์เล็ก ๆ ไม่มีไฟล์เว็บอยู่ข้างใน
ไฟล์เว็บอยู่ใน kuroya ซึ่งตั้งเป็น Private ได้ โดยเว็บที่ https://codecraftth.github.io/ ยังใช้ได้:

1. สร้าง token: GitHub → Settings → Developer settings → Fine-grained tokens → Generate new token
   - Repository access: **Only select repositories → codecraftth/kuroya**
   - Permissions: **Contents → Read-only**
2. ใส่ token ใน repo นี้: Settings → Secrets and variables → Actions → New repository secret
   - Name: `KUROYA_TOKEN` / Secret: token จากข้อ 1
3. ตั้ง kuroya เป็น Private: kuroya → Settings → Danger Zone → Change visibility → Private

> ลิงก์ `https://codecraftth.github.io/kuroya/` จะหยุดทำงานเมื่อ kuroya เป็น Private (บัญชีฟรี)
> สคริปต์ CodeSandbox ต้องตั้ง `GH_TOKEN` ก่อนรันเมื่อ kuroya เป็น Private
