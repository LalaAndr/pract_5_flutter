import '../repositories/online_repository.dart';

class RandomExpressionUseCase {
  final OnlineRepository repo;

  RandomExpressionUseCase(this.repo);

  Future<String> call() {
    return repo.randomMathExpression();
  }
}
