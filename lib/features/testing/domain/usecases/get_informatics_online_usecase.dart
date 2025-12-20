import '../models/online_question.dart';
import '../repositories/online_repository.dart';

class GetInformaticsOnlineUseCase {
  final OnlineRepository repo;

  GetInformaticsOnlineUseCase(this.repo);

  Future<List<OnlineQuestion>> call({int amount = 10}) {
    return repo.getInformaticsQuestions(amount: amount);
  }
}
