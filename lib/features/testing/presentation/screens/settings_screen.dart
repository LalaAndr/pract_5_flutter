import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/service_locator.dart';
import '../../domain/usecases/toggle_theme_usecase.dart';
import '../providers/settings_provider.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(appThemeProvider);
    final toggleThemeUseCase = getIt<ToggleThemeUseCase>();

    return Scaffold(
      appBar: AppBar(title: const Text('Настройки')),
      body: SwitchListTile(
        title: const Text('Тёмная тема'),
        value: theme == 'dark',
        onChanged: (_) async {
          await ref
              .read(appThemeProvider.notifier)
              .toggle(toggleThemeUseCase);
        },
      ),
    );
  }
}
