import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/di/service_locator.dart';
import 'app/router/app_router.dart';
import 'features/testing/presentation/providers/settings_provider.dart';
import 'utils/app_theme.dart' as app_theme;

void main() {
  setupDI();
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(appThemeProvider);

    return MaterialApp.router(
      routerConfig: appRouter,
      theme: app_theme.AppTheme.light,
      darkTheme: app_theme.AppTheme.dark,
      themeMode: theme == 'dark'
          ? ThemeMode.dark
          : ThemeMode.light,
    );
  }
}
