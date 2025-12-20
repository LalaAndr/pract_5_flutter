import '../models/online_question.dart';

abstract class OnlineRepository {
  Future<List<OnlineQuestion>> getInformaticsQuestions({int amount = 10});
  Future<List<OnlineQuestion>> getMathQuestions({int amount = 10});
  Future<List<String>> getCategoriesNames();

  Future<String> calculateExpression(String expression);
  Future<String> randomMathExpression();
}
