// Таблица со списком тестов

import 'package:flutter/material.dart';
import '../models/task.dart';
import 'task_row.dart';

class TaskTable extends StatelessWidget {
  final List<Task> tasks;
  final ValueChanged<String> onToggle;
  final ValueChanged<String> onDelete;
  final VoidCallback onAddTap;

  const TaskTable({
    super.key,
    required this.tasks,
    required this.onToggle,
    required this.onDelete,
    required this.onAddTap,
  });

  @override
  Widget build(BuildContext context) {
    if (tasks.isEmpty) {
      return const Center(child: Text('Нет тестов. Нажмите + чтобы добавить.'));
    }

    return Stack(
      children: [
        ListView.builder(
          itemCount: tasks.length,
          itemBuilder: (context, i) => TaskRow(
            task: tasks[i],
            onToggle: onToggle,
            onDelete: onDelete,
          ),
        ),
        Positioned(
          bottom: 16,
          right: 16,
          child: FloatingActionButton(
            onPressed: onAddTap,
            child: const Icon(Icons.add),
          ),
        ),
      ],
    );
  }
}
