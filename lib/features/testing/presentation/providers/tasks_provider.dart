import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/models/task.dart';
import '../../../../core/di/service_locator.dart';

import '../../domain/usecases/get_tasks_usecase.dart';
import '../../domain/usecases/add_task_usecase.dart';
import '../../domain/usecases/toggle_task_usecase.dart';
import '../../domain/usecases/delete_task_usecase.dart';
import '../../domain/usecases/insert_task_usecase.dart';

part 'tasks_provider.g.dart';

@riverpod
class Tasks extends _$Tasks {
  late final GetTasksUseCase _get;
  late final AddTaskUseCase _add;
  late final ToggleTaskUseCase _toggle;
  late final DeleteTaskUseCase _delete;
  late final InsertTaskUseCase _insert;

  @override
  List<Task> build() {
    _get = getIt<GetTasksUseCase>();
    _add = getIt<AddTaskUseCase>();
    _toggle = getIt<ToggleTaskUseCase>();
    _delete = getIt<DeleteTaskUseCase>();
    _insert = getIt<InsertTaskUseCase>();

    return _get();
  }

  void addTask(String title, String? desc, String? img) {
    final id = DateTime.now().millisecondsSinceEpoch;

    _add(
      id: id,
      title: title,
      description: desc ?? '',
      createdAt: DateTime.now(),
      isCompleted: false,
      imageUrl: img,
    );

    state = _get();
  }

  void toggle(int id) {
    _toggle(id);
    state = _get();
  }

  Task? delete(int id) {
    final removed = _delete(id);
    state = _get();
    return removed;
  }

  void insertAt(int index, Task task) {
    _insert(index, task);
    state = _get();
  }
}
