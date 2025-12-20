import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/repositories/settings_repository.dart';
import '../../domain/usecases/toggle_theme_usecase.dart';
import '../../../../core/di/service_locator.dart';

part 'settings_provider.g.dart';

@riverpod
class AppTheme extends _$AppTheme {
  @override
  String build() {
    _loadOnStart();
    return 'light';
  }

  Future<void> _loadOnStart() async {
    final repository = getIt<SettingsRepository>();
    final savedTheme = await repository.loadTheme();
    if (savedTheme != null) {
      state = savedTheme;
    }
  }

  Future<void> toggle(ToggleThemeUseCase useCase) async {
    state = await useCase.toggle(state);
  }
}
