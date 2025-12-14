import '../repositories/tasks_repository.dart';
import '../../domain/models/task.dart';

class GetTasksUseCase {
  final TasksRepository _repo;

  GetTasksUseCase(this._repo);

  List<Task> call() => _repo.getAll();
}
