import '../repositories/online_repository.dart';

class GetCategoriesUseCase {
  final OnlineRepository repo;

  GetCategoriesUseCase(this.repo);

  Future<List<String>> call() {
    return repo.getCategoriesNames();
  }
}
