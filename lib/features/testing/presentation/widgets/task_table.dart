import 'package:flutter/material.dart';
import '../../domain/models/task.dart';
import 'task_row.dart';

class TaskTable extends StatelessWidget {
  final List<Task> tasks;
  final ValueChanged<int> onToggle;
  final ValueChanged<int> onDelete;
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
    return Scaffold(
      body: tasks.isEmpty
          ? const Center(
        child: Text(
          'Нет тестов. Нажмите +, чтобы добавить новый.',
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.only(bottom: 80),
        itemCount: tasks.length,
        itemBuilder: (context, i) => TaskRow(
          task: tasks[i],
          onToggle: onToggle,
          onDelete: onDelete,
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: onAddTap,
        icon: const Icon(Icons.add),
        label: const Text('Добавить тест'),
      ),
    );
  }
}
