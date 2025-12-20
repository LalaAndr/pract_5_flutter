import '../repositories/online_repository.dart';

class CalculateExpressionUseCase {
  final OnlineRepository repo;

  CalculateExpressionUseCase(this.repo);

  Future<String> call(String expr) {
    return repo.calculateExpression(expr);
  }
}
