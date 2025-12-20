import '../repositories/auth_repository.dart';

class SaveUserUseCase {
  final AuthRepository repository;

  SaveUserUseCase(this.repository);

  Future<void> call(String name) {
    return repository.saveUserName(name);
  }
}
