import 'package:json_annotation/json_annotation.dart';

import 'trivia_question_dto.dart';

part 'trivia_questions_response.g.dart';

@JsonSerializable()
class TriviaQuestionsResponse {
  @JsonKey(name: 'response_code')
  final int responseCode;

  final List<TriviaQuestionDto> results;

  TriviaQuestionsResponse({
    required this.responseCode,
    required this.results,
  });

  factory TriviaQuestionsResponse.fromJson(Map<String, dynamic> json) =>
      _$TriviaQuestionsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$TriviaQuestionsResponseToJson(this);
}
