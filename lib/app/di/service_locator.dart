import 'package:get_it/get_it.dart';
import '../../services/task_service.dart';

final GetIt getIt = GetIt.instance;

void setupDI() {
  if (!getIt.isRegistered<TaskService>()) {
    getIt.registerLazySingleton<TaskService>(
          () => TaskService(),
    );
  }
}
