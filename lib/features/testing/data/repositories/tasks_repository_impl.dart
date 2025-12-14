import '../../domain/repositories/tasks_repository.dart';
import '../../domain/models/task.dart';
import '../../shared/services/task_service.dart';

class TasksRepositoryImpl implements TasksRepository {
  final TaskService _service;

  TasksRepositoryImpl(this._service);

  @override
  List<Task> getAll() => List.unmodifiable(_service.tasks);

  @override
  void add(Task task) => _service.addTask(task);

  @override
  void toggleById(int id) {
    final index = _service.tasks.indexWhere((t) => t.id == id);
    if (index == -1) return;
    _service.toggleTask(index);
  }

  @override
  Task? deleteById(int id) {
    final index = _service.tasks.indexWhere((t) => t.id == id);
    if (index == -1) return null;
    final removed = _service.tasks[index];
    _service.deleteTask(index);
    return removed;
  }

  @override
  void insertAt(int index, Task task) {
    final safe = index.clamp(0, _service.tasks.length);
    _service.tasks.insert(safe, task);
  }

  @override
  String getImageUrlById(int id) => _service.getImageUrlById(id);
}
