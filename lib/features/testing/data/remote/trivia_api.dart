import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../remote_dto/trivia_categories_response.dart';
import '../remote_dto/trivia_questions_response.dart';
import '../remote_dto/trivia_token_response.dart';

part 'trivia_api.g.dart';

@RestApi(baseUrl: 'https://opentdb.com/')
abstract class TriviaApi {
  factory TriviaApi(Dio dio, {String baseUrl}) = _TriviaApi;

  @GET('/api_category.php')
  Future<TriviaCategoriesResponse> getCategories();

  @GET('/api_token.php')
  Future<TriviaTokenResponse> requestToken(
      @Query('command') String command,
      );

  @GET('/api.php')
  Future<TriviaQuestionsResponse> getQuestions(
      @Query('amount') int amount, {
        @Query('category') int? category,
        @Query('difficulty') String? difficulty,
        @Query('type') String? type,
        @Query('token') String? token,
      });
}
