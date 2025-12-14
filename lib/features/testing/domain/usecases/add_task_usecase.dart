import '../repositories/tasks_repository.dart';
import '../../domain/models/task.dart';

class AddTaskUseCase {
  final TasksRepository _repo;

  AddTaskUseCase(this._repo);

  void call({
    required int id,
    required String title,
    required String description,
    required DateTime createdAt,
    required bool isCompleted,
    String? imageUrl,
  }) {
    final task = Task(
      id: id,
      title: title,
      description: description,
      createdAt: createdAt,
      isCompleted: isCompleted,
      imageUrl: imageUrl ?? _repo.getImageUrlById(id),
    );

    _repo.add(task);
  }
}
