import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../models/task.dart';
import '../services/task_service.dart';
import '../app/di/service_locator.dart';

part 'tasks_provider.g.dart';

@riverpod
class Tasks extends _$Tasks {
  late final TaskService _service;

  @override
  List<Task> build() {
    _service = getIt<TaskService>();
    return [..._service.tasks];
  }

  void addTask(String title, String? desc, String? img) {
    final id = DateTime.now().millisecondsSinceEpoch;

    final task = Task(
      id: id,
      title: title,
      description: desc ?? '',
      createdAt: DateTime.now(),
      isCompleted: false,
      imageUrl: img ?? _service.getImageUrlById(id),
    );

    _service.addTask(task);
    state = [..._service.tasks];
  }

  void toggle(int id) {
    final index = state.indexWhere((t) => t.id == id);
    if (index == -1) return;

    _service.toggleTask(index);
    state = [..._service.tasks];
  }

  Task? delete(int id) {
    final index = state.indexWhere((t) => t.id == id);
    if (index == -1) return null;

    final removed = state[index];
    _service.deleteTask(index);
    state = [..._service.tasks];

    return removed;
  }

  void insertAt(int index, Task task) {
    _service.tasks.insert(index, task);
    state = [..._service.tasks];
  }
}
