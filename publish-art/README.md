# ภาพสำหรับ publish เกม Lava Run

วาดด้วยสคริปต์ [make-art.ps1](make-art.ps1) ไม่ได้ใช้ภาพของใครมาประกอบ แก้ชื่อเกม ข้อความ หรือสีในสคริปต์แล้วรันใหม่ได้

## ไฟล์

| ไฟล์ | ขนาด | ใช้ทำอะไร |
|---|---|---|
| `icon-512x512.png` | 512×512 | icon ของเกม |
| `thumbnail-1920x1080.png` | 1920×1080 (16:9) | thumbnail หน้าเกม |
| `gamepass-speed-512x512.png` | 512×512 | รูปของ game pass วิ่งเร็วขึ้น (บทที่ 6) |

## อัปโหลด (ทำเองที่ Creator Dashboard)

- **icon:** Creator Dashboard › เกม › Configurations › Places › start place › Icon › เลือก Image › Change › Save Changes
- **thumbnail:** Creator Dashboard › เกม › Configurations › Places › Thumbnails
- **game pass:** Monetization › Passes › Create pass แล้วเลือกรูป `gamepass-speed-512x512.png` เอกสารระบุว่า pass รับ `.jpg`, `.png`, `.bmp` ขนาดไม่เกิน 512×512 และเนื้อหาสำคัญควรอยู่ในวงกลมกลางภาพ

ชื่อเมนูอาจเปลี่ยน ให้เช็กตามหน้าจอจริง

## ข้อความสำหรับหน้าเกม

- **ชื่อ:** Lava Run
- **Description:** Dash across a volcano. Dodge the lava, grab the coins, and hit every checkpoint. Reach the finish, then beat your best time.

## หมายเหตุ

- ภาพเป็นงานวาดแบบง่ายจากสคริปต์ ไม่ใช่ภาพจากในเกม ถ้าอยากได้ thumbnail ที่ตรงกับด่านจริงมากขึ้น เมื่อตกแต่งด่านเสร็จให้ถ่ายภาพจาก Studio มาเพิ่ม (thumbnail ใส่ได้ถึง 10 ภาพ)
- ถ้าสร้าง pass ไม่ได้ (เคยขึ้น "Pass creation failed") ลองรูปนี้ก่อน เพราะอาจเป็นปัญหาที่ไฟล์ภาพเดิม
