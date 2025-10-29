import 'package:json_annotation/json_annotation.dart';
import 'package:tube_mate/data/models/ytVideo/snippet.dart';
import 'package:tube_mate/data/models/ytVideo/statistics.dart';
import 'content_details.dart';

part 'yt_video.g.dart';

@JsonSerializable()
class YtVideo {
  @JsonKey(name: "kind")
  final String? kind;
  @JsonKey(name: "etag")
  final String? etag;
  @JsonKey(name: "id")
  final String? id;
  @JsonKey(name: "snippet")
  final Snippet? snippet;
  @JsonKey(name: "contentDetails")
  final ContentDetails? contentDetails;
  @JsonKey(name: "statistics")
  final Statistics? statistics;

  YtVideo({
    this.kind,
    this.etag,
    this.id,
    this.snippet,
    this.contentDetails,
    this.statistics,
  });

  YtVideo copyWith({
    String? kind,
    String? etag,
    String? id,
    Snippet? snippet,
    ContentDetails? contentDetails,
    Statistics? statistics,
  }) => YtVideo(
    kind: kind ?? this.kind,
    etag: etag ?? this.etag,
    id: id ?? this.id,
    snippet: snippet ?? this.snippet,
    contentDetails: contentDetails ?? this.contentDetails,
    statistics: statistics ?? this.statistics,
  );

  factory YtVideo.fromJson(Map<String, dynamic> json) =>
      _$YtVideoFromJson(json);

  Map<String, dynamic> toJson() => _$YtVideoToJson(this);
}
