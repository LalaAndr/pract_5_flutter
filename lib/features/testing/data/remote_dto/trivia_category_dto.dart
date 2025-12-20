import 'package:json_annotation/json_annotation.dart';

part 'trivia_category_dto.g.dart';

@JsonSerializable()
class TriviaCategoryDto {
  final int id;
  final String name;

  TriviaCategoryDto({required this.id, required this.name});

  factory TriviaCategoryDto.fromJson(Map<String, dynamic> json) =>
      _$TriviaCategoryDtoFromJson(json);

  Map<String, dynamic> toJson() => _$TriviaCategoryDtoToJson(this);
}
