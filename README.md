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
