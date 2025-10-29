import 'package:json_annotation/json_annotation.dart';

part 'localized.g.dart';

@JsonSerializable()
class Localized {
  @JsonKey(name: "title")
  final String? title;
  @JsonKey(name: "description")
  final String? description;

  Localized({
    this.title,
    this.description,
  });

  Localized copyWith({
    String? title,
    String? description,
  }) =>
      Localized(
        title: title ?? this.title,
        description: description ?? this.description,
      );

  factory Localized.fromJson(Map<String, dynamic> json) => _$LocalizedFromJson(json);

  Map<String, dynamic> toJson() => _$LocalizedToJson(this);
}