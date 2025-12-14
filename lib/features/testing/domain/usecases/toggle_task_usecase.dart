import '../repositories/tasks_repository.dart';

class ToggleTaskUseCase {
  final TasksRepository _repo;

  ToggleTaskUseCase(this._repo);

  void call(int id) => _repo.toggleById(id);
}
