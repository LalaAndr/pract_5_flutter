import 'dart:math';

import '../../domain/models/online_question.dart';
import '../../domain/repositories/online_repository.dart';
import '../remote/mathjs_remote_datasource.dart';
import '../remote/trivia_api.dart';

class OnlineRepositoryImpl implements OnlineRepository {
  final TriviaApi triviaApi;
  final MathJsRemoteDataSource mathJs;

  OnlineRepositoryImpl({
    required this.triviaApi,
    required this.mathJs,
  });

  static const int _informaticsCategoryId = 18;
  static const int _mathCategoryId = 19;

  @override
  Future<List<OnlineQuestion>> getInformaticsQuestions({int amount = 10}) async {
    final resp = await triviaApi.getQuestions(
      amount,
      category: _informaticsCategoryId,
      difficulty: 'easy',
      type: 'multiple',
    );
    return resp.results.map(_mapQuestion).toList();
  }

  @override
  Future<List<OnlineQuestion>> getMathQuestions({int amount = 10}) async {
    final resp = await triviaApi.getQuestions(
      amount,
      category: _mathCategoryId,
      difficulty: 'easy',
      type: 'multiple',
    );
    return resp.results.map(_mapQuestion).toList();
  }

  @override
  Future<List<String>> getCategoriesNames() async {
    final resp = await triviaApi.getCategories();
    return resp.categories.map((c) => c.name).toList();
  }

  @override
  Future<String> calculateExpression(String expression) {
    return mathJs.calculate(expression);
  }

  @override
  Future<String> randomMathExpression() {
    return mathJs.randomCalculation();
  }

  OnlineQuestion _mapQuestion(dynamic dto) {
    // dto — TriviaQuestionDto, но не тащим тип в domain
    final correct = dto.correctAnswer as String;
    final answers = <String>[correct, ...dto.incorrectAnswers as List<String>];

    answers.shuffle(Random());

    return OnlineQuestion(
      category: dto.category as String,
      difficulty: dto.difficulty as String,
      question: dto.question as String,
      answers: answers,
      correctAnswer: correct,
    );
  }
}
