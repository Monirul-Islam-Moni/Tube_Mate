import 'package:json_annotation/json_annotation.dart';

part 'statistics.g.dart';

@JsonSerializable()
class Statistics {
  @JsonKey(name: "viewCount")
  final String? viewCount;
  @JsonKey(name: "likeCount")
  final String? likeCount;
  @JsonKey(name: "favoriteCount")
  final String? favoriteCount;
  @JsonKey(name: "commentCount")
  final String? commentCount;

  Statistics({
    this.viewCount,
    this.likeCount,
    this.favoriteCount,
    this.commentCount,
  });

  Statistics copyWith({
    String? viewCount,
    String? likeCount,
    String? favoriteCount,
    String? commentCount,
  }) => Statistics(
    viewCount: viewCount ?? this.viewCount,
    likeCount: likeCount ?? this.likeCount,
    favoriteCount: favoriteCount ?? this.favoriteCount,
    commentCount: commentCount ?? this.commentCount,
  );

  factory Statistics.fromJson(Map<String, dynamic> json) =>
      _$StatisticsFromJson(json);

  Map<String, dynamic> toJson() => _$StatisticsToJson(this);
}
