/// โมเดลข้อมูลของงาน (Task)
/// เทียบเท่ากับ Note ในใบงานเดิม แต่เพิ่มฟิลด์ priority, category และ isDone
/// เพื่อให้ UI แสดงผลได้สวยงามและมีข้อมูลให้จัดการมากขึ้น
class Task {
  int? id;
  String title;
  String description;
  String category; // เช่น งานเรียน, งานบ้าน, งานส่วนตัว
  String priority; // High, Medium, Low
  DateTime dueDate;
  DateTime createdAt;
  bool isDone;

  Task({
    this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.priority,
    required this.dueDate,
    required this.createdAt,
    this.isDone = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'category': category,
      'priority': priority,
      'dueDate': dueDate.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
      'isDone': isDone ? 1 : 0,
    };
  }

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'] as int,
      title: map['title'] as String,
      description: map['description'] as String,
      category: map['category'] as String,
      priority: map['priority'] as String,
      dueDate: DateTime.parse(map['dueDate'] as String),
      createdAt: DateTime.parse(map['createdAt'] as String),
      isDone: (map['isDone'] as int) == 1,
    );
  }
}
