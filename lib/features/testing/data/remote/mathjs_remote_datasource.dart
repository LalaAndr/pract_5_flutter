import 'dart:math';
import 'package:dio/dio.dart';

class MathJsRemoteDataSource {
  final Dio dio;
  final _random = Random();

  MathJsRemoteDataSource(this.dio);

  Future<String> calculate(String expression) async {
    final response = await dio.get<String>(
      'https://api.mathjs.org/v4/',
      queryParameters: {'expr': expression},
      options: Options(responseType: ResponseType.plain),
    );
    return response.data ?? 'Ошибка вычисления';
  }

  Future<String> randomCalculation() async {
    final a = _random.nextInt(10) + 1;
    final b = _random.nextInt(10) + 1;
    final op = ['+', '-', '*'][_random.nextInt(3)];

    final expr = '$a$op$b';
    final result = await calculate(expr);

    return '$expr = $result';
  }
}
