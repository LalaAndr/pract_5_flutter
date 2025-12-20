import '../../domain/repositories/auth_repository.dart';
import '../datasources/secure_user_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final SecureUserDataSource dataSource;

  AuthRepositoryImpl(this.dataSource);

  @override
  Future<void> saveUserName(String name) {
    return dataSource.saveUserName(name);
  }

  @override
  Future<String?> loadUserName() {
    return dataSource.loadUserName();
  }
}
