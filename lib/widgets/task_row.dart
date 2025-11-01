// ===== WIDGETS LAYER =====
// Элемент списка: чекбокс + свайп для удаления

import 'package:flutter/material.dart';
import '../models/task.dart';

class TaskRow extends StatelessWidget {
  final Task task;
  final ValueChanged<String> onToggle;
  final ValueChanged<String> onDelete;

  const TaskRow({
    super.key,
    required this.task,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(task.id),
      background: Container(
        color: Colors.red.shade400,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 16),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onDelete(task.id),
      child: ListTile(
        leading: Checkbox(
          value: task.isCompleted,
          onChanged: (_) => onToggle(task.id),
        ),
        title: Text(
          task.title,
          style: TextStyle(
            decoration: task.isCompleted
                ? TextDecoration.lineThrough
                : TextDecoration.none,
          ),
        ),
        subtitle: Text(
          'Создано: ${task.createdAt.day.toString().padLeft(2,'0')}.'
              '${task.createdAt.month.toString().padLeft(2,'0')}.'
              '${task.createdAt.year}',
          style: const TextStyle(fontSize: 12),
        ),
      ),
    );
  }
}
