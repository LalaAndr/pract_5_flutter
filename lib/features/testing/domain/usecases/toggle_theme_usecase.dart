import '../repositories/settings_repository.dart';

class ToggleThemeUseCase {
  final SettingsRepository repository;

  ToggleThemeUseCase(this.repository);

  Future<String> toggle(String currentTheme) async {
    final newTheme = currentTheme == 'light' ? 'dark' : 'light';
    await repository.saveTheme(newTheme);
    return newTheme;
  }
}
