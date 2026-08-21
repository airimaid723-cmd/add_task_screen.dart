import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:task_manager_app/models/task.dart';
import 'package:task_manager_app/screens/add_task/add_task_screen.dart';
import 'package:task_manager_app/utils/task_style.dart';

/// การ์ดแสดงข้อมูลงานแต่ละรายการ (แนวคิดเดียวกับ ItemNote เดิม)
/// - แตะที่การ์ด -> ไปหน้าแก้ไข
/// - แตะวงกลม checkbox -> ทำเครื่องหมายว่าทำเสร็จแล้ว
class ItemTask extends StatelessWidget {
  final Task task;
  final VoidCallback onToggleDone;
  final VoidCallback onChanged;

  const ItemTask({
    super.key,
    required this.task,
    required this.onToggleDone,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final color = priorityColor(task.priority);
    final isOverdue =
        !task.isDone && task.dueDate.isBefore(DateTime.now());

    return GestureDetector(
      onTap: () async {
        await Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => AddTaskScreen(task: task)),
        );
        onChanged();
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
          border: Border(left: BorderSide(color: color, width: 5)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: onToggleDone,
              child: Container(
                width: 26,
                height: 26,
                margin: const EdgeInsets.only(top: 2),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: task.isDone ? color : Colors.transparent,
                  border: Border.all(color: color, width: 2),
                ),
                child: task.isDone
                    ? const Icon(Icons.check, size: 16, color: Colors.white)
                    : null,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          decoration: task.isDone
                              ? TextDecoration.lineThrough
                              : null,
                          color: task.isDone ? Colors.grey : Colors.black87,
                        ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (task.description.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      task.description,
                      style: TextStyle(color: Colors.grey.shade600, height: 1.3),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      _Chip(
                        icon: categoryIcon(task.category),
                        label: task.category,
                        color: Colors.indigo,
                      ),
                      _Chip(
                        icon: Icons.flag_rounded,
                        label: task.priority,
                        color: color,
                      ),
                      _Chip(
                        icon: isOverdue
                            ? Icons.warning_amber_rounded
                            : Icons.event_rounded,
                        label: DateFormat('d MMM').format(task.dueDate),
                        color: isOverdue ? Colors.red : Colors.grey.shade700,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _Chip({required this.icon, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11.5,
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
