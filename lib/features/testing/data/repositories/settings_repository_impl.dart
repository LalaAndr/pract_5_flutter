import '../../domain/repositories/settings_repository.dart';
import '../datasources/theme_prefs_datasource.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  final ThemePrefsDataSource dataSource;

  SettingsRepositoryImpl(this.dataSource);

  @override
  Future<String?> loadTheme() {
    return dataSource.loadTheme();
  }

  @override
  Future<void> saveTheme(String theme) {
    return dataSource.saveTheme(theme);
  }
}
