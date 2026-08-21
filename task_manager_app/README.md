# Task Manager App (ต่อยอดจากใบงาน My Diary)

แอปนี้สร้างต่อยอดจากใบงานเดิม (My Diary) โดยใช้ **แนวทางเดียวกันทุกอย่าง**:

| ใบงานเดิม (My Diary) | แอปใหม่ (Task Manager) |
|---|---|
| `models/note.dart` | `models/task.dart` |
| `repository/note_repository.dart` (sqflite CRUD) | `repository/task_repository.dart` (sqflite CRUD) |
| `screens/home_screen.dart` (แสดงรายการ) | `screens/home_screen.dart` (แสดงรายการ + กรองสถานะ) |
| `screens/add-note/add_note_screen.dart` (เพิ่ม/แก้ไข/ลบ) | `screens/add_task/add_task_screen.dart` (เพิ่ม/แก้ไข/ลบ) |
| `screens/widgts/item_note.dart` (การ์ดรายการ) | `screens/widgets/item_task.dart` (การ์ดรายการ) |

ครบทั้ง 4 ฟังก์ชันตามที่โจทย์กำหนด:
- **แสดงผล** – `HomeScreen` ดึงข้อมูลด้วย `FutureBuilder` + กรอง "ทั้งหมด / ยังไม่เสร็จ / เสร็จแล้ว"
- **บันทึกข้อมูล** – ปุ่ม "เพิ่มงาน" → `AddTaskScreen` → `TaskRepository.insert()`
- **แก้ไขข้อมูล** – แตะการ์ดงาน → `AddTaskScreen` (โหมดแก้ไข) → `TaskRepository.update()`
- **ลบข้อมูล** – ปุ่มถังขยะในหน้าแก้ไข → `TaskRepository.delete()`

## จุดที่ปรับ UI ให้สวยงามขึ้น
- ส่วนหัวแบบ Gradient พร้อม Filter Chip แบบเลื่อนเลือกได้
- การ์ดงานมีเงา (shadow) ขอบสีบอกระดับความสำคัญ (High/Medium/Low)
- ปุ่มเลือกหมวดหมู่แบบ ChoiceChip พร้อมไอคอน
- ปุ่มเลือกระดับความสำคัญแบบสีสันชัดเจน
- Date Picker เลือกวันครบกำหนด พร้อมแสดงผลเป็นภาษาไทย
- Empty State (หน้าจอตอนไม่มีข้อมูล) มีไอคอนและข้อความแนะนำ

## วิธีใช้งาน (นำไปรันในเครื่องตัวเอง)
เนื่องจากไฟล์นี้มีเฉพาะโค้ด (โฟลเดอร์ `lib/` และ `pubspec.yaml`) ไม่ได้แนบไฟล์ platform (android/ios) มาด้วย
ให้ทำตามขั้นตอนนี้:

1. สร้างโปรเจกต์ Flutter ใหม่ในเครื่อง:
   ```bash
   flutter create task_manager_app
   ```
2. คัดลอกไฟล์ `lib/` และ `pubspec.yaml` จากที่ดาวน์โหลดนี้ ไปทับของเดิมในโปรเจกต์ที่สร้าง
3. ติดตั้งแพ็กเกจ:
   ```bash
   flutter pub get
   ```
4. รันแอป:
   ```bash
   flutter run
   ```

## Dependencies ที่ใช้ (เหมือนใบงานเดิม)
- `sqflite` – ฐานข้อมูล SQLite บนเครื่อง
- `path` – สร้าง path ของไฟล์ฐานข้อมูล
- `intl` – จัดรูปแบบวันที่ (รองรับภาษาไทย)
