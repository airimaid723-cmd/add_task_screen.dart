import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:task_manager_app/models/task.dart';
import 'package:task_manager_app/repository/task_repository.dart';
import 'package:task_manager_app/utils/task_style.dart';

/// หน้าเพิ่ม/แก้ไขงาน (แนวคิดเดียวกับ AddNoteScreen เดิม)
/// ถ้า task == null -> โหมดเพิ่มใหม่ (insert)
/// ถ้า task != null -> โหมดแก้ไข (update) และมีปุ่มลบ (delete)
class AddTaskScreen extends StatefulWidget {
  final Task? task;
  const AddTaskScreen({super.key, required this.task});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final _title = TextEditingController();
  final _description = TextEditingController();
  late String _category;
  late String _priority;
  late DateTime _dueDate;

  bool get _isEditing => widget.task != null;

  @override
  void initState() {
    super.initState();
    _category = kCategories.first;
    _priority = kPriorities[1];
    _dueDate = DateTime.now();

    if (widget.task != null) {
      _title.text = widget.task!.title;
      _description.text = widget.task!.description;
      _category = widget.task!.category;
      _priority = widget.task!.priority;
      _dueDate = widget.task!.dueDate;
    }
  }

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFF6A5AE0),
        foregroundColor: Colors.white,
        title: Text(_isEditing ? 'แก้ไขงาน' : 'เพิ่มงานใหม่'),
        actions: [
          if (_isEditing)
            IconButton(
              tooltip: 'ลบงาน',
              onPressed: _confirmDelete,
              icon: const Icon(Icons.delete_outline_rounded),
            ),
          IconButton(
            tooltip: 'บันทึก',
            onPressed: _save,
            icon: const Icon(Icons.check_rounded),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          _card(
            child: TextField(
              controller: _title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              decoration: const InputDecoration(
                border: InputBorder.none,
                hintText: 'ชื่องาน',
              ),
            ),
          ),
          const SizedBox(height: 14),
          _card(
            child: TextField(
              controller: _description,
              maxLines: 4,
              decoration: const InputDecoration(
                border: InputBorder.none,
                hintText: 'รายละเอียดเพิ่มเติม...',
              ),
            ),
          ),
          const SizedBox(height: 14),
          _sectionLabel('หมวดหมู่'),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: kCategories.map((c) {
              final selected = _category == c;
              return ChoiceChip(
                label: Text(c),
                avatar: Icon(categoryIcon(c),
                    size: 16,
                    color: selected ? Colors.white : Colors.indigo),
                selected: selected,
                selectedColor: const Color(0xFF6A5AE0),
                labelStyle: TextStyle(
                  color: selected ? Colors.white : Colors.black87,
                  fontWeight: FontWeight.w600,
                ),
                backgroundColor: Colors.white,
                onSelected: (_) => setState(() => _category = c),
              );
            }).toList(),
          ),
          const SizedBox(height: 18),
          _sectionLabel('ระดับความสำคัญ'),
          Row(
            children: kPriorities.map((p) {
              final selected = _priority == p;
              final color = priorityColor(p);
              return Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _priority = p),
                  child: Container(
                    margin: const EdgeInsets.only(right: 8),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: selected ? color : Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: color, width: 1.5),
                    ),
                    child: Text(
                      p,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: selected ? Colors.white : color,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 18),
          _sectionLabel('วันครบกำหนด'),
          _card(
            child: InkWell(
              onTap: _pickDate,
              child: Row(
                children: [
                  const Icon(Icons.calendar_month_rounded,
                      color: Color(0xFF6A5AE0)),
                  const SizedBox(width: 10),
                  Text(
                    DateFormat('EEEE d MMMM yyyy', 'th').format(_dueDate),
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionLabel(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 8, top: 2),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: Colors.grey.shade700,
          ),
        ),
      );

  Widget _card({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: child,
    );
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _dueDate,
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now().add(const Duration(days: 365 * 2)),
    );
    if (picked != null) {
      setState(() => _dueDate = picked);
    }
  }

  Future<void> _save() async {
    if (_title.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('กรุณากรอกชื่องาน')),
      );
      return;
    }

    if (_isEditing) {
      final updated = Task(
        id: widget.task!.id,
        title: _title.text.trim(),
        description: _description.text.trim(),
        category: _category,
        priority: _priority,
        dueDate: _dueDate,
        createdAt: widget.task!.createdAt,
        isDone: widget.task!.isDone,
      );
      await TaskRepository.update(task: updated);
    } else {
      final task = Task(
        title: _title.text.trim(),
        description: _description.text.trim(),
        category: _category,
        priority: _priority,
        dueDate: _dueDate,
        createdAt: DateTime.now(),
      );
      await TaskRepository.insert(task: task);
    }

    if (mounted) Navigator.pop(context);
  }

  void _confirmDelete() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('ยืนยันการลบ'),
        content: const Text('คุณต้องการลบงานนี้ใช่หรือไม่?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('ยกเลิก'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              await TaskRepository.delete(task: widget.task!);
              if (mounted) Navigator.pop(context);
            },
            child: const Text('ลบ', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
