import '../models/task.dart';

class TaskService {
  final List<Task> _tasks = [];

  List<Task> get tasks => List.unmodifiable(_tasks);

  // Добавление нового теста
  Task addTask(String title, String? description) {
    final task = Task(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title,
      description: description,
      createdAt: DateTime.now(),
    );
    _tasks.add(task);
    return task;
  }

  // Переключение состояния "выполнен"
  void toggleTask(String id) {
    final i = _tasks.indexWhere((t) => t.id == id);
    if (i == -1) return;
    final old = _tasks[i];
    _tasks[i] = old.copyWith(isCompleted: !old.isCompleted);
  }

  // Удаление теста → вернуть удалённый объект и его индекс
  _DeletedRecord? deleteTask(String id) {
    final i = _tasks.indexWhere((t) => t.id == id);
    if (i == -1) return null;
    final removed = _tasks.removeAt(i);
    return _DeletedRecord(task: removed, index: i);
  }

  // Восстановление теста по индексу (Undo)
  void restoreAt(int index, Task task) {
    if (index < 0 || index > _tasks.length) {
      _tasks.add(task);
    } else {
      _tasks.insert(index, task);
    }
  }
}

// Вспомогательная структура для хранения удалённого теста
class _DeletedRecord {
  final Task task;
  final int index;
  const _DeletedRecord({required this.task, required this.index});
}
