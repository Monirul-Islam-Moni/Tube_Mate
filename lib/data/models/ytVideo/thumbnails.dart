import 'package:json_annotation/json_annotation.dart';
import 'default.dart';

part 'thumbnails.g.dart';

@JsonSerializable()
class Thumbnails {
  @JsonKey(name: "default")
  final Default? thumbnailsDefault;
  @JsonKey(name: "medium")
  final Default? medium;
  @JsonKey(name: "high")
  final Default? high;
  @JsonKey(name: "standard")
  final Default? standard;
  @JsonKey(name: "maxres")
  final Default? maxres;

  Thumbnails({
    this.thumbnailsDefault,
    this.medium,
    this.high,
    this.standard,
    this.maxres,
  });

  Thumbnails copyWith({
    Default? thumbnailsDefault,
    Default? medium,
    Default? high,
    Default? standard,
    Default? maxres,
  }) =>
      Thumbnails(
        thumbnailsDefault: thumbnailsDefault ?? this.thumbnailsDefault,
        medium: medium ?? this.medium,
        high: high ?? this.high,
        standard: standard ?? this.standard,
        maxres: maxres ?? this.maxres,
      );

  factory Thumbnails.fromJson(Map<String, dynamic> json) => _$ThumbnailsFromJson(json);

  Map<String, dynamic> toJson() => _$ThumbnailsToJson(this);
}