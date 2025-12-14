import '../repositories/tasks_repository.dart';
import '../../domain/models/task.dart';

class DeleteTaskUseCase {
  final TasksRepository _repo;

  DeleteTaskUseCase(this._repo);

  Task? call(int id) => _repo.deleteById(id);
}
