import 'package:json_annotation/json_annotation.dart';

import 'trivia_category_dto.dart';

part 'trivia_categories_response.g.dart';

@JsonSerializable()
class TriviaCategoriesResponse {
  @JsonKey(name: 'trivia_categories')
  final List<TriviaCategoryDto> categories;

  TriviaCategoriesResponse({required this.categories});

  factory TriviaCategoriesResponse.fromJson(Map<String, dynamic> json) =>
      _$TriviaCategoriesResponseFromJson(json);

  Map<String, dynamic> toJson() => _$TriviaCategoriesResponseToJson(this);
}
