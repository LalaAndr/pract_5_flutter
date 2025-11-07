import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../models/task.dart';
import '../services/task_service.dart';

class TaskRow extends StatelessWidget {
  final Task task;
  final ValueChanged<int> onToggle;
  final ValueChanged<int> onDelete;

  const TaskRow({
    super.key,
    required this.task,
    required this.onToggle,
    required this.onDelete,
  });

  String getImageUrlById(int id) {
    switch (id) {
      case 1:
        return 'https://cdn-icons-png.flaticon.com/512/2920/2920277.png';
      case 2:
        return 'https://cdn-icons-png.flaticon.com/512/3135/3135715.png';
      case 3:
        return 'https://cdn-icons-png.flaticon.com/512/1281/1281161.png';
      case 4:
        return 'https://cdn-icons-png.flaticon.com/512/236/236832.png';
      case 5:
        return 'https://cdn-icons-png.flaticon.com/512/1828/1828884.png';
      default:
        return 'https://cdn-icons-png.flaticon.com/512/3565/3565418.png';
    }
  }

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
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: CachedNetworkImage(
            imageUrl: getImageUrlById(task.id),
            width: 50,
            height: 50,
            fit: BoxFit.cover,
            placeholder: (context, url) => const SizedBox(
              width: 50,
              height: 50,
              child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
            ),
            errorWidget: (context, url, error) => const Icon(
              Icons.image_not_supported,
              color: Colors.grey,
              size: 40,
            ),
          ),
        ),
        title: Text(
          task.title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            decoration: task.isCompleted
                ? TextDecoration.lineThrough
                : TextDecoration.none,
          ),
        ),
        subtitle: Text(
          'Создано: ${task.createdAt.day.toString().padLeft(2, '0')}.'
              '${task.createdAt.month.toString().padLeft(2, '0')}.'
              '${task.createdAt.year}',
          style: const TextStyle(fontSize: 12),
        ),
        trailing: Checkbox(
          value: task.isCompleted,
          onChanged: (_) => onToggle(task.id),
        ),
      ),
    );
  }
}
