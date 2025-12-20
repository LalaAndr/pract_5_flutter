import '../repositories/auth_repository.dart';

class LoadUserUseCase {
  final AuthRepository repository;

  LoadUserUseCase(this.repository);

  Future<String?> call() {
    return repository.loadUserName();
  }
}
