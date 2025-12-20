import 'package:shared_preferences/shared_preferences.dart';

class ThemePrefsDataSource {
  static const String _themeKey = 'app_theme';

  Future<String?> loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_themeKey);
  }

  Future<void> saveTheme(String theme) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_themeKey, theme);
  }
}
