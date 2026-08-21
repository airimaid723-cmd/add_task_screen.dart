import 'package:flutter/material.dart';

/// รวมค่าคงที่และฟังก์ชันช่วยจัดสไตล์ UI ให้ทุกหน้าใช้ร่วมกัน
/// เพื่อให้แอปดูสวยงามและเป็นระบบเดียวกัน

const List<String> kPriorities = ['สูง', 'ปานกลาง', 'ต่ำ'];

const List<String> kCategories = [
  'งานเรียน',
  'งานบ้าน',
  'งานส่วนตัว',
  'งานกลุ่ม',
  'อื่นๆ',
];

Color priorityColor(String priority) {
  switch (priority) {
    case 'สูง':
      return const Color(0xFFEF5350); // แดง
    case 'ปานกลาง':
      return const Color(0xFFFFA726); // ส้ม
    default:
      return const Color(0xFF66BB6A); // เขียว
  }
}

IconData categoryIcon(String category) {
  switch (category) {
    case 'งานเรียน':
      return Icons.school_rounded;
    case 'งานบ้าน':
      return Icons.home_rounded;
    case 'งานส่วนตัว':
      return Icons.person_rounded;
    case 'งานกลุ่ม':
      return Icons.groups_rounded;
    default:
      return Icons.label_rounded;
  }
}

const LinearGradient kAppGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [Color(0xFF6A5AE0), Color(0xFF8E7CF2)],
);
