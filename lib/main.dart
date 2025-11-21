import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'routes/app_router.dart';
import 'services/task_service.dart';
import 'state/user_state_provider.dart';

final getIt = GetIt.instance;

void main() {
  getIt.registerLazySingleton<TaskService>(() => TaskService());
  runApp(const AppWrapper());
}

class AppWrapper extends StatelessWidget {
  const AppWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return UserStateProvider(
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        routerConfig: appRouter,
        title: 'Тестирование учащихся',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
          useMaterial3: true,
        ),
        darkTheme: ThemeData.dark(),
      ),
    );
  }
}
