import 'package:json_annotation/json_annotation.dart';

part 'trivia_question_dto.g.dart';

@JsonSerializable()
class TriviaQuestionDto {
  final String category;
  final String type;
  final String difficulty;
  final String question;

  @JsonKey(name: 'correct_answer')
  final String correctAnswer;

  @JsonKey(name: 'incorrect_answers')
  final List<String> incorrectAnswers;

  TriviaQuestionDto({
    required this.category,
    required this.type,
    required this.difficulty,
    required this.question,
    required this.correctAnswer,
    required this.incorrectAnswers,
  });

  factory TriviaQuestionDto.fromJson(Map<String, dynamic> json) =>
      _$TriviaQuestionDtoFromJson(json);

  Map<String, dynamic> toJson() => _$TriviaQuestionDtoToJson(this);
}
