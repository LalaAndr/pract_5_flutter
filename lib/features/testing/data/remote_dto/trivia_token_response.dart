import 'package:json_annotation/json_annotation.dart';

part 'trivia_token_response.g.dart';

@JsonSerializable()
class TriviaTokenResponse {
  @JsonKey(name: 'response_code')
  final int responseCode;

  @JsonKey(name: 'response_message')
  final String responseMessage;

  final String token;

  TriviaTokenResponse({
    required this.responseCode,
    required this.responseMessage,
    required this.token,
  });

  factory TriviaTokenResponse.fromJson(Map<String, dynamic> json) =>
      _$TriviaTokenResponseFromJson(json);

  Map<String, dynamic> toJson() => _$TriviaTokenResponseToJson(this);
}
