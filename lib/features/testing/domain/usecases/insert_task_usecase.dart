import '../repositories/tasks_repository.dart';
import '../../domain/models/task.dart';

class InsertTaskUseCase {
  final TasksRepository _repo;

  InsertTaskUseCase(this._repo);

  void call(int index, Task task) => _repo.insertAt(index, task);
}
