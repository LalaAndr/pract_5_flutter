abstract class SettingsRepository {
  Future<String?> loadTheme();
  Future<void> saveTheme(String theme);
}
