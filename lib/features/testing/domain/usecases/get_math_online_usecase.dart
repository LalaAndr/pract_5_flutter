import '../models/online_question.dart';
import '../repositories/online_repository.dart';

class GetMathOnlineUseCase {
  final OnlineRepository repo;

  GetMathOnlineUseCase(this.repo);

  Future<List<OnlineQuestion>> call({int amount = 10}) {
    return repo.getMathQuestions(amount: amount);
  }
}
