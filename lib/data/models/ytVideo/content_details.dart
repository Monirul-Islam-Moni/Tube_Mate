import 'package:json_annotation/json_annotation.dart';
import 'content_rating.dart';

part 'content_details.g.dart';

@JsonSerializable()
class ContentDetails {
  @JsonKey(name: "duration")
  final String? duration;
  @JsonKey(name: "dimension")
  final String? dimension;
  @JsonKey(name: "definition")
  final String? definition;
  @JsonKey(name: "caption")
  final String? caption;
  @JsonKey(name: "licensedContent")
  final bool? licensedContent;
  @JsonKey(name: "contentRating")
  final ContentRating? contentRating;
  @JsonKey(name: "projection")
  final String? projection;

  ContentDetails({
    this.duration,
    this.dimension,
    this.definition,
    this.caption,
    this.licensedContent,
    this.contentRating,
    this.projection,
  });

  ContentDetails copyWith({
    String? duration,
    String? dimension,
    String? definition,
    String? caption,
    bool? licensedContent,
    ContentRating? contentRating,
    String? projection,
  }) => ContentDetails(
    duration: duration ?? this.duration,
    dimension: dimension ?? this.dimension,
    definition: definition ?? this.definition,
    caption: caption ?? this.caption,
    licensedContent: licensedContent ?? this.licensedContent,
    contentRating: contentRating ?? this.contentRating,
    projection: projection ?? this.projection,
  );

  factory ContentDetails.fromJson(Map<String, dynamic> json) =>
      _$ContentDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$ContentDetailsToJson(this);
}
