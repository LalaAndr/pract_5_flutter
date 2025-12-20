abstract class AuthRepository {
  Future<void> saveUserName(String name);
  Future<String?> loadUserName();
}
