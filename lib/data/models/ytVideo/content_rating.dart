import 'package:json_annotation/json_annotation.dart';

part 'content_rating.g.dart';

@JsonSerializable()
class ContentRating {
  @JsonKey(name: "contentRating")
  final Map<String, dynamic>? contentRating;

  ContentRating({this.contentRating});

  ContentRating copyWith({Map<String, dynamic>? contentRating}) =>
      ContentRating(contentRating: contentRating);

  factory ContentRating.fromJson(Map<String, dynamic> json) =>
      _$ContentRatingFromJson(json);

  Map<String, dynamic> toJson() => _$ContentRatingToJson(this);
}
