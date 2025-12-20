import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';

import '../../features/testing/data/remote/mathjs_remote_datasource.dart';
import '../../features/testing/shared/services/task_service.dart';
import '../../features/testing/data/repositories/tasks_repository_impl.dart';
import '../../features/testing/domain/repositories/tasks_repository.dart';

import '../../features/testing/domain/usecases/get_tasks_usecase.dart';
import '../../features/testing/domain/usecases/add_task_usecase.dart';
import '../../features/testing/domain/usecases/toggle_task_usecase.dart';
import '../../features/testing/domain/usecases/delete_task_usecase.dart';
import '../../features/testing/domain/usecases/insert_task_usecase.dart';

import '../../../features/testing/data/datasources/theme_prefs_datasource.dart';
import '../../../features/testing/data/datasources/secure_user_datasource.dart';
import '../../../features/testing/data/repositories/settings_repository_impl.dart';
import '../../../features/testing/data/repositories/auth_repository_impl.dart';
import '../../../features/testing/domain/repositories/settings_repository.dart';
import '../../../features/testing/domain/repositories/auth_repository.dart';
import '../../../features/testing/domain/usecases/toggle_theme_usecase.dart';
import '../../../features/testing/domain/usecases/save_user_usecase.dart';
import '../../../features/testing/domain/usecases/load_user_usecase.dart';

import '../../../features/testing/data/remote/trivia_api.dart';
import '../../../features/testing/data/repositories/online_repository_impl.dart';
import '../../../features/testing/domain/repositories/online_repository.dart';
import '../../../features/testing/domain/usecases/get_informatics_online_usecase.dart';
import '../../../features/testing/domain/usecases/get_math_online_usecase.dart';
import '../../../features/testing/domain/usecases/get_categories_usecase.dart';
import '../../../features/testing/domain/usecases/calculate_expression_usecase.dart';
import '../../../features/testing/domain/usecases/random_expression_usecase.dart';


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

  getIt.registerLazySingleton(() => ThemePrefsDataSource());
  getIt.registerLazySingleton<SettingsRepository>(
          () => SettingsRepositoryImpl(getIt()));
  getIt.registerLazySingleton(() => ToggleThemeUseCase(getIt()));

  getIt.registerLazySingleton(() => SecureUserDataSource());
  getIt.registerLazySingleton<AuthRepository>(
          () => AuthRepositoryImpl(getIt()));
  getIt.registerLazySingleton(() => SaveUserUseCase(getIt()));
  getIt.registerLazySingleton(() => LoadUserUseCase(getIt()));


  if (!getIt.isRegistered<Dio>(instanceName: 'triviaDio')) {
    getIt.registerLazySingleton<Dio>(
          () => Dio(BaseOptions(connectTimeout: const Duration(seconds: 10))),
      instanceName: 'triviaDio',
    );
  }

  if (!getIt.isRegistered<TriviaApi>()) {
    getIt.registerLazySingleton<TriviaApi>(
          () => TriviaApi(getIt<Dio>(instanceName: 'triviaDio')),
    );
  }

  if (!getIt.isRegistered<OnlineRepository>()) {
    getIt.registerLazySingleton<OnlineRepository>(
          () => OnlineRepositoryImpl(
        triviaApi: getIt<TriviaApi>(),
        mathJs: getIt<MathJsRemoteDataSource>(),
      ),
    );
  }



  getIt.registerLazySingleton<Dio>(
        () => Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
      ),
    ),
    instanceName: 'mathJsDio',
  );

  getIt.registerLazySingleton(
        () => MathJsRemoteDataSource(
      getIt<Dio>(instanceName: 'mathJsDio'),
    ),
  );

  if (!getIt.isRegistered<CalculateExpressionUseCase>()) {
    getIt.registerLazySingleton(
          () => CalculateExpressionUseCase(
        getIt<OnlineRepository>(),
      ),
    );
  }

  if (!getIt.isRegistered<RandomExpressionUseCase>()) {
    getIt.registerLazySingleton(
          () => RandomExpressionUseCase(
        getIt<OnlineRepository>(),
      ),
    );
  }
}
