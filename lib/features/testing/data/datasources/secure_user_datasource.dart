import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureUserDataSource {
  static const _keyUserName = 'user_name';
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  Future<void> saveUserName(String name) async {
    await _storage.write(key: _keyUserName, value: name);
  }

  Future<String?> loadUserName() async {
    return _storage.read(key: _keyUserName);
  }
}
