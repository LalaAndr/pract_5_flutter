import 'package:get_it/get_it.dart';

import '../../features/testing/shared/services/task_service.dart';
import '../../features/testing/data/repositories/tasks_repository_impl.dart';
import '../../features/testing/domain/repositories/tasks_repository.dart';

import '../../features/testing/domain/usecases/get_tasks_usecase.dart';
import '../../features/testing/domain/usecases/add_task_usecase.dart';
import '../../features/testing/domain/usecases/toggle_task_usecase.dart';
import '../../features/testing/domain/usecases/delete_task_usecase.dart';
import '../../features/testing/domain/usecases/insert_task_usecase.dart';

final GetIt getIt = GetIt.instance;

void setupDI() {
  if (!getIt.isRegistered<TaskService>()) {
    getIt.registerLazySingleton<TaskService>(() => TaskService());
  }

  if (!getIt.isRegistered<TasksRepository>()) {
    getIt.registerLazySingleton<TasksRepository>(
          () => TasksRepositoryImpl(getIt<TaskService>()),
    );
  }

  if (!getIt.isRegistered<GetTasksUseCase>()) {
    getIt.registerLazySingleton(() => GetTasksUseCase(getIt<TasksRepository>()));
  }
  if (!getIt.isRegistered<AddTaskUseCase>()) {
    getIt.registerLazySingleton(() => AddTaskUseCase(getIt<TasksRepository>()));
  }
  if (!getIt.isRegistered<ToggleTaskUseCase>()) {
    getIt.registerLazySingleton(() => ToggleTaskUseCase(getIt<TasksRepository>()));
  }
  if (!getIt.isRegistered<DeleteTaskUseCase>()) {
    getIt.registerLazySingleton(() => DeleteTaskUseCase(getIt<TasksRepository>()));
  }
  if (!getIt.isRegistered<InsertTaskUseCase>()) {
    getIt.registerLazySingleton(() => InsertTaskUseCase(getIt<TasksRepository>()));
  }
}
